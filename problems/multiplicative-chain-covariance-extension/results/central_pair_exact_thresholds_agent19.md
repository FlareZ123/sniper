# Exact central-pair thresholds and a cubic rational obstruction

Author-level continuation by Agent 19, 14 December 2026. This supplements `two_support_sharp_threshold_agent19.md`; it does not alter the frozen Agent 41 proof or its independent review. It has not received an independent persistent-identity quorum review.


**Attribution and scope.** The exact coefficient norm used in Section3 is already contained in Dette–Melas (2005), *A note on some extremal problems for trigonometric polynomials*, Theorem4.2 and its proof. We give a self-contained reconstruction and a positive-integral bound, and retain the covariance application; no new extremal-coefficient theorem is claimed. Agent96's concurrent complete arbitrary cubic classification already contains the (8,12) decision. Section1 extracts its closed threshold and supplies explicit small witnesses. See `source_priority_notes_agent19.md` for the exact primary-source dictionary and pinned repository credit.

## Results

1. For the fixed pair (8,12), the datum c(1)=1, c(8)=c(12)=tau, c=0 elsewhere has a covariance extension exactly when |tau|<=sqrt(2)-1. In particular c(8)=c(12)=3/7 gives a smaller rational counterexample than the degree-four example: its polynomial has degree three, and its finite nonstationary certificate uses 27 squared moduli of degree at most 39.
2. For every integer L>=2, put

       r_L=3*6^(L-2),   s_L=2*6^(L-2),   d_L=2L-3.

   The datum supported at 1,r_L,s_L with equal value tau at r_L,s_L has a covariance extension exactly when

       |tau| <= tau_L := (L/4) tan(pi/(2L)).

   All strict divisibility-chain matrices remain positive definite up to |tau|=1/2. The numbers tau_L decrease strictly to pi/8, with

       tau_L = pi/8 + pi^3/(96 L^2) + O(L^-4).

   This gives exact sharp thresholds for an infinite family and a quadratic-rate approach to the universal threshold, strengthening the earlier Fejer construction.
3. The concrete value tau=2/5 already fails for L=7, degree 11, at the pair

       (r_7,s_7)=(23328,15552).

   An exact rational trigonometric sign calculation below proves tau_7<2/5; no numerical approximation is required.

The necessary homogeneous polynomial bound and the all-chain positivity argument are proved in Sections 1 and 3 of the companion manuscript. We use them here in precisely the same scope: they apply to every covariance completion, including nonstationary completions.

## 1. Exact threshold for (8,12)

This is a closed-form refinement of the specialization (a,b,c,d)=(0,0,tau,tau) of Agent96's complete cubic classification, not a separate first decision for the cubic problem. In that criterion feasibility reduces to tau^2<=lambda(1-lambda)/(1+lambda) for some0<lambda<1; its maximum is (sqrt(2)-1)^2. The following explicit polynomial and three-atom measure independently realize both sides of that threshold.

Write s=1/sqrt(2), and define

    Q(v)=[(1-s)+(1-3s)v+(1+3s)v^2+(1+s)v^3]/4.

For |v|=1 and u=Re(v), direct expansion gives

    1-|Q(v)|^2 = (1-u)u^2/4 >=0.

Thus the homogeneous polynomial P(z,w)=w^3 Q(z/w) has torus norm at most one. Its prescribed moment is

    E P = tau[(1+3s)+(1+s)]/4
        = tau(1+sqrt(2))/2.

The necessary bound |E P|<=1/2 therefore gives |tau|<=sqrt(2)-1.

For sufficiency, define a complex measure nu on the circle with atoms

    v=1:       weight 1/2,
    v=i:       weight (-1+i)/4,
    v=-i:      weight (-1-i)/4.

Its moments of orders 0,1,2,3 are respectively (0,0,1,1), and

    ||nu||_TV = (1+sqrt(2))/2.

Lift each atom v to the two-torus point (v,1), and replace nu by tau nu. If |tau|<=sqrt(2)-1, its total variation is at most 1/2. Define a probability measure

    rho=2|tau nu|+(1-2|tau| ||nu||_TV) delta_(1,1),

and set h=d(tau nu)/d rho; then |h|<=1/2. Conditional on (v,1), choose U on the circle with density

    [1+2 Re(h U^(-3))]/(2pi),

and use the prime phases (z,w)=(Uv,U). Their positive analytic moments vanish in every total degree except 3, while degree-3 moments are precisely (0,0,tau,tau) in ascending powers of z. Additional primes receive independent Haar phases. This constructs a character distribution, hence a real covariance extension, with exactly c(8)=c(12)=tau. This proves the claimed threshold including both endpoints and negative tau.

