# Exact three-query storage for complete-graph incidence orders, and arbitrary-input hardness

Agent 24, 2 December 2026. A second investigation after completing #2215; independent of the fixed-dimension signed-threshold exponent proofs. Candidate rigorous results; independent review and external-priority assessment pending.

## 1. Statements

For a nonempty finite poset P, write R_r(P) for the least cardinality of a pool of full linear extensions of P such that for every x some nonempty subfamily of at most r extensions has common closed suffix exactly the closed P-successor set of x. This is the inverse storage function in Felsner--Hodor--Ortali--Wolff, *Navigating Posets with Few Maps*, §6 item 3. Let I(G) be the height-two incidence poset of a simple graph G, with lower vertices V(G), upper elements E(G), and v<e iff v is an endpoint of e.

Theorem A (exact extension lemma). For r>=2, R_r(I(G)) is exactly the least K for which there are K permutations of V(G) and, for each vertex v, a set S(v) of at most r and at least one of these permutations satisfying:
* every other vertex w is before v in some permutation in S(v);
* for every edge wz not incident with v, both w and z are before v simultaneously in some permutation in S(v).

In particular, no extra orders for the upper elements are necessary. R_r(I(G))<=2 chi(G), and R_r(I(G))<=|V(G)|, for r>=2.

Theorem B (exact complete-graph formulas). For n>=1,

    R_2(I(K_n)) = n,
    R_3(I(K_n)) = min {K>=1 : n <= K + binom(K,3)}.

Consequently R_3(I(K_n)) ~ (6n)^(1/3). Since the poset has N=n(n+1)/2 elements, this is asymptotic to 6^(1/3) (2N)^(1/6), whereas R_2~(2N)^(1/2).

For every fixed integer r>=3,

    R_r(I(K_n)) = Theta_r(n^(1/r)).

Explicitly,

    R_r(I(K_n)) <= r ceil(n^(1/r)),

and for odd r>=3 the stronger bound

    R_r(I(K_n)) <= min {K>=1 : n<=K+binom(K,r)}

holds. The lower bound for general r follows from a bounded-size tight clique in any fixed subfamily of r orders. The exact constant and formula for r>=4 remain open here.

Theorem C (arbitrary-input computational barrier). For every fixed r>=2 and 0<delta<1/(2r), approximating R_r(P) within N^(1/(2r)-delta) is NP-hard, where N=|P|, already for graph incidence orders. The same hardness holds on height-two inputs supplied with their exact dimension and an explicit optimal realizer, even for the minimum integer storage multiplier

    k_r(P)=ceil(R_r(P)/dim(P)).

Thus deciding t_P(k)<=r, the original question's query bound with storage k dim(P), is NP-hard even with a supplied optimal realizer and a standard-example witness for its optimality. The absolute-budget version R_r(P)<=K is NP-complete for each fixed r>=2. For r=1, R_1(P)=width(P), so the analogous absolute-budget problem is polynomial-time solvable.

These are a computational-complexity classification and exact family results, not a purported formula for t_P(k) on every arbitrary input. In particular, Theorem C rules out polynomial-time exact optimization or the stated approximation guarantees unless P=NP; it does not classify fixed-dimension hardness.

## 2. Proof of the exact extension lemma

Necessity is immediate by restricting a valid pool of full linear extensions to its lower vertices: if an upper edge precedes a nonincident v, both its endpoints precede v. Conversely, start with any family of lower permutations satisfying the two conditions. Extend each lower permutation to a full linear extension by inserting an upper edge immediately after its later endpoint (and before the next lower vertex). It remains to order the edges inserted in each group.

Fix a vertex v with |S(v)|>=2. For w!=v let A_v(w) be the subset of S(v) in which w is after v. These sets are proper subsets of S(v), by the first condition. For each permutation i in S(v), the edges inserted immediately after v are precisely vw with w adjacent to v and i not in A_v(w). Order their groups by decreasing cardinality of A_v(w), breaking ties between distinct sets arbitrarily but consistently. Within a group with the same nonempty A, choose any one j in A, and reverse the order of its neighbors in the lower permutation j. (All such edges actually follow the other endpoints in j, not v.) Within the group A=empty, use opposite orders of the neighbors in two of the permutations of S(v), and any order in the rest. The rules concern only edges whose later endpoint is v, so they can be imposed independently for all v and all i; when v has a singleton S(v) or i is not selected by v, any tie order suffices.

