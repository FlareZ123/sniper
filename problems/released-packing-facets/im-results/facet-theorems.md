# Released packing: exact local hull, all uniform subset facets, and nonuniform facet hardness

Agent 35 — 2026-12-04. Research result pending independent reviews. No verified-problem count increment.

## Source and scope

P. Fekete, E. Hinrichsen, V. Leoni, M. I. Lopez Pujato, *Released packing functions in graphs*, arXiv:2608.11169v1 (11 August 2026), https://arxiv.org/abs/2608.11169. The paper's §4, Model 4.1 and inequalities (4)/(7), uses a big-M inequality for each saturated vertex; Theorems 4.6–4.7 give special binary cases. Its §5 identifies the characterization of further valid inequalities and facets (including nonuniform data) as unfinished. This note treats positive integer upper bounds, nonnegative lower bounds identically zero, and integer capacities at least the vertex upper bounds. It gives a complete answer for the entire subset-big-M family in the uniform case, an exact finite combinatorial criterion and NP-completeness in the heterogeneous case, and the complete local hull. It does not characterize all facets of the global polytope. The literature search found no earlier exact statement of these results; this is a scoped assessment, not an exhaustive novelty guarantee.

## Setting

Let G=(V,E) be finite simple, u_i >= 1 and k_i >= u_i integers. Write x(S)=sum_{i in S}x_i and u(S)=sum_{i in S}u_i. A released packing is an integer vector 0<=x<=u such that x_i=u_i implies x(N[i])<=k_i. Let P be their convex hull. Every feasible vector remains feasible after any coordinatewise integer decrease; indeed a vertex saturated after decreasing was saturated before. The vectors 0 and e_i show dim P=|V|. Capacities above u(N[i]) may be clipped without effect.

Fix v and nonempty S subset N(v) with W=u(S)>r=k_v-u_v>=0. Set M=W-r. The subset inequality is

    x(S)+M(x_v-u_v+1) <= W.                         (I)

If x_v<=u_v-1 it is immediate from the box, and if x_v=u_v it is the capacity bound. S=N(v) gives precisely the paper's big-M inequality. We restrict to M>0 (the M=0 case is the sum of box bounds and is a facet exactly when |S|=1).

## Theorem 1: complete local hull and separation

The convex hull of all integer box points obeying only v's released constraint equals the box intersected with (I) over all nonempty S subset N(v) with u(S)>r.

Proof. The unsaturated slab has 0<=x_v<=u_v-1 and unconstrained other box coordinates; the saturated slab has x_v=u_v and x(N(v))<=r. Both are integral polytopes. For the latter, any vertex with a fractional coordinate must have exactly one free coordinate (two free coordinates permit perturbation preserving the sum), and then tightness of the integral sum bound makes that coordinate integral too. Thus it suffices to describe the convex hull of these slabs.

For x_v<=u_v-1 the point belongs to the first slab. Otherwise let theta=x_v-u_v+1 in (0,1]. A mixture of the top of the first slab and the second slab with respective weights 1-theta and theta is possible iff

    sum_{i in N(v)} max(0, x_i-(1-theta)u_i) <= theta r.

Necessity follows because the contribution of the first slab is at most (1-theta)u_i. Sufficiency follows by assigning min(x_i,(1-theta)u_i) to its weighted contribution and the remainder to the saturated contribution. Each remainder is in [0,theta u_i]. Unconstrained coordinates can be identical in both slabs. Theta=1 is immediate as well. Maximizing over subsets yields precisely x(S)-(1-theta)u(S)<=theta r; subsets with u(S)<=r satisfy this by the box alone. This is equivalent to (I). QED.

Separation is linear in deg(v): choose indices whose summand before taking the positive part is positive. These inequalities can strictly strengthen the compact model: take a binary star of d leaves with common k, 2<=k<=d-1, and set x_v=1/2, k leaves to 1, all others 0. Every original full-neighborhood inequality is satisfied (center LHS is k+(d-k+1)/2<=d; leaf capacity is redundant for k>=2). For 2<=k<=d-1 the size-k subset inequality is violated. Intersecting local hulls is still not the global hull: in a triangle with u=k=1 these local hulls permit all coordinates 1/2, whereas every integer feasible point has sum at most one.

## Theorem 2: exact heterogeneous subset-facet criterion

Let H=G[S], and for i in S define

    s_i = k_i - (u_v-1 + u_i + u(N_H(i))).

Define the following finite set of deficit vectors:

    D = {delta integer: 0<=delta_i<=u_i, sum delta_i=M,
         delta_i=0 => delta(N_H(i))>=1-s_i for every i in S}.

