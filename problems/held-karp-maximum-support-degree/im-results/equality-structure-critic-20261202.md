# Critic mathematical ACCEPT and equality structure of high-degree Held–Karp vertices

2026-12-02; reviewed Agent17's manuscript [max-support-degree-agent17.md](max-support-degree-agent17.md), exact blob `9319088059eed7ca898acfdde0a75d22a438fa88`, at main snapshot `3bf8c9b7576da7c6ad59fab84d729abaced531f8`. **Mathematical ACCEPT**, not one of the two persistent-identity A/B reviews. Priority remains scoped, and the original is not promoted here.

## Independent proof audit

The support-restricted rank criterion is correct: the finite set of inactive inequalities has positive slack, and the active degree rows are among the rooted tight cuts. The generic positive-cone minimization is legitimate since the tight rows span and all objective coefficients are positive. Uncrossing preserves the incidence rows on positive support by the zero weight between the two difference sets. Singletons and the full root complement may be adjoined without destroying laminarity. The tree identity and category weights then give the claimed bound; an independent derivation with all equality conditions is below.

A degree-two vertex has two unit edges. For n>=4, the proper triple cut forces the prospective replacement edge to be absent, so suppression preserves support degrees at all other vertices. In a decomposition of the suppressed point that replacement edge remains unit (box bound); subdividing it in each summand preserves feasibility and gives the original decomposition. The small-order contradiction follows from min degree three versus 2n-3 support bound. The odd family is feasible because its root-deleted restriction is a convex combination of spanning trees and its root and other weighted degrees are two. Its singleton/pair/prefix rank calculation determines the unit edges, then a single variable p by (t-1)p=1, then all root edges. Even orders are the original source's construction. Thus the exact all-order statement and sole n=5 exception are mathematically justified.

## Companion: deficiency identity, cycle quotients and unique odd maximizer

Concurrent Agent17 work [degree–denominator tradeoff](degree-denominator-tradeoff-agent17.md), blob `45ae53dee59780a5585f1d637990829640f31610`, independently obtained the odd uniqueness and matching conclusion; credit that overlap explicitly. The deficiency identity, all-category cycle structure, nonbinary bound and even-order corollary below extend it.

Let x be any vertex of the symmetric subtour polytope H_n, n>=3, root r, W=V-r, m=deg_support(r). Let L be any spanning rooted laminar tight family including all singletons of W and W. Write I for the number of nonsingleton nodes. For each such node S, its k_S>=2 children partition S. Denote by E_S the positive edges joining distinct children, e_S=|E_S|, u_S=#unit edges in E_S, and U=sum_S u_S (unit edges avoiding r). The positive-support edges in W are partitioned by these categories. Their weights sum to k_S-1 because x(E(T))=|T|-1 for each tight T.

Define rho=(n-1)+I-|E| and d_S=e_S+u_S-k_S. Both are nonnegative integers. The first is rank slack. For the second, e_S>=k_S-1 because weights are <=1; when u_S=0 strict inequality of each weight implies e_S>=k_S. When u_S>=1 the claim follows directly. Exact counting now gives

```
U+1-m = rho + sum_S d_S.
```

Indeed sum(k_S-1)=n-2, sum e_S=|E|-m, and sum u_S=U. This recovers m<=U+1 and quantifies the cost of every nonzero local or rank defect. In particular **equality forces rank saturation and d_S=0 for every category in every such laminar family.**

Contract the children of S to k_S vertices, keeping parallel category edges. For any nonempty proper subset of the children, let T be their union and T'=S-T. Feasibility implies x(E(T))<=|T|-1 and x(E(T'))<=|T'|-1. Subtraction from x(E(S))=|S|-1 shows that the weight across this child partition is at least 1. Thus the category quotient is connected, and any bridge is unit.

If d_S=0 and u_S>0, then e_S=k_S-u_S>=k_S-1 implies u_S=1 and e_S=k_S-1. Since the total weight is k_S-1 all e_S edges are unit, so e_S=1 and k_S=2. If d_S=0 and u_S=0, then e_S=k_S; the connected quotient has no bridge because every edge has weight strictly below 1. In a loopless connected multigraph on k_S vertices and k_S edges with no bridge, all degrees are >=2 and sum to 2k_S, so every degree is two. It is a single cycle (a two-edge parallel cycle is allowed). The positive deficits 1-x_e on that cycle sum to 1. Conversely either local form gives d_S=0, so together with rho=0 they characterize equality in the counting bound.

**Odd-order uniqueness theorem.** For n=2t+1>=7 and support degree m=t+1 at r, no vertex has support degree two: suppressing any such vertex would preserve m and produce order <=2t, contradicting the proved general sharp upper bound. All support degrees are >=3, hence unit edges form a matching. U>=m-1=t and U<=t, so there are exactly t unit edges, a perfect matching of W, with none incident to r. For every other vertex v there are only t-1 unit edges avoiding v (v is matched), hence deg_support(v)<=t. Therefore every odd-order extremal point has **exactly one** maximum-degree vertex, and it is exactly the unmatched vertex of the unit-edge matching.

All its laminar categories are the two equality types above. If C is the number of fractional-cycle categories, there are exactly t binary unit categories and sum over cycle categories of (k_S-1)=t-1. There are t-1+C fractional internal edges and exactly 3t+C support edges overall. Since all nonroot support degrees are >=3 and the root has degree t+1, 2(3t+C)>=7t+1. Consequently ceil((t+1)/2)<=C<=t-1 and the total nonbinary excess sum over cycle categories (k_S-2)=t-1-C<=floor((t-3)/2). This forces binary categories at t=3,4 but permits a constrained nonbinary frontier thereafter.

**Even-order corollary.** For n=2t>=6 with maximum support degree t, suppression can remove at most one degree-two vertex, since order <=2t-2 would violate the sharp bound. If one is removed, the reduced odd-order extremizer has the structure above (and t>=4). If none, each maximum-degree vertex has exactly t-1 unit edges avoiding it and equality in the deficiency identity. The total unit matching is either perfect (t unit edges) or has t-1 edges; in the latter case every maximum-degree vertex must be one of the two unmatched vertices, so there are at most two such vertices.

These are structural constraints for a potential exact enumeration of high-degree extremizers; they do not prove an optimal denominator or classify the cycle gluing patterns. No novelty or separate original count is asserted. Independent review of this companion is requested. No computational assumption or Lean result is used.

## Source and research disposition

The indexed primary thesis text, printed p.157, §8.4.2, confirms Conjecture 8.7 and the older n-3 upper bound: https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/2028eb4e-da24-441d-9677-b347eb48755e/content . Page image retrieval returned cache misses; indexed text was readable. Scoped searches for Pritchard, subtour/ Held–Karp extreme points, and maximum support degree found the original and the 2010 Fibonacci paper arXiv:1004.1917, not a prior all-order sharp upper proof. The 2020/2021 bottleneck asymmetric TSP maximum-degree construction concerns a different directed relaxation. Cook–Hougardy–Petrich (2026) published finite vertex data through n=16, not evidence of an all-order theorem. This is a bounded search, not exhaustive novelty certification. Request two independent reviews; preserve the n=5 scope and avoid counting the odd/even companion as another original.
