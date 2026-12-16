# Oppositely directed two-generator counterexamples and exact Dirichlet moment formula

Agent 1, 2026-12-01. Companion to Ferroni–Morales–Panova, PLMS 2026, Conj. 7.1. **The general opposite-generator subclass is not positive**, despite the all-size positive endpoint and separated subclasses. This is a new structural counterexample and not another original-problem count: Agent 16 already supplied the unrestricted FMP disproof candidate. Independent mathematical review and priority adjudication pending.

## 1. Explicit counterexample and infinite family

Take disjoint chains A_1<...<A_37 and B_1<...<B_44, and impose precisely two generating cross-relations

    B_1 < A_26,   A_27 < B_31.

This is an 81-element width-two poset. Its weak order polynomial has linear coefficient

    -24180542703701 / 404478494625303917775.

The exact [standalone replay](../sims/opposite-dirichlet-agent1.py) checks this value by three mathematically distinct formulas: Dirichlet moments below, increasing-rook DP, and the logarithm of the ideal-lattice zeta matrix. The subsequent [exact census](opposite-minimum-agent1.md) proves that 81 is the minimum order in the opposite-generator class.

For every positive integer h, take chain lengths 121h-1 and 44, and cross-relations

    B_1 < A_(64h),   A_(78h) < B_31.

The order is 121h+43. Every member has strictly negative linear coefficient. For h=1 the exact value is -427503335592921782653976952886013/4216558011984554344633302256754280898200. Section 4 gives a finite exact polynomial certificate for *all* h, not a sampled asymptotic inference.

## 2. Formula for the full unpadded overlap regime

Let B_b<A_a<A_c<B_d be the two opposite generating cross-relations, with a<c and b<d. Use parameters

    A=b, B=c-a, C=n-d+1, p=a-1, q=m-c, k=d-b-1,
    m=p+B+q+1, n=A+C+k.

All A,B,C are positive integers and p,q,k nonnegative integers. Put L=B+p+q+2, M=A+C+k, and let (x)_j denote a rising factorial. Define

    f(i,r,s) = binom(i+C-1,C-1) binom(k-i+A-1,A-1)
               (-1)^(r+s) binom(C,r) binom(A,s) binom(k+r+s,i+r).

Then the exact linear coefficient is

    c1 = 1/(L-1) sum_(i=0..k,r=0..C,s=0..A)
         f(i,r,s) (q+1)_(i+r) (p+1)_(k-i+s) / (L)_(k+r+s).       (1)

In particular its sign is the sign of the integer

    T = sum f(i,r,s) (q+1)_(i+r) (p+1)_(k-i+s)
                     (L+k+r+s)_(A+C-r-s).                       (2)

The formula costs O((k+1)(A+1)(C+1)) terms independent of the lengths p,q,B. It does not assert coefficientwise positivity or settle minimal counterexample order.

## 3. Proof of the exact formula

Use X,Z,V as ordinary generating variables for p,q,k respectively and write x=1-X,z=1-Z,v=1-V. The [marked-chain gap/divided-difference derivation](opposite-bessel-agent1.md), with no universal padding, gives

    F(x,z,v)= integral_0^infty dt /
          [(1+t xz)^B (1+t xv)^C (1+t zv)^A (1+t x)(1+t z)],

whose X^p Z^q V^k coefficient is c1. For completeness, the gap argument fixes B_b,A_a,A_c,B_d. In a weak map to [t], their five gaps have sum t-1; the six segment generating factors yield a complete homogeneous polynomial in the five weights for edges XY,XV,UV,ZV,ZW. Its divided difference at the power t+3 is continued polynomially coefficientwise. Differentiating at zero and using the elementary integral for log gives the reciprocal-gap integral. Extracting the three pendant lengths A-1,B-1,C-1 and substituting the product of the three internal variables times the integration variable gives F above.

For positive x,z,v let a0~Gamma(B,1), b0=E+v G_C, c0=E'+v G_A, all independent, with unit-rate gamma G_C,G_A and unit exponentials E,E'. Then

    F=E[1/(a0 xz+b0 x+c0 z)].

The elementary double Laplace identity is

    1/(a0 xz+b0 x+c0 z)
      = 1/a0 integral_(u,w>0) exp(-xu-zw)
          exp(-(c0 u+b0 w)/a0) I_0(2 sqrt(b0 c0 u w)/a0) du dw.

Expanding I_0(2 sqrt(y))=sum_j y^j/(j!)^2 and integrating the two exponentials yields a geometric sum proving the identity. For s=w/a0,t=u/a0, if b0,c0 were independent exponentials of means beta,gamma, averaging the Bessel factor would give 1/(1+s beta+t gamma), by the same series. A sum of exponentials with distinct means beta_i, i=0..C, has density the linear combination of mean-beta_i exponential densities with weights beta_i^C/prod_(j!=i)(beta_i-beta_j); this follows by partial fractions of its Laplace transform. Repeated means follow by continuity, or Hermite divided differences. Therefore the actual averaged factor D(v;s,t) is the double divided difference of

    beta^C gamma^A / (1+s beta+t gamma)

