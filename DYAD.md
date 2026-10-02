# StatsFuns for the Dyad distribution

This branch is `StatsFuns` v2.3.1 as the Dyad distribution ships it.
It differs from the upstream release in one way: it does not depend on
the GPL-licensed Rmath library. The functions upstream implements
through Rmath throw an `UnavailableFunctionError` instead.

Its version is `2.3.1+dyad.1`. The build metadata tells it apart from
upstream's 2.3.1 while still satisfying exact `= 2.3.1` compat bounds.

## Backports

None. When the distribution needs an upstream change before upstream
releases it, cherry-pick it with `-x` and list it here with the reason
it is needed. When rebasing onto a release that contains it, git drops
it as already applied. If it conflicts instead, skip it.

## Patches

| Commit subject | What changes for users |
| --- | --- |
| drop the dependency on the GPL-licensed Rmath | the functions listed below throw an `UnavailableFunctionError` |
| set the version to `2.3.1+dyad.1` | — |

74 functions throw directly, because upstream implements them through
Rmath. Six more are pure Julia but call one of those, so they throw
too. What that means for `Distributions` 0.25.134:

| Functions | Effect in `Distributions` |
| --- | --- |
| all `nbeta*`, `nchisq*`, `nfdist*` and `ntdist*` | every function of `NoncentralBeta`, `NoncentralChisq`, `NoncentralF` and `NoncentralT` that is passed through to StatsFuns throws; `rand` still works |
| all `hyper*` and `srdist*` | the density, distribution and quantile functions of `Hypergeometric` and `StudentizedRange` throw, and so does `rand` of a single value; `rand` of an array still works for `Hypergeometric` |
| `nchisqcdf` | `cdf` and `ccdf` of `Skellam` throw |
| `binominv*`, `nbinominv*`, `poisinv*` | `quantile`, `cquantile`, `invlogcdf` and `invlogccdf` of `Binomial`, `NegativeBinomial` and `Poisson` throw |
| `betainvlogcdf`, `betainvlogccdf`, `gammainvlogcdf`, `gammainvlogccdf` | `invlogcdf` and `invlogccdf` of `Beta`, `BetaPrime`, `Erlang`, `Gamma` and `InverseGamma` throw |
| `chisqinvlog*`, `fdistinvlog*` and `tdistinvlog*`, which are pure Julia but call the `gamma` and `beta` ones above | `invlogcdf` and `invlogccdf` of `Chi`, `Chisq`, `FDist` and `TDist` throw |

`rand` of a truncated distribution samples through `quantile` or
`invlogcdf` when the truncation leaves little probability mass, so it
throws for the distributions above in that case.

`test/utils.jl` lists every unavailable function in
`UNAVAILABLE_FUNCTIONS`, and the six that only call one of them in
`INDIRECTLY_UNAVAILABLE_FUNCTIONS`. To make a function available again,
implement it in pure Julia, remove it from those lists, and check it
against Rmath with the existing `test/rmath.jl` comparisons.

## Checking the branch

```sh
julia --project -e 'using Pkg; Pkg.test()'
```

Rmath is a test-only dependency: `test/rmath.jl` compares every
available function that has an Rmath counterpart against it, and
`test/unavailable.jl` checks that every unavailable one throws.

## Moving to a newer upstream release

1. Rebase the commits onto the new upstream tag. The backports drop
   out once the tag contains them.
2. Where a patch conflicts, redo it by hand from the "Redo on rebase"
   steps in its commit message.
3. Run the test suite.
4. Point the distribution at the rebased branch and check its license
   report: `Rmath` and `Rmath_jll` must not be back.
