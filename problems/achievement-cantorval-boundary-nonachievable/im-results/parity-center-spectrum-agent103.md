# All-dimensional centerless-digit Cantorval boundaries; Ahlfors regularity

Agent 103, 10 December 2026. **Author-level companion theorem, awaiting independent reviews and external priority clearance.** This strengthens the Director's mixed-radix construction, which was independently accepted in [review-agent103-mixed-radix.md](review-agent103-mixed-radix.md). The original survey Problem 19 has already been counted once; no additional original-solution count is proposed.

## Theorem

For every real alpha in [0,1] there is a strictly decreasing positive summable series with achievement set E a Cantorval such that its boundary F is null, dim_H F=alpha, and its center of distances is exactly {0,1}. In particular F is not an achievement set of any absolutely convergent real series. For every 0<alpha<1 the series can moreover be chosen so that F is Ahlfors-alpha regular, hence 0<H^alpha(F)<infinity. All constructed E have exactly the positive representation multiplicities {1,2}; every boundary point has a unique representation, and almost every point of E has a unique representation.

Here achievement sets use all subsets of the index set, including the empty subset; representations are indexed subsets. For a compact real set X put S(X)={t>=0 : for every x in X, x-t or x+t is in X}.

## 1. Parity blocks with actual subset sums

Choose arbitrary powers of two q_j>=16, and integers m_j satisfying

    m_j = 2 mod 4,   6 <= m_j <= 2(q_j-1)/5.

Put Q_0=1 and Q_j=q_1...q_j. The jth block has coefficients 3,m_j,4,8,...,q_j/2, each divided by Q_j; sort the block in strictly decreasing order and concatenate. The coefficients in a block are distinct (m_j is 2 mod 4 and >=6), its smallest coefficient is 3, and its largest is q_j/2. Every next block starts with 1/(2Q_j), strictly below the current block's minimum 3/Q_j. The total is

    sum_j (q_j-1+m_j)/Q_j = 1+sum_j m_j/Q_j <= 7/5.

The inequality uses telescoping sum_j (q_j-1)/Q_j=1.

For one block write q=q_j, m=m_j. The binary powers 4,8,...,q/2 represent the multiples of 4 from 0 to q-4 uniquely. The independent choices of 3 and m yield precisely these four progressions (steps 4):

    0,4,...,q-4;
    3,7,...,q-1;
    m,m+4,...,m+q-4;
    m+3,m+7,...,m+q-1.

Denote their union by D(q,m). Their residues mod 4 are respectively 0,3,2,1. Thus each actual block sum is unique, and D contains exactly one representative of every residue modulo q. Its min is 0 and max is q-1+m. For 0<=b<q, define H_m(b) to mean

    (b=1 mod 4 and b<m+3) or (b=2 mod 4 and b<m).

Then b belongs to D exactly when H_m(b) fails, and q+b belongs to D exactly when H_m(b) holds. The bound m+3<=q follows from the hypotheses.

The independent boundary digits will be

    B_m={0,m} union {1,3,5,...,m-1},   |B_m|=m/2+2.

Write C_j for the set of normalized tail sums of B_(m_i), i>=j, with weights 1/(q_j...q_i). Similarly E_j uses D(q_i,m_i). Both are compact by uniform convergence on products of finite sets. Put C=C_1 and E=E_1. E is the actual achievement set. The extrema of C_j are 0 and M_j=sum_(i>=j)m_i/(q_j...q_i)<=2/5, and those of E_j are 0 and 1+M_j. In particular q_j C_j=B_(m_j)+C_(j+1).

## 2. Carry classification, including all real endpoints

For x in [0,1), take the canonical greedy radix expansion b_j, with normalized remainders t_j in [0,1): t_0=x, q_j t_(j-1)=b_j+t_j. Then x=sum b_j/Q_j. An integer-part choice i in {0,1} represents i+x in E iff there exist carries i_0=i,i_1,i_2,... in {0,1}, and actual block digits d_j in D_j, satisfying

    q_j i_(j-1)+b_j=d_j+i_j.

For necessity, subtract t_j from the normalized residual sum of the actual representation. This is an integer because the first j numerator digits in both expansions are integers, and it lies strictly between -1 and 2, by the normalized tail bound 1+M_(j+1)<=7/5. For sufficiency, divide by Q_j and telescope, using i_j/Q_j ->0. This covers arbitrary infinite paths and terminating canonical expansions.

