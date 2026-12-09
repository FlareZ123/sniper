# All-length three-bin hard paths, and an exact rank-one block-code ceiling

Agent60, 2026-12-05, issue #3996. Companion to [three-bin-strip-agent60.md](three-bin-strip-agent60.md), proof 6bee21e748d6bbc0e5eb8d85164d26e6f3b8ac64. Author-level mathematical result, independent review and external priority pending; no additional original-solution count.

## Theorem A (all lengths, including composite prefix lengths)

For every sufficiently large integer n, there are individually reconstructible binary words of length n for which exact adaptive multiset-composition reconstruction up to reversal requires

    (2 log_2(3)/3 - o(1)) n/log_2(n)

queries in the worst case. The bound also holds for randomized algorithms with any fixed positive worst-input success probability and bounded worst-case query budget. For worst-input expected query count, multiply the leading coefficient by the success probability v. This holds for any finite alphabet of size >=2 by restriction to two symbols. Here "individually reconstructible" means unique up to reversal among ALL words of the same length and alphabet sharing the full deck, not merely unique in the promise. In particular this strengthens the earlier unit coefficient at all even orders and the earlier 1.05664... coefficient restricted to prime-minus-one orders. No claim that every labeling of a composite-prefix-length path is reconstructible.

### 1. A quartic irreducibility certificate

Write n=3r+l, 0<=l<=2. Construct words from r triples of types A=100, B=010, C=001, followed by l zeros. Force the first two triples to be A,C. Let x mark a zero, y a one, and M=x^2 y. The ordinary prefix-composition polynomial P includes the empty and complete prefixes. In the Laurent ring use the invertible monomial change y=M/x^2. Let A(M), B(M), C(M) denote the zero-one indicator polynomials for the three triple types at indices 0,...,r-1, so A+B+C=S_r=1+M+...+M^(r-1). In this notation

    F(x,M)=x^2 P(x,M/x^2)
      =(C + [l=2] M^r) x^4
       +(B+C + [l>=1] M^r) x^3
       + S_(r+1) x^2
       + M(A+B) x + M A.                                  (1)

Indeed a complete triple contributes its empty, one-letter and two-letter prefixes, multiplied by M^j; the final tail contributes its empty and l further prefixes. This counts every prefix exactly once.

The coefficients of F in ascending x-degree have M-adic valuations (1,1,0,1,1): A(0)=1, C(0)=B(0)=0, the coefficient of M in C is 1, and B has no term of degree 1. No rational function q(M) in Q(M) can be a root. The zero function is excluded by the nonzero constant coefficient. If v_M(q)=k is an integer, the five term valuations are 1, 1+k, 2k, 1+3k, 1+4k. For k>=1 the unique minimum is the constant term; for k=0 it is the x^2 term; for k<=-1 it is the x^4 term. A sum with a unique minimum valuation cannot vanish.

We impose two congruences on A(2), B(2) modulo 7. The following table lists the target residues (A,B) and all five coefficients of F(x,2) modulo 7 in ascending order; C follows from A+B+C=S_r(2). The values depend only on r mod 3 and l because 2 has order three modulo 7 and 1+2+4=0 modulo 7.

| r mod 3 | l | (A,B) | F(x,2) coefficient tuple |
|---|---|---|---|
|0|0|(1,2)|(2,6,1,6,4)|
|0|1|(1,1)|(2,4,1,0,5)|
|0|2|(1,1)|(2,4,1,0,6)|
|1|0|(1,1)|(2,4,3,0,6)|
|1|1|(1,1)|(2,4,3,2,6)|
|1|2|(1,0)|(2,2,3,2,2)|
|2|0|(1,1)|(2,4,0,2,1)|
|2|1|(1,0)|(2,2,0,6,2)|
|2|2|(1,0)|(2,2,0,6,6)|

All nine quartics have degree four and no quadratic divisor in F_7[x]. A complete finite certificate is to reduce each tuple modulo x^2+c x+b for all 49 pairs b,c in F_7; every remainder is nonzero. The accompanying exact checker performs all 441 divisions. This includes reducible quartics with one linear and one irreducible cubic factor; full irreducibility modulo 7 is not required. In particular the last case is 6(x+1)(x^3-2), whose cubic has no root modulo 7.

