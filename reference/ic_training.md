# IC Training Data

A dataset which contains real-world pre- and post-training test scores
of 48 Intercultural Communication trainees. Participants' names were
replaced with random names.

## Usage

``` r
ic_training
```

## Format

A data frame with 96 rows and 11 variables:

- name:

  Random names created with the `randomNames` package

- test:

  Defines whether a test was performed before ("pre_training") or after
  ("post_training") the training

- communication:

  Level of confidence in communicating with people from diverse cultural
  backgrounds. Mean of several items \| 1 (low) to 6 (high)

- teamwork:

  Level of confidence in working with people from diverse cultural
  backgrounds. Mean of several items \| 1 (low) to 6 (high)

- leadership:

  Level of confidence in leading people from diverse cultural
  backgrounds. Mean of several items \| 1 (low) to 6 (high)

- communication2:

  'communication' as a factor with the levels "yes" (score of 3.5 or
  higher) and "no"

- teamwork2:

  'teamwork' as a factor with the levels "yes" (score of 3.5 or higher)
  and "no"

- leadership2:

  'leadership' as a factor with the levels "yes" (score of 3.5 or
  higher) and "no"

- communication3:

  'communication' as a factor with the levels "high" (score of 5 or
  higher), "medium", and "low" (score of 2 or lower)

- teamwork3:

  'teamwork' as a factor with the levels "high" (score of 5 or higher),
  "medium", and "low" (score of 2 or lower)

- leadership3:

  'leadership' as a factor with the levels "high" (score of 5 or
  higher), "medium", and "low" (score of 2 or lower)

## Source

Research conducted at the University of Warwick (2018)
