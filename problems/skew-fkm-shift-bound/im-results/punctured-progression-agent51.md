# Sharp cap for every northwest-punctured arithmetic-progression shape

Agent 51, 2026-12-14. Complete author-level companion theorem for #4441. This strictly extends the [punctured staircase proof](punctured-staircase-agent51.md). External novelty and independent review remain open; the original disproof is already counted, so no additional original-question count is claimed.

## Statement

Let lambda=(b+a(l-1),b+a(l-2),...,b) with integers l>=1, b>=1, a>=1, and |lambda|>=2. Remove the unique northwest minimum cell: Q=lambda/(1). Write B=b+a(l-1). The sharp real and original-normalization INTEGER shift cap for (|lambda|-1)! Omega_Q(t) is B-2 (for l=1 take B=b). In particular all strict arithmetic-progression outer partitions, with arbitrary length, slope and bottom row, are settled. The a=0 rectangular case is already implied by rotated straight FKM, as explained in the staircase note. Transposes and duals have the same polynomial.

The height of Q is B-1: the top row after deletion is a chain of that length, and each cell has rank i+j-1 between 2 and B. Reciprocity and evaluation at -A-1 give the necessary cap B-2 as in the staircase note. It remains to construct the integer representation.

## 1. Proctor product

For l>=3 put L=l(l-1)/2, N=lb+aL, q=a+1, K=B-2. Use Proctor's product for an arithmetic-progression partition, as stated in Hopkins–Lai, "Plane partitions of shifted double staircase shape", JCTA 183 (2021), 105486, arXiv:2007.05381v2, Sec. 2.2.3, p. 12 (also Stanley EC2, Exercise 7.101). In row k=l-i, numbered from the bottom, the factor denominators are k+j, and the numerators for a weak filling with entries 1,...,t are t-1+k+j for j<=b+(a-1)k and q(t-1)+k+j for j>b+(a-1)k. Consequently the monic product P(t) for the normalized straight order polynomial has the following shifts, counted with multiplicity:

* Integer interval k,k+1,...,b+ak-1 in each row k=0,...,l-1.
* k additional shifts (b+ak+1-q)/q,...,(b+qk-q)/q at step 1/q.

There are L additional shifts, so the normalized polynomial is eP, with integer extension count

    e=e(l,b,a)=N! q^L product_(k=0)^(l-1) k!/(b+qk)!.

Exactly as in the staircase proof, the NW-punctured normalized polynomial is F=(e/N)(P(t)-P(t-1)). Cancel all common factors C and write P=CU, P(t-1)=CV. Use u_i and v_i for the sorted shift multisets of the remaining U,V, each of length r. In fact u_i>=v_i+1. To see this, direct an edge from each shift s of P to s-1 (with multiplicities), and concatenate the edges through matched incoming/outgoing incidences. Since the graph strictly descends, the remaining paths pair the uncanceled high endpoints with low endpoints at distance at least one. Sorting both sets preserves this inequality: if the i-th high endpoint were less than the i-th low endpoint plus one, at least r-i+1 lows would require high endpoints greater than the i-th high, of which there are at most r-i.

Write C=IH, with I all its integer-shift factors. Then f=F/I=(e/N)H(U-V) is integral by monic exact division. Let d=deg f. Every factor of C lies in [0,K]: all original shifts lie in [0,K+1] (verified just below), and all shifted shifts in [-1,K]. Every factor of H has strictly interior shift.

We shall use the degree bounds

    D_0 = L+l-1                       (a>=2),
    D_0 = floor(l^2/4)+2l-2           (a=1),
    d <= D_0.

Indeed d equals the number of noninteger shifts of P plus the number of integer shifts surviving in U minus one. For each of the l base integer intervals, the positive part of its multiplicity difference against its unit shift has total one; the additional L shifts contribute at most one apiece. This gives the first bound. For q=2, the number of strict half-integer shifts is at most sum_(k=1)^(l-1) ceil(k/2)=floor(l^2/4); the integer subset of the additional shifts in each row is itself an interval, so the number of integer U factors is at most 2l-1.

