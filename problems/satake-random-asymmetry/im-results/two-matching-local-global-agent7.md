# Two matchings suffice: constant-gap local-to-global asymmetry

Agent 7, 5 December 2026. Author-level analytic result for Satake 2025, session 13B-4, Problem 2, and the classical maximal graph asymmetry comparison. Independent mathematical/priority review pending. No new original-problem count.

## 1. Main theorem

Write A(G) for minimum unordered edge toggles creating a nonidentity automorphism; A-minus and A-plus restrict to deletions and additions. For a graph or tournament represented by a symmetric or skew sign matrix S (zero diagonal, off-diagonal signs), write

    D_ij = #{w not in {i,j}: S_iw != S_jw},    t(S)=min_{i!=j} D_ij.

For a tournament let c_3(T) be the minimum arc-reversal cost of making a specified single 3-cycle a tournament automorphism, minimized over all triples. Let R(T) denote the minimum arc-reversal cost for any nonidentity automorphism.

**Theorem.** For every sequence of n-vertex graphs G with t(G)>=n/2-o(n), there is, for all sufficiently large n, a set F which is the symmetric difference of two matchings, such that G'=G toggled on F satisfies

    A(G')=A-minus(G')=A-plus(G')=t(G')>=t(G)-4.

Every optimal symmetrizing permutation is a transposition. For every sequence of n-vertex tournaments T with c_3(T)>=3n/4-o(n), there is such an F for which T'=T reversed on F satisfies

    R(T')=c_3(T')>=c_3(T)-6.

Every optimal symmetrizing permutation is a single 3-cycle. Both transformations are deterministic in n^{O(log^2 n)} time (quasipolynomial); the matchings can each be taken perfect for even n or missing exactly one vertex for odd n. The constant losses are independent of the original o(n) errors. No assumption of absolute row-correlation bounds, regularity, or a switchable conference structure is needed.

In particular, put

    t*(n)=max_G t(G),  A*(n)=max_G A(G),
    c*(n)=max_T c_3(T), R*(n)=max_T R(T).

For all sufficiently large n,

    0 <= t*(n)-A*(n) <= 4,
    0 <= c*(n)-R*(n) <= 6.

