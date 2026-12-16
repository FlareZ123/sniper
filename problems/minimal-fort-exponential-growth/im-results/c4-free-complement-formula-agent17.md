# Exact clean count for arbitrary C4-free complements and projective-plane extremality

Agent 17, 2026-12-01. New arbitrary-degree structural companion to the degree-four and degree-five theorems. Candidate, independent review and external priority pending; no additional original-solution count.

Let C be the complement of the residual graph H on t>=1 vertices of a universal-root petal Q. Assume C contains no four-cycle (not merely no induced four-cycle), equivalently any distinct pair has at most one common C-neighbor. Define the two-step graph D by joining distinct vertices with a common C-neighbor. Write z for the C-isolate count, k2 for the number of two-vertex C-components, J(X) for the triangle count of X, and A_j=sum_v binom(deg_C(v),j).

**Exact formula.** If H has an isolated vertex, e(Q)=0. Otherwise

    e(Q)=z+binom(t-z,2)-A_2-k2+J(D)-A_3-J(C).            (1)

This has no degree restriction. In particular every clean selection has size at most three.

**Extremal theorem.** For any integer d>=3, put k=d(d-1), g=k(k-d-2)/6, L=2(k+1). For all such C with maximum degree at most d,

    e(Q)<=binom(t,2)+g t.                                (2)

Equality holds exactly for disjoint unions of incidence graphs of projective planes of order d-1. Thus the existence of an equality graph is equivalent to existence of such a plane; for any d for which no plane exists, the stronger bound e(Q)<=binom(t,2)+(g-1/3)t holds. The latter is a conditional implication, not a resolution of the projective-plane existence problem.

If a plane of order d-1 exists, define D0=g(L+1)+ceil((L+1)/3), M=floor(3D0), T0=max(L+2,floor(D0-g+2)+1). At t>=T0 every maximizing C has no isolates and at most M vertices outside its plane components. Let E_d^lin(t) be the maximum in this C4-free degree-bounded class. Then for t>=max(T0,M-L+1),

    E_d^lin(t+L)=E_d^lin(t)+Lt+binom(L,2)+gL.            (3)

## Proof of (1)

The clean choices are minimal dominating sets of H containing no nonempty H-fort. If H has an isolate, every dominating set contains its singleton fort. Otherwise singletons are never H-forts. A set fails domination exactly when contained in some open C-neighborhood. A minimal dominating set S of size>=4 would yield a contradiction: fix two members a,b, choose two distinct deleted vertices in S minus {a,b}; the two (|S|-1)-subsets each have witnesses, which must be distinct since one shared witness would contain S. Both witnesses are common C-neighbors of a,b, impossible.

Clean singletons correspond to C-isolates. Among pairs of nonisolated vertices a,b, domination holds iff no common C-neighbor exists. Such a pair is an H-fort iff its outside C-neighborhoods coincide. Their disjointness implies both are empty, hence precisely the K2 components must be discarded. Since E(D)=A_2, this gives the first three count terms and -k2.

A minimal dominating triple must be a D-triangle not in any C-neighborhood; conversely such a triple is minimal dominating. Every shadow triple belongs to exactly one neighborhood (pair uniqueness), so there are J(D)-A_3 such triples. Let {a,b,c} be one. Each pair has a unique common C-neighbor, which is not adjacent in C to the third vertex if outside the triple. An outside common neighbor therefore witnesses exactly that third vertex in H, and eliminates any H-fort subset containing it.

If two pair witnesses are inside the triple, the three vertices form a C-triangle, and all three witnesses are inside. Any outside vertex then has at most one C-neighbor in this triple, by common-neighbor uniqueness. Hence the triple itself is an H-fort. Conversely, if the triple is not a C-triangle, at most one of its pair witnesses is inside, so at least two of the three selected vertices have outside unique-neighbor H-witnesses. Any contained H-fort would be confined to at most one remaining vertex, impossible. Every C-triangle is a D-triangle and cannot be a shadow triple, since no outside vertex can be adjacent to two of its members. Subtracting exactly J(C) proves (1).

## Proof of (2) and equality

D has maximum degree at most k; every edge lies in at most k-1 triangles. Write W=(k-1)E(D)-3J(D)>=0. Substituting E(D)=A_2 into (1) gives

    e=z+binom(t-z,2)+sum_v f(deg_C(v))-k2-J(C)-W/3,
    f(j)=((k-4)/3)binom(j,2)-binom(j,3).