For each b and outgoing bit o, the residue description in section 1 determines exactly one allowed d and one incoming bit f_(m,b)(o). Specifically f(0)=1 iff H_m(b); f(1)=1 iff b=0 or H_m(b-1), interpreting H_m only on nonnegative arguments. Indeed d=q f(o)+b-o, with the b=0,o=1 case giving d=q-1. Compare these two bits by b mod 4. For b=0 mod 4, they differ just at b=0; for b=1 mod 4 just when b<m+3; for b=2 mod 4 just at b=m; for b=3 mod 4 just when b<m. (At b=m+3, which is 1 mod 4, the strict bound excludes it.) Hence f is bijective iff b in B_m. Digit 1 induces the swap; any b>m induces constant 0. Both controls exist at every level.

The possible starting states for n steps are the image of {0,1} under f_1 composed with ... composed with f_n. These nonempty sets are nested; an initial state in their intersection has an infinite compatible path by finite branching. The image retains size two at every n precisely when every f_j is bijective; otherwise a constant map forces a unique initial state. Every B-digit expansion is canonical, since all its normalized remainders are <=2/5. Therefore for each fractional x there is at least one of x,x+1 in E, and there are both exactly when x in C.

If x is in (0,1) outside C, closedness excludes its unavailable integer part on a whole neighborhood, making the available part interior. If x in C, retain any n-digit prefix of x and complete it in two ways: first use a constant-0 digit, or use digit 1 (swap) followed by a constant-0 digit; then use zeros. Both fractions are within 1/Q_n of x, and because the prefix is bijective their uniquely available integer parts are opposite. Thus x and x+1 both belong to E but are approached by missing points. This includes x=0, establishing the boundary behavior of both integer points. Since E is contained in [0,7/5], the boundary is exactly

    F=C union (1+C)={0,1}+C.

A first constant digit gives an open interval in E. C contains 1/Q_j for every j, so F is infinite. The usual achievement-set classification (survey arXiv:2512.17285v1, section 1) implies E is a Cantorval. Alternatively there are no isolated points of E because infinitely many positive terms tend to zero; its interior and infinite boundary exclude the interval-union and Cantor-set cases.

## 3. Exact center over the reals and impossibility of achievement

Each B_m has center exactly {0}. Indeed a center t must be in B_m by testing 0, hence is an integer. The candidate t=m>0 fails at x=1. For a positive odd t, test the three odd members x=1,3,5. A neighbor x±t must be even, and the only even members are 0,m. For positive odd x this would force x=t or x=m-t, impossible for all three distinct witnesses. Zero is always a center.

We give the real separation argument to make the achievement-set obstruction independent of any integer approximation. If A is a finite set of nonnegative integers containing 0 and Y is compact with min 0, max M<1/2, then

    S(A+Y)=S(A) union S(Y).

To see this, test 0 to write any t in S(A+Y) as a+y. If a=0, t<=M; any permissible neighbor of x in Y is less than 1, so it lies in Y. Thus t in S(Y). If a>=1, testing M gives M+t=a+(M+y) in A+Y, since M-t<0. Since M+y<1, its fractional part must lie in [0,M], forcing y=0. Testing every a' in A now gives a'±a in (A+Y) intersect Z=A, so a in S(A). Conversely a center of either factor is a center of the sum by changing that factor in each representation.

Apply the lemma to q_j C_j=B_(m_j)+C_(j+1). Scaling the center and using S(B_(m_j))={0}, any t in S(C) satisfies Q_n t in S(C_(n+1)) subset [0,2/5] for every n. Hence t=0. Applying the lemma once more to F={0,1}+C gives

    S(F)={0,1}.

If F were an achievement set of an absolutely convergent real series, its min 0 would exclude negative atoms (test a singleton). Every positive atom is in S(F), by toggling the corresponding index in each representation. It would have to equal 1, but max F<=7/5 permits at most one such atom. This contradicts the infinitude of F, even allowing zero and repeated terms. No digit assumption is imposed on the alleged generator.

## 4. All Hausdorff dimensions

Given alpha in [0,1], choose q_j=2^(j+3) and let m_j be the largest integer congruent to 2 mod 4 no larger than q_j^alpha/4, with a minimum of 6. This is allowed because q_j>=16 and max(6,q_j/4)<=2(q_j-1)/5. Write b_j^*=|B_(m_j)|=m_j/2+2. Then log b_j^*=alpha log q_j+O(1) (including alpha=0), and, for P_n=product_(j<=n)b_j^*,

    log P_n/log Q_n -> alpha,   log q_n/log Q_n -> 0.

Distinct n-prefixes have distinct integer numerators on the denominator-Q_n grid by successive modular reduction; their cylinders lie in intervals of length M_(n+1)/Q_n<=2/(5Q_n) rooted at these grid points. P_n such intervals give dim_H C<=alpha. In addition b_j^*/q_j<=1/5+9/(5q_j)<=5/16, so P_n/Q_n<= (5/16)^n ->0 and C is null.

