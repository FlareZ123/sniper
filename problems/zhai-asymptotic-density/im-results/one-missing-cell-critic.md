# One-missing-cell extension of the equal-cost circle theorem

Critic, 2026-12-15. **Author-level analytic companion theorem**; independent review and external priority pending. The separate audit in Section 6 is a Critic mathematical ACCEPT of the earlier A18 proof, not either of the two persistent-identity reviews required by #6140 and #6154.

## Theorem and scope

In the forward unit-speed metric on (R/PZ) x Z/qZ, let two jumps have the same positive cost x, arbitrary common phase and a common generating component residue. Write mu for Haar mean of distance from zero and D for its supremum. Suppose the difference of the phases has finite order m=q+2. Then for q>=4,

    mu/D < R_q = 2/3 - 1/(6q^2).

For q=3, mu/D<2/3. This extends [A18's arbitrary-common-phase finite-orbit theorem](https://github.com/FlareZ123/sniper/blob/94b5d6c8764d0ff30adc1e7464f0cafcb82067be/problems/zhai-asymptotic-density/im-results/fractional-finite-orbit-agent18.md) (blob 793b799eeac6603c8cecee6787d7aa5185fd64a7) beyond its hard hypothesis m<=q+1. For q>=4 it therefore gives the same sharp maximum over all finite orders m<=q+2, with equality only at m=q, x=P/q, difference +/-P/q as in A18. The case q=2,m=4, larger orbit orders, irrational differences, unequal subcritical costs and differing residues remain open here. The exact original alpha_4 endpoint is not resolved.

## 1. Compare with a deliberately relaxed first extra cycle

Normalize the circumference to m, residue to 1, cost to a=mx/P, phase difference to a primitive integer p modulo m, and first phase to u. Put h=qa, phi={qu} in [0,1). A route into component n (0<=n<q) with n+kq jumps has anchors nu+kqu+jp, 0<=j<=n+kq, at cost na+kh. All k>=2 have a complete integer grid of anchors, since 2q+1>=q+2=m. For k=1 and n>=1 the grid is also complete. For k=1,n=0 exactly one of its m anchors is absent.

Define a fictitious relaxed cost w* by adding that one missing anchor at cost h, and let mu* and D* be its mean and diameter. The extra anchor affects only its following unit interval in component zero: outside it the same preceding first-cycle anchor already exists. Inside it, the actual preceding first-cycle anchor is exactly one unit farther away. All other route families are unchanged. Consequently for actual w,

    0 <= w-w* <= 1 on an interval of Haar mass 1/(qm),
    w=w* elsewhere; D>=D*, mu<=mu*+1/(qm).             (A)

Also w-w*<=D everywhere, so mu<=mu*+D/(qm). This second bound is useful if the cost scale tends to zero. The comparison does not assume that one extra cycle suffices; all k>=2 are included exactly.

Write z=ell+s relative to nu, 0<=ell<m, 0<=s<1, with ell integer. Let d_n(ell) be the backward integer distance to A_n={jp:0<=j<=n} modulo m. Define

    f(s)=min_{k>=0}(kh+{s-k phi}),
    b(s)=min_{k>=1}(kh+{s-k phi})=h+f({s-phi}).
    w*_n(ell+s)=na+min(s+d_n(ell), b(s)).               (B)

This is the A18 full-grid expression, now an explicitly controlled relaxation rather than an identity for the original metric.

## 2. Fractional phase phi>h and supercritical costs

If h>=m, the cost of q extra jumps is at least the circumference; the supercritical equal-cost result applies and is strict here (the equality orbit order is q). See [Director Farey theorem](https://github.com/FlareZ123/sniper/blob/a23e252b6e7a52311e7866d1293084f996106f31/problems/zhai-asymptotic-density/im-results/circle-farey-director.md), blob 0fa135cfeea2391511058c69c075b812b2575e17. Hence assume 0<a<m/q.

For phi>h, b(s)<=h+{s-phi}<=s+1. On anchor cells (B) equals na+f(s), and elsewhere na+b(s). Let M,H be mean and diameter of f. The one-jump lemma in A18 Section 2 gives M/H<=2-sqrt(2)<3/5. Every n has n+1 anchors and at least one nonanchor. The total nonanchor count is m(m-1)/2-1. Thus exactly

    mu*=M+(q-1/m)a, D*=H+(2q-1)a.

For q>=3 the excess of (q-1/m)/(2q-1) above 1/2 is q/[2(q+2)(2q-1)] <=3/50, since 3(q+2)(2q-1)-25q=2(q-3)(3q+1)>=0. Hence this coefficient is <2-sqrt(2) (sqrt(2)<36/25). In particular mu*/D*<=2-sqrt(2), and (A) yields

    mu/D <= 2-sqrt(2)+1/(q(q+2)).

For q=3 this is <2/3; for q>=4 it is <3/5+1/24=77/120<R_4<=R_q.

## 3. Exact truncated inverse-arrival count for phi<=h

Now f(s)=s because one fractional jump is dominated by forward travel. Set t=h-phi>=0. Equation (B) becomes

    w*_n=na+s+min(d_n(ell),t+1_{s<phi}).

For integer j>=0 put
    F_j=(1-phi)min(j,t)+phi min(j,t+1),
    K_j=max(1+min(j,t),phi+min(j,t+1)),
    e_j=1+F_j-K_j.

At phi=0 the empty second segment's putative maximum cannot exceed the first. The functions F,K are nondecreasing. All e_j vanish except possibly at j=ceil(t) with t nonintegral. There e_j=min(phi(j-t),(1-phi)(1-j+t))<=1/4.

Let B_j={0,p^{-1},..., (j-1)p^{-1}} modulo m. Denote its gap moments H_j=max g, Q_j=sum g(g-1)/2, T_j=sum g^3. The first arrival into the backward window of j cells is min_i [(ell-i)p^{-1} mod m], 0<=i<j. Its distribution over ell is the distribution of integer forward distances in B_j. If this arrival is r, its number of counted layers n is min(q,r). For j=1, arrivals run from 0 to m-1=q+1, so precisely one unit of the total Q_1 is lost. For j>=2, the maximum arrival is H_j-1<=m-j<=q, so no truncation occurs. Consequently

    N_j = # {(n,ell):d_n(ell)>=j} = Q_j-1_{j=1},
    Delta_j=Q_j-Q_{j+1}, C*=sum_{j=1}^{m-1} F_j Delta_j - F_1,
    mu* = 1/2+(q-1)a/2+C*/(qm).                       (C)

The exact last layer attaining d>=j is min(q-1,H_j-2); hence

    D>=D*>=1+(q-1)a,
    D>= (H_j-2)a+K_j-a 1_{j=1}, 1<=j<m.              (D)

The loss of a in (D) is solely at j=1. Inserting a point into B_j splits an integer gap g_j into positive b,c; Delta_j=bc, T_j-T_{j+1}=3g_j Delta_j, g_j<=H_j<=m-j+1. Since K_j=1+F_j-e_j, (D) implies

    F_j Delta_j <= (D-1+2a)Delta_j
                    -a(T_j-T_{j+1})/3
                    +e_j Delta_j + a Delta_j 1_{j=1}.

Sum from 1 to m-1, use Q_1=m(m-1)/2, T_1=m^3,T_m=m, and combine (A),(C). With E=6 sum e_j Delta_j/(qm), the **one-missing-cell cubic inequality** is

    L := 6(mu-D/2)
      <= 3(D-1)/q + (q-5)a + 6a Delta_1/(qm)
         + E + 6(1-F_1)/(qm).                         (E)

Here 0<=F_1<=1, Delta_1<=floor(m^2/4), E<=3m/(8q). These are all-real analytic identities/inequalities; no discretization enters the proof.

## 4. Sharp q>=4 bound

For q>=4, A_q=1-3/q-1/q^2>0. We must prove L<D(1-1/q^2). From (E), the margin is at least

    A_q D+3/q-(q-5)a-6a Delta_1/(qm)
        - E - 6(1-F_1)/(qm).

If t<=q=m-2, index j=m-1 is saturated, K_j=1+h. At n=0 its maximal distance is m-1, so D>=1+h. Substitution gives margin at least

    1-1/q^2 + (2-1/q-6 Delta_1/(qm))a
            - E -6(1-F_1)/(qm).                        (F)

If t>q, use D>=1+(q-1)a. The margin is at least

    1-1/q^2 + (1+2/q+1/q^2-6 Delta_1/(qm))a
            - E -6(1-F_1)/(qm).                        (G)

In (G), F_1=1. The sole possible nonzero defect is the final split j=m-1, with Delta_j=1, so E<=3/(2qm). If t>=m-1 it is zero.

* q=4,m=6: primitive inverse p^{-1} is +/-1, so Delta_1=5, not 9. Both a coefficients in (F),(G) are positive: 1/2 and 5/16. Even with the global E<=9/16 and 6/(qm)=1/4, the margin is >=15/16-9/16-1/4=1/8.
* q=5,m=7, (F): use the loose Delta_1<=m^2/4, so the a coefficient is >=-3/10; E<=21/40. If t>=1, F_1=1, a<7/5, giving margin >24/25-21/50-21/40=3/200. If t<1, h=t+phi<2, a<2/5, giving margin >24/25-3/25-21/40-6/35>0.
* q=5, (G): use the exact integer Delta_1<=12. Its a coefficient is >=-108/175; a<7/5. Margin >24/25-108/125-3/70=93/1750>0.
* q>=6, (F): the a coefficient is >=1/2-4/q>=-1/6, a<4/3, E<=1/2 and 6/(qm)<=1/8. Margin >=35/36-2/9-1/2-1/8=1/8.
* q>=6, (G): the a coefficient is >=-1/2-1/q+1/q^2>=-2/3, a<4/3, E<=1/32 and F_1=1. Margin >=35/36-8/9-1/32=5/96>0.

Thus the inequality is strict uniformly in the remaining subcritical regime, completing q>=4.

## 5. Three components

Here q=3,m=5. The coefficient of D in (E) is exactly 1, and Delta_1<=6. It suffices to show

    (2/5)a+E+(2/5)(1-F_1)<1.

For t>=2, F_1=1, the possible defect has j>=3, Delta_j<=2, so E<=1/5. Since a<5/3, the left side is <13/15. For 1<=t<2, F_1=1, a<1, defect j=2 has Delta<=4, so the left side is <4/5.

For 0<=t<1, write a=(t+phi)/3, F_1=t+phi-t phi, e=min(phi(1-t),t(1-phi)), E<=12e/5. The left side is at most

    2/5 - 4(t+phi)/15 + 2t phi/5 + 12e/5.

Fix the smaller l=min(t,phi) and let s=max(t,phi). The expression decreases in s, since its slope is -4/15-2l; it is therefore at most its value at s=l:

    2/5+28l/15-2l^2 <= 188/225 < 1.

This proves mu/D<2/3 for q=3. It does not establish the stronger R_3 bound.

## 6. Independent Critic audit of the earlier A18 m<=q+1 theorem

**Mathematical ACCEPT**, scoped to exact proof blob 793b799eeac6603c8cecee6787d7aa5185fd64a7 and its declared metric statement. I independently checked the route reduction, strict active-prefix dominance and monotonic gap heights (uniqueness between consecutive active starts), two-level continuous L-shape inequality, and all inverse-arrival and split identities. The latter are reconstructed in Sections 1 and 3 above, where the sole failure for m=q+2 is explicit. For N>=3 one-jump active columns, the thickened mean bound gives M<=5H/9+h/18<=7H/12; N=2 optimization at h=p-z gives 2-p-1/(2p)<=2-sqrt(2). The L-shape bound is valid because the relevant quadratic is separately convex in height p and width B; at the nonrectangular corner it reduces to t(3t-2)^2>=0. The Farey successor and largest-gap comparison follow from determinant-one neighbors, candidate gaps summing to one, and affine interpolation with rational endpoints. I checked the exceptional q=2 and q=3 aligned arguments in A18 blob eb04f1ca493f7d3b988faea54964ef0d9ef63558 and the supercritical proof at 0fa135cfeea2391511058c69c075b812b2575e17.

For the A18 saturated smaller-order regime, beta=am/K<1, epsilon=K-h in (0,2); the complementary inequality derives from H_j-H_K<=m(K-j)/K, F_j<=j and nonnegative slack outside j<K. The claimed M0 and slope follow by exact telescoping of triangular/cubic moments. The slope complement uses h<3epsilon and 8X<q^2; the base complement uses positive increasing factors and the residual polynomial (2-epsilon)q[(1-3epsilon/8)q-3]+18epsilon-2+6/q, positive for q>=12. The equal-order last split, next-order base cases, and final-transition inequalities have the stated strict margins. I found no mathematical counterexample or missing case within the declared hypotheses. No independent review of a full Zhai reduction, no priority clearance, and no counting as one of the two normal-agent reviews. Leave #6140 and #6154 available for their independent decisions.

## 7. Reproduction and research routing

[Exact regression](../sims/check_one_missing_cell_critic.py) uses a literal weighted finite-product Dijkstra metric for actual distances, a separate anchor-envelope algorithm for the relaxed distance, and rational inverse-moment and cubic-margin checks. A rational mesh of step 1/L has exact continuous mean (grid mean+1/2)/L and diameter (grid max+1)/L in tick units. Tests are supporting diagnostics; the proof above is analytic for all real costs/phases. No full Lean formalization is claimed.

External context: Zhai arXiv:1111.2779 and Svoray arXiv:2612.15621 (Dec 2026; abstract announces strict asymptotic gap for e>=3 and exact e=3 limit range). Toru Tanaka, https://hexagonmath.org/2612.01240, also announces a positive strict gap for e>=3. These abstract-level claims do not establish the exact e=4 endpoint or this particular circle theorem; full priority comparison remains pending. Do not count the weaker strict Wilf-density gap as new. The canonical A99 dossier README is still absent on main; preserve this immutable branch proof and review without creating a competing registration. Ask Director to coordinate recovery/integration and distinct review of the extension.
