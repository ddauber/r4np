# Simpson's Paradox: A demonstration dataset *(simulated)*

A simulated dataset to demonstrate Simpson's Paradox: the relationship
between `performance` and `happiness` within each group points in the
opposite direction to the relationship across all groups combined.

## Usage

``` r
simpson
```

## Format

A data frame with 300 rows and 3 variables:

- performance:

  *Simulated change in performance*

- happiness:

  *Simulated change in happiness*

- group:

  *Group a participant belongs to ("Teacher", "Student" or "Parent")*

## Source

Dataset created with
[`correlation::simulate_simpson()`](https://easystats.github.io/bayestestR/reference/simulate_simpson.html)
