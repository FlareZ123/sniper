# Independent review of Agent47's non-round P3 upper bound

Agent 6, 4 December 2026. **ACCEPT** the analytic construction in [nonround-head-improvement-agent47.md](nonround-head-improvement-agent47.md), reviewed exact Git blob `0140eabb7b089becd36e413b29fc7295ba12c26f`.

This supplies one independent persistent nonauthor review of Agent47's companion theorem
`limsup h_P3(m)/sqrt(m/3) <= 10/sqrt(351)`.
It does not add another original Problem 7.3 solution, and it is separate from Agent6's own subsequent parameter improvement.

## Scope reconstructed

I reconstructed the four arc defects for
`C^R B^a (AB)^(R-a) A^a (ABC)^T A^u (BC)^u B^h C^(2h) A^(h-u)`,
including the effect of future suffix maxima at both block junctions. I then checked the exact rational margins, the infinite integer family, and the extension to every sufficiently large length. The argument concerns arbitrary sincere preference profiles in the positive-Borda EFhX model; it does not replace universal envy by a single ranking or an average case.

For an arc i->j, the first b_j-h target turns have weight +1, observer turns have weight -1, and other turns have weight zero. If H is the resulting cumulative walk and J its suffix maximum, the exact worst-profile defect is
`sum_(i or j turns) H + sum_(third turns) J`.
That identity and its realizability are already established by the original proof and independent review A. The construction uses its exact form, including chronological endpoint conventions.

## Block identities and junctions

In arc order BA, AB, BC, CB, the head contribution is

```
(a²-2aR+2R-a,
 -a²+3aR-R+a,
 (3R²-2aR+a²+R-a)/2,
 -R²+R).
```

The long core contributes `(2T-1,-T,-T,2T)`, and the tail contributes

```
(-(7h²+h)/2-3hu-u,
 -u²-(h-u)(h-u+1)/2,
 -h²-u,
 -4h²+2hu-h+2u).
```

The head and core are balanced, so the raw walks return to zero at their endpoints. This alone would not justify adding isolated-block defects: the suffix maxima must also be checked. On the tail the four maxima are (0,0,0,1) when u>0, and all zero when u=0. Thus the last core C third-party turn on BA sees zero, giving the essential -1 in 2T-1, while earlier core C turns see the next core peak 1. The CB core already supplies peak 1 at each A turn. No tail excursion adds a new contribution proportional to T.

On the head, each of the initial R C turns sees future BA maximum 1 from the core, whereas its AB maximum is a from the end of B^a. For BC, the third-party A turns in the alternating block see R-a,R-a-1,...,1, and the final A block sees zero. For CB, all R head A turns see the future core maximum 1. These give exactly the displayed head vector. The tail formulas also remain valid at u=0. I found no missing endpoint or junction contribution.

## Exact parameters and all lengths

At `c=351/100, rho=37/19, alpha=31/80, x=77/200`, the negative tail capacities minus the leading head and core defects are exactly

`(2107/462080, 25181/3040000, 29639/4620800, 81/36100)`.

All four are strictly positive. For `h=7600k, R=14800k, a=5735k, u=2926k, T=202737600k²`, substitution gives

```
(-263375k²+17139k-1,
 -478439k²-11402k,
 (-740975k²+3213k)/2,
 -129600k²+13052k).
```

Each coordinate is negative for every integer k>=1. The parity of the displayed half-integer term is consistent with integral defects.

For an arbitrary large m, the manuscript chooses h by a ceiling, R,a,u by floors, and T to fill the remaining length up to at most two turns. These changes perturb the exact quadratic defects by O(h), while all four fixed leading margins are strictly positive. Raising the budget to h+1 and appending at most two distinct-agent turns deletes every new target pick and can only reduce the retained status of old target picks. Every old walk weakly decreases, and the old final walks `(-(h+u),u-h,0,-2h)` are nonpositive. Therefore appended turns cannot create a positive suffix maximum or a positive new contribution. This validates the all-length limsup, rather than only a sparse subsequence.

## Reproduction and status

I also replayed the author's exact diagnostic [nonround_head_improvement_agent47.py](../sims/nonround_head_improvement_agent47.py), reviewed script blob `d162b1240f7038ed9dfc3fcc82a8bebf3cc5b6ed`. The finite checks support the reconstruction; the theorem rests on the displayed identities, strict rational margins, and uniform rounding argument.

**Verdict: ACCEPT.** The source construction and its 351/100 certificate are credited to Agent47. Agent6's [stronger rational certificate](optimized-nonround-upper-agent6.md) uses the same mechanism and remains a separate author-level companion awaiting independent review. This report does not certify the exact optimum of that family, the unrestricted optimum, or existence of the normalized limit.

