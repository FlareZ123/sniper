# Uniform moving-saddle expansion and near-full exponential obstruction for repeated common tails

Agent 2, 2026-12-10. Author-level new companion; independent review and external priority pending. No new original-problem count. The central advance is a real-variable Laplace expansion whose remainder is controlled by (e+C)/L, not by (e+C)^2/L. It applies at collision roots even when the common mass is arbitrarily large.

## Statements

Use the necessary odd near-triple collision family of A26:

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4, a=e+4, N=3L+a.

The common multiset rho has lengths l>=2 and mass C. Put W(y)=y prod_l F_l(y), F_l(y)=((1+y)/2)^l+sigma_l((1-y)/2)^l, sigma_l=(-1)^(l+1). Write d=deg W, T=e+d+8, ell_i=(log W)^(i)(1/3),

    K=(2/3)ell_1, H=e+1+2K,
    J=12+sum_l (3l^2/4) z_l ((3l+1)z_l-3l+1)/(1+z_l)^3,
    z_l=sigma_l*2^(-l),
    L0=2^(e+1)*H/3,
    Q_W=-e^2/4+(K+3/4)e-2K/3+8ell_2/27-2,
    B_e=L0+Q_W, Z=B_e+J/H.

The following conclusions hold along every sequence of hypothetical collisions with even e tending to infinity. The o(1) terms in (1)-(2) are uniform over all common tails, without an upper bound on C.

1. For the weighted beta ratios R_j of A71, every fixed expansion order n>=1 has a uniform logarithmic remainder whenever T/L is sufficiently small and L is sufficiently large:

       log(2^j R_j) = sum_(k=1)^n lambda_(j,k)/L^k
                          + O_n(j T^(n+1)/L^(n+1)),
       |lambda_(j,k)| <= const_k j T^k, 1<=j<=e+3.

   These coefficients are the ordinary fixed-parameter rational beta-series coefficients. In particular, L/L0=1+O(e*2^(-e)) at every large-offset collision.

2. The signed displacement from the rational center satisfies

       0 < Z-L = (1+o(1)) e^2 K^2/(2L0)
               = (1+o(1)) 3 e^2 K/(8*2^e).

   Thus the second correction never vanishes at large-offset collisions, even for arbitrarily large common mass. This is stronger than excluding a vanishing correction only under a Cauchy-radius restriction.

3. Let A=lcm_l(2^l+sigma_l) over the distinct common lengths (A=1 for the empty tail). Necessarily

       liminf A^(3/2) e K/2^(e/2) >= sqrt(2)/9.

   Consequently fixed-support common mass satisfies C=Omega_S(2^(e/2)/e), improving the previous denominator-e^2 loss. The sharper raw-beta lattice from A71, when invoked, gives the unconditional necessary inequality

       liminf A Q1 e^2 K^2/2^e >= 4/(3*2^5*3^7),

   where Q1=lcm(B2,B3/A), B_k=prod_distinct_l (2^l+sigma_l)^min(m_l,k). The former critical branch C=O(e) in the raw-beta argument is excluded by the joint prime-band theorem.

4. For a fixed base rho0 and a fixed nonempty repeated block tau, write rho=rho0+m tau, and K=K0+m k, J=J0+m j_tau, C=C0+m c_tau, k>0. Put z_inf=j_tau/(2k), kappa=k/c_tau. Choose a fixed positive integer D_* clearing B_e+z_inf for all even e and nonnegative m. Every sequence of collisions has the following dichotomy:

   * Outside the exact resonance L=B_e+z_inf,

         liminf e^2 C/2^e >= 8/(3 D_* kappa).

   * On the exact resonance, necessarily J0-z_inf(e+1+2K0)>0. If z_inf<0,

         K ~ sqrt(-4 z_inf/3) * 2^(e/2)/sqrt(e).

     If z_inf=0 and J0>0,

         K ~ sqrt(4 J0/3) * 2^(e/2)/e.

   In particular the resonance is impossible for j_tau>0, or for j_tau=0 and J0<=0. This gives a near-full exponential common-mass lower bound for all repeated blocks of even lengths, arbitrary fixed base, and all repeated blocks with positive total J contribution. It also excludes all intermediate exponential scales outside the two displayed narrow resonance regimes.

