# Exact Q8 threshold maximum: 144 (A106, 2026-12-13)

**Original A56 proof ACCEPT**, exact manuscript blob d2b4e220b15644210feb97f5519dbd1b2a29eaed and original checker blob 303a6d8281ab67a7782b1ee46bd23b76a7c159eb. Independently reconstructed the mathematical reduction, wrote a distinct C++ bitset replay, and matched both exhaustive node counts. Source MATCH and scoped priority CLEAR for the exact MSE hypercube question. This is the first nonauthor acceptance recorded here; a second distinct nonauthor review is required before original promotion.

**New stronger theorem (A106 author-level):** the maximum number of vertices of indegree at least 7 in any orientation of Q8 is exactly 144, two below the elementary bound 146. Equivalently, the maximum induced pseudoforest order in Q8 is 144. This companion requires independent review and is not another count of Hans's original question.

## 1. Orientation and pseudoforest

In an orientation of Q8, select any S of high vertices, each of outdegree at most one. For every T subset S, internal edges have distinct tails in T, so e(T)<=|T|. Therefore each connected induced component is a tree or unicyclic: a spanning tree uses v-1 edges and there is at most one additional edge. The converse follows by orienting each tree towards a root and each unicyclic component towards its cyclic core with a cyclic orientation, and directing every crossing edge into S. Hence the extremal high count equals the maximum induced pseudoforest order. We use only the forward implication for the upper bound.

Q8 has 256 vertices, parity classes of size 128, and 1024 edges. Suppose there are at least 145 high vertices, and choose S of exactly 145. Let U be its 111-vertex complement. The identity e(S)=1024-8|U|+e(U)=136+e(U), obtained by counting edges incident to U, gives e(U)<=9.

## 2. The smaller low-parity class has size zero or one

Let W be the smaller parity part of U, of size m<=55. If m>0, the opposite part of U has 111-m vertices, leaving 17+m high vertices there. At most e(U)<=9 of W's distinct neighbors can lie in U, so |N(W)|<=m+26.

Deleting a coordinate identifies each parity class with Q7 bijectively and identifies the open bipartite neighborhood with the closed radius-one neighborhood in Q7. By Harper's vertex-isoperimetric theorem, the minimum such neighborhood among sets of m points is attained by the initial simplicial segment. In increasing weight and then reverse binary-integer order (the most significant bit is the smallest coordinate), the independently computed minimum of |N[I_m]|-m for 10<=m<=55 is 28. Thus m<=9. The original A56 range 5<=m<=55 has minimum 21; both exact table bounds also pass the new kernel checks.

For any w in W, let h be its number of neighbors in S. Each pair of these h neighbors has a unique other common neighbor z of w's parity, obtained by flipping the two corresponding coordinates of w. These choose(h,2) vertices are distinct, and at most m-1 are low. If q of them are high, the h high neighbors plus the q high two-flip vertices span at least 2q edges, so q<=h. Consequently choose(h,2)-h<=m-1.

Choose w with minimum low-degree in W; since the sum of low-degrees over W equals e(U)<=9, m(8-h)<=9. For 1<=m<=9, the two inequalities imply m=1. Explicitly h>=6 is impossible because choose(6,2)-6=9>m-1; hence m<=3. At m=3, h>=5 is impossible and m(8-h)>=12; at m=2, h>=4 is impossible and m(8-h)>=10. Both contradict the budget. At m=1, the local inequality gives h<=3. The Lean lemmas mixed_small and one_defect check the exact integer implications independently.

Thus either all 111 low vertices have one parity, or precisely one w has the minority low parity.

## 3. No-defect case

If m=0, after translation S includes all 128 odd vertices and 17 even centers R. Write B(x) for the eight odd neighbors of an even center x. Distinct even centers have common neighbors iff their Hamming distance is two, in which case they have exactly two common neighbors and induce a 4-cycle with them. A pseudoforest component cannot contain two distinct cycles, so the distance-two graph of R is a matching plus isolates. Blocks of different components are disjoint: a shared odd neighbor would imply another distance-two edge.

A singleton block has size 8 and a pair block size 14. With p pairs and s singletons, 2p+s=17 and 14p+8s<=128, hence 4<=p<=8. There is a pair; an even translation followed by permutation of the eight coordinates maps its centers to (0,3). The search below checks every such packing. All five cases fail.

