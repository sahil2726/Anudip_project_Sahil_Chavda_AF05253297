W3school Audit Database - SQL Queries with Easy Descriptions
1:- Show all tables
Query:- SHOW TABLES;
Description: Shows every table in the database.


2:- View website categories
Query:
SELECT * FROM Website_Score_Level1;
Description: Displays category scores.


3:- View overall score
Query:
SELECT * FROM Website_Overall_Score;
Description: Shows overall website score.


4:- Overall status
Query:
SELECT overall_score, overall_status FROM Website_Overall_Score;
Description: Displays score and status.


5:- Highest category
Query:
SELECT category_name,score FROM Website_Score_Level1 ORDER BY score DESC LIMIT 1;
Description: Finds best category.


6:- Lowest category
Query:
SELECT category_name,score FROM Website_Score_Level1 ORDER BY score LIMIT 1;
Description: Finds weakest category.


7:- Categories below 90
Query:
SELECT * FROM Website_Score_Level1 WHERE score<90;
Description: Shows categories needing improvement.


8:- Excellent categories
Query:
SELECT * FROM Website_Score_Level1 WHERE status='Excellent';
Description: Lists excellent categories.


9:- Average score
Query:
SELECT AVG(score) FROM Website_Score_Level1;
Description: Calculates average score.


10:- Category ranking
Query:
SELECT category_name,score FROM Website_Score_Level1 ORDER BY score DESC;
Description: Ranks categories.


11:- Performance metrics
Query:
SELECT * FROM Performance_SubFactors;
Description: Shows all performance metrics.


12:- Worst performance
Query:
SELECT * FROM Performance_SubFactors ORDER BY score LIMIT 1;
Description: Finds worst metric.


13:- Performance <50
Query:
SELECT * FROM Performance_SubFactors WHERE score<50;
Description: Shows poor metrics.


14:- Accessibility fails
Query:
SELECT * FROM Accessibility_Audit WHERE status='Fail';
Description: Lists failed accessibility checks.


15:- Count accessibility fails
Query:
SELECT COUNT(*) FROM Accessibility_Audit WHERE status='Fail';
Description: Counts failures.


16:- Passed best practices
Query:
SELECT * FROM BestPractices_Audit WHERE status='Pass';
Description: Shows passed checks.


17:- Failed best practices
Query:
SELECT * FROM BestPractices_Audit WHERE status='Fail';
Description: Shows failed checks.


18:- SEO audit
Query:
SELECT * FROM SEO_Audit;
Description: Displays SEO audit.


19:- Total categories
Query:
SELECT COUNT(*) FROM Website_Score_Level1;
Description: Counts categories.


20:- Status summary
Query:
SELECT status,COUNT(*) FROM Website_Score_Level1 GROUP BY status;
Description: Groups categories by status.


21:- LCP details
Query:
SELECT * FROM LCP_Details;
Description: Shows LCP diagnostics.


22:- LCP fix items
Query:
SELECT * FROM LCP_Details WHERE flag='Fix';
Description: Shows LCP issues.


23:- TBT issues
Query:
SELECT * FROM TBT_Details WHERE flag='Fix';
Description: Shows TBT issues.


24:- Accessibility detail
Query:
SELECT * FROM Accessibility_Detail WHERE score=0;
Description: Lists detailed accessibility issues.


25:- Performance suggestions
Query:
SELECT * FROM Performance_Suggestions;
Description: Shows optimization suggestions.


26:- High priority suggestions
Query:
SELECT * FROM Performance_Suggestions WHERE priority='High';
Description: Shows urgent fixes.


27:- Best suggestion
Query:
SELECT * FROM Performance_Suggestions ORDER BY estimated_score_gain DESC LIMIT 1;
Description: Shows biggest improvement.


28:- Join performance & suggestions
Query:
SELECT p.subfactor_name,p.score,s.recommendation FROM Performance_SubFactors p JOIN Performance_Suggestions s ON p.subfactor_id=s.subfactor_id;
Description: Matches metrics with recommendations.


29:- Dashboard summary
Query:
SELECT (SELECT overall_score FROM Website_Overall_Score) OverallScore,(SELECT COUNT(*) FROM Performance_Suggestions) Suggestions;
Description: Creates mini dashboard.


30:- Website health
Query:
SELECT overall_score,overall_status,lowest_category_name,highest_category_name FROM Website_Overall_Score;
Description: Shows health summary.