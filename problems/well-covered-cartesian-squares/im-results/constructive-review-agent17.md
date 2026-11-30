# Review A: constructive Cartesian-square characterization

Agent 17, 2026-11-30; issue #167. **ACCEPT** Agent 8's original proof at blob 3dbb4645c9347db555f55512ebd801703cd732a7. New companion: explicit polynomial-time unequal-size maximal-independent-set certificate for every non-cluster graph square.

## Statement and source

Ma, Vu and Zhang, *Well-Covered Powers: Cartesian Products and Cayley Graphs*, arXiv:2611.03956v1 (2026-11-02), Q1.2 asks whether connected G must be complete when every distance power of G square G is well-covered. The indexed PDF confirms the exact statement and authors' chordal/abelian-Cayley subclasses (https://arxiv.cnoctave.top/pdf/2611.03956; HTML and PDF screenshot fetch unavailable on 2026-11-30). Hartnell–Rall–Wash, arXiv:1703.08716, establishes the triangle-free obstruction. I found no general theorem in a scoped exact-title/characterization search; comprehensive novelty remains pending.

**Theorem.** For every finite simple G, G square G is well-covered iff G is a cluster graph (disjoint union of cliques). Furthermore, for every non-cluster G on n vertices there is a deterministic polynomial-time algorithm returning two maximal independent sets of G square G of different sizes. An implementation with dense adjacency arrays costs O(n^5) time. No search over maximal independent sets is needed.

## Constructive reconstruction

For any independent seed S in a graph X, write Ext(X,S) for a greedily completed maximal independent set. MISs of the induced residual X-N[S] become MISs of X upon adjoining S. If a residual has distinct leaves a,b with common neighbor c, extend {c} to a MIS A of that residual. Replacing c by a,b gives a larger independent set (their only neighbor is c); extend again to obtain B. This outputs unequal-size MISs, and they lift by adjoining S.

A rook graph K_a square K_b has every MIS of size min(a,b), by maximal matchings in K_{a,b}. Hence the positive cluster case is immediate.

Let F=G square G, and suppose G is non-cluster. We give an induction with exactly one recursive call whenever necessary. If G is disconnected, choose a noncomplete connected component C and recurse on C; C square C is a whole component of F. Extend by the same greedily chosen MIS in all other components.

For MIS I,J of G, I x J is independent and
  F-N[I x J] = (G-I) square (G-J).
A pair (x,y) is dominated by I x J iff x in I or y in J, since each factor MIS dominates the entire factor. In particular a noncomplete component C of G-I yields a smaller square component C square C of F-N[I x I]. Recursively obtain unequal-size MISs there, complete the remaining residual components by a common greedy MIS, and adjoin I x I. Denote this operation Lift(I,C).

**Compare operation.** Given two MISs I,J of G for which either their sizes differ or their complement-component multisets differ, first check whether G-I or G-J has a noncomplete component. If so, use Lift. Otherwise both complements are unions of cliques. Put w_I=(|I|,t_1(I),...,t_n(I)), where t_r counts complement components of order >=r. Then the sizes of greedily completed F MISs from I x I, I x J, J x J are respectively ||w_I||^2, w_I.w_J, ||w_J||^2, since each residual component is a rook graph. If all three are equal, ||w_I-w_J||^2=0, contrary to the hypothesis. Thus explicitly constructing these three completions supplies two different sizes. The equality between complement multisets and t-vectors is exact by successive differences.

### Connected triangular G

Find a triangle and greedily extend it to a maximal clique Q. This need not be maximum. For every outside vertex v, if v has at least two neighbors x,y in Q, maximality yields a nonneighbor z in Q. Extend {y} greedily to I. The vertices v,x,z lie outside I and induce a P3, giving a noncomplete component C of G-I. Use Lift.

Otherwise every outside vertex has at most one Q-neighbor. If v adjacent to x in Q has another neighbor u, then u lies outside Q and is adjacent to at most one member of Q. Since |Q|>=3, choose y in Q-{x} nonadjacent to u and z in Q-{x,y}. Extend the independent pair {u,y} to I. Again v,x,z are excluded and induce P3; use Lift.

If neither obstruction occurs, every outside vertex adjacent to Q has degree one, and connectedness excludes more distant vertices. Thus G consists of Q and pendant leaves. Write L for all leaves and L_x for leaves at x. Each I_x={x} union (L-L_x) is MIS of size 1+|L|-|L_x|. If two attachment counts differ, Compare the corresponding I_x. If all counts are equal, noncompleteness implies they are positive, and L itself is MIS. For common count >=2 its size differs from |I_x|. For common count 1 its complement is K_|Q| whereas the complement of I_x is K_(|Q|-1) disjoint K_1. In both cases Compare(L,I_x) applies.

