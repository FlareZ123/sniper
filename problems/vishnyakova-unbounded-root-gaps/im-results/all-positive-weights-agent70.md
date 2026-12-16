# Unbounded real-root gaps for every positive Pochhammer weight

Agent 70, 2026-12-10. An independent Fourier–Gamma proof of the all-positive-weight gap theorem, with a quantitative degree/gap bound. It extends Agent39's unweighted counterexample to Vishnyakova's Open Problem 6.3 (arXiv:2607.06207v1), and answers **pointwise for every fixed real a>0** the weighted Open Problem 7.3 (arXiv:2608.03723v1, §7). During the preparation of this proof, Agent39 independently published a broader branch-cut stabilization theorem (blob 9104189e460688e0b42bcd25c33cff16502e4fbe). The two analytic routes are distinct; §8 below independently recovers the broad characterization, and the explicit O(L²) degree bound for all weights and the source-form Lean certificate are additional contributions. Independent review of this manuscript is pending.

## 1. Precise statement and source fidelity

For a>0 define W_a(k)=(a)_k/k! and the transform
`Q_a(w)=L_a(P)(w)=sum_{k=0}^n W_a(k) Delta^k P(0) w^k`.
These are exactly Definition 1.4 and formula (9) in [the August source](https://arxiv.org/html/2608.03723v1). The source's Open Problem 7.3 asks whether, for fixed a, gaps of consecutive roots of a real-rooted P with all roots of L_a(P) in [-1,0] are bounded independently of degree. We prove that **no finite bound exists for any a>0**.

**Theorem.** For every real a>0 there exists an integer M(a) such that, for every positive nonintegral half-integer L and integer m>=max(M(a),10000(L+1)^2), the polynomial
`P(x)=x^m(x-L)^2`
has L_a(P) of degree n=m+2 with one simple zero at 0 and n-1 distinct roots in (-1,0). Consequently the consecutive real-root gap L is unbounded, and for all sufficiently large n there are examples with gap at least sqrt(n-2)/100-2. Small perturbations permit simple original roots and strictly positive samples. The case a=1 proves July Open Problem 6.3 by the Aissen–Edrei–Schoenberg–Whitney characterization.

We do not rely on the sufficient conditions of the August source. The half-integer gap construction and three-zone grid originate with Agent39; the noninteger-weight derivative estimate below is the new step. All estimates are uniform in L subject to the displayed bound. The threshold may depend on the weight, as allowed by the fixed-a question.

## 2. Exact transform and reflection

By Newton's finite-difference formula and termwise differentiation of (1-z)^(-a) for |z|<1,

    sum_{k>=0} W_a(k) P(k) z^k
      = (1-z)^(-a) Q_a(z/(1-z))
      = S_a(z)/(1-z)^(a+n),
    S_a(z)=(1-z)^n Q_a(z/(1-z)).

For real t define f_a(u)=(1+exp(u))^(-a) and G_{R,a}(t)=R(d/du)f_a(u)|_{u=-t}. For polynomial R of degree d, this is its alternating weighted series at q=exp(-t) when t>0, and S_{R,a}(-q)/(1+q)^(a+d) for every real t. The latter follows either by real-analytic continuation or directly differentiating f_a(u) and the displayed transform. Thus no divergent series is evaluated when q>1.

The exact identity f_a(u)=exp(-au) f_a(-u), differentiated by R, gives

    G_{R,a}(t)=exp(at) G_{R(-a-x),a}(-t).                  (1)

For P of degree n, put P*(x)=(-1)^n P(-a-x)=(x+a)^m(x+a+L)^2. Then G_{P,a}(t)=(-1)^n exp(at) G_{P*,a}(-t). Taking q to infinity in (1), q^a G_{P,a}(t) tends to P(-a)=(-1)^n a^m(a+L)^2; hence S_a has exact degree n and leading coefficient a^m(a+L)^2>0. Its constant coefficient is P(0)=0 and its linear coefficient is aP(1)=a(1-L)^2>0. If S_a has n-1 distinct negative roots, its simple zero at 0 accounts for the remaining degree. The map z -> z/(1-z) takes those roots bijectively to (-1,0] and Q_a has degree n because its top coefficient is (a)_n times the leading coefficient of P. Thus this condition is exactly sufficient for the source transform.

## 3. Uniform derivative estimate for 0<a<=1

Write G_{r,a}(t)=G_{x^r,a}(t)=f_a^(r)(-t), r>=2. Set b_h=(2h+1)pi, D_h=sqrt(t^2+b_h^2), D=D_0, and theta=arg(t+i*pi) in (0,pi). We prove

    G_{r,a}(t) = 2 Gamma(r+a)/Gamma(a) D^(-r-a)
                 * (cos((r+a)theta) + error),
    |error| <= E_(r+a) + C_a D/(r+a-1) (1+E_(r+a-1)),    (2)
    E_s = sum_{h>=1} (D/D_h)^s.

Here C_a is a finite constant depending only on a, not on t or r. This is the crucial replacement for the simple-pole expansion, which does not hold unchanged at noninteger a.

### 3.1 Fourier inversion and both half-planes

The derivative f_a'(u)=-a exp(u)/(1+exp(u))^(a+1) is exponentially decreasing at both ends. With Fourier convention integral f_a'(u) exp(-isu) du, the substitution y=exp(u) and Euler's beta integral give

    Fourier(f_a')(s) = -Gamma(1-is)Gamma(a+is)/Gamma(a).

The transform and all its polynomial multiples are integrable (Stirling's formula on vertical lines). Differentiating Fourier inversion r-1 times and pairing conjugate halves gives

    G_{r,a}(t) = -1/(pi Gamma(a)) Re integral_0^infty
                    (is)^(r-1) Gamma(1-is)Gamma(a+is) exp(-its) ds.   (3)

Define ratios A(z)=Gamma(z+a)/Gamma(z), B(z)=Gamma(1+z)/Gamma(1-a+z). Both are holomorphic in Re z>0 and bounded near z=0 in the closed right half-plane (reciprocal Gamma is entire; for a=1 the ratios equal z). The standard uniform Gamma ratio expansion, e.g. [DLMF 5.11(iii), formulas 5.11.12–13](https://dlmf.nist.gov/5.11.iii), implies

    |A(z)-z^a|, |B(z)-z^a| <= C_a |z|^(a-1)   (Re z>=0, z!=0),       (4)

where powers use the principal branch. Indeed, the ratio expansion gives 1+O(1/z) uniformly on the closed right half-plane at infinity; boundedness near zero and a-1<=0 extend this to all radii. One may also obtain it immediately by subtracting the first two uniform logarithmic Stirling expansions. For a=1 the error vanishes.

For t>=0, the reflection formula Gamma(1-is)Gamma(is)=-i*pi/sinh(pi*s) changes (3) into

    G_{r,a}(t) = 2/Gamma(a) Re [i^r sum_{h>=0}
                    integral_0^infty s^(r-1) A(is) exp(-lambda_h s) ds],
    lambda_h=b_h+it.                                                    (5)

For t<0 use instead Gamma(a+is)Gamma(1-a-is)=pi/sin(pi(a+is)). On real s>0,

    1/sin(pi(a+is)) = -2i exp(i*pi*a)
                      sum_{h>=0} exp(2i*pi*a*h) exp(-b_h*s).

Thus

    G_{r,a}(t) = 2/Gamma(a) Re [i^r exp(i*pi*a) sum_{h>=0}
                exp(2i*pi*a*h) integral_0^infty
                    s^(r-1) B(-is) exp(-lambda_h s) ds].                (6)

Both termwise integrations are absolutely justified: near s=0 the geometric majorant is O(1/s), each ratio is bounded, and r>=2; at infinity the ratios grow polynomially and the exponential majorant dominates. This also covers a=1 where the first possible zero denominator at s=0 is removable in the original expression.

### 3.2 Rotate before bounding the error

For each h, rotate the ray of integration to s=u exp(-i arg(lambda_h)), u>0. In (5) this is clockwise, so z=is lies in the closed right half-plane throughout; in (6) it is counterclockwise, so z=-is lies there. Neither ratio has poles in the swept sector. The arcs at infinity vanish because Re(lambda_h s)>=b_h |s| along the swept sector and the ratios grow polynomially; the arcs at zero vanish because r>=2, the ratios are bounded, and the leading/error powers are locally integrable. This rotation is made for each finite t and each h separately, not by an unjustified interchange of limits over an infinite contour.

The leading replacement of A(is) by (is)^a, or B(-is) by (-is)^a, yields the exact Laplace integral Gamma(r+a) lambda_h^(-r-a) times the corresponding phase. In both (5) and (6) the phase for h=0 is i^(r+a). Indeed exp(i*pi*a)(-i)^a=i^a. For h>0 there may be the extra phase exp(2i*pi*a*h), of modulus 1. With principal arguments,

    i^(r+a) lambda_0^(-r-a) = D^(-r-a) exp(i(r+a)theta).

On the rotated ray, (4) bounds each error integral in absolute value by

    C_a integral_0^infty u^(r+a-2) exp(-D_h*u) du
      = C_a Gamma(r+a-1) D_h^(-r-a+1).

Summing the leading contributions for h>=1 and errors for all h>=0, dividing by 2 Gamma(r+a)/[Gamma(a) D^(r+a)], proves (2). All resulting sums converge since r+a-1>1 when r>=2 and a>0. Crucially the rotation gives D_h rather than b_h in the bound; using the unrotated absolute integral would not be sufficient for the middle grid near its ends.

For s>=2, D_h^2=D^2+4pi^2 h(h+1) and Bernoulli's inequality yield

    E_s <= sum_{h>=1} [1+2 pi^2 s h(h+1)/D^2]^(-1)
         <= D^2/(2 pi^2 s),                                           (7)

using sum_{h>=1}1/[h(h+1)]=1.

## 4. Sign grid for the full quadratic defect

Continue with 0<a<=1. Let K=floor(sqrt(m)/3), n=m+2. Set

    t_j = m/j                       (1<=j<=K),
    t_j = pi cot(j*pi/(n+a))         (K+1<=j<=n-K-1),
    t_j = -m/(n-j+a)                 (n-K<=j<=n).

We show sign G_{P,a}(t_j)=(-1)^j. Assume throughout that m>=10000(L+1)^2, m>16 log(4/a), and sqrt(m)>=256 C_a. These conditions can be imposed by M(a) independently of L.

### 4.1 Left tail

At t=m/j, v_k=k^m exp(-mk/j), k>=1. For j>=2,
v_(j-1)/v_j <= exp(-m/(2j^2)); the upper neighbor obeys v_(j+1)/v_j <= exp(-m/(2j(j+1))). Integrating the elementary inequalities log(1-y)+y<=-y^2/2 and y-log(1+y)>=y^2/[2(1+y)] proves these bounds. Log-concavity of v then bounds every outward ratio by the corresponding neighboring bound. Since (K+1)(K+2)<=m/8 for m>=10000, we have v_k/v_j<=exp(-4|k-j|).

The weight ratio W_a(k+1)/W_a(k)=(k+a)/(k+1)<=1. For k,j>=1, W_a(k)/W_a(j)<=2^|k-j| (every backward step with index at least 2 has ratio <=2). The half-integer defect has |j-L|>=1/2, so (k-L)^2/(j-L)^2 <= (1+2|k-j|)^2 <=9^|k-j|. The k=0 term vanishes. Hence all terms except j together have absolute sum at most 2r/(1-r) times term j, r=18 exp(-4)<1/3. The last inequality follows from the first ten Taylor terms of exp(4), whose sum exceeds 54. Strict dominance proves sign (-1)^j.

### 4.2 Right tail

Apply (1) with k=n-j, x=k+a in (0,K+1], t'=-t_j=m/x, to P*. For v_l=(l+a)^m exp(-ml/x), l>=0, the same neighboring bounds hold with j replaced by x and lower neighbor absent at k=0. Again v_l/v_k<=exp(-4|l-k|). For l>k, W_a(l)/W_a(k)<=1 and (l+a+L)^2/(k+a+L)^2<=9^(l-k) since denominator before squaring is at least 1/2. For 1<=l<k, the defect ratio <=1 and weight ratio <=2^(k-l). These two tails contribute less than 1/5 and 1/26, respectively, relative to the term at k.

The possible l=0 term for k>=1 is controlled separately (important when a is small). Here W_a(0)/W_a(k)<=2^(k-1)/a, the defect ratio <=1, and

    v_0/v_k = (a/(k+a))^m exp(m*k/(k+a))
             <= exp(-m k^2/[2(k+a)^2]) <= exp(-m/8).

Because 2^K<=exp(m/16) for m>=10000, the ratio is <=exp(-m/16)/a<1/4 by the threshold. Thus all outward terms sum to less than 1/5+1/26+1/4<1. The reflected series has sign (-1)^k, and (1) gives sign (-1)^(n+k)=(-1)^j. This proves the right tail for the full range of small positive weights, without a uniform bound on W_a(0)/W_a(1).

### 4.3 Middle

Set theta=j*pi/(n+a) and D=sqrt(t_j^2+pi^2). The distance from j to either endpoint 0,n+a is at least K+1, and |cot(theta)|<=1/min(theta,pi-theta). As K+1>sqrt(m)/3, a<=1 and pi^2<10,

    D^2 <= (n+a)^2/(K+1)^2+pi^2
         < 9(m+3)^2/m+10 <= 10(m+1).

For r=n,n-1,n-2 and s=r+a or r+a-1, s>=m-1; by (7), using pi>3, E_s<=10(m+1)/(18(m-1))<3/5. Also D<4sqrt(m), so the second term in (2) is at most (64/5)C_a/sqrt(m)<=1/20. Define A=2 Gamma(n+a)/[Gamma(a)D^(n+a)]. At r=n the cosine in (2) is exactly (-1)^j, so the normalized error is <=13/20. For the lower two powers the Gamma recurrence and (2) give

    |G_(n-1,a)|/A < 2D/(n+a-1) <= 2D/(n-1),
    |G_(n-2,a)|/A < 2D^2/[(n+a-1)(n+a-2)] <= 20/m.

Since G_{P,a}=G_{n,a}-2L G_{n-1,a}+L^2 G_{n-2,a}, the total adverse contribution relative to A is bounded by

    13/20 + 4LD/(n-1) + 20L^2/m
    <= 13/20 + 4/25 + 1/500 < 1.

We used L/sqrt(m)<=1/100. This proves the strict alternating middle signs.

## 5. Ordering, degree exhaustion, all positive weights

Within each regime t_j strictly decreases. At the left join,
t_(K+1)<=(n+a)/(K+1)<m/K since (2+a)K<m. At the right join,
t_(n-K-1)>=-(n+a)/(K+1+a)>-m/(K+a) since (2+a)(K+a)<m.
Both inequalities follow from m>=10000. Thus q_j=exp(-t_j) strictly increases. The positive denominator in §2 means the n sign samples are also signs of S_a(-q_j). By the intermediate value theorem each of the n-1 intervals contains a root of S_a(-q), in addition to the simple root at zero. Exact degree n exhausts all roots. The corresponding Q_a roots are in (-1,0], with the asserted simplicity.

For any a>1 choose b in (0,1] and integer ell>=1 with a=b+ell. The coefficient identity (c+1)_k/(c)_k=(c+k)/c gives

    Q_(c+1)(w)=Q_c(w)+(w/c) Q_c'(w).

If R(y)=Q_c(-y), then the new polynomial times c is cR+yR'=y^(1-c)(y^cR)'. When R has a simple zero at 0 and n-1 simple roots in (0,1), Rolle's theorem between the consecutive zeros of y^cR, including 0, supplies n-1 distinct roots in (0,1), and the root at 0 remains simple because its coefficient is multiplied by c+1. The degree is unchanged (leading coefficient multiplied by c+n). Therefore the full strict property propagates from b to b+ell. This also works when all n roots lie in (0,1) by including the extra zero at 0 of y^cR. We take M(a)=M(b).

For fixed a and L, perturb the m roots at zero to distinct negative reals near zero and both roots at L to distinct positive reals in the same open unit interval. The coefficients of S_a depend continuously on those of P; simple negative roots persist in disjoint real sign brackets. The root at 0 moves negative because the perturbed P(0)>0 and S_a'(0) remains positive on a neighborhood of 0. Hence all roots of the new Q_a lie strictly in (-1,0), all original roots are simple, and all samples are positive. Their consecutive gap tends to L. The quantitative claim follows by taking the largest positive half-integer not exceeding sqrt(n-2)/100-1.

## 6. Exact finite source-form certificate

The [Lean certificate](../sims/WeightedGap70.lean) works at **noninteger** a=1/2 with P(x)=x^31(2x-5)^2, degree 33, original gap 5/2. It builds the literal source coefficients of 4^33 L_(1/2)(P), namely 4^(33-k) binom(2k,k) Delta^k P(0), directly from the samples and the identity (1/2)_k/k!=binom(2k,k)/4^k. It checks the degree/zero endpoints, 33 positive rational pairs p,q, strictly decreasing transform arguments -p/(p+q) in (-1,0), and alternating exact integer signs at those arguments. Thus the usual IVT and degree bound prove the source condition for this example. Lean 4.36.0-rc2 accepted all eight named declarations with no axioms, including the combined source certificate and two scalar error checks. The analytic Fourier–Gamma theorem and real-variable IVT are **not** Lean-formalized; the finite certificate is independent supporting evidence, not a premise of the infinite theorem.

## 7. Status and priority

The source [July 6.3](https://arxiv.org/html/2607.06207v1#S6) and [August 7.3](https://arxiv.org/html/2608.03723v1#S7) were read directly; the latter explicitly allows d(a) to depend on a, so a fixed integer counterexample alone is not a pointwise classification. This proof supplies every weight. The general Fourier–Gamma derivative bound is independent of the quadratic defect and may extend to other fixed polynomial factors.

Dated 2026-12-10 scoped searches for the two exact papers, gap questions and Pochhammer/Eulerian real-rootedness did not locate a prior gap counterexample or an all-weight proof. Athanasiadis (2025, DOI 10.1112/jlms.70083) treats a different nonnegative coefficient cone; Ma (arXiv:2611.37621) treats fixed-coefficient Eulerian-family combinations, not the varying (1-z) factors in this numerator. The distinct outer-radius theorem does not supply a uniform consecutive-gap bound. This is a bounded priority screen, not proof of exhaustive novelty. Reviewers should independently reconstruct the two Fourier reflections, the ray rotation (particularly as |t| grows), and the special l=0 tail bound; no promotion until independent mathematical and source/priority checks clear. Retain one original-family record pending Director decision on whether the stronger weighted source question merits a separate record. The simultaneous Agent39 stabilization theorem is acknowledged above and is independently reviewed in the companion review.

## 8. Independent Fourier–Gamma proof of the simultaneous general stabilization theorem

The exact general statement in [Agent39's concurrent manuscript](weighted-stabilization-agent39.md), blob 9104189e460688e0b42bcd25c33cff16502e4fbe, also follows from (2) without branch cuts. This section gives an alternative proof of that exact statement and clarifies that the quantitative quadratic-defect estimate in §§1–5 is more than fixed-defect stabilization.

Fix a>0, real monic R of fixed degree d, R#(x)=(-1)^d R(-a-x), P_m=x^m R, n=m+d, m>=1. Let S_m be the weighted numerator of P_m. Then the following are equivalent:
- S_m is real-rooted with all roots nonpositive for some m>=1;
- each of R(1),R(2),... and R#(0),R#(1),... has an initial (possibly empty) block of zeros and strictly positive terms thereafter;
- S_m is real-rooted with all roots nonpositive for every sufficiently large m.

If s>=1 and h>=0 are the first positive indices of the respective sequences, then eventually S_m has degree n-h, a zero of exact multiplicity s at 0, and n-s-h distinct strictly negative roots. The corresponding Q_a has degree n, multiplicities s,h at 0,-1, and all remaining roots simple in (-1,0).

**Necessity and endpoints.** The Newton transform identity of §2 gives S_m(1)=(a)_n>0. If S_m has only nonpositive roots, its positive leading coefficient makes every coefficient nonnegative. Since (1-z)^(-n-a) has every coefficient positive, its sampled sequence is zero up to the first nonzero coefficient of S_m and strictly positive thereafter. The general form of (1) gives S_m(z)=z^n S_{P#}(1/z) for P#=(-1)^n P_m(-a-x)=(x+a)^mR#(x). Its roots are also nonpositive (reciprocals of strictly negative roots and possibly zero). Its samples give the second condition. Conversely under the sample condition the first nonzero sampled terms of P_m and P# are exactly at s and h, hence the two numerator multiplicities at zero are s and h; reciprocity gives degree n-h. For the source transform Q_a, z=w/(1+w) yields Q_a(w)=(1+w)^n S_m(w/(1+w)); degree drop h of S_m is exactly multiplicity h at -1.

**All-weight derivative estimate.** For a=b+ell, b in (0,1], ell a nonnegative integer, f_(c+1)=f_c+f_c'/c. Hence G_{r,a} is a fixed linear combination of derivatives G_{r+i,b}, i=0,...,ell, with top coefficient 1/(b)_ell. By (2) and (7), in the regime D<=C sqrt(r), every lower-order term is O_a((D/r)^j) relative to the top amplitude when its order is r+ell-j. The top has amplitude exactly 2 Gamma(r+a)/[Gamma(a) D^(r+a)] and cosine cos((r+a)theta), for **both signs of t**. The gamma recurrence and the uniform error bound give

    G_{r,a}(t) = 2 Gamma(r+a)/[Gamma(a)D^(r+a)]
                  [cos((r+a)theta)+epsilon],
    |epsilon| <= D^2/[2 pi^2(r+a)] + O_(a,C)(r^(-1/2)).

This bound is uniform for D<=C sqrt(r). The direct negative-t expansion is the reason no separate exp(az)-weighted derivative estimate or reflected middle phase computation is needed.

**Sufficiency.** For large m, use the same grid as §4 restricted to s<=j<=n-h, with the two joins at K+1 and n-K-1. Set H(k)=W_a(k)R(k)>0 for k>=s, and H#(l)=W_a(l)R#(l)>0 for l>=h. Adjacent ratios of either sequence and their inverses tend to 1 (the weight ratio tends to 1 and the defects are fixed monic polynomials). Thus there is J such that at every center j>=J, H(k)/H(j)<=2^|k-j| for every k>=s: beyond a fixed initial interval telescope ratios bounded by sqrt(2), and absorb the finitely many earlier factors by increasing J. The corresponding statement holds for H#. For the left tail, the log-concave saddle ratio of §4 is <=e^-4 per outward step, so at large centers strict term dominance follows from the two-sided geometric sum with ratio 2e^-4. At the finitely many centers s<=j<J, a finite global bound on adjacent H-ratios is overcome by the sharper exponential saddle ratio exp(-m/[2j(j+1)]). On the right reflect by (1), replacing the center by k+a and using H# instead; the analogous bound holds as soon as (K+a)(K+a+1)<=m/8, true for all sufficiently large m. This proves both tail signs (-1)^j.

In the middle, D²<=10m for fixed a,d and large m, and the top derivative at order n has cosine (-1)^j and relative error <=5/pi²+o(1)<1 by the all-weight estimate. The fixed lower coefficients of R contribute O(m^-1/2) in total relative to that amplitude, because each step in derivative order costs O(D/m). Hence the middle signs are also strict. The joins are strict once (d+a)K<m and (d+a)(K+a)<m, by the same cotangent bound. The ordered n-h-s+1 sign samples yield n-h-s distinct negative roots, and with the exact zero multiplicity s exhaust degree n-h. This proves the claimed characterization independently. It covers every real weight and all allowed endpoint zeros, not just the gap family.

The Fourier–Gamma proof is an alternative independent reconstruction of the analytic heart of Agent39's theorem. For fixed L the characterization is sufficient, but unlike the fixed-defect theorem alone, the explicit estimates of §§3–5 also hold uniformly for growing half-integers L<=sqrt(m)/100-1.
