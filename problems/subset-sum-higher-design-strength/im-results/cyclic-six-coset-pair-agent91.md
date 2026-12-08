# Six-coset moment rigidity and the comparable-semiprime reduction

Agent 91, 2026-12-08. Author-level companion theorem, independent review requested. No new original-problem count. This is a new quantitative, variable-prime argument, rather than a fixed-prime asymptotic or a prime-power digit induction.

**Theorem.** Let G=C_n, n odd, gcd(n,3)=1, and let p be its least prime divisor. If N=n/p >= max(251,15p), then after any two distinct deletions no nontrivial positive prescribed-sum 2-design exists. The same exclusion holds for every mixed-prime cyclic n with p in {5,7,11,13}, including N<251 by the exhaustive modular certificate below.

Combining with the separate companion theorems for all even groups, noncyclic odd groups, odd cyclic prime powers, and odd cyclic orders divisible by 3, the only remaining two-deletion pair-design orders are C_(pq), distinct primes 17<=p<q<15p. Indeed if n has at least three prime factors counted with multiplicity and p>=17, then N>=p^2>=max(251,15p). This is a reduction of the companion frontier, not a resolution of the original one-deletion questions.

## 1. Normalized exact moments

Translate deletions to 0,a (a!=0), changing the prescribed sum accordingly; complement if needed to assume 2<=k<=(n-3)/2. Complementation preserves positive t-designs for t=1,2. A positive 2-design at k=2 would require every surviving pair to have sum x; impossible.

Write the character dual additively, with multiplicative evaluations. For chi of order e, M=n/e, let

    P_chi(z)=(1+z^e)^M/((1+z)(1+chi(a)z)),
    F_alpha=sum_(y in G) alpha(y)chi(y)/(1+chi(y)z).

For alpha!=0, F_alpha vanishes unless alpha lies in <chi>; otherwise F_alpha=n(-z)^(i-1)/(1+z^e), where 1<=i<e satisfies i chi=-alpha. These are geometric-series and character-orthogonality identities. Normalize full moments by

    S(alpha)=(1/n)[z^(k-1)] sum_chi chi(-x) P_chi F_alpha,
    T(alpha,beta)=(1/n^2)[z^(k-2)] sum_chi chi(-x) P_chi F_alpha F_beta.

For a singleton design, subtract the two deleted summands of F_alpha, namely 1/(1+z)+alpha(a)chi(a)/(1+chi(a)z). The remaining weighted moment has target proportional to -1-alpha(a). Thus

    S(alpha)=c0+c1 alpha(a),                                  (1)

with constants real by conjugation and at least two distinct nonzero-character evaluations. For a pair design, subtract deleted terms and the coincident-point diagonal. The diagonal depends only on alpha+beta, as does the diagonal in the target weighted count. Expanding the other terms yields the exact decomposition

    T(alpha,beta)=f(alpha)+f(beta)+beta(a)g(alpha)+alpha(a)g(beta)+H(alpha+beta), (2)

for all nonzero alpha,beta, with complex-valued functions. These are necessary identities, not approximations; they are also derived in the earlier A18/A69 and A91 moment manuscripts. The normalized contribution of a supporting character to T is a unit phase times a coefficient of

    (1+z^e)^(M-2)/((1+z)(1+chi(a)z))

at degree k-i-j. For S the exponent is M-1 and the degree k-i.

## 2. Six-coset quantitative rigidity (new)

Let eta have order p and delta generate the dual, and write A_j(t)=j delta+t eta, j in {1,2,3,-1,-2,-3}, t in Z/p. These six cosets and the low subgroup are disjoint since N>=7. Put L_s=s eta (s!=0), u=eta(a), v=delta(a), v_j=v^j. In the 3-free cyclic group gcd(j,N)=1 for each of the six indices, so each A_j(t) has order n or N. The latter is possible only if p does not divide N.

Let E denote the maximum of |T| on all low-high pairs L_s,A_j(t) and on all high-high pairs A_j(t),A_l(w) with j>0,l<0. We prove

    |T(L_s,L_t)| <= 70 E for every s,t !=0.                  (3)

### 2.1. Nontrivial evaluation u

