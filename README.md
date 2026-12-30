# 🎬 Netflix Content Library & Trend Analysis Dashboard

![Dashboard Preview]()

Project Overview
An end-to-end data analysis and business intelligence project exploring Netflix's global catalog of movies and TV shows. This dashboard uncovers trends in content additions over time, audience maturity ratings, genre distributions, and top content-producing countries to support content strategy and catalog decisions.

Tech Stack & Workflow
Data Cleaning & Preprocessing: Python (`pandas`) — handled missing values, removed duplicate records, standardized date formats, and exported a clean dataset (`cleaned_netflix.csv`).
Database Management: SQL Server / SSMS — structured and imported the cleaned dataset into a relational database table for querying and validation.
Data Visualization & BI: Microsoft Power BI — built custom DAX measures, configured interactive cross-filtering slicers, and designed a Netflix-themed dark-mode UI.


Key Metrics & Visuals
KPI Cards:Tracks Total Titles, Total Movies, Total TV Shows, and Top Producing Country.
Content Split: Visualizes the overall ratio of Movies vs. TV Shows across the catalog.
Geographic Distribution: Highlights the **Top 10 Countries by title volume.
Release & Addition Trends: Tracks yearly catalog growth and release year patterns.
Ratings & Genres: Breaks down content by maturity ratings (e.g., TV-MA, TV-14, PG-13) and popular categories.
Interactive Slicers: Allows dynamic filtering by Content Type** (Movie/TV Show), **Release Year**, and **Country**.

Key Insights
Movies Dominate the Catalog: Movies make up roughly two-thirds of the overall Netflix library compared to TV shows.
Global Production Hub: The United States leads total content production by a wide margin, followed by India and the United Kingdom.
Target Audience Focus: Mature and teen-oriented ratings (`TV-MA` and `TV-14`) account for the largest share of available titles.
Catalog Expansion: Content additions accelerated sharply between 2016 and 2020 before stabilizing.
