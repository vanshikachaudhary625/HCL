-- IT Help-Desk Ticket Analysis | Oracle SQL
CREATE TABLE helpdesk_tickets (
 ticket_id VARCHAR2(12) PRIMARY KEY, created_at TIMESTAMP NOT NULL, resolved_at TIMESTAMP,
 category VARCHAR2(30), priority VARCHAR2(10), status VARCHAR2(20), agent VARCHAR2(50),
 customer_rating NUMBER(1), sla_hours NUMBER(6,2), resolution_hours NUMBER(8,2),
 CONSTRAINT chk_priority CHECK(priority IN ('Low','Medium','High','Critical')),
 CONSTRAINT chk_rating CHECK(customer_rating BETWEEN 1 AND 5)
);
-- Ticket volume by status
SELECT status,COUNT(*) ticket_count FROM helpdesk_tickets GROUP BY status ORDER BY ticket_count DESC;
-- Average resolution time by priority
SELECT priority,ROUND(AVG(resolution_hours),2) avg_resolution_hours FROM helpdesk_tickets WHERE resolution_hours IS NOT NULL GROUP BY priority;
-- SLA breaches
SELECT priority,COUNT(resolution_hours) resolved_tickets,
 SUM(CASE WHEN resolution_hours>sla_hours THEN 1 ELSE 0 END) breaches,
 ROUND(100*SUM(CASE WHEN resolution_hours>sla_hours THEN 1 ELSE 0 END)/NULLIF(COUNT(resolution_hours),0),2) breach_pct
FROM helpdesk_tickets WHERE resolution_hours IS NOT NULL GROUP BY priority;
-- Category and monthly trends
SELECT category,COUNT(*) tickets FROM helpdesk_tickets GROUP BY category ORDER BY tickets DESC;
SELECT TO_CHAR(created_at,'YYYY-MM') ticket_month,COUNT(*) tickets FROM helpdesk_tickets GROUP BY TO_CHAR(created_at,'YYYY-MM') ORDER BY ticket_month;
-- Agent scorecard and analytic ranking
SELECT agent,COUNT(*) assigned_tickets,ROUND(AVG(resolution_hours),2) avg_hours,ROUND(AVG(customer_rating),2) avg_rating FROM helpdesk_tickets GROUP BY agent ORDER BY assigned_tickets DESC;
SELECT agent,resolved_count,DENSE_RANK() OVER(ORDER BY resolved_count DESC) agent_rank FROM (SELECT agent,COUNT(*) resolved_count FROM helpdesk_tickets WHERE status='Resolved' GROUP BY agent);
CREATE OR REPLACE VIEW vw_helpdesk_kpis AS SELECT COUNT(*) total_tickets,
 SUM(CASE WHEN status='Resolved' THEN 1 ELSE 0 END) resolved_tickets,
 SUM(CASE WHEN status='Open' THEN 1 ELSE 0 END) open_tickets,
 ROUND(AVG(resolution_hours),2) avg_resolution_hours,
 ROUND(100*SUM(CASE WHEN resolution_hours>sla_hours THEN 1 ELSE 0 END)/NULLIF(COUNT(resolution_hours),0),2) sla_breach_pct
FROM helpdesk_tickets;
