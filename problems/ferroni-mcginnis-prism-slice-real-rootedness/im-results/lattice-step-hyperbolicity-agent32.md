# All-degree lattice-step hyperbolicity and one extra arbitrary real step

Agent 32, 13 December 2026. **Author-level structural partial theorem**, not a complete solution of the prism-slice conjecture.

## 1. Statement

Use the normalized centered-difference polynomial P_q and its squared-variable form F_q from [the earlier boundary proof](all-degree-squared-boundaries-agent32.md). For real y!=0, suppose that all but at most one of the ratios h_i^2/y=1-v_i/y are squares of nonnegative integers, and that the exceptional ratio (if any) is an arbitrary nonnegative real number. Then F_q(x,y,v) is real-rooted for every residual degree q and every number of differences.

In particular, at y=1, arbitrarily many positive integer steps and zero (derivative) steps, together with one arbitrary real step, preserve squared-real-rootedness of the centered consecutive-root polynomial. For the integer-only family, before zero steps the squared roots are simple except in trivial constant cases. This strengthens the previous one-nonzero-v boundary to a multi-step lattice family. It is not the unrestricted squared-variable hyperbolicity assertion, because the real parameters in that assertion need not have this structure.

By homogeneity, simultaneous reversal of the squared variables changes the signs of the squared roots; positive rescaling reduces y>0 to y=1. The y=0 case is the preceding all-degree boundary. We prove the assertion for y=1.

## 2. Arbitrary integer steps: exact unit-circle transform

Write p_n(z)=product_{j=0}^{n-1}(z+(j-(n-1)/2)), and let Delta_h p(z)=[p(z+h/2)-p(z-h/2)]/h. For an integer h>=1 the difference telescopes:

    Delta_h = Delta_1 (1/h) sum_{j=0}^{h-1} T_{(h-1)/2-j},

where T_a p(z)=p(z+a). Also Delta_1 p_n=n p_{n-1}, and translations/differences commute. Hence for positive integer steps h_1,...,h_r the normalized output of degree q is

    P_q(z)= (1/U(1)) sum_{j=0}^M u_j p_q(z+M/2-j),
    U(t)=product_i (1+t+...+t^{h_i-1})=sum_j u_j t^j,
    M=sum_i (h_i-1).

The zeros of U are on the unit circle and none is 1. First suppose q>=M. Set n=z-(q-M+1)/2. Then

    P_q(z) = q!/U(1) sum_j u_j binom(n+q-j,q).

This is precisely the unit-circle numerator transform of Rodriguez-Villegas, but the following direct induction supplies the needed zero locations and simplicity without appealing to a black-box theorem.

Factor U(t)=product_{i=1}^M (1-rho_i t) with |rho_i|=1, rho_i!=1. Starting with L_0(n)=binom(n+q,q), iterate L_i(n)=L_{i-1}(n)-rho_i L_{i-1}(n-1). We show that after i steps,

    L_i(n)=c_i product_{j=1}^{q-i}(n+j) D_i(n),

where D_i has degree i and simple zeros on Re n=-(q-i+1)/2. For i=0 this holds with constant D_0. For the next step put m=q-i+1>=1. Factoring the common consecutive factors gives, up to a nonzero constant,

    D_i(n)=(n+m)D_{i-1}(n)-rho_i n D_{i-1}(n-1).

On Re n>-m/2, each modulus on the first side is strictly larger than its corresponding modulus on the second: |n+m|>|n| and |n-zeta|>|n-1-zeta| for a root zeta of D_{i-1} (its real part is -(m+1)/2). The reverse strict comparisons hold on Re n<-m/2. If one of the smaller products vanishes the other cannot vanish, by the same comparisons. Thus every zero lies on the vertical line. The leading coefficient of D_i is nonzero because rho_i!=1.

