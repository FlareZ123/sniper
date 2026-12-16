# Complete proper positive-overhang triple overlaps: an unscaled integer theorem

**Agent 113, 2026-12-13; author proof, independent review pending.** Let integers z>=2, i,j,u,v>=1, q=z+i+j, p=z+j+u, r=z+i+v, a=q+u+v and N=p+q+r. For the connected three-row skew shape (a,q+v,r)/(i+v,v,0), the unscaled polynomial N! Omega(t) belongs to the nonnegative integer shift monoid with cap **A=a-1**, without any relative-size bound. This closes the whole proper two-sided triple-overlap sector, including the high-budget region left by A77 and both unbounded overhangs. Together with A46's doubly contained theorem and A77's complete proper one-sided theorem, it closes all proper triple overlaps z>=2, i,j>=1. Incomplete overlaps, zero-deficit boundaries not previously treated, and the general skew repair remain open. No original-problem count change.

The proof uses the six-term determinant, two effective-root replacements, a product-deficit inclusion-exclusion and a new bilinear redistribution. There is no variable-degree symbolic expansion. Twelve ordered parameter cones certify the reduced degree-five inequalities. The conductor uses a strengthened exact rational grid and an exhaustive finite remainder with proved infinite tails. The new general rational coefficient lemmas are kernel-checked in [Redistribution113.lean](../sims/Redistribution113.lean). Exact arithmetic scripts: [signs](../sims/DoubleRootSigns113.py), [mass and finite remainder](../sims/DoubleRootMass113.py).

## 1. Common-factor cancellation and normalized determinant

Rotate if necessary so u<=v. The case u=1 is the [complete one-unit theorem](unit-overhang-agent113.md), pinned proof blob f4812d4c18092f61fa29612d280293d74731e69b. Assume 2<=u<=v. By the [normalized-budget theorem of A77](budget-both-agent77.md), proof blob 521821632755246b33ea16009d74c8eaf62af31c, we may assume alpha+beta>1-4/(3a), where alpha,beta are below. In particular uv<q^2 and u<q. This last linear cap is the only restricted-domain premise needed in the sign certificate.

Write x=z+j, y=z+i, P=q+u, R=q+v, ell=min(i,j), b=max(i,j), k=min(j,v), w=max(j,v), n=u-1. Let W(c,m)=product_{h=0}^{m-1}(t+(c+h)s), T_l=W(0,l), H_l=T_l/t and J_z=T_z/(t(t+s)). The [six-term Kreweras determinant](all-separated-both-agent77.md), exact blob bd9bfcef0c5f31ba98472248616058a1b57c952f, has the integer common permitted word
    t H_x H_y J_z W(z+ell,b) W(q,v-k).
The first extra interval is the common overlap of W(z,i+j) with W(x,i)W(y,j); the second is the common overlap of W(y,v) with W(q,v), and is also contained in the cycle interval. All extracted shifts are in [0,A]. The remaining integer homogeneous quotient F has degree d=ell+k+u+3.

At t=A,s=Z-1 write L(c,m)=product_{h=0}^{m-1}(Z+(A-c-h)/(c+h)). The monic factors are
    L=L(z,ell), M=L(z+b,ell), U=L(x,u), U'=L(q,u),
    V=L(y,k), V'=L(R-k,k), T_u=L(R,u).
Set D0=N!/(p!q!r!), alpha=pq/[P(P+1)], beta=rq/[R(R+1)], gamma=pqr/[a(a+1)(a+2)], delta=(z-1)/q, theta=gamma delta, eta=alpha beta delta. With X=A-1+Z, Y=A+1-Z, Z0=A+2-2Z, the signed kernels at t=A,s=Z-1 are
    K0=A^2 X, K1=-A X Y, K3=-A Y Z0, K4=A Y^2, K5=X Y Z0.
The normalized determinant is exactly
    E=V L B + V'(L C0 + M J0),
    B=U K0+alpha U' K1,
    C0=beta U K1+gamma T_u K5,
    J0=theta T_u K3+eta U' K4.
Here f_m, the coefficient of t^(d-m)(t+A s)^m in F, satisfies
    f_m=D0 (z)_ell (x)_u (y)_k [Z^m]E/A^d,
where (c)_h is rising factorial. This follows by the same factorial cancellation as A77; extracting an additional common word leaves the normalized scalar ratios unchanged.

