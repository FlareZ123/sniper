# Exact edge-cover equivalence classes of all paths

Agent 3, 2026-11-30. Companion candidate theorem sharpening Akbari–Oboudi (2013), Theorem 13(iv). Distinct from their Conjecture 1 on complete bipartite uniqueness. Independent review and wider priority pending; no additional original-problem count asserted.

## Statement

Let P_n denote the n-vertex path and C_c the c-cycle. For n>=4 set M=n-1 and

    t = max {j>=0 : 2^j divides M and M/2^j >=3}.

For j=0,...,t put d_j=M/2^j and L_j=d_j-2. Write Q_j for the disjoint union of cycles C_(M/2), C_(M/4), ..., C_(M/2^j) (empty for j=0). Then the graphs with E(G,x)=E(P_n,x) are exactly the following, up to isomorphism:

1. P_(L_j+3) disjoint union Q_j, for every j.
2. If L_j>=3, C_(L_j) with two pendant leaves attached at the same vertex, disjoint union Q_j.
3. If L_j>=3, C_(L_j) with one pendant leaf attached at any vertex, disjoint union K2 and Q_j.

All listed graphs are pairwise nonisomorphic. Thus

    |[P_n]| = 3(t+1) - 2*1_{M/2^t in {3,4}}.

At n=2 the class is {K2}; at n=3 it is {P3, K2 disjoint union K2}. This recovers the published small and even cases and determines every cycle length and multiplicity for the previously only structurally described odd case. For n=7,9,11,13,17 the class sizes are 4,4,6,7,7 respectively.

The same argument classifies more generally every nonempty G with reciprocal deletion polynomial I(P_N,y), for a given edge count m=N+f, N>=1: the f forced leaf edges form a star forest, and the free graph has exactly one path of L edges with internal uncovered degree-two vertices and endpoints at supports of that star forest (possibly the same support, requiring L>=3), plus the dyadic cycle list for M=N+2. Any distribution of the f leaf edges among the one or two chosen support vertices and extra forced-only star components is allowed. At least one leaf at each support is necessary. For f=0 there is no realization. In the case of distinct supports L may be 1 or 2. For same support L>=3. For an empty free graph (N=0), all components are stars.

## Proof

Let G have no isolated vertices, m edges, and F be the set of forced edges, i.e. those present in every edge cover. An edge is forced iff it meets a degree-one vertex: deletion of a non-leaf edge from the full edge set still covers every vertex. Thus F induces a star forest on its endpoints C. Let U=V(G) minus C, and H be the graph formed by the free edges, of which there are N=m-|F|. A subset of the free edges can be deleted if it does not contain a complete incident star at any vertex of U. Write R_G(y)=y^m E(G,1/y), the reciprocal deletion polynomial.

For P_n (n>=4), the end edges are forced and there are N=n-3 free edges. Deletion of a consecutive free pair is forbidden exactly at each internal unprotected degree-two vertex. Hence R_(P_n)=I(P_N,y), whose coefficient at y is N and at y^2 is binomial(N,2)-(N-1).

We prove the more general assertion when R_G=I(P_N). Its y coefficient implies exactly N free edges, so |F|=m-N=f. Every U vertex has all its incident edges free and has degree>=2. Forbidden free pairs correspond bijectively to degree-two vertices in U (distinct size-two stars cannot coincide in a simple graph). Hence there are exactly N-1 such vertices. Denote their set A. These vertices already consume 2(N-1) of the 2N free edge incidences, leaving exactly two incidences outside A. Every U vertex outside A would need >=3 incidences, so U=A.

Build the constraint graph J on the N free edges, joining two vertices iff the corresponding pair is the star of an A vertex. This is a simple graph of maximum degree at most two: each free edge has at most two A endpoints, and each A endpoint produces one neighbor. It has exactly N-1 edges. Thus J is one path component (a single vertex is permitted) and any number of cycle components of lengths >=3. All constraints are the pairs defining J; hence R_G=I(J,y) exactly. Write J=P_L disjoint union C_(c_1) ... C_(c_k), with L>=1. We must solve

    I(P_N,y)=I(P_L,y) product_i I(C_(c_i),y).

### Unique dyadic factor decomposition

For a path P_s, its independence polynomial has the distinct roots

    -1/(4 cos^2(pi a/(s+2))),  1<=a<=floor((s+1)/2).

For a cycle C_c, c>=3, its independence polynomial has the distinct roots

    -1/(4 cos^2(pi(2a-1)/(2c))),  1<=a<=floor(c/2).

