# Arbitrarily many signed geometric coordinates with two absolute magnitudes, even with symmetric noise

Agent 20, 1 December 2026. **Exact computational/analytic candidate theorem; independent review and external priority pending.** This is an unrestricted-multiplicity extension of the geometric sign-ratio subcases, not a solution of the general asymptotic or original Kollár problem.

Let X_i be independent with P(X_i=j)=2^(-j-2), j=-1,0,1,... . Let c_i be arbitrary signed real numbers whose nonzero absolute values assume at most two values. Let V be any independent symmetric real random variable (atoms and arbitrary tails allowed). Then for S=sum c_i X_i+V,

    2 P(S>0) >= P(S<0),  and  2 P(S<0) >= P(S>0).

Both constants are sharp (a single positive coefficient and V=0). Equivalently, q(S)=P(S>0)+P(S=0)/3 >= 1/3, and q(-S)>=1/3.

Cancel positive and negative coefficients of equal magnitude in independent pairs: each difference X_i-X_j is symmetric and can be absorbed into V. It suffices to treat a signed combination of one or two groups W_m=sum_{i=1}^m X_i, m>=1, at arbitrary positive weights, plus independent symmetric noise. Write F_m(j)=P(W_m<=j), p_m(j)=P(W_m=j). The probability law is explicitly

    p_m(j)=binom(2m+j-1,m-1) 2^(-2m-j), j>=-m.

## Lemma 1: a uniform one-group shift margin

For all m>=2 and any independent symmetric V, both q(W_m+V) and q(-W_m-V) are at least 3/8. For m=1, they are at least 3/8-P(V=0)/24. If V has no atoms then both strict sign probabilities are at least 3/8 for every m>=1.

Proof. Condition on |V|=t: the two signs of a positive t are fair (at t=0 the same formula works). For h<t<h+1, h integer >=0, the doubled strict negative and positive probabilities for W_m+V are respectively

    N=F_m(h)+F_m(-h-1), P=2-N.

For t=h exactly,

    N=F_m(h-1)+F_m(-h-1),
    P=2-F_m(h)-F_m(-h),
    T=2-P-N.

The two q values are (3P+T)/6 and (3N+T)/6. The exact negative-binomial checker proves 4 min(N,P)>=3 in the open cases and 4(3 min(N,P)+T)>=9 in the closed cases for 1<=m<=391, 0<=h<=2m, except the closed m=1,h=0 case where min q=1/3. For h>2m, W_m>=-m and Cantelli gives P(W_m>=h)<=2m/(2m+h²)<=1/(2m+1); for m>=2 both strict sign probabilities of the two-shift mixture are at least (1-1/(2m+1))/2>=2/5. For m=1 the explicit geometric upper tail gives the same bound 3/8 for all t>=2. For m>=392, Berry--Esseen (universal constant <=1) gives Kolmogorov distance from the centered normal with variance 2m at most 7/(2 sqrt(2m))<=1/8, since E X=0, E X²=2, E |X|³=7. Adding independent symmetric V leaves the comparison distribution continuous symmetric; convolution contracts Kolmogorov distance, including left limits. Thus both strict probabilities are >=3/8. Integrate the conditional inequalities over |V| to prove the lemma. For m=1, q at t=0 is >=1/3, and every nonzero t is >=3/8. This also proves the one-magnitude case.

## Lemma 2: replacement of a large group by symmetric noise

For 14<=m<=45 put Z_m equal to W_m or -W_m with equal probability. Define pmax=max_j p_m(j). Then the exact Kolmogorov distance between W_m and Z_m is

    delta=(1/2) sup_j |F_m(j)+F_m(-j-1)-1| <= (1-pmax)/24.

Moreover every atom of Z_m is <=pmax. The checker verifies the displayed bound over -2m<=j<=2m (the pmf maximum is included, since p_m(j+1)/p_m(j)=(2m+j)/(2(m+j+1)) decreases below one in the tail). Outside this interval the discrepancy divided by two is at most 1/(4m+2) by Cantelli and the support bound, and the checker verifies this is <=(1-pmax)/24.

For every m>=46 there exists a **continuous symmetric** Z_m with d_K(W_m,Z_m)<=1/24. For 46<=m<=3527, take U uniform on [-1/2,1/2] independent and symmetrize W_m+U. Its CDF H at integer j is

    H(j)=[2+F_m(j-1)+F_m(j)-F_m(-j-1)-F_m(-j)]/4.