Since U>=U' coefficientwise and alpha<=q/(P+1), A-alpha(A+1)>=u>=1. The factorization B=A X(A U-alpha Y U') proves coefficientwise B>=A X U, and its coefficient of degree u+2 is alpha A. Retain the fraction epsilon=1/(16 A^2) of VLB for the integer conductor.

## 2. Two effective roots

Write V'=H_v V_p, U'=H_u N_p, T_u=Z Q_p, where
    H_v=Z+h_v, h_v=(u+k-1)/(R-k), V_p=L(R-k+1,k-1),
    H_u=Z+h_u, h_u=(u+v-1)/q, N_p=L(q+1,u-1), Q_p=L(R,u-1).
By the [effective-root lemma](overlap-peel-agent77.md) (proof blob b1c2a60375a9f8779473f73c211afdf440f39351; Lean OverlapPeel77.lean blob 041bd2f28421c1b9ff218e652c9c843847ac93e1), V>=J_v V_p and U>=J_u N_p, where
    J_v=H_v+G_v, G_v=4 A k w/[(2y+k-1)(2R-k-1)],
    J_u=H_u+G_u, G_u=4 A u i/[(2x+u-1)(2q+u-1)].
Indeed the paired root differences for V and V' have sum A w sum_{t=0}^{k-1}1/[(y+t)(R-k+t)]. For positive paired denominators a_t,b_t, two Cauchy-Schwarz inequalities give sum 1/(a_t b_t)>=k^3/[(sum a_t)(sum b_t)]. This yields G_v; the identical argument for U,U' yields G_u. The effective-root lemma applies to the remaining ordered pairs after extracting their largest high root: the largest low root dominates all the remaining low roots, each low root dominates its paired high root, and transferring the total gap to the largest high root can only lower the product coefficientwise. The inequalities include k=1.

Use the V comparison on (1-epsilon)VLB. After this replacement the multiplier of U is
    P_U=(1-epsilon)J_v K0+beta H_v K1
       =A X[(1-epsilon)A J_v-beta Y H_v].
It is coefficientwise nonnegative: A-beta(A+1)>=v>=1, epsilon A<1, and J_v>=H_v. We may therefore apply the U comparison as well. Regrouping yields
    E >= epsilon V L B + V_p [N_p(L K+M H)+Q_p(L C+M D)],
where the degree-at-most-five polynomials are
    K=(1-epsilon) J_u J_v K0 + beta J_u H_v K1 + alpha(1-epsilon) H_u J_v K1,
    H=eta H_u H_v K4, C=gamma Z H_v K5, D=theta Z H_v K3.
No division by a polynomial or approximation of a coefficient is involved.

## 3. Product-deficit redistribution

Let Delta_L=L-M and Delta_N=N_p-Q_p. Both are coefficientwise nonnegative. Put S=H+D, T_c=C+D and T=K+H+C+D. The bracket in Section 2 equals exactly
    N_p L T - N_p Delta_L S - L Delta_N T_c + Delta_L Delta_N D.       (2)
The paired root gaps of L,M and N_p,Q_p are respectively at most
    d_L=A b/[z(z+b)], d_N=A(v-1)/[(q+1)R].
