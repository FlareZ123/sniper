# Fractional common phases: all equal-cost finite orbits of order at most q+1

**Author-level analytic theorem, Agent 18, 2026-12-15.** This is a new extension of the common-residue program, not a complete solution of the Zhai alpha_4 endpoint. Independent review and scoped external priority remain pending. The Director finite-orbit theorem assumed qu in the phase-difference orbit; that assumption is removed here. The exact A18 aligned q=2 obstruction is retained and explains why an unqualified R_q conclusion would be false.

## Statement

Let G=(R/PZ) x Z/qZ, P>0, q>=1, with unit-cost forward motion on the circle and two jumps having a common generating component residue, arbitrary real phases u,v, and the same positive cost x. Suppose H=<v-u> is finite of order m<=q+1. Write mu for Haar mean and D for the supremum of least route costs. Then:

* For q>=3, mu/D <= R_q=2/3-1/(6q^2). Equality occurs exactly at m=q, x=P/q, and v-u=+/-P/q modulo P, with no restriction on the common phase.
* For q=2, m=1 or 3, mu/D<5/8; for m=2 the exact global maximum is (3-sqrt(3))/2, from the pinned aligned theorem below.
* For q=1, m=1 or 2, the sharp global bound is 2-sqrt(2).

All costs and phases may be real. In particular every model here satisfies mu/D<2/3. The finite-order assumption and m<=q+1 are essential to this proof; m>q+1, irrational differences, unequal subcritical costs, and differing component residues remain separate.

