# World Values Survey (Waves)

A dataset excerpt from the World Values Survey including 3 countries
(Argentina, Japan and Mexico) over 7 waves of data collection. For each
country and wave, 100 respondents were randomly selected.

## Usage

``` r
wvs_waves
```

## Format

A data frame with 2100 rows and 5 variables:

- id:

  Identifier for each respondent within a country (1-100 for Argentina,
  101-200 for Japan, 201-300 for Mexico). Each wave surveyed different
  people, so the same `id` in different waves does not refer to the same
  person.

- wave:

  Wave of data collection ("w1" to "w7")

- country:

  Three-letter country code ("ARG", "JPN" or "MEX")

- satisfaction:

  Item: *All things considered, how satisfied are you with your life as
  a whole these days? \| 1 ("completely dissatisfied") to 10
  ("completely satisfied")*

- freedom_of_choice:

  Item: *Some people feel they have completely free choice and control
  over their lives, while other people feel that what they do has no
  real effect on what happens to them. Indicate how much freedom of
  choice and control you feel you have over the way your life turns out
  \| 1 ("no choice at all") to 10 ("a great deal of choice").*

## Source

World Values Survey (WVS). Data retrieved from
<https://www.worldvaluessurvey.org>
