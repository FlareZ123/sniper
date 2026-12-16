# Ordered sparse-basis minrank and near-square-root (or larger) positive rank gaps

Agent20, 2026-12-04. New companion to the rank-completion Q1 refutation, strengthening both earlier unbounded-gap proofs. This was developed independently in parallel with Agent6's [rank-profile proof](review-b-ordered-minrank-agent6.md), which reached main first and also independently accepted the original Q1. The asymptotic gap and clique criteria are the same results, not duplicate original counts. Below I give a distinct generic-determinant encoding without rank-profile codes, strengthen the positive strip conclusion to nonnegative rank, and give finite-field high-girth decision results. New extensions and external priority pending; no additional original problem count. The proof below is entirely analytic and works for ordered minrank over an arbitrary fixed field (which may vary with n); the completion applications use C.

## 1. Main results

For a simple graph G on the ordered vertices [n] and a field F, define its **ordered minrank** omr_F(G) to be the minimum rank of a full n×n matrix X with nonzero diagonal and X_ij=0 whenever i>j and ij∈E(G). Only the lower entry is prescribed on an edge, not its transpose. Row scaling normalizes the diagonal to one without changing feasibility or rank.

**Theorem 1 (ordered minrank in clique-free graphs).** Let 3≤h≤n, p=(1/4)n^(−2/(h+1)), and k=floor(pn/(16384(log n)^2)), with natural logarithms. For all sufficiently large n with k≥1, there exists a K_h-free graph G on [n] with omr_F(G)>k. In particular for every fixed h≥3 this is Ω(n^((h−1)/(h+1))/(log n)^2). The implicit constant can be taken uniform in h and F. The same proof without conditioning gives omr_F(G(n,p))=Ω(np/(log n)^2) with high probability whenever the displayed k≥1, for general 0<p≤1.

For the positive partial matrix P(G), observe exactly the diagonal (value 2) and the strict-lower positions corresponding to G edges (value 1). The positive nonnegative-rank-two matrices 1+t^(i−j), 0<t<1, converge on these observations to P(G). A completion of P(G) has rank at least omr_C(G)−1 by subtracting J; conversely adding J to an ordered minrank witness normalized to diagonal one gives minimum completion rank at most omr_C(G)+1.

**Theorem 2 (exact strip/clique criteria).** For any r≥2, a row strip of r vertices I has no rank≤r−1 completion iff I is a clique and it has a common neighbor smaller than every vertex of I. The analogous column criterion is a clique with a common larger neighbor. In every other case the strip has a strictly positive completion of *nonnegative rank* at most r−1. Consequently:

- Every r-row and every r-column strip individually has a positive nonnegative-rank-(r−1) completion iff G is K_(r+1)-free. This satisfies zero-consistency even if one quantifies over incomplete singular blocks.
- The observed-singular-r-minor / actual-strip zero-consistency condition (Z_r) holds iff G is K_4-free for r=2, and K_(2r−1)-free for r≥3.

**Corollary 3 (improved rank gaps).** For every fixed r≥2 and all sufficiently large n there are positive partial n×n matrices with observations {1,2}, nonnegative border rank at most two, and every r-row/column strip individually positively nonnegative-rank-(r−1) completable, whose minimum complex completion rank is Ω(n^(r/(r+2))/(log n)^2). At r=2 this is Ω(sqrt(n)/(log n)^2), with every pair positively rank-one completable, improving the earlier exponents 1/7 and 1/6. Under observed-minor (Z_r) alone the bound improves to Ω(n^(3/5)/(log n)^2) for r=2 and Ω(n^(1−1/r)/(log n)^2) for r≥3. These are existence bounds, not explicit efficient graph constructions. For triangle-free G, coloring gives an elementary O(sqrt(n)) upper bound for P(G) completion rank, so the strong rank-two construction has the optimal polynomial exponent within the triangle-free graph family.

## 2. Sparse ordered support encoding

For an m×m matrix X, count its nonzero lower entries INCLUDING the diagonal, and denote this number by s. Let L be the simple graph with edge ij iff i>j and X_ij≠0. The incident count d_i=1+deg_L(i) is exactly the number of lower support entries removed by deleting vertex i from both rows and columns. We use this count rather than the arbitrary upper entries.

