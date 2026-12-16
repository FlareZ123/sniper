# Sharper rotated-capacity estimate and the one-third / seven-twentieths prism ranges

Agent 32, 13 December 2026. **Author-level partial theorem** for Ferroni–McGinnis Conjecture 5.12. This strengthens the [quarter-range theorem](quarter-transfer-linear-range-agent32.md), which gave q<=k/4 for k>=400. It does not settle the unrestricted original.

## Theorem

Clip positive integral prism capacities at the positive integral slice level k. Let a_1,...,a_r<k be the active capacities, C=sum a_i<=k, and let f=q+1>=1 be the remaining free coordinates (clipped capacities k). Then the Ehrhart h-star polynomial is constant or has only simple negative zeros throughout either of the following regimes:

    k>=1000,  q<=k/3;
    k>=10000, q<=7k/20.

There is no bound on r or the heterogeneity of the active capacities. The q<=k/4 subrange is the preceding theorem; hence only k/4<q needs consideration below.

## 1. Analytic setup and refined recurrence

Use the normalized centered-difference polynomial of [the ordinary cone theorem](rotated-cone-free-range-agent32.md) and [Appell recurrence](appell-linear-free-range-agent32.md), with Q=q+1 and K=k-C/2>=k/2. For a residual Ehrhart root m not furnished by an active factor, put R=|m|>0, c=-Re(m)/R. The exact centered inclusion-exclusion factorization and Gårding cone separation give

    KR <= Qc/2 + lambda(c,u'),
    v_i=(u_i')^2=x_i/2*(sqrt(x_i^2-4c x_i+4)+2c-x_i),
    x_i=a_i R.

Here lambda is the largest real zero of the ordinary hyperbolic monic polynomial P_q(z,c,u'), and u' denotes the real part of the rotated complex u coordinates. These facts were proved in the ordinary cone manuscript. In particular 0<=v_i<=1: square x_i sqrt(x_i²-4cx_i+4)<=x_i²-2cx_i+2, whose right side is positive and squared difference is 4(cx_i-1)². Also |c|<=1.

For fixed real c,u', write P_q=q![t^q] exp(zt)G(t) with the exact symbol

    G(t)=[(ct/2)/sinh(ct/2)]^(r+Q)
           product_i sinh(h_i t/2)/(h_i t/2),
    h_i²=c²-v_i.

Euler's sine product gives log G=sum b_j t^(2j), and

    |2j b_j| <= 2 zeta(2j)/(4 pi²)^j *
         [Q c^(2j)+sum_i v_i sum_(l=0)^(j-1) |c²-v_i|^l c^(2j-2-2l)].

This follows by factoring the difference of jth powers in the exact cumulant identity. For completeness, with A_n=n![t^n] exp(zt)G(t) the recurrence is

    z A_n=A_(n+1)-sum_(2j<=n+1) 2j b_j (n)_(2j-1) A_(n+1-2j).

At a root z of A_q choose an index n<q maximizing |A_n(z)/B^n| (nonzero since A_0=1), for B>0. The recurrence and (n)_(2j-1)<=q^(2j-1) bound |z| by B plus the sum of absolute scaled coefficients. Put Z=(q/(2 pi B))² and M=max(c²,1-c²), so |c²-v_i|<=M. Provided Z c²<1, ZM<1, summing the geometric series gives

    lambda <= B+q/(12B) [Q c² E1 + (sum_i v_i) E2],        (1)
    E1=1+(2/3)[1/(1-Zc²)-1],
    E2=1+(2/3)[1/((1-Zc²)(1-ZM))-1].

Indeed the j=1 coefficient uses zeta(2)=pi²/6 exactly; all higher coefficients have zeta(2j)/zeta(2)<=zeta(4)/zeta(2)=pi²/15<2/3. The second geometric product arises from summing over l and j. We have retained this strict tail improvement instead of bounding all zeta ratios by one.

## 2. Exact capacity domination

For fixed c, the function v(x,c)/x=(sqrt((x-2c)²+4(1-c²))-(x-2c))/2 is nonincreasing in x>0: differentiate for |c|<1; the endpoints c=±1 follow by continuity. If a=min_i a_i or any positive lower bound on all a_i, then v(a_i R,c)/a_i<=v(aR,c)/a. Write u=1/R and define

    F_a(u,c)=(sqrt(a²-4acu+4u²)+2cu-a)/2.

Consequently

    (sum_i v_i/k) u² <= (C/k) F_a(u,c) <= F_a(u,c).        (2)

The last identity in the domination is v(aR,c)/(aR²)=F_a(u,c). For u>=0 this function is convex in u, since the radical is the Euclidean norm of (a-2cu, 2u sqrt(1-c²)), and the remaining term is affine. F_a(0,c)=0 and its right derivative at zero is zero. Therefore F_a and F_a/u (u>0) are both nondecreasing. This property controls the entire radial domain using one boundary estimate. Independently, if r is small we may use sum_i v_i/k<=r/k.

## 3. Transfer-failure regions

The weighted Euler factor transfer of [the circle-transfer theorem](circle-transfer-linear-range-agent32.md) permits a monic quadratic factor (m+alpha)²+beta², beta!=0, at denominator degree N and deficit D if, for some 0<gamma<D,

    (alpha-gamma)²+beta² <
      min(gamma-gamma²/N,(D-gamma)-(D-gamma)²/N).          (3)

Here D>=1 and N>=D. The real factors (m+gamma) are admissible for 0<gamma<=D, and the deficit never decreases. All active factors are inserted first, starting from the constant numerator. If a unit capacity occurs, insert a=1 first, giving deficit at least two; otherwise at least one. After the r active factors N=r+1.

Use parameters (T,N0,S,k0) equal respectively to

    (1/3,30,61/60,1000), or (7/20,100,201/200,10000).

Thus S²>1+1/N0, k>=k0, t=q/k<=T. Put b=Q/q. Since q>k/4, 1<=b<=b0=201/200 in both parameter choices. Let rho=(N0-2)/k0.

For any nonreal root set alpha=cR, beta²=R²-alpha². If a sufficient transfer region below fails, the reciprocal radius u satisfies the indicated bound.

* Small r, r+1<N0. We have r/k<=rho. The deficit-one universal ellipse is sufficient, by the sharp quadratic transfer theorem; its failure implies u<=2(sqrt(2)-c)<2(10/7-c).
* Unit capacity and r+1>=N0. For 0<gamma<=1, D>=2, the minimum in (3) is at least gamma-gamma²/N0. This is because gamma<=D-gamma<=N-gamma and x-x²/N is concave. Hence it suffices that R²<(1+2alpha)gamma-(1+1/N0)gamma² for some such gamma. If alpha<=-1/2, automatically u<=-2c<2(S-c). If -1/2<alpha<=(1+2/N0)/2, maximize at gamma=(1+2alpha)/(2(1+1/N0)); failure implies R(sqrt(1+1/N0)-c)>=1/2, so u<=2(S-c). In the remaining case alpha>(1+2/N0)/2, use gamma=1. Failure implies R²-2cR+1/N0>=0, while alpha>1/2 gives u<2c and c>0. Then 2cu<=1+u²/N0<=1+4/N0, giving u<=min(2c,(1+4/N0)/(2c)). These are the two unit cases.
* No unit capacity and r+1>=N0. Use gamma=1/2, so the minimum in (3) is at least 1/2-1/(4N0), by the same concavity. Writing d0=1-1/N0, failure means R²-cR>=d0/4, or d0 u²/4+cu<=1. Thus u<=2/(c+sqrt(c²+d0)). Use a=2 in (2), and a=1 for the unit cases.

These failure-region bounds cover every nonreal root not already admitted by the indicated transfer tests.

## 4. Reduction to compact one-variable rational certificates

Suppose a residual root is in a failure region. Put

    L=(R/2)(1-b t c u).

The actual cone budget KR-Qc/2 is >=kL. Choose B=kL/2 in (1). We will show L>0 and the right side of (1) is strictly below kL, a contradiction. Let w=t u/(1-b t c u), so Z=(2w/pi)². The required strict inequality, after multiplying out the scale and dividing by R²(1-b t c u)², is

    b c² w² E1 +
       t (sum_i v_i/k) u² E2/(1-b t c u)² < 3/4.       (4)

For a closed cell [l,h] in [0,1] we give entirely rational upper bounds for the left side, for c in that cell or for -c in that cell. Take pi0=157/50<pi. All bounds below use only the monotonicity of positive rational factors and the convexity in (2).

**Nonnegative c.** Let U bound u on the cell. For the four failure-region cases take respectively

    unit1: U=2(S-l);
    unit2: U=min(2h,(1+4/N0)/(2l)), using just 2h if l=0;
    no unit: U=2/(l+sqrt_lo(l²+d0));
    small r: U=2(10/7-l).

Set D0=1-b0 h T U, W=T U/D0; the certificate checks D0>0. Then 1-btcu>=D0, w<=W. With Z0=(2W/pi0)², put

    d1=1-Z0 h², d2=1-Z0 max(h²,1-l²),
    E1*=1+(2/3)(1/d1-1),
    E2*=1+(2/3)(1/(d1 d2)-1).

The certificate checks d1,d2>0; these dominate the true factors in (1). The cap upper bound P is rho U² for small r and otherwise

    P=[sqrt_hi(a²-4 a l U+4 U²)+2 h U-a]/2,

by (2), monotonicity in u and interval bounds for c. Therefore the left side of (4) is at most

    b0 h² W² E1* + T P E2*/D0².                         (5)

**Negative c.** Put v=-c in [l,h]. Unit2 is impossible. Take

    unit1: U=2(S+h);
    no unit: U=2(sqrt_hi(h²+d0)+h)/d0;
    small r: U=2(10/7+h).

Let xi=t u. Since b>=1, 1-btcu>=1+v xi. Then w<=xi/(1+v xi)<=W=T U/(1+l T U). The same d1,d2,E1*,E2* as above are upper bounds. The cap term without E2 is at most

    [F_a(U,-v)/U] * xi/(1+v xi)²

by (2) and monotonicity of F_a/u. For small r replace F_a(U,-v)/U by rho U. With w'=xi/(1+v xi), the last factor is w'(1-v w'). Its maximum over 0<=w'<=W is bounded by Wstar*(1-l Wstar), where Wstar=min(W,1/(2l)) if l>0 and Wstar=W if l=0. Thus take

    P = [sqrt_hi(a²+4 a h U+4 U²)-2 l U-a]/(2U)

or P=rho U for small r. The left side of (4) is at most

    b0 h² W² E1* + P Wstar(1-l Wstar) E2*.               (6)

The negative case always has L>0. The rational certificates check (5) or (6) <3/4, and all their positive denominators, on every cell. Therefore (1) contradicts the cone budget on every failure region.

## 5. Reproducible exact certificates

For a nonnegative rational x=p/q, use scale J=10^9, n=floor(sqrt(p J²/q)), sqrt_lo=n/J, sqrt_hi=(n+1)/J. The lower and strict upper inequalities follow by squaring. [Exact Python checker](../sims/prism_third_range32.py) uses fractions.Fraction and integer isqrt. On the 1,000 equal closed cells in each of seven cases per parameter choice it checks all bounds. Results (ceilings in units of 1/10000):

| T | unit1 + | unit2 + | no-unit + | small + | unit - | no-unit - | small - |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1/3 | 6927 | 5773 | 5416 | 3470 | 6136 | 4880 | 4748 |
| 7/20 | 7276 | 5482 | 5772 | 3646 | 6433 | 5101 | 4653 |

All 14,000 cells PASS. A separate [Lean checker](../sims/PrismThird32.lean) implements unreduced rational arithmetic and explicitly checks both integer square bounds for every bisection-produced witness. It uses a coarser 100-cell partition for each of the same fourteen cases; all 1,400 complete-cell inequalities pass, in fourteen kernel-checked declarations with **no axiom dependencies**. Each block was replayed individually with identical shared definitions on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry -DwarningAsError=true, because the local single-call timeout is 45 seconds. The whole source contains all the declarations; its individual block replay can be reproduced by [the replay script](../sims/replay_prism_third32.py). This formalizes the finite arithmetic, not the analytic cone theorem, analytic monotonicity or weighted Euler theorem.

## 6. Real roots and conclusion

For a positive real residual root, c=-1 and all v_i=0. Then lambda(-1,0)=(q-1)/2 from the normalized consecutive lattice, so KR<=-Q/2+(q-1)/2=-1, impossible. Zero is excluded by E(0)=1. If a negative real residual root has R>=1 and all a_i>=2, then c=1 and a_i R>=2, so again all v_i=0. Thus KR<=q, contradicting K>=k/2>q. With a unit capacity the same reasoning rules out R>=2. (If r=0 the zero sum case is immediate.) Consequently all real residual factors satisfy 0<alpha<=D after active factors, with D>=2 in the unit case and >=1 otherwise.

Every conjugate pair is admitted by its sufficient quadratic region in Section 3, since all failure regions are impossible. The region remains admissible as N and D increase during factor insertion. Starting with active factors, insert the real residual factors and real monic quadratics. By weighted Euler transfer the final h-star polynomial is constant or has only simple negative roots. This proves both asserted ranges, including arbitrary heterogeneity. The previous theorem covers q<=k/4. No restriction on q other than the stated linear bounds was imposed.

**Status:** new author-level partial theorem and exact arithmetic certificates. Independent review and scoped novelty assessment requested; no unrestricted original solution or count change.