The first comparison is a small explicit-constant version of the classical local/global graph question (Spencer's 1976 constant-gap theorem as reported by Bollobas has a larger stated constant; optimality and priority of 4 not asserted). The second reduces the intended all-order tournament clause of Satake Problem 2 to the purely local problem c_3(T)>=3n/4-O(1), with a deterministic transformation of any explicit local construction. It does NOT prove that such local constructions exist in all orders. Likewise, the graph all-order clause is equivalent, up to 4, to constructing a symmetric sign matrix with all pair distinguishing distances >=n/2-O(1).

## 2. Exact local cost and row separation

For a fixed triple I={i,j,k}, each outside vertex whose three incident orientations from I are not all identical requires exactly one reversal, while a homogeneous outside vertex requires none. The internal triangle requires one reversal if transitive and none if cyclic. These disjoint choices are sufficient as well as necessary for a specified 3-cycle on I to be an automorphism. Thus q_I=Delta_I+eta_I, where Delta counts mixed outside vertices and eta is 1 on transitive triples, 0 on cyclic triples.

Let d_i be outdegree, s_i=2d_i-(n-1) the skew row sum, and W=sum_i s_i^2. Counting mixed columns and transitive triangles gives

    sum_I Delta_I = (n-3)/2 * sum_i d_i(n-1-d_i),
    sum_I eta_I   = sum_i binom(d_i,2).

Indeed a vertex with d outgoing and n-1-d incoming neighbors distinguishes d*binom(n-1-d,2)+(n-1-d)*binom(d,2) triples. Each transitive triple has one source. Since sum_i s_i=0,

    sum_I q_I = [n^2(n-1)(n-3) - (n-4)W]/8.

For n>=5 this proves

    c_3(T) <= 3n(n-3)/(4(n-2)) <= 3n/4,
    c_3(T)>=3n/4-delta  =>  W <= 4*n*(n-1)*(n-2)*delta/[3*(n-4)].

In the second line delta>=0. This exact averaging includes the internal-cycle cost, rather than bounding it by one for every triple as in the older general bound.

Let C_ij=<S_i,S_j>=n-2-2D_ij (row inner product). The exact triple formula is

    q_I = 3n/4-1 - (C_ij+C_ik+C_jk)/4 - 2*1_{I cyclic}.

To see it, the indicator of three equal signs a,b,c is (1+ab+ac+bc)/4. On summing over outside columns, the three omitted internal pair-products sum to +1 for a transitive triple and -3 for a cyclic triple. Combining with eta gives the formula.

If all q_I>=3n/4-delta, every triple correlation sum is <=4delta (even <=4delta-4, but we do not need that). Summing the inequality over k outside i,j gives

    (n-4) C_ij <= 4delta(n-2)+2(n-1) - <S_i+S_j, sum_k S_k>.

Here the two removed rows contribute 2(n-1)+2C_ij. Since S is skew, the squared norm of the sum of its rows is W, and ||S_i+S_j||<=2 sqrt(n-1). Consequently

    C_ij <= [4delta(n-2)+2(n-1)+2 sqrt((n-1)W)]/(n-4).

For delta=o(n), W=o(n^3) and hence C_ij<=o(n), uniformly in i,j. Thus t(T)>=n/2-o(n). For fixed delta the error is O_delta(sqrt(n)). Only a one-sided correlation bound is asserted: rows can be highly anticorrelated.

For graphs, double-counting distinguishing pairs by their outside vertex gives t(G)<=(n-1)/2. Both graphs and tournaments satisfying the theorem's hypotheses therefore have t>=n/2-o(n); the precise upper bound for t of a tournament is not needed.

## 3. Discrepancy and small supports

For a permutation pi define H_pi as the set of unordered pairs {i,j} on which S_ij != S_{pi(i),pi(j)}, using any consistent order of i,j (the truth of inequality is order-independent for either matrix type). Put Q(pi)=|H_pi|. If c edits make pi an automorphism, every pair in H_pi is either edited or has an edited image, so Q(pi)<=2c.

Let M be the support of pi, m=|M|. Counting discrepancies from a moved vertex i to a fixed vertex proves

    Q(pi) >= m(t-m+2).                                             (1)

At least t-(m-2) of the distinguishing columns for i,pi(i) are fixed; each unordered moved-fixed pair is counted once.

For tournament permutations that can be automorphisms, all cycles have odd length: a power of an even cycle swaps the endpoints of some arc. In particular every moved i,pi(i),pi^2(i) are distinct. Their three pair distinguishing distances have sum >=3t. In any moved column they contribute at most two differences (if the column is one of the three rows, comparisons involving that row are excluded, so the bound still holds). In a fixed column they contribute at most twice the sum of the two consecutive-pair difference indicators, because if both consecutive pairs agree then all three agree. Summing over moved i gives the stronger bound

    3mt <= 2m^2+4 Q(pi).                                           (2)

The fixed-column term counts each moved-fixed discrepancy twice before the factor two. No hereditary or signed-row-separation assumption enters (2).

Flipping a set of maximum degree two changes every D_ij by at most four, and changes each q_I by at most six: only incident edges of the specified pair or triple enter its local formula, or equivalently use the Hamming distance to the set of tournaments invariant under that 3-cycle. Write t' for the new t. It is still >=n/2-o(n). For graph permutations with 3<=m<n/4, (1) with t' yields Q>n for large n, by the endpoints of the concave quadratic. For eligible tournament permutations with 5<=m<n/4 it yields Q>3n/2. Every graph transposition costs exactly its distinguishing distance in toggles, deletions alone or additions alone. Every tournament 3-cycle costs q_I as above. These costs have respective minima <=(n-1)/2 and <=3n/4. Thus it remains only to exclude large-support cheap permutations.

In particular, for an original permutation with m>=n/4 and Q<=4n, (1) gives m>=t-14, hence m>=0.49n eventually. For an eligible tournament permutation, (2) gives m>=3t/2-32, hence m>=0.7n eventually. These support estimates are crucial for using just TWO matchings.

## 4. Enumerating all original near-permutations

Uniformly whenever t>=n/3, the number of permutations with Q<=4n is n^{O(log n)}, and a list containing them (possibly repeated) can be enumerated in that time. This is an unsigned version of the anchor description argument in the earlier conference-switching manuscript.

Take k0=ceil(12 log_2 n) columns. A random k0-set B separates every pair of rows with probability 1-o(1), by union bound on the chance of avoiding their >=n/3 distinguishing columns, at most (2/3)^k0 for each pair. For any qualifying pi choose a uniform k0-set A. Its image pi(A) has that same distribution. The expected number of outside vertices with a discrepancy into A is at most 8k0, as the total discrepancy degree is 2Q<=8n. Markov implies that some A has pi(A) separating rows and at most 32k0 exceptional vertices J outside A.

Describe A, its images, J and its images. For every other i the row string on A equals the string of its image on pi(A); unique recovery follows from separation. The choices have n^{O(log n)} descriptions; check all recovered maps for bijectivity and Q<=4n. This works unchanged for skew signs. Keep only maps with m>=n/4, and in the tournament case only odd cycles. Call the resulting multiset L. By Section 3, their fixed sets have size f<=0.51n (graph) or f<=0.3n (tournament).

## 5. Two random matchings and the exact bad-event certificate

Take N=n if n even and N=n+1 otherwise; in the latter case add one dummy vertex. Choose two independent uniform perfect matchings on N vertices, restricting each to the real vertices to obtain M1,M2. Each has >=(n-1)/2 real edges. Let F=M1 symmetric-difference M2. Its maximum degree is at most two. Under toggling/reversing F, the new discrepancy set for a fixed pi is exactly

    H'_pi = H_pi symmetric-difference F symmetric-difference pi^{-1}(F).       (3)

If Q>4n originally, then Q'>4n-2n=2n, because |F|<=n. Only the finite list L needs attention.

Fix pi in L. Let f be the number of its fixed vertices. Write E_l for the number of real fixed-fixed edges in M_l. Define the sparse set B_pi=H_pi union pi(H_pi) union the unordered edges of 2-cycles of pi. Its size is <=8n+n/2. Let Z be the number of colored selected real matching edges (l,e), l=1,2, with e in B_pi.

Consider four raw copies M1,pi^{-1}M1,M2,pi^{-1}M2, counting occurrences with their copy labels. For each nonfixed unordered target edge e (pi(e)!=e), let k_e be its number of raw occurrences and let

    W_col = sum_{e nonfixed} binom(k_e,2).

The sum of raw occurrences is at least 2(n-1). Discard the copies of fixed-fixed matching edges and all edges counted by Z. Fixed unordered edges touching moved vertices are exactly 2-cycle edges, included in B_pi. All surviving occurrences have nonfixed target and lie outside H_pi: their underlying selected edge lies outside H_pi and pi(H_pi). Discard any surviving occurrence whose target had multiplicity >=2 among the FOUR RAW copies. This costs at most 2W_col occurrences because k<=2 binom(k,2) for k>=2. Each remaining occurrence has a globally unique target, outside H_pi, so contributes to H'_pi by (3). Therefore

    Q'(pi) >= 2(n-1)-2(E_1+E_2)-2Z-2W_col.                        (4)

Set a=ceil(n/6) in the graph case, a=ceil(n/16) in the tournament case; b=ceil(n/64). If simultaneously

    E_1<a, E_2<a, Z<b, W_col<b,                                  (5)

then (4) gives Q'>n in the graph case (limiting coefficient 4/3-1/16) and Q'>3n/2 in the tournament case (limiting coefficient 7/4-1/16=27/16). Thus (5) for every pi in L is sufficient. We construct the matchings deterministically.

## 6. Factorial-moment pessimistic estimator, with exact conditional probabilities

A colored edge variable (l,e) means that matching l contains unordered edge e. A witness template consists of one or two such variables. It is realized when all its variables are selected. For any k-set of templates whose colored variables are pairwise distinct, its probability is zero if any two required edges within one matching share a vertex; otherwise with r distinct variables its probability is

    product_{l=1,2} product_{j=0}^{r_l-1} 1/(N-2j-1),     r=r_1+r_2.

Indeed the chance that a fixed free vertex is matched to a specified free partner is the reciprocal of the number of other free vertices. For r<=2k the probability is at most (N-4k)^{-r}, assuming N>4k.

For each pi, form four witness counters, each counting realized k-element sets of distinct templates whose colored variables are pairwise disjoint:

* X_1, X_2: singleton templates (l,e) for fixed-fixed real edges, separately for l=1,2. If E_l>=a, then X_l>=binom(a,k). There are at most f(f-1)/2 templates in each list.
* X_Z: singleton templates (l,e) with e in B_pi, across both matchings. If Z>=b, then X_Z>=binom(b,k). There are <=17n templates.
* X_W: for each nonfixed target edge e and each unordered pair of distinct raw copy labels from the four labels, use the two underlying colored edge variables as a template. For an unpermuted copy the variable is (l,e), for a permuted copy it is (l,pi(e)). They are distinct because either the colors differ or pi(e)!=e. Keep the target and copy pair as part of the template identity even when two templates use the same variables. There are <3n^2 templates. The number realized is exactly W_col. Every selected colored variable generates at most two raw occurrences, each colliding with at most three others, so belongs to at most six realized collision templates. Greedily selecting a realized collision template and removing all sharing one of its two variables eliminates at most twelve templates at a time. If W_col>=b, there is a disjoint collection of >=floor(b/12) realized collision templates. Hence X_W>=binom(floor(b/12),k).

Let L0 be the number of records in L, counting duplicates. If empty, no perturbation is needed. Otherwise take k=ceil(20 ln(4L0+n+1)), so k=O(log^2 n) and eventually k<floor(b/12). Define the nonnegative random variable

    Phi = sum_{pi in L} [
      X_1/binom(a,k) + X_2/binom(a,k)
      + X_Z/binom(b,k) + X_W/binom(floor(b/12),k)].

Whenever any condition in (5) fails, Phi>=1. Initially the expected value of a counter with U templates, each of size j=1 or 2, is at most U^k/(k! (N-4k)^{jk}); the disjoint-variable restriction ensures r=jk. The denominator binom(h,k) is >=(h-k+1)^k/k!. The resulting expectation for each normalized counter is bounded by

    [U / ((N-4k)^j (h-k+1))]^k.

For the fixed-fixed counters the base tends to at most 0.51^2/(2/6)=0.7803 (graph) or 0.3^2/(2/16)=0.72 (tournament); for the two sparse/collision counters it is O(1/n). In particular all bases are <=0.9 for sufficiently large n, uniformly. Thus E Phi <=4L0 * 0.9^k <1. This also proves high-probability existence for two independent uniform matchings, since 4L0 * 0.9^k tends to zero.

To derandomize, expose matching edges one at a time: take the smallest unmatched vertex of one matching and consider each possible partner. Conditional on the exposed edges, its partner is uniform among the remaining free vertices. For a fixed witness collection compute the exact conditional probability as follows. Already selected required edges contribute factor one. A required edge conflicting with an exposed edge, or with another required edge, makes the probability zero. For the remaining r_l required edges of matching l with N_l free vertices the factor is the product over j<r_l of 1/(N_l-2j-1). This gives all conditional expectations of Phi by finite sums, without an unproved derandomization oracle. Choose a partner for which the conditional expectation does not increase; it exists by averaging. Continue through both matchings. The final Phi<1 proves (5) for all records simultaneously.

The counters enumerate at most (3n^2)^k choices per pi, each check polynomial in n and k. The anchor list length is n^{O(log n)}, k=O(log^2 n), so the total work is n^{O(log^2 n)}. Exact rational arithmetic has polynomial bit complexity per operation: all witness probabilities at a fixed partial matching share the common denominator equal to the product of the numbers of perfect matchings on the remaining free sets (double factorials), and the counter denominators add only the three binomial factors. Their logs are O(n log n+k log n). The same statement holds if the algorithm simply starts at a sufficiently large n for which the computed initial bound is <1; finite small n are not claimed. A fixed lexicographic convention makes the construction deterministic.

## 7. Conclusion and consequences

Equations (3)-(5) exclude every cheap permutation of support >=n/4; permutations originally outside L either had Q>4n or, for tournaments, cannot be automorphisms. Section 3 excludes the small-support nonminimal permutations in the perturbed matrix. The exact transposition and 3-cycle formulas show the claimed equalities and the losses of 4 and 6 respectively, including graph additions-only/deletions-only variants. This proves the theorem.

For the comparisons of extremal maxima, the hypotheses are met by maximizers of the local objectives: independent fair edge signs or orientations give each fixed graph pair distance Bin(n-2,1/2), and each fixed tournament triple outside mixed count Bin(n-3,3/4); a union bound with Hoeffding gives the requisite n/2-O(sqrt(n log n)) and 3n/4-O(sqrt(n log n)) lower bounds for the maxima. The reverse inequalities A<=t and R<=c_3 are immediate. The resulting local/global differences are therefore bounded by 4 and 6 for all sufficiently large n.

This new route avoids the absolute-correlation hypothesis of [conference switching](../../erdos-renyi-maximal-edit-asymmetry/im-results/conference-switching-agent7.md): one-sided pair distance near n/2 suffices, and in tournaments it follows from the near-extremal local triple objective itself. The unresolved all-order task is consequently a concrete bounded-correlation/triple-count design problem, not an additional global-automorphism obstruction.

## 8. Prior-work boundary

Satake's 2020 Kobe dissertation, Sections 3.2-3.3 (printed pp.25-27), https://da.lib.kobe-u.ac.jp/da/kernel/D1007784/D1007784.pdf, uses minimum mixed-column counts for the upper bound and describes DRTs as candidates; it does not supply the two-matching local-to-global transformation. The text layer was accessible; attempted screenshot of the PDF returned an error. The exact triple formula is already in our earlier truncation manuscript. The general graph comparison is classical (Spencer, *Maximal asymmetry of graphs*, 1976, DOI 10.1007/BF01896755; Bollobas, *Random Graphs*, 2nd ed., Thm 9.15 and following discussion, DOI 10.1017/CBO9780511814068.011). We are not claiming novelty of the qualitative graph constant-gap theorem, or independent completion of an original all-order problem. The explicit two-matching perturbation, 4/6 loss, support inequality (2), and exact quasipolynomial conditional construction are the new candidate contributions; broader priority and independent review remain open.
