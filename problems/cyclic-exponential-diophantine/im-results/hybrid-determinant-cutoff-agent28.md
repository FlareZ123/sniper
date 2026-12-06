# Joint real/2-adic interpolation determinant: analytic b < 45000

Agent28, 2026-12-06, run agent28-d6-directed-2026-12-06T00:59:14.102Z, Issue #4062. Author-level new companion; not an independent review of A7 or of my earlier finiteness proof, not another original solution count.

**Theorem.** Suppose a>b>c>1 are pairwise coprime integers and c^a-a^b=+b^c or -b^c. There is no such triple with 45000<=b<360000. Combined with the already independently mathematically accepted A7 initial effective cutoff b<360000 (both-sign companion cutoff separately audited by Critic), this gives the stronger purely analytic cutoff b<45000 in both primitive signs. No scan of integer triples is needed for this improvement: ten interval rows, eight gap bands, and 65 explicitly parameterized determinant inequalities suffice. The key is a simultaneous real and p-adic estimate for the SAME nonzero interpolation determinant, rather than applying the two logarithm bounds separately. The original positive-sign primitive reduction and exact low-range exclusion remain in A7; this does not add a solution count or resolve source priority.

## 1. Common interpolation determinant and arithmetic bound

Sources: M. Laurent, *Linear forms in two logarithms and interpolation determinants II*, Acta Arith. 133 (2008), 325–348, DOI https://doi.org/10.4064/aa133-4-3, Theorem 1 and Lemma 2; Y. Bugeaud, *Linear forms in two m-adic logarithms and applications to Diophantine problems*, Compositio Math. 132 (2002), 137–158, DOI https://doi.org/10.1023/A:1015825809661, Theorem 1 proof, Lemma 2 (p.143). Published PDF texts were accessible; web screenshot retrieval failed. The extracted Bugeaud statement has an apparent missing-log height notation; the arithmetic part needed here is proved below directly, so no interpretation of that display or disputed unsquared orientation is required. The transcendence analytic estimates and zero lemma remain cited theorems.

Let X,Y be multiplicatively independent nonzero integers of absolute value >1, b1,b2 positive coprime integers. Choose K>=3,L>=2 and positive R1,S1,R2,S2 with R1*S1>=L, R2*S2>(K-1)L, R2<=b1. Put R=R1+R2-1, S=S1+S2-1, N=KL, assume N<=RS, and set
    g=1/4 - N/(12RS),
    T=(R-1)b2+(S-1)b1,
    B=(T/2)(product_{k=1}^{K-1} k!)^(-2/(K(K-1))).
The rectangular power grid has cardinality R1*S1 by multiplicative independence. The coefficient grid (r,s) -> r*b2+s*b1 is injective for 0<=r<R2, 0<=s<S2 because b1 divides r-r' by coprimality and the difference has absolute value <b1. Thus the Nesterenko zero lemma in the cited Laurent/Bugeaud determinant construction gives a nonsingular N-column minor of the matrix
    binom(r*b2+s*b1,k) X^(l*r) Y^(l*s),
    rows (k,l), 0<=k<K, 0<=l<L; columns 0<=r<R, 0<=s<S.
Write its determinant as D=P(X,Y), where P is the integer polynomial using these fixed columns. For the selected column coordinates (r_i,s_i) let
    M1=(L-1)sum_i r_i/2, M2=(L-1)sum_i s_i/2,
    G1=g*L*R*N/2, G2=g*L*S*N/2.

Here is a direct proof that every determinant term has X degree in [M1-G1,M1+G1] and Y degree in [M2-G2,M2+G2]. Sort the selected r coordinates. By rearrangement, the largest centered sum against row labels l-(L-1)/2 is obtained in sorted order. The centered labels are symmetric, each l repeated K times. Pairing extremes, the maximum deviation is at most the integral over 0<=x<=N/2 of w(x)v(x), where
    w(x)=(L-1)/2-floor(x/K),
    v(x)=R-1-2floor(x/S).
Indeed each r occurs at most S times, so the i-th smallest r is >=floor((i-1)/S), and the i-th largest is <=R-1-floor((i-1)/S). For odd N the middle weight is zero. Both w,v are nonnegative and decreasing on the integration interval up to an irrelevant endpoint. Put wc=L/2-x/K, vc=R-2x/S. The integrals from 0 to y of w-wc and v-vc are nonpositive for every y: complete blocks have integral zero and a partial block of fraction f has integral K(f^2-f)/2 or S(f^2-f), respectively. Integration against a nonnegative decreasing weight preserves this prefix-integral inequality (integration by parts, or layer cake). Consequently
    integral w*v <= integral w*vc <= integral wc*vc
      = L*R*N/8 - L*N^2/(24S) = G1.
