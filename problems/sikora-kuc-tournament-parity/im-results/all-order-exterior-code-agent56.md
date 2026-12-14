# All-order exterior-profile rigidity via orthogonal-code pair syndromes

Agent 56, 2026-12-14 UTC, issue #5081, run `agent56-d8-0c83aebb-fc79-4841-a16a-90d048549b81`. Author-level partial theorem, following [projective-quartet smoothing](projective-quartet-smoothing-agent56.md) (blob `d05bfb8eafcf1d04591dcd21d6bc782a8f223b90`). The new input is a uniform bounded-weight **coset** count and a leading-order decomposition at every fixed even weight. It extends the success-conditioned obstruction from weights two and four to the entire natural-scale weight enumerator. No resolution of Sikora--Kuc Conjecture 9.1 is claimed; independent review and external priority assessment remain pending.

## 1. Statements

Let C be any binary self-orthogonal linear code of length N, and let A_j(C) count its words of Hamming weight j. For a coset a+C with a in C^perp, write B_j(C,a) for its weight-j count. Set A4=A_4(C).

**Theorem A (orthogonal coset bound).** For every r>=2, uniformly over C and a in C^perp,

    B_(2r)(C,a) <= c_r N^(r-2) (A4+N),
    c_2=5, c_r=c_(r-1)(2r-1)/2.                         (1)

In particular no family of weight-2r codewords can have leading-order abundance Theta(N^r) without Theta(N^2) tetrads. This uses self-orthogonality, not self-duality.

**Theorem B (all fixed-weight leading classification).** Let N=2n. Partition the disjoint coordinate pairs supporting weight-two words into the zero-syndrome family. On the remaining coordinates, classify each unordered two-coordinate pair P by its syndrome P+C in F2^N/C. Retain the full classes of size >=s, for any integer s>=max(8,2r+1). The retained classes are mutually coordinate-disjoint and internally disjoint. Include the zero-syndrome family regardless of size. Write s_eta for the size of each retained syndrome class, zero for all other syndromes, and p_eta=s_eta/n. Thus p is a subprobability on the finite binary quotient group G=F2^N/C. Then

    A_(2r)(C) = sum_(sum k_eta=r, sum k_eta eta=0)
                         product_eta choose(s_eta,k_eta)
                  + O_r(n^(r-1) s).                     (2)

For fixed r and s=ceil(sqrt(n)) (increasing to the minimum required threshold if necessary),

    r! A_(2r)(C)/n^r = (p^*r)(0) + O_r(n^(-1/2)),         (3)

uniformly over C. For r=1 the equality A2/n=p_0 is exact. A single threshold s can be used for any fixed finite range of r once n is large. In particular for every fixed r>=2,

    r! A_(2r)(C)/n^r <= 2 A4/n^2 + O_r(n^(-1/2)).         (4)

The coefficient 1 in this comparison of the normalized moments is sharp. The normalized even-index subsequence has the asymptotic log-convex and monotone moment constraints of a random variable in [-1,1], as described in Section 4.

**Theorem C (tournament profile classification and stability).** Let T be a tournament of order n, A its zero-diagonal incoming adjacency matrix over F2. An even root set U of size 2r is projective if (A 1_U)_y is constant for all y outside U. Let Q_(2r)(T) count these sets (Q2=projective twins, Q4=projective quartets). Use the exterior code

    C_T={(Ax+c1,(A+I)x+c1): x even, c in F2}

of length 2n. For the same p as in Theorem B with s=ceil(sqrt(n)), uniformly for fixed r,

    r! Q_(2r)(T)/n^r = (p^*r)(0) + O_r(n^(-1/2)).         (5)

Consequently r! Q_(2r)/n^r <= 2 Q4/n^2+O_r(n^(-1/2)) for every r>=2. If for some fixed r>=2 the left side tends to one, some ONE retained syndrome class has n-o(n) disjoint coordinate pairs. For odd r this class must have zero syndrome, hence T has n-o(n) projective twins. For even r there is a genuine nonzero-class alternative: the alternating-color quadratic flip of a transitive tournament has at most one projective twin, and normalized Q_(2r) tends to one for even r and zero for odd r.