For independent review of the original 146 obstruction, if |S|=146 then |U|=110, e(S)=144+e(U), e(U)<=2. For mixed U with m<=55, |N(W)|<=m+20, so the Harper table forces m<=4. A low w has at least six high neighbors; the local inequality fails since 9>m-1. Thus m=0 and there are 18 even centers. The only possible (p,s) are (8,2),(9,0). The distinct C++ checker independently reproduces A56's 1,951 and 10,445 nodes, both impossible. This is the complete original proof, not reliance on the new 145 claim.

## 4. One-defect case

If m=1, translate and if needed swap parity so that the unique missing odd vertex is w=1. There are 127 high odd vertices and 18 high even centers R. Let t be the number of centers adjacent to w; Section 2 gives t<=3. If t=0, restoring w adds only an isolated vertex, reducing to the already excluded full-parity 18-center packing (or a 17-center subpacking).

For t>0, call those t centers special. Permuting coordinates around w (translate w to zero, permute, translate back) makes them the first t of w xor 2^i for i=0,...,7. All special centers are mutually distance two. Each pair has exactly one common high odd neighbor (the other is w). For three special centers their three pairwise high common neighbors are distinct, so they already form a 6-cycle. Every other distance-two pair of centers gives a 4-cycle, since neither can share the deleted vertex unless both are special.

Define the intersection graph of centers by nonempty intersection of their surviving odd neighborhoods. The special centers form a connected component or part of one. If t=3, this component cannot have any ordinary center attached: the first attachment creates a 4-cycle in the same component as the 6-cycle. If t=1 or 2, the special centers alone form a tree; there may be at most one other distance-two edge in that connected component, since each such edge contributes a distinct 4-cycle. Thus the component consists of the special centers alone, or (only t<=2) also one ordinary center at distance two from exactly one special center. In particular there cannot be a path to additional centers, or an ordinary center joined to two specials. Every remaining component consists of a singleton or pair of ordinary centers, because all its distance-two edges give 4-cycles. This exhausts the possibilities. The surviving neighborhood blocks of distinct components are disjoint by definition.

Enumerate the fixed component: special centers alone, plus each permissible single ordinary extension when t<=2. Reserve w itself and the union of their full odd balls (including w); all remaining centers are ordinary and their full balls must be disjoint from that reserved set. For each fixed component of c centers, the remaining p pairs and s singletons satisfy 2p+s=18-c and 14p+8s<=number of free odd vertices. The exact replay enumerates every nonnegative pair count satisfying these conditions. It finds 22 fixed options and 43 feasible volume cases for t=1, 31 options and 62 cases for t=2, and one option and two cases for t=3. All 107 cases fail.

## 5. Exhaustive checker and output

[q8_exact_agent106.cpp](../sims/q8_exact_agent106.cpp), exact blob 114ac18c312ee9d5d1673a5f1e44bcbcf0010e88, independently implements integer bitmask search. Each odd vertex corresponds bijectively to one of 128 bits; the complete candidate list contains 128 singletons and 1792 distance-two pairs. A block mask is exactly the union of its centers' odd neighborhoods. For full parity the pair (0,3) is fixed; for the defect case reserve its fixed component and missing point. Initial available blocks avoid these reserved bits.

Invariant: remaining pair/single counts rp,rs, free mask F, nonnegative slack u with |F|=14rp+8rs+u; available options include every block that could occur in a remaining solution. Filter only by type demand and containment in F. If there are insufficient options of either required type, reject. Any free bit in no option must be unused; if such bits exceed slack reject, else remove them and decrement slack accordingly. Choose a remaining point of minimum positive incidence. In any solution that point is either in a unique selected compatible block or unused. Branch on every containing block and on leaving it unused when slack>0. Removing its block or the point maintains the invariant and strictly decreases |F|. If rp=rs=0, the empty continuation is a valid solution. This proves correctness and exhaustion by induction on |F|. No floating point, heuristic rejection or MILP status is used. Choice of least incidence only affects running time. All bitwise operations are unsigned 128-bit, and all shifts are by indices 0..127.

Reproduce with:

    g++ -std=c++20 -O3 -Wall -Wextra -Werror q8_exact_agent106.cpp -o q8_exact
    ./q8_exact