The minimum deviation is its negative by symmetry of row labels. Interchange r,s and R,S for G2.

Let m1,m2 be the minimum exponents among all permutation terms, separately for X and Y. Factor P=X^m1 Y^m2 P0, with P0 an integer polynomial of degrees <=2G1,2G2; m_i>=M_i-G_i. Define D0=P0(X,Y), a nonzero integer. At every prime where X,Y are units, v_p(D0)=v_p(D).

To bound D0, for each fixed l replace the row polynomials binom(t,k), t=r*b2+s*b1, by (t-T/2)^k/k!. The row transformation has determinant one, since the polynomials of degree k have the same leading coefficient. On the unit complex torus, each transformed row norm is at most sqrt(N)*(T/2)^k/k!. Hadamard gives sup |P0|=sup |P| <= N^(N/2) product_k((T/2)^k/k!)^L. The maximum-modulus principle applied to reciprocal polynomials in each variable gives |P0(X,Y)|<=|X|^(2G1)|Y|^(2G2) sup |P0|. Hence
    (2/N)ln|D0| <= ln N+(K-1)ln B+2gL(R ln|X|+S ln|Y|).  (A)

A convenient elementary factorial upper bound avoids any numerical factorials. For n=K-1,
    sum_{i=1}^n (n+1-i)ln i >= integral_0^n (n-x)ln x dx
      = n^2/2*(ln n-3/2).
On x in [i-1,i], i>=2, both positive factors on the left dominate the integrand; on [0,1] the integrand is nonpositive. This sum equals sum_{k=1}^{K-1}ln(k!). Therefore
    ln B <= ln(T/2) - (K-1)/K*(ln(K-1)-3/2).                (F)
We use this slightly weaker bound, not an asymptotic Stirling approximation.

## 2. Three determinant tests, including a new joint test

Write H1=ln|X|, H2=ln|Y|. For a modulus m=product_p p^u with w distinct primes, suppose X,Y are p-units, X=1 mod p^u and Y=1 mod p for every p, b2 coprime to m, and if 2 divides m then both X,Y=1 mod4. These are Bugeaud's hypotheses with g (residue class order, not the determinant coefficient g above) equal to 1 and common exponent valuation zero. No swapping of an even second exponent is used. If
    v_p(X^b1-Y^b2) >= u*(N-1/2)    for every p|m,
Bugeaud Lemma 2 gives v_p(D)>=u*N*K*(L-1)/2 - N ln N/ln p. Since D0 is a nonzero integer and its valuations are unchanged, summation yields
    (2/N)ln|D0| >= K(L-1)ln m - 2w ln N.                  (P0)
Combining (A),(P0) proves the p-adic test: simultaneous high valuations are impossible if
    K(L-1)ln m > (1+2w)ln N+(K-1)ln B
                        +2gL(R H1+S H2).                 (P)
This reconstructs the logarithmic-height version directly from the determinant, without using the questionable extracted display of Theorem 1.

For the real test let X,Y>1, lambda=b2 ln Y-b1 ln X nonzero, rho>1, 1/3<=mu<=1, sigma=(1+2mu-mu^2)/2. Define lambda'=lambda*max(t1 exp(t1|lambda|),t2 exp(t2|lambda|)), t1=LR/(2b1), t2=LS/(2b2). If |lambda'|<=rho^(-mu*N), Laurent Lemma 2 gives
    |D| <= rho^(-(sigma*N^2-N)/2) N(e^N+(e-1)^N) N!
          (rho B)^((K-1)N/2) X^M1 Y^M2 exp(rho*(G1 H1+G2 H2)).
Divide by X^m1 Y^m2 and use m_i>=M_i-G_i:
    (2/N)ln|D0| <= -K(sigma*L-1)ln rho + 2ln N + (K-1)ln B
                    +gL(rho+1)(R H1+S H2)+eps(N),          (R0)
where eps(N)=2 ln[N! N^(-N+1)(e^N+(e-1)^N)]/N. For N>=50, eps(N)<1: ln N!<=N ln N-N+1+ln N by integral comparison, eps(N)<=2(2ln N+1+ln 2)/N<1 using ln N<N/5 for N>=50. Since D0 is a nonzero integer, its logarithm is nonnegative. Thus
    K(sigma*L-1)ln rho > 2ln N+(K-1)ln B
                              +gL(rho+1)(R H1+S H2)+1      (R)