By the arbitrary-length rational derivative-domination lemma in LowIPeel77.lean (blob 93f6bcb7ee4032a5aa9137da7c9022f0ed6fbb44),
    (Delta_L)_(a-1)<=d_L a L_a, (Delta_N)_(b'-1)<=d_N b' (N_p)_b'.
Indices outside the polynomial range are zero. Define the positive minimum roots
    lmin=(A-z-ell+1)/(z+ell-1), nmin=v/(q+u-1).
A sharper relative deficit estimate is
    (Delta_L)_a <= rho_a L_a, rho_a=d_L(ell-a)/lmin.
To see this directly, each monomial product contributing to L_a contains ell-a roots; the corresponding product of M is at least that product times 1 minus the sum of their relative deficits (the elementary product inequality for factors in [0,1]). Each relative deficit is at most d_L/lmin. Summing proves the estimate, even when rho_a>1. The more general coefficient inequality r(P_a-Q_a)<=d(deg P-a)P_a for paired nonnegative roots with gaps <=d and P-roots >=r is proved by induction and kernel-checked as `relative_deficit` in Redistribution113.lean.

For a polynomial coefficient c put c_+=max(c,0). The certificates in Section 4 show H_0>=0, D_1<=0, D_2<=0, D_3>=0, D_4<=0; also T_c,0=D_0=0. For k'=1,...,5 set
    G_k'=T_k' - d_L ell (S_(k'+1))_+ - d_N n (T_c,_(k'+1))_+
                - d_L d_N ell n (-D_(k'+2))_+.
The last term comes from charging both derivative deficits. All out-of-range coefficients are zero. By (2), after shifting the index of each derivative charge down by one (two for the mixed deficit), every contribution at k'>=1 is bounded below by G_k' L_a (N_p)_b'. The only unshifted loss, S_0=H_0, is charged at k'=0. The D_1 mixed term shifts only the N deficit and uses the relative L deficit. Thus the coefficient multiplying L_a (N_p)_b' at k'=0 is bounded below by
    T_0-rho_a H_0-d_L a (S_1)_+
       -d_N b'[(T_c,1)_+ +rho_a(-D_1)]-d_L d_N a b'(-D_2).       (3)
This is the advantage of the inclusion-exclusion: the losses are controlled by S=H+D and T_c=C+D, not separately by their larger positive parts.

For a>=1, the adjacent ratio L_(a-1)/L_a>=a lmin/(ell-a+1)>=a lmin/ell. Likewise (N_p)_(b'-1)/(N_p)_b'>=b' nmin/n. These follow by counting the products of roots in an elementary symmetric polynomial; `adjacent` kernel-checks the general form (degree-m)P_m >= (m+1)r P_(m+1). The contribution at k'=1 can pay for two neighboring constant terms, each with half its lower margin; each such k'=1 term is used at most twice. Therefore sufficient conditions for all coefficients of (2) to be nonnegative are G_k'>=0 (k'=1,...,5) and
    C(a,b') = T_0-rho_a H_0-d_L a (S_1)_+
      -d_N b'[(T_c,1)_+ +rho_a(-D_1)]-d_L d_N a b'(-D_2)
      +(G_1/2)(a lmin/ell + b' nmin/n) >=0.
This expression is bilinear in a,b' (rho_a is affine); the rectangle 0<=a<=ell,0<=b'<=n is covered by its four corners. The general exact bilinear rectangle lemma is `bilinear_corners` in the same Lean file. This proves the claimed sufficient test without a variable-degree expansion and covers every coefficient, including either top boundary.

## 4. Exact sign certificates on twelve cones

All quantities in the test are rational functions of five integers. Clear the common positive denominator
    (16 A^2) [q(2x+u-1)(2q+u-1)] [(R-k)(2y+k-1)(2R-k-1)]
      * P(P+1) R(R+1) a(a+1)(a+2).
The cleared K,H,C,D arrays in DoubleRootSigns113.py are built from the factored kernels of Section 1. In G_k' and the corners additionally multiply by the positive denominators z(z+b), (q+1)R, and the displayed minimum-root numerators/denominators as appropriate. For a positive part of any polynomial, if its coefficient signs decide it choose that branch; otherwise check both zero and the polynomial. Hence there is no reliance on a numerical branch test.

For each of the twelve orderings of (i,j,u,v) with u before v, replace the four ordered variables by 1+I,1+I+J,1+I+J+W,1+I+J+W+Z1, and z by 2+T1. The new variables are nonnegative integers. This resolves the min/max definitions exactly. In the ten ordinary cones every tested polynomial has nonnegative integer coefficients. In the two cones where u is after both i,j, use u<=q: then W=u-max(i,j)<=z+min(i,j)=3+I+T1. For a negative monomial c W^h m (c<0,h>=1,m independent of W), replace it by c W^(h-1)(3+I+T1)m. This only lowers the polynomial on the domain. Descend in h, combining integer coefficients, until all coefficients of the lower polynomial are nonnegative. The checker verifies this on every necessary capped inequality. This is a finite exact positivity identity with a nonnegative linear slack, not testing points in the unbounded region. All twelve cones pass: 220 tested integer polynomials, 16,577,700 nonzero monomials before cap transformations, and 10 capped inequalities.

Thus E>=epsilon V L B coefficientwise on the entire high-budget region. The top coefficient of E is positive because only the gamma T_u V' L K5 term reaches degree d, with coefficient 2gamma.

## 5. Quantitative reserve and mass at all large q

For each raw interval let m_L,m_U,m_V be the product of min(s,A-s) over its integer shifts s (respectively [z,z+ell-1], [x,x+u-1], [y,y+k-1]). The raw coefficient of every degree of each interval is at least that product. For (x)_u B the lower bound is alpha A m_U in every degree 0,...,u+2: B>=A X U covers degrees through u+1, and the top coefficient is alpha A (x)_u. Hence for every non-top endpoint
    f_m >= D0 alpha m_L m_U m_V/[16 A^(ell+k+u+4)].                 (4)
Put M0=D0 m_L m_U m_V/A^(ell+k+u). For u<q, alpha>=1/(2q); also d<=A (since ell+k<=q-z, v>=2). Thus M0>=32 q A^6 implies f_m>=d(A-1).

The elementary factor bounds are m_L>=ell!, m_V>=k!, and, more strongly, m_U>=(ell+u)!/ell!. In the last bound, at index h=0,...,u-1 both x+h>=ell+h+1 and A-x-h=i+u+v-1-h>=ell+h+1, since v>=u. The first two bounds follow in the same way from i+j>=2ell and j+v>=2k. Set s0=ell+u, b0=max(p,r), m0=min(p,r). Since m0>=s0 and m0>=k, the exact product lower bound is the following binomial factorial cancellation, times the three raw improvement ratios:
    M0 = [product_{h=1}^k (p+r+h)/A]
         [product_{h=k+1}^q (p+r+h)/h]
         [product_{h=1}^{s0} (b0+h)/A]
         [product_{h=s0+1}^{m0} (b0+h)/h]
         * (m_L/ell!) * (m_V/k!) * (m_U ell!/(ell+u)!).

For fixed q,z,i,j,u, it suffices to first handle v<=j and v=u>=j (the base v=max(j,u) of the v>=j tail). In these base regions v<q if u<q, hence A<3q. A rigorous grid lower bound for M0>=32*3^6 q^7 for q>=80 follows as below; the precise rational expressions are also directly implemented in `cells` and `mass_grid`.

Take grid denominator g=16. Let I,J,U,V be the floor grid indices of i/q,j/q,u/q,v/q, so I+J<g, 0<=U<=V<g. The first base region has V<=J and K=V (K is the floor of k/q); the second has V=U>=J and K=J. Set E0=min(I,J), s_lo=E0+U, s_hi=s_lo+2. The normalized intervals for x/q,y/q,z/q are respectively [xlo,xhi]=[(g-I-1)/g,(g-I)/g], [ylo,yhi]=[(g-J-1)/g,(g-J)/g], [zlo,zhi]=[max(0,(g-I-J-2)/g),(g-I-J)/g]. Define
    Alo=1+(U+V)/g-1/80, Ahi=1+(U+V+2)/g,
    nlo=1+(U+V)/g+zlo,
    Blo=max(nlo/2,xlo+U/g,ylo+V/g,(K+U)/g,(E0+V)/g),
    Mlo=max(E0+U,K,min(g-I-1+U,g-J-1+V)).
These are lower/upper bounds for A/q, lower bounds for (p+r)/q,b0/q and a lower bound g*m0/q>=Mlo. Cells guaranteed to meet the old normalized-budget criterion can be omitted: alpha is at most max_{c in [U/g,(U+1)/g]} (1+c-I/g)/(1+c)^2, and analogously beta with V,J. The maxima occur at the clamped point 2I/g-1 or 2J/g-1, by the derivative. Omit a cell when their sum<=1-4/(3*80), which guarantees the old criterion for q>=80.

For each retained cell start rational bases c_h=1 for blocks (h q/g,(h+1)q/g] of positive integer product indices. Multiply by the following lower factors from the four binomial groups:
    1+(zlo+h/g)/Ahi                     for h<K,
    1+nlo/((h+1)/g)                    for K+1<=h<g,
    (Blo+h/g)/Ahi                      for h<s_lo,
    min(1,(Blo+h/g)/Ahi)               for s_lo<=h<s_hi,
    1+Blo/((h+1)/g)                    for s_hi<=h<Mlo.
Partly included blocks of factors >=1 can be omitted. For the third group the uncertain blocks use min(1,...) so inclusion or noninclusion is harmless. Next multiply the three improvements for raw intervals. For (lo,hi,c,off) equal to (zlo,zhi,E0,0), (ylo,yhi,K,0), (xlo,xhi,U,(E0+1)/g), and h<c, multiply by
    max(1,min(Alo-hi-(h+1)/g,lo+h/g-1/80)/(off+(h+1)/g)).
Indeed at actual index t in that block the raw factor is min(A-start-t+1,start+t-1) and the baseline is t or ell+t. The displayed min is a lower bound divided by q; the denominator is an upper bound divided by q. Every improvement ratio is already >=1 by the elementary factor bounds. Only guaranteed included blocks are used. Thus M0>=product c_h^n_h(q), where n_h(q)=floor((h+1)q/g)-floor(h q/g).

The checker verifies, for each of 4,230 retained cells, all q=80,...,95, that this exact rational product is >=32*3^6 q^7 (67,680 checks). It also verifies (product c_h)*80^7>=96^7. Increasing q by 16 increases each block count by exactly one and the target growth ratio decreases. This proves the large-size bound for all q>=80 at base v, without any floating-point or asymptotic cutoff.

For v>=max(j,u), k=j and all raw intervals are fixed, so m_L,m_U,m_V cannot decrease as A grows. Here r=A-(j+u-1), and D0 as a function of A is product_{h=1}^{p+q}(r+h)/(p!q!). Put n0=q+z+1. Its logarithmic derivative satisfies
    A d(log D0)/dA >= j+u-1 + 2 n0 A/(2A+n0+1).
The first j+u-1 terms are >=1; use convexity of the reciprocal for the remaining n0 terms. For A>=q and q>=80, the last fraction is >=2q(q+3)/(3q+4)>=q/2+7>=ell+7 (equivalently q^2-34q-56>=0). Therefore D0/A^(ell+j+u+6) is nondecreasing. The base mass bound propagates on the whole tail. If the base meets the old budget instead, beta decreases when R>=2j (cross-multiplication) while the budget threshold increases, so the old theorem propagates. This completes the infinite large-q lift.

## 6. Exact finite remainder and integral conclusion

For q=4,...,79 enumerate z=2,...,q-2, i=1,...,q-z-1, j=q-z-i, u=2,...,q-1 (u>=q is already old-budget). For u<=v<j use old-budget, otherwise check (4) with the actual factor-minimum products and compare to d(A-1). If necessary evaluate the literal integer six-term quotient at t=A,s=Z-1, check each non-top coefficient >=d(A-1)A^d and top >=0, and, if that fails, perform its actual signed Euclidean carry. No direct carry was necessary in the new remainder.

For v>=max(j,u), start at that endpoint and stop with a proved infinite tail as soon as the old budget holds, or both
    2 n0 A >= (ell+6)(2A+n0+1),
    D0 alpha m_L m_U m_V >=16 d A^(ell+j+u+5).
The second inequality gives f_m>=dA in (4). The first persists as A grows and, by the logarithmic derivative bound, ensures D0/A^(ell+j+u+5) is nondecreasing. The raw minimum products cannot decrease. Hence the strong reserve persists on the entire tail. Before a tail closes handle its individual v as above. The loop ends no later than ceil(q^2/u) because uv>=q^2 implies the old budget. All comparisons are integers; no unproved finite cutoff occurs.

The exact result is `FINITE TOTAL 3982286 17128640 704 0 2343002 2088425`: 3,982,286 individual prior-budget cases, 17,128,640 new reserve cases, 704 literal endpoint certificates, zero direct carries, 2,343,002 new infinite reserve tails and 2,088,425 old-budget tails. All passed.

Finally use the standard unscaled radix conductor: expand the integer homogeneous quotient in t^(d-b)(t+s)^b, descend b by Euclidean division by A and carry via A(t+s)=(A-1)t+(t+A s). Retained residues are in [0,A-1]; their total loss from any non-top endpoint is <=d(A-1) by summing binomial probabilities per level, and the top loss is <1. The remaining endpoint multiplicities are integers. They are nonnegative by the conductor inequalities and nonnegative original top. Every retained word has shifts in {0,1,A}; reattach the permitted common word. This proves the original unscaled integer theorem.

## 7. Reproduction and status

From the problem directory run `python3 sims/DoubleRootSigns113.py --workers 4`, `python3 sims/DoubleRootMass113.py --workers 4`, and `lean sims/Redistribution113.lean` using Python 3, SymPy, and Lean 4.36.0-rc2. The Python helpers are from DenseOverhang113.py (blob ae12f6efd650addd2626bdd1179e1708dc88dfcd) and UnitOverhang113.py (blob 0e68b6cb19d6be531d130e01dce5cbc68f6ba749). All sign and conductor decisions are exact. Lean reports only propext, Classical.choice and Quot.sound for the three new general declarations; the determinant bridge, reduction algebra, sign expansions and finite conductor are not claimed to be fully formalized. The complete proper two-sided theorem is at author-proof level, independent nonauthor review and scoped external priority pending. It is not a new complete solution to the original conjecture (already disproved). No original count change.
