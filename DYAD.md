# StatsFuns for the Dyad distribution

This branch is `StatsFuns` v1.5.2 as the Dyad distribution ships it.
It differs from the upstream release in two ways:

- It carries three upstream fixes from StatsFuns v2 that the
  distribution needs while it is pinned to v1.5.2.
- It does not depend on the GPL-licensed Rmath library. The functions
  upstream implements through Rmath throw an `UnavailableFunctionError`
  instead.

Its version is `1.5.2+dyad.1`. The build metadata tells it apart from
upstream's 1.5.2 while still satisfying exact `= 1.5.2` compat bounds.

## Backports

Cherry-picked from upstream, with `-x`:

| Upstream change | Why it is here |
| --- | --- |
| JuliaStats/StatsFuns.jl#197 | pure-Julia `nbinom` pdf and cdf, which v1.5.2 takes from Rmath |
| JuliaStats/StatsFuns.jl#188 | removes the `RFunctions` submodule, which the Rmath removal builds on |
| JuliaStats/StatsFuns.jl#221 | `signrank` and `wilcox` returned invalid probabilities for large samples |

Two of them needed changes to apply on v1.5.2:

- JuliaStats/StatsFuns.jl#188 also bumps `version` to `2.0.0`; the
  cherry-pick keeps 1.5.2.
- JuliaStats/StatsFuns.jl#221 adds `logabsbinomial` to a
  `SpecialFunctions` import list that upstream had extended with `erf`
  in the meantime; the cherry-pick leaves `erf` out.

When rebasing onto a v2 release that contains them, git drops them as
already applied. If one conflicts instead, skip it.

## Patches

| Commit subject | What changes for users |
| --- | --- |
| drop the dependency on the GPL-licensed Rmath | the functions listed below throw an `UnavailableFunctionError` |
| set the version to `1.5.2+dyad.1` | — |

74 functions throw directly, because upstream implements them through
Rmath. Six more are pure Julia but call one of those, so they throw
too. What that means for `Distributions` 0.25.131:

| Functions | Effect in `Distributions` |
| --- | --- |
| all `nbeta*`, `nchisq*`, `nfdist*` and `ntdist*` | every function of `NoncentralBeta`, `NoncentralChisq`, `NoncentralF` and `NoncentralT` that is passed through to StatsFuns throws; `rand` still works |
| all `hyper*` and `srdist*` | the density, distribution and quantile functions of `Hypergeometric` and `StudentizedRange` throw, and so does their `rand` |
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
available function against it, and `test/unavailable.jl` checks that
every unavailable one throws.

## Moving to a newer upstream release

1. Rebase the commits onto the new upstream tag. The backports drop
   out once the tag contains them.
2. Where a patch conflicts, redo it by hand from the "Redo on rebase"
   steps in its commit message.
3. Run the test suite.
4. Point the distribution at the rebased branch and check its license
   report: `Rmath` and `Rmath_jll` must not be back.