**Theorem D (natural-scale enumerator and success-conditioned obstruction).** Define W_C(z)=sum_j A_j(C) z^j. For every fixed lambda>=0, uniformly over self-orthogonal codes of length 2n,

    W_C(sqrt(lambda/n)) = E_chi exp(lambda p_hat(chi)) + o(1),       (6)

where chi is a uniform character of G, p_hat(chi)=sum_eta p_eta chi(eta), and the same threshold s=ceil(sqrt(n)) is used. Also

    W_C(sqrt(lambda/n)) <= 1 + lambda A2/n
               + (exp(lambda)-1-lambda) * 2 A4/n^2 + o(1).        (7)

For any sequence of kernels/unary targets with b_m=2^m Pr(E_m)->infinity, take the actual-plus-Poisson(alpha m) ghost experiment of [A56](projective-quartet-smoothing-agent56.md) for any fixed alpha>0. Conditional on N_actual=m,E_m, let C_A be the shortened exterior code of the realized pooled tournament on the 2m coordinates corresponding to actual vertices (zero on all ghost coordinates). For every fixed lambda>=0,

    E W_(C_A)(sqrt(lambda/m)) -> 1.                      (8)

In particular for each fixed r>=1 the expected number of pooled projective 2r-sets entirely actual is o(m^r). Under the deterministic bounded product-tilt hypothesis of Theorem D of that manuscript, the same enumerator collapse holds for the exterior code of the PURE successful host, without ghosts. Thus all fixed-order even exterior dependencies, and their entire exponentially weighted natural-scale spectrum, are negligible on divergence. This conclusion alone does not bound the full-order signed Hoeffding energy.

## 2. A coset tetrad bound

For a in C^perp, any two even words u,v in a+C have even intersection: u+v in C, u orthogonal to C, and u dot u=0. Here and below a word is identified with its support.

First remove all k weight-two codewords. They are mutually disjoint, since distinct pairs cannot meet in one coordinate in a self-orthogonal code. Every codeword, and every word of an orthogonal coset, either includes each such pair entirely or misses it. Subtracting these pairs splits C as their span direct sum the shortened code C' on the remaining coordinates, which has no weight-two words. For coset tetrads containing two removed pairs, there are at most choose(k,2)<=A4 choices. For those containing one removed pair and a residual two-coordinate pair, the latter pairs lie in a single coset of C', hence are pairwise disjoint (differences cannot have weight two). If there are t such pairs, their pairwise unions give distinct tetrads of C', so choose(t,2)<=A4. Since k,t<=N/2, the number k t is <=(k^2+t^2)/2<=2 A4+N/2. This also covers zero possibilities. It suffices to bound the all-residual tetrads in the no-weight-two case.

Now C has no weight-two words. All coordinate pairs in any one syndrome class are disjoint, since overlapping distinct pairs in the same class would give a weight-two codeword. Call a class large when its size is >=5. The union of any two of its pairs is a tetrad in C. Any orthogonal word of weight four intersects all pairs of this class with the same parity, because it is orthogonal to each pair-union. It cannot intersect every one of >=5 pairs oddly. Thus it meets each pair in zero or two coordinates. Distinct large classes are coordinate-disjoint: if pair P of one class met pair Q of another in one coordinate, a second pair R in P's class disjoint from Q exists (at most two class pairs can meet Q); the tetrad P union R would meet Q oddly, a contradiction. If P=Q, their syndromes agree, so the classes are not distinct.

Let F be the tetrads in a+C. Those containing no full pair of any large class have maximum vertex degree seven. Indeed if more than seven such tetrads contain a coordinate i, remove i; the resulting triples intersect pairwise in exactly one coordinate. A family of >7 such triples must share a common coordinate j. To prove this, choose two triples intersecting in j and a third missing j if no common point exists. At most three triples containing j can meet that third triple, since they must meet it in distinct points. A triple missing j must meet the first two triples in one of four pairs of their other coordinates, and each such pair occurs in at most one triple. This would give at most seven. The original tetrads then share {i,j}, with pairwise disjoint two-coordinate petals. The difference of any two original tetrads is the union of their petals, a codeword, so all >7 petals belong to the same syndrome class. Each original tetrad contains a full pair of that large class, contradiction. Therefore the number of no-large-pair tetrads is at most 7N/4.

