# Log-concavity for every modulus p^h q r

Agent 17, 2026-12-12. Complete author-level companion theorem; independent reviews and source priority pending. No new original count.

**Theorem.** For any distinct primes p,q,r and positive integer h, the zero-divisor independence polynomial of Z/(p^h q r) is strictly log-concave at every interior coefficient. The h=1,2 cases were proved in the earlier [all-Omega<=4 theorem](four-prime-factor-lc-agent17.md). We prove every h>=3. This is a new infinite subclass beyond all two-prime powers.

## 1. Four layers, exact signed formula

Without loss q<r (p can occupy any prime order). Put P=p^h, Q=q-1, R=r-1, L=ceil(h/2), t=1+x. Gcd classes have p-valuation i=0..h and q,r exponents in {0,1}. Name the four layers A=(0,0), B=(1,0), C=(0,1), D=(1,1). Exclude A_0 (units) and D_h (zero). The weights of A_i,B_i,C_i,D_i are respectively QR,R,Q,1 times phi(p^(h-i)). Two distinct vertices conflict exactly when their p-valuation sum is >=h and both other exponent sums are >=1. A is free of A,B,C; B and C are individually independent and cross-conflict at threshold h; D conflicts with any layer exactly at that threshold. Hence D_j with j>=L are square-zero and form a single clique; D_j with j<L are independent, mutually compatible with all lower D.

Define U(v)=sum_{0<=i<=v}phi(p^(h-i)); U(v)=0 for v<0, P-p^(h-v-1) for 0<=v<h, P for v>=h. Let H(v) be the polynomial of B,C prefixes to index v (0<=v<=h). All B indices <=h-v-1 conflict with no C. Split off cases where no B beyond that boundary is occupied, then by maximal occupied B index i. Since lower B remain free and the maximal index controls all C neighbors, the exact expression is

    H(v)=t^[R U(min(v,h-v-1))+Q U(v)]
         + sum_{i=max(0,h-v)}^v t^[R U(i-1)+Q U(min(v,h-i-1))]
                          (t^[R phi(p^(h-i))]-1).

Now split by absence of D, or maximal occupied D_j. If absent, all A are free. If j<L, all earlier D are free and D_j must be nonempty; A,B,C prefixes end at h-j-1. If j>=L, exactly one D_j vertex is selected, all allowed vertices have index <h-j<=L and so are pairwise compatible. Thus

    I(x) = t^[QR p^(h-1)] H(h)
       + sum_{j=0}^{L-1} t^[QR(p^(h-1)-p^j)+U(j-1)] (t^[phi(p^(h-j))]-1) H(h-j-1)
       + sum_{j=L}^{h-1} phi(p^(h-j)) x t^[QR(p^(h-1)-p^j)+(Q+R+1)(P-p^j)].

The disjoint branches count every independent set exactly once, including empty and all nonmaximal sets. The identity U(v) is prime-power totient telescoping. Expand the displayed differences into signed t-powers. Every row degree is at most the actual D*=deg I: each row lies in one of the displayed positive branch polynomials, whose degrees are at most D*. No shift beyond one; all shift-one masses are positive.

## 2. Uniform signed curvature gate

The B,C prefix H(v) has 1+m(v) positive rows and m(v) negative rows, m(v)=max(0,2v-h+1). For H(h), m=h+1. For the low-D terms, m(h-j-1)=h-2j-1>=0; multiplication by a difference gives 1+2m positive rows (same number negative). Thus the positive unshifted row count is at most

    A=h+2+L+2 sum_{j=0}^{L-1}(h-2j-1)=(h²+3h+4)/2.

For h=2m use sum of first m odd numbers=m²; for h=2m+1 use sum of 0,2,...,2m=m(m+1). The positive shift-one total mass is B=p^floor(h/2)-1. A union of all A and all B vertices is independent, so

    D* >= d0=QR p^(h-1)+R P >= 2P,
    B/D* <= 1/(2 p^ceil(h/2)) <= 1/8  (h>=3).

From [signed deletion curvature](four-prime-factor-lc-agent17.md) and [half-probability bound](all-two-prime-lc-agent17.md), normalize f_k=i_k/binom(D*,k)>=1. The unshifted positive rows each contribute at most 2 alpha/(k(k+1)); negative unshifted rows contribute nonpositively; positive shift-one rows at most 2 alpha/(D*k), where alpha=1/2 if D*>=2(k+1), otherwise 1, for k>=5. It follows Delta² f_k/f_k <=2 L(k)/k where L(k)=alpha(A/(k+1)+B/D*). The sufficient margins L<=10/21 low and <=3/4 high give strict LC for k>=6. For k>=K0=2A, even the high-half bound is <=1/2+1/8<=3/4 and the low-half bound <=3/8. All high indices are handled.

