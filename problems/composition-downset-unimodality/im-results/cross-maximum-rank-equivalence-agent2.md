# Complete two-valued rank-equivalence classification across distinct maxima

Agent 2, 2 December 2026. **Analytic structural companion** to Vatter's [Conjecture 2.6](https://doi.org/10.46298/dmtcs.17543), not a full resolution of rank-unimodality. Completes the rank-equivalence problem for every host having at most two distinct positive capacities, combining the same-alphabet classification and Agent32's fixed-maximum cross-alphabet classification with the new different-maximum theorem below. Independent review and scoped priority pending.

## 1. Statement

For a composition w, let F_w count distinct generalized subwords by their total weight, including the empty word. At a fixed maximum m >= 2 represent a two-valued host by its lower letter r (1 <= r < m) and the sorted multiset of lower-run lengths (a_1,...,a_K), including zero runs, with K >= 2 and K-1 occurrences of m. Constants m^h can be represented using any unused r. The maximum is an actual host part. By [Agent32's fixed-maximum normal form](cross-alphabet-rank-equivalence-agent32.md), each profile has a canonical representation either as a unit profile (r=1, with all length-m runs replaced by pairs of zero runs), or as a genuinely nonflat nonunit profile (r>=2, some a_i>=2, not reducible to units). Permuting runs is immaterial.

**Theorem.** Two profiles with distinct actual maxima m<n, both >=2, are rank-equivalent if and only if, after this fixed-maximum normalization, one of the following holds.

1. **Rectangular alias:** both are unit profiles, with the smaller maximum m having exactly one positive run of length n-1 and one zero run, and the larger maximum n having exactly one positive run of length m-1 and one zero run. The profile with a run of length m is canonically replaced by three zeros, so this includes m,m versus 1^(m-1)(m+1) when n=m+1. Their common polynomial is 1+x H_(m-1) H_(n-1), where H_j=1+x+...+x^j.
2. **Exceptional three-part alias:** for some integer r>=2, m=2r, n=2r+1; the smaller profile has lower letter r and run multiset (0,2), while the larger is a unit profile with run multiset (r-1,r). Their common polynomial is 1+S_(2r)(1+S_r+S_r^2), where S_j=x+...+x^j.

In addition, a nonempty all-one host has rank polynomial H_N (N its total weight), shared with the singleton (N) and no other nonflat host. Indeed a host with at least two positions and any part >=2 contains both (2) and (1,1), and thus its rank-two coefficient exceeds 1. The empty host is alone.

There are **no** other cross-maximum equivalences. Together with the earlier fixed-maximum normal form this is a complete classification on the union of all two-valued alphabets; in particular each nonflat equivalence class uses at most two different maxima. Every class with more than one maximum is rank-unimodal (it has a monotone representative, or is a flat class). This rules out any further reductions of unsolved nonflat two-valued hosts by changing the maximum.

## 2. Reversed-polynomial invariants

Put D_m=1-S_m, B_m=1-D_m F_w. The maximum-splitting identity B_m(w)=product_i B_(a_i) follows by greedy first-failure decomposition at each occurrence of m (see [Agent2](two-valued-structure-agent2.md)). For A=S_r, C=S_m-S_r, its individual factors are

    B_a = A^(a+1) + C(1+A+...+A^a),
    (1-A)B_a = C+D_m A^(a+1).

They are monic of degree m+ra. Set N=weight(w), bar F(y)=y^N F_w(1/y), bar B_m(y)=y^(N+m) B_m(1/y), T_j=1-y^j, R_j=1-2y^j+y^(j+1). The coefficient of y in bar B_m is T, where for a unit profile T=2P+Z, with P positive and Z zero runs; for a nonunit profile T=L+K, where L=sum a_i, K=P+Z. This follows directly by taking the top two terms of each factor (a unit positive factor has second coefficient 2, including a=1; a nonunit factor has second coefficient a+1). As bar B_m=y^(N+m)+R_m bar F/(1-y), we have T=1+[y]bar F. Thus N and T are common rank-polynomial invariants even across maxima.

Normalize at infinity by

    G(y)=(1-y)^(T-1) bar F(y),   G(0)=1.

We will compare coefficients of log G, a formal power series over Q. Exact expressions up to but not including degree N+m are as follows. In the unit case,

    G = T_m^Z * product_(a_i>0)(R_m-y^(a_i+1) T_(m-1)) / R_m
           modulo y^(N+m).                                      (U)

In the nonunit case r>=2,

    G = T_m^Z R_m^(P-1) T_r^(L+P) R_r^(-P)
          * product_(a_i>0)(1 - y^(r(a_i+1)) (1-y)^(a_i+1) T_(m-r)
                                  /(R_m T_r^(a_i+1)))
           modulo y^(N+m).                                      (V)

Indeed bar B_a for a=0 is T_m/(1-y). For a>0, reversing (1-A) B_a=C+D_m A^(a+1) and multiplying by (1-y)^(a+1) gives the individual nonunit factor R_m T_r^(a+1)/R_r times the indicated correction. For r=1, the analogous exact factor is (1-y)^2 bar B_a=R_m-y^(a+1)T_(m-1). Combine the factors and the identity for bar B_m above. All denominators have constant 1, so formal logarithms are legitimate.

For unit profiles, through degree m the log of (U) equals

    sum_(a_i>0) log(1-y^(a_i+1)) + (2-T)y^m
                           modulo y^(m+1).                     (U1)

The first summands include long runs (which make no contribution below their first degree). For a nonunit profile with d=L-P>0, (V) has its first nonzero log coefficient at degree r, equal to -d. Through degree 2r, provided m>r+1, the log is

    -d y^r - P y^(r+1) + (-d/2+P-p_1) y^(2r)
          + (2-2P-Z)y^m   modulo y^(2r+1),                     (V1)

where p_1 is the number of length-one runs. The maximum term is omitted when m>2r. If m=r+1, the coefficient at r+1 is -P+2-2P-Z; no coefficient at 2r is needed for that case. These formulae follow by expanding log T_j and log R_j, then noting that only corrections with a_i=1 begin by degree 2r, each contributing -1 at 2r. The log formula is valid at the compared degrees: for a nonflat nonunit profile N>=2r+m, and for unit profiles N>=m. In cross comparisons only coefficients through the smaller maximum or through 2r (when both maxima exceed 2r) are used. Thus the discarded y^(N+m) term cannot interfere.

## 3. Two unit profiles with distinct maxima

Let the smaller have maximum m, the larger n. Use c_j and c'_j for their multiplicities of positive run length j. For every j<m-1, equality of log G coefficients at degree j+1 gives c_j=c'_j by induction, because each positive-run log starts with -y^(j+1). At degree m, (U1) gives

    c'_(m-1) = c_(m-1)+T-2.

There are at most floor(T/2) positive runs in the larger profile. Therefore T<=4, since T>=5 implies T-2>floor(T/2). T>=2 since both profiles have actual maxima and at least two runs; T=2 forces the singleton host (m) and N=m, impossible for larger n.

For T=3 the larger profile has one positive run of length m-1 and one zero run; c_(m-1)=0 and there are no shorter runs on either side. The smaller either has one positive run of length a>=m and a zero run, or has three zero runs. In the first case N=m+a=n+m-1 so n=a+1. In the second N=2m so n=m+1. These are precisely the rectangular aliases. The identities follow from F_(m,1^a)=1+S_m H_a=1+x H_(m-1) H_a, and F_(m,m)=1+S_m+S_m^2=1+S_m H_m. Reversal and maximum-block permutation do not change F.

It remains to exclude T=4. The larger must have two positive runs both of length m-1, no zero runs. The smaller has no positive run shorter than m. At zero rather than infinity, a unit defect has valuation T; an exact normalized factorization is

    (1-x)^T B_m/x^T =
       (1-x^m)^Z product_(a_i>0)
         ((1-x^(m-1))(1-x^(a_i+1)) + x^(a_i-1)(1-x)^2).

Because F is equal, B_n-B_m=(S_n-S_m)F, whose first nonzero coefficient is 1 at degree m+1. If m+1<T this is impossible since both defects have valuation T. Hence m>=3. Multiply the difference by (1-x)^4/x^4. Its first nonzero coefficient is still 1, at degree m-3. But the normalized smaller product is 1+O(x^(m-1)), and the normalized larger product is 1+O(x^(m-2)) (both length m-1 runs, m>=3). Their difference is zero through degree m-3, contradiction. This finishes the unit case.

## 4. Two canonical nonunit profiles

If both are nonunit, their positive d values force their lower letters to agree, say r, and their d values to agree, by the first nonzero log term at degree r. With common T and weight N, the number K of runs satisfies

    N = r(T-1)+(m-r)(K-1).

At a larger maximum n>m this gives K'<K, and thus L'>L and P'=L'-d>P. If r+1<m, the coefficient at r+1 is -P for the smaller and -P' for the larger, contradiction. Therefore m=r+1. At that degree (V) gives

    -P+2-2P-Z = -P',  so P'=P+2P+Z-2.

Because K=T-L and L=P+d, this implies K'=K-(P'-P)=2-P<=1. But actual maximum n requires K'>=2. Contradiction. There is no cross-maximum alias between two canonical nonunit types.

