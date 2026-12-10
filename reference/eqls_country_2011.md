# European Quality of Life Survey Time Series (2011 only, country aggregates)

The EQLS dataset is a pan-European survey that captures both the
objective conditions of citizens' lives (e.g., employment, income,
health) and their subjective perceptions, including life satisfaction
and happiness. This dataset contains one row per country with the mean
scores of selected variables from
[`eqls_2011`](https://ddauber.github.io/r4np/reference/eqls_2011.md).

## Usage

``` r
eqls_country_2011
```

## Format

A data frame with 31 rows and 5 variables:

- country_name:

  Name of the country.

- trust_people:

  Mean of the item *Would you say that most people can be trusted?* \| 1
  ("You cannot be too careful") to 10 ("Most people can be trusted").

- sei:

  Mean Social Exclusion Index \| 1 to 5. A higher score implies greater
  social exclusion.

- mwbi:

  Mean WHO-5 mental wellbeing index \| 0 to 100. A higher score implies
  better mental wellbeing.

- wlbc:

  Mean work-life balance conflict \| 1 (low conflict) to 3 (high
  conflict).

## Source

European Foundation for the Improvement of Living and Working
Conditions. (2015). European Quality of Life Time Series, 2007 and 2011:
Open Access. UK Data Service. SN: 7724,
[doi:10.5255/UKDA-SN-7724-1](https://doi.org/10.5255/UKDA-SN-7724-1) .
