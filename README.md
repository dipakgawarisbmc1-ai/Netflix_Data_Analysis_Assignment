# Netflix_Data_Analysis_Assignment
I have followed all the steps sir given for analysis of data. Dashboard link is given below.


Dashboard link :- 
https://insights-unlocked-stream.lovable.app
using above link you can access dashboard created using lovable.



[ 

PostgreSQL logic :- 

🔍 Why these questions were selected

The objective of this analysis is to understand content strategy, audience focus, and growth trends using raw platform data.
Each question answers a real business decision that even a non-technical stakeholder would care about.

Movies vs TV Shows over time
→ To see whether the platform is focusing more on long-form series or standalone movies.

Top content-producing countries
→ To understand which regions contribute the most content and where localization or expansion is strongest.

Gap between release year and platform addition
→ To identify whether the platform prefers new content or relies on older licensed titles.

Content rating distribution by type
→ To understand the target audience (kids, teens, adults) for Movies vs TV Shows.

Fastest-growing genres
→ To detect trending content categories and future investment opportunities.

These questions are commonly asked by product managers, strategy teams, and business leaders.

🧠 How to understand the SQL logic (for non-technical readers)
1️⃣ Cleaning the data first

Real-world data is messy. Some fields contain:
Missing values
Text instead of dates
Values like "Unknown"

Before analysis:

Invalid values are filtered out
Text dates are safely converted into actual dates
Multi-value fields (like countries or genres) are split properly


👉 This ensures the results are accurate and trustworthy.

2️⃣ Breaking complex values into simple rows

Some columns store multiple values together (e.g., "India, United States").
The logic:

Split them into individual values
Count each country or genre separately


👉 This allows fair comparison and correct totals.

3️⃣ Grouping and counting

To find trends:

Data is grouped by year, type, country, or genre
Counts are calculated to measure volume and growth


👉 This turns raw data into meaningful summaries.

4️⃣ Comparing growth over time

To understand trends:

Current year values are compared with previous years
Growth is calculated using differences


👉 This shows what is increasing or declining, not just totals.

✅ Why this approach is effective

Handles real-world dirty data
Uses logical steps understandable even without SQL knowledge

Answers business-relevant questions


]
Follows industry-standard data analysis practices

