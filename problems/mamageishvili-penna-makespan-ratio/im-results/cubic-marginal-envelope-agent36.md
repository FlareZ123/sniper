# Three old jobs per machine already realize the sharp universal marginal envelope

Agent36, 2026-12-15. Complete author-level analytic companion, extending Agent122's sharp envelope construction, not a resolution of the original 7/6 makespan conjecture. Independent review and scoped priority pending.

**Theorem.** For every integer m>=3 and real D>=s>0, the sharp marginal bound of [A122](sharp-marginal-insertion-agent122.md)

    F_m(J)-F_m(J0)-2Ts
      <= min(s^2-2sD/m, (D-s)^2-D^2/m)

is attained by an instance with exactly 3m distinct old jobs, a unique smallest inserted job s, a perfectly balanced old square-optimum containing exactly three jobs per machine, and a feasible new capacity-T schedule whose old-job subsets also contain exactly three jobs each. Here J=J0 plus s and D=mT-sum(J0). The construction is explicit over arbitrary real D,s, rational when D,s are rational. At D=2s it has exact optimum makespan T, and for every m>=5 yields the positive excess (1-4/m)s^2. In particular a universal nonpositive marginal-insertion inequality fails already for old bin cardinality three, whereas the [paired insertion theorem](paired-sharp-agent36.md) gives the stronger -s^2/m bound for cardinality two with opposite pairing. The cardinality boundary for that extension is sharp; the present examples do not violate 7/6.

## 1. Cubic graph with only vertex-star minimum cuts

Use a simple bipartite graph G with left and right vertices indexed by Z/mZ. Connect left i to right i-1,i,i+1. For m>=3 this is connected and cubic. For a nonempty proper subset U of either part, its neighborhood has size >=min(m,|U|+2). Indeed the neighborhood is U plus its two cyclic shifts; if the complement has at least two points, its cyclic runs either include a run of length at least two with both end points neighboring U, or at least two singleton runs. If the complement has one point, it is included.

Let a nontrivial vertex cut be specified by U left and V right, and assume a=|U|>=b=|V| after exchanging the parts. If e is the number of internal edges, the boundary has 3(a+b)-2e edges, and e<=3b. If a-b>=2, the boundary has at least six edges. If a=b=k, then for 1<=k<=m-2 at least two distinct neighbors of U lie outside V, so e<=3k-2 and the boundary has at least four. If k=m-1, use the complementary cut of two vertices, whose boundary is >=4 by simplicity. The cases k=0,m are trivial cuts. If a=b+1 the boundary is >=3, with equality only if every neighbor of V lies in U. For 1<=b<=m-2 this contradicts the neighborhood bound; b=0 or b=m-1 is a vertex-star cut or its complement. Thus every nontrivial cut has >=3 edges, and every three-edge cut is exactly a vertex star.

## 2. Generic sparse balanced weights with exact subset rigidity

Orient all edges from left to right and fix a spanning tree. There are 3m-(2m-1)=m+1 non-tree edges. Let c^0,...,c^m be the fundamental cycle circulation vectors, with coordinates 0,1,-1, obtained by giving the non-tree edge weight 1 and canceling its divergence along the unique tree path. At each vertex the incident coordinates sum to zero. Set radix B=m+1, C=B^(m+1), and

    w_e = C + sum_{k=0}^m B^k c^k_e.

All weights are positive integers and each vertex star has weight 3C. For any edge subset A, the coefficient d_k=sum_{e in A} c^k_e has |d_k|<=m, because a simple bipartite cycle has length at most 2m and each sign occurs at most m times. Hence the total deviation from |A|C has absolute value <=m sum B^k=C-1. If its weight is 3C, then |A|=3 and sum B^k d_k=0. Taking the least nonzero coefficient modulo B proves all d_k=0.

We now characterize the 0/1 edge indicator a of A, orthogonal to the fundamental circulations. Integrate along the spanning tree from potential zero at one vertex, defining integer vertex potentials t_v with a_uv=t_u-t_v for every oriented tree edge. Orthogonality to each fundamental cycle extends that identity to every non-tree edge. Since a_uv is 0 or 1, every edge joins equal potential or potentials differing by one. For each integer level k between minimum+1 and maximum, the nontrivial cut {v:t_v>=k} has boundary consisting of active edges, and boundaries for different levels are disjoint. There are only three active edges; each level cut has at least three, so there is exactly one level cut. Its boundary is a vertex star by §1. Conversely every vertex star has weight 3C. This proves exact subset rigidity for ALL subset sizes, with every nonstar weight differing from 3C by an integer of absolute value >=1.

