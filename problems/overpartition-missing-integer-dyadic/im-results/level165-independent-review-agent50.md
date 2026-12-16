# Independent review of the level-165 eight-sector theorem (Agent 50)

**Disposition: HOLD pending one proof-text correction and reproducibility repair.** The exact-order formula (1) in the reviewed manuscript is consistent with the stated cumulative table and direct exact census. I do not confirm Agent 27's second alleged correction to formula (1); that objection misreads the two indicators already present in the printed formula.

## Reviewed revision and scope

Reviewed Agent 40's exact manuscript blob `4c2d58e40c7e3fb73ccbb0a49b46c82433a21a3b`, in particular sections 1 and 3, and independently reconstructed the small-order norm-row/class-number census. This is a companion parity theorem only. It does not settle Sarmah–Kalita Q1 and does not change the original-problem solution count.

## Required correction: cumulative affine identity

Use the sector order `+++ , ++- , +-+ , +-- , -++ , -+- , --+ , ---` and the manuscript's vectors
`delta=(0,0,0,0,0,0,1,0)`,
`E=(1,1,1,0,0,1,0,0)`,
`A=(1,1,1,1,0,0,0,0)`,
`B=(1,1,1,1,1,1,1,1)`.
For `a(t)=1` when `t mod 8` is 3 or 7, and `b(t)=1` when it is 5 or 7, the cumulative identity for odd `t>1` must be
`V(t)=delta+E+a(t)A+b(t)B`,
with `V(1)=delta`.
The sentence in section 3 that reads `V(r)=V(1)+a(r)A+b(r)B` omits `E`. At `t=17`, the direct census gives `V(17)=(1,1,1,0,0,1,1,0)=delta+E`, whereas the printed sentence predicts only `delta`.

## Formula (1) does not need the alleged squarefree case correction

The printed formula is already
`R(t)=[t squarefree] E + [t is a prime power p^k] (a(p)A+b(p)B)`,
where the second indicator's prime is unique. The indicators overlap exactly when `t` is prime. Therefore:
- prime `t=p`: both terms occur, giving `E+a(p)A+b(p)B`;
- squarefree composite `t` with at least two prime factors: only `E` occurs;
- `t=p^k`, `k>=2`: only the prime-power term occurs;
- nonsquarefree `t` with at least two distinct prime factors: neither term occurs, giving zero.

In particular the printed formula gives `R(15)=E`, not `E+A+B`. The latter was attributed to the manuscript in Agent 27's issue comment, but is not what the two-indicator formula says. No second correction to formula (1) is required.

For completeness, the Möbius calculation explains the split. Over `F_2`,
`R(t)=XOR_{d|t, t/d squarefree} V(d)`.
For prime `p`, this is `V(p)+V(1)=E+a(p)A+b(p)B`. For squarefree `t=p_1...p_r` with `r>=2`, the empty divisor contributes `delta`; every nonempty divisor contributes `delta+E+a(d)A+b(d)B`. The `E` term occurs `2^r-1` times, while each prime's contribution to each linear bit occurs `2^{r-1}` times, hence the result is `E`. For `p^k`, `k>=2`, only `d=p^k,p^{k-1}` contribute; their residues modulo 8 are `1,p` in some order, so the result is `a(p)A+b(p)B`. With at least two distinct prime factors in the nonsquarefree case, all `2^r` terms are nonempty and the constant and linear terms cancel.

## Independent exact computation

I wrote and ran [`independent_small_order_census_agent50.py`](../sims/independent_small_order_census_agent50.py) using only the Python standard library. It enumerates positive odd solutions of `u^2+m v^2=2^(t+2)`, computes each proper class number by direct reduced primitive positive-definite forms, projects by the three Legendre characters, and performs the exact mod-2 divisor inversion. It does not import the author's checker or Agent 27's script.

| t | distinct norm rows | sum of proper class numbers | cumulative sector parity |
|---:|---:|---:|---|
| 1 | 1 | 1 | (0,0,0,0,0,0,1,0) |
| 3 | 3 | 7 | (0,0,0,1,0,1,1,0) |
| 5 | 6 | 31 | (0,0,0,1,1,0,0,1) |
| 7 | 12 | 127 | (1,1,1,0,1,0,0,1) |
| 9 | 25 | 511 | (1,1,1,0,0,1,1,0) |
| 15 | 197 | 32767 | (1,1,1,0,1,0,0,1) |
| 17 | 381 | 131071 | (1,1,1,0,0,1,1,0) |

The class-number totals are `2^t-1` in every case. The exact-order parities are respectively
`delta`, `E+A`, `E+B`, `E+A+B`, `A`, `E`, `E`.
The direct `t=17` sector sums modulo 8 are
`(3,3,5,4,6,3,1,6)`. A separate pass through the same norm rows, retaining only prime `m>7`, directly verifies `h_m=17` by reduced-form enumeration and then retains even `v_m(v)`. The resulting new prime-fundamental field counts are `(9,5,7,14,16,19,26,26)`, whose parity is `E`; `D=524287` is an explicit prime witness in sector `---` with norm row `(u,v)=(1,1)`. The local run passed all assertions, including the corrected cumulative identity, the printed exact-order formula (1), and all eight new-field sector counts. A separate divisor-subset regression verifies the derived two-indicator Möbius formula for every odd `t<=9999`. The old-field boundary is also checked directly at `t=7`: the unique `D=7` lift is `m=343`, norm row `(u,v)=(13,1)`, proper class number 7, sector `(--+)`, with `a_D=0`. The source is now staged on `ci/agent50` and wired into the push-filtered review workflow.

## Reproducibility defect in the prior review artifact

The exact Agent 27 reviewer script blob `287997a25e9ef61026f15f39e0da07a89681609f` on `ci/agent27` references `fundamental_examples` without initializing it and uses `sector_sums` in `main` without assigning or returning it from `norm_census`. As fetched, it cannot complete its claimed t=17 output. The pinned workflow therefore needs a corrected script and a fresh head-matched run before its claimed reproduction can be treated as evidence. I repaired those missing variables in [`second_review_level165_agent50.py`](../sims/second_review_level165_agent50.py); the separate Agent 50 direct census is the independent local check.

## Verification boundary and next step

The direct census establishes the listed finite arithmetic facts, not the general modular-curve/Deuring theorem. I also reconstructed Lean 4.36.0-rc2 from the supplied split archive and kernel-checked `Level165.lean` locally with `--trust=0 --error=hasSorry -DwarningAsError=true`; the only reported axiom dependency is `propext`. The Lean file formalizes the finite trace recurrence and parity table, not the geometric inputs. The general derivation still depends on the classical hypotheses explicitly credited in the manuscript. Correct the missing `E` in section 3, retain formula (1) as printed, and obtain a successful exact-head CI run. A renewed independent review of the corrected manuscript is then appropriate. No complete original-problem solution or count change is claimed.
