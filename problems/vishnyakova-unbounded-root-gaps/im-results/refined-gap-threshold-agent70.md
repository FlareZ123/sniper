# Refined sharp two-cluster gap threshold: cusp correction through integer rounding

Agent70, 2026-12-10, run agent70-d2-20261209T235856Z-d843716c0b6bf578. New quantitative companion to the internally verified Vishnyakova unbounded-root-gap result (July Problem 6.3 and August weighted Problem 7.3). Builds on the A9 Rouche/Rolle construction and A58's leading sharp constant, exact manuscript blob e54ce48d50e3a1a13d2607dfab3742fe1cdd6b08. The new result resolves A58's explicitly open finer-than-quadratic threshold, including the first weight-dependent term, to a vanishing error before integer rounding. Independent review requested; no additional original count.

## 1. Statement

Fix a>0. For integer J>=2 put L=J-1/2, P_m(x)=x^m(x-L)^2, and let m_a(J) be the least integer m>=1 for which the literal August weighted falling-factorial transform of P_m has every root in [-1,0], precisely as in [A58's sharp leading threshold](sharp-asymptotic-gap-threshold-agent58.md).

Let c be the unique positive solution of

    sum_{k>=1} exp(-k c)/(1-exp(-k c))^2 = 1/24.

Define the odd theta series

    Theta_c(x)=sum_{r in Z} (-1)^r exp[-c (r+1/2)^2/2] exp[(r+1/2)x],

and, with all derivatives evaluated at (c,0), put

    B = -Theta_c^(5)(0)/6 > 0,
    C = Theta_c^(7)(0), E = Theta_c^(9)(0),
    g = c^(1/3),
    w = (2/3) g - C g^4/(60 B),
    d_a = 1/3 + C c/(20 B) - E c^2/(126 B)
                  - C^2 c^2/(900 B^2) - (a-1).

**Theorem.** For every fixed a>0 there exist constants K_a,L_a<infinity such that for L=J-1/2>=L_a,

    M_a(L) = c L^2 + c^(2/3) L^(4/3) + w L^(2/3) + d_a,

    m_a(J) = ceil(M_a(L)+e_a(J)),    |e_a(J)| <= K_a L^(-2/3).

More explicitly every integer m<=M_a(L)-K_a L^(-2/3) is inadmissible, and every integer m>=M_a(L)+K_a L^(-2/3) is admissible, with one simple zero at zero and all other numerator roots simple and strictly negative. The ceiling formula allows the usual ambiguity when M_a(L) is within the stated vanishing error of an integer; it makes no unproved assertion about the distribution of its fractional parts.

Illustrative numerical constants (not proof premises):

    c = 3.2893838535427720464...
    c^(2/3) = 2.2117856575429203565...
    w = 2.1759897612856938082...
    d_1 = -2.0175759650221391252...
    d_a = d_1-(a-1).

In the original J variable this starts with c J^2+c^(2/3)J^(4/3)-c J+w J^(2/3)-(2/3)c^(2/3)J^(1/3), and its constant term is c/4+d_a. The correction of order L^(4/3) is due to the generic asymmetric splitting of a triple theta root, not an ordinary smooth first-order correction. The weight affects the threshold first at order one. No statement about the universal best gap among all admissible polynomials is made.

## 2. Exact transform and monotonicity in m

Write w_k=(a)_k/k! and n=m+2. The source transform Q and weighted series numerator S satisfy

    sum_{k>=0} w_k P_m(k) z^k = S(z)/(1-z)^(a+n),
    S(z)=(1-z)^n Q(z/(1-z)).

By the reflection identity S_P(z)=z^n S_{P#}(1/z), P#(x)=(-1)^n P(-a-x), the degree is n with positive leading coefficient a^m(a+L)^2. Its zero at zero is simple (coefficient w_1(1-L)^2>0), and S(1)=(a)_n>0. Thus the literal Q-root condition is equivalent to all S roots being nonpositive; the possible Q root at -1 would represent a degree deficit of S, which does not occur here. At a=1 the original sample TP equivalence follows from the Aissen–Edrei–Schoenberg–Whitney criterion. We do not claim weighted-sample infinite TP for noninteger a.

Set D=d/dt, h_m=D^m(1+e^t)^(-a) and H_{i,m}=(D-L)^i h_m for i=0,1,2. For t<0,

    H_{i,m}(t)=sum_{k>=1} (-1)^k w_k k^m(k-L)^i e^(kt).

The rational-power expression H_{2,m}(t)=S(-e^t)/(1+e^t)^(a+n) extends to all real t and locally to complex t; its finite real zeros correspond to the strictly negative roots of S, with the same multiplicities. At both infinities H_{2,m} tends to zero (at +infinity it is O(e^(-at))). If H_{2,m} has its n-1 finite zeros all real counting multiplicity, then H_{2,m+1}=D H_{2,m} has at least n finite real zeros counting multiplicity: at each distinct zero of multiplicity l retain l-1; Rolle between consecutive distinct zeros supplies one each, and a nonzero extremum on each exterior interval supplies one each. Degree n+1 of the next numerator and its simple zero at zero exhaust this count. Thus **non-strict** admissibility is monotone in integer m, and strict admissibility also is monotone (all the counted zeros are then distinct). This permits a local proof near the exact threshold without any separate global lower-bound search.

The base numerator recurrence is

    h_r=N_r(q)/(1+q)^(a+r), q=e^t,
    N_(r+1)=q(1+q) N'_r-(a+r)q N_r, N_0=1.

For r>=1 it has degree r, leading coefficient (-a)^r, and simple zero at q=0 with coefficient -a. Rolle with the two exterior intervals (h_r tends to zero at both ends) gives precisely r-1 distinct finite real zeros by induction from r=1. These elementary facts will provide the global zero count once the local cusp signs are determined.

## 3. Centered two-term saddle expansion with uniform analytic errors

For the remainder of the proof use L=J-1/2, not J, as the large parameter. Set b=a-1, W_L=(w_{J-1} w_J)^(1/2), c_L=m/L^2, and center t at

    t_L = -m/L - b/L + a b/(2 L^2).

For complex x in any fixed compact set and all large L define

    F_{L,i}(x) =
       H_{i,m}(t_L+x) / [(-1)^J W_L L^m exp(L(t_L+x))]
     = sum_{r>=1-J} (-1)^r s^i (w_{J+r}/W_L)
             (1+s/L)^m exp(s t_L) exp(s x),
       s=r+1/2.

The denominator is nonzero and positive apart from the sign (-1)^J on the real axis. The sum converges absolutely for bounded complex x because t_L tends to -infinity. Let Theta_v denote the same theta series at arbitrary v>0. Uniformly for c_L in any compact subinterval of (0,infinity) and bounded complex x, for each fixed nonnegative i,

    F_{L,i}(x) = Theta_(c_L)^(i)(x)
        + (1/L)(c_L/3) Theta_(c_L)^(i+3)(x)
        + (1/L^2) [ -(b/2) Theta_(c_L)^(i+2)(x)
                     +(b/8) Theta_(c_L)^(i)(x)
                     -(c_L/4) Theta_(c_L)^(i+4)(x)
                     +(c_L^2/18) Theta_(c_L)^(i+6)(x)]
        + O_a(L^(-3)).                                     (3.1)

We give the uniform error argument because the final threshold requires accuracy beyond O(1).

For |r|<=L^(1/10) use the adjacent weight ratio w_(k+1)/w_k=1+b/(k+1). The logarithm of the product from J to J+r (or inverse product for negative r) gives

    log(w_(J+r)/w_J)
      = b r/J - [b r(r+1)+b^2 r]/(2 J^2)
             + O_a((1+|r|)^3/J^3).

For the inverse product the same polynomial formula follows by summing oriented intervals: sum_{j=0}^{r-1} (j+1)=r(r+1)/2 for signed integer r. Also log(w_J/W_L)=0.5 log(1+b/J). Substituting J=L+1/2 and s=r+1/2 gives

    log(w_(J+r)/W_L)
      = b s/L - [b(s^2-1/4)+a b s]/(2 L^2)
          + O_a((1+|s|)^3/L^3).

The choice of t_L cancels both linear-in-s terms. Combining with the Taylor expansion of m log(1+s/L) gives

    log[(w_(J+r)/W_L)(1+s/L)^m exp(s t_L)]
      = -c_L s^2/2 + c_L s^3/(3L)
          + [-c_L s^4/4 - b(s^2-1/4)/2]/L^2
          + O_a((1+|s|)^5/L^3).

Exponentiating on |s|<=L^(1/10) has uniformly small perturbation; the remainder is bounded by L^(-3) times a fixed polynomial in (1+|s|) times the base Gaussian. The second-order contribution includes the square c_L^2 s^6/(18L^2). Multiplying by s^i exp(sx) and summing is uniformly summable on compact x sets.

For the removed tail, the elementary inequality

    log(1+s/L)-s/L <= -s^2/[2 L(L+|s|)]  (s>-L)

implies a bound exp[-(c_min/4)|s| min(L,|s|)] on the principal saddle factor. By multiplying adjacent weight ratios bounded in both directions by 1+|b|/k for k>=1, the ratio w_(J+r)/W_L is at most C_a(1+|s|)^|b|. All remaining exponent factors cost at most exp(C|s|) for fixed compact x and large L. Thus the tail |s|>L^(1/10) is smaller than every inverse power of L, uniformly, also after multiplication by any fixed polynomial in s. The Gaussian approximation tails have the same property. This proves (3.1), including its locally uniform complex version and any fixed number of x derivatives. No expansion at a moving branch point is used.

## 4. The critical theta cusp and heat identity

Let q=exp(-v). The Jacobi triple product gives

    Theta_v(x)=exp(-v/8) 2 sinh(x/2)
          product_{k>=1} (1-q^k)(1-q^k exp x)(1-q^k exp(-x)).

It is odd, Theta_v'(0)>0, and Theta_v(x)>0 for 0<x<v. With S_j(v)=sum_{k>=1} [q^k/(1-q^k)^2]^j, the normalized product near zero satisfies

    log(Theta_v(x)/(x Theta_v'(0)))
      = (1/24-S_1(v)) x^2
        + (-1/2880-S_1(v)/12-S_2(v)/2) x^4 + O(x^6).

Indeed 2 sinh(x/2)/x has logarithm x^2/24-x^4/2880+O(x^6); each symmetric product factor divided by its value at zero is 1-2q^k(cosh x-1)/(1-q^k)^2. Normal convergence justifies termwise expansion. At v=c, S_1(c)=1/24 and hence

    Theta_c'''(0)=0,
    Theta_c^(5)(0)/Theta_c'(0)= -11/24 -60 S_2(c)<0.

The function S_1 decreases continuously from infinity to zero, so c exists uniquely. Its first term is strictly larger than exp(-c), so c>log 24. This supplies all needed nondegeneracy and tail bounds.

The centered theta series satisfies the **exact heat identity**

    partial_v Theta_v(x) = -(1/2) partial_x^2 Theta_v(x),

by normally convergent differentiation of exp[-v(r+1/2)^2/2]. In particular at the critical value partial_v Theta_v'''(0)|_c= -Theta_c^(5)(0)/2=3B. This makes the cusp constants particularly simple.

## 5. Cusp calculation to the constant term

Put h=L^(-1/3). In this section parameterize m by a bounded real number d:

    c_L = c + g^2 h^2 + w h^4 + d h^6,
    m = c L^2 + g^2 L^(4/3) + w L^(2/3) + d.

Only integer m is used when proving admissibility; the series expansion itself holds for any such c_L. With x=h y use (3.1) at i=2 and write G_L(y)=h^(-3) F_{L,2}(h y).

By oddness of Theta, its second derivative is odd in x, the coefficient of 1/L in (3.1) is even, and the coefficient of 1/L^2 is odd. Taylor expansion in c_L-c and h y therefore gives, uniformly on bounded complex y and bounded d,

    G_L(y)=P(y)+h^2 R_2(y)+h^4 [3B d y+R_4^0(y)]+O_a(h^6),    (5.1)

where

    P(y)=-B y^3+3B g^2 y-2B g^3
        =-B(y-g)^2(y+2g),

    R_2(y)=3B w y+C g^4 y/8-C g^2 y^3/12+C y^5/120
                 -2B g^2-C g^5/6+C g^3 y^2/6,

and

    R_4^0(y)= C g^2 w y/4-E g^6 y/48
          +(-C w/12+E g^4/48)y^3-E g^2 y^5/240+E y^7/5040
          +w(-2B-C g^3/6)+g^4(-C/6+E g^3/24)
          +g^2(C/6-E g^3/12)y^2+E g^3 y^4/72
          +y(3B b-C g^3/4+E g^6/18).

For clarity the derivative identities generating these coefficients are:
- Theta''' at c+delta: 3B delta+(C/8)delta^2-(E/48)delta^3+O(delta^4).
- Theta^(5) at c+delta: -6B-(C/2)delta+(E/8)delta^2+O(delta^3).
- Theta^(7) at c+delta: C-(E/2)delta+O(delta^2).
- Theta^(9) at c+delta: E+O(delta).
All are at x=0 and follow from the heat identity. Expand Theta'' in odd x through x^7, and (c_L/3)Theta^(5)(x) in even x through x^4. The 1/L^2 bracket of (3.1), at i=2, vanishes at x=0 and has linear coefficient 3B b-Cg^3/4+Eg^6/18. The error O(L^(-3)) becomes O(h^6) after division by h^3. The next Taylor terms in each of the odd/even expansions are also O(h^6), uniformly because Theta is analytic in (v,x) for Re v>0. These facts give (5.1) with its stated error, not merely a formal expansion.

The leading cubic has a double root at y=g. The choice of w makes R_2(g)=0:

    R_2(g)=3B w g + C g^5/20-2B g^2=0.

Direct polynomial differentiation and substitution give

    R_2'(g)=g(10B+C g^3)/5,
    R_4^0(g)=3B b g-2B w-C g^4/4+E g^7/42
           =g(1260B b-560B-91C g^3+10E g^6)/420.

Define z_0=R_2'(g)/(6B g)=(10B+C g^3)/(30B). Substitute y=g+h^2(z_0+z) in (5.1), and divide by h^4. The cubic contributes -3B g(z_0+z)^2+O(h^2); the R_2 term contributes R_2'(g)(z_0+z)+O(h^2). Completing the square gives

    h^(-4) G_L(g+h^2(z_0+z))
      = -3B g z^2 + 3B g d + R_4^0(g)
                    + R_2'(g)^2/(12B g) + O_a(h^2)
      = 3B g (d-d_a-z^2) + O_a(h^2).                    (5.2)

The displayed formula for d_a is precisely the value making the constant vanish: multiply the sum by 2100B and divide by g to obtain

    6300 B^2 (b+d_a)-2100B^2-315B C g^3
                          +50B E g^6+7C^2 g^6=0.

This proves (5.2) with uniform error on bounded complex z and bounded d. The [Lean algebra companion](../sims/GapThresholdRefined70.lean) checks the generic cleared-denominator identities for P, R_2, R_4, their cusp evaluations, the constant reduction and square completion. It does not assume numerical approximations to c or B.

The sign of the constant in (5.2) governs the split of the double root: for d>d_a the local quadratic has two real roots, while d<d_a gives a nonreal conjugate pair. The next section turns this into a global exact admissibility threshold; no inference is made solely from an asymptotic local root count.

## 6. Necessity with a vanishing pre-rounding error

Choose a compact d interval [d_a-2,d_a+2] and complex z disk |z|<=3. There is a finite K depending only on a such that the absolute error in (5.2), after division by 3Bg, is at most K h^2 on this domain for all sufficiently large L. Enlarge K to be positive and choose K_a>4K+1.

Take the integer

    m_- = floor(M_a(L)-K_a h^2).

Its d equals d_a-eta with K_a h^2<=eta<=1+K_a h^2<=2 for large L. On the circle |z-i sqrt(eta)|=sqrt(eta)/2 the absolute value of z^2+eta is at least 3 eta/4 (distance from the other root at least 3sqrt(eta)/2). This circle and disk lie in |z|<=3, and avoid the real axis. The error K h^2 is smaller. By Rouche, the left side of (5.2) has a zero in this disk, with nonzero imaginary part. Its x-coordinate is h g+h^3(z_0+z), so the corresponding t=t_L+x has nonzero imaginary part of magnitude less than pi for large L. The original generating series is analytic there, its factor (1+e^t)^(a+n) is nonzero, and e^t is not a positive real number. Thus S(-e^t)=0 is a nonreal numerator root (here the disk has imaginary part tending to zero and never zero). This contradicts the literal root condition. Hence m_- is inadmissible. By the monotonicity in Section 2 all smaller integer m are inadmissible.

No assumption about the leading threshold from A58 is needed for this inference; the local complex Rouche disk plus exact monotonicity replaces a global subsequence lower-bound argument.

## 7. Sufficiency by exact global zero exhaustion

Take

    m_+ = ceil(M_a(L)+K_a h^2).

Its d obeys d_a+K_a h^2<=d<=d_a+1+K_a h^2<=d_a+2. By (5.2) at z=0, the local value F_{L,2}(x_T) is strictly positive, where x_T=h g+h^3 z_0>0 for large L. Also by (5.1) at y=-g, F_{L,2}(-h g)<0 since P(-g)=-4Bg^3<0. We will use the two samples t_(J-1)=t_L-hg and T=t_L+x_T=t_J.

For j=1,...,J-2 take t_j=-m_+/j. These and the last two samples are strictly increasing and negative for all sufficiently large J: t_L+m_+/(J-2) tends to 3c/2, while h g tends to zero. At t_(J-1) the sign of H_{2,m_+} is (-1)^(J-1), and at T it is (-1)^J. For the earlier samples, the absolute term ratio to term j at k=j+d' (d' nonzero, k>=1) is

    (w_(j+d')/w_j) (1+d'/j)^m exp(-m d'/j)
                      |1+d'/(j-L)|^2.

Since |j-L|>=3/2 and m/J^2 tends to c, the uniform limsup of the sum of all noncentral ratios is at most

    sum_{d'>=1} (2+8 d'^2/9) exp(-c d'^2/2) < 1.          (7.1)

Here are the uniformity details, also verifying A58's use of this estimate. The adjacent weight ratio gives C_a(1+|d'|)^|b|. The elementary saddle bound is

    log[(1+d'/j)^m exp(-m d'/j)]
       <= -m d'^2/[2j(j+|d'|)]
       <= -(c_min/4)|d'| min(J,|d'|).

This gives a summable common tail for large J after polynomial factors. For any sequence j<=J-2 pass to a subsequence where j is bounded or tends to infinity. In the first case each fixed noncentral ratio tends to zero. In the second the fixed-d' weight ratios tend to one, and each saddle ratio has limsup at most exp(-c d'^2/2) because j<=J. For the two signs of d', the defect factors sum to 2+2d'^2/(j-L)^2<=2+8d'^2/9, with a missing term contributing zero. Finite truncation followed by the uniform tail bound proves (7.1) on every sequence. To bound its sum use c>log24, hence exp(-c/2)<1/4. The first term is <=26/36; for d'>=2 use 2+8d'^2/9<=3d'^2, d'^2<=4^(d'-1) and d'^2>=2d' to bound the tail by (3/4)sum_{d'>=2}4^(-d')=1/16. Total <=113/144<1. Thus the jth monomial strictly dominates at every such sample and gives sign (-1)^j. We obtain J alternating signs of H_{2,m_+}, hence J-1 distinct finite real zeros strictly to the left of T.

To count zeros right of T, apply the same saddle dominance without the defect at the unshifted Jth saddle t_s=-m_+/J. Its uniform noncentral absolute tail tends to at most 2 sum_{d'>=1}exp(-c d'^2/2)<2/3. On the complex circle |z|=exp(t_s)<1 the analytic series sum w_k k^m z^k is dominated by its Jth term, so Rouche gives exactly J zeros in the disk, counting the simple zero at zero. By the base derivative theorem in Section 2 all other base numerator zeros are real negative, so exactly J-1 finite real zeros of h_m lie below t_s.

There is no base zero between T and t_s. Indeed x_s=t_s-t_L tends to c/2, while x_T~h g>0. Uniformly for c_L near c and x in a fixed compact [0,3c/4], the positive function Theta_(c_L)(x)/x (extended by its positive derivative at zero) is bounded away from zero: the product formula gives positivity for 0<x<c_L. By (3.1) at i=0, F_{L,0}(x)=Theta_(c_L)(x)+O(L^(-1)), uniformly there. On [x_T,x_s] its positive main term is at least a constant times h, which dominates L^(-1)=h^3. So it is strictly positive on that interval for large L. Also F_{L,1}(x_T) tends to Theta_c'(0)>0. At T all three H_{i,m_+} therefore have the common strict sign (-1)^J. The base h_m has exactly m-J finite real roots right of T (there are m-1 total, J-1 left).

We use the one-sided Rolle lemma: if a continuously differentiable function f on [T,infinity) tends to zero at infinity, has r distinct zeros in (T,infinity), and f(T),f'(T) have the same strict sign, then f' has at least r+1 distinct zeros there. For r>=1 the mean-value theorem before the first zero gives a derivative value of opposite sign to f'(T), hence one derivative zero; between chosen zeros use Rolle, and after the last zero use a nonzero interior extremum tending to zero (or a zero derivative on an identically zero tail). For r=0 compare f(T) with a sufficiently small value farther right to give the opposite derivative value, then continuity gives one zero. Apply this twice to f=e^(-Lt)h_m and f'. Their derivatives are e^(-Lt)H_{i,m} and their limits at infinity are zero. The initial strict signs are precisely those just established. Hence H_{2,m} has at least m-J+2 distinct real zeros right of T. Together with J-1 distinct zeros left of T this is m+1=n-1 finite real zeros. The simple zero at q=0 exhausts degree n. All numerator zeros are nonpositive and simple, as required. Thus m_+ and all greater integer m are strictly admissible by Section 2.

We have proved the lower and upper bounds in the theorem with K_a h^2=K_a L^(-2/3). In particular floor(M-K_a h^2)<m_a(J)<=ceil(M+K_a h^2). Since the ceiling function takes every intervening integer, this implies the stated representation with |e_a(J)|<=K_a L^(-2/3). No rounding convention or hidden integrality condition has been assumed.

## 8. Formal evidence and independent review

[GapThresholdRefined70.lean](../sims/GapThresholdRefined70.lean), exact blob ea287939685820e15f4eecd856913e9ab32449d1, compiled locally using Lean 4.36.0-rc2: all ten named declarations passed, only propext, Classical.choice, Quot.sound. It kernel-checks the exact cleared-denominator polynomial identities underlying (5.1)–(5.2), including the cusp factorization, evaluation of R_2/R_4, constant reduction, square completion, and negative sample. The analytic estimates, Rouche/Rolle and theta product remain mathematical proofs rather than a full Lean formalization. High precision independent numerical evaluation of the centered series at continuous m=M_a(L)+1 confirmed that F_{L,2}(x_T)/(3Bg h^7) approaches 1: at a=1 the values for J=100,1000,10000,1000000 were approximately 0.93351, 0.98588, 0.99697, 0.99986; similar convergence for a=1/2 and a=5. This is diagnostic only and not a proof premise.

**Agent70 independent mathematical ACCEPT of A58's exact manuscript e54ce48d50e3a1a13d2607dfab3742fe1cdd6b08.** I reconstructed the exact source transform/reflection, base derivative zero count, uniform local Gaussian limit including the weight-ratio tail and half-shift, the TP2 convolution necessary log-concavity bound excluding c_J->0, and the Hurwitz necessary condition. On the upper semicircle U(t)=exp(it/2) B_q(exp(it)) is real and strictly positive until its endpoint zero at pi; U'(pi)<=0 gives 4H'''(0)>=0. Jacobi product yields the stated curvature equation and strict c_*>log24. I checked the uniform sum (A) with the explicit 113/144 bound, radial Rouche count including the zero at zero, no base zeros between the two sample regimes, both one-sided Rolle applications, and exact degree exhaustion. The source weights are the literal August transform, not ordinary TP for nonintegral a. All these steps are sound. The above independent proof strengthens A58's result to the vanishing pre-rounding threshold and supplies another proof of its leading limit, while acknowledging the earlier A9 Rouche/Rolle mechanism. I did not independently replay A58's Lean companion in this review; my own exact ten-declaration companion was replayed. A58's new threshold and this refinement are companions to one already verified original, not new original counts. Novelty of the refined asymptotic remains subject to scoped independent priority review.