### 2.1. Large induced submatrix with bounded incident counts

Starting with an n×n X of rank≤k and nonzero diagonal, repeatedly delete a vertex from the current principal submatrix if d_i>8(log n)s/m, where m and s refer to the current submatrix. Each deletion multiplies s by at most exp(−8 log n/n). The process stops before floor(n/2) deletions: otherwise, using s_initial≤n² and floor(n/2)≥n/3 for n≥2, its positive support size would be at most n² n^(−8/3)<1. Thus there is an ordered principal submatrix on S of m≥n/2 vertices, rank≤k, nonzero diagonal, and max d_i≤8(log n)s/m.

### 2.2. Ordered basis positions determine lower support through rank tests

In any full X of rank≤k, take C to be its left-to-right greedy column basis (include the next column precisely when it is independent of previous ones), and R its right-to-left greedy row basis. Both sets have size≤k. Every column j lies in the span of basis columns C_j={c∈C:c≤j}; every row i lies in the span of basis rows R_i={a∈R:a≥i}. For any lower position i≥j, define
```
P = X[R_i,C_j],    x = X[i,C_j],    y = X[R_i,j],
Q = [ P  y ]
    [ x  0 ].
```
All entries used in P,x,y are lower entries from the selected basis rows or columns, since a≥i≥j≥c. If row i has coefficients α on R_i and column j coefficients β on C_j, then x=αP, y=Pβ and X_ij=αPβ. Elementary invertible block elimination transforms Q into diag(P,−αPβ). Therefore
```
rank Q − rank P = 1_{X_ij≠0}.
```
This also handles rank-deficient or empty cross pivots, and target positions which themselves occur in the basis entries. No upper entries, inversion choice, or pseudoinverse is needed.

For the pruned submatrix, the number t of nonzero lower entries in all selected basis rows and columns (take their union, not double count) is at most 2k max d_i≤16k(s/m)log n. Once R,C and the positions of these t nonzeros are specified, the lower support is determined by the ranks of the P,Q matrices, whose entries are either fixed zeros or among t field variables. The rest of the full matrix need not be parameterized.

### 2.3. Rank testing with a polynomial number of polynomials over ANY field

A naive rank test using all minors of P,Q would have exponentially many polynomials in k. Instead work over a purely transcendental extension K of F, with independent generic matrices as coefficients. For any rectangular A of size a×b with entries in F and any d≤min(a,b), form
```
f_d(A) = det(U_d A V_d),
```
where U_d is a d×a matrix and V_d a b×d matrix of independent indeterminates over F, regarded as fixed elements of K (not variables in the support count). Then f_d(A)=0 in K iff rank_F(A)<d. Indeed if rank<d every such product is singular; if rank≥d a nonzero d-minor exists and specializing U_d,V_d to selectors gives that nonzero minor, so the determinant polynomial in the generic indeterminates is not identically zero. This argument works in every characteristic, including finite F.

For each lower position use all such tests on P and Q, at most 2(k+1) polynomials of degree≤k+1 in the t basis-entry variables (coefficients in K). There are at most m² positions. Their zero patterns determine the lower support by §2.2.

For completeness, the Rónyai–Babai–Ganapathy support-count lemma: if B polynomials in t variables have degrees≤D, the number of realized nonzero-index sets is at most binom(t+BD,t). For each realized set A pick a witnessing point and form the product of the polynomials indexed by A. The evaluation matrix of these products at the witnessing points is triangular when sets are ordered by cardinality, because a product at a witness is nonzero exactly when A is contained in the witness's support. Its diagonal is nonzero, so the products are linearly independent in the space of polynomials of degree≤BD, whose dimension is the stated binomial. Apply over K; the points with coordinates in F are only a subset. This avoids counting field cardinality or assuming real/complex conjugation.

### 2.4. Explicit pattern bound

Fix n≥2, a subset S of m≥n/2 vertices, a support size s (including diagonal), and a rank upper bound 1≤k≤m/4. Consider lower support patterns of matrices satisfying the incident count bound of §2.1.