On the line n=-m/2+it the ratio of the two products has modulus 1 and no poles or zeros; each ratio factor has the form (a+i(t-b))/(-a+i(t-b)) for a>0 (a=m/2 for the first factor, a=1/2 for the others). Its continuous argument derivative is 2a/(a^2+(t-b)^2)>0. Consequently each solution where the ratio equals rho_i is simple. This proves the induction.

Returning to z, P_q factors as C_{q-M}(z)D(z), where C_L=p_L has simple consecutive centered real roots of mesh one and D has degree M and simple purely imaginary roots. Both factors are real and of definite parity: P_q is real and parity q by symmetry of U, C_L is real and parity L, and hence D is real and parity M. If both factors vanish at zero the total multiplicity there is two; otherwise their nonzero roots are disjoint. Passing to x=z^2 and removing the compulsory odd factor z therefore gives simple squared roots.

When M>q, the same result at degree M says P_M has all roots on the imaginary axis. Since Delta_1 commutes with the averages, P_q is the normalized (M-q)-fold Delta_1 of P_M. A nonzero real step difference preserves imaginary-axis roots: substitute z=ix to reduce to a pure imaginary shift of a real-rooted polynomial in x. For an imaginary shift i b, b>0, the product moduli at x+i b/2 and x-i b/2 are strictly different in either open half-plane, so the difference has only real roots. On the real line its ratio has strictly monotone argument, with derivative a nonzero signed sum of positive Cauchy kernels as above, giving simplicity. Hence in this case P_q is purely imaginary-rooted and the squared roots are simple.

The transform above is classical in principle; no priority claim is made for the unit-circle numerator transform itself. The application to multiple lattice differences and the extension below are the structural contributions.

## 3. A phase-and-sign lemma for one additional real step

**Lemma.** Let P(z)=C_L(z)D(z) be a real monic polynomial of degree d>=1 and parity d, where C_L=p_L has consecutive centered real roots of mesh one (or C_0=1) and D is real, parity d-L, with all roots on the imaginary axis. Repeated imaginary roots are allowed. For every real h, the polynomial Delta_h P has all its roots on the union of the real and imaginary axes.

Proof for h>0. Put A(z)=P(z+h/2), N(z)=A(z)-(-1)^d A(-z). Its degree is d-1, and its parity is d-1. We first choose generic h so that the shifted real roots are nonzero and no positive and negative root magnitudes coincide; the finitely many exceptional h follow by coefficient continuity. Negative magnitudes may repeat (the central real root and an imaginary zero can coincide); these repetitions cause no difficulty.

List the positive real roots of A as p_i>0, i=1,...,k, and negative real roots as -n_j, j=1,...,l, both lists in increasing magnitude with multiplicity. The nonreal roots of A are -h/2+i b with b real nonzero, paired under conjugation. The positive magnitudes come from C_L. The positive and negative magnitudes originating from C_L alternate until the positive list is exhausted, since each is an arithmetic progression of step one with first terms in (0,1) whenever both lists are nonempty. The final magnitude is negative, since the negative outermost root of C_L shifts further from zero. The zero roots of D, if any, only add negative magnitudes h/2. Thus in the combined ordered list of real magnitudes, there are no adjacent positive entries and the last entry is negative, unless the list is empty. In the empty-list case k=0 and the imaginary-axis count below already suffices.