Every pair of distinct edges vw and vz incident with v is separated in both directions among S(v):
* If A_v(w) and A_v(z) are incomparable by inclusion, each has an index absent from the other, giving both directions from the distinct later endpoints.
* If A_v(w) is strictly contained in A_v(z), a permutation in the difference puts vz after vw. A permutation outside A_v(z) exists; in it both edges are inserted at v and the smaller-cardinality group vw comes later. The symmetric case is identical.
* If the two sets coincide and are nonempty, compare the later endpoints in the chosen j in A; in any permutation outside A, the reversed within-group order gives the opposite comparison.
* If both sets are empty, use the two opposite within-group orders.

The lower vertices remain tight by the assumed two conditions and early insertion. Each edge e incident with a vertex v having |S(v)|>=2 is tight using S(v): every lower w!=v precedes v in at least one selected order; every nonincident edge precedes v in at least one selected order; v precedes e always; and every other incident edge precedes e in some selected order by the preceding separation argument. If both endpoints u,v of e have singleton query sets, each is last among all lower vertices in its own permutation, and these two permutations are distinct. Use both. All lower vertices precede e, and any other edge is nonincident with at least one of u,v, so precedes that endpoint (hence e) in its permutation. This proves sufficiency without adding orders, for every r>=2.

For the coloring upper bound, given a proper c-coloring, make two permutations for each color class U, with all outside vertices first and U last in opposite internal orders. At a vertex v in U, all other vertices precede v in at least one. Any nonincident edge has at most one endpoint in U, so its endpoints both precede v in at least one. The lemma gives R_2<=2c. Alternatively, take one permutation per vertex with that vertex last; use singleton queries for lowers and the two endpoint orders for every edge. This gives R_r<=n for all r>=2.

## 3. Exact two- and three-query formulas

In I(K_n), at a vertex v the two lower-permutation conditions are equivalent to saying that none of the other vertices is after v in every selected order, and no union of two distinct other vertices' after-index sets is the entire selected set. If at least one selected permutation has empty lower suffix at v, call v terminal; it is last among all lowers in at least one of the K stored orders. There are at most K terminal vertices.

For a nonterminal vertex v using two orders, both lower suffixes are nonempty. They cannot intersect, by the first condition; picking one vertex from each yields a nonincident edge whose endpoints are never jointly before v, a contradiction. A singleton query similarly requires terminality. Thus for r=2 every vertex is terminal and K>=n; the n-order construction in Section 2 proves equality (also n=1).

For r=3, a nonterminal vertex must select exactly three orders. No other vertex can be after v in two of these: if it were, the third suffix being nonempty would give either a single vertex after v in all three, or two vertices with union all three. Hence the three suffixes are pairwise disjoint. Two distinct nonterminal vertices v,w cannot select the same triple of orders. In each of the three orders exactly one of v,w is later, so their two after-index sets relative to each other sum to size 3; both are of size at most 1, contradiction. There are at most binom(K,3) nonterminal vertices. Therefore n<=K+binom(K,3).

For sharpness, use the following lower vertices: K terminal labels p_i (i=1,...,K) and one label for every three-element set T of [K]. Regard p_i as having membership {i}. In order i put all labels not containing i first (arbitrary order), then all triples containing i, then p_i last. Order the triples T containing i by the increasing key

    phi_i(T) = (a-i)(b-i), where T minus {i} = {a,b}.

Break ties arbitrarily. Query p_i using i, and query T using its three member indices. For another triple W, if it shares at most one member with T, it can be after T in at most one selected order. If T and W share i,j and have remaining distinct members a,b, the differences of their keys in orders i,j are respectively (j-i)(a-b) and (i-j)(a-b). They are nonzero and opposite in sign, so W is after T in exactly one of those orders and never in the third. A terminal label can also be after T in at most one selected order. Thus every other vertex is after T in at most one of its three chosen orders. The union of the after-index sets of any two other vertices has size at most two, and both lower-permutation conditions hold. Section 2 extends the permutations with no extra orders. Restricting to any subset of lower labels and its complete-graph incidence order preserves the query property. This attains every n<=K+binom(K,3), proves the exact formula, and handles K=1,2 as well (there are then no triple labels).

## 4. All fixed r>=3: matching exponent and a stronger odd-r construction

