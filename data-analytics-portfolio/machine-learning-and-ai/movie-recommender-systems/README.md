# Movie Recommender Systems

Four ways to recommend movies, from simple popularity rankings to collaborative filtering, built on two public movie datasets.

## Notebooks

| Notebook | Technique | What it does |
| --- | --- | --- |
| [01_data_preparation.ipynb](01_data_preparation.ipynb) | Data wrangling | Loads 45,466 movies, fixes data types, extracts release year, and filters and sorts by revenue, budget and runtime |
| [02_simple_recommender.ipynb](02_simple_recommender.ipynb) | Weighted rating | Ranks movies with the IMDB weighted-rating formula so titles with few votes can't top the chart |
| [03_knowledge_based_recommender.ipynb](03_knowledge_based_recommender.ipynb) | Knowledge-based | Asks for genre, runtime and year range, then returns the best-rated matching movies |
| [04_content_based_recommender.ipynb](04_content_based_recommender.ipynb) | Content-based (NLP) | Recommends similar movies from plot descriptions (TF-IDF + cosine similarity) and from cast, director, keywords and genres (count vectors) |
| [05_movielens_collaborative_filtering.ipynb](05_movielens_collaborative_filtering.ipynb) | Collaborative filtering | Explores 100,836 MovieLens ratings, uses a Bayesian average to rank fairly, builds a sparse user-item matrix, finds similar movies with k-nearest neighbors, and handles the cold-start problem with genre-based similarity |

## Example output
*Because you watched Toy Story (1995):* Toy Story 2, Jurassic Park, Independence Day, Star Wars: Episode IV, Forrest Gump…

## Data
- [The Movies Dataset](https://www.kaggle.com/datasets/rounakbanik/the-movies-dataset) (Kaggle): movie metadata, credits and keywords
- [MovieLens small dataset](https://grouplens.org/datasets/movielens/) (GroupLens, University of Minnesota): user ratings

The data files aren't stored here. Download them and update the file paths at the top of each notebook to run it.

## Tools
Python · pandas · NumPy · scikit-learn (TF-IDF, CountVectorizer, cosine similarity, NearestNeighbors) · SciPy sparse matrices · Matplotlib · Seaborn · fuzzywuzzy

*Coursework, M.S. Data Science and Analytics, Old Dominion University. Notebooks follow guided recommender-system exercises and tutorials.*