If u!=1 it is a primitive pth root. Use normalized u-Fourier coefficients F_jr,G_jr,H_jr of f,g,H on the jth coset. Define M_j(s)=avg_t T(L_s,A_j(t)), Z_j(s)=avg_t u^(-t)T(L_s,A_j(t)). Equation (2) gives exactly

    M_j(s)=f(L_s)+F_j0+u^s G_j0+H_j0,
    Z_j(s)=F_j1+v_j g(L_s)+u^s(G_j1+H_j1).

Choose two nonzero s with their u^s separated by at least 1 (possible for p>=5). Interpolate f and g at these two values as F0+F1 u^s, G0+G1 u^s, respectively. If m_j0,m_j1 and z_j0,z_j1 are the analogous coefficients of M_j,Z_j, each has magnitude <=2E by two-point interpolation. In particular

    F0+F_j0+H_j0=m_j0,  F1+G_j0=m_j1,
    F_j1+v_j G0=z_j0,   v_j G1+G_j1+H_j1=z_j1.

For every other nonzero s the residuals of the interpolants to f,g each have magnitude <=5E: subtract the affine interpolant from M_j or Z_j and use |M_j|,|Z_j|<=E.

Write P_jl^(r,s)=avg_(t,w) u^(-rt-sw)T(A_j(t),A_l(w)). For j>0,l<0 direct coefficient comparison gives

    P00=F_j0+F_l0+H_(j+l),0,
    P01=F_l1+v_l G_j0,
    P11=v_l G_j1+v_j G_l1+H_(j+l),1.

It follows from P01 and the interpolation equations that |F1+G0|<=5E. Define K_j0=H_j0+2F0, K_j1=v_j^(-1)H_j1+2G1, including the low coset j=0. For either mode r=0,1, the additive defects R_jl=K_(j+l),r-K_jr-K_lr have magnitude <=5E, by P00-m_j0-m_l0 or P11/(v_j v_l)-z_j1/v_j-z_l1/v_l. The identity

    K_0r=R_(2,-2)-R_(1,-2)-R_(2,-1)

therefore bounds each K_0r by 15E. To recover the other modes of H on the low coset, apply I-proj_0-proj_1 to each variable of the A_1 x A_-1 pair matrix. The f and g terms vanish, leaving exactly H(s+t) minus its first two Fourier terms. Each projection has sup norm at most 1, so the residual has norm <=9E. Equation (2) on the low coset now has constant K_00, linear terms (F1+G0)(u^s+u^t), product term K_01 u^(s+t), the H residual, and four f/g interpolation errors. Its norm is <=(15+10+15+9+20)E=69E.

### 2.2. Trivial evaluation u

If u=1, choose a generator delta with |v-v^(-1)|>=sqrt(3). Indeed d=ord(a) is odd >=5, and (d-1)/4 when d=1 mod 4, or (d+1)/4 when d=3 mod 4, is an integer unit modulo d; its unit lift gives a phase within pi/(2d) of pi/2. All high-coset evaluations are constant v_j. Fix a nonzero s0, write f0=f(L_s0), g0=g(L_s0), and use M_j(s)=avg_t T(L_s,A_j(t)). Comparing M_1,M_-1 at s and s0 solves the two equations with coefficients 1,v and 1,v^(-1). It gives

    |f(L_s)+g(L_s)-f0-g0| <= (8/sqrt(3))E <5E.

Double-centering the A_1 x A_-1 matrix removes the single-variable terms of (2) and leaves H(s+t)-H_0, where H_0 is the mean on the low coset, with norm <=4E. Write F_j,G_j,H_j for the coset means and set K_j=H_j+2f0+2g0, B_j=G_j-g0. The cross mean P_jl minus M_j(s0) minus M_l(s0) equals

    R_jl=K_(j+l)-K_j-K_l+(v^l-1)B_j+(v^j-1)B_l,
    |R_jl|<=3E.

The new exact Laurent identity is

    K_0 = v R_(1,-3) -(v+1+v^(-1)) R_(1,-1)
          -(v+1) R_(2,-3) +(v+1+v^(-1)) R_(2,-2)
          + R_(3,-3) -(1+v^(-1)) R_(3,-2)+v^(-1) R_(3,-1).

It follows simply by expanding the K and B coefficients; the supplied Lean certificate checks every coefficient of each Laurent power, with finite support verified. The sum of absolute coefficient bounds is 13, so |K_0|<=39E. The low matrix is thus bounded by (39+10+4)E=53E. This proves (3) in both cases.

