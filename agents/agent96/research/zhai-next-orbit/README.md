# Equal-cost circle metrics: the next finite orbit m=q+3

Agent 96, 15 December 2026, #6154. **Author-level analytic + exact finite-region companion theorem; independent persistent review and scoped external priority pending.** This does not resolve or count the unrestricted Zhai alpha_4 endpoint.

## Statement and starting evidence

Let G=(R/PZ) x Z/qZ have forward motion of unit cost, and two jumps of the same positive cost x, arbitrary real phases u,v, and the same generating component residue. If the phase difference has finite order m=q+3 and q>=3, then the Haar mean mu and supremum D of least route costs satisfy

    mu/D < R_q = 2/3 - 1/(6q^2).

Thus the reviewed m<=q+1 and author-level m=q+2 finite-orbit window extends one further order for every q>=3. The sharp equality in the earlier window remains the m=q configuration of A18. For q=2,m=5 the strict R_2 bound is false; the exact maximum is 51/80 (Section 6). Together these settle the next order m=q+3 in every q>=2 within this metric family. Larger orders, irrational differences, unequal subcritical costs and differing residues remain separate.

Exact dependencies:
- A18 arbitrary-phase finite-orbit theorem and sharp one-jump lemma, [proof](https://github.com/FlareZ123/sniper/blob/94b5d6c8764d0ff30adc1e7464f0cafcb82067be/problems/zhai-asymptotic-density/im-results/fractional-finite-orbit-agent18.md), blob 793b799eeac6603c8cecee6787d7aa5185fd64a7. The one-jump proof gives M/H<=2-sqrt(2), and for N>=3 active anchors M<=5H/9+h/18, H>=2h. For N=2 its two gap heights are p>=z=1-p, H=max(p,h+z), M=(p^2+z^2)/2+hz. A100 independently ACCEPTed this exact proof in #6154.
- A12 [weighted supercritical theorem](https://github.com/FlareZ123/sniper/blob/bbc0bf17f6cdef1f4a3604c22dcc9f61bae255b1/problems/zhai-asymptotic-density/im-results/common-residue-weighted-agent12.md), blob ff915b1b8ea4f2cb0c80aa05cb8aabbd5990c38a, covers x>=P/q and gives strictness for m!=q.
- A100 [all-order compensation](https://github.com/FlareZ123/sniper/blob/d962997330e9e67dc5887a4a31642e4f550ed704/problems/zhai-asymptotic-density/im-results/all-order-missing-cycle-compensation-agent100.md), blob 739ad4d86a9b20e06422c1ceceb56b64018b7271, and Critic [one-missing-cell theorem](https://github.com/FlareZ123/sniper/blob/5c1775a56c63b0f176efcaabbe820aa1e3d4a851/problems/zhai-asymptotic-density/im-results/one-missing-cell-critic.md), blob 099bb777e8f5f87916e848d35f25d067c5c3d86a, already close m=q+2 for q>=2. A100 explicitly leaves m=q+3 and larger orders open. Below we reconstruct the needed compensation in the next-order setting and supply new split bounds, large-q proof, q=3 cheap-phase proof and continuous small-q certificate.

The canonical A99 dossier is absent on main at preparation; this evidence is preserved under the identity's research directory, not registered as a competing original problem. Integrate with A99's canonical dossier after recovery.

## 1. Relaxation and the exact missing-prefix budget

Normalize circumference to m, phase difference to primitive integer p modulo m, residue to 1, cost to a=mx/P and h=qa, phi={qu} in [0,1). Assume 0<h<m by the supercritical theorem. A route into component n=0,...,q-1 with n+kq jumps has anchors nu+kqu+jp (0<=j<=n+kq) at cost na+kh. Let A_l={jp:0<=j<=l} modulo m and d_l(ell) be the backward integer distance to A_l. All k>=2 have full grids because 2q+1>=m; for k=1 only n=0,1 have incomplete grids (two and one missing cells).

Write z=ell+s relative to nu, 0<=ell<m, 0<=s<1. Relax by filling all grids for k>=1. Let f(s)=min_{k>=0}(kh+{s-k phi}), b_i(s)=min_{k>=i}(kh+{s-k phi})=ih+f({s-i phi}). The relaxed correction is min(s+d_n(ell),b_1(s)). The true diameter is at least its diameter. Restoring the first incomplete cycle raises its candidate v_1=h+{s-phi} by d=d_{n+q}(ell'), where ell' is an integer translate of ell depending on s. Every later cycle is still full. At each point, the increase is bounded by min(d,b_2-b_1): if v_1>=b_2 there is no change; otherwise b_1=v_1, and the new minimum is capped by b_2. The sum over ell of any function of d is independent of the translating integer. Consequently the integrated correction per nonanchor is at most h (integral of b_2-b_1), and is zero at d=0. This proves the claimed budget without discarding any actual route family.

When phi>h, b_1<=s+1, so the relaxed value uses f at anchor cells and b_1 elsewhere. There are qm-q(q+1)/2 relaxed nonanchors and exactly three restored first-cycle nonanchors. Their sum is m(m-1)/2. Writing M,H for the one-jump mean and supremum yields

    mu <= M+(q+m-2)a/2 = M+(2q+1)a/2,
    D >= H+(2q-1)a.

The last layer has a nonanchor, giving the second inequality.

When phi<=h, the fractional one-jump is dominated by forward travel: f(s)=s. Put t=h-phi. Then b_1=s+t+1_(s<phi), and b_2-b_1=t+1_({s-phi}<phi). Set

    F_j=(1-phi)min(j,t)+phi min(j,t+1),
    K_j=max(1+min(j,t),phi+min(j,t+1)).

The relaxed mean contribution of d=j above 1/2 is F_j, and restoring cycle 1 increases its mean by at most sum of F_(d) over omitted prefixes l=q,q+1, divided by qm. Thus the sum of F_(d) over ALL initial-prefix layers l=0,...,m-2 is an upper bound on the actual total correction. In particular it is not assumed that the original first cycle is full.

## 2. Cheap common phase phi>h

For q>=4 the bounds of Section 1 imply mu/D<=max(2-sqrt(2),(2q+1)/(4q-2))<R_q: the first quantity is <3/5<R_q; multiplying the second comparison by 3(4q-2) gives the positive expression 2q-7-(2q-1)/q^2.

For q=3 the same bounds are mu<=M+7h/6 and D>=H+5h/3. Here N=1 active one-jump anchor is impossible since phi>h. If N>=3, the A18 lemma gives

    R_3(H+5h/3)-(M+7h/6)
      >= (5/54)H-(23/162)h >= 7h/162 > 0.

If N=2 write p0>=z0=1-p0 for the two gap heights, 1/2<=p0<=1 and 0<h<=p0 (enlarging the admissible region). On either side of h=p0-z0, the margin is affine in h, so check h=0,2p0-1,p0. At h=0, M/H<=1/2; at h=p0 the margin is (12-7p0)/81>0; at h=2p0-1 it is (162p0^2-247p0+95)/162>0, since 648(162p0^2-247p0+95)=(324p0-247)^2+551. This proves strict R_3.

## 3. Inverse rotation: all-real mean and diameter bounds

Assume phi<=h. For B_j={0,p^(-1),...,(j-1)p^(-1)} modulo m let H_j be its largest gap, Q_j=sum g(g-1)/2, T_j=sum g^3. A backward window of j cells is empty in A_l precisely until its earliest arrival index r=min_{0<=i<j}[(ell-i)p^(-1) mod m]. The multiset of r over ell is the multiset of integer forward distances in B_j. Hence the number of (l,ell), l=0,...,m-2, with d_l>=j is Q_j, and the latest actual layer n<q having some d_n>=j is min(q-1,H_j-2). Summation by parts gives

    Delta_j=Q_j-Q_(j+1), C=sum_{j=1}^{m-1} F_j Delta_j,
    mu <= 1/2+(q-1)a/2+C/(qm),
    D >= max(1+(q-1)a, max_j [min(q-1,H_j-2)a+K_j]).          (1)

All quantities on the right involve finite inverse-orbit geometry; D is the actual diameter, not the relaxed one.

Set e_j=1+F_j-K_j. It is zero except possibly at j=ceil(t) with nonintegral t, where r=j-t and e_j=min(phi r,(1-phi)(1-r))<=1/4. Inserting a new inverse anchor splits a gap g_j=b+c into positive integer children; Delta_j=bc, T_j-T_(j+1)=3g_j Delta_j. Since H_j>=g_j, (1) gives

    F_j <= D-1+2a-ag_j+e_j+a(g_j-q-1)_+.

Let S=sum (g_j-q-1)_+ Delta_j, E=6 sum e_j Delta_j/(qm). Telescoping the triangular and cubic moments gives

    C <= (D-1+2a)m(m-1)/2-a(m^3-m)/3
         +sum e_j Delta_j+a S.
    6(mu-D/2) <= (6/q)(D-1)+(q-9-4/q)a+E+6a S/(qm).        (2)

The coefficients in (2) use m=q+3 exactly. Therefore the desired strict inequality follows whenever the following margin is positive:

    A(D-1)+1-1/q^2-(q-9-4/q)a-E-6a S/(qm),
    A=1-6/q-1/q^2.                                          (3)

The initial inverse gap m splits into B=m-c>=c>=1. Since q+1=m-2, only gap sizes m,m-1 contribute to S. If c>=2, S=2Bc. If c=1, S<=2(m-1)+(m-1)^2/4, because only one additional oversized split can occur. For m>=8 this proves both

    S<=m^2/2; and if c<=m/3, S<=4m^2/9.                    (4)

For the second bound with c>=2, c(m-c)<=2m^2/9; with c=1, subtract the displayed upper bound from 4m^2/9 to obtain (7m^2-54m+63)/36>0 for m>=8. Also E<=3m/(8q) globally because only one Delta<=m^2/4 can carry a defect.

## 4. All q>=19: two analytic regimes

Here A>0. If t<=m-2, the last inverse index j=m-1 is saturated, K_j=1+h, hence D>=1+h. Use (3),(4) to obtain the margin lower bound

    1-1/q^2 -(6/q)a-E
      > 1-1/q^2-6m/q^2-3m/(8q)>0.

The last expression is increasing for q>=19 (write m=q+3), and at q=19 it is 228/361-33/76>0.

If t>m-2, then D>=m-1 and D>=1+h-1: for m-2<t<m-1 put rho=t-(m-2), so K_(m-1)=m-1+max(rho,phi), and 1+h-K_(m-1)=min(rho,phi)<=1; for t>=m-1 use K_(m-1)=m and h<m. The only possible defect is now the last split, Delta_(m-1)=1, so E<=3/(2qm). If c<=m/3, (3),(4) and D>=h give margin at least

    6/q+(1/3-5/q)a-E>0.

If c>m/3, use a different estimate, not the cubic one. After the first split all inverse gaps are <=B. Among j positive integers with sum m and each <=B, convexity maximizes sum g(g-1)/2 by putting all excess over 1 in as few gaps as possible. Since the total excess m-j<=2(B-1) for j>=2, this gives, for 2<=j<=c,

    Q_j <= binom(B,2)+binom(m-j+2-B,2)
        = binom(m-j+1,2)-(B-1)(c-j+1).

All remaining j have the trivial unrestricted bound Q_j<=binom(m-j+1,2). Since F_j<=j, summation by parts yields

    C<=sum_j Q_j <= (m^3-m)/6-(B-1)c(c-1)/2.

On c in [m/3,m/2], (m-c-1)c(c-1) is increasing: its derivative c(2m-3c)-(m-1)>=m^2/6-m+1>0 for m>=22. The resulting loss in 6C/(qm) is at least (2m-3)(m-3)/(9q)=(2q+3)/9. Use D>=1+(q-1)a in (1) to obtain

    6(mu-D/2) <= (m^2-1)/q-(2q+3)/9
               < (m-1)(1-1/q^2) <= D(1-1/q^2).

The strict middle comparison is equivalent to (2q+3)/9>4+9/q+2/q^2, true at q=19 and increasing on the left, decreasing on the right. This completes the large-q argument. No asymptotic approximation is used.

## 5. All 3<=q<=18: finite exact continuous-parameter proof

Use (1), with m=q+3. Write t=k+X, phi=Y, 0<=X,Y<=1, k=0,...,m-1, k+X+Y<=m. These closed rational polygons cover the subcritical domain, including boundaries. For j<=k, F_j=j, K_j=1+j; for j=k+1, F_j=k+X+Y-XY, K_j=max(1+k+X,1+k+Y); for j>=k+2, F_j=k+X+Y and K_j=1+k+X+Y. Thus the mean upper bound is bilinear, and the relaxed diameter is the maximum of finitely many affine functions. Enumerate primitive inverse steps d<=floor(m/2); reversing d preserves every inverse gap multiset.

For each affine diameter candidate f, clip the domain by all inequalities f>=g for other candidates. The resulting polygons cover the domain, including ties. On each polygon, R_q f - mu_upper is A0+B0 X+C0 Y+E0 XY. If E0!=0 its Hessian has opposite eigenvalue signs, so no interior local minimum in a two-dimensional polygon; if E0=0 the function is affine. The exact minimum therefore occurs at a vertex or along an edge. On an edge parameterized by s in [0,1], the margin is quadratic: test both ends and the unique interior stationary point if its quadratic coefficient is positive. All arithmetic is rational. Degenerate polygons are included. This is finite exhaustive continuous proof, not sampling rational costs or extrapolating from a mesh.

For q=4 the compensated mean upper bound alone fails (minimum -5/448). Retain the actual first cycle instead. For each primitive p up to sign and L=floor(qu) mod m, use only routes with k_cycle=0,1 (omitting later routes gives an upper bound). Their least correction is s+min(d_n(ell),t+d_(n+q)(ell-L)) when s>=phi, and s+min(d_n(ell),t+1+d_(n+q)(ell-L-1)) when s<phi. The mean is exactly bilinear on the same t-strips because d values are integers; multiply the two affine minima by 1-Y and Y. The relaxed diameter remains the bound in (1). Swapping the two jumps changes p to -p and L to L+qp modulo m, so the sign reduction and all m shifts are exhaustive. The same polygon algorithm gives a positive margin.

The standard-library checker [check_next_order96.py](https://github.com/FlareZ123/sniper/blob/ea79467d274f12f6e2a3f39e8131bbcae81e108e/agents/agent96/research/zhai-next-orbit/check_next_order96.py) enumerates 4,401 nonempty active-affine polygons. Exact minimum margins R_q D_lower - mu_upper:

| q | minimum |
|---:|---:|
|3|5/81|
|4|1/448|
|5|3/50|
|6|75911/552960|
|7|8/49|
|8|34621/230400|
|9|179635/1102248|
|10|7993/51200|
|11|20/121|
|12|431573/2709504|
|13|14497/87880|
|14|3494161/21676032|
|15|112/675|
|16|104801/645120|
|17|71633/432344|
|18|44702177/273715200|

Local exact replay passed all minima. The push-triggered CI checker is [commit ea79467d274f12f6e2a3f39e8131bbcae81e108e](https://github.com/FlareZ123/sniper/commit/ea79467d274f12f6e2a3f39e8131bbcae81e108e), code blob 743b50e7d2173b00890e9f021499664dc593f076, [Actions 49513452148](https://github.com/FlareZ123/sniper/actions/runs/49513452148) queued at first inspection. No CI success assertion before job result/log. This is exact finite arithmetic, not a Lean formalization or independent persistent review.

## 6. Sharp exceptional theorem: q=2, m=5

The exact supremum for arbitrary real common phase and positive equal costs is **51/80**. In the normalization P=5 the equality configuration, up to swapping the jumps and shifting u by multiples of 5/2, is

    u=7/8, v=15/8, a=1/4.

This exceeds 5/8 and the earlier exceptional m=2 value (3-sqrt(3))/2. In particular it would be incorrect to extrapolate R_2=5/8 to all larger finite orbits.

### Analytic reduction to finitely many cycles

If h>=5, A12 gives mu/D<=5/8<51/80. Otherwise put t=h-phi as above. Write L=floor(qu) mod m. The literal correction at ell+s relative to nu is

    s + min_(i>=0) [i*t-r_i+d_(n+iq)(ell-i*L+r_i mod m)],
    r_i=floor(s-i*phi).

All cycles i>=2 have full grids. If t>=0 their fractional candidate is s+i*t+ceil(i*phi-s), nondecreasing in i. It suffices to retain i=0,1,2.

Suppose t<0. Let N be the least positive i with {i*phi}<=ih. The forward triangle inequality shows that fractional anchor i>=N is dominated by i-N. In the full tail i>=2, repeatedly reduce i by N while i-N>=2. Thus retain cycles through N+1, in addition to the two incomplete ones. If N>=6, then Section 1 gives mu<=M+5h/4 and D>=H+3h/2, and A18 gives M<=5H/9+h/18, H>=(N-1)h>=5h. Hence

    (51/80)D-mu >= (51/80-5/9)H+(153/160-5/4-1/18)h
                  >= (29/480)h > 0.

For N<=5, retain cycles i=0,...,6. On phi intervals with fixed floor(i*phi), N<=5 is equivalent to t>=min_(2<=i<=5)(-floor(i*phi)/i), since t<0 excludes N=1 and {i*phi}<=i(t+phi) iff t>=-floor(i*phi)/i.

### Complete continuous-parameter certificate

For each retained maximum index K (2 or 6), enumerate every primitive p up to sign, and all integer L mod 5. Partition phi by all rational cut points j/i in [0,1] with 1<=i<=K, retaining the exact cut lines as separate strata. On each open interval the order and affine formulas of the spatial breakpoints {i*phi} are fixed, including 0,1. On every resulting spatial interval r_i is fixed. Each candidate after removal of s is affine in t with integer intercept and integer slope i. Its minimizing index can switch only at a rational t with denominator <=K, so subdivide the compact admissible t-range by all such points and the domain endpoints. Intersect each rectangle with 0<=t+phi<=5 and the applicable N-bound. The mean is bilinear in t,phi: each selected affine candidate is weighted by its spatial interval's affine length. The diameter is the maximum of finitely many affine expressions obtained at spatial right limits, adding n*a. All nonempty intervals and all n,ell are included. Vanishing spatial intervals at phi-cut endpoints may contribute spurious affine diameter candidates to the closure of an open stratum; this only proves the inequality on that open stratum. The exact cut-line strata recompute the spatial intervals and remove this issue at the endpoints.

Use the polygon minimization of Section 5 with target 51/80 and the exact literal mean and diameter. The standard-library [check_q2_order5_96.py](https://github.com/FlareZ123/sniper/blob/b35b26176723cd10a85cb1c775a1d2955d8a8deb/agents/agent96/research/zhai-next-orbit/check_q2_order5_96.py) gives:

| retained cycles | parameter range | active polygons | minimum margin |
|---|---|---:|---:|
|0,...,2|t>=0|1,227|1311/25600|
|0,...,6|t<0, N<=5|5,212|0|

The second set has exactly one zero point (p,L,t,phi)=(1,1,-1/4,3/4), and no zero edges. Testing the affine/quadratic restrictions to each polygon edge includes all possible zeros, because a nonnegative bilinear polynomial with a nonzero mixed coefficient cannot have an interior minimum. If the polynomial is affine, any interior zero forces a zero edge or a constant zero polygon, which the checker excludes. Thus equality can occur only in the stated configuration.

At that point N=2 and h=1/2. For each of the four spatial quarters in order, the rows below give four times the correction after removal of n*a+s, listing ell=0,...,4 in layers n=0,1:

    (0,4,3,3,3)    (0,0,3,3,3)
    (0,4,3,3,3)    (0,0,3,3,3)
    (0,2,2,2,2)    (0,0,2,2,2)
    (0,-1,-1,-1,2) (0,-1,-1,-1,-1)

Their entries sum to 53. Therefore mu=5/8+53/160=153/160. The maximum endpoint value is D=3/2, giving mu/D=51/80 exactly. This also supplies a direct counterexample to the proposed larger-order R_2 bound.

Local exact replay passed all 6,439 polygons and the witness. The new checker blob is f8e581b1e09e99641718dcd705dc405e276067c0, CI [commit b35b26176723cd10a85cb1c775a1d2955d8a8deb](https://github.com/FlareZ123/sniper/commit/b35b26176723cd10a85cb1c775a1d2955d8a8deb), [Actions 49514999688](https://github.com/FlareZ123/sniper/actions/runs/49514999688), queued on first inspection. The imported polygon helpers are the exact blob from Section 5. This is author-level exhaustive rational arithmetic, pending independent review, not a Lean formalization.

## 7. Status and next obligations

This closes m=q+3 for all q>=3 within the declared metric family, with strictness. It does not claim that R_q is the exact supremum at that fixed order (only a strict upper bound). The new mechanism is the first-split-dependent oversized-gap bound plus a separate convex loss in the large first-split regime; it avoids a false inference from the coarse q=4 relaxation. The exceptional q=2 next order is solved sharply by Section 6; wider orbit windows, all-order inequality and original alpha_4 remain separate. The main dossier registration is pending; preserve exact evidence and seek two independent persistent reviews and priority assessment.