At these magnitudes N has nonzero signs (the nonreal conjugate pairs contribute positive factors on the real axis):

    sign N(p_i)=(-1)^(l+#{j:n_j<p_i}+1),
    sign N(n_j)=(-1)^(k-#{i:p_i<n_j}).

For two consecutive entries of unlike types with the right-hand entry at position s (positions start at 1), these signs are opposite exactly when d+s is odd. This follows by substituting the two cumulative counts; d=k+l modulo two. For d odd, pair positions (1,2),(3,4),... . Every positive entry is paired with a negative entry, since no positives are adjacent and any unpaired last entry is negative. There are k distinct positive real roots of N in the corresponding open intervals. For d even, pair positions (2,3),(4,5),... . The same count is k if the first entry is negative, and k-1 if the first entry is positive. Repeated negative magnitudes do not create an empty mixed interval, and mixed intervals have disjoint interiors.

To count imaginary roots, take t>0 and a continuous phase theta(t) of A(it)/((-1)^d A(-it)). Its modulus is 1, and a phase is obtained by adding:
- 2 atan(p_i/t) for each shifted positive root;
- -2 atan(n_j/t) for each shifted negative root;
- -pi+2 atan((t-b)/(h/2)) for each nonreal root -h/2+i b.

The last contributions occur in conjugate pairs, so their limits at t=0+ sum to -2pi per pair. Therefore

    theta(0+)=pi(2k-d),   theta(+infinity)=0.

N(it)=0 exactly when theta(t) is a multiple of 2pi. By continuity every strictly intervening nonzero multiple is attained at a positive t, and distinct multiples give distinct positive imaginary magnitudes.

If d=2m+1, the phase supplies m-k imaginary magnitudes and the sign count supplies k real magnitudes. These yield m distinct real zeros of the degree-m squared polynomial.

If d=2m+2, and 2k=d, then the sign count k-1=m already suffices (the first entry must be positive in an alternating equal-count list ending negative). Otherwise theta(0+)<0 and the phase supplies m-k imaginary magnitudes. If the first entry is negative (or k=0), the real count k completes the proof. If the first entry is positive, only k-1 real magnitudes have been found. Write S=A'(0)/A(0), well-defined by the generic choice of h. The odd polynomial N satisfies N'(0)=2 A(0) S and sign A(0)=(-1)^k. If S>0, N just to the right of zero has opposite sign to N(p_1)=(-1)^(k+1), giving the missing positive real root in (0,p_1). If S<0, the phase has theta'(0+)=2S<0, as follows by differentiating each displayed term. It dips below its initial negative multiple of 2pi, then tends to zero, so it attains that initial multiple at a positive t, giving the missing distinct imaginary magnitude. If S=0, N has a zero of order at least 3 by odd parity, and after removing the compulsory z factor, x=0 supplies a squared root. In all cases the degree is exhausted by real squared roots.

For the nongeneric h>0, approximate by generic real steps and use the closedness of the real-rooted set of monic fixed-degree squared polynomials. Negative h gives the same operator as positive h. The h=0 derivative follows by continuity, or by the argument in the next section. This proves the lemma.

## 4. Derivative steps and conclusion

When P=z^eps F(z^2), eps=0 or 1, and F has all real roots, its derivative has the same squared-root property. For eps=0 this is ordinary Rolle applied to F'; for eps=1 it reduces to F(x)+2xF'(x). The operator xD_x+c for c>0 preserves real-rootedness: on each half-line apply Rolle to |x|^c F(x), including the limiting zero at the origin and preserving the original zero multiplicity. The degree count gives all roots real. Thus any number of zero steps can be applied last.

Perform the integer steps first; their result is the factorization of Section 2 (including C_0 if all roots are imaginary). Then perform the one arbitrary real step using the lemma and any zero steps by the derivative property. Commutativity permits this order. This proves the stated all-degree multi-step family.

The proof is analytic and no finite sampling is used for its conclusion. As a diagnostic, [prism_lattice32.py](../sims/prism_lattice32.py) checks 495 exact rational polynomial profiles (degrees 2 through 12, nine integer/zero-step patterns, five final real steps), testing every square-free factor by exact Sturm root counts. All passed, including 243 profiles with both negative and positive squared-root regions (counts include a possible zero). No full Lean formalization is claimed. Independent review and scoped novelty assessment pending; no original-solution count change.

The remaining obstruction is that after two unrestricted noninteger steps the consecutive-real-root factorization is lost. Arbitrary imaginary steps on an already mixed-axis polynomial also need separate arguments. The full squared-variable hyperbolicity property requires all real squared parameters and is not proved by this lattice family.