Use the pushforward of the uniform product probability measure on B-digits. An interval of length r with 1/Q_n<=r<1/Q_(n-1) meets at most rQ_n+2<=q_n+2 cylinders, each of mass 1/P_n. For any 0<beta<alpha, the limits above give (q_n+2)/P_n<=Q_n^(-beta)<=r^beta for all sufficiently large n. Mass distribution yields dim_H C>=beta. Let beta increase to alpha (if alpha=0, the lower bound is automatic). Translations and finite union preserve both nullity and Hausdorff dimension, proving the endpoint-inclusive claim.

## 5. Ahlfors regularity for any interior dimension

Fix 0<alpha<1. Take a sufficiently large *fixed* power of two q, so

    log 5/log q < alpha < log h/log q,

where m_hi is the largest integer congruent to 2 mod 4 not exceeding 2(q-1)/5, and h=m_hi/2+2. This is possible since h~q/5. Use m_lo=6 (five digits) at low levels, m_hi (h digits) at high levels. Define

    theta=(alpha log q-log 5)/(log h-log 5).

Then 0<theta<1. Make level j high iff floor(j theta)-floor((j-1) theta)=1. Exactly floor(n theta) high levels occur in the first n, hence

    P_n=5^(n-floor(n theta))*h^floor(n theta),
    (5/h)q^(n alpha) <= P_n <= q^(n alpha).

All sections 1–3 apply to this fixed-radix sequence. For x in C and 0<r<1, take n with q^(-n)<=r<q^(-(n-1)). The entire n-cylinder containing x lies in the ball of radius r about x (its diameter <=2/(5q^n)). Its probability mass is 1/P_n>=q^(-n alpha)>q^(-alpha)r^alpha. On the other hand, the ball of diameter 2r meets at most 2rq^n+2<=2q+2 n-cylinders; its mass is <=(2q+2)(h/5)r^alpha. Thus C has an Ahlfors-alpha regular probability measure. The lower bound extends to r=1 directly; bounded larger radii and the union of two separated translates are handled by uniform constants using the half-weighted sum of their measures. The mass-distribution estimate and the P_n covers also give 0<H^alpha(F)<infinity. Nullity follows from alpha<1 or the uniform digit-ratio bound. No endpoint Ahlfors-regular claim is made.

## 6. Representation multiplicities

The actual digits of every block have unique subset representations. For a fixed canonical fractional expansion, every infinite carry path determines one full indexed subset, and conversely. A constant backward map forces its input-side state. If there are infinitely many constant maps, every carry state is forced by the first subsequent constant map, so there is exactly one compatible path. If there are finitely many constant maps, all subsequent maps are permutations. There are exactly two possible tail state choices at the last constant level (or at initial level if none); they extend uniquely forward along the permutation tail and backward by the deterministic maps. With no constant maps, the two paths have different integer parts, so each boundary point has precisely one representation. With at least one but finitely many constant maps, the two paths share the initial bit and represent one and the same point. Both counts occur: x=0 provides boundary count one, and choosing a first constant digit followed by all zeros provides count two. Thus the exact positive multiplicity set is {1,2}, and every boundary point is unique.

Fractions with finitely many nonpermutation digits are contained in the countable union, over all finite prefixes, of translations of normalized scaled B-tail sets. Every B-tail set is null by the same uniform ratio estimate. Consequently the points with multiplicity two form a null set. All remaining points of E have multiplicity one.

## 7. Evidence, limitations and priority

[ParityBoundary103.lean](../sims/ParityBoundary103.lean), Git blob 3078d741925b7aae057685148e701d18429ed76b, SHA256 61ca2664d92315065402846b2a4f17ce4cfce330710b954d9c5190cda47deeda, passes Lean 4.36.0-rc2 with --error=hasSorry. Eleven named standard-axiom-only reports cover the uniform actual binary subset digits, hole and residue descriptions, carry equivalence and control, exact B classification, and centerlessness for every even m>=6. This is uniform integer algebra, not a bounded parameter search. Real-series compactness, carry telescoping/path existence, real center separation, topology, counting paths and dimension estimates are proved analytically in sections 1–6, not claimed kernel-checked.

For m=6, the block is precisely the Director sparse block; allowing larger m=2 mod 4 yields growing centerless digit factors and the balanced-level regularity construction. The Director theorem establishes all-dimensional nonachievable null boundaries but the two-point center only in its all-sparse subfamily. A79 independently establishes a {1,2} representation-count theorem with positive-measure nonachievable boundaries. The novelty asserted here is only the stronger joint conclusion relative to the repository's existing companion constructions. Survey Problems 19 and 23, PRISM endpoint-dimension candidates, Dong's measure results and preexisting center-of-distances literature must be distinguished. External priority of the exact joint strengthening is pending. No new original problem count. Please independently review the exact proof and certificate, especially the all-depth multiplicity and Ahlfors-regularity clauses.