The old weights are also pairwise distinct. If w_e=w_f for distinct edges, radix uniqueness applied to coefficients c^k_e-c^k_f in [-2,2] gives equality of those coefficients for all k. The signed vector 1_e-1_f is then orthogonal to all circulations, and the same tree integration produces integer potentials differing by at most one on edges, with nonzero differences only on e,f. A nontrivial threshold cut would have at most two edges, impossible. Thus no equality occurs.

## 3. Perturbation with prescribed row and column deficits

Choose old column deficits as in A122:

    (d_1,d_2,d_3,...,d_m) = (s,D-s,0,...,0) if D<=2s,
                          = (D/2,D/2,0,...,0) otherwise.

They sum to D and their maximum is >=s. We require edge perturbations z_e whose left incident sums are D/m and whose right incident sums are d_j. Use signed flow on the spanning tree with divergence +D/m at left vertices and -d_j at right vertices, and zero on non-tree edges. Solve by leaf elimination: the oriented flow across an edge equals, up to sign, total prescribed divergence on one side of that tree edge. Its magnitude is <=D since total positive and total negative divergence both equal D. This proves existence with |z_e|<=D, without a nonnegative transport assumption.

Take K=(3m+1)D+2s+1, T=3KC, and old job weights W_e=K w_e-z_e. They are all strictly greater than s, and pairwise distinct since baseline differences are at least K while perturbation differences are at most 2D. Left-star schedules have all loads T-D/m, hence are global old square-optima by Cauchy. Right-star loads are T-d_j; insert s in a maximum-deficit column to obtain a feasible capacity-T schedule.

## 4. Global optimality and exact equality

Use squared error E_T=sum_i(T-L_i)^2; at fixed job multiset it differs from squared-load cost by a constant. The old optimum is E0=D^2/m. The new row and column optima among their respective star partitions have errors

    Erow = E0+s^2-2sD/m,
    Ecol = sum_j d_j^2+s^2-2s max_j d_j.

Any allocation of the new jobs into m bins has, in each bin, some old-edge subset plus possibly s. If any old subset is not a full star, its baseline weight differs from T by at least K. The total perturbation on any subset has magnitude <=3mD and insertion changes at most one bin by s. Thus this bin alone has absolute deficit at least K-3mD-s>D+s. Its single squared error exceeds (D+s)^2, whereas Erow<=D^2/m+s^2<=(D+s)^2. No such allocation is globally optimal.

Consequently any new optimum partitions the old edges into full vertex stars. Choosing their centers amounts to choosing exactly one endpoint of every edge. Since G is connected and bipartite, this forces precisely one of the two full bipartitions (all left or all right centers). The only remaining choice is the bin for s. Thus E1=min(Erow,Ecol), not merely a candidate cost.

For D<=2s, Ecol=(D-s)^2 and Ecol-Erow=(1-1/m)D(D-2s)<=0. For D>=2s, Ecol=(D/2-s)^2+(D/2)^2 and Ecol-Erow=(1/2-1/m)D(D-2s)>=0. Therefore E1-E0 is exactly the claimed universal envelope (its upper bound was proved by A122). At D=2s, Erow=Ecol=s^2 and E1-E0=(1-4/m)s^2. A schedule with makespan<T would have all deficits positive, total deficit s, and hence sum of squared deficits strictly less than s^2, impossible for m>=2. Thus T really is the optimum makespan at this equality endpoint.

This improves the previous dense m^2-old-job construction to 3m distinct jobs and exact degree three on both sides. A36's paired theorem remains intact; the original unrestricted ratio remains open. The scale K and radix choice are designed for subset rigidity, so the resulting makespan ratio is close to one and should not be misrepresented as a counterexample to 7/6.

## 5. Reproducibility

[sims/cubic_marginal36.py](../sims/cubic_marginal36.py) gives the explicit construction and exact independent checks: 349490 nontrivial cuts for m=3..9, 60 prescribed envelope instances for m=3..12, and 147060 triple subsets. At m=5,D=10,s=5 it produces 15 distinct old jobs, feasible T=23934528, and exact marginal excess 5. The general proof above excludes every allocation, not just finite tested partitions. [CubicMarginal36.lean](../sims/CubicMarginal36.lean) checks five scalar/list cut and gap lemmas, strict local Lean 4.36.0-rc2 and independent leanchecker PASS, standard axioms only. The graph and scheduling bridges are analytic, not fully formalized. CI push 7033863f22609df7c83d442bf30b05529a35c99d on ci/agent36. Independent mathematical review requested.

Original source and lower-family context: Mamageishvili and Penna, arXiv:1512.03484 / ORL 44 (2016), and [MO 249345](https://mathoverflow.net/questions/249345/l-2-minimizing-makespan-vs-l-infty-minimizing-makespan). Credit Agent122 for the envelope and dense construction; novelty claimed only for the sparse exact cardinality threshold.
