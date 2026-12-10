# World Values Survey *(Extract, cleaned)*

A cleaned version of the
[`wvs`](https://ddauber.github.io/r4np/reference/wvs.md) dataset.
Variable names follow a consistent style, categorical variables are
stored as factors, the participant ID has been removed, and the dataset
contains no missing values.

## Usage

``` r
wvs_nona
```

## Format

A data frame with 8564 rows and 6 variables:

- country:

  *Country of the participant*

- gender:

  *Gender of participant ("female" or "male")*

- age:

  *Age of participant at the time of data collection*

- relationship_status:

  *Relationship status of participant*

- freedom_of_choice:

  Item: *Some people feel they have completely free choice and control
  over their lives, while other people feel that what they do has no
  real effect on what happens to them. Indicate how much freedom of
  choice and control you feel you have over the way your life turns out
  \| 1 ("no choice at all") to 10 ("a great deal of choice").*

- satisfaction:

  Item: *All things considered, how satisfied are you with your life as
  a whole these days? \| 1 ("completely dissatisfied") to 10
  ("completely satisfied")*

## Source

World Values Survey (WVS) (<https://www.worldvaluessurvey.org>)