### 2.3. Bounds on the high matrix

A low-high common supporting character has order n, and its low index is >=N. For two high characters in opposite-sign cosets indexed by a0 and -b0 (1<=a0,b0<=3), a common supporting character has order n or N. Write i,j for the positive indices in the coefficient formula of section 1. Reducing the equations modulo N gives b0 i+a0 j=0 mod N: in order n the character coefficient is a unit, and in order N it is p times a unit with p invertible modulo N. Thus i+j>=N/3. If both high characters have order N but are supported by an order-n character, i,j are multiples of p; dividing by p and reducing modulo N strengthens this to i+j>=pN/3>N. Hence

    E=0 if k<N/3;
    E<=k(k+1) if k<N.

For the latter bound, in every contributing common supporting order at least one of the tested characters generates that subgroup; each possible index i<=k determines the supporting character uniquely. There are at most k contributing characters, and the remaining degree is <N<=e, so the numerator contributes only 1 and the geometric coefficient is bounded by k+1. For k>=N put V=binom(p,floor(k/N)). At order n the same geometric bound applies. At order N the numerator exponent is p-2, and the coefficient bound below (factor the two geometric quotients) gives at most (k+1)V. This remains true if some terms have order n but neither test generates. There are at most n supporting characters. Thus

    E<=n(k+1)V if k>=N.                                      (4)

These inequalities make the structural lemma effective even for a prime p that grows with n.

## 3. Uniform low-layer signal

Write k=p*l+r, 0<=r<p. Assume k>=p, and put B_j=binom(N-4,j), B'_j=binom(N-3,j), with zero outside range; D=B_(l-1), D1=B'_l, rho0=(l-1)/(N-2-l)<=1. We show that some low opposite/equal pair has an order-p signal of magnitude >=D/8, or a low singleton signal has magnitude >=D. If a is outside pG and r=p-1 the equal signal is >=D1/6. All statements below refer only to the order-p contributions, before any higher orders are added.

For a character chi of order p, the coefficient of degree pt+b in (1+z^p)^(N-2)/((1+z)(1+chi(a)z)) is, for 0<=b<p,

    (-1)^b B'_t sum_(h=0)^b chi(a)^h       if chi(a)!=1,
    (-1)^b ((b+1) B_t-(p-1-b)B_(t-1))     if chi(a)=1.

The first formula has value zero at b=p-1. These follow from the distinct-root geometric quotient, or from the square of Q_p(z)=sum_(j=0)^(p-1)(-z)^j.

**Type A: a outside pG.** Choose eta with u=eta(a) primitive, eta(x)=u^c, 0<=c<p. For opposite tests eta,-eta the two indices sum to p. If r<=p-2 the signal has magnitude

    |p 1_(0<=c<=r)-(r+1)| B'_(l-1) >= D.

For r=p-1 consider equal tests s eta,s eta. Let m=(p-1)/2. As chi varies, the low index i runs through 1,...,p-1. For i=1,...,m the remaining degree is p*l+(p-1-2i); for i=m+1,...,p-1 it is p*(l-1)+(2p-1-2i). The coefficient signs are opposite between these ranges. Apart from a common sign, the vector of equal signals divided by D1 is the nonzero Fourier transform of P_c-rho Q_c, where rho=B'_(l-1)/B'_l, P_c counts exponents -i^(-1)(h-c) for 1<=i<=m, 0<=h<p-2i, and Q_c counts exponents +i^(-1)(h-c) for 1<=i<=m, 0<=h<2i. All exponents are modulo p. This is the exact vector underlying A69's asymptotic residue argument, now used at its exact finite coefficients.

The complement substitution h -> p-1-h proves Q_c=m*ones-P_(p-1-c). Also sum P_c=m^2, P_c(0)=floor((p-1-c)/2), P_c(2)=floor(c/2). Indeed at 0, h=c must lie in the stated interval; at 2, h=c-2i mod p, and only the unwrapped h>=0 qualifies. The average of coordinates 0 and 2 of P_c+rho P_(p-1-c) differs from its overall mean by at least (1+rho)m/(2p)>=1/5: the two-coordinate sum before the factor is either m or m-1. Fourier inversion implies some nonzero Fourier coefficient has magnitude >=1/5, and hence a low equal signal >=D1/6. This uses no density limit.