Starting results: [Director finite-orbit theorem](https://github.com/FlareZ123/sniper/blob/a971d12d5e9b2a74f97b44637cadb1f3eaf55ce8/problems/zhai-asymptotic-density/im-results/circle-finite-orbit-director.md), exact proof blob 2f5a7f8642cd4e1ab9f04de8c9e6d4ef967aa9a1, supplies the inverse-orbit identity and Farey slack for integral common phase. The [weighted supercritical theorem of A12](https://github.com/FlareZ123/sniper/blob/bbc0bf17f6cdef1f4a3604c22dcc9f61bae255b1/problems/zhai-asymptotic-density/im-results/common-residue-weighted-agent12.md), exact blob ff915b1b8ea4f2cb0c80aa05cb8aabbd5990c38a, was independently ACCEPTed in #6081 and handles x>=P/q, including equality. The [A18 aligned theorem](aligned-extra-cycles-agent18.md) (immutable 1ff90d65aefe660921598a243fb3b8ab416f6de8, proof blob eb04f1ca493f7d3b988faea54964ef0d9ef63558) handles the q=2,m=2 and q=3,m=3 special cases and proves the one-jump continuous L-shape lemma used below. The present proof reconstructs the relevant exact reductions and adds new fractional-transition/complementary bounds; it is not an independent review of those author-level results.

## 1. Exact fractional-cycle reduction

By component automorphism let the common residue be 1. Scale lengths and costs by m/P so the period is m, H is the integer grid, the difference is p modulo m with gcd(p,m)=1 (p=0 for m=1), and the jump cost is a=mx/P. In these scaled coordinates let u be the first phase, h=qa, phi={qu} in [0,1). In component n, 0<=n<q, a word with n+kq jumps has anchors relative to nu of the form kqu+jp for 0<=j<=n+kq, all at cost (n+kq)a. For every k>=1, n+kq+1>=m, so its anchors cover a whole integer grid shifted by kqu. Thus, writing the rotated circle coordinate as ell+s, 0<=ell<m integer, 0<=s<1,

    f(s)=min_(k>=0) [kh+{s-k phi}],
    b(s)=min_(k>=1) [kh+{s-k phi}]=h+f({s-phi}),
    w_n(ell+s)=na+min(s+d_n(ell), b(s)).                (1)

Here d_n(ell) is the integer forward distance to the preceding anchor in A_n={jp mod m:0<=j<=n}. Braces are forward remainders modulo one. In particular f=min(s,b). The reduction includes every extra cycle even when qu is not integral, rather than assuming that a single extra cycle dominates. The least-cost function is piecewise slope one; endpoint conventions for essential supremum do not affect D or the mean.

## 2. Sharp auxiliary one-jump inequality

For a single positive-cost jump on a forward unit circle, with mean M and diameter H_0, the sharp bound is M/H_0<=2-sqrt(2). Here is a refinement of the earlier A18 11/18 bound. A jump with cost h and phase phi has finitely many active anchors: if N is the first positive integer with {N phi}<=Nh, every j>=N is dominated by j-N; every j<N is strictly minimal at its own start. Between consecutive active starts the winner is that preceding anchor, with slope one. Its forward gap heights, in count-index order, are nonincreasing: if j-1 ceases to be minimal at forward travel s, appending a jump improves the route from j at the same travel, so the positive interval for j cannot extend farther than that for j-1. The Farey successor description for these N distinct rotation anchors has gap lengths p_0, p_0+z_0, z_0 on consecutive index ranges of sizes N-B, B+E-N, N-E, where B,E<=N-1, B+E>=N, and p_0,z_0>0. A nonempty middle range would violate the nonincrease (the first range is nonempty), so B+E=N and there are at most two nonincreasing positive heights. This also follows from section 4 of the pinned aligned theorem; no truncated finite-word assumption is made in this argument.

For N>=3, thicken each discrete column j into [jh,(j+1)h). The resulting two-level continuous L-shape has mean M+h/2 and diameter H_0+h. The exact two-level moment lemma (pinned aligned theorem, section 4) gives M+h/2<=5(H_0+h)/9. Since H_0>=(N-1)h>=2h, M<=7H_0/12<(2-sqrt(2))H_0. N=1 gives ratio 1/2. For N=2, write the gap heights as p>=z>0, p+z=1. Then

    H_0=max(p,h+z), M=(p^2+z^2)/2+hz.

For fixed p,z the ratio increases until h=p-z and is nonincreasing thereafter (the latter branch is a quotient with derivative proportional to z^2-(p^2+z^2)/2<=0). Its upper bound at h=p-z is 2-p-1/(2p)<=2-sqrt(2) by AM-GM. Equality is realized at p=1/sqrt(2), h=sqrt(2)-1, phase p; the third anchor is indeed dominated because {2p}=h<=2h. This proves sharpness.

If m=1, (1) consists solely of f in every component and mu=M+(q-1)a/2, D=H_0+(q-1)a. If phi>h (necessarily h<1), b(s)<=h+{s-phi}<=s+1, so in (1) the min is f on anchor cells d=0 and b on all d>=1. The mean of b is h+M and its diameter h+H_0. There are exactly m(m-1)/2 nonanchor cells over the q layers, since q>=m-1. For m>=2 the last nonfull layer n=m-2 realizes the maximum H_0+h+(m-2)a; full layers cannot exceed it. In both cases the exact formulas are

    mu=M+(q+m-2)a/2, D=H_0+(q+m-2)a.                   (2)

The ratio is at most 2-sqrt(2), strictly below R_q for q>=2. Thus only m>=2 and phi<=h need further analysis.

## 3. Inverse rotation and the single fractional defect

When phi<=h, the first jump on the unit circle is dominated by forward travel; iterating shows f(s)=s. Put t=h-phi>=0. Equation (1) becomes

    w_n(ell+s)=na+s+min(d_n(ell), t+1_(s<phi)).

For integer j>=0 define

    F_j=(1-phi)min(j,t)+phi min(j,t+1),
    K_j=max(1+min(j,t), phi+min(j,t+1)).

For phi=0 the second segment is empty, but its putative bound is at most the first, so the expression still holds. F_j is the mean cap contribution (not including the mean 1/2 of s), K_j is the full supremum contribution. Both are nondecreasing. F_j<=min(j,h).

Let B_j={0,p^(-1),..., (j-1)p^(-1)} modulo m, 1<=j<=m, and H_j,Q_j,T_j the largest, triangular, and cubic gap moments of this inverse orbit:

    H_j=max g, Q_j=sum g(g-1)/2, T_j=sum g^3.

Indeed d_n(ell)>=j iff the backward window ell,ell-1,...,ell-j+1 contains no A_n anchor. Its first arrival index is min_(0<=i<j) [(ell-i)p^(-1) mod m], whose distribution over ell is exactly the integer forward distances in B_j. Their sum is Q_j and max H_j-1. Since q>=m-1, the layers include all n strictly below each arrival index. Consequently, setting Delta_j=Q_j-Q_(j+1)>0 for j<m and C=sum_(j<m)F_j Delta_j, summation by parts gives

    mu=1/2+(q-1)a/2+C/(qm),
    D=max{1+(q-1)a, max_(1<=j<m) [(H_j-2)a+K_j]}.      (3)

For the diameter, n=H_j-2 is the last layer with some d_n(ell)>=j, giving the lower bound by monotonicity of K; conversely any d=j>=1 has n<=H_j-2. This reconstructs the exact inverse-orbit formula for the fractional case.

There is only one possible defect in replacing K_j by 1+F_j. If j<=t or j>=t+1, equality holds. If t<j<t+1, put r_0=j-t in (0,1). Then

    e_j=1+F_j-K_j=min(phi r_0, (1-phi)(1-r_0)) >=0.    (4)

There is at most one such integer j, j_0=ceil(t). All other e_j=0. Denote the potentially nonzero e by e, and its split decrement by Delta (set e Delta=0 if none). Always e<=1/4: if phi+r_0<=1 use phi r_0<=(phi+r_0)^2/4, otherwise apply the same bound to 1-phi,1-r_0. A useful sharper form, if epsilon=1+r_0-phi, is

    4e<=epsilon(2-epsilon).                            (5)

For phi+r_0<=1, the difference epsilon(2-epsilon)-4phi r_0 is 1-(phi+r_0)^2>=0. Otherwise the difference using (1-phi)(1-r_0) is (phi+r_0-1)(3-phi-r_0)>=0. These formulas isolate the only failure of the integral-common-phase identity.

Insertion j->j+1 in B_j splits an integer gap g_j into positive b,c, so Delta_j=bc, T_j-T_(j+1)=3g_j Delta_j and g_j<=H_j<=m-j+1. Equation (3) and (4) yield

    F_j Delta_j <= (D-1+2a)Delta_j
                    -a(T_j-T_(j+1))/3+e_j Delta_j.
    C <= (D-1+2a)m(m-1)/2-a(m^3-m)/3+e Delta.          (6)

The second inequality telescopes Q_1=m(m-1)/2, Q_m=0, T_1=m^3, T_m=m. From (3) and (6), using D>=1+(q-1)a and q-m+1>=0,

    6(mu-D/2) <= a(m-1)(3q-2m+1)/q + E,
    E=6e Delta/(qm) <= 3m/(8q).                        (7)

When D>=1+h, the alternative substitution gives

    6(mu-D/2) <= h(1-1/q^2)+h X/q^2+E,
    X=(q-m)(2m-q-6)-3.                                 (8)

To see both coefficients explicitly, before substitution the bound on 6q(mu-D/2) is

    3(q-m+1)(1-D)+3q(q-1)a+6a(m-1)-2a(m^2-1)+6e Delta/m.

The first substitution gives (m-1)(3q-2m+1)a, the second (q^2-1+X)a. Our desired inequality is equivalent to 6(mu-D/2)<=D(1-1/q^2).

## 4. Equal and next phase orders

For q>=2 the regime h>=m is already handled by A12, so assume h<m. First take m=q>=4; then a<1. Equation (7) gives 6(mu-D/2)<=h(1-1/q^2)+E. The diameter base D>=1+(q-1)a=h+1-a provides a margin (1-a)(1-1/q^2). If e=0 this is strict. Otherwise put z=q-h=q(1-a)>0, k=q-j_0>=1. By (4), z=k-1+(1-phi)+r_0.

If k=1, the inverse split is the final one, g=2 and Delta=1. Since e<=min(r_0,1-phi)<=z/2, E<=3z/q^2. This is strictly less than the margin z(q^2-1)/q^3 because 3q<q^2-1 for q>=4. If k>=2, Delta<=(k+1)^2/4, z>=k-1, and e<=1/4. The elementary inequality (k+1)^2<=(k-1)(q+5) follows from k<=q-1 and q>=4 (for k=2, q+5>=9; for k>=3 use q+5>=k+6). Hence

    E <= 3(k+1)^2/(8q^2)
      <= 3(q+5)z/(8q^2)
       < z(q^2-1)/q^3,

where 3q(q+5)<8(q^2-1) for q>=4. This proves strictness. For q=3,m=3 all unit differences are +/-1 and the pinned aligned theorem applies; q=2,m=2 is its exceptional sharp constant.

If m=q+1 (q>=2), (7) becomes 6(mu-D/2)<=(q-1)a+E, E<=3(q+1)/(8q)<=9/16. If t>=1, the last component has one missing grid cell and K_1=2, so D>=2+(q-1)a. Since a<(q+1)/q, 2+(q-1)a<=q^2 for q>=2; hence D(1-1/q^2)-(q-1)a>=1>E. If t<1, the initial layer has d=m-1=q>=t+1, hence D>=1+h, and D(1-1/q^2)-(q-1)a>=1-1/q^2>=3/4>E. These cases are strict.

## 5. Smaller phase orders: untruncated and final-transition cases

Now 2<=m<q. Independently of the cap, sum d_n over the m grid cells is at most (m-n-1)(m-n)/2 when n<m-1: for n+1 positive gaps totaling m, the sum of g(g-1)/2 is largest when one gap is m-n and the others are 1 (transfer a unit from a smaller nonunit gap to a largest gap). Full layers contribute zero. Therefore

    mu <= 1/2+(q-1)a/2+(m^2-1)/(6q).
    6(mu-D/2) <= (m^2-1)/q.                            (9)

If t>=m-1, D>=m from the initial layer; (m^2-1)/q < m(1-1/q^2) for m<q, proving strictness.

Suppose m-2<t<m-1. Write rho=t-(m-2) in (0,1). The only possible defect is at j=m-1 with Delta=1. The initial layer gives D>=K_(m-1)=m-1+max(rho,phi)=1+h-min(rho,phi). If m<=q-2, (m^2-1)/q=(m-1)(m+1)/q<(m-1)(1-1/q^2), so (9) suffices. If m=q-1, q>=3, (9) suffices whenever D>=q-2+1/q because (q-2+1/q)(1-1/q^2)>q-2=(m^2-1)/q. In the remaining case min(rho,phi)<=max(rho,phi)<1/q. Thus D>1+h-1/q and h<m=q-1. From (7), the margin over its error-free bound is at least

    D(1-1/q^2)-h(1+1/q-6/q^2)
       > (1-1/q)(1-1/q^2)-h(1/q-5/q^2).

For q=3,4 the coefficient of h on the right is nonpositive, leaving margin > (1-1/q)(1-1/q^2)>3/(2q(q-1)). For q>=5 use h<q-1 to get at least (q-1)(5q-1)/q^3>3/(2q(q-1)), the latter inequality following from 2(q-1)^2(5q-1)>3q^2. But E<=3/(2qm)=3/(2q(q-1)), so strictness follows in every final-transition case.

## 6. Smaller phase orders: saturated regime and complementary bounds

It remains 2<=m<q and t<=m-2. Set K=ceil(t+1)<=m-1, epsilon=K-h in (0,2), beta=am/K in (0,1), d=D-1. There is a saturated inverse index K, for which F_K=h and K_K=1+h. In particular D>=1+h. If t is not integral, K=j_0+1 and epsilon=1+r_0-phi; if t is integral there is no nonzero defect. Thus (5) holds in either case, and

    E q^2=6e Delta q/m <= (3/8)epsilon(2-epsilon) q m.  (10)

The direct sufficient condition from (8) is

    h X+E q^2 < q^2-1.                                 (11)

We now derive a complementary Farey envelope, rather than simply discarding the defect. Let sigma_j=d+2a-F_j-a g_j. The saturated K term of (3) implies d+2a>=h+a H_K. For j<K, use the [all-real rotation largest-gap comparison](https://github.com/FlareZ123/sniper/blob/a23e252b6e7a52311e7866d1293084f996106f31/problems/zhai-asymptotic-density/im-results/circle-farey-director.md), H_j-H_K<=m(K-j)/K (independently reconstructed by A12 and A18), and F_j<=j to obtain

    sigma_j >= h-F_j+a(H_K-H_j)
            >= (1-beta)(h-F_j)-beta epsilon.

For j>=K, the original diameter bound implies sigma_j>=0 because there is no defect, and F_j=h. Summing with weights Delta_j gives

    sum sigma_j Delta_j >= (1-beta)(h Q_1-C)-beta epsilon Q_1.

The exact split identity C=(d+2a)Q_1-a(T_1-T_m)/3-sum sigma_j Delta_j then yields

    beta C <= [d-h+a(m+2)]Q_1-a(T_1-T_m)/3,

without discarding a fractional transition term. Substitute Q_1,T_1,T_m and (3):

    mu <= M0+c(D-1-h),
    M0=1/2+(q-1)a/2+K(m-1)(m+4)/(6qm),
    c=K(m-1)/(2hm).                                     (12)

Since D>=1+h, (12) proves strictness if c<=R_q and M0<R_q(1+h). We show that whenever either condition fails (11) holds with strict margin.

Put r=q-m>=1. X=r(q-2r-6)-3. If X<=0, (10) gives E q^2<=3qm/8<q^2-1 (q>=3), so (11) holds. Otherwise X>0 implies q>=12: for q<=11 check r=1, r=2, and r>=3 separately. Also

    8X=(q-6)^2-(4r-(q-6))^2-24<q^2.                    (13)

**Slope complement.** If c>R_q then K/h>(4-1/q^2)m/[3(m-1)]>4/3, hence h<3epsilon. Using (10), (13), and epsilon(3-epsilon)<=9/4,

    h X+E q^2 < (3/8)epsilon(3-epsilon)q^2
               <=27q^2/32 < q^2-1,

for q>=12. The same implication holds if c=R_q.

**Base complement.** If M0>=R_q(1+h), multiply out (12):

    epsilon(m+3-4/m) >= (q-1/q)+h(r+4/m-1/q).

Since 4/m-1/q>0 and h>0, this implies h r < epsilon(m+3)-q+1/q. The right side is positive, which forces epsilon>1/2 (q>=12, m<q). Because X>0 implies 2m-q-6>0, we deduce

    h X+E q^2
       < [epsilon(m+3)-q+1/q](2m-q-6)
                          +(3/8)epsilon(2-epsilon)qm
       <= [epsilon(q+3)-q+1/q](q-6)
                          +(3/8)epsilon(2-epsilon)q^2.

Both positive factors of the first product increase with m in this range; the second term is nonnegative and increases with m. Subtract the last expression from q^2-1; the exact difference is

    (2-epsilon)q[(1-3epsilon/8)q-3]+18epsilon-2+6/q >0.

The first term is nonnegative since epsilon<2, q>=12; the remaining terms are strictly positive. This proves (11). The two complementary estimates therefore exhaust all possibilities in the saturated regime: whenever (12) alone is insufficient, the direct cubic inequality is strictly adequate. No sampling or bound on q is used. Combining sections 2-6 and A12's supercritical case proves all q>=2 statements and equality scope.

## 7. One component

For q=1,m=1, section 2 proves the exact one-jump maximum. For q=1,m=2 and phi>h, (2) gives the same upper bound. Otherwise phi<=h and t=h-phi. If t>=1, both grid cells are untruncated and the ratio is 1/2. If t<1, the two cells in (3) give

    mu=(1+t+phi-t phi)/2, D=1+max(t,phi).

With s=max(t,phi), p=min(t,phi), both in [0,1), the ratio is 1/2+p(1-s)/(2(1+s))<=1/2+s(1-s)/(2(1+s)). The latter is maximized at s=sqrt(2)-1, with value 2-sqrt(2) (differentiate, or use (2-ratio)=[(1+s)^2+2]/[2(1+s)]>=sqrt(2)). The equality choice t=phi=sqrt(2)-1, h=2(sqrt(2)-1), u=phi modulo one in circumference two is admissible and realizes the bound.

## 8. Reproducibility and boundaries

* [Exact independent checker](../sims/check_finite_orbit_fractional18.py): local PASS of 2,422 complete rational parameter cases, 11,723,569 pointwise independent Dijkstra comparisons, including q=1,2, m=q+1, nonconsecutive unit phase differences, and cap endpoints. It independently checks (1), the inverse-arrival distributions, both diameter/mean formulas, the cubic identity and the Farey envelope. Additional 100,000 scalar selections test the complementary inequalities against the worst allowed defect, not merely sampled split sizes (3,811 slope and 342 base complement checks).
* [Lean arithmetic core](../sims/FractionalOrbit18.lean): 17 declarations on rational scalar identities and inequalities, local Lean 4.36.0-rc2 strict pass with standard axioms only. These include the exceptional fractional-defect bound, direct cubic coefficients, integer-small-order restriction, both complementary polynomial margins, and exact one-component squares. This does not claim full Lean formalization of arbitrary-real group geometry, Farey order, or the original Zhai statement.
* The new theorem extends the previous Director result by dropping qu in H and the prior A18 result by allowing every primitive phase difference and all finite orders m<=q+1. It does not duplicate the aligned or integral-phase theorem. Independent review requested; original alpha_4 remains open and no verified-original count changes. The canonical A99 dossier must be integrated coherently; if its main registration is still pending, use this immutable branch evidence, not a competing registration.
