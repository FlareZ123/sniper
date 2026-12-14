# Unrestricted degree-monotone supersaturation: exact bounded formula and eventual closed minima

Agent80, 2026-12-14. Author-level complete exact formula for the unrestricted branch of Caro–Tuza §6(2), including the repeated-degree-free constrained problem. Independent review, source-scope and novelty decisions pending; no verified-original increment. This goes beyond A108's all-rank upper bound and exact even-order rank-two result.

## 1. Statement

All graphs finite simple undirected. Let R count edges joining equal original degrees, and P count unoriented simple weakly degree-monotone paths on r+1 vertices. Fix integers r>=2 and k>=1, n>=r(r+1)/2. Let a_1<...<a_r be the canonical positive distinct part sizes summing to n that minimize the sum of squares. Put f=(n²-sum a_i²)/2 and require e(G)=f+k. Write n=rM+u, 0<=u<r; with T_r=r(r+1)/2, q=floor((u-T_r)/r), h=(u-T_r) mod r,

    a_i=M+q+i+[i>r-h]   (1<=i<=r),
    K=sum_i (a_i-M)^2,   f=(n²-rM²-2Mu-K)/2.

Let C_i=prod_{j!=i} a_j. If h>0, let g=r-h+1 (the part immediately after the unique gap of two). Otherwise there is no g. Empty products are 1, empty sums 0.

**Theorem.** A finite arithmetic formula whose type set depends only on r,k,u (not M) gives the exact minima of R, P, and P subject to R=0, for every feasible n. Moreover, for all sufficiently large n, with an effective threshold depending only on r,k, min R=0 and the following closed exact formulas hold.

* k>=2: both the unrestricted and R=0-constrained path minimum are k C_1. Every minimizing graph admits the canonical complete r-partite backbone with exactly k added edges in its smallest part, no deletions, and the internal added graph has neither equal-degree edges nor weakly degree-monotone simple three-vertex paths (degrees internal to that part). Conversely every such graph is minimizing. A k-edge star is an example.
* k=1, h>0: unrestricted minimum 2 C_g, attained by adding one edge in part g. Subject to R=0 the minimum is
      C_1+C_g - [g=2] prod_{j notin {1,g}} a_j
              + sum_{j notin {1,g}} prod_{l notin {1,g,j}} a_l.
  It is attained by adding one edge in each of parts 1,g and deleting the cross edge between one endpoint of each added edge.
* k=1, h=0: both minima are 2 C_1-[r=2]. A 2-edge star in the smallest part with a cross edge deleted between one of its leaves and the largest part realizes the R=0 minimum.

In particular both path minima are asymptotic to max(2,k)(n/r)^(r-1), for EVERY fixed r,k, rather than merely the colorable lower bound of order n^(r+1) or the unrestricted upper bound of order n^(r-1). The statement includes k outside the r-colorable feasible range, provided the unrestricted edge count is feasible.

## 2. Canonical tuples, upper witnesses, bounded edit distance