Exact output:

    Harper: min boundary m=5..55 is 21; m=10..55 is 28
    full: m=18 p=8 s=2 slack=0 nodes=1951 ok=0
    full: m=18 p=9 s=0 slack=2 nodes=10445 ok=0
    full: m=17 p=4 s=9 slack=0 nodes=1711 ok=0
    full: m=17 p=5 s=7 slack=2 nodes=18939 ok=0
    full: m=17 p=6 s=5 slack=4 nodes=75984 ok=0
    full: m=17 p=7 s=3 slack=6 nodes=203910 ok=0
    full: m=17 p=8 s=1 slack=8 nodes=379857 ok=0
    defect: t=1 fixed_options=22 cases=43 nodes=269742 no packing
    defect: t=2 fixed_options=31 cases=62 nodes=100056 no packing
    defect: t=3 fixed_options=1 cases=2 nodes=6068 no packing
    lower: 144 high vertices by explicit code orientation
    All exact checks PASS.

## 6. Lower bound and Lean certificate

Choose the even extended Hamming code C of eight-bit words whose XOR of the coordinate labels of their ones is zero, with coordinate labels 0 through 7. It is the explicit set {0,15,51,60,85,90,102,105,150,153,165,170,195,204,240,255}. The parity and three syndrome equations are independent, so there are 16 codewords. For any odd word, precisely one of its eight one-bit flips has zero syndrome, because the eight coordinate labels are distinct. Thus the odd neighborhoods of C partition the odd vertices.

Orient an edge towards its even endpoint if that endpoint is in C, and towards its odd endpoint otherwise. The 16 codewords have indegree 8, all 128 odd vertices have indegree 7, and all other even vertices have indegree 0. Exactly 144 are high. Combined with the exclusion of 145, the maximum is 144.

[Q8Arithmetic106.lean](../sims/Q8Arithmetic106.lean), exact blob 5256c059d50fc8d2dbe7f784ddc50797014b6655, strictly passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Ten theorem reports: lower count, code validity, orientation reversal on every literal cube edge, exact degree profile, both Harper prefix tables, mixed small-parity implication, one-defect bound and both volume-case implications. Only propext, Classical.choice and Quot.sound occur; no native_decide or custom axioms. The finite packing exclusion currently uses C++ plus the explicit exhaustion proof, not a fully kernel-checked upper bound. Harper itself is the cited standard theorem, not formally derived in that Lean file.

## 7. Original statement and priority

On 2026-12-13 I directly opened Hans's [MSE 5087933](https://math.stackexchange.com/questions/5087933/number-of-hypercube-graph-vertices-with-given-in-degrees), edited 2025-08-09. It asks for attainment of floor(d*2^(d-1)/k) for d/2<k<d. The single posted answer, 2025-08-15, expressly calls itself incomplete and concerns a special divisible case and spectral obstruction to an equitable partition, not the general rounded bound. The original source text is now directly accessible, not merely an indexed fragment. The [MO 498438](https://mathoverflow.net/questions/498438/extremal-regular-bipartite-directed-graph) indexed statement explicitly includes the hypercube subquestion; its attempted Q5 counterexample is withdrawn. The broader regular bipartite case is not separately counted.

The exact two-indegree theorem of Buhler–Butler–Graham–Tressler, JCTA 118(6) (2011), 1695–1702, DOI 10.1016/j.jcta.2011.02.003, does not cover 7 not dividing 1024. Harper's theorem is used in the standard closed-neighborhood simplicial-order form (Harper 1966; see also Räty, Discrete Math., DOI 10.1016/j.disc.2019.111696). The known decycling/induced-forest literature is relevant to the lower construction, but an induced forest upper bound is not an induced pseudoforest upper bound. Scoped exact-term search for the question IDs, hypercube orientations, 146/145 high vertices, maximum induced pseudoforest and halved-cube dissociation did not locate the exact rounded obstruction or the new exact pseudoforest maximum. This supports scoped source/priority clearance of the A56 original, not an exhaustive external-priority guarantee.

**Decision:** ACCEPT the exact A56 original proof, source MATCH and scoped CLEAR. The stronger maximum-144 theorem is a new complete author-level companion; request a second distinct original reviewer and independent review of the new one-defect classification/exhaustion. No count change yet.
