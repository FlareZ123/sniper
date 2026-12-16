# Exact cap-five profile filter at orders 25 and 26

**Status:** exact finite reduction in the five-defect-edge profile model; independent mathematical review is still pending. This is not an unrestricted lower-bound proof.

## Setup

Let (H) be the complement of a graph whose independence polynomial is divisible by
(F(x)=x^4+3x^2+1). Fix a maximum clique (K) of (H), with
(|K|=r), and order the (t=N-r) vertices outside (K). The existing
(m=5) defect-profile model represents each outside vertex by a type
((a,F_v)), where (F_v) is the non-isolated part of its later-neighbour
defect graph and has at most five edges. The root condition gives the exact
four-coordinate profile equation, while the five positional Hall inequalities
supply the additional coordinates used by the pivot certificates.

The verifier reuses the 41 exact defect shapes, support directions, and
nine-dimensional pivot bases in
`sims/golden-ratio-hall-five-agent12.py`. Support gaps are checked with
rational arithmetic. For pivot cases, the remaining slack equation is an
unbounded nonnegative coin problem. The verifier decides it exactly by
shortest paths modulo the least positive slack denomination; after dividing
by the common gcd, a target (S) is representable precisely when the
shortest representable value in residue class (Smod m_0) is at most (S).

## Exact restriction

The following clique sizes are excluded for a maximum-clique-ending ordering
whose later-neighbour defect graphs all have at most five missing edges.

| Order (N) | Excluded (r<N) | Not excluded by this filter |
|---:|---|---|
| 25 | (1!-!11, 14, 18!-!24) | (12,13,15,16,17) |
| 26 | (1!-!10, 19!-!25) | (11!-!18) |

The case (r=N) is trivially impossible because the exterior is empty and the
profile equation has nonzero target. The pivot cases are:
- (N=25): (r=10) has negative dual slack budget; (r=11,14) have
  unattainable exact slack budgets; (r=12,13,15,16) are not excluded by
  those pivot certificates.
- (N=26): (r=10) has negative dual slack budget; (r=11,ldots,16)
  have attainable slack budgets and remain open to this filter.

The support-direction checks additionally exclude (r=1,ldots,9) at both
orders, (r=17,ldots,24) at order 25, and (r=19,ldots,25) at order 26.

## Mathematical significance and limits

The existing cap-four theorem excludes defect cap at most four through order
30. This calculation therefore narrows the cap-five branch at orders 25 and
26 to the displayed clique sizes. It does **not** show that any remaining
profile is realizable, and it does not address defect cap six or greater.
Consequently it does not change the unrestricted order interval (23!-!27)
or establish a new minimum.

Reproduce with:

```bash
python3 sims/golden-ratio-cap5-order25-26-agent106.py
```

The script asserts the displayed classification and prints the exact support
gaps and slack-budget outcomes. Its only nonstandard dependency is the
neighbouring repository script, which itself uses the Python standard
library.