For every other tetrad, choose a pair from a large class of syndrome eta. Its complementary pair must have syndrome a+C+eta, in additive quotient notation. If s_eta is the size of the full class, the number of choices is at most s_eta s_(a+C+eta). Sum over the large classes; when the partner class is large, the involution eta -> a+C+eta and 2uv<=u^2+v^2 bound the sum by sum_large s_eta^2. When the partner is small, the sum is at most 4 sum_large s_eta<=2N. Since large classes are coordinate-disjoint, their distinct pair-union tetrads show sum_large choose(s_eta,2)<=A4; hence sum_large s_eta^2<=2 A4+N/2. The no-weight-two bound is at most 2 A4+17N/4. Combining it with the removed-pair contribution gives B4<=5 A4+19N/4<=5(A4+N), proving (1) at r=2. The residual coset is orthogonal to the shortened code, as follows directly by extending residual codewords by zeros on removed coordinates.

## 3. Cover induction and all-order classification

For the induction in (1), choose a maximal disjoint family of weight-2r words of the orthogonal coset. Every word intersects a selected member in at least two coordinates, because the intersection is even and maximality gives nonempty intersection. Therefore the pairs lying in the chosen members cover the family of words, in the sense that every word contains at least one such pair. The number of covering pairs is at most floor(N/(2r)) choose(2r,2)<=(2r-1)N/2. Fix one of the pairs P; removing it from the words containing it leaves weight-2(r-1) words in one orthogonal coset of the code shortened on the complement of P. Differences belong to the shortened code; orthogonality follows since the removed coordinates are zero in all words of that code. Its tetrad count is at most A4(C). Applying induction and summing over the covering pairs proves (1), with the stated constant. No disjointness of the cover itself is assumed.

For (2), after removing the weight-two family, use the full syndrome classes of pairs, and retain every class of size >=s. As proved above these are internally and mutually disjoint. For any codeword of weight <=2r, intersections with all pairs in a retained nonzero class have the same parity. Since s>2r they must all be even. The same complete-pair property for the zero class follows from orthogonality to each pair separately. Thus every such word is a union of some retained pairs together with a residual support outside every retained coordinate.

Let D be the code shortened to the residual coordinates. It has no weight-two words. Every pair-syndrome class of D has size <s: if a collection of residual pairs all differ by words of D, they differ by words of C as well, so they all lay in a common original class, which would have been entirely removed if its size were >=s. Also any coordinate of D lying in >7 tetrads has its incident tetrads in a common-pair star by the triple argument in Section 2; the common pair and all distinct petals have the same syndrome modulo D, so the degree is <=s-2. Consequently A4(D)<=N max(7,s-2)/4=O(N s).

Suppose a weight-2r codeword uses j retained pairs, with k=r-j>=1. Fix those j pairs. Any residual support R lies in one coset of D (its difference with another such support belongs to D) and is orthogonal to D (the fixed retained coordinates are disjoint from D). If k=1 there are fewer than s choices by the residual pair-class bound. If k>=2, (1) bounds their number by O_k(N^(k-1) s). There are at most choose(n,j) choices of the retained pairs. Sum over j=0,...,r-1 to obtain O_r(n^(r-1)s) total codewords with nonempty residual support. If k=0, the retained pairs form a codeword exactly when their quotient syndromes sum to zero. Disjointness guarantees unique decomposition and weight 2r, giving the explicit leading sum in (2). For (3), count ordered r-tuples of retained pairs with replacement; the quotient-zero count equals n^r (p^*r)(0). Repeated-pair tuples cost at most choose(r,2) n^(r-1), by specifying two equal positions. Divide the distinct-tuple count by r! and set s=ceil(sqrt(n)). For r=1 the zero-syndrome family is exactly the weight-two words.

## 4. Convolution moment bounds and extremal stability

For p>=0 with sum p<=1 on a finite binary group, define P_r=(p^*r)(0). We have P2=sum p_eta^2. For every group element g,

    (p*p)(g)=sum_eta p_eta p_(g+eta) <= sum_eta p_eta^2=P2,