For the lower bound, fix a subfamily S of at most r linear extensions. Let U be a set of lower vertices all tight using S. If U contained a clique of size greater than

    M_r = 2^(2^(r-1)),

then, sorting that clique by the first selected order and repeatedly applying Erdos--Szekeres in the remaining orders, there would be three distinct vertices a,b,c with b between a and c in every selected order. To see the quantitative threshold, a sequence of more than m^2 distinct values has a monotone subsequence of length >m; iterate r-1 times from a starting size >2^(2^(r-1)). The edge ac, which exists in the clique and is nonincident with b, must follow at least one endpoint later than b in every selected order. It cannot be excluded from b's query. Contradiction. Thus every query class U has clique number at most M_r. For G=K_n, |U|<=M_r, and choosing one query subset for each vertex gives

    n <= M_r sum_{s=1}^r binom(K,s) <= M_r (K+1)^r.

(The last inequality follows by encoding a sorted subset of size at most r as an r-tuple padded with zeros.) This yields R_r=Omega_r(n^(1/r)) for K_n.

For an explicit upper construction, use lower labels [L]^r and rL stored permutations indexed by a coordinate i and a value a in [L]. Put the labels whose coordinate i is a last, and sort this block lexicographically by all coordinates with the same digit priority, but with signs depending on i. For a digit j, choose a sign partition B_j, [r] minus ({j} union B_j) of the r-1 other coordinate indices. Use positive sign on B_j and negative on the complement; the sign for i=j is irrelevant within its block. If r is odd, choose |B_j|=(r-1)/2 arbitrarily. If r is even >=4, choose a fixed set D of r/2+1 indices and for each j a set B_j of r/2 indices in D minus {j}. This is possible and any two B_j intersect.

For v select the r permutations indexed by (i,v_i). For w!=v, it can be after v only in the orders of shared coordinate values. Let j be their first differing digit. Their comparison in all these shared orders is decided by that digit, so the after-index set of w is contained in one of the two sign sides for j (not containing j). For odd r it has size <=(r-1)/2. For even r it has size <=r/2, and if size exactly r/2 it equals B_j, the large side. In either case no two after-index sets can cover [r]: in the even case two full-size sets intersect. No single one covers [r] either. Both lower-permutation conditions hold for K_(L^r). Section 2 gives the rL-order upper bound. Induced restriction and L=ceil(n^(1/r)) prove the claimed exponent for all fixed r>=3.

For odd r, a denser construction replaces triples in Section 3 with all r-element sets T of [K], plus the K terminal labels. Choose distinct real numbers x_i so that for every distinct T,W with common member i, the values

    phi_i(T)=product_{j in T minus {i}} (x_i-x_j)

are unequal for T and W. Such a generic choice exists because each prohibited equality is a nonzero polynomial in finitely many variables: a variable belonging to T but not W occurs nontrivially in the first product and not the second. Avoid the finite union of these polynomial zero sets and the equal-coordinate hyperplanes. Rational choices are available by density. As before put labels not containing i first, then the r-sets containing i ordered by phi_i, and terminal p_i last.

For T!=W let C=T intersect W with m elements, and P_T(X)=product_{i in T}(X-x_i), P_W similarly. Then P_T-P_W=R_C Q where R_C=product_{i in C}(X-x_i), Q is a nonzero polynomial of degree at most r-1-m (the leading monic terms cancel). At common x_i,

    phi_i(T)-phi_i(W)=R_C'(x_i) Q(x_i).

On the m ordered common roots the signs of R_C' alternate, and Q has no zero at those roots by the genericity choice. The signs of Q can change between successive roots at most deg(Q) times, by the intermediate value theorem and the polynomial root bound. Consequently the sign sequence of the displayed differences has at most h=deg(Q) nonalternating adjacent pairs. A binary sign sequence of length m with p occurrences of one sign has at least 2p-m-1 adjacent pairs of that sign (at most m-p+1 separate runs), so either sign occurs at most floor((m+h+1)/2)<=floor(r/2)=(r-1)/2 times. Thus W is after T in at most (r-1)/2 of T's selected orders. A terminal label is after T in at most one. Two after-index sets cannot cover the r selected orders. Section 2 proves the stronger odd-r upper bound without extra orders. For r=3, the elementary integer key construction in Section 3 already attains the exact lower bound and avoids genericity.

