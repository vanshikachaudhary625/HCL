"""Clean and analyse the help-desk ticket dataset."""
from pathlib import Path
import json
import pandas as pd
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/"reports"; OUT.mkdir(exist_ok=True)
df=pd.read_csv(ROOT/"data"/"helpdesk_tickets.csv")
df["created_at"]=pd.to_datetime(df["created_at"],errors="coerce")
df["resolved_at"]=pd.to_datetime(df["resolved_at"],errors="coerce")
for c in ["resolution_hours","sla_hours","customer_rating"]: df[c]=pd.to_numeric(df[c],errors="coerce")
quality={"total_rows":len(df),"duplicate_ticket_ids":int(df.ticket_id.duplicated().sum()),"missing_ticket_ids":int(df.ticket_id.isna().sum()),"invalid_created_dates":int(df.created_at.isna().sum()),"unresolved_tickets":int(df.resolved_at.isna().sum())}
df=df.drop_duplicates("ticket_id").dropna(subset=["ticket_id","created_at"]).copy()
m=df.resolved_at.notna() & df.created_at.notna()
df.loc[m,"resolution_hours"]=(df.loc[m,"resolved_at"]-df.loc[m,"created_at"]).dt.total_seconds()/3600
df["sla_breached"]=df.resolution_hours.notna() & (df.resolution_hours>df.sla_hours)
df["created_month"]=df.created_at.dt.to_period("M").astype(str)
resolved=df[df.resolution_hours.notna()]
kpis={"total_tickets":len(df),"resolved_tickets":int(df.status.eq("Resolved").sum()),"open_tickets":int(df.status.eq("Open").sum()),"avg_resolution_hours":round(float(resolved.resolution_hours.mean()),2),"sla_breach_pct":round(float(df.loc[df.resolution_hours.notna(),"sla_breached"].mean()*100),2),"avg_customer_rating":round(float(df.customer_rating.mean()),2)}
df.to_csv(OUT/"cleaned_tickets.csv",index=False)
df.groupby("category").size().rename("tickets").reset_index().to_csv(OUT/"tickets_by_category.csv",index=False)
df.groupby("priority").size().rename("tickets").reset_index().to_csv(OUT/"tickets_by_priority.csv",index=False)
df.groupby("created_month").size().rename("tickets").reset_index().to_csv(OUT/"monthly_tickets.csv",index=False)
df.groupby("priority").sla_breached.mean().mul(100).round(2).reset_index(name="breach_pct").to_csv(OUT/"sla_breach_by_priority.csv",index=False)
(OUT/"kpi_summary.json").write_text(json.dumps({"kpis":kpis,"data_quality":quality},indent=2))
print(json.dumps({"kpis":kpis,"data_quality":quality},indent=2))