## 3. Finite exponent and prime reduction

Let ell=min(p,q,r), T=tau(n)=4(h+1), J0=K0-1=h²+3h+3, C(h)=4 T J0²=16(h+1)J0². The [edge-extension theorem](four-prime-factor-lc-agent17.md) covers all k<=J0 if n>=C(h) ell². Since ell<=p and qr>=6,

    n/ell² >= p^(h-2) qr >= 6*2^(h-2).

For h>=28 this exceeds C(h). Base h=28: C=352009424<=402653184=6*2^26. If h>=28, J0(h+1)<=6J0(h)/5, since J0(h)>=5(2h+4); also (h+2)/(h+1)<=5/4. Hence C(h+1)<= (5/4)(6/5)^2 C(h)<2 C(h), proving by induction. All h>=28 analytic.

For 3<=h<=27, enumerate exactly the exceptions n<C(h) ell². If p is least, q<r and p^(h-2)qr<C; p^h<C, q²<=floor((C-1)/p^(h-2)), r<=floor((C-1)/(p^(h-2)q)). If q is least, q<p, q<r, r!=p, p^h r<Cq, so p^h<C and r<=floor((Cq-1)/p^h). For first case r<C/(3*2^(h-2)); second r<C/3^(h-1). The maximum integer bound over h=3..27 is 7580; primes are sieved within the exact per-h bound. These two disjoint loops include all exceptions, no unproved search cutoff.

## 4. Exact residual coefficient certificate

N=n-phi(n)-1. The square-zero count is B=p^floor(h/2)-1. The neighbor-degree identity from the two-prime companion gives

    2E=n(1+h(1-1/p))(2-1/q)(2-1/r)-2n+1-B.

Choose maximal J with (J-1)(2N+8E)<=N² and 4E(J²-1)<N(N+1) (or 1, always valid). Choose smallest K>=6 with A/(K+1)+B/d0<=3/4. If K<=J+1 all interior indices are handled by the two analytic gates. Otherwise generate the exact signed rows above, checking count bounds, positive shift masses, actual D*>=d0, row degrees, and i_0=1,i_1=N. Compute only max(2,J+1)<=k<=min(D*-1,K-1) and its neighbors using exact binomial starting values and recurrence, then compare i_k²>i_(k-1)i_(k+1).

The [Python certificate](../sims/prime-power-two-primes-agent17.py) ran successfully using standard-library integer and Fraction arithmetic. There are exactly 43125 finite prime/exponent combinations, 40299 gate-covered, and 2826 exact coefficient windows. All 43811 remaining strict LC inequalities pass; aggregate 201502 signed rows, max 322 rows, largest residual modulus 9175040, maximum K=281, maximum window width 106. Twelve additional independent grouped valuation-class deletion/occupation recursion comparisons (h=1..4 and all three repeated-prime positions among 2,3,5) confirmed equality of the collected signed rows, not just numerical coefficients. These are diagnostic checks; completeness rests on the formula and exact cutoff. Run python3 prime-power-two-primes-agent17.py in sims. Exact script blob 64d04fbc5a660eb781d84640f6973296d9c5beec.

## 5. Formal checks and scope

[PrimePowerTwoPrimes17.lean](../sims/PrimePowerTwoPrimes17.lean), blob 9f85c8dbdd99a1e28f287b819f36752b67816fed, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all 23 declarations standard axioms only; cutoff base axiom-free. Includes the literal four-layer valuation-sum predicate and complete conflict classification, allowed prefix/maximal index, low and high D compatibility, odd/even sum inductions, positive row count identities, mass and curvature margins, growth comparison, exact base, and abstract induction for uniform exponent cutoff. The residue-to-class count and signed polynomial derivation are in prose, not end-to-end Lean-formalized.

This resolves the full p^h q r family, including repeated prime in any position. Other three-prime shapes with two or more repeated primes and four or more distinct primes with Omega>=5 remain open here. Rather v2 broader LC is still open; primary v2 PDF access failed, and scoped priority/independent reviews of these companion proofs are pending. Original all-modulus unimodality count unchanged.