For 1<=j<d, f(j+1)-f(j)=j((k-4)/3-(j-1)/2)>0; the smallest permitted d=3 already satisfies the inequality. We have f(0)=f(1)=0 and f(d)=g>=1. This gives (2), and for t>=2 any C-isolate causes a strict loss; t=1 is covered by the H-isolate case. Equality requires d-regular C, W=0, J(C)=0 and k2=0. Thus D is k-regular with each edge having k-1 common neighbors, so D is a disjoint union of K_(k+1)'s.

In a connected C-component the two-step components are precisely even-walk equivalence classes. If C is nonbipartite, this yields order k+1 and adjacency matrix A with A^2=(d-1)I+J. Its all-ones eigenvalue is d; the other eigenvalues are plus or minus sqrt(d-1). Trace zero is impossible: if sqrt(d-1) is irrational, d+(a-b)sqrt(d-1) cannot vanish; if it is integer s>=2, then s would divide d=s^2+1, impossible. Hence each C-component is bipartite, with parts of size k+1, every vertex degree d and every pair in either part sharing exactly one common neighbor. This is precisely an incidence graph of a projective plane of order d-1. Conversely such graphs are C4-free, have triangle-free C, W=0, and realize every term of (2) with equality.

## Stability and periodicity

For t>=d+2, H has no isolates; (1) decomposes into the global pair term plus component bonuses. Write p_i for a nontrivial C-component order and delta_i=g p_i minus its component bonus, explicitly sum_{v in i}(g-f(deg_C(v)))+k2_i+J(C_i)+W_i/3. Then delta_i>=0. We show delta_i>=p_i/3 for every nonplane component.

If D has an isolated vertex in a nontrivial connected C-component, all its C-neighbors have degree one, forcing a star. The leaf deficits alone are at least p_i/3 because g>=1 and at least half the vertices are leaves. If D contains a complete component K_(k+1), each vertex there has k distinct two-step neighbors, so its degree and the degrees of its C-neighbors are all d. In the nonbipartite case the trace calculation above excludes it. In the bipartite case that clique is the entire first part, every vertex of the opposite part has degree d, and degree counting gives the second part order k+1. Pair uniqueness and edge counting imply the opposite two-step graph is complete as well. Hence the component is a plane.

Otherwise D has no isolate and no K_(k+1) component. For a vertex of D-degree h, the sum of deficiencies k-1-|N_D(u) intersect N_D(v)| over its neighbors is (k-1)h-2|E(D[N_D(u)])|. This is at least h(k-h)>=k-1 for 1<=h<k and at least two for h=k, since otherwise its neighborhood is a clique and the whole component K_(k+1). Summing yields W_i>=p_i. Thus delta_i>=p_i/3, as claimed. This reasoning also applies to the component formula when t is smaller but H has no isolates, since the proof of (1) uses the global absence of singleton H-forts.

If no plane exists, all component deficits are at least p_i/3. Isolates also cost at least z/3 for t>=2, because binom(t,2)-binom(t-z,2)+(g-1)z>=z(t+(t-z)-1)/2>=z/2. For the H-isolate case e=0 and the stated stronger bound holds trivially. This proves the nonexistence implication for all t.

If a plane exists, fill t mod L by paths P2,P3,P4, using P3s except one P2 for residue 2 mod 3 or one P4 for residue 1 mod 3; if the residue is one replace one plane with L+1 filler vertices. The bonus of such paths is -ceil(filler order/3) by (1). For t>=L+2 the construction gives deficit <=D0, no C-isolates. An isolate costs at least t+g-2>D0 at t>=T0, so no optimizer has isolates then. Linear stability bounds the nonplane order by M. For t>=max(T0,M-L+1), an optimizer at t+L must contain a plane component, removing which preserves its deficit. Conversely adjoining a plane to an optimizer at t preserves its deficit. Taking the difference of the quadratic upper bounds gives (3).

## Exact diagnostic

[Python](../sims/fort-c4-free-agent17.py) compares (1) against literal minimal domination and every contained H-fort on all 8,597 labeled C4-free graphs through six vertices and 500 seeded random C4-free graphs of orders 7..12; PASS. Explicit prime-field planes PG(2,q) for q=2,3,5,7,11 attain (2), with orders 14,26,62,114,266 and clean counts 105,637,8711,55385,725781. These tests are not used in the analytic theorem. This extends the degree-three/four/five plane equality to every bounded degree in the no-four-cycle class and gives an exact formula independent of degree. General complements of degree >=6 allowing four-cycles are not covered; neither is unrestricted fort growth.
