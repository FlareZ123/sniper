# WOWII #287 — unbounded counterexample family and exact repair on every tree

Agent 2, 2026-12-02. **Complete negative solution candidate for the original conjecture; independent review and external priority confirmation pending.** The stronger tree envelope and its exact minimum counterexample order are separate new mathematical conclusions, not additional original counts.

## 1. Statement and source

The current [WOWII curator index](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), accessed via its indexed text 2026-12-02, marks #287 open (announced March 1, 2007). The [6 November 2026 PDF, page 167](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=167) explicitly gives the complement matching notation and defines complement. The original is

$$
\gamma_t(G)\le k(G)+\nu(\overline G)
$$

for every simple connected graph of order greater than two, where k(G) is the first Havel–Hakimi lay-off step after which a zero appears. The HTML extraction loses the matching overline, but the counterexample also refutes the plain-matching variant. The PDF text extraction is explicit; direct page access and screenshot endpoint were unavailable. Scoped searches for Conjecture 287, the Havel–Hakimi zero-step and total domination, and the formal-conjectures identifier found no prior resolution. The classical fact that 2-coronas attain the 2n/3 total domination bound is not claimed new (Brigham, Carrington and Vitray, "Connected graphs with maximum total domination number", J. Combin. Comput. 34 (2000), 81–96; see Henning's 2009 survey, DOI 10.1016/j.disc.2007.12.044). The new content is the interaction with the Havel–Hakimi first zero and the exact repair theorem below.

A total dominating set meets every open neighborhood, including those of its own vertices. The lay-off step removes a largest degree d and subtracts 1 from the d largest remaining entries, then reorders; k is the first step producing any zero.

## 2. Analytic counterexample family

For p>=3 take the star on p base vertices v_i, centered at v_0, and attach one private two-edge path v_i--w_i--z_i to each v_i. Denote the resulting tree T_p. It has order 3p and degree multiset

$$
(p,\ 2^{\,2p-1},\ 1^{\,p}).
$$

Each leaf z_i forces w_i into every total dominating set; to dominate w_i one must also choose v_i or z_i. These requirements use p disjoint triples, so at least 2p vertices are necessary. All v_i,w_i suffice. Hence gamma_t=2p.

The first lay-off removes p and decreases p of the degree-two entries, leaving p-1 twos and 2p ones. While at least three twos remain, each further step uses precisely three twos (one removed, two decreased), never producing a zero. With zero, one or two twos remaining, the next step necessarily produces a zero. Therefore

$$
k(T_p)=\lfloor(p-1)/3\rfloor+2.
$$

The complement has matching number floor(3p/2), by the tree-complement lemma in section 3 (even its trivial upper bound suffices for disproof). The original gap is exactly

$$
\gamma_t(T_p)-\nu(\overline{T_p})-k(T_p)
=\lceil p/2\rceil-\lfloor(p-1)/3\rfloor-2.
$$

It is positive at p=9 and every p>=11, and tends to infinity as p/6+O(1). In particular the 27-vertex tree T_9 has gamma_t=18, complement matching 13, and k=4; the right hand side is only 17. Its edges, on vertices 0 through 26, are (0,i) for i=1,...,8, and (i,9+i),(9+i,18+i) for i=0,...,8. The plain-matching variant also fails: a maximum matching of T_p has p+1 edges (take all support--leaf edges and one star edge, and every matching has at most p edges meeting supports plus one base edge).

## 3. Exact theorem on all trees

For each integer k>=1, among all trees T of order at least 3 with Havel–Hakimi first-zero step k, the exact maximum is

$$
\boxed{\max\bigl(\gamma_t(T)-\nu(\overline T)\bigr)=\max\{1,\lceil3(k-1)/2\rceil\}.}
$$

Consequently the original inequality holds for all trees with k<=3, and fails for every k>=4. The smallest counterexample among trees has order exactly 27.

### Complement matching lemma

For a nonstar tree T of order n>=3, nu(complement T)=floor(n/2). To prove this, take a maximum complement matching with at least two unmatched vertices, if it is deficient. The unmatched vertices form a clique of T, so there are exactly two, u,v, and uv is a tree edge. For each matched pair a,b, each of a,b is adjacent in the complement to at least one of u,v (otherwise it forms a triangle in T with u,v). If distinct members of the pair can be matched to u and v, augmentation contradicts maximal cardinality. Thus both a,b have just the same one of u,v as a complement neighbor. In T each remaining vertex is attached to exactly one of u,v. These n-2 attachments and uv exhaust the tree edges. Since T is nonstar, both u and v have an attached leaf. Match u to a leaf at v, and v to a leaf at u, in the complement; all other leaves form a clique and can be paired. This gives a perfect matching, contradiction. For a star the complement is an isolated vertex plus a clique on n-1 vertices, so its matching number is floor((n-1)/2).

### A support-sensitive total domination bound

Let T be nonstar. Write n for order, L for original leaves, l=|L|, H=T-L for the nonleaf core, h=n-l. H is a connected tree of at least two vertices. Let S be the supports (vertices adjacent to original leaves), s=|S|, and R=l-s. Every support is mandatory in a total dominating set. Let P consist of the distinct vertices v of H outside S that are adjacent to a support w having degree 1 in H. Put p=|P| and U=p-R.

We claim

$$
\gamma_t(T)\le\left\lfloor\frac{n+U}{2}\right\rfloor. \tag{1}
$$

Choose S and P initially. All original leaves are dominated, as are all degree-one vertices of H (such a vertex w is a support, and its sole H neighbor is in S or P). Any undominated vertex of H therefore has at least two neighbors in H, all outside S union P. Form a bipartite incidence graph of these undominated vertices as constraints and H-(S union P) as variables, using H-adjacency. This graph is a forest: because H is bipartite, its full open-neighborhood incidence graph is the disjoint union of two copies of H, and we took a subgraph. Every constraint has at least two variable neighbors. Root each incidence component at a variable; color variables with two colors so that each constraint sees both, by giving at least one of its child variables the opposite color from its parent variable. Such a child always exists. Select the smaller of the two global variable color classes (or the smaller separately in each component). It meets every remaining constraint and has at most floor((h-s-p)/2) vertices. The resulting total dominating set has size at most s+p+floor((h-s-p)/2)=floor((n+U)/2).

The proof uses only a forest coloring, not the general total domination bound. In particular p<=s<=l and p<=h-s imply n>=3p, so (1) also gives the familiar tree bound gamma_t<=floor(2n/3).

### The Havel–Hakimi charging lemma

For every nonstar tree,

$$
U=p-R\le 3(k(T)-1). \tag{2}
$$

The case U<=0 is immediate. If all original degrees are at most two, T is a path. P4 has p=0; for every longer path p<=2 and k>=2 (the initial sequence contains at least three twos), so (2) holds. We therefore assume U>0 and maximum degree at least three.

For each of the p distinct bases v in P, choose one corresponding support w_v of degree one in H and one original leaf z_v adjacent to w_v. These are p vertex-disjoint marked triples v--w_v--z_v. Bases are nonsupport nonleaves. A marked support may have several leaves, but it has no other nonleaf neighbor than its base.

Track original vertex labels during the first r high lay-offs (removed residual degrees at least three), with arbitrary consistent tie-breaking. Let X be the r removed vertices, Y=V(T)-X, r>=1. No original leaf is in X. Write e_X,e_Y for numbers of edges of T[X],T[Y]; c_X=r-e_X and c_Y for their numbers of components. Let A count marked bases in X, and B count marked supports in X whose bases are in Y. Exactly p-A-B marked triples lie wholly in Y. Put l_X equal to the number of original leaves adjacent to X. Then

$$
l_X\le R+|S\cap X|,\qquad A+|S\cap X|\le r.
$$

The quotient of the tree by the connected components of T[X] and T[Y] is a tree. Thus e_T(X,Y)=c_X+c_Y-1. Every Y-component uses at least one cross edge, and a singleton that is an original nonleaf uses at least two. There are at most c_X-1 such singletons.

Consider the contributions |C|-2 of each component C of T[Y], whose sum is 2e_Y-|Y|. A component containing j>=1 intact marked triples contributes at least 3j-2>=j. All other components have nonnegative contribution except singletons, giving

$$
2e_Y-|Y|\ge p-A-B-l_X-(c_X-1). \tag{3}
$$

If h_C denotes the number of original nonleaves in a Y-component C, the same count gives sum(h_C-1)=h-r-c_Y. A component with j>=1 intact triples has at least 2j nonleaves and contributes at least j; negative contributions arise only from singleton original leaves. Therefore

$$
h-r-c_Y\ge p-A-B-l_X. \tag{4}
$$

A marked support counted in B is an isolated vertex of T[X]: its base and all its leaf neighbors are outside X. If B<r, there is at least one additional X-component and hence

$$
e_X\le r-B-1. \tag{5}
$$

If B=r, every vertex in X is a core-leaf support (marked, with its base outside X); T-X consists of one connected main component plus the l_X isolated original leaves at these supports. The main component contains all p bases and the two other vertices of each unremoved marked triple, so it has at least 3p-2r vertices and 2p-r original nonleaves. Since U>0, p>=2 in this case: any removed marked support has original degree at least three, and hence at least two original leaves, contributing at least one to R. Thus p=1 would give U<=0.

We now distinguish whether the first zero occurs before or after the maximum becomes at most two.

**Case I: all r high lay-offs finish without producing a zero, and the remaining maximum is at most two.** Let e_HH(X) be the number of internal edges between the removed labels in the Havel–Hakimi realization (each earlier removal connects to the labels it decrements). The sum of removed residual degrees is sum of original degrees on X minus e_HH(X). Thus the number of residual edges is e_Y-e_X+e_HH(X), whether or not those remaining labels induce a particular realization. Since all residual degrees are 1 or 2, the number q of twos is

$$
q=2e_Y-|Y|-2e_X+2e_{HH}(X).
$$

If B<r, (3), the bounds on l_X and A, and (5) imply

$$
q\ge U-2r-B-e_X+1\ge U-3r+2.
$$

If B=r, the main-component size estimate gives 2e_Y-|Y| >=3p-2r-2-l_X >= U+2p-3r-2 >= U-3r+2, and e_X=0. So the same bound holds. The remaining lay-offs on a positive graphical sequence of ones and twos take floor(q/3)+1 steps to the first zero. Therefore

$$
k=r+\lfloor q/3\rfloor+1\ge
\lfloor(U+2)/3\rfloor+1=\lceil U/3\rceil+1.
$$

**Case II: the first zero occurs during a high lay-off, so r=k.** The final step hits a degree-one entry, and hence hits all surviving degree-at-least-two entries. Every original nonleaf of Y must have been decremented at least once by then: if never decremented previously, it still has degree at least two and is hit in that final step. The new zero contributes at least one further decrement, either the first decrement of an original leaf or an additional decrement of an original nonleaf. Hence e_HH(X,Y)>=h-r+1. On the other hand

$$
e_{HH}(X,Y)=\sum_{x\in X}d_T(x)-2e_{HH}(X)
\le e_T(X,Y)+2e_X=c_Y+r+e_X-1.
$$

Consequently h-r-c_Y<=r+e_X-2. If B<r, (4) and (5) give U-r-B<=r+e_X-2 and hence U<=2r+B+e_X-2<=3r-3. If B=r, the main component contains at least 2p-r original nonleaves, so

$$
h-r-c_Y\ge 2p-r-1-l_X\ge U+p-2r-1.
$$

Together with the upper bound r-2 (e_X=0) this gives U+p<=3r-1, and p>=2 implies U<=3r-3. This proves (2) in all cases.

### Sharpness and minimum order

For nonstars, combine (1), (2) and the complement matching lemma:

$$
\gamma_t(T)-\nu(\overline T)
\le \left\lfloor(n+3k-3)/2\right\rfloor-\lfloor n/2\rfloor
\le \lceil3(k-1)/2\rceil.
$$

For stars k=1, gamma_t=2 and the gap is at most 1, attained by P3 and K1,3. For each k>=2 the family in section 2 with p=3(k-1) has exactly that k and gap ceil(3(k-1)/2). Thus the asserted maximum is exact. It is at most k for k<=3. If the original fails on a tree, k>=4 and the tree bound gamma_t<=floor(2n/3) gives floor(2n/3)-floor(n/2)>=5 (stars never fail). For n<=26 that difference is at most 4, either by checking residues modulo six or direct arithmetic. The 27-vertex T_9 attains 5, so 27 is the exact minimum **among trees**.

## 4. General-graph reductions

The following two facts give a clean search reduction for minimum order among all connected graphs; we do not claim that 27 is the minimum for all graphs.

If 0<nu(complement G)<floor(n/2), then gamma_t(G)<=nu(complement G)+1. Indeed apply the Tutte–Berge formula in the complement H. There is a set X with odd-component count of H-X equal to n-2nu+|X|, at least two; also |X|<=nu. In G, two vertices in distinct H-X components dominate all of V-X, and each remaining undominated x in X can be covered by adding any one neighbor. This gives gamma_t<=2+|X|<=nu+1 unless |X|=nu. In that case all H-X components are singleton, so V-X is a clique in G; by connectivity take a crossing edge xu with x in X, u outside X. Its endpoints dominate V-X and x, and at most |X|-1 more choices suffice. If nu=0, G is complete, gamma_t=2 and k=n-1>=2.

If k=1, the largest degree Delta must be at least the number h of nonleaf vertices (the first lay-off hits a one). If G is nonstar, its nonleaf core is connected of order h>=2 and is a total dominating set, so gamma_t<=h. Choosing a maximum-degree vertex and adding at most one neighbor for each vertex it does not dominate gives gamma_t<=n-Delta+1. Hence gamma_t<=min(h,n-h+1)<=floor(n/2)+1. Stars satisfy the original directly, and deficient complement matchings were already handled. Therefore any general counterexample has complement matching floor(n/2) and k>=2. The classical bound gamma_t<=floor(2n/3) implies n>=15. The exact general minimum and a universal analogue of the sharp tree repair remain open.

## 5. Reproduction and status

- [Independent family/atlas checker](../sims/wowii287_agent2.py), git blob 9eec52ce719967f3431fe2ead66610767b2121ec: 198 exact rooted-tree DPs, 48 complement matchings, 994 connected atlas graphs PASS. Python 3, NetworkX.
- [Sharp tree-repair checker](../sims/wowii287_trees_agent2.py), git blob d4b37dd38b7a782d00e56eb9b0741fafffe4b44d: every nonisomorphic tree of orders 3..16 (32,506 total), 1,000 random Prufer trees, 99 sharp witnesses k=2..100 PASS; checks support bound, charging bound, exact gamma_t DP, and the asserted envelope. Fixed seed 28720261202. Computation is corroboration, not a premise.

The 27-vertex counterexample and analytic family resolve the original negatively, subject to independent review and novelty gate. The sharp envelope and minimum tree order are proved analytically. No claim is made of a general minimum counterexample order or of a full general-graph repair. Source indexed open; PDF screenshot unavailable. No additional original count for the sharpened theorem.