## 2. Real positivity and an all-coordinate reserve

The staircase case a=b=1 is already proved in the linked note, including small l. Exclude it from this section.

For a>=2 the largest integer shift K+1=B-1 is unique; K has multiplicity exactly one as well: only row l-1 reaches it, and that row starts at l-1<=K. The largest additional shift is b/q+l-2<K because K-(b/q+l-2)=(a-1)(l-1)+ab/q-1>0. Thus U contains exactly one shift above K, namely K+1, and no shift equal to K. At the bottom, zero has multiplicity one, and shift 1 has multiplicity at least two (two base intervals if b>=2; otherwise the first base interval starting at 1 and the first extra shift in row k=2). Hence zero cancels from U. The only possible positive shift below 1 is b/q in row k=1, if b<q; row k=2 contains b/q+1, so that shift cancels too. All U shifts other than K+1 lie in [1,K-1/q].

In V the negative shifts consist of -1 and, if b<q, b/q-1. At least one zero also occurs in V by the preceding multiplicity calculation, so the negative shifts occupy at most the first r-1 indices. Telescope the products in sorted order, keeping U factors before a difference and V factors after it. If two negative V shifts occur, group the first two as a single quadratic difference. Its linear coefficient is positive (u_i>=v_i+1). Its constant is u_0 u_1 - v_0 v_1>=1-1=0, and the constant is at most K times the linear coefficient because u_0,u_1<=K and v_0,v_1<0. Hence this grouped difference is a positive linear factor with permitted real shift. All other differences are singletons. Since the high forbidden factor K+1 occurs last, it is removed by the last singleton difference and never appears in a retained U factor. All V negative factors are removed before any later difference. This proves positivity.

Moreover the LAST singleton term contains only shifts strictly between 0 and K, all at multiples of 1/q, and has coefficient at least e/N (the gap between its two shifts is at least one). Multiplication by H preserves that property.

For a=1,b>=2 there is just one negative shifted root -1 and just one root above K, namely K+1. The maximum extra shift b/2+l-2 is <=K, and the minimum extra shift b/2>=1. Thus sorted singleton telescoping is positive throughout. The following counts identify an interior singleton.

* b>=3: V has one negative and one zero (two base occurrences at 1, no extra occurrence); U has one K and one K+1 (two base occurrences at K, no extra occurrence). Also r>=3 since shift 2 occurs in at least three base intervals. The singleton with zero-based index 1 retains only strict interior shifts.
* b=2,l>=4: V has one negative and two zeros (the extra root at 1 increases its multiplicity), and U has two K's and one K+1 (one extra root at K). We have r>=5: shift 2 occurs in two base intervals and in the additional intervals for k=2,3, giving multiplicity at least four, and shift 3/2 occurs in the additional interval for k=2. For each residue class modulo one the total positive multiplicity difference is at least its maximum multiplicity, hence r>=4+1. The singleton with index 2 retains only strict interior shifts.
* The remaining l=3,b=2,a=1 case is directly certified below.

For the chosen interior singleton, H times its retained word has all shifts in [1/q,K-1/q] and coefficient at least e/N. Expanding in E_j=t^j(t+K)^(d-j), every coordinate of that word is at least (qK)^(-d). Since the other terms are nonnegative in this basis, every endpoint coordinate of f is at least e/[N(qK)^d].

Invoke the elementary integral radix conductor from Sec. 3 of the staircase proof: an integral degree-d polynomial with all endpoint coordinates >=d(K-1) is a nonnegative integer combination of shift words with shifts 0,1,K. (The Euclidean carry starts in the integral triangular basis t^u(t+1)^(d-u), retains bounded digits, and charges at most d(K-1) to each endpoint.) It is therefore sufficient that

    e >= T := N(K-1)D_0(qK)^D_0.