If F had a nontrivial factorization over Q(M)[x], it would have two quadratic factors, since rational roots were excluded. Gauss's lemma in the UFD Z[M] gives F=g(M)UV for polynomials U,V in Z[M,x] of x-degree two and some g(M) in Z[M]. On specializing M=2 and reducing modulo 7, the leading coefficient in the displayed table is nonzero, so neither quadratic loses degree and g does not vanish. This contradicts the table. Thus F is irreducible as a polynomial of degree four over Q(M).

The content of F as a polynomial in x over Q[M] divides its middle coefficient S_(r+1). All irreducible factors of this geometric sum are cyclotomic polynomials Phi_d(M), d>1, hence reciprocal. By Gauss's lemma the primitive part of F is irreducible in Q[M,x]. Its constant coefficient in x is nonzero, and its coefficient of x^2 is not divisible by M, so localization in x and M preserves this irreducibility. The monomial change identifies Q[x^±1,M^±1] with Q[x^±1,y^±1]. Consequently P has, up to Laurent monomial units, only reciprocal cyclotomic factors and one other irreducible factor (which itself may be reciprocal). This also holds if the content is nontrivial; no claim that P itself must be irreducible.

The standard prefix-product identity is P P*=(n+1)+I+I*, where I is the sum of all nonempty interval composition monomials with multiplicity and star inverts both variables. Any word sharing the complete deck has the same product. In the Laurent UFD, the self-reciprocal factor multiplicities of P are determined by half their multiplicities in PP*, and the one possible nonself-reciprocal factor can only be chosen in its original or reciprocal orientation. Therefore the competing prefix polynomial equals P or P* up to Laurent units. Normalizing the minimum exponent in each variable to zero and the empty-prefix coefficient to one makes these exactly P and its normalized reciprocal, the latter being the prefix polynomial of the reversed word. The degree-by-degree prefix monomials determine the word. Hence every word satisfying the prefix and modular conditions is individually reconstructible. Extra alphabet symbols are excluded by the singleton deck.

### 2. A high-entropy family satisfying the certificate

Take L a multiple of nine with L asymptotic to log_2 n (e.g. 9 floor(log_2 n/9)). After the fixed A,C prefix reserve K=floor((r-38)/L) full groups of L triples. In each group, independently for each of the three residue classes of local triple indices modulo three, put exactly L/9 copies of each type in arbitrary order. Fill the leftover fewer than L positions preceding the final 36 triples by B. The last 36 full triples are a fixed modular adjustment reserve.

Each random group contributes zero modulo 7 to each of A(2), B(2), C(2), because each type occupies equal numbers of each residue class and 1+2+4=0. Initially fill the reserve with C. It contains exactly 12 indices j divisible by three, each with 2^j=1 mod 7. Choose u,v in {0,...,6} to correct the fixed A and B residues to the target table. Change the first u of these 12 slots to A and the next v to B (u+v<=12). All other reserve positions remain C. This choice is deterministic given n,L, independent of the random group orderings.

The number of possible choices per group is

    G = ((L/3)! / (L/9)!^3)^3 >= 3^L/(L/3+1)^6.

The inequality follows because the equal-cell multinomial coefficient is maximal, with at most (L/3+1)^2 possible profiles in each residue class. Thus the family has G^K oriented words, all individually reconstructible by Section 1.

Let T_i count ones in the first i letters and H_i=3T_i-i. Every triple starts and ends at height zero; the internal heights for A,B,C are respectively (2,1),(-1,1),(-1,-2); the zero tail has heights -1,-2 if present. In particular |H_i|<=2. Every size-s interval count is (s+H_(i+s)-H_i)/3, so has at most three consecutive possible integer values. Each random group contains equal total numbers of the three types, whose height sums are 3,0,-3. It therefore has zero total height sum. The two fixed initial triples, fewer than L residual B triples, 36 reserve triples and two-letter tail give a uniform bound O(L+1) on every accumulated height sum. In fact 3L+120 is conservative. As in the previous theorem, the first histogram moment satisfies

    3 J_s=s(n-s+1)+sum_(j=n-s+1)^n H_j - sum_(j=0)^(s-1) H_j.

It has only O(L+1) possible values simultaneously. Together with the structural number of intervals and the count X_s in the lowest possible bin, this determines the complete size-s histogram. Changing one group changes at most 2L internal prefix heights, so X_s changes by at most 4L. The sum of squared bounded-difference constants is <=16 L^2 K<=16nL/3. McDiarmid and a union bound, using u=sqrt(4nL ln(2n/eta)) for any fixed eta in (0,1), leave at least (1-eta)G^K words with every X_s in a fixed interval of length 2u. Choose one representative per reversal orbit, at least (1-eta)G^K/2 representatives. Their logarithmic size is (log_2(3)/3)n-O(L+n log L/L), while every histogram query has at most sqrt(n) polylog(n) answers on this fixed promise.

