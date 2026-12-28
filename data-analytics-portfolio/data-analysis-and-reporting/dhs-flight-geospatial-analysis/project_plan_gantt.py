import pandas as pd
import plotly.express as px

# Define project phases
gantt_data = pd.DataFrame([
    dict(Task="Raw Data Source Collection", Start="2026-03-11", Finish="2026-03-29", Member="Marykate, Josh, Bree"),
    dict(Task="Abstract", Start="2026-03-11", Finish="2026-03-29", Member="All"),
    dict(Task="Data Cleaning and Preprocessing", Start="2026-04-05", Finish="2026-04-12", Member="Bree"),
    dict(Task="Model/Tools/Code", Start="2026-03-29", Finish="2026-04-26", Member="All"),
    dict(Task="Model Development", Start="2026-03-29", Finish="2026-04-26", Member="TBD"),
    dict(Task="Exploratory Analysis", Start="2026-03-29", Finish="2026-04-26", Member="TBD"),
    dict(Task="Progress Check I", Start="2026-03-29", Finish="2026-04-12", Member="All"),
    dict(Task="Progress Check II", Start="2026-04-12", Finish="2026-04-26", Member="All"),
    dict(Task="Visualization (Mapping Flights)", Start="2026-04-12", Finish="2026-04-26", Member="TBD"),
    dict(Task="Project Evaluation", Start="2026-04-12", Finish="2026-04-26", Member="TBD"),
    dict(Task="Final Deliverables: Report and YouTube Presentation", Start="2026-04-26", Finish="2026-05-10", Member="All")
])

# Create Gantt chart
fig = px.timeline(
    gantt_data,
    x_start="Start",
    x_end="Finish",
    y="Task",
    color="Member",
    title="CS/DASC620 - Intro to Data Science and Analytics - Data Project"
)
print("title")

fig.update_yaxes(autorange="reversed")
fig.show()