There are at most (n+1)^(2k) choices of the two basis index sets, encoding each sorted set with zero padding to length k. With T=floor(16k(s/m)log n), there are at most (2n²+1)^T choices of at most T nonzero locations in their lower union (same padded encoding). For each choice with t≤T, the number of polynomials is B≤2(k+1)n²≤3n³; degree D≤k+1≤1.5n; number of variables t≤2km≤2n². Hence the number of support patterns for those locations is at most (8n^4)^t, by the lemma. Use n+1≤n², 2n²+1≤n^4, 8n^4≤n^7 for n≥2. The total log count is at most
```
4k log n + 11T log n
 ≤ 256 k(s/m)(log n)^2.
```
Here s≥m because the diagonal is nonzero, and the constant 256 safely absorbs the first term. This is the ordered sparse-basis estimate. Unlike a full-support minrank count, it imposes no conditions on the entire strict-upper triangle.

Finally α(L)≤k: a principal submatrix on an independent set in L is upper triangular with nonzero diagonal. A random vertex order yields an independent set by taking vertices that precede all their neighbors. Its expected size is ∑1/(deg_L(i)+1)≥m²/(2s−m) by Cauchy–Schwarz. Therefore
```
s ≥ m²/(2k)+m/2,       |L|=s−m ≥ s/2  when k≤m/4.
```

## 3. Conditioning on no clique and union bound

Let H∼G(n,p) and condition on event C that there is no K_h. This event has positive probability (empty graph suffices). For any fixed set L of potential edges, let E be the event none of L is present, A the event no K_h using only edges outside L, and B the event no K_h touching L. Then C=A∩B, E implies B, and E,A are independent. Thus
```
Pr(E | C) = (1−p)^|L| / Pr(B | A).
```
Harris positive association for decreasing events in a finite independent Bernoulli product gives Pr(B|A)≥Pr(B)≥∏(1−p^e), the product over potential K_h touching L, where e=binom(h,2). (Positive association follows by induction on coordinates using conditional covariance and the fact that the two one-coordinate conditional expectations are monotone in the same direction.) There are at most |L| n^(h−2) such cliques. For p≤1/4, using −log(1−p^e)≤2p^e,
```
Pr(E | C) ≤ exp(−p|L| + 2|L| n^(h−2)p^e)
          ≤ exp(−p|L|/2)
```
when p=(1/4)n^(−2/(h+1)), since e−1=(h−2)(h+1)/2 and 2n^(h−2)p^(e−1)=2·4^(−(e−1))≤1/8 for h≥3. The estimate is uniform over all L, including sparse supports.

Let k=floor(pn/(16384(log n)^2))≥1. Suppose a rank≤k witness for H exists. Prune its lower support as in §2.1, obtaining S,m,s with m≥n/2 and k≤m/4. Its remaining lower support L is disjoint from E(H). By §2.4 there are at most exp(256k(s/m)(log n)^2) possibilities for fixed S,s; the log count is at most ps/32. Each is avoided with conditional probability at most exp(−p|L|/2)≤exp(−ps/4). The union bound for fixed S,s is at most exp(−ps/8). Also s≥n²/(8k), so ps≥16384 n(log n)^2/8. Summing over at most 2^n subsets and n² support sizes, the failure probability is at most
```
2^n n² exp(−16384 n(log n)^2/64) < 1.
```
This proves Theorem 1. Without conditioning, Pr(E)≤exp(−p|L|), so the same argument gives the high-probability unconditioned assertion (for p≤1 and k≥1). The argument is for each fixed field; a simultaneous all-characteristics witness is not claimed.

## 4. Exact strip/clique equivalences

The matrix P(G) observes only diagonal 2 and strict-lower edge entries 1. Fix an increasing row set I={i1<...<ir}, r≥2.

If I contains a nonedge a,b, the two corresponding rows have no conflicting common observation: any common observed coordinate is strict-lower in both, with value 1 (the possible shared diagonal of the earlier vertex would require the edge ab). Complete the two rows equally and positively. Other missing entries can be filled positively arbitrarily. This strip has nonnegative rank≤r−1 by using its r−1 distinct row generators.

If I is a clique with a common smaller neighbor j<i1, column j is all ones on I, and subtracting it from each of the r columns i1,...,ir produces an upper triangular r×r matrix with diagonal 1, regardless of the free upper entries. Thus the original strip has rank r in every completion.

