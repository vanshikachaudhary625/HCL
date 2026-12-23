# Problem Statement and KPI Definitions

## Problem
IT support teams receive requests across issue categories and priority levels. Consolidated reporting helps monitor workload, resolution efficiency and service-level agreement (SLA) compliance.

## Objective
Create a reproducible workflow that cleans ticket records, calculates KPIs, supports Oracle SQL reporting and presents patterns in a dashboard.

## KPI definitions
- Total tickets: unique valid ticket IDs.
- Resolved tickets: records with status Resolved.
- Open tickets: records with status Open.
- Average resolution hours: mean of available resolution durations.
- SLA breach percentage: breached resolved records divided by records with a known resolution duration.
- Average customer rating: mean of available customer ratings.

## Scope
The supplied data is synthetic and for learning/demo use only. A production implementation should use approved anonymized service-desk exports and business-hours-aware SLA rules.