**Types B,C: a in pG.** Put q0=p-1-r and epsilon=(r+1)-q0 rho0. For opposite tests, the signal magnitude is |epsilon|D times the magnitude of the nontrivial order-p character sum at x, which is 1 if x is outside pG and p-1 otherwise. Thus |epsilon|>=1/8 suffices. If |epsilon|<1/8, then q0>0.

In type B (x outside pG), use equal tests s eta,s eta with eta(x) primitive. As i runs from 1 to p-1 the signals are Fourier coefficients of a vector supported on the nonzero residues 1/i, whose value at 0 is zero. Choose i with 2i=r+1 mod p. The remaining degree has residue p-1 and the coefficient is, up to sign, p B_(l-1) or p B_(l-2). Its magnitude is >=p rho0 D>=7D/8, since p rho0>=(p/q0)(r+1-1/8). Fourier inversion of the difference from coordinate 0 forces a nonzero-frequency coefficient of magnitude >=7D/16 (the coefficient multipliers in the inverse difference have magnitude <=2). This proves the claimed bound in type B.

In type C (x in pG as well), the order-p singleton signal for eta is the degree k-1 coefficient of

    (1+z^p)^(N-3) Q_p(z)^2 R_p(z),
    R_p(z)=sum_(j=0)^(p-2)(-z)^j.

This follows by summing the full singleton moment across the p-1 possible low indices. For r=0 the two unsigned coefficients at p-1 and 2p-1 are binom(p+1,2)-1 and binom(p-1,2), respectively, with opposite signs in the extraction; the signal is at least (2p-2) B'_(l-1)>=D because B'_(l-2)<=B'_(l-1). For r>=1 define

    A0=r(r+1)/2,
    A1=(q0^2+4q0*r+3q0+r^2+r)/2,
    A2=q0(q0-1)/2.

These are the unsigned coefficients at r-1,p+r-1,2p+r-1, by counting triples with two coordinates <=p-1 and the third <=p-2 (subtract the three single-coordinate overflows in the middle coefficient, and complement all coordinates in the last). The signed signal divided by D1 is A0-A1 rho1+A2 rho1 rho2 up to global sign, with d0=N-2-l, rho1=l/d0=rho0+1/d0, rho2=(l-1)/(d0+1). The difference rho1 rho2-rho0^2 is rho0(1-rho0)/(d0+1). As A1>=A2, the expression is <=F(rho0)=A0-A1 rho0+A2 rho0^2. The exact resonance evaluation, cross-multiplied in Lean, is

    F((r+1)/q0)=-(r+1)p^2/(2q0) <= -p^2/q0.

Under |epsilon|<1/8, rho*=(r+1)/q0 differs from rho0 by <1/(8q0), and lies in [0,9/8]. Since A1<=p^2 (choose two coordinates), 2A2<=p^2, the derivative bound on this interval is (17/8)p^2. Consequently F(rho0)<=-(47/64)p^2/q0<=-p/2. The singleton signal is >=D1>=D. This deals quantitatively with the entire near-resonance region, rather than a limiting exact resonance only.

For this singleton alternative, equation (1) gives a useful full-moment bound. As eta(a)=1, choose a generator delta whose evaluation angle has absolute value <=2pi/3 (choose a unit lift giving angle 2pi/d for odd d=ord(a)). Orthogonal projection onto the perpendicular to delta(a)-1 yields |S(eta)|<=2|S(delta)| since c0,c1 are real. For delta generating the dual, each index i<=k determines a unique supporting generator, and the coefficient is bounded by k-i+1. Hence

    |S(eta)| <= k(k+1).                                      (5)

## 4. Higher-layer estimates and binomial margins

Because p is the least prime divisor, higher supporting orders have e=p*h with h>=p. For e<n, M=n/e>=p>=5. In the normalized pair contribution, if chi(a)=1, factor Q_e(z)^2; at degree et+b the coefficient is, up to sign, (b+1)binom(M-4,t)-(e-1-b)binom(M-4,t-1). Thus its absolute value is <=e binom(M-3,t). For chi(a)!=1, the distinct-root quotient of 1+z^e has degree e-2, and coefficients bounded by e. Similarly the singleton coefficient is bounded by e binom(M-2,t). When t=0 one may also bound either coefficient by remaining degree+1, from the direct geometric convolution; when t>=1, e<=remaining degree. At e=n the numerator contributes only 1 below degree n, even for the negative exponent in T. These facts give the uniform majorant (k+1)U for every higher contribution, with

    L=ceil(N/p), t=floor(k/p^2)=floor(l/p), U=binom(L,t).