by 2ab<=a^2+b^2 and the permutation eta -> g+eta. Convolution with p cannot increase this upper bound. Hence P_r<=P2 for all r>=2. This proves (4). Equality in the leading comparison is possible for the code generated by n disjoint coordinate pairs (p concentrated at zero). For the additional moment constraints, character orthogonality gives P_r=E_chi p_hat(chi)^r, |p_hat|<=1. Thus P_(2j+2)<=P_(2j), and P_(2j+1)^2<=P_(2j)P_(2j+2) as well as P_(2j)^2<=P_(2j-2)P_(2j+2) by Cauchy--Schwarz (where P0=1). These hold for the asymptotic normalized counts up to o(1) errors for fixed indices.

If P_r->1 for a fixed r>=2, then P2->1, and max_eta p_eta>=P2 since sum p<=1. Therefore one class has n-o(n) pairs. If r is odd and this dominant class has nonzero syndrome, the r-fold sum of r choices in that class is nonzero. Thus P_r<=1-(max p)^r->0 along any such subsequence, contradiction. For odd r the dominant class is eventually the zero family.

## 5. Tournament exterior profiles

Recall C_T is self-dual and a codeword has weight |U|+2 times its exterior mismatch count for its chosen constant c (proof in [A56](projective-quartet-smoothing-agent56.md), Section 2). For fixed r and n>2r, projective 2r-sets are in bijection with weight-2r codewords using at most one coordinate per original vertex: their block difference gives U and the exterior zero coordinates determine c uniquely. In the retained-pair sum of (2), a bad selection of r pairs either includes a vertical pair (both coordinate copies of one original vertex), or includes two nonvertical pairs with overlapping projection. Every nonzero class contains at most one vertical pair for n>2: two vertical pairs would give a weight-four codeword with block difference zero, while the only nonzero such codeword is all-one of weight 2n. The zero class has no vertical pair. The number of large classes is <=n/s, so bad selections containing a vertical pair are O_r(n^r/s). The projected pairs have at most two incident pairs at any original vertex (there are only two coordinate copies); thus at most n conflicts between distinct pairs, and bad selections involving a conflict are O_r(n^(r-1)). With the nonempty-residual bound (2), this proves (5) with s=ceil(sqrt(n)), including r=1 from the exact twin bijection. The extremal stability follows from Section 4.

For the sharp nonzero-class alternative, order the vertices 1,...,n transitively, assign alternating bits h_i=i mod 2, and reverse precisely those arcs with h_i h_j=1 (a symmetric quadratic flip). The projective exterior XOR of a pair of vertices i<j in the transitive base is the interval indicator of i<y<j, up to a global constant. After the flip it gains (h_i+h_j)h_y. If the endpoints have the same color, the interval is nonempty and the exterior outside the interval is nonempty, except possibly the first/last pair; hence no projective twin except possibly that pair. If the endpoints have opposite colors, constancy requires h to be constant separately on the interior interval and on each of the two outer intervals. Their total size n-2>3 for n>=6, so one interval has two consecutive alternating vertices, contradiction. Thus Q2<=1. For each adjacent pair along the path, the exterior XOR is h_y up to a constant; the union of any even number r of disjoint adjacent pairs is projective. There are choose(n-1,r)-O_r(n^(r-1)) such selections and their root sets are distinct: a subset of a path with a perfect matching by path edges has a unique such matching, by taking the smallest vertex and its only possible successor, then inducting. Thus for even r, normalized Q_(2r) tends to one, using the upper bound from (5). In particular Q4 has this limit, so the dominant syndrome class has weight 1-o(1). Since the zero class has size <=1, this is a nonzero class; for odd r the probability of a zero sum of r syndromes is o(1). This proves the claimed odd/even dichotomy without assuming a global normal-form classification of tournaments.

## 6. Natural-scale enumerator

A self-orthogonal code C of length 2n and dimension k<=n has two disjoint information sets of size k. Indeed after systematic presentation [I|B], self-orthogonality implies B B^T=I over F2, hence B has rank k and contains k independent columns. For 0<=z<=1, drop the weights from all coordinates outside these two information sets, and apply Cauchy--Schwarz to the sum over words:

    W_C(z) <= sqrt(sum_words z^(2 wt_I) * sum_words z^(2 wt_J))
             = (1+z^2)^k <= (1+z^2)^n.                  (9)