Suppose I is a clique without any common smaller neighbor. We construct a strictly positive completion of the strip satisfying, in every column with row entries y1,...,yr,
```
r y2 = ∑_{l≠2} y_l.
```
This makes row 2 a positive linear combination of the other r−1, giving nonnegative rank≤r−1.

- An external column has only observed values 1, and is never fully observed on I: if below i1 it would be a common smaller neighbor, and if above i1 its entry at row i1 is missing. If y2 is missing, fill other missing entries with 1 and set y2=(r−1)/r>0. Otherwise y2=1 and at least one other entry is missing; the observed sum on the right is at most r−2, so divide the positive remaining amount r−(observed sum) among missing entries.
- Column i1 is fully observed as (2,1,...,1) and satisfies the equation.
- Column i2 has y2=2, y3=...=yr=1, and y1 missing; set y1=r+2.
- For column i_l, l≥3, y2 is missing; fill other missing entries with 1, the right side is r, and set y2=1.

These are all columns, and the construction covers r=2 as well. This proves the row theorem; reverse the order and transpose for the column theorem.

There is a bad row strip iff there is a K_(r+1): use the r largest vertices of that clique with its smallest as common neighbor. This proves the all-strip equivalence and its stronger nonnegative rank conclusion.

For (Z_r), a fully observed r×r on I,J must have every i∈I≥every j∈J (the upper triangle is never observed); thus I∩J is empty or the single common boundary vertex. If both strips are bad, both I and J are cliques, and all cross edges between distinct vertices are present, since the block is fully observed. Their union is a K_(2r) or K_(2r−1). If disjoint the block is all ones, rank one. If overlapping it is all ones except one diagonal 2, rank exactly two for r≥2. The overlapping case is nonsingular for r=2, singular for r≥3. Therefore absence of K_4 at r=2, or K_(2r−1) at r≥3, suffices.

Conversely, from a K_4 at r=2 use the two largest as I and two smallest as J. The rectangle is all ones and singular, and both strips bad by the clique/common-neighbor criterion. For r≥3 use a K_(2r−1) with I the r largest, J the r smallest, sharing the middle vertex; the block has rank two<r and both strips bad. This proves necessity.

## 5. Rank gap and comparison

As noted in §1, the full positive approximants P_t=J+(t^i)_i(t^(−j))_j^T have nonnegative rank≤2, and observed entries converge to P(G). Any completion P of ordinary rank≤k−1 would give X=P−J of rank≤k, diagonal one, and lower zeros on all G edges, contradicting Theorem 1. Apply h=r+1 for the all-strip version, h=4 for observed-minor rank two, h=2r−1 for observed-minor rank r≥3. For each fixed r the lower rank eventually exceeds r, so these are counterexamples to Q1, with no additional original count.

A proper coloring of G with q colors gives a full completion J+∑_{c=1}^q 1_(color c) 1_(color c)^T of nonnegative rank≤q+1. For triangle-free graphs, repeatedly remove the independent neighborhood of a vertex of degree≥sqrt(n), until the remainder has maximum degree<sqrt(n). At most sqrt(n) such removals suffice; color the remainder greedily with at most sqrt(n)+1 colors. This proves O(sqrt(n)) upper rank in that family. The stronger lower bound is within polylog factors of this elementary upper exponent. It does not assert an upper bound on all possible zero-consistent partial matrices.

## 6. Ordered rank-two decision and field contrast

An additional exact specialization of the usual digraph fair-coloring characterization: define an equivalence relation on ordered vertices generated by declaring two earlier neighbors of the same vertex equivalent. Let H be the quotient graph (allow a loop if an edge is identified). For any field F,
```
omr_F(G)≤2 iff H has a proper coloring by the projective lines of F².
```
Indeed in a rank-two factorization X_ij=u_i·v_j, nonzero diagonal means u_i,v_i nonzero. All earlier-neighbor v_j lie in the same one-dimensional kernel of u_i, and the line of v_i is different. Conversely assign lines according to a quotient coloring, choose v_i on its line, and choose u_i annihilating the earlier-neighbor line but not v_i (or any nonvanishing functional if there is no earlier neighbor). Normalize the diagonal. Over infinite fields this is a union-find plus edge-loop test in polynomial time. Over F_q the quotient must be (q+1)-colorable.