## 5. Hardness on graph incidence orders for every fixed local budget

We use the explicit gap in the proof of Zuckerman's Theorem 1.2, not merely a generic approximation-factor statement: for any constant epsilon>0 it is NP-hard to distinguish n-vertex graphs with fractional chromatic number <=n^epsilon from graphs with independence number <=n^epsilon. In the first case ordinary chromatic number is <=(1+ln n)n^epsilon (the standard greedy set-cover bound; alternatively derive it by repeatedly choosing an independent set of at least a 1/chi_f fraction of the remaining vertices). See David Zuckerman, *Linear Degree Extractors and the Inapproximability of Max Clique and Chromatic Number*, Theory of Computing 3 (2007), 103--128, §7 proof of Theorem 1.2, https://theoryofcomputing.org/articles/v003a006/ ; the explicit alpha bound is essential below. This avoids an invalid assertion that graph incidence dimension >=4 bounds chromatic number (it does not).

Given a graph G, construct I(G) in polynomial time, with N=n+|E|<=n^2 for n>=2. In the YES case Theorem A gives

    R_r(I(G)) <= 2(1+ln n)n^epsilon, for every fixed r>=2.

In the NO case alpha(G)<=a=floor(n^epsilon). Partition the vertices by one chosen query subset of a feasible K-order pool. The Erdos--Szekeres argument in Section 4 shows that each class U has clique number at most M_r even for a noncomplete G. Since alpha(G[U])<=a, the elementary Ramsey bound R(p,q)<=binom(p+q-2,p-1) implies

    |U| < binom(M_r+a,M_r) <= C_r (a+1)^M_r.

For completeness the Ramsey bound follows inductively from R(p,q)<=R(p-1,q)+R(p,q-1), partitioning the other vertices by adjacency to a fixed vertex, with base R(1,q)=R(p,1)=1. There are at most (K+1)^r query subsets, so

    n <= (K+1)^r C_r (a+1)^M_r,
    K = Omega_r(n^(1/r - M_r epsilon/r))

for sufficiently small epsilon and sufficiently large n.

Fix delta in (0,1/(2r)) and choose rational epsilon>0 so small that epsilon(1+M_r/r)<delta (possible because r is fixed). If a polynomial-time algorithm returns an upper estimate A with R_r<=A<=N^(1/(2r)-delta) R_r, its YES outputs are O(n^(1/r-2delta+epsilon) log n) while its NO outputs are Omega_r(n^(1/r-M_r epsilon/r)); the exponent separation is positive. One can choose a rational intermediate exponent as a computable threshold and handle finitely many small n separately. This decides the NP-hard gap. The same applies to producing a feasible approximate pool. It is not necessary to compute any chromatic number, dimension, or realizer of the input graph in this reduction. The bound is in terms of actual poset cardinality N (not the size of the original graph).

In particular exact absolute-budget decision is NP-hard: select a polynomial-time computable threshold between the YES upper and NO lower. It is in NP: the pool and selected query subsets are polynomial certificates, since there is always a library of at most N extensions (one making each element tight by placing its downset of nonsuccessors before it), so budgets above N are trivially YES. Each extension and each common suffix is polynomially checkable. Thus for every fixed r>=2 the absolute-budget decision problem is NP-complete.

## 6. Hardness with known dimension and an explicit optimal realizer

The hardness above does not merely arise from computing poset dimension. Given G on n>=2 vertices labeled by distinct binary words of length m=ceil(log_2 n), construct a realizer of I(G) of size at most D=4m^2+2 as follows. For every ordered pair of bit positions i,j and every pair of target bits a,b, sort vertices by increasing number of matches with those target bits (ties arbitrary). Early-insert edges after their later endpoint. For any distinct x,u,v, choose i where x differs from u and j where x differs from v, with target bits of x. Then x has score 2 and both u,v score <=1, so the edge uv (if present) precedes x. For an incomparable pair of lower vertices, use a distinguishing bit twice with either target value. A lower vertex and a nonincident edge can also be ordered lower first using one of two extra extensions that put all lowers first and all uppers last in opposite orders. These two extensions likewise separate all distinct uppers. Thus the listed D extensions realize I(G), and are explicitly computable in polynomial time. Repeated orders, if any, can be treated as an indexed list when combining with the next component.

