# Titanic Survival

[![CI](https://github.com/hesenbeyy/TitanicSurvival/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/hesenbeyy/TitanicSurvival/actions/workflows/ci.yml)

How well can three passenger details predict survival on the Titanic? A logistic regression model using **passenger class, age and sex** correctly classified **140 of 179** passengers on a held-out sample.

[Read the analysis and see the plots](notebooks/01_data_exploration.ipynb) · [Get the data from Kaggle](https://www.kaggle.com/competitions/titanic/data)

## Results

| Model | Correct predictions | Holdout accuracy |
| --- | ---: | ---: |
| Majority class (always predict death) | 110 / 179 | 61.45% |
| Logistic regression | 140 / 179 | **78.21%** |

The model identified 48 of 69 survivors. It also predicted survival for 18 passengers who died. That trade-off produced **30 more correct predictions** than the baseline.

| Actual outcome | Predicted death | Predicted survival |
| --- | ---: | ---: |
| Died | 92 | 18 |
| Survived | 21 | 48 |

With survival as the positive class, precision was **72.73%**, recall was **69.57%**, and the F1 score was **71.11%**.

## What the training data showed

Survival varied by passenger class even within each sex. Among women, the observed rate fell from 97% in first class to 50% in third class. Among men, it fell from 37% to 13%.

| Training group | First class | Second class | Third class |
| --- | ---: | ---: | ---: |
| Female | 77 / 79 | 53 / 58 | 58 / 116 |
| Male | 34 / 92 | 14 / 92 | 37 / 275 |

Each entry shows survivors out of all passengers in that group. Of the 575 passengers with a known age, 55% of children under 18 survived compared with 38% of adults.

## Approach

I split the 891 labeled rows in Kaggle's `train.csv` into 712 training rows and 179 holdout rows, stratifying by `Survived` with `random_state=42`. All exploration used the training set.

| Predictor | Preparation |
| --- | --- |
| `Pclass` | Kept the original values 1, 2 and 3 |
| `Age` | Filled missing ages in both sets with the training median of 28.5 years |
| `Sex` | Encoded male as 0 and female as 1 |

I fitted scikit-learn's `LogisticRegression(max_iter=1000)` and used its default decision threshold. Training accuracy was 78.79%. The holdout results come from one split of the labeled data. Kaggle's separate competition test set was unused.

This simple model assumes an equal change in log-odds between successive classes and a constant age effect across groups. The age comparison in the notebook suggests that the association between age and survival may differ by sex.

## Run locally

Download `train.csv` from the [Titanic competition](https://www.kaggle.com/competitions/titanic/data) after accepting Kaggle's rules. Place it in `data/train.csv` under the project root. The repository excludes raw data.

The original environment used Python 3.14. From the project root, create a virtual environment and install the pinned dependencies.

```sh
python -m venv .venv
```

Activate it with `.venv\Scripts\Activate.ps1` in Windows PowerShell or `source .venv/bin/activate` on macOS and Linux.

```sh
python -m pip install -r requirements.txt
python -m jupyterlab
```

Open [01_data_exploration.ipynb](notebooks/01_data_exploration.ipynb) and choose **Run → Run All Cells**. The notebook covers exploration, preprocessing, training and evaluation.
