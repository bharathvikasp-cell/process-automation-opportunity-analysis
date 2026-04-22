SELECT process_name,
       COUNT(*) AS record_count,
       ROUND(AVG(manual_time_minutes),2) AS avg_manual_time,
       ROUND(AVG(monthly_volume),2) AS avg_monthly_volume,
       ROUND(AVG(error_rate_pct),2) AS avg_error_rate,
       ROUND(SUM(estimated_savings_hours_monthly),2) AS est_savings_hours
FROM process_automation_assessment
GROUP BY process_name
ORDER BY est_savings_hours DESC;