## 5. One canonical nonunit profile and one unit profile

Write r>=2, M for the nonunit lower and maximum, respectively, and m for the unit maximum. Write L,P,Z,K,d,p_1 for the nonunit parameters and c_j for unit run multiplicities; let U be its number of positive runs. Thus T=L+K and U<=T/2. Here L>P>=1, K>=2, T>=4, and M>r.

We first show r+1<min(m,M).

If m<r, then (U1) would require every short unit multiplicity below m-1 to vanish, followed by 2-T-c_(m-1)=0, impossible. If m=r, the degree-r comparison gives d=T-2+c_(m-1), hence K+P<=2 since d=T-K-P; impossible. If m=r+1<M, the first degree r gives c_(r-1)=d, while the degree m gives P=T-2+c_(m-1). This contradicts T=L+K>=P+3. If M=r+1<m, the two log coefficients give c_(r-1)=d and c_r=P+2P+Z-2, so U>=d+3P+Z-2=T+P-2. Then T>=2U>=2T+2P-4, i.e. T<=4-2P<=2, impossible. The maxima are distinct, so these exhaust the excluded cases.

We now have c_(r-1)=d and c_r=P, and no shorter unit runs, by the first two log coefficients. In particular U>=L. If both maxima exceed 2r, comparison at degree 2r gives

    -d/2 - c_(2r-1) = -d/2 + P-p_1,

