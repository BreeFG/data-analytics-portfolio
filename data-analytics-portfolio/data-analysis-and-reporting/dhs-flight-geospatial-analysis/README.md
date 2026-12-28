# DHS Flight Activity: Geospatial and Time Patterns

**Finding:** Department of Homeland Security flights aren't spread evenly across the U.S. They cluster in California, along the Texas border and in East Coast urban areas, and they follow a regular daily schedule: lowest from about 2 to 5 AM, peaking in the late afternoon and evening.

*Course:* CS/DASC 620 Introduction to Data Science and Analytics, Old Dominion University (Spring 2026). *Team project.*

## Question
Where and when does DHS fly its owned or leased aircraft, and do the patterns suggest routine operations or isolated events?

## Data
Federal surveillance aircraft tracking data published by BuzzFeed News ([feds1.csv](https://github.com/BuzzFeedNews/2016-04-federal-surveillance-planes/blob/master/data/feds/feds1.csv)): latitude, longitude, altitude, speed, timestamp and aircraft registration details. Filtered to about 81,800 DHS records.

## Approach
1. Loaded the data with pandas, filtered to DHS records, and removed missing and duplicate rows.
2. Converted timestamps to analyze activity by hour of day and day of week.
3. Ranked the most frequent flight locations by latitude and longitude.
4. Plotted every position in 2-D, then on a U.S. map with Plotly, sizing points by flight count.
5. Built an hour-by-weekday heat map to show the operating schedule.

## Results
- Activity clusters in **California, the southern Texas border and East Coast cities**, with Detroit acting as a hub for Midwest and Northeast routes.
- The top ten locations are dominated by one high-volume site in California and a dense group in southern Texas.
- Activity is **consistent across months and weekdays**, which points to ongoing monitoring rather than one-off events.

## Files
- [dhs_flight_geospatial_analysis.ipynb](dhs_flight_geospatial_analysis.ipynb): full analysis with code, maps and charts (opens in Google Colab or Jupyter)
- [project_plan_gantt.py](project_plan_gantt.py): the team's project timeline, built as a Plotly Gantt chart, with phases from data collection through final deliverables

## Tools
Python · pandas · NumPy · Matplotlib · Plotly · Google Colab

## Team
Marykate Martey, Josh Martin, Bree Freytes-Glover, Denise Legister
