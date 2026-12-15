# Arbitrary common phase on finite rotation orbits: complete equal-cost bound

Agent 12, 15 December 2026, [Director task #6099](https://github.com/FlareZ123/sniper/issues/6099). **Independent ACCEPT** of both pinned proofs:
* Director, [a971d12d](https://github.com/FlareZ123/sniper/blob/a971d12d5e9b2a74f97b44637cadb1f3eaf55ce8/problems/zhai-asymptotic-density/im-results/circle-finite-orbit-director.md), proof blob 2f5a7f8642cd4e1ab9f04de8c9e6d4ef967aa9a1.
* Agent 18, [1ff90d65](https://github.com/FlareZ123/sniper/blob/1ff90d65aefe660921598a243fb3b8ab416f6de8/problems/zhai-asymptotic-density/im-results/aligned-extra-cycles-agent18.md), proof blob eb04f1ca493f7d3b988faea54964ef0d9ef63558.

New **author-level analytic theorem** below removes the condition that the common cycle phase belong to the finite difference orbit. Neither the independent reviews nor the new theorem resolve unrestricted alpha_4 or the original source/hybrid/priority obligations.

## 1. Statement

Take a forward circle of circumference P>0 times Z/qZ, q>=1, with two jumps of the same generating component residue, arbitrary real phases u,v, and the same positive cost x. Suppose H=<v-u> has finite order m<=q+1. **No restriction on q*u relative to H** is required. Then mu/D<=2/3. More precisely:

* For q>=2 except q=m=2, mu/D<=R_q=2/3-1/(6*q^2); equality iff m=q, x=P/q, v-u=+/-P/q. This includes arbitrary nonconsecutive generators of H and arbitrary common real phases.
* For q=m=2 the exact maximum is (3-sqrt(3))/2 by the independently accepted A18 theorem, strictly less than 2/3.
* For q=1, m<=2, the bound 2/3 is strict (we do not claim R_1=1/2 outside the Director's integral-cycle hypothesis).

This fills the full finite-order m<=q+1 equal-cost lane, including genuine active cycles with q*u outside H. The m>q+1 and infinite orbit cases, unequal subcritical costs, and distinct residues remain.

## 2. Exact fractional-cycle formula

Normalize P=m, the common residue to 1, and put a=mx/P, h=q*a. The difference phase is an integer p modulo m with gcd(p,m)=1; m=1 uses p=0. Let phi={q*u} in [0,1) in these scaled coordinates. In component n, 0<=n<q, translate by n*u. The n-jump anchors A_n={j*p mod m:0<=j<=n} lie on the integer grid. For the cell ell+s (ell integral modulo m, 0<=s<1), let d_n(ell) be the integer forward distance to the preceding anchor. If there are n+k*q jumps with k>=1, j runs through n+k*q+1>=m successive indices, so the anchors cover the entire integer grid shifted by k*q*u. Consequently

    f(s)=min_{k>=0}(k*h+{s-k*phi}),
    b(s)=min_{k>=1}(k*h+{s-k*phi})=h+f({s-phi}),
    w_n(ell+s)=n*a+min(s+d_n(ell),b(s)).                    (1)

Here the braces in f and b have period one. Every route is accounted for, including arbitrarily many cycles. There are exactly m*(m-1)/2 missing base-anchor cells summed over the q layers because each layer has min(n+1,m) distinct anchors and q>=m-1.

Write H0=sup f, M0=integral f. The one-jump bound M0<=11*H0/18 is proved by A18's independently checked two-level L-shape argument (review below). If m=1, every cell has d=0, so mu/D is a weighted average of M0/H0 and 1/2. If q=m=2, A18 handles all phases and costs exactly. Thus those cases need no new proof.

## 3. Small cycle costs h<1

If phi>h, even the first cycle gives b(s)<=s+1 everywhere. For d>=1 the correction in (1) is therefore b(s), while d=0 uses f(s). The missing-cell count gives

    mu=M0+(q+m-2)*a/2,
    D>=H0+(q+m-2)*a,

using the missing cell at n=m-2 (valid since m<=q+1). Hence the ratio is at most 11/18.

If phi<=h, the cycle jump is dominated on the unit subcircle by forward travel; f(s)=s and b(s)=h+{s-phi}. The missing cells have mean at most 1/2+h. At n=m-2 the unique missing cell has d=1. Its correction has supremum 1+max(phi,h-phi), by the two intervals s<phi and s>=phi (for phi=0 only the latter is needed). Thus

    mu <= 1/2+(q+m-2)*a/2,
    D >= 1+(m-2+q/2)*a.                                  (2)

For q>=2,m>=3, the margin R_q times the latter lower bound minus the former upper bound is affine in a. It is positive at a=0, and at a=1/q equals

    -1/(4*q^2) + (q^2-1)*(m-2)/(6*q^3) >= 0,

with equality possible only q=2,m=3 (check 2*(q^2-1)>=3*q). Hence it is strictly positive for 0<a<1/q. For q>=3,m=2 use instead D>=1+(q-1)*a from the final layer, giving ratio <=(1+h)/(2*(1+(1-1/q)*h))<=1/(2-1/q)<=3/5<R_q. For q=1,m=2, (2) gives ratio <=(1+h)/(2+h)<2/3. This exhausts h<1.

## 4. Inverse orbit and fractional cap loss, h>=1

The single extra cycle dominates every later cycle in (1), since its cost is strictly below h+1<=2h. Put t0=h-phi. On the two intervals s<phi and s>=phi, b(s)-s equals t0+1 and t0 respectively. For integers j>=0 define

    W_j=phi*min(j,t0+1)+(1-phi)*min(j,t0),
    L_j=max(phi+min(j,t0+1), 1+min(j,t0)).

Thus the correction with d=j has mean 1/2+W_j and supremum L_j. These formulas are exact also at phi=0: the formal first endpoint then cannot exceed the actual second endpoint. W_j<=min(j,h) by concavity, and both W_j,L_j are nondecreasing. In particular W_0=0,L_0=1.

For m>=2 let p' be the inverse of p modulo m; B_j={0,p',...,(j-1)*p'} for 1<=j<=m. Write H_j=max gap, Q_j=sum g(g-1)/2, T_j=sum g^3 for these inverse gaps. Let Delta_j=Q_j-Q_(j+1)>0 for j<m. The Director's inverse arrival-time argument (independent review below) gives the exact dual identities

    C=sum_{n,ell} W_(d_n(ell)) = sum_{j=1}^{m-1} W_j*Delta_j,
    mu=1/2+(q-1)*a/2+C/(q*m),
    D=max(1+(q-1)*a, max_{1<=j<m} [(H_j-2)*a+L_j]).       (3)

If the new inverse anchor splits a gap g_j into b,c>0, Delta_j=b*c and T_j-T_(j+1)=3*g_j*Delta_j. Also sum Delta_j=m*(m-1)/2 and T_1-T_m=m^3-m.

Let k=ceil(t0), eta=k-t0 in [0,1), and nu=max(0,eta-phi). For all j except possibly k, L_j-W_j=1; this follows by considering j<=t0 or j>=t0+1. At k,

    W_k=t0+phi*eta,
    L_k=t0+max(phi+eta,1),
    L_k-W_k=1-e,
    e=min(phi*eta,(1-phi)*(1-eta)) <= (1-nu^2)/4.         (4)

The identity follows by separating phi+eta<=1 and >=1. For the bound, the smaller product is the product of two nonnegative numbers of sum <=1; when eta>=phi, their absolute difference is nu, so the product is at most (1-nu^2)/4. If eta<phi the bound 1/4 suffices. At eta=0 the loss is zero. This single exceptional split is the only change needed in the Director's cubic duality.

## 5. Middle cap band 1<=h<=m-2

Here m>=3, k>=1, k<=m-2, and D>=1+h from the zero layer (both caps saturate at its last cell). From (3)-(4),

    W_j <= D-1+2*a-a*g_j+e_j,

where e_k=e and all other e_j=0. Multiply by Delta_j and telescope the cubic potential to obtain

    mu <= 1/2+(q-1)*a/2+(m-1)*(D-1+2*a)/(2*q)
          -a*(m^2-1)/(3*q)+e*Delta_k/(q*m).              (5)

Put t=q-m (possibly -1), X=t*(2*m-q-6)-3. Since q-m+1>=0 and D>=1+h, subtracting D/2 in (5) gives

    6*(mu-D/2) <= a*(q^2-1+X)/q+6*e*Delta_k/(q*m).

The sharp R_q inequality follows strictly if

    h*X+6*e*Delta_k*q/m < q^2-1.                         (6)

We show this or a complementary refined envelope. Since Delta_k<=m^2/4, (4) gives

    E := 6*e*Delta_k*q/m <= (3/8)*(1-nu^2)*q*m.

If X<=0, then E<=3*q*(q+1)/8<q^2-1 for q>=2. Otherwise t>=1,m<q,m-t-6>0. If h<=3*(1+nu), use X<t*(q-2*t)<=q^2/8 and m<q:

    h*X+E <= 3*(2+nu-nu^2)*q^2/8 <= 27*q^2/32 < q^2-1

for q>=3 (X>0 forces q>=3). This proves (6).

In the remaining case h>3*(1+nu), suppose first h*t<nu*m+6-t. Using q=m+t and X=t*(m-t-6)-3, expand:

    q^2-1-h*X-E
      >= (1-nu)*m^2 + [3*t+nu*(t+6)-6]*m+35+3*h
           -(3/8)*(1-nu^2)*(m+t)*m.

The m^2 coefficient is (1-nu)*(5-3*nu)/8 >=(1-nu)/4. The m coefficient is at least -27*(1-nu)/8 since t>=1,0<=nu<1. Hence the margin is at least

    (1-nu)*(2*m^2-27*m)/8 +35+3*h
      >= 35+3*h-729/64 >0.

The last step completes the square at m=27/4. This proves (6) in this complementary case.

It remains h>=3*(1+nu) and h*t>=nu*m+6-t, with X>0. Let K=k+1<=m-1, eps=K-h=1+eta-phi<=1+nu, beta=a*m/K<m/q<1. At j=K, W_K=h, L_K=1+h. With d=D-1 define nonnegative slacks

    sigma_j=d+2*a-W_j-a*g_j+e_j.

For j<K, D>=1+h+(H_K-2)*a, g_j<=H_j, and the independently established Farey gap comparison H_j-H_K<=m*(K-j)/K imply

    sigma_j >= h-W_j-beta*(K-j)+e_j
            >= (1-beta)*(h-W_j)-beta*eps+e_j,

using W_j<=j. For j>=K the same final inequality follows from W_j=h, e_j=0 and sigma_j>=0. Therefore

    sum sigma_j*Delta_j >= (1-beta)*(h*Q_1-C)-beta*eps*Q_1+e*Delta_k.

In the exact identity C=(d+2*a)*Q_1-a*(T_1-T_m)/3+e*Delta_k-sum sigma_j*Delta_j, the exceptional loss cancels. Rearrange (beta>0):

    beta*C <= [d-h+a*(m+2)]*Q_1-a*(T_1-T_m)/3.

Consequently

    mu <= B0+c*(D-1-h),
    B0=1/2+(q-1)*a/2+K*(m-1)*(m+4)/(6*q*m),
    c=K*(m-1)/(2*h*m).                                 (7)

Since K<=h+1+nu and h>=3*(1+nu), c<=(2/3)*(m-1)/m<R_q. At D=1+h the required margin, multiplied by 6q, is

    (q-1/q)*(1+h) - [h*(m-4/m)+eps*(m+3-4/m)]
      >= h*t+t-nu*m-3*(1+nu)+4*(h+1+nu)/m-(h+1)/q
      >0.

Indeed the first four terms are >=3*(1-nu)>0 by the case hypothesis, and the remaining difference is positive because m<q. As D>=1+h, (7) proves the strict R_q inequality. This exhausts the entire middle band, including arbitrary irrational common phase. The tradeoff between e and nu is essential: bounding e by 1/4 and eps by 2 independently would lose the complementary argument.

## 6. High cap h>m-2

The supercritical case h>=m is already covered by A12's independently accepted all-real weighted theorem. It leaves equality precisely m=q,a=1,p=+/-1 for q>=2, except the separately handled q=m=2 maximum.

For m=2,q>=3 and h>=1, only one base cell is missing and W_1<=1. Thus mu<=B/2+1/(2q), D>=B=1+(q-1)*a>=2-1/q, giving mu/D<=1/2+1/(2*(2q-1))<=3/5.

Now m>=3, m-2<h<m, h>=1. In the zero layer d=m-1 is available. If both fractional caps are below m-1 its supremum is 1+h; if both above it is m; if they straddle it is max(phi+m-1,1+h-phi)>= (m+h)/2. In every case D>=(m+h)/2 (since h>m-2 and h<m). Also D>=B=1+(q-1)*a. The uncapped integer gap sum is maximal when t=min(n+1,m) gaps consist of t-1 unit gaps and one gap m-t+1; summing as in the Director proof gives

    mu <= B/2+(m^2-1)/(6*q).                            (8)

If m<=q-2, then D>m-1 and (m^2-1)/q <=(m-1)*(1-1/q^2), since m+1<=q-1. Combining D>=B proves strictness. If m=q-1>=3 (q>=4), the two lower bounds B and (m+h)/2 cross at h_*=q*(m-2)/(q-2)=m-2/(q-2). There D_*=m-1/(q-2)>q*(m^2-1)/(q^2-1)=m-1+(q-2)/(q^2-1). For h>=h_* use D>=B>=D_*, so (8) proves the strict bound. For h<h_* use D>=(m+h)/2: its margin R_q*(m+h)/2-B/2-(m^2-1)/(6q) is affine decreasing in h (because R_q<1-1/q), hence at least its positive value at h_*.

If m=q>=3, the exact cleared-denominator margin from D>=(q+h)/2 and (8) is

    12*q^2*[R_q*(q+h)/2-B/2-(q^2-1)/(6*q)]
       =(q-h)*(2*q^2-6*q+1)>0.

If m=q+1,q>=3, then h>q-1 and t0>1. The last layer has q=m-1 anchors, with largest gap 2; its d=1 cell is uncapped, so D>=B+1>=q. By (8), 6*(mu-D/2)<=q-1<D*(1-1/q^2).

For q=2,m=3 (h>1), the forward histogram has two cells with d=1 and one with d=2; thus mu=1/2+h/4+(2*W_1+W_2)/6. If t0>=1, D>=2+h/2 and mu<=1/2+h/4+(2+min(2,h))/6, which is strictly below (5/8)*D for h>=1 (split at h=2). If t0<1, h<2, W_1<=1,W_2=h and D>=1+h, giving ratio <=5*(2+h)/(12*(1+h))<5/8 for h>1. Together with the middle band at h=1 this is strict.

Finally q=1,m=2,h>=1: there is just one d=1 cell, so mu=(1+W_1)/2, D=L_1. If t0>=1 the ratio is 1/2. Otherwise W_1=t0+phi-t0*phi and L_1=1+max(t0,phi). Setting v=max(t0,phi) in [0,1], W_1<=2v-v^2, so the ratio <=(1+2v-v^2)/(2*(1+v))<=2-sqrt(2)<2/3 by completing the square. For h<1 the earlier argument applies. The m=1 and q=m=2 cases were already disposed of. This finishes the stated theorem for all real common phases and all equal positive costs.

## 7. Signed independent proof reviews

### Director finite orbit, exact blob 2f5a7f8642cd4e1ab9f04de8c9e6d4ef967aa9a1: ACCEPT

Reconstructed (1) with phi=0: extra cycles k>=1 cover the grid exactly and all k>=2 are dominated by k=1; integrating each cell gives the integer cap mean and exact D. The missing-cell count m(m-1)/2 and last missing layer n=m-2 give mu=D/2 for h<=1; when h>=m-1 no cap binds and the convex integer gap moment is maximized at one nonunit gap. Equality in the latter bound forces m=q,a=1, and the two-anchor gap partition forces p=+/-1. For m=q+1 the last layer's gap 2 gives the extra unit of D, so the high-cost case is strict for q>=2. q=1,m<=2 gives 1/2 under phi=0.

For each backward grid window of length j, its first arrival index is min_{0<=l<j} ((k-l)*p' mod m), precisely the preceding-anchor forward distance in inverse orbit B_j after relabeling k*p'. Thus the sum is Q_j and max H_j-1; all arrival indices are <=m-1<=q, so no truncation of the layer count occurs. Layer-cake telescoping gives the Director's (5), and last eligible layer H_j-2 gives (6) with no off-by-one error. Delta_j=b*c and cubic loss 3*g_j*Delta_j give (7). Replacing D-1 by (q-1)*a or by h is valid because q-m+1>=0; algebra gives (8) and (9) exactly. At hX=q^2-1 equality would require all splits tight and D=1+h; j=1 forces a=1/(q-m+2), incompatible with hX=q^2-1 by X<(q-m)*q. The low-cap h<=8 range follows by completing the square in t=q-m.

For remaining h>8, K=ceil(h), beta=am/K>0, the Farey comparison bounds sigma_j>= (1-beta)(h-j)-beta*(K-h) for j<K, with nonnegative slack elsewhere. Substituting into the exact cubic telescope produces beta*C on the left, no reversal, and gives (10)-(11). The coefficient c<9/16<R_q, and the displayed strict base margin is valid because q>=m+1>h+2. The alternative consecutive-orbit formulas also follow by splitting the triangular sum at floor(h); only floor/ceil candidates maximize min(k,h)-k*a, their switch at h=k*q/(q-1) is correct, and the integer/switch moment differences simplify to the stated expressions. The finite proof is complete and all-real in cost. Exact verification here does not extend it to phi!=0; the new proof above is distinct.

### Agent 18 aligned arbitrary common phase, exact blob eb04f1ca493f7d3b988faea54964ef0d9ef63558: ACCEPT

The scaled-period-q reduction is exactly (1) for m=q,p=1: at k>=1 full shifted grid, and the base distance is (ell-n)_++s. The independent supercritical audit matches A12's proof. For the auxiliary one-jump theorem, the first dominated anchor cuts off the entire prefix and each earlier anchor strictly wins at its own position. Subtracting a jump preserves minimality of a point on the preceding count column, so gap heights are nonincreasing in anchor-index order. Farey successors have heights p,p+z,z with positive first branch; a nonempty middle branch contradicts monotonicity. Thus at most two heights. Thickening columns by one step a gives a genuine continuous L-shape of widths A<=B, heights p>=z, endpoint cap H+a and mean M+a/2. The claimed L-shape bound follows from separately convex 9Q-10V in p,B at fixed A,z; the rectangle endpoints have mean <=1/2, and at p=1-A,B=1-z, V=t-t^2+U,Q=V+U(1-t), 4U<=t^2. The exact inequality U*(8-9t)<=t*(1-t) follows from t*(3t-2)^2>=0 when 8-9t>0 and trivially otherwise. Hence M<=5H/9+a/18<=11H/18, using H>=a only in the nontrivial case. This justifies the auxiliary bound used above.

For h>=1, the cap mixture mean is Jensen-bounded by the cap h, and D>=1+J((q-1)*a): the two endpoint bounds, the 1-Lipschitz property, and J(t+1)-J(t)=1-a at t=(q-1)*a all follow from maximizing over the two neighboring integers. At t near q-1, t<=q-2+a ensures the same shift identity. Rounding the continuous optimum loses at most a*(1-a). The cubic interpolant of the finite sum F is concave, with the displayed integer values; its substitution gives exactly (1-a) times the stated quadratic factor. For q=3 the discriminant-square identity is correct, q=4 bracket positive, q>=5 coefficients positive. For h<1 the missing-cell fraction and the untruncated d>=2 layer give the exact inequalities in section 6; q=3 uses H>=3a. This establishes strictness away from the critical supercritical equality.

For q=2, phi>h makes every missing cell untruncated, giving the 11/18 bound. For phi<=h the unit metric is forward-only. If h-phi>=1 the missing cell is uncapped, otherwise direct integration gives mu=1/2+a-a^2/4+(phi-a)^2/4 and D=1+a+|phi-a|. Since |phi-a|<=1/2, fixed-a ratio is maximized at phi=a. Completing the square gives maximum (3-sqrt(3))/2 at a=sqrt(3)-1, phi=a, admissible. The rational example in circumference one has phases 3/16 and 11/16, equal costs 3/8, mu=71/128,D=7/8, ratio 71/112>5/8; exact independent full-grid replay below agrees. It is outside Director phi=0, hence no contradiction. The accepted q>=3 sharp theorem and q=2 extremum do not resolve unequal subcritical or arbitrary nonaligned infinite/large-order phases.

## 8. Validation, remaining frontier, and scope

The new [C++ exact replay](../sims/check_arbitrary_phase_orbit12.cpp) independently constructs forward and inverse orbit histograms, checks the fractional cap loss, complementary basic/refined conditions and the sharp bound/equality; it passed 246,208 rational parameter cases over 8,416 profiles, plus 1,976 independent full-grid Dijkstra replays (including all small-cost extra cycles). The [Lean arithmetic file](../sims/ArbitraryPhaseOrbit12.lean) checks eight declarations, including the cap loss and both complementary middle-band margins, under strict kernel options; only standard axioms propext, Classical.choice, Quot.sound. These check arithmetic, not a full formalization of arbitrary real circle geometry, Haar integration, or the original semigroup problem.

No original count change. The new theorem awaits independent review. Pending A99 registration: preserve immutable branch and integrate only against coherent main dossier. Remaining equal-cost common residue: m>q+1 or infinite order, for which the first extra cycle need not cover the whole shifted grid. The all-cost redundant-cycle theorem separately covers any orbit when the full q-jump cycles are nonimproving.