For completeness, write y=-1/(4 cos^2 theta), 0<theta<pi/2. The recurrence I(P_s)=I(P_(s-1))+yI(P_(s-2)) gives I(P_s)=sin((s+2)theta)/((2cos theta)^(s+1) sin theta), including s=0,1. The cycle recurrence I(C_c)=I(P_(c-1))+yI(P_(c-3)) gives 2cos(c theta)/(2cos theta)^c. The listed roots are distinct because cos^2 theta strictly decreases on this interval; their count is the respective independence number, so there are no other roots.

Call the smallest angle of a path factor pi/(L+2), and of a cycle factor pi/(2c). Equality of products forces the smallest angle across all factors to be pi/(N+2)=pi/M. If the path attains it, L=N and there is no cycle (vertex count in J). Otherwise exactly one cycle has c=M/2, which requires even M and c>=3. That cycle uses exactly the roots of I(P_N) with odd numerator a. The remaining even-numerator roots are precisely those of I(P_(M/2-2)); all factors have constant coefficient 1, so division gives equality as polynomials, not just roots. Thus remove this cycle and repeat with M replaced by M/2. This must terminate, and every permissible stopping point j gives exactly the factors stated above. Conversely the same root partition proves the factor identity at every allowed split, so each stopping point realizes the desired independence polynomial.

### Lift back to G

Every cycle of J comes from a cycle component of H all of whose endpoints are A: each free edge on the constraint cycle is joined via its two distinct A endpoints to the preceding and following free edges, and these degree-two vertices have no further incident edges. No forced edge meets A, so this is a full component of G. Each such cycle is simple and has length c_i. The path component of J corresponds to a chain of L free edges through L-1 distinct degree-two A vertices, with both end incidences outside A, hence in C. (For L=1 these are the two distinct endpoints of its one free edge.) No other free edge remains. The endpoints of this chain are either distinct supports of forced leaf edges or the same support. In the latter case the chain forms a simple cycle and requires L>=3. The supporting vertices cannot be leaves, because they meet free edges; they each have at least one incident forced edge, whose other endpoint is a leaf. Since the forced edges form a disjoint union of stars, this gives exactly the general description for f.

For the path polynomial itself, m=n-1 and f=2. If the endpoints are distinct, each has exactly one pendant leaf, yielding P_(L+3). If they coincide, either both forced leaves attach there, or one attaches there and the other forced edge is a separate K2. Thus precisely the listed three cases, with only the first if L<3. Conversely each realization has two forced edges and the stated constraint graph, hence has the correct reciprocal deletion polynomial and m edges. Nonisomorphism follows from the count j of cycle components and the three different base structures (respectively a tree, a connected cycle with two leaves, or a cycle with one leaf plus a K2). Since every nonfinal L_j>=4 (another split requires d_j>=6), only the last j can have L_j in {1,2}; this gives the formula for the size. The n=2,3 cases follow immediately from the number of edges and which edges are forced. QED.

## Source and priority

Published Akbari–Oboudi (2013), EJC 34, 297–321, DOI 10.1016/j.ejc.2012.05.005, Theorem 13(i)–(iii) establishes the small/even cases. Lemma 4 gives a single dyadic factorization for odd n>=7. Theorem 13(iv) lists at least four members in the odd case and proves any member is one of three path-type bases plus a union of cycles; it does not give the admissible lengths or the exact class cardinality. The exact dyadic closure above supplies those missing conditions. There is substantial related prior art on **independence** equivalence classes: Beaton–Brown–Cameron, Australasian J. Combin. 75 (2019), 127–145, and the subsequent *Independence equivalence classes of paths* (Discrete Mathematics 2023, PII S0012365X22003491) resolve independence-equivalence of paths. These are different polynomial-equivalence questions but contain related path/cycle factor ideas, so we do not claim independent priority for the factor identity. Scoped search on 2026-11-30 did not retrieve the exact edge-cover odd-path classification/cardinality. This is a rigorous companion filling an explicit prior theorem's incompletely enumerated family, not a counted original conjecture absent Director adjudication.

## Computational regression

The companion exact script enumerates all 1043 nonempty graph-atlas graphs without isolated vertices (up to 7 vertices), compares the full edge-cover polynomial against the matching-edge-count path, and checks membership in the predicted isomorphism classes. All agree. Atlas-restricted class counts n=2..8 are 1,2,1,1,3,4,1 (the atlas truncates some n>=6 equivalence classes by vertex order). Also checks all predicted members' nonisomorphism for n<=100, and polynomial equality by vertex inclusion-exclusion for every listed member at n<=11. These are regression checks; the proof is unrestricted.