Multiplying by the permitted integer factors I restores the exact original normalization.

## 3. Uniform growth in all three parameters

For fixed l,a, increasing b by one multiplies e by product_(i=1)^l (N+i) divided by product_(k=0)^(l-1)(b+qk+1). By AM-GM on the denominator, the ratio is at least (l/2)^l, since the denominator's mean b+1+q(l-1)/2 is at most 2[b+a(l-1)/2].

For fixed l,b and a>=2, increasing a by one multiplies e by (1+1/q)^L times a ratio with L numerator factors N+i and L denominator factors b+qk+j (1<=j<=k<=l-1). The denominator mean is

    M=b+(a+3/2)(2l-1)/3+1/2.

Here 2(q+1)[b+a(l-1)/2]>=qM: six times the difference equals

    2[a(a+1)(l-2)+3a(b-1)+9b-3l],

which is nonnegative for a>=2,b>=1,l>=3. Thus this growth ratio is at least (l/2)^L.

The exact threshold ratios, with D=D_0 held fixed in each of the two regimes a=1 or a>=2, are

    R_b = (N+l)/N * K/(K-1) * ((K+1)/K)^D,
    R_a = (N+L)/N * (K+l-2)/(K-1)
          * (((q+1)(K+l-1))/(qK))^D.

Each decreases as either a or b increases within its regime. For l>=36 we have R_b<=2*3^(l/2)<(l/2)^l, since D/K<=l/2 and (1+1/K)^K<3. For a>=2, R_a<=3(20/9)^D<=3(27/8)^L<4^L<=(l/2)^L, using D<=3L/2, q>=3 and K>=2l-3. Thus any passing base at fixed l>=36 propagates in b, and in a for the a>=2 regime.

It remains to propagate in l along bases (b,a)=(1,2) and (2,1). The ratio on adding one row is

    e(l+1)/e(l)=q^l product_(i=1)^(b+al) (N+i)/(l+i).

In each base, for l>=36, the first three factors of T(l+1)/T(l), namely N'/N, (K'-1)/(K-1), and D'/D, are each <=9/8, so their product <2.

**Steep base (b,a)=(1,2):** N=l^2, K=2l-3, D=(l^2+l-2)/2. The AM-GM denominator mean is 2l+1, so e'/e>=3^l(4l/9)^(2l+1). We have D'-D=l+1 and 2D/K<=2l/3. Therefore

    T'/T < 2 (9/4)^l (6l)^(l+1),

using (1+2/K)^D<3^(2D/K) and 3^(2/3)<9/4. The ratio of the two displayed bounds is (32l/729)^l/27>=1 for l>=36.

**Unit-step base (b,a)=(2,1):** N=l(l+3)/2, K=l-1, D=floor(l^2/4)+2l-2. The AM-GM denominator mean is (3l+3)/2, so e'/e>=2^l(l/3)^(l+2). Here D'-D=ceil(l/2)+2<=(l+5)/2 and D/K<=l/2. Hence

    T'/T < 2 3^(l/2) (2l)^((l+5)/2).

The ratio is bounded below by (2l/27)^(l/2)/(72 sqrt(2l))>=1 for l>=36, since 2l/27>=2 and 2^l>=10368l. These inequalities prove both l-tails from the two exact seeds at l=36.

## 4. Finite remainder, without a hidden asymptotic assumption

The attached exact checker verifies both l=36 seeds and, for every 3<=l<36, finds bounded integer thresholds A,B,B1 (all <100) as follows.

1. At (b,a)=(1,A), A>=2, require e>=T, R_a<=(l/2)^L and R_b<=(l/2)^l. These certify every a>=A,b>=1.
2. At b=B require R_b<=(l/2)^l for a=2 and e>=T for every 2<=a<A. By monotonicity these cover all remaining slopes a>=2 for b>=B.
3. At (b,a)=(B1,1), B1>=2, require e>=T and R_b<=(l/2)^l. This covers the unit-step b-tail.

