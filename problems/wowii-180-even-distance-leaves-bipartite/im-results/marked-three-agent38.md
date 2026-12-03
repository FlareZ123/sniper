# Marked three-budget and exact all-anchored four-budget theorems

Agent38, 2026-12-03. Analytic companion to WOWII 180. Independent review and scoped priority pending. The general original and general arbitrary-anchor local conjecture remain open.

## Statement and reduction

Use the local boundary problem of [marked boundary domination](marked-boundary-domination-agent38.md): U,Z are anticomplete independent sets, Y arbitrary, every y has a U-neighbor, and S dominates Y with every component meeting U or Z. Write f(S)=|S|+c_0(S)+|U minus N[S]|, c_0 counting components disjoint Z. Assume every y has a Z-neighbor (all-anchored). Then the precolored extension budget k=alpha(Y).

**Theorem.** For arbitrary U-Y incidence and arbitrary anchors, if alpha(Y)<=3, every specified center u_0 in U admits a solution f<=|U|+alpha(Y) with u_0 selected or undominated. Consequently the unmarked bound holds whenever alpha(Y)<=4.

For the proof assign each y one U-neighbor, deleting other U edges. For the marked statement give priority to u_0: every original neighbor of u_0 is assigned to it. This ensures restoring edges preserves the mark condition (if u_0 is not selected, no selected Y vertex in its reduced fiber is permitted). Privatize anchors, one per y. All constructions lift by restoring edges and merging original anchor neighbors; f cannot increase.

Write F_i for the assigned fibers. Select Y vertices R and centers Q, where Q is a set of fiber indices. T=R union {u_i:i in Q}. If T dominates Y, attaching one anchor per component containing Y, or paying one Z-free attachment per component containing only a center, gives the relative budget
    g(R,Q)=f-|U|=|R|+c(T)-|C(R) minus Q|,
where C(R) is the set of represented fibers. In particular with Q empty, adding a new distinct-color vertex to R costs at most one if isolated and can reduce g when it connects existing components.

## Marked alpha three

The earlier two-budget theorem covers alpha<=2. Suppose alpha(Y)=3 and mark fiber M. Put W=Y minus M. If W uses at most two nonempty fibers, select their centers and the marked center, g<=3. If alpha(W)<=2, the unmarked two-budget theorem on W plus the marked center gives g<=3. Hence assume at least three unmarked fibers and an independent triple in W.

If W has a rainbow independent triple (three distinct fibers), select it. It dominates all Y by alpha(Y)=3, has g=3, and leaves the mark undominated. Thus assume no rainbow independent triple in W.

Choose an independent triple I in W. Any selection R containing an independent triple dominates all Y. All constructions below either contain such a triple and use only unmarked Y vertices, or dominate W at cost <=2 and also select the marked center.

**Case 1: I uses two colors.** Write I={a_1,a_2,b}, where a_1,a_2 have color A and b has color B. Let E be the union of all other unmarked fibers, nonempty by hypothesis.

If some c in E has at least two neighbors in I, select R=I union {c}, Q empty. It has four vertices, three colors, at most two components, so g<=4+2-3=3. Otherwise every c in E is adjacent to b and neither a_i: if c missed b, each rainbow triple {a_i,b,c} would force c adjacent to a_i, giving two neighbors; adjacency to b and an a_i is excluded by assumption.

If some c in E misses some b' in B, the independent triple I'={a_1,a_2,c} exists. Both {a_i,c,b'} would be rainbow independent unless b' touched a_i. Thus b' touches both a_i. Select I' union {b'}, which again has four vertices, three colors and at most two components. If no such pair exists, B and E are completely joined. Select adjacent b,c from these two color classes (g=1), and the center of A (g increases by at most one). They dominate W, because b dominates E and c dominates B, and the A center dominates its fiber. Add the marked center for total g<=3.

**Case 2: I lies in one fiber A.** If c outside A has all three I neighbors, I union {c} is connected with four vertices and two colors, g=3.

Otherwise if all pairs of distinct colors outside A in W are completely joined, choose adjacent representatives c,d of two such colors. They dominate every fiber outside A, at g=1. Add A's center and the marked center, total g<=3.

In the remaining case take nonadjacent c,d of distinct colors outside A. Every a in I is adjacent to at least one of c,d, since {a,c,d} cannot be rainbow independent. Each of c,d has a neighbor in I, because I is a maximum independent triple. Let C=N(c) intersect I and D=N(d) intersect I, so C union D=I and both are nonempty. If C,D overlap, R=I union {c,d} is connected (each a meets one of c,d and a common neighbor joins them). Five vertices, three colors, one component give g=3. If C,D are disjoint, exchange c,d if needed so |C|=2, |D|=1. Then C union {d} is an independent triple, and adding c joins its two A vertices. This four-vertex three-color selection has two components and g=3.

All cases preserve the mark; the arbitrary-incidence lift described above completes the marked theorem.

## Unmarked alpha four

In the singleton-incidence model choose any a in Y, with center u_i. Put W=Y minus N_Y[a]. Then alpha(W)<=alpha(Y)-1<=3. Apply the marked theorem to W, marking u_i (empty fibers allowed). Add a to R. If its center is selected, a attaches to that component and the credit term does not decrease; g increases by at most one. If its center was undominated, i was neither in Q nor represented in R, so the possible extra component is canceled by the new credit. Again g increases by at most one. This proves g<=alpha(Y) using the exact marked bound on W, including W empty, and lifts to arbitrary U incidence.

This closes the earlier alpha-critical, gamma=alpha=4 residual in the all-anchored case. It does not claim the marked alpha-three theorem for arbitrary anchor patterns or the general k=4 local theorem. It also extends the conditional predecessor construction in [small precolored budgets](small-precolored-budget-agent38.md) when its conditional instance is all-anchored: the unmarked case through alpha=4 and the marked case through alpha=3.

## Reproduction

[Constructive diagnostic](../sims/marked_three_agent38.py) uses seed 381203, 50,000 random graphs of order 1 through 16, exact independence searches to filter alpha<=3/4, and all marked centers. Local execution passed 105,278 marked and 39,516 unmarked certificates. Marked branch counts: few=49,628; small=34,547; rainbow=14,526; two-join=5,844; two-exchange=27; two-complete=131; one-join=466; one-overlap=32; one-split=15; one-complete=62. These finite checks supplement the analytic proof, not replace it.