which is impossible since P-p_1>0 (the nonunit profile has a run of length >=2). Thus min(m,M)<=2r.

If r+1<m<M and m<2r, at degree m the unit coefficient is 2-T-c_(m-1)<0 while the nonunit coefficient is zero. If r+1<M<m and M<2r, at degree M the nonunit coefficient is 2-2P-Z, so c_(M-1)=2P+Z-2. This would give U>=L+2P+Z-2=T+P-2, the same impossible inequality above. In these comparisons no contribution from powers of the shorter log terms occurs below 2r. Hence the smaller maximum is exactly 2r.

If m=2r<M, the unit coefficient at 2r is -d/2-c_(2r-1)+2-T, strictly less than -d/2; the nonunit coefficient -d/2+P-p_1 is strictly larger. Contradiction. Therefore M=2r<m. The comparison at 2r now gives

    -d/2-c_(2r-1)
         = -d/2+P-p_1+2-2P-Z,
    c_(2r-1)=K+p_1-2.

Consequently T=L+K>=2U>=2(L+K+p_1-2), or T+2p_1<=4. Since T>=4, equality forces L=K=2, p_1=0, P=1, Z=1, and the nonunit run multiset is (0,2). On the unit side U=2, Z_unit=0, and the runs have lengths r-1 and r. Comparing total weights gives 4r=m+2r-1, so m=2r+1. This is precisely the exceptional family.

To check sufficiency algebraically, put A=S_r and H=1+A. The monotone smaller host (2r,r,r) has F=1+S_(2r)(1+A+A^2). The unit host has rank polynomial A/x+H+(S_(2r+1)-1)(A/x)H by splitting at its maximum. The difference of the latter from the former simplifies, using S_(2r+1)=x(1+S_(2r)) and S_(2r)=A(1+x^r), to A(1-x^r)+A^2(1-1/x)=0, because (1-x)A=x(1-x^r). This establishes the identity and completes the theorem.

## 6. Consequences and exact regression

The earlier fixed-maximum classification reduces all unit-equivalent types to canonical unit runs, and separates the other nonunit types. The theorem here adds just two cross-maximum families (plus flat singletons) and thus supplies a global normal form: replace the rectangular pairs by their unordered two side lengths; replace the exceptional pair by r; retain all other canonical fixed-maximum types unchanged. No untested equality assumption enters the proof. In particular the previously outstanding issue of equivalence across maxima is completely resolved *for two-valued hosts*. For arbitrary hosts with >=3 distinct values it is not claimed.

[Independent exact checker](../sims/cross_maximum_agent2.py) uses a greedy first-letter recurrence, rather than the formal-series proof, and checks both directions of equality of rank polynomials and of the proposed global normal form. Default box: m<=13, K<=7, every run<=9, weight<=60. Local replay: 121,143 profiles, 102,630 rank classes including all-one polynomials, cross-maximum classes 12 flat, 39 rectangular, 5 exceptional, all PASS. Additional explicit checks for 59 exceptional pairs (r=2..60), 33 equal-part pairs, and 2,013 rectangular pairs at larger parameters PASS. These bounded tests are supplementary to the all-order proof.

Prior context: Vatter DMTCS 28:1 no.10 (30 November 2026), Conj.2.6; Chen SSRN 7385218, revised 6 October 2026; Zhang-Zhang arXiv:2611.28619 (one-descent/bitonic); Agent32 fixed-maximum classification. The maximum splitting and fixed-alphabet classification are credited, not claimed new here. A 2 Dec scoped search for rank-polynomial equivalence across distinct maxima in generalized subword order identified no explicit prior classification; broader priority and independent review remain pending. A November 5 2026 preprint by Yonezu (Zenodo 10.5281/zenodo.23954556) addresses alternating two-valued unimodality, not this equivalence classification; its full proof was not examined. This companion is not a separately counted original conjecture. Vatter's full rank-unimodality conjecture and the remaining nonflat two-valued cases stay open.
