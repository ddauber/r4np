# r4np: to-do list

Working list for getting r4np ready for its first CRAN submission. Items
from the handoff notes of 9 Dec 2026 were merged in here, and the
handoff file was removed afterwards.

Last updated: 10 Dec 2026

------------------------------------------------------------------------

## 1. Remove the assumption tests (`ntest()`, `ntest_by()`, `vtest()`)

**Decision (9 Dec 2026, revised 10 Dec 2026):** the normality tests
([`ntest()`](https://ddauber.github.io/r4np/reference/ntest.md),
[`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md))
and Levene’s test
([`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md)) move to
**tidycomp**, which becomes their long-term home. They are retired from
r4np **slowly**: for now they keep working but warn that they will be
removed.

**Done (10 Dec 2026):** - tidycomp has copied all three (same names,
arguments and results), in `../tidycomp/R/assumption-tests.R`. tidycomp
is not on CRAN yet. - r4np: each function calls
`lifecycle::deprecate_warn("1.3.0", ..., with = "tidycomp::<fn>()")`,
which warns once every 8 hours per function and session. Each Rd page
has the “deprecated” badge (`man/figures/lifecycle-deprecated.svg`) and
a note; NEWS and the vignette have a note. lifecycle is in Imports.
Tests of the three functions start with
`withr::local_options(lifecycle_verbosity = "quiet")`;
`test-deprecation.R` snapshots the warnings. The vignette sets the same
option. Next lifecycle stage, if wanted: `deprecate_stop()` (error)
before removal. - The install hint is `pak::pak("ddauber/tidycomp")`
(roxygen and `details` in all three functions): change it to
`install.packages("tidycomp")` once tidycomp is on CRAN.

**Decided (10 Dec 2026):** r4np 1.3.0 is released (GitHub/R-universe)
with the three functions deprecated. They are removed in the next
release, which also adds a new dataset, and that release, without the
functions, is the one submitted to CRAN. Before removing, check that
tidycomp is installable for students and that the book is ready (1c).
Open decisions in tidycomp: long-term names, Levene centre (median in
r4np, mean in `run_diagnostics()`), normality output.

### 1a. Before removing

Confirm the tidycomp versions exist, are exported, are tested, and give
the same results as r4np. The r4np tests are useful reference cases
here: [`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md) is
tested against
[`car::leveneTest()`](https://rdrr.io/pkg/car/man/leveneTest.html).

Decide how students install tidycomp. It is not on CRAN, so anything in
r4np (tutorials) or the book that uses it needs either a CRAN release of
tidycomp or an R-universe repository (`Additional_repositories`).

### 1b. Files to delete or change in r4np

Everything below depends on the three functions (checked with `grep` on
10 Dec 2026):

**R code:** delete `R/ntest.R`, `R/ntest_by.R`, `R/vtest.R`, and
`R/utils-checks.R`. Its helpers (`check_df()`, `select_vars()`,
`check_numeric()`, `count_non_missing()`, `is_constant()`,
`make_group_labels()`) are only used by these three functions.

**Tests:** delete `tests/testthat/test-ntest.R`, `test-ntest_by.R`,
`test-vtest.R` and the snapshots `tests/testthat/_snaps/ntest.md`,
`ntest_by.md`, `vtest.md`.

**Docs:** run `devtools::document()`. This removes `man/ntest.Rd`,
`man/ntest_by.Rd`, `man/vtest.Rd` and the three `export()` lines in
`NAMESPACE`. Do not edit either by hand.

**pkgdown:** remove `ntest`, `ntest_by` and `vtest` from the
`reference:` section in `_pkgdown.yml`.

**Vignette:** `vignettes/assumption-checks.Rmd` (added 5 Dec 2026) is
entirely about these functions. Either move it to tidycomp (rewritten
for its functions; the `gep` example, where classic ANOVA gives p = .004
while Welch’s ANOVA and Kruskal-Wallis give p = .051 and .057, is worth
keeping) or delete it. If r4np is left with no vignettes, also remove
`VignetteBuilder: knitr` from `DESCRIPTION`, and `knitr` and `ggplot2`
from Suggests (both were added only for this vignette), and the `/doc/`
and `/Meta/` lines from `.gitignore` plus `vignettes/.gitignore`.

**Tutorials** (learnr, in `inst/tutorials/`):

- `ex_group_comparisons/ex_group_comparisons.Rmd`, around lines 698-729:
  exercise using
  [`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md),
  including the gradethis checks (“Did you use the
  [`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md)
  function…”).
- `ex_sources_of_bias/ex_sources_of_bias.Rmd`, around lines 322-370:
  exercises using
  [`ntest()`](https://ddauber.github.io/r4np/reference/ntest.md) (on
  `eqls_country_2011`) and
  [`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md)
  (on `pplnat`), plus a quiz question that names
  [`ntest()`](https://ddauber.github.io/r4np/reference/ntest.md).
- Rewrite these to use tidycomp (if students can install it, see 1a) or
  base R [`shapiro.test()`](https://rdrr.io/r/stats/shapiro.test.html).

**Imports:** once the functions are gone, most of Imports is unused.
Expected to remain: `cli`, `purrr` (used by
[`create_project_folder()`](https://ddauber.github.io/r4np/reference/create_project_folder.md))
and `utils` (used by
[`install_r4np()`](https://ddauber.github.io/r4np/reference/install_r4np.md)).
Probably removable: `broom`, `dplyr`, `stats`, `tibble`, `tidyr`.
Confirm with `R CMD check`, which notes Imports that are declared but
not used.

**Suggests:** check whether `car` is still needed. Its only use in r4np
code is the
[`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md) tests. It
also appears in
[`install_r4np()`](https://ddauber.github.io/r4np/reference/install_r4np.md)’s
package list, but that is for the book and should stay.

**CLAUDE.md:** update the Imports line to match `DESCRIPTION`.

**NEWS.md:** add an entry under the development version, e.g.
“[`ntest()`](https://ddauber.github.io/r4np/reference/ntest.md),
[`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md) and
[`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md) have been
removed. They now live in the tidycomp package (link).” The 1.2.0 entry
that introduces
[`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md) can stay
as history.

Run `devtools::document()`, `devtools::check()` and
[`pkgdown::build_site()`](https://pkgdown.r-lib.org/reference/build_site.html).
Expect 0 errors, warnings and notes.

### 1c. Keep in step with the book and blog

r4np is the companion to the book, so readers will hit missing functions
if the book is not updated at the same time.

**Book:** `../r4np-quarto-crc/09_sources_of_bias.qmd`, around lines
632-677: introduces
[`ntest()`](https://ddauber.github.io/r4np/reference/ntest.md) and
[`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md)
with examples on `ic_training`, and recommends
[`ntest_by()`](https://ddauber.github.io/r4np/reference/ntest_by.md) as
“probably the most useful” function.
[`vtest()`](https://ddauber.github.io/r4np/reference/vtest.md) is not
used in the book.

**Blog:**
`../thesocialsciencesofa/blog/2025-07-28/r_exercises_with_learnr_and_gradethis.qmd`,
line 109, mentions “those handy
[`ntest()`](https://ddauber.github.io/r4np/reference/ntest.md)
functions”. It’s an older post, so a short note may be enough.

Release r4np without the functions only once the book update is ready
(or at least scheduled), so the two do not drift apart.

------------------------------------------------------------------------

## 2. Linux R CMD check failure and CRAN submission

**From the handoff:** “Fix the Linux R CMD check failure and submit to
CRAN (long overdue).”

**Status (10 Dec 2026):** this looks largely resolved. - r4np 1.2.1
fixed
[`install_r4np()`](https://ddauber.github.io/r4np/reference/install_r4np.md)
on Linux (it previously always used `type = "both"`, which only works on
Windows and macOS). - Commit 6924c90 fixed a CRAN mirror snapshot
failure on Ubuntu CI. - GitHub Actions `R-CMD-check` passes on
ubuntu-latest (devel, release, oldrel-1), macOS and Windows as of 2 Dec
2026. - A local `devtools::check()` gives 0 errors, 0 warnings, 0 notes
(5 Dec 2026).

Remaining: - \[ \] Confirm with the person who reported it that the
failure they saw is the one that was fixed. If it was on a specific
server, re-run there. - \[ \] Run CRAN-like checks beyond GitHub
Actions: `devtools::check_win_devel()` and `rhub::rhub_check()`
(includes Linux flavours, e.g. Fedora with clang and gcc, and
sanitizers). - \[ \] Work through the CRAN checklist (the
`cran-extrachecks` skill covers the ad-hoc requirements), including:
`DESCRIPTION` Title and Description wording, `@return` on every exported
function, no examples that write to the user’s directory, URLs valid
(`urlchecker::url_check()`), and a `cran-comments.md`. - \[ \] Bump the
version from 1.3.0 (released on GitHub, 10 Dec 2026) to the release
version and update NEWS.md. - \[ \] Submit with
`devtools::submit_cran()`.

Do section 1 before submitting.

------------------------------------------------------------------------

## 3. Smoother installation for students

**From the handoff:** “Make installation smoother for students.”

**Already done:** -
[`install_r4np()`](https://ddauber.github.io/r4np/reference/install_r4np.md)
redesigned in 1.2.1: uses `pak`, installs only missing or outdated
packages, falls back to
[`install.packages()`](https://rdrr.io/r/utils/install.packages.html),
works on Linux, and reports what happened. - README recommends
installing r4np from R-universe (commit 6924c90). - R-universe badge
added (commit a3f9907).

Still to decide: - \[ \] What else counts as “smoother”? Possible next
steps: a CRAN release (so `install.packages("r4np")` works, see section
2), clearer instructions in the book’s installation chapter, or testing
[`install_r4np()`](https://ddauber.github.io/r4np/reference/install_r4np.md)
on a fresh student machine (Windows without Rtools, macOS without Xcode
tools). - \[ \] If tidycomp becomes part of the teaching workflow
(section 1), add it to
[`install_r4np()`](https://ddauber.github.io/r4np/reference/install_r4np.md)
once it can be installed reliably.

------------------------------------------------------------------------

## Decided to leave as is (5 Dec 2026)

Found while checking the dataset docs, and deliberately not changed:

- `halloween`: the `@source` (“Ripped from the dying hands of the
  Pumpkin Lord”) is an intentional joke: the plotted data shows a
  pumpkin. Do not change it, and do not mention the pumpkin in the docs.
- `swm`: `work_experience` ranges from 37 to 59 “years”.
- `hie`: some `high_blood_pressure` and `mental_health_conditions`
  values are above 100% (e.g. Lancaster). They come from the ONS source.
- `wvs_waves`: the `country` factor keeps an empty `USA` level.
- `eqls`: `country_name` is missing for 7,130 rows that have an
  `iso_code`.
