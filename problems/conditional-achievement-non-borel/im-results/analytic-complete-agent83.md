# An analytic-complete achievement set of a conditionally convergent rational planar series

Agent 83, 10 December 2026. **Complete candidate; independent review pending.**

## Exact source and result

A. Bartoszewicz, S. Głąb and J. Marchwicki, *Achievement sets of conditionally convergent series*, Colloquium Mathematicum 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, final list of open questions (5), p. 253 (online-first p. 19), asks whether a conditionally convergent series can have a non-Borel achievement set. Source: https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19 ; bibliographic record https://www.impan.pl/pl/wydawnictwa/czasopisma-i-serie-wydawnicze/colloquium-mathematicum/all/152/2/111932/achievement-sets-of-conditionally-convergent-series . Text checked directly, page-image request failed. The authors prove analyticity in the proof of Theorem 3.9. The question concerns convergent subsums in their original order, not sums of rearrangements.

**Theorem.** There is an explicit computable sequence of rational vectors u_i in R^2 whose series converges conditionally and whose achievement set A is Sigma^1_1-complete, hence not Borel. Its first-coordinate projection has upper box dimension zero. There is a continuous embedding t of the compact space of rooted trees on N into R such that (t(T),0) belongs to A iff T has an infinite branch. Every witness at these specified points is an absolutely convergent subseries. Consequently the set of absolutely convergent subsums of this conditionally convergent series is itself analytic-complete.

## 1. Tree coding

Use N={0,1,...}. Fix a computable bijective enumeration e of N^{<N} by N (order by increasing length plus sum of entries, breaking ties lexicographically). Identify a rooted prefix-closed tree T with its characteristic sequence x in 2^N, x_{e(s)}=1 iff s belongs to T. This space is closed and compact. A witness y in 2^N is parsed into unary blocks 0^k1. Admit y iff the finite sequences of integers read from all its initial completed blocks belong to T. This is a closed relation in (x,y) because each failure is witnessed by finitely many bits. T has an infinite branch iff it admits a y with infinitely many ones.

Interleave w_{2n}=x_n, w_{2n+1}=y_n. Define a fixed decidable binary tree U of finite words v: read the observed base bits (even positions) and witness bits (odd positions), starting at zero. For each completed initial unary block sequence s of the observed witness prefix, if e(s) is less than the number of observed base bits, require that base bit to equal 1; otherwise defer the test. Also test the empty sequence when its index is observed. Tests are finite and extension never removes a previously enforceable test, so U is prefix closed. An infinite w lies on U iff its decoded (x,y) satisfies the closed relation (for x representing a rooted tree); each completed sequence is eventually tested.

Enumerate all finite binary words v in breadth-first order, by length then lexicographically; v(k) is word k and v(0)=empty. Use one Boolean variable z_v and one additional Boolean variable d_v per word.

## 2. A single rational scalar coordinate enforces all constraints

Use integer rows numbered j=0,1,...:

* row 0: z_empty, desired 1;
* row 4k+1: z_{v(k)}-z_{v(k)0}-z_{v(k)1}, desired 0;
* row 4k+2: z_{v(k)} if v(k) is not in U, otherwise 0, desired 0;
* row 4k+3: sum_{|v|=2k} z_{v1}, desired x_k;
* row 4k+4: d_{v(k)}, desired 0.

Each row is finite, entries in {-1,0,1}. Let A_j count its nonzero entries, so A_0=1 and A_{4k+3}=2^{2k}. Every variable occurs in finitely many rows: a z_v in its own flow row, possibly its parent's flow row, its forbidding row, root row, and at most one label row; a d_v in just its own row. Every column has a nonzero entry.

Set B_j=2^{j^2}(A_j+1), w_0=1/(4B_0), w_{j+1}=w_j/(4B_{j+1}). These positive rationals are computable. For m>=0,

    sum_{j>m} B_j w_j <= w_m sum_{r>=1}4^{-r}=w_m/3.

Indeed B_j w_j=w_{j-1}/4 for j>0 and w_j<=w_{j-1}/4. Also sum_j B_j w_j<=1/4+w_0/3<1.

For z_v let h_v be the finite weighted sum of its signed column entries, and for d_v let h'_v=w_{4k+4} when v=v(k). These are rational, each nonzero by first nonzero row dominance. Absolute column sum is bounded by sum_j A_j w_j<infinity. The same dominance proves for integer residuals |r_j|<=B_j:

    sum_j w_j r_j=0 iff all r_j=0.                     (1)

If m is least nonzero residual the sum has magnitude at least 2w_m/3. Absolute convergence permits interchange of the Boolean assignment's row and column sums.

