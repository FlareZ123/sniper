# Conditioning the graph bound on the component radical rank

This supplement records the finite-certificate integration of the exact
component diagonal theorem. The first implementation conditions only
incompatible `oo` classes with `o>=4`; all other classes retain the
previous exact metadata and graph bounds.

## The disjoint matching cells

Fix `(N,l,o,C)` with category `oo`, `o>=4`, and `d=N-l+2`. Both marks are
odd, hence active, so `q=0`. Let `J=j`, let `T_j` count the marked matching
class, and let `S_j` count those whose B-marked component has the marked
edge as its unique cross edge. Write `a0=N/2-C/2` and
`r=N-d-rank_even_kernel(o,oo)`.

For a cross mark the three original metadata cells are:

| Right nullity | Common nullity | Total count |
|---|---:|---:|
| `a0` | `j` | `T_j` |
| `a0+1` | `j` | `T_j-S_j` |
| `a0+1` | `j+1` | `S_j` |

For each exact radical rank `c=0,1`, the corresponding counts are,
respectively, `rank_distribution(...,c,'cross',a1=False)`,
`rank_distribution(...,c,'cross',a1=True)` minus the special distribution,
and `rank_distribution(...,c,'special',a1=True)`, at index `j`.

Subtracting those two exact counts from each total gives the disjoint
tail `c>=2`. Every subtraction is checked nonnegative. For a noncross
mark there is one cell `(a0,r,j)` of count `2T_j`; the exact-rank
`kind='same',a1=None` distribution already counts both orientations.

These are joint cells in right nullity, common nullity, and radical rank.
No marginal independence is used. Their sum recovers each original cell
before any Hamiltonian feasibility bound. `test_radical_metadata117.py`
verified this collapse for all 242 inherited cells at `N=4,6`.

## Graph bounds in each cell

The component theorem proves that `c=0` gives the zero radical form and
every positive rank gives a nonalternating diagonal radical form.
`diagonal_radical_bounds117.py` therefore uses:

| Restriction rank cap | Bound with the original radical rank fixed |
|---:|---|
| 0 | `hyper_fixed`, with alternating type exactly when `c=0` |
| 1 | `constrained_fixed` |
| 2 | `bridge_fixed`, retaining the original radical type |
| 3 | `odd_three_fixed` |
| 4 | `lowrank_fixed`, retaining the original radical type |

Every bound is minimized with the inherited averaged-section and
annihilator bounds. Higher restriction caps retain those inherited bounds.
For a tail cell, maximize over every `2<=c<=r-s`; no monotonicity of the
rank-conditioned bounds is assumed. The common kernel is contained in the
kernel of the radical restriction, so `c<=r-s` is necessary.

The separate `c=1` cell matters: a constrained diagonal correction sends
both `c=0` and `c=1` to corrected alternating radical rank zero. In the
dominant tested odd-cap cells their upper bounds coincide, whereas the
`c>=2` bounds can be orders of magnitude smaller.

## All-rank integer sum

`run_diagonal117.py` copies the established exact-metadata runner and adds
the above partition. It applies the uniform Hamiltonian completion cap
to each matching cell, takes the integer floor, and groups identical
metadata. The component parity conditions are intrinsic to the rooted
colored matching and chosen orientation, so the same conditional cap
remains valid.

The runner retains the inherited graph bound and only requests the
additional rank-conditioned bound when the cell exceeds its refinement
threshold. Small cells remain in the sum with a valid earlier bound.
Finally, the inherited marked-rank census is allocated to cells in
decreasing graph-bound order. No cell or rank is omitted by the threshold.

The focused command launched for the new principal band was:

```text
python -u run_diagonal117.py 45 --g 1 --first 73 --last 77 --bridge-cap 4 --max-l 19 --coarse-threshold
```

For this band no participating matching bin has `l>90-73+2=19`, so the
table truncation preserves every relevant exact coefficient. An earlier
untruncated attempt was interrupted before any rank result was produced.
Its complete integer results and source manifest are recorded separately.
An existence claim requires the full all-rank numerator to be below the
exact denominator; a successful partial band alone is insufficient.
