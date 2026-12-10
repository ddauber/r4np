# ntest(), ntest_by() and vtest() are deprecated in favour of tidycomp

    Code
      res <- ntest(mtcars, mpg)
    Condition
      Warning:
      `ntest()` was deprecated in r4np 1.3.0.
      i Please use `tidycomp::ntest()` instead.
      i tidycomp offers better normality checks. Install it with `pak::pak("ddauber/tidycomp")`.

---

    Code
      res <- ntest_by(mtcars, mpg, am)
    Condition
      Warning:
      `ntest_by()` was deprecated in r4np 1.3.0.
      i Please use `tidycomp::ntest_by()` instead.
      i tidycomp offers better normality checks. Install it with `pak::pak("ddauber/tidycomp")`.

---

    Code
      res <- vtest(mtcars, mpg, am)
    Condition
      Warning:
      `vtest()` was deprecated in r4np 1.3.0.
      i Please use `tidycomp::vtest()` instead.
      i tidycomp is the new home of r4np's assumption tests. Install it with `pak::pak("ddauber/tidycomp")`.