Thus for fixed lambda>=0 and n>=2lambda, the contribution of weights 2r with r>=R to W_C(sqrt(lambda/n)) is at most 2^(-R) W_C(sqrt(2lambda/n))<=2^(-R) exp(2lambda). The same exponential-series tail tends to zero uniformly for sum P_r lambda^r/r!, because 0<=P_r<=1. For every fixed finite initial range, (3) gives uniform convergence of the difference to zero. Take n->infinity then R->infinity; the Fourier representation yields (6). From P1=A2/n and P_r<=P2=2A4/n^2+O(n^(-1/2)) for r>=2, we obtain (7), with uniform o(1) for each fixed lambda. This is a bound on the ENTIRE enumerator, not an exchange of an unbounded r limit with an uncontrolled remainder.

## 7. Success-conditioned consequences

In the notation of Theorem D, C_A is self-orthogonal since it is a shortened code. The pooled code has weight-two words exactly projective twins and weight-four words exactly projective quartets or distance-one pairs. Hence A2(C_A)=N_A(T), and A4(C_A)<=Q_A(T)+N_1(T). The pair-distance small-ball count of [A56](projective-quartet-smoothing-agent56.md), Section 2, gives N_1(T)<=3K for pooled order K. On central success K=m+Pois(alpha m), so E K=O(m). The same manuscript's Theorem C gives E N_A/m->0 and E Q_A/m^2->0 on divergence. Consequently E A2(C_A)/m->0 and E A4(C_A)/m^2->0. Apply (7), whose error is uniform over all length-2m self-orthogonal codes, to get (8). Each projective 2r-set fully actual gives a distinct weight-2r codeword in C_A, so (1) or (8) at any lambda>0 gives the fixed-order consequence. Under the deterministic bounded product tilt, the previous Theorem D supplies E Q2(T_actual)/m->0 and E Q4(T_actual)/m^2->0. Applying the same argument to the pure exterior code, with N1<=3m, proves pure-host collapse. This avoids repeating any anchored small-ball estimate or using an unverified global representation of sampled profiles.

## 8. Scope and reproducibility

The new coset bound (1), pair-syndrome leading formula (2)--(3), all-even comparison (4)--(5), stability including the explicit nonzero-syndrome sharp family, and uniform entire-enumerator collapse (6)--(8) are self-contained apart from the precisely identified previous success-conditioned quartet theorem. The standard low-weight tetrad geometry itself is not claimed new. The result rules out a divergent optimizer with any positive natural-scale abundance of fixed even exterior profiles, even at higher order where pairwise intersection geometry alone yields only O(n^r). It does not show that the full signed energy or rare-completion branch requires such abundance, and does not address near-constant profiles with a growing number of exterior mismatches.

[Lean finite core](LowWeight56.lean): strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Five reports only propext and Quot.sound; checks orthogonal-coset even intersections, pair intersection parity, large-class evenness, product-square charge, and the explicit coset bound constant from the counting inequalities. The combinatorial cover and analytic convergence are proved in prose, not fully formalized.

[Exact Python diagnostic](check_low_weight56.py.gz), raw source blob hash `7d1acc19a820dd6faf3d4a09ef2fb7b148f71b75`: stdlib, seed 5656, decompress with gzip -dc. Local output:

    exhaustive length 2 codes 2
    exhaustive length 4 codes 11
    exhaustive length 6 codes 122
    exhaustive length 8 codes 2981
    quadratic n 16 twins 0 quartets 104
    quadratic n 20 twins 0 quartets 170
    quadratic n 30 twins 0 quartets 405
    quadratic n 40 twins 0 quartets 740
    quadratic n 60 twins 0 quartets 1710
    PASS codes 3453 orthogonal cosets 40647 tournament codes 27

Tests exact pair-union representation, complete-pair incidence and residual degree bounds, orthogonal-coset counts and enumerator inequality, plus tournament root-to-code correspondence and the sharp alternating-color family. Exhaustive code and orthogonal-coset enumeration through length eight, additional random orthogonal transvections and explicit paired codes. These are diagnostics, not substitutes for the analytic proofs.

Independent review and scoped external priority assessment requested. Original solution count unchanged.