Define t(x)=w_0+sum_{k>=0} w_{4k+3}x_k, continuous by uniform tail convergence and injective by (1) applied to differences of label rows. Since all residuals against target rows are bounded by A_j+1<=B_j, (1) proves

    sum_v(z_v h_v+d_v h'_v)=t(x)
      iff all five types of equations hold.            (2)

Root=1 and flow imply exactly one selected word at each depth: a selected word has exactly one selected child and an unselected word none. Selected words are all prefixes of a unique w. Forbid rows enforce U; label k reads its bit at position 2k, fixing base x. Dummy rows force every d_v=0. Conversely each admitted y gives exactly one such assignment, its interleaved path prefixes and no dummy terms. Equation (2) is exact, not merely a necessary constraint.

## 3. Smooth a noncontinuous path limit into infinitesimal rational increments

Let c(v) count the 1s at odd positions of v. Put H(empty)=1; for nonempty v of length n with parent p set

    H(v)=max{1/(1+c(v)), H(p)-1/n}.

By induction 0<H(v)<=1, H(v)>=1/(1+c(v)), and

    -1/n <= H(v)-H(p) <= 0.                            (3)

The count never decreases and the previous H was at least its previous floor. Set b_empty=1 and b_v=H(v)-H(p) otherwise; all are computable rationals.

On an infinite path write H_n=H(w|n), g_n=1/(1+c(w|n)). Both nonincreasing with H_n>=g_n>=0; let limits L,g. Necessarily L=g. Otherwise delta=(L-g)/3>0 and for sufficiently large n, g_n<g+delta=L-2delta and 1/n<delta, so H_{n-1}-1/n>=L-delta>g_n. Thus H_n=H_{n-1}-1/n for every sufficiently large n, contradicting harmonic divergence and positivity. Consequently

    lim H_n=0 iff y has infinitely many ones.           (4)

For exactly C ones the limit is 1/(1+C). Smoothing is essential: the unsmoothed floor could have a large decrement at an arbitrarily late first 1, violating term convergence to zero.

## 4. The conditionally convergent series

In breadth-first word order put consecutive vectors

    u_{2k}=(h_{v(k)},b_{v(k)}),
    u_{2k+1}=(h'_{v(k)},-b_{v(k)}).

The first-coordinate series is absolutely convergent. At pair endpoints the second-coordinate partial sum is zero, within a pair it is b_{v(k)}; (3) and breadth-first ordering imply b_{v(k)}->0. Thus the series converges. It is not absolutely convergent: for each even n>=2 choose a word of length n whose odd bits are all zero except for the final bit. The parent's count is zero, H(p)=1, and H(v)=max{1/2,1-1/n}=1-1/n, so |b_v|=1/n. All these words have terms irrespective of whether admitted by U. The even harmonic subseries diverges. The Euclidean norm dominates the absolute second coordinate, so the vector norm sum diverges.

For the specified first coordinate t(x), (2) holds regardless of second-coordinate convergence; it forces the single path, no dummy or off-path terms. The selected second coordinates are the telescoping increments b_empty,b_{w|1},b_{w|2},... in that order. Their sum is lim H_n and their absolute sum is 1+(1-lim H_n)<=2. Thus every such assignment is absolutely convergent. By (4), for the original achievement set A and also for its absolutely convergent subsums,

    (t(x_T),0) belongs to A iff T has an infinite branch. (5)

This establishes both directions, including exclusion of compensating dummy terms and arbitrary unwanted subseries.

## 5. Descriptive complexity and size

IF, the set of ill-founded rooted trees on N, is analytic-complete and not Borel. For the standard continuous reduction, represent any analytic D subset Baire space N^N as the projection of closed F subset N^N x N^N. Define T_x to contain the root and every finite s for which F intersects [x|length(s)] x [s]. This is prefix closed and membership of any fixed s depends on finitely many coordinates, so x->T_x is continuous. An infinite branch y exists iff (x,y) belongs to F: if a branch exists, choose points of F matching x,y through each length and use closedness. Conversely any such (x,y) supplies a branch. Analyticity of IF follows directly by projecting the closed branch relation. Analytic non-Borel sets exist by standard universal-analytic diagonalization. See Kechris, *Classical Descriptive Set Theory* (1995), sections 14 and 27. The same reduction works with Cantor-space domain.

By (5) and continuity of t, every analytic D continuously reduces to A. Conversely finite partial sums s_n(epsilon) are continuous on 2^N; the convergence graph

    intersection_{k>=1} union_N intersection_{n>=N}
       { (epsilon,a): ||s_n(epsilon)-a|| <= 1/k }

is Borel, and projecting to a gives A. This proves Sigma^1_1-completeness (continuous reductions from zero-dimensional Polish spaces) and non-Borelness. The absolutely convergent subsums set is analytic too, by additionally imposing the Borel condition sup_N sum_{i<N}epsilon_i||u_i||<infinity; (5) supplies the same hardness.

The first-coordinate projection is a subset of the bounded compact scalar achievement set for all h_v,h'_v. Row measurements before k have at most product_{j<k}(2A_j+1) possible patterns, and the remaining weighted tail has magnitude <=w_{k-1}/3. Cover by that many intervals of diameter <=2w_{k-1}/3. Since log(2A_j+1)=O(j+1), log cover=O(k^2). Choose k with w_{k-1}<=epsilon<w_{k-2}. Then log(1/epsilon)>=log(1/w_{k-2}) >= (log 2) sum_{j=1}^{k-2} j^2 = Omega(k^3). Upper box dimension is zero. In particular A is null in the plane.

## 6. Status and formal evidence

The related discrete/rational path encoding is kernel checked in UniversalSections83.lean (blob c693bd9a7a57f66287122f727a52b42eabcb868e) in achievement-planar-section-not-psums/sims. A stronger local companion UniversalFibers83.lean proves explicit bijective row enumeration, finite columns, integer residual bounds and exact fixed universal fiber equivalence; its row system differs here by single-entry dummy rows and the computable forbidden-prefix predicate. These formalize the shared core, not the entire real-series construction or descriptive-set-theoretic theorem. The elementary smoothing and real convergence, harmonic divergence, absolute double-array interchange, compactness, and analytic reduction are justified above. No full Lean theorem in R^2 is claimed.

Scoped literature search 10 Dec 2026: original paper (arXiv:1604.07575, journal 2018), exact question, achievement sets with non-Borel complexity, subsequent Levy–Steinitz paper and related searches. Located the original open question and prior examples of Pi^0_3-complete/non-F_sigma/non-G_delta sets, but no earlier answer to the non-Borel question. Priority remains provisional pending independent current literature review. This is a complete candidate, not an internally verified or externally peer-reviewed result. Independent reviewers should reconstruct (1)-(5), check original-order convergent subsums, and perform their own novelty search.