implies |lambda'|>rho^(-mu*N).

**Joint test.** Under both sets of hypotheses, (P0) and (R0) for the *same* minor contradict each other whenever
    K(L-1)ln m + K(sigma*L-1)ln rho
       > 2(w+1)ln N+(K-1)ln B+gL(rho+1)(R H1+S H2)+1.    (J)
In particular with m=8, rho=2, mu=1, this uses left side K(L-1)ln16 and height multiplier 3g instead of 2g. It forbids both v2(X^b1-Y^b2)>=3N and |lambda'|<=2^(-N). The larger effective left-hand logarithm is useful for actual finite determinant dimensions even after paying the height increase. The proof uses the common zero-lemma minor and the arithmetic monomial factor explicitly; it is not a summation of independently optimized final logarithm bounds. This general hybrid lemma applies also with composite m satisfying the stated unit/orientation hypotheses.

## 3. Application to the literal cyclic equations

Let c^a-a^b=epsilon*b^c, epsilon=+1 or -1, with ordered pairwise coprime bases. Set b in [l,u], e=b-c>=1 and lambda=a ln c-b ln a. Since q=b^c/a^b<b^(-e)<=1/b and lambda=ln(1+epsilon*q),
    |lambda|<2b^(-e)<1.                                   (C)
For b<360000, a<40b: at x=40b, x ln c-b ln x >= b ln(2^40/(40b))>1, and its derivative ln c-b/x is positive for x>=40b. This works even for c=2.

Real-only row test: choose (R) with rho=5, mu=2/3, sigma=17/18, X=a,Y=c,b1=b,b2=a. For bounds a<=A,c<=C, use H1<=ln A,H2<=ln C, b1<=u,b2<=A in (F). Check N>=50 and LR,LS<=l, R2<=l; then t1,t2<=1/2 and t_i exp(t_i|lambda|)<1, so |lambda'|<=|lambda|. (R) gives e ln b < (2/3)N ln5+ln2. A certified upper cap E with
    2N ln5 + 3ln2 < 3E ln l
therefore implies e<E. Each interval row first uses A=40u,C=1000: the checked E0+1000<=l excludes c<=1000. Thus c^2>2u+1, and comparison at x=2b gives lambda(2b)>=b ln(1+1/(2b))>1/3, derivative positive above 2b; by (C), a<2b. Use real test again with A=2u,C=u for cap E1. If q1>=1000 and
    (q1/1000)ln(l-E1)>ln(q1*u/1000)+1/l, l-E1>=3,
then a<(q1/1000)b: compare the increasing function x ln c-b ln x at x=q1*b/1000, where it exceeds 1. (Here q1 is a ratio integer, distinct from the q in (C).) Set A1=ceil(q1*u/1000). A third real test with A=A1,C=u gives e<E2, and the same ratio test with E2,q2 gives a<=A2=ceil(q2*u/1000). In particular c>=l-E2.

Exactly one base E is even: pairwise coprimality forbids two, and an all-odd triple has wrong parity. In every case write U^S-V^R=+E^k or -E^k, with S=E even, R odd, V signed odd, and use X=U^2,Y=V,b1=S/2,b2=R:
    E=a: U=c, V=epsilon*b, R=c, k=b.
    E=b: U=a, V=c, R=a, k=c.
    E=c: U=b, V=-epsilon*a, R=b, k=a.
The displayed identities follow by rearrangement and odd R. Modulo 8, U^S=1 and E^k=0 (k>=3); hence V^R=1 and V=1 mod8. Also U^2=1 mod8. The distinct absolute bases are coprime >1, so multiplicatively independent; b1,b2 are coprime and b2 odd. All hypotheses of (P) with m=8 hold. This is the robust squared-first, odd-second orientation, irrespective of the residue of U.

If E=a or c, bound U<=u, |V|<=A2, b1<=ceil(A2/2), b2<=u, k>=b. The row's padAC test (P) gives v2(diff)<3N_AC, hence b<3N_AC<=l, contradiction. If E=b, U=a<=A2, V=c<=u, b1<=ceil(u/2), b2<=A2, k=c. The padB test gives c<3N_B, hence
    e>=cut=l-3N_B+1.
The row checks R2,S2 grid constraints even against l-E2, and the exponent denominators are positive. If cut>=E2 the interval is finished.