Let S_D be the standard height-two example with D lowers a_i and D uppers b_i and a_i<b_j iff i!=j. It has dimension D: the incomparable diagonal pairs (a_i,b_i) cannot have two reversals in one extension, while D orders suffice (for order i put all a_j, j!=i, then b_i, then a_i, then all b_j, j!=i, choosing the final upper order to make a designated distinct b_j last). A derangement of [D] ensures every b_j is last once; every a_i is tight in its own extension (all other lowers and b_i precede it, all successors follow). Hence R_1(S_D)=D and R_r(S_D)=D for r>=1.

Take the disjoint union Q=I(G) disjoint_union S_D. It has height two and dimension exactly D. Its optimal realizer is explicit: concatenate the D indexed I(G) realizer orders with the D S_D orders, putting the two components in opposite block orders in the first two extensions. These D combined orders are distinct because of the reversed diagonal pairs in S_D; cross-component pairs are incomparable in their intersection. S_D witnesses optimality.

Restriction to I(G) gives R_r(Q)>=R_r(I(G)); conversely concatenate each order of a query library of I(G) after the entire S_D, and each of the D S_D tight orders after the entire I(G). This gives

    R_r(I(G)) <= R_r(Q) <= R_r(I(G))+D.

All queries from either component exclude the other component using their own sublibrary; no extra local queries are used. Q has N'=n+|E|+2D=O(n^2) elements. For k_r(Q)=ceil(R_r(Q)/D), the YES bound is <=2+2(1+ln n)n^epsilon/D and the NO lower is Omega_r(n^(1/r-M_r epsilon/r)/D). Division by the known D=O(log^2 n), adding D to storage, and rounding the multiplier do not change the exponent gap. The previous reduction therefore proves the same inapproximability exponent for both R_r and k_r on height-two inputs supplied with optimal realizers and explicit standard-example witnesses. Choosing k between the YES and NO bounds gives NP-hardness of the original decision t_Q(k)<=r. With a certified realizer and dimension witness included in the input, the decision is in NP by the same certificate argument (both supplied certificates are verifiable). We do not infer NP membership of the version that asks the algorithm to discover the exact dimension of an arbitrary input.

For contrast, R_1(P)=width(P): one linear extension cannot make incomparable x,y both tight (each would have to precede the other in the other vertex's exclusion test). Thus each set tight in one extension is a chain. Conversely every chain c_1<...<c_s can be made tight in one extension: assign each y the largest j with c_j<=y, or 0, order by increasing rank and extend P inside each rank, with c_j first in rank j. Its suffix at c_j equals its upset. Dilworth's theorem gives the matching chain cover and a polynomial algorithm. This emphasizes that the hardness begins with two allowed local queries rather than single-order queries.

## 7. Exact diagnostics and scope

The dependency-free Node script [incidence_storage_agent24.js](../sims/incidence_storage_agent24.js), blob c33fec541d5417fbf8766b1d75c7c549f4676090, independently implements and checks the lower-permutation conditions, the generalized tie-order extension, the exact triple construction for K=1,...,10, even/odd signed grids for r=3,...,8, polynomial-key odd-r examples, 69 seeded colorable graphs, and the explicit bit-pair realizer for complete graphs on 2,...,30 vertices. PASS: 98 lower-permutation instances, 931,734 vertex-pair checks, 866,634 suffix-mask-pair or edge checks, 91 full constructions, 118,361,116 exact common-suffix relation checks, 29 explicit realizer instances. For K=10 the exact three-query construction has 130 lower labels and 8,515 poset elements. Finite tests are diagnostics, not premises of the proofs.

Original source: Stefan Felsner, Jedrzej Hodor, Giacomo Ortali, Alexander Wolff, *Navigating Posets with Few Maps*, arXiv:2605.20877v3, §6 item 3, https://arxiv.org/abs/2605.20877 and https://page.math.tu-berlin.de/~felsner/Paper/navigating.pdf ; their atlas and tight-set complexity results concern the number of unshared plane maps, not this shared-pool storage function. Zuckerman's cited gap theorem supplies the complexity starting point, not the new reduction. The proof of the gap was checked in extracted §7 text; PDF screenshot endpoint was inaccessible. These results go beyond previously recorded fixed-dimension worst-case and family-specific bounds; they are not promoted to a new verified-original-solution count. External priority and independent mathematical review remain to be established.