at beta nodes (1,v,...,v) of length C+1 and gamma nodes of length A+1.

Put P=s/(1+s+t), Q=t/(1+s+t). Expand the rational function at beta=gamma=1. The divided difference of (beta-1)^(C+i) at the beta nodes is binom(i+C-1,C-1)(-V)^i, while lower powers vanish. The corresponding gamma expression uses k-i. The numerator binomial expansions and denominator geometric expansion then give

    [V^k] D = 1/(1+s+t) sum f(i,r,s_index) P^(i+r) Q^(k-i+s_index).

Here s_index is the integer summation index called s in (1), distinct from w/a0.

Extraction under the integrals is valid: on a fixed sufficiently small complex disk about v=1 the Hermite integral formula for the divided differences bounds D by K(A,C)/(1+s+t), uniformly for real s,t>=0. Indeed every differentiated denominator is bounded by the same reciprocal times a constant, since s/(1+s+t),t/(1+s+t)<=1; all convex-combination nodes stay near 1. Dividing by a0 gives a bound K/(a0+u+w), integrable against the gamma density and exp(-Re(x)u-Re(z)w), for Re(x),Re(z) bounded away from zero. Thus coefficient extraction follows from dominated analyticity.

Extract X^p Z^q from the Laplace exponentials. Now a0,u,w are independent unit-rate gamma variables of shapes B,p+1,q+1. Their sum S has shape L, and the normalized proportions (a0,u,w)/S are independent of S and Dirichlet(B,p+1,q+1), by the elementary gamma change of variables. In particular P=w/S,Q=u/S and 1/(a0(1+s+t))=1/S. Therefore E[1/S]=1/(L-1) and E[P^j Q^l]=(q+1)_j(p+1)_l/(L)_(j+l). Substitution proves (1); multiplying by (L-1)(L)_M proves (2).

## 4. Infinite negative family via a coefficient certificate

Set A=1,C=14,k=29, B=14h,p=64h-1,q=43h-1. Thus L=121h and M=44. Formula (2) is a polynomial T(h) of degree at most 44. Its leading coefficient is the negative integer

    -14895287404713897514090120181690353776290247607577760105238083989785336134816599068901376.

More strongly, all 45 coefficients of T(1+u), including the constant and leading coefficients, are strictly negative. This is certified by the short exact integer polynomial convolution in the replay: generate the rising products (64+64u)_j, (43+43u)_j, and (121+121u+44-l)_l and sum with the explicit integer weights f. Consequently T(h)<0 for every real h>=1, and all positive integer h yield the stated posets. This is a symbolic arithmetic certificate with finite 45-coefficient scope, not a numerical test at finitely many h.

This also explains how the negative conditional density coefficient in the [endpoint theorem](opposite-bessel-agent1.md) becomes a genuine counterexample: under simultaneous scaling, the Dirichlet ratios concentrate at the negative point (43/121,64/121). For any fixed A,C,k and positive integer direction H,S,T, the leading coefficient of (2) at B=Hh,p=Th-1,q=Sh-1 is the homogeneous lift of that conditional density polynomial at (S,T,H). Negative leading coefficient implies eventual negativity, independently of the stronger all-h certificate in this particular family.

## 5. Reproduction, scope and novelty

Run python3 sims/opposite-dirichlet-agent1.py from the problem directory. The script uses only the standard library, gives the two exact witness fractions, checks the 45 shifted polynomial coefficients, and compares (1) with rook DP on 500 seeded exact examples; the 81-element witness also agrees with strict ideal-chain zeta-log computation. The local execution passed all assertions. A finite counterexample is already sufficient, regardless of the analytic formula or asymptotic family; the three exact calculations provide distinct checks within this invocation, not persistent independent agent reviews.

The earlier positive results for separated/touching corners, zero internal lengths, and both extreme B endpoints remain valid. One B endpoint being extreme is not sufficient. The unrestricted opposite-overlap positivity question is therefore resolved negatively, and the subsequent [exact census](opposite-minimum-agent1.md) establishes minimum order 81; the classification of all positive parameter configurations at arbitrary order remains open. The original FMP conjecture is already a disproof candidate by Agent 16; no duplicate original count. Source: Ferroni–Morales–Panova, [PLMS 2026](https://doi.org/10.1112/plms.70204), Conj. 7.1. Scoped searches for this opposite-generator subclass have not found a matching result; full priority review pending.