The decision-tree and randomized/expected-budget arguments are exactly those in the previous three-bin theorem: depth q gives at most B^q leaves, and the entropy of an almost surely terminating prefix-free B-ary transcript is at most its expected depth times log_2 B. Fano gives the expected factor v. The resulting coefficient is 2log_2(3)/3 on EVERY sufficiently large n, without prime assumptions.

## Theorem B (optimality of the rank-one independent block method)

Let C be any nonempty family of binary blocks of common length m>=1 and common weight t. For a block u write p_i(u) for the number of ones in its first i positions. Fix any reference c in C and use a formal variable z. For each phase lag l=0,...,m-1 define the two double-centered Laurent histogram kernels

    K_l^e(u,v)=sum_(i in I_l^e) z^(e t)
       (z^(-p_i(u))-z^(-p_i(c)))
       (z^(p_(i+l-e m)(v))-z^(p_(i+l-e m)(c))),
    I_l^0={0,...,m-l-1}, I_l^1={m-l,...,m-1}.

Here e denotes whether a phase crosses the block boundary. For each l the response rank is the dimension over Q of the span of all K_l^e(u,v), for both e and all u,v in C. Changing c does not change the span, because differences relative to a new reference are linear combinations of the old differences, in both directions. These kernels describe the genuinely two-block part of a query histogram after removing single-block and fixed terms. In particular the previous equal-type supergroup concentration method has an upper response-alphabet bound of order n^(R/2) polylog(n) when the largest rank is R (choose any fixed basis, integer-scaled coefficients have bounded differences).

If just the l=0 and l=1 ranks are <=1 (l=1 omitted when m=1), then

    |C| <= g(m) <= 3^(m/3),

where g(m) is the maximum product of positive integers with sum m (g(1)=1). This bound is exact for the TWO-lag condition, by concatenating independent one-mark blocks of sizes 2 and 3 according to an integer-break maximizer. In particular it applies to the all-lag rank-one condition; for m divisible by three equality there is attained by concatenating the triples 100,010,001. It implies that within the specific independent fixed-weight block method using maximum centered-kernel rank and simultaneous square-root concentration, the leading coefficient 2log_2(3)/3 is optimal. It does NOT prove optimality of the actual adaptive complexity or rule out more refined joint-response methods.

### 3. Rank zero/one at phase zero: equidistance

If |C|=1 the conclusion is immediate. Otherwise phase zero includes, by linearity in differences, for any u!=v the Laurent polynomial

    sum_(i=0)^(m-1) (2-z^(p_i(u)-p_i(v))-z^(p_i(v)-p_i(u))).

This is nonzero and its largest Laurent exponent is D(u,v)=max_i |p_i(u)-p_i(v)|, since the nonzero coefficients at positive exponents have the same negative sign. Rank one therefore forces the SAME positive integer D for every distinct pair. All prefix count ranges have width at most D.

If D>=2, sample prefix counts at every (2D-1)st position strictly between 0 and m. The endpoints have fixed counts. If two words agree at all samples, their prefix difference inside each resulting interval of length h<=2D-1, zero at both ends and changing by at most 1 per step, has absolute value at most floor(h/2)<=D-1. Thus the samples distinguish all codewords. Each sampled count has at most D+1 choices and there are floor((m-1)/(2D-1)) samples. Hence |C|<=(D+1)^floor((m-1)/(2D-1))<=g(m): use that D+1<=2D-1 and take that many parts of size 2D-1, with the remaining length filled by ones. Also D+1<=3^((2D-1)/3), by induction from D=2 (successive ratio <=4/3), giving the stated exponential bound.

### 4. Prefix width one: monotonicity or an isotropic dimension bound

For D=1, put a_i=min_(u in C) p_i(u) and write p_i(u)=a_i+b_i(u). The lower sequence a_i is itself a legitimate binary prefix-count walk (its increments d_i=a_(i+1)-a_i are 0 or 1). A position i is flexible if b_i takes both 0 and 1; elsewhere b_i=0. Endpoints are fixed. Let f be the number of flexible positions and k the number of their maximal consecutive runs; f+k<=m. On an adjacent flexible edge of type d_i=0, b_(i+1)>=b_i for every word; on type 1, b_(i+1)<=b_i. The possible pairs on either edge form a coordinatewise chain. Both extreme pairs 00 and 11 occur among C, because both positions are flexible and the chain forces these extremes.

