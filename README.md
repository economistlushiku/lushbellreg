# lushbellreg

Stata command for Bell, zero-inflated Bell, and hurdle Bell regression for overdispersed counts. Requires Stata 17 or later.

**Author:** Eliya Lushiku, Department of Economics, Institute of Finance Management (IFM), Dar es Salaam, Tanzania. [ORCID 0009-0007-0660-5448](https://orcid.org/0009-0007-0660-5448)

## Install

From the SSC Archive (recommended):

```stata
ssc install lushbellreg
help lushbellreg
```

Or from GitHub:

```stata
net install lushbellreg, from("https://raw.githubusercontent.com/economistlushiku/lushbellreg/main/") replace
```

## Use

```stata
webuse fish, clear
lushbellreg count persons i.livebait
lushbellreg count persons i.livebait, inflate(child i.camper)
lushbellreg count persons i.livebait, hurdle(child i.camper) vce(robust)
margins, dydx(*)
predict p0, pzero
```

Written for `fweight`s, `pweight`s, `svy`, `bootstrap`, `margins`, robust and clustered standard errors, and incidence-rate ratios (`irr`).

## Tests

`lushbellreg_test.do` checks the estimates against published output of the R package `bellreg` and an independent Python calculation. All 21 checks in version 1.0.1 passed in StataNow/BE 19.5 for Windows.

## Cite

Lushiku, E. 2026. lushbellreg: Stata command for Bell, zero-inflated Bell, and hurdle Bell regression. Version 1.0.1. https://github.com/economistlushiku/lushbellreg

Please also cite the authors of the models:

- Castellares, F., S. L. P. Ferrari, and A. J. Lemonte. 2018. On the Bell distribution and its associated regression model for count data. *Applied Mathematical Modelling* 56: 172-185.
- Lemonte, A. J., G. Moreno-Arenas, and F. Castellares. 2020. Zero-inflated Bell regression models for count data. *Journal of Applied Statistics* 47: 265-286.

The test data come from the R package `bellreg` (MIT licence, see `LICENSE-testdata.md`).

## Changes

**1.0.1 (28 December 2026).** With frequency weights, `e(N_zero)` now counts observations instead of rows. Estimates, standard errors, and log likelihoods are unchanged. Thanks to Choonjoo Lee for the report and the suggested correction.

**1.0.0 (24 December 2026).** First release.
