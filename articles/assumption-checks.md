# Assumption checks

``` r

library(r4np)
library(dplyr)
```

> **Note:**
> [`ntest()`](https://ddauber.github.io/r4np/reference/ntest.md),
> [`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md)
> and [`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md) are
> deprecated and will be removed from r4np in a future release. They
> have moved to the [tidycomp](https://ddauber.github.io/tidycomp/)
> package, which offers improved versions with better normality checks.
> Until then they still work in r4np but show a deprecation warning once
> every 8 hours. You can install tidycomp with
> `pak::pak("ddauber/tidycomp")`.

## Why bother checking assumptions?

Many of the tests you will use to compare groups, e.g. the t-test or the
one-way ANOVA, are *parametric* tests. They only give trustworthy
results if your data meet certain conditions. Two of these conditions
come up again and again:

1.  **Normality**: the values within each group should be roughly
    normally distributed.
2.  **Homogeneity of variance**: the spread of the values should be
    roughly the same in every group.

If these assumptions do not hold, the test still happily produces a
p-value. R will not complain. Unfortunately, that p-value might be
misleading, and you might report a finding that is not really there (or
miss one that is).

`r4np` offers three functions to check these assumptions quickly:

| Function | What it checks | Test used |
|----|----|----|
| [`ntest()`](https://ddauber.github.io/r4np/reference/ntest.md) | Normality of one or more variables | Shapiro-Wilk |
| [`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md) | Normality of one or more variables, separately for each group | Shapiro-Wilk |
| [`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md) | Homogeneity of variance across groups | Levene’s test |

For all three, a significant result (e.g. `p.value < 0.05`) means the
assumption is likely violated. In this vignette, I will first show you
what it looks like when everything is fine, and then what happens when
it is not, and why it matters.

## When everything is fine: reading time

The `reading_time` dataset contains the weekly reading time (in minutes)
of 1,000 students at different degree levels. Let’s say we want to know
whether reading time differs between undergraduates (UG), postgraduate
taught students (PGT), and postgraduate research students (PGR).

``` r

reading_time |>
  group_by(degree_level) |>
  summarise(
    n = n(),
    mean = mean(min_reading),
    sd = sd(min_reading)
  )
#> # A tibble: 3 × 4
#>   degree_level     n  mean    sd
#>   <chr>        <int> <dbl> <dbl>
#> 1 PGR            300  482.  49.1
#> 2 PGT            200  217.  53.4
#> 3 UG             500  348.  49.5
```

### Normality

You might be tempted to test the normality of `min_reading` as a whole:

``` r

ntest(reading_time, min_reading)
#> # A tibble: 1 × 4
#>   variable    statistic   p.value method                     
#>   <chr>           <dbl>     <dbl> <chr>                      
#> 1 min_reading     0.992 0.0000484 Shapiro-Wilk normality test
```

This result is significant, which suggests the data are not normally
distributed. However, this is the wrong question to ask. When we compare
groups, the assumption is that the values are normally distributed
*within each group*, not across the whole sample. If the groups have
quite different means (and these do), combining them creates a lumpy
distribution, even if each group on its own is perfectly normal. This is
exactly what
[`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md) is
for:

``` r

ntest_by(reading_time, min_reading, degree_level)
#> # A tibble: 3 × 5
#>   degree_level variable    statistic p.value method                     
#>   <chr>        <chr>           <dbl>   <dbl> <chr>                      
#> 1 PGT          min_reading     0.990   0.156 Shapiro-Wilk normality test
#> 2 PGR          min_reading     0.996   0.637 Shapiro-Wilk normality test
#> 3 UG           min_reading     0.999   0.990 Shapiro-Wilk normality test
```

None of the results are significant. Thus, we can assume that reading
time is normally distributed within each degree level. A plot confirms
this:

``` r

reading_time |>
  ggplot(aes(x = min_reading)) +
  geom_histogram(bins = 30, fill = "steelblue", colour = "white") +
  facet_wrap(~degree_level) +
  labs(x = "Reading time per week (minutes)", y = "Count")
```

![Histograms of weekly reading time for PGR, PGT and UG students. Each
histogram is roughly bell-shaped and symmetric, with PGT centred lowest,
UG in the middle and PGR
highest.](assumption-checks_files/figure-html/unnamed-chunk-6-1.png)

### Homogeneity of variance

Next, we check whether the spread of reading time is similar across
degree levels:

``` r

vtest(reading_time, min_reading, degree_level)
#> # A tibble: 1 × 6
#>   variable    statistic   df1   df2 p.value method                         
#>   <chr>           <dbl> <int> <int>   <dbl> <chr>                          
#> 1 min_reading      1.91     2   997   0.148 Levene's test (center = median)
```

The result is not significant (p = .148), so we can assume equal
variances. Both assumptions hold, and a classic one-way ANOVA is a
perfectly sensible choice.

### Does the choice of test matter here?

To see what happens when assumptions are met, let’s run the classic
ANOVA alongside two alternatives that make fewer assumptions: Welch’s
ANOVA (which does not assume equal variances) and the Kruskal-Wallis
test (which does not assume normality).

``` r

rt_anova <- summary(aov(min_reading ~ degree_level, data = reading_time))
rt_welch <- oneway.test(min_reading ~ degree_level, data = reading_time)
rt_kw <- kruskal.test(min_reading ~ degree_level, data = reading_time)

tibble(
  test = c("Classic ANOVA", "Welch's ANOVA", "Kruskal-Wallis"),
  p.value = c(rt_anova[[1]][["Pr(>F)"]][1], rt_welch$p.value, rt_kw$p.value)
)
#> # A tibble: 3 × 2
#>   test             p.value
#>   <chr>              <dbl>
#> 1 Classic ANOVA  3.95e-323
#> 2 Welch's ANOVA  1.40e-217
#> 3 Kruskal-Wallis 6.34e-169
```

All three tests agree: reading time differs considerably between degree
levels. In short, when the assumptions hold, it does not matter much
which test you choose. Things look quite different in the next example.

## When assumptions fail: the Global Education Profiler

The `gep` dataset contains responses from 300 students to the Global
Education Profiler, a survey about intercultural learning at university.
We will look at `cs_explain_ideas_imp`, which captures how important
students find it to improve at explaining their ideas to others,
measured on a scale from 1 (“not at all”) to 6 (“very much”). Our
question: do students of different genders rate this differently?

``` r

gep |>
  group_by(gender) |>
  summarise(
    n = n(),
    mean = mean(cs_explain_ideas_imp),
    sd = sd(cs_explain_ideas_imp)
  )
#> # A tibble: 3 × 4
#>   gender                n  mean    sd
#>   <chr>             <int> <dbl> <dbl>
#> 1 Female              194  5.33 0.872
#> 2 Male                101  4.94 1.23 
#> 3 Prefer not to say     5  4.6  1.95
```

Bear in mind two things in this table. First, the groups are very
unequal in size: only five students chose “Prefer not to say”. Second,
the standard deviation of this small group is more than twice that of
the largest group. Keep this in mind, because it will become important
shortly.

### Normality

``` r

ntest_by(gep, cs_explain_ideas_imp, gender)
#> # A tibble: 3 × 5
#>   gender            variable             statistic  p.value method              
#>   <chr>             <chr>                    <dbl>    <dbl> <chr>               
#> 1 Female            cs_explain_ideas_imp     0.747 6.27e-17 Shapiro-Wilk normal…
#> 2 Male              cs_explain_ideas_imp     0.808 3.87e-10 Shapiro-Wilk normal…
#> 3 Prefer not to say cs_explain_ideas_imp     0.753 3.16e- 2 Shapiro-Wilk normal…
```

All three groups show significant deviations from normality. This is not
surprising. Ratings on a six-point scale can only take six different
values, and most students chose 5 or 6. Survey items like this are
rarely normally distributed. The plot makes this obvious:

``` r

gep |>
  ggplot(aes(x = cs_explain_ideas_imp)) +
  geom_bar(fill = "steelblue") +
  facet_wrap(~gender, scales = "free_y") +
  scale_x_continuous(breaks = 1:6) +
  labs(x = "Importance of explaining ideas (1-6)", y = "Count")
```

![Bar charts of importance ratings from 1 to 6 for female, male and
'prefer not to say' respondents. For female and male students, most
ratings are 5 or 6, giving a strongly left-skewed distribution. The
'prefer not to say' group has only five responses spread across the
scale.](assumption-checks_files/figure-html/unnamed-chunk-12-1.png)

### Homogeneity of variance

``` r

vtest(gep, cs_explain_ideas_imp, gender)
#> # A tibble: 1 × 6
#>   variable             statistic   df1   df2 p.value method                     
#>   <chr>                    <dbl> <int> <int>   <dbl> <chr>                      
#> 1 cs_explain_ideas_imp      5.37     2   297 0.00512 Levene's test (center = me…
```

Levene’s test is significant (p = .005). Thus, the variances differ
between groups. In other words, both assumptions of the classic ANOVA
are violated.

### What goes wrong if you ignore this?

Let me show you what happens if we skip the checks and run a classic
ANOVA anyway, and compare it to the two alternatives from before:

``` r

gep_anova <- summary(aov(cs_explain_ideas_imp ~ gender, data = gep))
gep_welch <- oneway.test(cs_explain_ideas_imp ~ gender, data = gep)
gep_kw <- kruskal.test(cs_explain_ideas_imp ~ gender, data = gep)

tibble(
  test = c("Classic ANOVA", "Welch's ANOVA", "Kruskal-Wallis"),
  p.value = c(gep_anova[[1]][["Pr(>F)"]][1], gep_welch$p.value, gep_kw$p.value)
)
#> # A tibble: 3 × 2
#>   test           p.value
#>   <chr>            <dbl>
#> 1 Classic ANOVA  0.00413
#> 2 Welch's ANOVA  0.0506 
#> 3 Kruskal-Wallis 0.0571
```

The classic ANOVA returns p = .004, which most people would happily
report as a significant gender difference. However, Welch’s ANOVA (p =
.051) and the Kruskal-Wallis test (p = .057), both of which are suitable
for these data, do not reach the conventional threshold of .05. The same
data, the same question, and yet a different conclusion.

Why does this happen? The classic ANOVA assumes all groups share the
same variance and essentially pools them into a single estimate. That
pooled estimate is dominated by the large groups, which have relatively
small spread. The small “Prefer not to say” group, with its much larger
spread, is effectively treated as if it were far more consistent than it
really is. As a result, the classic ANOVA overstates how confident we
can be that the groups differ. This combination (a small group with a
large variance) is the worst case for the classic ANOVA, and it is
surprisingly common in survey data, where optional answer categories
often attract only a handful of respondents.

Of course, I do not want to overstate this either. Welch’s ANOVA and the
Kruskal-Wallis test land just above .05, so the honest conclusion is not
“there is definitely no gender difference”. Instead, the evidence for a
difference is considerably weaker than the classic ANOVA suggests. A
p-value of .049 and one of .051 tell essentially the same story, and you
should not treat .05 as a cliff edge.

### A closer look at the groups

It is worth noting what happens if we only compare the two large groups:

``` r

gep_fm <- gep |> filter(gender %in% c("Female", "Male"))

tibble(
  test = c("Student's t-test", "Welch's t-test", "Wilcoxon rank-sum test"),
  p.value = c(
    t.test(cs_explain_ideas_imp ~ gender, data = gep_fm, var.equal = TRUE)$p.value,
    t.test(cs_explain_ideas_imp ~ gender, data = gep_fm)$p.value,
    wilcox.test(cs_explain_ideas_imp ~ gender, data = gep_fm, exact = FALSE)$p.value
  )
)
#> # A tibble: 3 × 2
#>   test                   p.value
#>   <chr>                    <dbl>
#> 1 Student's t-test       0.00184
#> 2 Welch's t-test         0.00529
#> 3 Wilcoxon rank-sum test 0.0171
```

Now all three tests agree that female and male students differ. This
shows that the earlier disagreement was driven by the small group with
the large spread. Violated assumptions do not always change your
conclusion, but you cannot know whether they do unless you check.

## A few practical tips

**Large samples make normality tests very sensitive.** With hundreds of
observations, the Shapiro-Wilk test flags even tiny, harmless deviations
from normality. With very few observations, it often fails to detect
serious ones. Therefore, always look at a plot (e.g. a histogram)
alongside the test result, and use your judgement.

**Choosing the centre in
[`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md).** By
default, [`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md)
measures spread around the median (`center = "median"`), which is more
robust when your data are not normally distributed. If you need to match
results from SPSS, which uses the original Levene’s test, use
`center = "mean"`:

``` r

vtest(gep, cs_explain_ideas_imp, gender, center = "mean")
#> # A tibble: 1 × 6
#>   variable             statistic   df1   df2    p.value method                  
#>   <chr>                    <dbl> <int> <int>      <dbl> <chr>                   
#> 1 cs_explain_ideas_imp      12.6     2   297 0.00000557 Levene's test (center =…
```

**Testing several variables at once.** All three functions accept
several variables, so you can check a whole set of survey items in one
go:

``` r

gep |> ntest_by(starts_with("cs_") & ends_with("_imp"), gender)
#> # A tibble: 9 × 5
#>   gender            variable                      statistic  p.value method     
#>   <chr>             <chr>                             <dbl>    <dbl> <chr>      
#> 1 Female            cs_explain_ideas_imp              0.747 6.27e-17 Shapiro-Wi…
#> 2 Female            cs_find_clarification_imp         0.756 1.25e-16 Shapiro-Wi…
#> 3 Female            cs_learn_different_styles_imp     0.825 5.51e-14 Shapiro-Wi…
#> 4 Male              cs_explain_ideas_imp              0.808 3.87e-10 Shapiro-Wi…
#> 5 Male              cs_find_clarification_imp         0.808 3.87e-10 Shapiro-Wi…
#> 6 Male              cs_learn_different_styles_imp     0.868 5.38e- 8 Shapiro-Wi…
#> 7 Prefer not to say cs_explain_ideas_imp              0.753 3.16e- 2 Shapiro-Wi…
#> 8 Prefer not to say cs_find_clarification_imp         0.867 2.54e- 1 Shapiro-Wi…
#> 9 Prefer not to say cs_learn_different_styles_imp     0.803 8.57e- 2 Shapiro-Wi…
```

## Which test should I use?

The table below summarises which test is appropriate depending on the
results of your assumption checks.

| Normality | Equal variances | Two groups             | Three or more groups  |
|-----------|-----------------|------------------------|-----------------------|
| Yes       | Yes             | Student’s t-test       | Classic one-way ANOVA |
| Yes       | No              | Welch’s t-test         | Welch’s ANOVA         |
| No        | Yes or No       | Wilcoxon rank-sum test | Kruskal-Wallis test   |

You can read more about these tests, and how to report them, in [R For
Non-Programmers](https://r4np.com).
