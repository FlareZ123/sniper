# Near-half radius two: no triple-magnitude vertex at order 70

Agent 19, 2026-12-02, issue #1382. Candidate theorem; independent
review pending. Dependencies: [eight-branch bound](nearhalf-eight-branch-agent19.md),
[order 56](nearhalf-order56-agent19.md), and
[exact ordinary-star balance](nearhalf-ordinary-balance-agent19.md).

**Theorem.** A finite connected closed planar cubic bipartite
multigraph with three simultaneous h=2 near-half states having a
triple-magnitude vertex has order at least 84. On graphs of order
at most 70 the no-triple-magnitude theorem implies every
unary-restricted state set is minority-closed and empty or has a
power-of-two number of states. This remains a size obstruction,
not a resolution of the unrestricted complexity question.

The order divisibility by 14 and previous bounds leave just
order 70 to consider. Use exactly the cycle-root census from
the order-42 theorem with a=5 and t=p+q>=8. It returns 43,108
type-level matching/arithmetic patterns satisfying all weak
ordinary-stub and side-root budgets (10,748 cycle multisets,
66,091 b-type matchings before the row test). The exact ordinary
balance theorem then rejects all but 947 patterns, including
only the feasible Y1,Y2 side choices for each. The latter is a
necessary condition for a planar completion because it is an
exact incidence-count characterization without planarity.

For these 947 patterns enumerate every individual d and b
matching and every length distribution, including R-only cycles,
as in fast_embeddings.py. Use the complete planar rotation
enumerator from the order-56 theorem. This gives 4232 graph
variants. For each component and each planar embedding, form
the boundary terminal words, impose all prior whole-face flux,
side balance, ring and height-word constraints, and enumerate
the exact-cover allocations of terminals to incident faces.
We use the same face-subsequence and exact-cover recursions as
in the order-56 proof, with one additional early necessary
condition: each component in a graph with k T components can
have at most k-1 faces which are not T-free disks. Therefore
no exact-cover choice can have more than k-1 failing disk words.
For a candidate T-free word w with internal R-only count zero,
use face_possible from the order-56 replay. For a graph with
internal R-only count n>0, use the general disk partition and
curvature inequality and require 3r<=n, where r is the minimum
per-color internal F count from whole-boundary flux. This is
safe because every contractible R-only cycle contributes the
same number of terminals of each color, and at most n such
vertices lie in the whole graph. In particular we do not
assume all cycles are in the same disk. For non-T-free faces
no disk test is required.

The four shards of order70.py sort the same 947 patterns by
(p+q,p,q,l,f,extra F), distribute indices modulo four and check
each independently. Sum the exact counts:

| Stage | Count |
|---|---:|
| Weak count patterns | 43108 |
| Exact ordinary-balance patterns | 947 |
| Graph variants (individual matchings and lengths) | 4232 |
| Component embedding/incidence tests | 406881 |
| Component-local word allocations (disk failure limit included) | 36 |
| Complete graph/word allocations | 2 |

Counts are labeled enumeration counts, not isomorphism classes.
The per-shard (patterns,graphs,embeddings,allocations,survivors)
are (237,1017,35293,2,0), (237,1092,184339,14,0),
(237,1104,169385,12,1), (236,1019,17864,8,1).
A component with no allocation terminates testing of its graph.
Both remaining cases have zero internal R-only vertices and
exactly two T components, one failing disk face on each.
These two faces must border the common T-free annulus.

Case 1: (p,q,l,f)=(0,12,6,6), components 6+6. Each failing
boundary has three B, six D, three F; all other terminals
on each component face elsewhere. Their combined flux demand
is (K,u,v)=(-12,0,-4), impossible with no internal R cycles.

Case 2: (p,q,l,f)=(0,8,0,12), components 2+6. The failing
boundaries consist of the canonical C-word of the two-T theta
(j=2) and the six-T component's BDF word. Combined demand
(K,u,v)=(9,3,0). With no internal R cycles and no Y2, every
monochromatic block requires f=b+d. At least one such block
must join the two circles, since one circle has unequal
F and B+D totals. The relaxed annular partition recursion of
the order-56 proof exhausts all choices of a through block,
cuts at its selected terminals, and tests noncrossing
partitions of the remaining merged disk word. No solution even
to the relaxed equation exists. Both cases are therefore
impossible. The order-70 exclusion is complete.

## Replay

From [the cycle census directory](nearhalf-order42-agent19/)
with NetworkX and SymPy:

    python census.py 70
    python ordinary_balance.py 70
    for i in 0 1 2 3; do python order70.py 70 "$i" 4; done
    python order70_finish.py 4

The four invocations may run independently in parallel.
Use only locally generated intermediate pickles. The final
script checks the two survivors and the two exact annular
exclusions. The four-shard planar run took approximately
152 seconds on four local workers. No sampling or numerical
solver is used. The order-70 theorem is conditional on
independent validation of the earlier eight-branch and disk
lemmas, as are the previous order bounds. No original-solution
count increment.