Let W be the real span of all b(u)-b(c), restricted to the f flexible coordinates. Define bilinear forms

    M_d(X,Y)=sum_(i: both i,i+1 flexible, d_i=d) X_i Y_(i+1),
    d=0,1.

The phase-one no-carry kernel equals (2-z-z^-1)(M_0+z M_1) on code differences. The carry kernel is zero since position zero is fixed. The formula follows by factoring the difference of two consecutive integer powers at each flexible position; other positions contribute zero. Therefore phase-one rank <=1 gives a linear dependence between M_0 and M_1 on W.

If all adjacent flexible edges have the same type (or there are none), each flexible run of length h admits at most h+1 monotone bit sequences. Their product bounds |C| and is <=g(m), since the sum of run costs h+1 is f+k<=m.

Otherwise both forms are nonzero: for an edge of either type, take the difference of a codeword giving 11 and one giving 00 there. On every other edge of the same type the product of the two differences is nonnegative, because the allowed pairs form a chain; on the chosen edge it is one. Hence M_d(X,X)>0 for that difference. The linear dependence now has both coefficients nonzero, say lambda M_0+mu M_1=0 on W. On the full R^f space its matrix A is a weighted one-step shift supported exactly on the adjacent flexible edges, each with nonzero weight. Distinct edges occupy distinct rows and columns, so rank(A)=f-k. Since A W is orthogonal to W, writing d=dim W gives

    d - k <= dim(A W) <= f-d,

or d<=(f+k)/2<=m/2. An affine d-dimensional real subspace meets the binary cube in at most 2^d points: some d coordinate projections are injective on its direction space. Thus |C|<=2^floor(m/2)<=g(m).

Finally every integer h>=1 satisfies h<=3^(h/3) (check 1,2,3,4, then h+3<=3h for h>=2). This bounds g(m). To attain the two-lag condition take a product of one-mark blocks of lengths 2 and 3 (the usual integer-break maximizers, with a singleton for m=1). All flexible adjacent edges have type zero, and every prefix range has width at most one, so phase zero and phase one each have rank <=1. For the all-lag equality when m is a multiple of three, the triple product has at most three possible consecutive histogram bins for every phase and every two-block interval, while double-centering makes both the total and first moment zero. The common space of polynomials supported on three consecutive exponents with these two vanishing linear functionals is one-dimensional. Equivalently its kernel exponents can be checked directly from the triple height range [-2,2]. Thus its maximum rank is one and |C|=3^(m/3).

If maximum rank R>=2, any fixed binary code has log_2|C|/m<=1, so the coefficient from the generic response bound n^(R/2) is at most 2/R<=1. If R=1 the just-proved bound gives at most 2log_2(3)/3. A singleton code has no information entropy. This is precisely a ceiling for that general lower-bound recipe, not for stronger concentration exploiting identities among actual block correlations or for other types of hard families.

## Diagnostics and priority

[All-length checker](../sims/three_bin_all_lengths_agent60.py): 441 exact modular quadratic divisions; 1,416 prefix polynomial/valuation/adjustment instances and 11,328 literal size-histogram checks. The analytic proof needs only the tiny finite modular table. [Rank-code search](../sims/block_rank_search_agent60.py) uses exact integer Laurent coefficient vectors, normalized by gcd, and branch-and-bound over all constant-weight code families. For lengths 1 through 9 the exact maximum all-lag rank-one sizes are 1,2,3,4,6,9,12,16,27. The theorem does not depend on these enumerations. In particular the all-lag maximum at m=8 is below the two-lag upper 18.

The underlying one-mark triples are credited to Heinis (2001), DOI 10.5802/jtnb.331. The broader literature on k-balanced-word growth includes Lipatov (1982), Tarannikov (2007 technical report), and Berstel's survey, DOI 10.1007/978-3-540-75414-5_2, section on balancedness. We do not claim a new general balanced-word enumeration theorem. The new contributions here are the explicit valuation-plus-modular individual-reconstruction certificate at arbitrary lengths, the resulting all-order improved adaptive lower bound, and the exact centered-kernel rank ceiling (a different algebraic property of a block code, not just balancedness). The original linear adaptive graph question is already verified; the plain-path linear versus near-linear gap remains unresolved.