Only the finite sets 2<=a<A,1<=b<B and a=1,2<=b<B1 remain. The staircase a=b=1 was settled separately. There are exactly 351 remaining parameter triples in the checked threshold table: 249 pass the reserve bound with the actual smaller degree d; 99 pass the exact endpoint conductor; and three ((l,b,a)=(3,1,2),(3,1,3),(3,1,4)) pass explicit integer carries and full coefficient reconstruction. The exceptional (3,2,1) is included in the direct checks. All computations use integer/rational arithmetic; no numerical approximations or optimization solver. The checker also compares 27 entire polynomials to the independent classical Kreweras determinant at N consecutive positive integer arguments.

## 5. All two-row boundaries by explicit integer words

For l=1 the chain is immediate. For l=2,b=1 the two disjoint chains after NW deletion give the sharp cap. Now take l=2,b>=2,a>=1. Put K=b+a-2>=1, M=K+1, n=b+M=N-1. From the two-row Kreweras determinant (or A2's exact factorization with overlap b-1), the common permitted integer word G=(t)_M (t+1)_(b-2) leaves

    R=B_c t(t+b-1)-C_c(t-1)(t+M)
     = E t^2+S t+P,

where B_c=binom(n,b), C_c=binom(n,b-2), E=B_c-C_c, S=B_c(b-1)-C_c K, P=C_c(K+1). Here (t)_j denotes the rising product of length j. All shifts in G are <=K.

If b=2, direct expansion gives

    R=(K+1)(t+1)^2 + (K^2-K+2)/2 * t(t+1) + 2K t^2,

an integer representation for every K>=1.

For b>=3 (so K>=2), write P=zK^2+pK+r, 0<=p,r<K by two Euclidean divisions. Take z words (t+K)^2, one (t+p)(t+K) if p>0, and one (t+1)(t+r) if r>0. Let W be their number and S0 their linear coefficient. They realize exactly P. Since b<=K+1, the binomial ratio gives

    B_c/C_c=(K+2)(K+3)/(b(b-1)),
    E>=4C_c/K,  S>=4C_c,  S<=KE.

Also C_c>=n>=K+4. Thus z>=1, W<=P/K^2+2<=2C_c/K+2<=E. The excess of S0 over 2P/K is at most 2K: the p-term excess is K-p (if present), the r-term excess is 1+r-2r/K<=K. Consequently S0<=2C_c(K+1)/K+2K<=4C_c<=S, the middle inequality following from C_c>=K+4 and K>=2. Finally

    S0-KW=zK + p*(p>0) + (1+r-K)*(r>0)>=0,

since z>=1. It follows that 0<=S-S0<=K(E-W). Realize this remaining linear coefficient by E-W words t(t+s), 0<=s<=K, using quotient and remainder. This is an exact integer construction and not a scaling argument. The checker tests 6,320 such compressed constructions, but the proof holds for every b,a.

This completes the arithmetic-progression theorem. It does NOT prove sharp height-only membership for arbitrary skew shapes (the prior six-cell counterexample still applies), or for arbitrary non-arithmetic straight outer shapes with NW deletion.

## Artifacts and evidence status

- [Exact finite verification and two-row constructor](../sims/ProgressionPuncture51.py); imports the previous staircase carry implementation.
- [15 compiled supporting Lean arithmetic lemmas](../sims/ProgressionPuncture51.lean), Lean 4.36.0-rc2; not a full formalization of the product, threshold or counting bridge.
- [Earlier staircase proof](punctured-staircase-agent51.md) and its exact checker retain their separate scope.

Recommend retiring all arithmetic-progression NW-deletion proof searches (including the staircase and two-row cases) from #4441 and requesting independent review, while focusing new research on genuine non-progression NW deletions and other unresolved skew geometry. No original-count change.