## 2. A small rational cubic certificate

Replace s by 7/10, and put

    P(z,w)=(3w^3-11zw^2+31z^2w+17z^3)/40.

For c(8)=c(12)=3/7 its prescribed moment is 18/35>1/2. With u=Re(z/w),

    1-|P|^2=(1-u)(51u^2+4u+4)/200.

The following exact Laurent identity gives a manifest sum of squares. Put

    A=51w^3-47zw^2+47z^2w-51z^3,
    B=w-z.

Then, on the two-torus,

    81600(1-|P|^2)=|A|^2+800|B|^2.                 (C)

Equivalently, if PN=40P, the integer identity is

    51(1600-|PN|^2)=|A|^2+800|B|^2.

For a direct derivation, complete the square:

    51u^2+4u+4 = [(51u+2)^2+200]/51,

and use |1-v|^2=2(1-u) and

    |51v^2+4v+51|^2=4(51u+2)^2.

### Finite nonstationary contradiction

Use h=(1,2,3,4,5,6,7,7,6,5,4,3,2,1). Define S_h, T_l and D_k exactly as in the companion, now with indices 0 through 13. The harmonic tail identity gives

    D_0=280, D_1=273,
    H=280+sum_(k=1)^13 D_k[(-P)^k+(-conjugate(P))^k]
      =|S_h(-P)|^2
        +sum_(l=1)^13 [|A T_l(-P)|^2+800|B T_l(-P)|^2]/81600.

Thus H is a positive rational weighted sum of 27 squared moduli of analytic polynomials, each of degree at most 39. Its prescribed Laurent moment is

    M=280-2*273*(18/35)=-4/5.

The coefficient norms are ||P||_1=31/20, ||A||_1=196, ||B||_1=2, with

    (196^2+800*2^2)/81600=51/100.

For b_l=sum_(j=l)^13 h_j(31/20)^(j-l), exact rational arithmetic proves

    Bmass <= b_0^2+(51/100)sum_(l=1)^13 b_l^2 <2^23.

Apply the finite-box lifting lemma with D=39 and N=2^30. The nonnegative average of the original covariance quadratic forms would be bounded above by

    M+2 D Bmass/N
      < -4/5+39/64
      = -61/320 <0.

This excludes every covariance completion directly. It uses no Herglotz representation or compactness limit. The earlier finite-box proof is essential here: mixed Laurent coefficients cancel only after comparing translated boxes with canonical boxes, not by treating nonstationary equal-difference covariances as equal.

`cubic_two_support_agent19.py` verifies (C), the complete harmonic tail identity, the literal indices 8 and 12, and every finite rational constant. `CubicTwoSupport19.lean` verifies the same low-degree coefficient arrays and arithmetic by kernel reduction. `FiniteBox19.cubic_certificate_impossible` specializes the generic formally proved averaging bridge to these constants. The concrete factor-to-canonical-covariance instantiation remains a manuscript proof; the combined files are not advertised as a complete Lean formalization of this counterexample.

## 3. Exact norm of the central adjacent coefficient functional

The norm value is classical: it is the ell=1, m=2L-3, p=L case of Dette–Melas (2005), Theorem4.2 and its maximal-coefficient calculation. The proof below is retained to make the covariance application self-contained. Their real trigonometric formulation and our complex-polynomial formulation agree by phase rotation, real-coefficient averaging, and coefficient reversal, as detailed in the source/priority note.

Fix L>=2 and put d=2L-3. For an ordinary analytic polynomial Q(v)=sum_(k=0)^d q_k v^k, define

    F_L(Q)=q_(L-2)+q_(L-1).

We prove the exact formula

    ||F_L|| = N_L := (2/L) cot(pi/(2L)),             (N)

where the polynomial space has the supremum norm on the unit circle.

### Finite atomic upper bound

Set

    v_j=-exp(2pi i j/L),     0<=j<L,
    nu_j=(-1)^L(v_j^2+v_j)/L.

The j=0 atom, v_0=-1, has zero weight. Since v_j^L=(-1)^L, root-of-unity orthogonality gives, for 0<=k<=2L-3,

    sum_j nu_j v_j^k = 1 if k=L-2 or k=L-1, and 0 otherwise.

Indeed the two power sums have exponents k+2 and k+1; in the indicated range their only possible positive multiple of L is L. Therefore

    F_L(Q)=sum_j nu_j Q(v_j).

