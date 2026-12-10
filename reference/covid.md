# COVID-19 data

A dataset which contains daily COVID-19 cases and deaths, vaccination
information and public health and social measures (PHSM) for each
country covered by the World Health Organization (WHO). The data cover
the period from 3 January 2020 to 26 August 2021.

## Usage

``` r
covid
```

## Format

A data frame with 142674 rows and 17 variables:

- date_reported:

  Date when cases, deaths, PHSM, etc. were reported

- iso3:

  Three-letter ISO 3166-1 country code

- country:

  Name of country

- new_cases:

  Number of new COVID-19 cases reported on that day. Negative values
  reflect corrections to previously reported figures.

- cumulative_cases:

  Total number of COVID-19 cases to date

- cumulative_deaths:

  Total number of deaths due to COVID-19 to date

- fully_vaccinated:

  Total number of fully vaccinated people (as of the date of download)

- masks:

  Severity index of mask measures in place

- travel:

  Severity index of travel measures in place

- gatherings:

  Severity index of measures limiting gatherings

- schools:

  Severity index of school measures in place

- businesses:

  Severity index of business measures in place

- movements:

  Severity index of measures restricting movement

- global_index:

  Global severity index of all measures in place. Higher values on all
  severity indices indicate stricter measures.

- measures_in_place:

  Lists all measures in place according to the WHO taxonomy

- region:

  WHO region a country is located in

- population:

  Population of a country in 2016 (WHO estimate)

## Source

World Health Organization (WHO). Data retrieved on 27 August 2021 from
<https://covid19.who.int/info/>. WHO data is licensed under the Creative
Commons Attribution 4.0 International License (CC BY 4.0).