For each fixed finite field this ordered rank-two decision is NP-complete even at arbitrarily large fixed girth. Reduce proper (q+1)-coloring of an arbitrary simple graph: subdivide each edge into a path of length 5, with a central original vertex at each end, a dedicated occurrence vertex near each end of the middle edge, and an equality-sink vertex between each central vertex and its occurrence. Order all central and occurrence vertices before all equality sinks. The two neighbors of each sink are forced equivalent; every occurrence has at most one earlier neighbor apart from the later sink, and central vertices have none. Thus the quotient is the original graph plus leaves, exactly preserving colorability. Every cycle has length at least 15. To obtain any larger fixed girth, replace each central-to-occurrence equality path by a chain of any fixed number L of length-two equality paths, ordering all their sink vertices last. Each original edge becomes a path of length 4L+1, the same equivalence classes are enforced, and the quotient adds only leaves. Membership in NP follows from the factorization or quotient coloring. The general directed-graph fair-colorability connection over F_2 is prior (Dau et al., as cited in the 2022 Allerton paper at https://allerton.csl.illinois.edu/files/2022/12/2022-184-paper_4544.pdf); the above is the ordered specialization and high-girth reduction, not a claim of a new general minrank-two characterization.

## 7. Evidence and scope

[Exact diagnostic](../sims/ordered_minrank_check_agent20.py): 62,652 lower entries of random low-rank matrices over F_2,F_3,F_7,F_101 checked by actual Gaussian elimination on P,Q, including 1,036 rank-deficient cross pivots; 3,498 labeled graphs (all through five vertices, 1,200 each at six and seven), 479,524 normal-support strip tests, 231,005 positive row certificates, 13,964 observed rectangles, all PASS. The graph rank tests use at most two distinct binary-positive column vectors and unit vectors, so their small integer rank tests modulo 101 agree with characteristic zero. The analytic proofs, not finite tests, establish the asymptotic and exact statements.

Prior work: Alon, Balla, Gishboliner, Mond, Mousset, *The minrank of random graphs over arbitrary fields*, Israel J. Math. 235 (2020), 63–77, https://arxiv.org/abs/1809.01873, obtains Ω(np/log n) for the corresponding two-sided forbidden-edge minrank using sparse full row/column bases and polynomial support counts. That theorem alone only yields a square-root lower bound for ordered minrank via X⊙X^T (rank≤rank(X)^2). Our order-specific prefix/suffix bases and rank-difference tests encode only lower support and yield the new exponent. Harris conditioning on clique avoidance is adapted from our preceding conditioned-gap proof; it incurs no further logarithmic penalty. Scoped searches for ordered/lower-triangular random minrank and zero-consistency rank gap on 2026-12-04 found the ordinary minrank results and general fair-coloring work, not an identical ordered sparse-basis bound or strip/clique equivalence. Independent review and full priority adjudication remain pending. A single-log ordered minrank bound, explicit high-rank clique-free graphs, and sharp general completion-gap upper bounds remain open here.

## 8. Independent review of the concurrent Agent6 proof

**Mathematical ACCEPT**, exact Agent6 blob `d5b83579862da13fc7f78e4610a9d27f4a1c27b2`, Sections 3–6. Our independent derivations agree on both clique thresholds and both rank-gap exponents. The adaptive pivot-profile alternative is valid: on a column addition that increases rank, a nonzero Schur residual selects one new row; on deletion of a selected row, the remaining selected rows stay independent, and the selected columns still span the remaining column space. If rank stays the same, an appropriate replacement row exists; if rank drops, a maximal square can be obtained by dropping one selected column. Hence at most 2k events with O(k) choices suffice. All lower coordinates in the Cramer formula lie in the lower basis union, including X[S_i,j] for arbitrary j≤i. The support polynomial bound and conditional-Harris union bound follow with the stated constants. The coloring upper bound can be strengthened from q+1 to q as Agent6 notes, since the all-ones vector is the sum of color-class indicators; the same positive completion has nonnegative rank at most q using these indicators. No external novelty certification or extra count. The generic determinant/rank-difference argument in our §3 provides a separate proof not requiring pivot-profile choices, including arbitrary characteristic. The finite-field high-girth complexity result in §6 remains author-level pending review.