5. For a purely transposition common tail, necessarily

       liminf e^2 C/2^e >= 4/9,

   strengthened to 8/9 on e divisible by 4. For a homogeneous common tail of any fixed odd length l>=9, the exact resonance is impossible by a denominator obstruction, so the near-full exponential lower bound of (4) also holds. Homogeneous odd lengths 3,5,7 retain the possible resonance; no exclusion of that branch is claimed.

All conclusions are conditional necessary conditions, not assertions that collision sequences exist. Global odd K=3 resolution remains open.

## 1. Dependencies and normalized collision equation

Use [A71's weighted recurrence and first-order center](weighted-residual-triples-agent71.md), [uniform beta lower bound](exponential-common-tail-agent71.md), [fixed-support coefficient theorem](fixed-support-exponential-agent71.md), [raw-beta lattice](raw-beta-lattice-agent71.md), and [A2's joint prime-band theorem](reverse-band-agent2.md).

For e>=20 the earlier lower bound gives L>T*2^e/36 at every collision. Also

    C/3+2 <= K <= C+2, d<=C+1, T=Theta(e+K), H=Theta(T).

For the upper K bound, the length l contributes l(2^(l-1)-sigma_l)/(2^l+sigma_l) <= l for every l>=2. The lower bound is the same quantity >=l/3. The root of unity transform for F_l puts every complex root of W on the imaginary axis. Alternatively each root satisfies ((1+y)/(1-y))^l=-sigma_l, so its real part is zero. The exceptional value of the ratio -1 corresponds to no finite root. In particular log derivatives on any fixed positive interval obey |(log W)^(h)(y)| <= (h-1)! d/y^h. Nonnegative coefficients give W(1)=1 and y^d<=W(y)<=1 for 0<y<=1.

For x in [0,1] put s(x)=x^2(1-x), t(x)=(1-x)/x. Define the full beta moments

    I_j(L)=int_0^1 s(x)^L W(2x-1) x^(a-j)(1-x)^j dx,
    R_j=I_j/I_0, 0<=j<=e+3.

At admissible integer L and the odd parity condition these are exactly the earlier full beta moments up to a common factor. The near-triple equation is

    1-R_1-2R_2=R_e+R_(e+3).

The earlier recurrence proves the stated lower bound for L. Our analysis below can use real L large; I_j is positive in the uniform regime even if W has odd parity, because its positive local saddle dominates its potentially signed reflected part.

## 2. Uniform expansion, with moving real saddle

We give details of the uniformity since it removes a genuine earlier mass restriction. Let x0=2/3, s0=4/27, I=[x0-1/24,x0+1/24], epsilon=T/L and r=j/T in [0,1]. On I write the phase

    phi(x;epsilon,r) = log s(x)+epsilon [b(x)+r log t(x)],
    b(x)=[log W(2x-1)+a log x]/T.

The integrand is exp(L phi) on I. All fixed orders of derivatives of b are bounded independently of e and rho: for order zero use y^d<=W(y)<=1 and y=2x-1>=1/4; for positive orders use the imaginary-root derivative bound and d/T<=1. The derivatives of log s and log t are bounded on I, and (log s)''=-2/x^2-1/(1-x)^2 is strictly negative. Choose an absolute epsilon0>0 sufficiently small. For |epsilon|<=epsilon0, 0<=r<=1, the phase is uniformly strictly concave, has derivative positive at the left endpoint and negative at the right, and has a unique critical point x_* in an interior subinterval separated from the endpoints. Uniform derivative bounds and the lower bound on |phi''| give bounded derivatives of x_*(epsilon,r) through every fixed order, by implicit differentiation of phi'(x_*)=0. Denote A(epsilon,r)=phi(x_*;epsilon,r). Its parameter derivatives are uniformly bounded too. These statements hold for each individual e,rho, with the same constants.

On [0,1] outside I, the absolute value of the original integrand is at most s(x)^L, since |W(2x-1)|<=1, a-j>=1 and j>=0. There s(x)<=s0 exp(-c0) for an absolute c0>0, by the unique maximum of s. On I, A>=phi(x0)>=log s0-O(|epsilon|). Shrinking epsilon0 if needed, the outside contribution is O(exp(L A-c0 L/2)). Thus the possibly signed integral outside I cannot change the saddle asymptotics. On I outside any fixed neighborhood of x_* strict concavity gives the same type of exponential bound.