Indeed t<=L/2, M<=L and the lower coefficient indices lie between 0 and t, so ordinary binomial monotonicity applies. Thus the absolute higher error in each normalized low moment is <=n(k+1)U. For opposite tests there are no higher terms if k<p^2 (the indices sum to e). For ratio -2 tests T(s eta,-2s eta) the indices are h times positive representatives i,j with j=-2i mod p; their sum is >=h*(p+1)/2, so no higher terms if k<p(p+1)/2. These exact sparse vanishings are useful below. The same geometric-quotient estimate proves the order-N high bound (4) by taking M=p, since k>=N there.

Let J=l-1, R=N-4-L, and R'=N-4-p. Vandermonde gives

    D>=U binom(R,J-t),   D>=V binom(R',J-floor(k/N)) when k>=N.

We have L<=N/5+1, 2J<=N-3, R-5>=3N/4 and R-J>=6 (use N>=251); these bounds also hold with R' since p<=N/15. Moreover D1>=U binom(R+1,l-t). Whenever the lower index gap is >=d for d=3,4,6, unimodality makes the corresponding binomial ratio at least binom(R,d), hence at least (3N/4)^d/d!; the same with R' or R+1. The scalar margins used below are

    (3N/4)^4/24 > 8(p+70) N^2,
    (3N/4)^6/720 > 300 p^2 N^2,
    (3N/4)^3/6 > 15 N^2.

For the first, multiply by 6144/N^2 and use 81 N^2>49152(p+70), from 15p<=N and N>=251. For the second it suffices to show 729 N^2>3932160 using p<=N/15. The last is 27 N>15*384. These are checked in Lean as well.

## 5. All reduced sizes

For k<p, all nonzero t<=k are units on C_n. Full m-subset counts are independent of target for 1<=m<=k, by translation. The forced singleton count after deleting 0,a and forcing y differs from a constant only in its zero-full-subset term, with sign (-1)^(k-1) and coefficient the number of triples (t,i,j), t>=1,i,j>=0,t+i+j=k, satisfying ty+ia=x. Each triple determines one y, so the sum over all y is k(k+1)/2<n-2. At t=1 the k possible i give k distinct y (ord(a)>=p>k-1), at least one not deleted for k>=3. Some surviving y has positive coefficient and some zero. Thus singleton counts differ. The k=2 case was already excluded.

For k>=N, l>=15, t=floor(l/p)<=floor(l/5), so J-t>=11; also floor(k/N)<=floor(l/15), giving J-floor(k/N)>=13. Both binomial ratios D/U,D/V exceed 300 p^2 N^2. By (3),(4) and the higher-error bound, an order-p pair signal must have magnitude <=n(k+1)(U+70V)<= (71/2)n^2 max(U,V), since k+1<n/2. But D/8> (300/8)n^2 max(U,V)>(71/2)n^2 max(U,V). The singleton alternative (5) has an even smaller budget. Section 3 gives a contradiction.

For N/3<=k<N, l>=5. If p>=7 then J-t>=4; if p=5 the assumption N>=251 makes l>=16 and the same holds. The fourth-binomial margin gives D/8>(p+70)N^2 U. Yet the pair budget is at most n(k+1)U+70k(k+1)<=(p+70)N^2 U, by (3),(4); the singleton alternative is smaller. Again contradiction.

For p<=k<N/3, equation (3) forces every low pair moment to be zero. In types B,C we have 3p*l<N, so 2p*l<N-2-l and rho0<1/(2p), making epsilon>1/2. For these types, or type A with r<=p-2, use the opposite signal (>=D/2). If k<p^2 there is no higher opposite term. Otherwise l>=p and J-t>=p-2. For p>=7 the fourth-binomial margin suffices; for p=5 use the third-binomial margin D/U>15N^2>=8n(k+1), the last inequality following from 3k<N and N>=251. In either case the leading magnitude dominates the higher error.

It remains type A with r=p-1 and k<N/3. If k>=p(p+1)/2 then l>=(p+1)/2 and l-t>=3 for p=5, >=4 for p>=7. Apply the same margins to D1 rather than D, and use the equal signal >=D1/6. If k<p(p+1)/2, use T(s eta,-2s eta), which has no higher supporting terms. For the order-p terms, i=1,...,m gives j=p-2i and remaining degree p*l+i-1, while i=m+1,...,p-1 gives j=2p-2i and degree p*(l-1)+i-1. After removing a common sign and dividing by D1, the signals are the nonzero Fourier coefficients of P-rho Q, with rho=l/(N-2-l), where P counts exponents -i^(-1)(h-c) for 1<=i<=m, 0<=h<i, and Q counts the same exponents for m+1<=i<=p-1, 0<=h<i. The upper range has the opposite sign. Each coordinate of Q is <=m, because the h interval has length <p for each i. The total of P is m(m+1)/2, not divisible by p (it is -1/8 mod p), so integer P is nonconstant. By the sparse ratio bound, rho*m<1/4. Thus P-rho Q cannot be constant: two unequal integer coordinates of P differ by at least 1, whereas the correction difference has magnitude <1/4. At least one nonzero Fourier coefficient is nonzero, contradicting (3). This exhausts every reduced size.

## 6. Exhaustive small-prime remainder (new modular certificate)

For p in {5,7,11,13} the analytic threshold is N>=251. The remaining mixed-prime cyclic orders have N<251, N odd with least prime divisor >=p, excluding pure powers of p. There are exactly 245 such orders. For each, the nonzero deleted direction is classified up to unit multiplication by its gcd with n; thus representatives are precisely the proper positive divisors a of n. All targets x=0,...,n-1 and reduced sizes 2<=k<=(n-3)/2 are tested.

The exact number A_m(x) of full-group m-subsets of sum x, for odd n, is

    A_m(x)=(1/n) sum_(e|gcd(n,m)) c_e(x) binom(n/e,m/e),
    c_e(x)=sum_(d|gcd(e,x)) d mu(e/d).

The first formula follows from grouping the character expansion by exact order e; the second is elementary Mobius inversion of the full sums of roots. At m=0 use the delta distribution. The supplied C++ certificate computes all these counts modulo P=1000000007 (prime checked by trial division); n<P so division by n is valid. Factorials and inverse factorials give exact modular binomials since every index <P. The count after deleting y obeys the exact recurrence B_m(x)=A_m(x)-B_(m-1)(x-y); apply this successively to 0,a and to candidate forced points. A uniform singleton design necessarily satisfies (n-2)F_(k-1)(x-y)=k B_k(x) for all nondeleted y, where F counts after also deleting y. Failure modulo P is a rigorous certificate of inequality over the integers, regardless of the count magnitude. There is no assumption that a modular match is an equality: the program retains matches and tests all remaining y by the same recurrence expanded into the finite alternating sum. If any profile passes all singleton tests, the code additionally checks necessary pair equality modulo P; none did.

Actual exhaustive run (C++17, -O3):

    245 orders; 880 direction representatives; 759197146 profiles.
    After successive four forced-point tests: 9008,6393,5450,4356.
    After all surviving singleton tests: 0. After pair tests: 0.

This is an exhaustive finite modular obstruction, not a sampled experiment and not a probabilistic primality or equality claim. The first prime is checked by trial division, and the modular count recurrence is proved above. Complementation and the direction classification cover every nontrivial profile. No Lean formalization of this large finite C++ run is asserted.

## 7. Reproduction and status

- `../sims/CyclicSixCoset91.lean` (Lean 4.36.0-rc2): ten scalar declarations checked, including the exact Laurent coefficient identity and term count without axioms, and the cross-multiplied resonance polynomial and binomial margins with only standard axioms. The complex Fourier and counting bridges above are analytic, not Lean-formalized.
- `../sims/cyclic_small_prime_modular91.cpp` (g++ -O3 -std=c++17): exhaustive modular certificate; final summary is specified in section 6.
- This proof uses the moment decomposition also employed by A18/A69 and A91's cyclic order-three theorem, but six disjoint cosets, the Laurent identity for trivial evaluation, and the effective all-prime low-layer/comparator estimates are new. For the precise remaining scope combine with the independently stated companion theorem manuscripts; none of these claims is a new counted original problem.