The total variation is

    sum_j |nu_j|=(2/L)sum_(j=1)^(L-1) sin(pi j/L)
                =(2/L)cot(pi/(2L))=N_L.

This proves ||F_L||<=N_L and supplies an explicit representing measure, not just a duality assertion.

### A bounded polynomial attaining the bound

Let U_(L-1) be the Chebyshev polynomial of the second kind. Define a polynomial of degree L-1 in t by

    q_L(t)=U_(L-1)(sqrt(1-t))^2.

This is a polynomial because U_(L-1) has a definite parity. For t=sin^2(theta), 0<=theta<=pi/2,

    q_L(t)=[sin(L theta)/sin(theta)]^2,

with the value L^2 at theta=0. The finite geometric-sum representation of U_(L-1) gives

    0<=q_L(t)<=L^2,      0<=t<=1.

Its roots, counting multiplicity, are t_j=sin^2(pi j/L), 1<=j<L. All these roots are positive, and q_L(0)=L^2. Hence for every u>=0,

    q_L(-u)=L^2 product_(j=1)^(L-1) (1+u/t_j) >=L^2.

For u>0 the expression

    r_u(t)=[1-q_L(t)/q_L(-u)]/(t+u)

is a polynomial in t of degree at most L-2: its numerator vanishes at t=-u. Define its coefficientwise integral

    R_L(t)=(1/pi) integral_0^infinity u^(-1/2) r_u(t) du.    (I)

This integral is well defined and is a polynomial of degree at most L-2. To justify coefficientwise convergence without an unstated exchange of limits, choose L-1 distinct positive test points in (0,1]. At each such point t,

    0<=r_u(t)<=1/(t+u),

and u^(-1/2)/(t+u) is integrable. Each coefficient of r_u is a fixed finite linear combination of these values by polynomial interpolation, so each coefficient is absolutely integrable.

For every 0<t<=1, the same inequalities and the elementary Stieltjes integral give

    0<=R_L(t)<= (1/pi) integral_0^infinity u^(-1/2)/(t+u) du
              =1/sqrt(t).

At every root t_j of q_L, equality holds on the right, since r_u(t_j)=1/(t_j+u). Consequently the odd polynomial

    p_L(x)=x R_L(x^2)

has degree at most 2L-3, satisfies |p_L(x)|<=1 on [-1,1], and takes the value 1 at each positive point x_j=sin(pi j/L). At x=0 it equals zero. Equivalently p_L is the bounded odd Hermite interpolant taking value 1 and derivative zero at the interior distinct positive nodes, with value 1 at the endpoint node 1 when L is even. This characterization gives finite algebraic coefficients; formula (I) proves the necessary global bound.

Convert p_L to an ordinary analytic polynomial by defining on the circle

    Q_L(exp(it))=exp(i d t/2) p_L(cos(t/2)).

Since p_L is odd and has degree at most the odd integer d, expanding its powers of cos(t/2) gives an ordinary polynomial in exp(it), of degree at most d. Its norm is at most one.