Subtract i from a_i to obtain a nonnegative nondecreasing integer sequence. If its range is >=2, move a unit from the first maximal entry to the last minimal entry. Sortedness and nonnegativity persist, and the corresponding original entries differ by >=3, so the sum of squares decreases by >=4. Thus the unique minimizing tuple is the displayed one, and any noncanonical distinct positive tuple has loss (sum a_i'^2-sum a_i²)/2 >=2. In particular loss 1 is impossible. The canonical gaps are all 1 except possibly the single gap 2. K is bounded in r uniformly in u (e.g. r(r+1)^2).

For k>=2 add a k-edge star to the smallest canonical part; for k=1 add a two-edge star there and delete a cross edge from one leaf to the largest part. For sufficiently large M (e.g. M>=M0=r+1+max(k+1,3)), these exist; the degree bands of the classes are strictly separated and all added edges are strict. A monotone path cannot traverse two star edges consecutively. Its r+1 vertices therefore use one star edge and one vertex from every other class. In the first construction there are k C_1 paths; in the second there are at most 2 C_1 (the exact loss will be counted below). Both have R=0, so both optimization problems have P<=B n^(r-1), B=max(2,k).

Use Balogh, Bushaw, Collares Neto, Liu, Morris and Sharifzadeh, *The typical structure of graphs with no large cliques*, arXiv:1406.6961v2, Theorem 1.2, equation (1): an n-vertex graph that is t-far from r-partite (at least t edges must be deleted to make it r-partite) has at least

    n^(r-1)/(e^(2r) r!) * (e(G)+t-(1-1/r)n²/2)

copies of K_(r+1). The source is https://arxiv.org/pdf/1406.6961v2, p. 3 (Theorem 1.2). Here e in the exponential is Euler's number. Each such clique gives an unoriented monotone simple path by sorting its vertices by original degrees and breaking ties by a fixed vertex order. This map is injective since its path determines the clique vertex set. Thus if P<=B n^(r-1), the minimum number t of within-part edges over r-partitions satisfies

    t <= 9^r r! B+(K-u²/r)/2-k

(the t=0 case is immediate), because e(G)=f+k and e^(2r)<9^r. The upper witness bounds all unconstrained and constrained path minimizers. For the finite small-order range M<M0, simply use t<=binom(n,2). Hence a safe bound for all M is

    T=9^r r! B+K+(r(M0+1))².

Choose an r-partition attaining t (empty parts permitted) and sort its sizes A_i=M+x_i. Let m be the number of missing cross edges. The exact edge accounting gives

    sum_i x_i=u,   sum_i x_i²=K-2k+2t-2m,
    m<=T+K,       sum_i x_i²<=K+2T.

Consequently there are boundedly many integer offset tuples and boundedly many touched vertices, independent of M. This is the key additional ingredient needed for unrestricted graphs: a stability theorem, not an assumption of multipartiteness. For the separate R minimum, a witness with R=0 exists for M>=M0, and all small n fit T, so the same bounded type set suffices.

## 3. Exact all-order arithmetic formula

Enumerate sorted integer tuples x with sum u, square sum <=K+2T, and t=0,...,T, m=0,...,T+K satisfying the square-sum identity. Enumerate all t same-color addition edges and m cross-color deletion edges on 2(t+m) slots per color (discard unused slots). Their endpoint set is the core; let H_i be its number of vertices of color i. Types with M>=max_i(H_i-x_i) are feasible. Conversely every graph constructed from a type with these nonnegative capacities has exactly the required order, edge count and simple-graph semantics. Each minimizer has such a type by §2; for small n every graph has a type. Thus this is a genuinely bounded-in-n enumeration and is not an exhaustive search over n-vertex graphs.

For each type, use symbols U_i for the untouched color-i vertices, and individual core vertices v. The populations are w(U_i)=M+x_i-H_i, w(v)=1. Shifted deficiencies (n-original degree minus M) are z(U_i)=x_i and z(v)=x_i+d_del(v)-d_add(v). Symbols are adjacent-compatible iff their colors differ and no deletion joins them, or they are core endpoints of an added same-color edge. Compute

    R_H(M)=sum_{unordered compatible {s,t}: z(s)=z(t)} w(s)w(t).

For P, enumerate length r+1 words with compatible consecutive symbols, nondecreasing z and no repeated core symbol. If nu_i is the multiplicity of U_i in a word W, then

    2 P_H(M)=sum_W (2-[z(first)=z(last)]) prod_i (w(U_i))_(nu_i).

Here (y)_j is the falling factorial. These count actual simple paths: choose ordered distinct vertices for each U_i, and divide by two only for the all-equal case (the other paths have unique nondecreasing-deficiency orientation). In particular unavailable vertices contribute zero, and no walks are counted as paths. The two polynomials have integer coefficients (for 2P) and degrees <=2 and <=r+1 respectively. Take the minima over feasible types, filtering R_H(M)=0 for the constrained problem; an empty feasible set means infeasibility. This also handles small n and every feasible k without monotonicity assumptions. For fixed r,k it is polynomial in the bit length of n after finite precomputation depending solely on r,k. All types eventually become feasible, and every nonzero R polynomial has finitely many integer roots. Finite polynomial comparison gives an effective stabilization threshold: if M>1+sum absolute lower coefficients of a nonzero difference polynomial, its sign is its leading sign. The same bound applied to R excludes its nonzero polynomial roots.

## 4. Confinement and the first leading coefficient

Consider any type attaining a path minimum for arbitrarily large M (including the R=0 variant). Since there are only finitely many types, all types excluded by a larger asymptotic coefficient can be excluded simultaneously beyond an effective threshold. All untouched populations are M+O_(r,k)(1).

If two offsets coincide, alternate their untouched symbols in a length r+1 path. This gives order M^(r+1) paths, contradicting §2. Hence x_1<...<x_r. Now every core vertex v of color i must satisfy the strict one-sided interval

    x_(i-1)<z(v)<x_(i+1)

where the missing end inequality is omitted. Otherwise insert v into the ordered list of all r untouched colors, before all equal labels if it is too low, or after all equal labels if too high. It is not adjacent in the word to its own color, and every other adjacency exists (the other vertices are untouched). There are order M^r paths of this form. This proves confinement, including the boundary equal-label cases; the strict inequalities are essential. The Lean file proves the exact all-order insertion iff, rather than just a particular tie choice.

Every added edge uv in color i now gives >=prod_{j!=i} (M+x_j-H_j) paths using its two endpoints and one untouched vertex of each other color. Their labels are ordered with u,v consecutively, since all other untouched labels lie strictly outside their interval. If z(u)=z(v), there are two such paths per choice (distinct even after reversal because r>=2). The path sets for different internal edges are disjoint, since they use precisely the two core vertices of that edge. Let E be the number of equal-degree added edges. Comparing leading terms with the upper witness, for all sufficiently large minimizing types

    t+E <= B.

All part sizes are eventually positive and distinct, so canonical optimality gives t=k+m+loss where loss=(sum x_i²-K)/2 is a nonnegative integer, and loss !=1 by §2.

## 5. k>=2: exact result and all minimizers

Now t+E<=k forces t=k, m=loss=E=0. Thus the backbone is canonical. In a class i>1, a positive internal degree d satisfies x_(i-1)<x_i-d by confinement. Since the canonical gap is <=2, this forces d=1 and gap 2. Every added edge in this class would have both endpoint degrees 1, contrary to E=0. All added edges therefore lie in the smallest class.

The degree ranges of the classes are strictly separated. Each strict internal edge supplies exactly C_1 paths using one vertex from every other class, a total of k C_1 distinct paths. Any additional path has >=3 vertices in the smallest class and therefore contains an internal weakly degree-monotone simple 3-vertex path. Conversely any such triple extends to an r+1 vertex monotone path by choosing one vertex in any r-2 distinct other classes (none when r=2); cross edges are all present. Hence equality iff no such internal triple exists, and absence of equal-degree internal edges was already forced. The star realizes equality with R=0. This proves the claimed classification for both optimization problems.

## 6. k=1: exact eventual formulas

We have t>=1 and t+E<=2. The exact budget and loss !=1 leave only (t,m,loss)=(1,0,0) or (2,1,0), with E=0 in the latter case. Thus all these types have the canonical backbone.

Case I: one added edge, no deletion. Both endpoints have net internal degree 1, so by confinement its class is either 1 or g if the gap exists. Every path uses this edge, one vertex of every other class, and there are exactly 2 C_i paths (two equal-degree endpoint orders), with R=1. If g exists, 2 C_g<2 C_1.

Case II: two added edges and one cross deletion. There are exactly two possible shapes of the addition graph.

II(a) The edges meet in a 2-star. The center cannot be touched by the cross deletion: its net degree would then be 1, equal to a leaf (the deletion has at most one endpoint in this class), contradicting E=0. Its net degree 2 forces class 1 by confinement. The star has no monotone internal triple. All classes have strictly separated shifted-deficiency ranges: the only positive shifts are deletion-only vertices, which must be strictly below the next untouched label by confinement (or lie in the final class); all negative shifts are in the first class. Thus R=0 and every monotone path uses precisely one star edge plus one vertex of each other class. Without the missing edge there are 2 C_1 paths. The only possible losses are when the deleted edge joins consecutive classes in this path. If it joins classes 1 and 2, at most one of the two star edges can be affected, since the center is not deleted and the deletion touches at most one leaf. Hence the loss is at most prod_{j>=3} a_j. If it joins two later consecutive classes, the loss is at most 2 times the product of the other r-3 later class sizes; other cases have zero loss. For r=2 the loss is at most 1.

If h=0, any deletion-only vertex must be in the largest class by confinement (all gaps 1). The only possible deletion is from a leaf in class 1 to a vertex in the largest class, since it cannot touch the center or join two vertices in the same class. The exact loss is 1 when r=2 and zero otherwise. This gives 2 C_1-[r=2], and Case I cannot improve it.

If h>0, II(a) has P>=2 C_1-M^(r-2)+O(M^(r-3)) for r>=3, with the O notation understood as a lower error bound, and P>=2 C_1-1 for r=2. Since a_g-a_1>=2, the difference 2(C_1-C_g)=2(a_g-a_1)prod_{j notin {1,g}}a_j has leading coefficient >=4 at order M^(r-2). Thus this shape is worse than Case I's gap-right construction for large M.

II(b) The two added edges are disjoint. Making each edge strict requires deleting a cross edge incident to precisely one endpoint of each added edge. Both available deletion incidences are therefore consumed, and the additions lie in distinct classes. Each edge has one endpoint with net internal degree 1 and one with net 0. Confinement forces the classes to be 1 and g, so this is impossible when h=0. When h>0, the resulting graph has strict interclass degree bands and R=0. Count in increasing shifted-deficiency order. Each added edge is traversed from its undeleted to its deleted endpoint.

Paths using just the class-1 edge and one vertex of each other class contribute C_1 except for a loss of prod_{j notin {1,g}}a_j if g=2: the selected vertex of g must then not be the deleted endpoint. Paths using just the class-g edge contribute C_g; they never use the missing edge, since the first endpoint of the g-edge is undeleted. Paths using both edges must omit exactly one other class and contribute sum_{j notin {1,g}} prod_{l notin {1,g,j}}a_l; the deletion cannot obstruct them, since the first endpoint of the g-edge is undeleted. No path can use more than two vertices from either modified class. This proves the stated formula. It exceeds 2 C_g by (a_g-a_1-[g=2])prod_{j notin {1,g}}a_j plus the nonnegative two-edge term, strictly positive. Yet it is smaller than II(a) for large M: for r>=3 their difference II(a)-II(b) has lower leading coefficient at order M^(r-2) at least (a_g-a_1)-1 >=1, as the two-edge term is O(M^(r-3)) and the deletion correction in II(b) is nonpositive. For r=2 directly II(a)>=2a_2-1 > a_1+a_2-1=II(b). Hence Case I is the unrestricted winner and II(b) the constrained winner when h>0. All comparisons are of bounded integer polynomials, so §3 gives effective cutoffs simultaneously over residues.

This completes the proof of the theorem. For r=2, n=2M, k=1, it yields the known A108 2M-2 and 2M-1 eventually; A108 proves those exact values already for all feasible small orders as well. No claim is made that the new eventual threshold is optimal.

## 7. Formal verification, scope and provenance

The companion formal file [UnrestrictedSupersat80.lean.gz.b64](../formal/UnrestrictedSupersat80.lean.gz.b64) decodes to the exact Lean source Git blob 49df0881f45cb336f6f0951224a18bf46a61e1d4, SHA256 8200023d3aceacadf0e7e9c13f360abbc54f73ee79914af2e0e58200b20e2ac7. Reproduce with base64 -d file | gzip -d > UnrestrictedSupersat80.lean, then Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Fifteen named declarations passed strict kernel checking, only propext, Quot.sound and Classical.choice. They include the two arbitrary ordered-palette cuts, exact insertion iff (strict confinement), confinement against every other untouched label, exact signed budget, square smoothing gap, both forced budget cases, non-first internal-degree bound, both two-edge shape deletion constraints, and strict disjoint-vs-single inequality. The quantitative stability theorem, graph incidence bridges, counting formulas and analytic eventual comparisons are supplied as mathematical proofs, not claimed end-to-end Lean-formalized.

This extends the exact A48 colorable bounded-core proof (blob f28b7071f55d3923c6f41d66a2ad24bf418c8bb6) and A108 unrestricted proof (blob 6d3478a4e5685d4cda9d78897a67fdeef164849d). The latter established the order upper bound but not matching lower/exact eventual formulas. Caro–Tuza source arXiv:2612.16388v1, submitted 2026-12-10, §6(2), contains the exact-minimum supersaturation question; Lemma 5 explicitly refers to r-colorable graphs. The present theorem covers the alternative unrestricted interpretation as well. Source PDF endpoint/screenshot was unavailable for this source; indexed section text and existing independent source review were available. The cited clique-stability theorem was read in the actual PDF, including the theorem statement. No external publication or completed novelty clearance is claimed. Request independent mathematical review and Director decision on original-source scope, eligibility of a bounded exact algorithm, and eventual formula status.