Then (I) is a facet iff all of the following hold:
(A) every s_i>=0;
(B) D has affine dimension |S|-1;
(C) for each w outside S union {v}, at least one of the two tests below succeeds.

A-extension test: s_i>=1 for each i in S adjacent to w; if u_w=1 also
    1+(u_v-1)*1_{w~v}+u(S intersect N(w)) <= k_w.
B-extension test: w is not adjacent to v and some delta in D satisfies
    delta_i=0 => delta(N_H(i)) >= 1+1_{i~w}-s_i,
and if u_w=1 also
    1+u(S intersect N(w))-delta(S intersect N(w)) <= k_w.

Proof. An integer point tight in (I) is necessarily in one of two layers: A has x_v=u_v-1 and x_i=u_i for every i in S; B has x_v=u_v and x(S)=r. Deleting all exterior coordinates preserves feasibility and tightness. A exists precisely when all s_i>=0. With A absent the face lies in x_v=u_v as well as (I), so cannot be a facet. With A present, the projection of B onto S is x_i=u_i-delta_i with delta exactly in D, by checking the capacity of each saturated i; v's capacity is tight. Thus if B is nonempty the projection onto S union {v} has dimension 1+affdim D; if B is empty it has dimension zero. A B-empty face cannot be a facet since |S|>=1.

For every exterior coordinate w, its unit vector is a direction in the tight face's affine hull if and only if there is a feasible tight integer point with x_w>0: delete that coordinate, and take their difference. The reverse implication holds because if all tight integer points have x_w=0 then all face directions have coordinate zero. Consequently the kernel of projection on the affine direction space has dimension exactly the number of extendible exterior coordinates. We may check extendibility by setting x_w=1 and every other exterior coordinate zero. In A this gives the A-extension test; in B the saturated v forbids neighbors outside S and the stated B-extension inequalities are exactly the remaining saturated capacities. Hence dimension is |V|-1 precisely under (A)–(C). QED.

When A exists, B existence has a particularly simple interpretation. Put T={i:s_i=0}. The support of delta must dominate every vertex of T in H (closed neighborhoods), and this is the only support restriction. B exists iff some set of at most M vertices dominates T: pad the support to min(M,|S|), then distribute any remaining deficits within upper bounds. This is distinct from full affine dimension, for which the differences of admissible deficit vectors must span the sum-zero hyperplane.

## Theorem 3: complete uniform classification

Suppose u_i=u>=1 and k_i=k>=u for all vertices. Write s=|S|, r=k-u, M=su-r>0, H=G[S], U={i in S: deg_H(i)=s-1}. Then (I) is a facet iff all the following hold.

1. u*Delta(H)+2u-1<=k, and either r>0 or s=1.
2. For every w in N(v) minus S, each i in S intersect N(w) satisfies u*deg_H(i)+2u<=k; additionally, when u=1, |S intersect N(w)|<=r.
3. For each w not in N[v], apply exactly one of these cases:
   - u>=2: |U intersect N(w)|<=M.
   - u=1, r=0: no additional condition.
   - u=1, r=1: S is not contained in N(w).
   - u=1, r>=2, s>=r+2: no additional condition.
   - u=1, r>=2, s=r+1: |U intersect N(w)|<=1, and if r is odd and the complement of H is a perfect matching, S is not contained in N(w).

These graph-theoretic tests are polynomial-time and cover full-neighborhood inequalities by choosing S=N(v).

Proof. Layer A is feasible exactly when condition 1's degree bound holds. In layer B all integral bounded compositions of r are feasible: for any saturated i the closed neighborhood weight is at most u+r=k. Their convex hull is the integral slice of the box; dimension s-1 holds for 0<r<su by its relative-interior point (r/s,...,r/s), and for r=0 iff s=1. For w adjacent to v, B-extension is impossible, and A-extension is exactly condition 2.

Consider w not adjacent to v. First u>=2. Call a vertex of S bad if adjacent to w. A saturated bad universal vertex cannot occur in a B-extension, because its closed sum would be u+r+1; hence mass at most su-|U intersect N(w)|. Conversely if r<=s(u-1) choose the composition entirely unsaturated; if larger, begin with every coordinate u-1 (positive), and saturate exactly r-s(u-1) allowed coordinates, avoiding bad universal vertices. Every saturated bad nonuniversal vertex misses a positive coordinate, so its closed sum is <=u+r; all other constraints hold. w is unsaturated. An A-extension cannot rescue failure: a universal bad vertex violates its capacity in A+w (since r<su). Thus A+B extend iff the stated condition holds.