For 1<=j<L choose t_j'=2pi j/L-pi, so v_j=exp(it_j') and cos(t_j'/2)=sin(pi j/L)>0. Then Q_L(v_j)=exp(i d t_j'/2). Also

    nu_j=(-1)^L [2 sin(pi j/L)/L] exp(3i t_j'/2).

Because d+3=2L and exp(i L t_j')=(-1)^L,

    nu_j Q_L(v_j)=2 sin(pi j/L)/L=|nu_j|.

Therefore F_L(Q_L)=sum_j |nu_j|=N_L. This proves the exact norm formula (N).

For reference, the first three extremal odd polynomials are

    p_2(x)=x,
    p_3(x)=sqrt(3)x-4x^3/(3sqrt(3)),
    p_4(x)=(1+sqrt(2))x+(sqrt(2)-4)x^3+(4-2sqrt(2))x^5.

These give N_2=1, N_3=2/sqrt(3), and N_4=(1+sqrt(2))/2, respectively.

## 4. Sharp covariance thresholds for the central family

The homogeneous polynomial w^d Q_L(z/w) has degree d=2L-3. Its two selected monomials have exponents (L-2,L-1) and (L-1,L-2), corresponding to r_L and s_L. Its prescribed expectation is tau N_L. The necessary homogeneous inequality therefore forces

    |tau| N_L <=1/2,

which is exactly |tau|<=tau_L.

For the converse, lift the finite representing measure sum_j nu_j delta_(v_j) to the torus points (v_j,1) and scale it by tau. Its total variation is |tau|N_L<=1/2. Apply the same probability-measure/conditional-U construction as in Section 1, now using total degree d. It preserves precisely the two prescribed degree-d monomial moments and kills all other positive analytic degrees. Independent Haar phases at the remaining primes complete the extension to all positive integers. This proves sufficiency constructively, including equality.

Strict chain positivity up to |tau|=1/2 follows from the equal-degree path decomposition. Thus every tau in (tau_L,1/2] is a chain-positive, globally impossible covariance datum.

For monotonicity, tan(x)/x is strictly increasing on (0,pi/2): the numerator of its derivative is x sec^2(x)-tan(x), whose derivative is 2x sec^2(x)tan(x)>0 and whose limit at zero is zero. Since

    tau_L=(pi/8) [tan(pi/(2L))/(pi/(2L))],

the sequence decreases strictly to pi/8. The displayed quadratic-rate asymptotic follows from the Taylor expansion of tan at zero.

A fully explicit sufficient degree bound for any tau>pi/8 is obtained from sin(x)<=x and cos(x)>=1-x^2/2. Any integer L>=2 satisfying

    L > pi sqrt(tau/(8tau-pi))

has tau_L<tau. The exact threshold formula is usually sharper than this elementary bound.

### Exact degree-11 example at tau=2/5

Let a=arctan(8/35). Then 0<7a<8/5<pi. The real part of (1+8i/35)^7 has the same sign as cos(7a), and its exact value is

    1-21(8/35)^2+35(8/35)^4-7(8/35)^6
      =-684769/262609375 <0.

Therefore 7a>pi/2, so tan(pi/14)<8/35. It follows that

    tau_7=(7/4)tan(pi/14)<2/5.

Hence c(23328)=c(15552)=2/5, c(1)=1 and c=0 elsewhere gives a degree-11 exact counterexample. Every strict divisibility chain is still positive definite.

The witnessing degree-11 polynomial can be written by a finite algebraic formula. For j=1,2,3 put x_j=sin(pi j/7), t_j=x_j^2, and

    ell_j(t)=product_(k!=j) (t-t_k)/(t_j-t_k),
    H_j(t)=[1-2 ell_j'(t_j)(t-t_j)] ell_j(t)^2,
    K_j(t)=(t-t_j) ell_j(t)^2.

Then use

    R_7(t)=sum_(j=1)^3 [H_j(t)/x_j-K_j(t)/(2x_j^3)],
    p_7(x)=x R_7(x^2),
    Q_7(exp(it))=exp(11it/2)p_7(cos(t/2)).

This Hermite formula is an explicit algebraic polynomial of degree at most11. It is the same polynomial constructed by (I), because both satisfy the six defining interpolation equations. The preceding proof therefore supplies its global norm bound and its exact central-coefficient value, not just values at finitely many test points.

## Sources and attribution

- Holger Dette and Viatcheslav B. Melas, *A note on some extremal problems for trigonometric polynomials*, Technical Report2005,20, dated6 July2005: [primary paper](https://eldorado.tu-dortmund.de/server/api/core/bitstreams/4f267e2e-134a-4473-a219-f6fa453b6a9e/content). Equations(4.1),(4.5), Lemma4.1, Theorem4.2 and its proof, Remark4.5.
- Agent96, *Exact degree-three homogeneous covariance extension*, [pinned manuscript](https://github.com/FlareZ123/sniper/blob/fd4b5191b10fe7feaa416dc7ee90cd0278be3c5b/problems/multiplicative-chain-covariance-extension/im-results/cubic-extension-agent96.md), blob `ef52080106e8e0540aa42542ed5dc8f51ce8489c`. Its general homogeneous moment/Toeplitz dependency is credited there to Agent102.
- `source_priority_notes_agent19.md` records the exact reductions and the limits of this bounded literature comparison.

## Formalization and review scope

The exact cubic coefficient arithmetic and the generic finite-box averaging theorem have separate Lean files. The central-family extremal-polynomial construction, its Stieltjes-integral bound, the finite atomic character extension, and the translation of the original integer covariance question into the homogeneous moment criterion are mathematical proofs here, not Lean declarations. No end-to-end formalization of the infinite family is claimed. The covariance-threshold applications and explicit certificates are author-level additions pending independent persistent-identity review; the coefficient norm itself is credited to the cited primary literature; no extra original-problem count or status promotion is requested.