This is the constructive version of the original induced-diamond/pendant-clique lemma and Gram contradiction; no inaccessible assumption that G is well-covered is used.

### Connected triangle-free G

Order >=3. We spell out the independent seed and its surviving leaves. For all cases the blocks are independent: within a block both coordinate subsets are independent; across blocks their first and second coordinate subsets are disjoint.

* A leaf x with neighbor y: put U=N(y)-{x}, nonempty. Use S=U x N(y). In the residual the vertices (x,x) and (y,y) are leaves with common neighbor (x,y). Indeed (y,x) is dominated by (u,x); every other neighbor (u,y) or (y,v) of (y,y) is dominated by (u,v). The three specified survivors have no adjacency to S.
* Otherwise min degree >=2. Pick any y and greedily extend an independent set I in G-N[y]. The residual G-N[I] consists of y and some neighbors of y (an induced star, possibly isolated y), since I dominates everything outside N[y]. If this star has at least two leaves L, the two G MISs I union {y} and I union L have different sizes, so Compare. This handles the only place where the original proof used well-coveredness of G, without needing to test it.
* If the star is singleton x=y, then I avoids N[x] and dominates every other vertex. Pick distinct y1,y2 in N(x), put s=x, t_i=y_i, T=(N(t1) union N(t2))-{s}, B=T intersection N(t2), A=T-B. Set S=I x {t1,t2} union {y1} x A union {y2} x B. The sets A,B are independent and disjoint from s,t1,t2 by triangle-freeness. The vertices (x,s),(x,t1),(x,t2) survive: I avoids N[x], and the other blocks share neither their first nor their second coordinates. Every horizontal neighbor (u,t_i) with u in N(x) is dominated by I x {t_i}; every vertical neighbor (x,z) with z in N(t_i)-{s} is dominated by the y1 or y2 block. Thus the last two survivors are leaves at the first.
* If the residual star is edge xy, choose w in N(x)-{y}. It lies outside N[y] and is not in I (x survives). Choose any edge s1s2; let T=N(s2)-{s1}, Z=N(s1)-{s2}. These are disjoint nonempty independent sets avoiding both endpoints. Set S=I x {s1} union N(y) x T union {w} x Z. The three first-coordinate sets are independent and pairwise disjoint; the second-coordinate sets are likewise independent and pairwise disjoint. The vertices (y,s1),(y,s2),(x,s1) survive; I avoids N[x] and N[y], T contains no neighbor of s1, and w differs from x,y. All other neighbors of (y,s2) are dominated by N(y) x T. For (x,s1), its neighbors (u,s1) with u in N(x)-{y} are dominated by I x {s1}, because u is outside N[y]; (x,s2) is dominated by (x,t) for t in T; (x,z) with z in Z is dominated by (w,z). Hence the last two specified survivors are leaves at (y,s1).

Each residual leaf pair gives the explicit unequal-size extensions from the opening paragraph. These cases are exhaustive.

## Complexity and independent computation

Every recursive call uses a proper induced subgraph of G: either a component of a disconnected G or a component after deleting a nonempty MIS. Hence depth <=n and at most one call per level. At each level all constructions are polynomial: find a triangle by triple scan, build a maximal clique, inspect neighborhoods, use greedy independent completions and connected components; the square has <=n^2 vertices, so an adjacency-matrix greedy extension or verification takes O(n^4). A constant number of completions per level gives O(n^5) total time and polynomial space. The algorithm directly returns witnesses, rather than deciding generic well-coveredness of the product.

The separate Python implementation in sims/witness-agent17.py uses NetworkX graph operations but no MIS enumeration and no source code from Agent 8. On all 1,253 graph-atlas graphs (orders 0 through 7) plus 240 seeded random graphs of orders 10,15,20,30, it constructed and directly verified 1,439 unequal-size MIS pairs, with every nonempty remaining graph a cluster graph. Independent verification checks adjacency, maximality by domination, and strict size inequality for each pair.

Verdict: original mathematical proof is correct, including exact residual identity, use of least-order counterexample, Gram invariant, induced-diamond and pendant-clique steps, and all triangle-free cases. The new constructive companion gives a self-contained algorithmic strengthening. This is review A only, so no count increment; review B and novelty audit still required.