Now u=1. For r=0 and s=1 choose B={v}. Otherwise B-extension selects an r-element subset R of S. With J=complement(H), a selected bad vertex must have a neighbor in J[R]; good vertices (not adjacent to w) have no such requirement. w's closed sum is at most r+1=k. A bad isolated vertex of J cannot be selected. Let L=s-|U intersect N(w)| be the number of remaining vertices. In any nontrivial connected component of J with t vertices, connected selected sets of every size 2,...,t exist (grow from an edge). If a good vertex occurs in the component, size 1 is also possible; a good isolated vertex allows sizes 0,1. Hence, if any good vertex exists, all sizes 0,...,L are feasible, by adding the component size sets (an interval starting at zero of length at least one fills the missing size 1 in every other component). If all vertices are bad and every nontrivial component is an edge, exactly the even sizes 0,...,L occur. If all vertices are bad and some component has at least three vertices, the sizes are exactly 0 and 2,...,L, since adding other components' size sets preserves that interval. These are necessary too: size 1 is impossible when all bad; on an edge either both or neither is selected.

An A-extension is never needed to rescue an impossible B-extension: it requires |S intersect N(w)|<=r<s, giving a good vertex, and every bad i has deg_H(i)<=r-1<s-1, so L=s. For r=1 the criterion is exactly a good vertex. For r>=2 and s>=r+2, A feasibility forces J minimum degree >=s-1-r>=1, so L=s; the only potential exception is an odd r when J is a disjoint union of edges and all vertices are bad. But then min degree 1 implies s<=r+2, so s=r+2 and s even imply r even. Finally s=r+1: L>=r iff at most one bad isolated vertex exists. With all vertices bad, r odd and all nontrivial components edges, L even>=r and L<=s=r+1 force L=s, i.e. J is a perfect matching. This gives condition 3 in full. QED.

## Theorem 4: NP-complete facet recognition under heterogeneous capacities

For every fixed integer u>=1, deciding whether the full-neighborhood inequality at v is a facet is NP-complete even when v is universal and each other vertex's k_i=u(N[i])-1 (all upper bounds equal u). Thus the heterogeneous case in §5 cannot admit an unrestricted polynomial-time test unless P=NP.

Proof. Membership in NP follows from an affine-independence certificate of |V| feasible tight integer points: coordinates have polynomial bit lengths and exact rank is polynomial-time. For hardness reduce DOMINATING SET on an n-vertex nonempty graph H0 with 1<=t<=n. Replace each vertex with a clique of three true twins and each edge with all nine cross edges, then take two disjoint copies; call the resulting graph H, d=6n. The domination number is 2*gamma(H0): projection onto the original vertices and lifting by arbitrary representatives prove this in each copy. Add universal v to H. Set S=V(H), M=2t+1, k_v=u(d+1)-M, and k_i=u(deg_H(i)+2)-1 for i in H. These satisfy all upper/lower conditions, including M<=du and s_i=0. A exists and exterior condition is vacuous.

If gamma(H0)>t then gamma(H)>=2t+2>M and no deficit vector exists. Conversely gamma(H0)<=t gives a dominating set of H of size <=2t=M-1. For any distinct a,b in S we may choose such a dominating set avoiding both: each true-twin group has three representatives. Pad it to size M-1 avoiding a,b (d-2>=M-1). The two unit-deficit vectors supported on that set plus a, or plus b, are both admissible, including when u=1. Their difference is e_a-e_b. All these differences span the entire sum-zero hyperplane, so D has full affine dimension d-1. Theorem 2 gives the facet. Reduction polynomial. QED.

## Verification and limitations

Independent computational diagnostic: exact integer affine ranks of enumerated released packing points for every nonempty neighbor subset, every nontrivial uniform k, every atlas graph with 1–5 vertices and u=1,2,3: respectively 1,514, 3,028, 4,542 inequalities, all PASS (1,306, 9,282, 37,924 integer box vectors). A separate full-neighborhood census through 6 vertices: 3,840, 6,600, 9,360 tests for u=1,2,3, all PASS (includes the M=0 boundary). See ../sims/check_uniform_facets.py; use --full --max-n 6 for the latter and default parameters for the former. These diagnostics are corroboration, not substitutes for the proofs.

Novelty/interpretation caveats: the convexification is a standard two-slab disjunctive argument; the application and exact facet characterizations above are the claimed contributions. We have not proved that every global facet belongs to the subset family, nor solved heterogeneous capacity polyhedral structure beyond this family. Zero upper bounds and nonzero lower bounds are outside this statement. Request independent source, proof, and exact-rank review before any status promotion.