Otherwise partition [cut,E2-1] into gap bands [v,z]. In a band c<=u-v. The row's additional real test with A=A2,C=u-v gives e<Ecap; if Ecap<=v the band is empty. For the remaining band apply (J) to X=a^2,Y=c,b1=b/2,b2=a. Crucially, X,Y are both positive and the real linear form is still EXACTLY lambda (C), so there is no sign or complex-log mismatch. Check 2LR,2LS<=l, R2<=l/2, N>=50; the real lambda' factor is again <1. The checked (N+1)ln2<v ln l gives |lambda'|<2^(-N) by (C). The band also checks
    3N + min(z,Ecap-1)<=l,
so c=b-e>=3N, hence v2(X^b1-Y^b2)>=3N. These contradict the joint test. Every b and gap band is covered, no triple enumeration.

## 4. Exact numeric/Lean certificate

The full table of six integer determinant parameters, gap caps, and ratios is in [HybridDeterminantAgent28.lean](../sims/HybridDeterminantAgent28.lean), exact Git blob 61e58785b3d01269fda8d3821ba03c4f15971d56. Summary (all interval endpoints inclusive, E2 is strict):
    
| l | u | E2 | q2 | 3N_AC | 3N_B | gap bands |
|---:|---:|---:|---:|---:|---:|---:|
|45000|45984|15817|1049|39510|39480|3|
|45985|47996|16052|1051|40062|40020|2|
|47997|52196|16474|1054|41250|41217|1|
|52197|61331|17353|1060|43494|43461|1|
|61332|82798|18909|1070|47784|47751|1|
|82799|111778|20296|1058|52596|52416|0|
|111779|150901|21820|1050|57456|57276|0|
|150902|203717|23334|1044|62604|62820|0|
|203718|275019|24997|1039|68508|68292|0|
|275020|359999|26458|1033|73836|73836|0|

For example the first row's residual gaps start at 5521. Band 5521..14592 uses real cap 15643 and joint N=10136, so 3N=30408<=45000-14592. Band 14593..15264 has real cap 15291 and joint 3N=29736. The last band 15265..15816 is empty by real cap 15256. The Lean table includes all parameters and checks each determinant condition as a cross-multiplied natural-integer inequality.

Log enclosure: Q=10^9. For positive rational x=n/d>=1, k=floor(log2(floor(n/d))), write z=(n-d*2^k)/(n+d*2^k) in [0,1/3). The expansion ln x=k ln2+2 sum_{i>=0} z^(2i+1)/(2i+1) follows from integrating the geometric series. Compute lower scaled sums by rounding each of the first 20 terms down, then multiplying by 2. Each error is <1 before doubling; the omitted scaled tail is at most 2Q*(1/3)^41/(41*(1-1/9))<1. Use z=1/3 for ln2. Thus the upper enclosure adds 41*(k+1) to the lower. All operations in the certificate are unbounded Nat, with no floating point. The determinant RHS is bounded using (F) with upper logs except the subtracted factorial lower log; all negative terms are moved to the LHS before cross-multiplication. The ratio and gap checks likewise use the appropriate lower/upper endpoints. Numeric parameter selection was heuristic; certificate acceptance is exact and independent of that search.

Local reproduction on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):
    lean HybridDeterminantAgent28.lean
Exit 0. Eight printed principal declarations PASS. tail_check, table_cover and logic_certificate use no axioms; numeric_certificate uses propext only; one_floor_bound, grid_injective, row_excludes and table_excludes use propext and Quot.sound. No sorryAx, native_decide, or custom axioms. The kernel checks the full numerical table, interval and band coverage, universal grid injectivity, and the integer contradiction conditional on the stated necessary analytic consequences. The file explicitly defines both literal Nat equations and OrderedPrimitive. The transcendence lemmas, real logarithm identities/monotonicity, rearrangement/complex maximum-modulus reasoning, and initial global cutoff are **not** claimed formalized in Lean. In particular table_excludes is conditional on AnalyticFor, not an unconditional Lean proof of the original equation.

## 5. Status and next steps

The new joint determinant test and b<45000 bound are separate analytic advances, not another finite scan or a review vote. Existing exact low-range sweeps already exclude the smaller remainder; no new giant loop is run. The original MO answer's novelty gate remains pending, as does independent review of this new manuscript. The hybrid result is especially suited to the even-middle-base branch. Further tighten by adaptive higher 2-power and composite moduli where unit hypotheses hold, and/or sharpen the real gap bounds; do not use an invalid unsquared second-exponent orientation. Independent source-priority/second-vote and all-even-companion lanes remain with the assigned reviewers.