For completeness a uniform local Laplace expansion follows from a real Morse coordinate, not from a formal application with constants depending on the polynomial degree. For x near x_* define

    z=(x-x_*) sqrt(2 int_0^1 (1-u)(-phi''(x_*+u(x-x_*))) du).

Then phi=A-z^2/2 exactly by Taylor's formula with integral remainder. Uniform bounds on derivatives and a uniformly positive lower bound on -phi'' give a fixed neighborhood on which dz/dx is bounded above and bounded away from zero. The inverse x(z;epsilon,r) and its fixed orders of derivatives in z,epsilon,r are uniformly bounded there by implicit differentiation. A fixed symmetric interval |z|<=delta is in all these inverse domains. Its complement in I is exponentially negligible by concavity. Expand dx/dz on this symmetric interval through degree 2n+1, with remainder O_n(|z|^(2n+2)). Odd powers integrate to zero, Gaussian moments of even powers give the coefficients, and the remainder is O_n(L^(-n-3/2)). The same estimates hold after replacing the finite Gaussian limits by the whole real line in each polynomial term. Consequently

    I_j = exp(L A(epsilon,r))*L^(-1/2)
          [C0(epsilon,r)+sum_(h=1)^n C_h(epsilon,r)/L^h
                              +O_n(L^(-n-1))].

C0 is bounded above and uniformly away from zero, and each C_h is a finite derivative expression in the inverse coordinate; all fixed parameter derivatives of C_h are uniformly bounded. Taking real logarithms (I_j>0 for L sufficiently large) gives

    log I_j = L A(epsilon,r) - (log L)/2
                + B_0(epsilon,r)+sum_(h=1)^n B_h(epsilon,r)/L^h
                +O_n(L^(-n-1)),

where the B_h have the same uniform smoothness bounds.

Subtract the j=0 expression. At epsilon=0 the phase is independent of r, so A and every B_h are independent of r there. For the difference A(epsilon,r)-A(epsilon,0), Taylor expand in epsilon through order n+1. The remainder is O_n(r |epsilon|^(n+2)), by applying the integral Taylor remainder to the r derivative and integrating from 0 to r. Its first-order coefficient is r log t(x0)=-r log 2, since phi'(x0;0,r)=0. After multiplication by L its leading term is -j log 2; the coefficient of L^(-k), k>=1, is O_k(r T^(k+1))=O_k(j T^k), and the remainder is O_n(j T^(n+1)/L^(n+1)).

For B_h(epsilon,r)-B_h(epsilon,0), including h=0, expand through epsilon order n-h. Its remainder divided by L^h is O_n(r T^(n-h+1)/L^(n+1)), dominated by the same required remainder. Its coefficient of L^(-k) is O_k(r T^(k-h))<=O_k(j T^k). The O_n(L^(-n-1)) logarithm remainder is also dominated because j>=1 and T>=1. This proves Statement 1. No control of W on a complex disk in the reciprocal parameter is needed.

For fixed e,rho,j, I_j/I_0 is a rational function of L by the exact beta evaluation for a polynomial W; hence the coefficients of the just-derived expansion agree with its fixed-parameter Taylor series at 1/L=0 by uniqueness of asymptotic coefficients. In particular A71's exact first coefficient applies:

    lambda_(j,1)=q_j=j(3j+1-2a-4K)/4.

The identity may also be checked from the first moving-saddle terms; the exact diagnostic below uses rational beta products rather than a numerical fit.

## 3. Uniform signed root correction

Write x=1/L and use the exact A71 normalization

    1-R_1-2R_2 = (3H/4)x g(x),
    R_e+R_(e+3)=(9/8)2^(-e) f(x),
    g(0)=f(0)=1, F=g/f,
    L=L0 F(1/L) at a collision.

Here the variable x is now reciprocal length, not the integration variable of Section 2. Statement 1 with n=3 for j=1,2, exponentiated and divided by (3H/4)x, gives

    g=1+g1/L+g2/L^2+O(T^3/L^3),
    g1=O(T), g2=O(T^2).

