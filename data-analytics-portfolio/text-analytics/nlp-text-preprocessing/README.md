# NLP Text Preprocessing and TF-IDF

Building blocks of text analytics: turning raw text into clean tokens, then scoring which terms matter most.

## Notebooks

| Notebook | What it does |
| --- | --- |
| [text_preprocessing_pipeline.ipynb](text_preprocessing_pipeline.ipynb) | A preprocessing pipeline on Kafka's *The Metamorphosis*: tokenizing, lowercasing, removing non-alphabetic tokens and stop words, then stemming with the Porter stemmer |
| [tf_idf_calculation.ipynb](tf_idf_calculation.ipynb) | Lemmatization and a step-by-step TF-IDF calculation (max-normalized term frequency × log₂ inverse frequency) for five key terms in a NASA Mars 2020 mission passage. "Mars" scored highest (4.84), followed by "rover" (2.60) |

## Data
- The pipeline uses the English text of Kafka's *The Metamorphosis* (the translation also published by [Project Gutenberg](https://www.gutenberg.org/ebooks/5200)). The notebook downloads it from the course data site when it runs, so the text isn't stored here.

## Tools
Python · NLTK (tokenizers, stop words, Porter stemmer, WordNet lemmatizer) · scikit-learn

*Data mining coursework, M.S. Data Science and Analytics, Old Dominion University.*