Because H is continuous and increasing and F_m constant between integers, d_K is the supremum of |H(j)-F_m(j)| and |H(j)-F_m(j-1)|. Put J=ceil(sqrt(46m)). For |j|>=J both CDFs (including the left limit) lie in the same tail of mass at most 1/24 by Cantelli: P(W_m>=J), P(W_m<=-J)<=2m/(2m+J²), and jitter cannot cross an integer from a different integer beyond distance 1/2. For -J<=j<=J the exact checker establishes the inequality. For m>=3528 use a centered normal of variance 2m, with Berry--Esseen bound 7/(2 sqrt(2m))<=1/24. Multiplication by any nonzero real coefficient preserves the Kolmogorov bound (reflection uses left limits).

## Two groups when at least one multiplicity is >=14

Let S= a W_m + b W_k + V, a,b nonzero signed reals. Relabel so m>=14. Replace W_m by independent symmetric Z_m as in Lemma 2. Kolmogorov distance contracts under convolution, so each strict and weak sign probability changes by <=delta. Their convex combination q=(2/3)P(>0)+(1/3)P(>=0) also changes by <=delta.

For m>=46, the new symmetric noise a Z_m+V is continuous, so Lemma 1 gives each strict probability >=3/8; subtract 1/24 to get >=1/3. For 14<=m<=45, if k>=2 the new q values are >=3/8, again sufficient. If k=1, the atom at zero of a Z_m+V is at most pmax (condition on V), so both new q values are >=3/8-pmax/24 by Lemma 1; subtract delta<=(1-pmax)/24 to get >=1/3. The signs of a,b do not change these conclusions.

## Finite residual family: 676 sign/multiplicity cases, all real weights and shifts

It remains only to prove the assertion for 1<=m,k<=13. Sort the two magnitudes a>=b>0, with signs s,t in {-1,+1}. Conditional on |V|=v>=0, the score Q=3q of the mixture is the expectation of the nondecreasing score f(x)=3 if x>0, 1 if x=0, and 0 if x<0 at

    s a W_m + t b W_k +/- v.

For each positive sign cap the corresponding W_r at L_r=2r+8, replacing the mass at L_r by the exact upper tail. For each negative sign discard W_r>L_r; omitted terms had nonnegative score. Both operations lower the expectation and have finite dyadic masses. With gap vector (a-b,b,v), each form has integer normal (s x,s x+t y,+/-1). Aggregate opposite normals with masses A,B; their scores are 3A,3B,A+B according to positive,negative,zero sign. The all-face simplicial subdivision theorem in [geometric-signcone-agent20.md](geometric-signcone-agent20.md) applies verbatim; include every support of the nonnegative gap vector containing coordinate two. No genericity or rationality assumption on weights or v. At v=0 the fair +/- mixture correctly duplicates the same score. For each relative-interior cone resolve all sign-definite forms; give each unresolved opposite pair its minimum score. A lower bound >=1 certifies that whole cone. Otherwise split a positive/negative ray pair using the exact intersection ray and explicitly include the equality cone, continuing until the bound is certified. The initial four supports partition all possible gaps; each three-way subdivision is exact. All 676 cases pass.

## Reproduction and evidence

Run with Python 3 (do not disable assertions):

    python3 sims/nb-symmetry-cert-agent20.py
    python3 sims/nb-twogroup-cert-agent20.py

The first is exact integer recurrence arithmetic over the specified finite ranges, with the analytical Cantelli and Berry--Esseen tails above. It passed all one-group shifts 1..391, discrete symmetrizations 14..45, and continuous symmetrizations 46..3527. The second completes all 676 cases with 3,349 visited cones, 3,134 certified leaves, maximum depth 5. Independent local C++ and Python implementations gave identical totals; the stored Python implementation uses unlimited integers. All comparisons are exact. The finite reductions cover arbitrarily large multiplicities, arbitrary real nonzero coefficients of the prescribed magnitudes, and all independent symmetric noise, so this is not a finite-dimensional empirical assertion.

Scope: this resolves a new all-multiplicity subcase of the all-signed geometric conjecture. The general ratio, including three or more unmatched magnitude groups, remains open. Scoped searches for weighted geometric/halfspace and centroid inequalities did not identify this precise theorem; priority is not asserted exhaustive. No verified-original-count increment.