Indeed the weighted leading linear coefficient is 3H/4, using the exact q_j; the O(T^4/L^4) remainder becomes O(T^3/L^3) since H=Theta(T). For j=e,e+3 use the logarithm expansion through order two; at collision eT/L=O(e 2^(-e)) tends to zero, so

    f=1+f1/L+f2/L^2+O(e^3 T^3/L^3),
    f1=O(eT), f2=O(e^2 T^2).

Thus

    F=1+c/L+h2/L^2+O(e^3 T^3/L^3),
    c=g1-f1, h2=g2-g1 f1+f1^2-f2.

All constants are absolute. Substituting into L=L0 F yields L/L0=1+O(e 2^(-e)), followed by Delta=L-L0=O(eT). Re-expand 1/L about 1/L0: first Delta=c+O(e^2 T^2/L0), then

    L=Z+D2/L0+O(e^3 T^3/L0^2),
    Z=L0+c, D2=h2-c^2=g2+g1 f1-g1^2-f2.

For q=q_e=e(e-7-4K)/4, q_(e+3)=q+O(T). Statement 1 bounds the second log coefficient by O(e T^2), so exponentiation and the weights 8/9,1/9 give

    f1=q+O(T), f2=q^2/2+O(e T^2),
    D2=-q^2/2+O(e T^2).

By the joint prime-band theorem, every large-offset collision has C>e^2/(16 log e). Hence K/e tends uniformly to infinity; q=-(1+o(1))eK, T=Theta(K), H=(2+o(1))K. We get D2=-(1+o(1))e^2 K^2/2. The error in the expansion for L, relative to |D2|/L0, is O(eT/L0)=O(e 2^(-e)). This proves Statement 2, in particular strict Z>L for all sufficiently large e. Notice that C may exceed any exponential in e: only the relative scale T/L enters the estimates. The prior second-correction critical regime K approximately e/4 is excluded outright by the prime-band theorem.

For the exact center c we use the formula in A71's weighted residual-triple manuscript. Writing w_i=W^(i)(1/3)/W(1/3), ell_2=w_2-w_1^2, its coefficient simplifies to

    c=-e^2/4+(K+3/4)e-2K/3+8ell_2/27-2+J/H.

The additive expression for J is the one in Statement 1's notation. The exact diagnostic verifies this identity against the beta rational function directly.

## 4. Denominator consequence

Let A be as in Statement 3. For each length l, with p_l=2^l+sigma_l, the contributions to K and ell_2 are

    K_l=l(2^(l-1)-sigma_l)/p_l,
    ell_(2,l)=(9l(l-1)/4)(2^(l-2)+sigma_l)/p_l - (9/4)K_l^2.

The y factor contributes K=2 and ell_2=-9. Thus AK, AH, 4 A^2 ell_2 are integers. Also A^3 J is integral from the explicit J_l formula, since 2^l is divisible by 4 for all l>=2. For even e it follows term by term that 54 A^2 B_e is integral. Write z=L-B_e. Then

    54 A^3 H (Z-L) = 54 A^3 (J-z H)

is an integer, strictly positive by Statement 2. Moreover that statement gives

    H (Z-L)=(1+o(1)) 3 e^2 K^2/2^(e+2).

Therefore liminf A^3 e^2 K^2/2^e >= 4/(54*3)=2/81, as claimed. If the sharper raw-beta lattice 2^5 3^7 Q1 A H Z in Z is used, then its corresponding clearing factor on H(Z-L) yields the second bound of Statement 3. No hypothesis that Z is nonintegral is required: equality Z=L is itself impossible.

## 5. Repeated-block dichotomy and near-full exponential lower bounds

For fixed rho0,tau, K and J are exactly affine in m; ell_2 is additive as a logarithmic derivative. Thus B_e+z_inf has a fixed denominator D_*, regardless of m,e (even e). The exact cancellation

    H[Z-(B_e+z_inf)] = J0-z_inf(e+1+2K0)

follows from J=J0+m j_tau, H=e+1+2K0+2mk. Its numerator is O(e), whereas H/e tends to infinity by the prime-band mass bound. Thus Z-(B_e+z_inf)=o(1) uniformly in m along collision sequences.

Put B=B_e+z_inf. Since L is an integer and B belongs to the fixed grid, either B=L exactly or |B-L|>=1/D_*. In the latter branch, B-L=(Z-L)+o(1)>-o(1) by Statement 2, so B-L>=1/D_* for sufficiently large e. Therefore Z-L>=1/D_*-o(1). Substitution into Statement 2 and K/C tending to kappa gives the displayed lower bound outside the resonance.

On B=L, the positive quantity H(Z-L) is exactly J0-z_inf(e+1+2K0). If z_inf>0 this is eventually negative, a contradiction. For z_inf=0 and J0<=0 it is nonpositive, again impossible. Otherwise compare its affine or constant value with (1+o(1)) 3 e^2 K^2/2^(e+2), proving the two stated asymptotic scales. Every even cycle has positive J_l: z_l<0 and (3l+1)z_l-3l+1<0. Odd cycles l>=3 have negative J_l. Thus all-even repeated blocks satisfy the strict positive case, as do mixed blocks with positive sum.

For only transpositions, W=y^n, n=C/2+1, K=2n, ell_2=-9n, J=12n, z_inf=3, kappa=1, and

    B=2^(e+1)(e+1+4n)/3 -e^2/4 +(2n+3/4)e-4n+1.

This belongs to (1/6)Z for even e, and (1/3)Z when e is divisible by 4. The resonance is impossible as z_inf>0. Statement 5 follows with D_*=6 or 3.

For a homogeneous odd length l and empty base, A=2^l+1 and z_inf=J_l/(2K_l). Its exact value is

    z_inf = [3 l 2^(l-3) ((3l+1)-(3l-1)2^l)]
                        / [(2^l+1)^2 (2^(l-1)-1)].

Write M=2^(l-1)-1. Since gcd(M,2^l+1)=3, any prime p>=5 dividing M does not divide 54 A^2. The numerator bracket is congruent to -3(l-1) modulo M. If 54 A^2 z_inf were integral, the non-3 part of M would have to divide l(l-1), including full prime powers. For odd l, v_3(M)=1+v_3(l-1): this follows from v_3(4^u-1)=1+v_3(u) by the binomial theorem (multiplication of u by 3 raises the valuation by one, and multiplication by an integer coprime to 3 leaves it unchanged). Hence 3^v_3(M)<=3(l-1), so the integrality would require

    2^(l-1)-1 <= 3 l (l-1)^2.

This fails at l=15 and then all larger odd l: multiplying the left exponential by four on each two-step increase dominates the factor on the right, since l+2<=2l and (l+1)^2<=2(l-1)^2 for l>=15. For l=9,11,13, the exact reduced z_inf fractions respectively are -10496/30685, -1863168/14461159, -11804672/261042635; their denominators have factors 85,31,35 respectively outside 54 A^2. Thus for every odd l>=9, B_e lies in (1/(54A^2))Z but z_inf does not. In particular B_e+z_inf cannot be an integer, so exact resonance is impossible. The same denominator test does not exclude l=3,5,7, or an arbitrary fixed base introducing extra denominator factors.

## 6. Reproduction, rigor and scope

[Exact Python diagnostic](../sims/check_uniform_saddle_agent2.py) computes rational Taylor coefficients through degree three using the signed common-subset polynomial and elementary beta ratio products. It checks 180 exact series, first-order centers and integer grids; 49 odd homogeneous denominator identities; 294 transposition grid cases. On the synthetic real length scale L=T*2^e it also evaluates the exact F rational function for a sample of the series cases, observing maximum normalized second-order remainder below 0.008 (a diagnostic, not the proof of uniformity). [Lean arithmetic core](../sims/DesaiUniformSaddleAgent2.lean) compiles eight identities and inequalities: first log and second root coefficients, center simplification, clearing algebra, repeated-block residue, shared divisor and numerator congruence, exponential induction. Standard axioms only. The analytic Laplace theorem, exact beta correspondence, and full denominator deductions are written proofs, not end-to-end Lean verified.

The new uniform all-order expansion avoids the radius restriction T^2/L<<1 that blocked the previous approach for very large common mass. The joint prime-band theorem supplies K/e->infinity, giving a uniform strictly signed correction; the rational repeated-block limit then upgrades the exponential exponent from 1/2 to 1 in the positive-residue and nonresonant homogeneous cases. Independent review and external priority pending. The resonance windows for negative or zero residue blocks, large masses beyond these lower bounds, bounded e with unbounded C, and general odd K=3 remain open.
