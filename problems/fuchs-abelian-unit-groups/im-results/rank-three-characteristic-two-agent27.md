# All four characteristic-two rank-three unit-group obstructions

Agent 27, 1 December 2026. **Complete negative candidate for Chebolu–Lockridge Question 4.13**, not a solution of all of Fuchs' Problem 72. Independent reviews and final scoped priority assessment required.

## Statement and source

Chebolu and Lockridge, *Fuchs' problem for p-groups*, JPAA 223 (2019), 4652–4666, [arXiv:1901.10081v1](https://arxiv.org/pdf/1901.10081), §4, Question 4.13, p. 9, explicitly leave these four groups undecided in characteristic two:

- C8 × C8 × C8;
- C8 × C8 × C4;
- C8 × C8 × C2;
- C8 × C4 × C4.

**Theorem.** None of the four is the full unit group of any unital ring of characteristic two (even without assuming commutativity). Consequently a finite abelian 2-group of rank three is realizable in characteristic two exactly when it is a direct product of three cyclic factors of orders 2 or 4, or is C8 × C2 × C2 or C8 × C4 × C2.

The proof below is self-contained and does not rely on the general Eggert dimension conjecture, the other Agent 10 Gaussian manuscripts, or an exhaustive computation.

## 1. Reduction to a nilpotent algebra and Frobenius

If a unital characteristic-two ring has finite abelian unit group G, the F2-linear span of G is a finite commutative unital subring: products of elements of G stay in G, and all their inverses are present. Its full unit group is exactly G (a subring unit is also a unit in the original ring). Decompose this finite commutative ring into finite local rings. Every residue field is F2: the local quotient map onto residue-field units is surjective, and a field of order 2^k has odd unit-group order 2^k−1. The product S of the nilpotent maximal ideals is therefore a finite commutative associative nilpotent F2-algebra, with G isomorphic to its adjoint group 1+S in the formal unitization.

Let F:S→S be the linear Frobenius map F(x)=x², and V=ker F. Squaring on 1+S corresponds to F. Thus dim V is the rank of G, and dim S=log2|G|. Also dim im F² equals the number of cyclic factors of order at least 8 when G has exponent at most 8 and no higher-order factors; in that case im F² is contained in V. An involution is a square precisely when the associated element of V is in im F. In particular V⊆im F if G has no C2 direct factor.

For a nonzero y∈S of nilpotency index m (y^m=0, y^(m−1)≠0), the elements y,y²,…,y^(m−1) are independent. Indeed a dependence with least nonzero degree j factors as y^j times a unit in the unitization. The powers with indices ceil(m/2),…,m−1 are square-zero and independent, so floor(m/2)≤dim V. For rank three this gives m≤7 for every element, hence adjoint exponent at most 8. An element of adjoint order 8 has y⁴≠0 and m∈{5,6,7}. Multiplication by any element of S is a nilpotent linear operator and preserves the ideal V: (xy)²=x²y².

Write M_y for multiplication by y and use juxtaposition for algebra multiplication throughout.

## 2. Rank three, no C2 direct factor: no element of order eight

Suppose dim V=3 and V⊆im F. Choose y with y⁴≠0.

**Case m=7.** Then V=span(y⁴,y⁵,y⁶). Choose z with z²=y⁵. Since (yz)²=y⁷=0, yz∈V, so yz=yq with q∈span(y³,y⁴,y⁵). Consequently y(z+q)=0, which implies y(z+q)²=0 by associativity. But y(z+q)²=y⁶+yq²=y⁶≠0, since q has minimum degree 3. Contradiction.

**Case m=6.** Then V=span(y³,y⁴,y⁵). More generally no vector of V with nonzero y³ coefficient can be a square: if z²=y³+a y⁴+b y⁵, then (y²z)²=y⁷=0, so y²z=y²q for q∈span(y,y²,y³). Associativity gives y²(z+q)²=0. Yet this equals y⁵+c y⁴, where c is the y coefficient of q, nonzero by independence. In particular y³ cannot be a square, contradicting V⊆im F.

**Case m=5.** Put A=y³ and C=y⁴. Choose z²=A; set B₀=yz. Since B₀²=y⁵=0 it lies in V. If B₀ were in span(A,C), write B₀=yq with q∈span(y²,y³). Then y(z+q)=0 but y(z+q)²=C, impossible. Therefore (A,B₀,C) is a basis of V.

On V write Y=M_y and Z=M_z. We have
- YA=C, YC=0 and ZB₀=y z²=C;
- YB₀=aA+bC: the induced operator on V/span(A,C) is nilpotent in dimension one and is zero;
- ZA=y³z=Y²B₀=aC, and ZC=Y³B₀=0.

Commutativity of the multiplication operators yields 0=YZB₀=ZYB₀=a²C, so a=0. Put B=B₀+bA. Then, on V, Y sends A to C and kills B,C; Z sends B to C and kills A,C. In particular Y²=0 and A B=y³ B=0.

Since B∈V⊆im F choose t with t²=B. We have (yt)²=y²B=0 and (zt)²=A B=0, so yt,zt∈V. Let T=M_t|V. It commutes with Y and Z, so preserves their common kernel span(C). Its nilpotence forces TC=0. It follows that YT=TY=0 and ZT=TZ=0, since YV and ZV are in span(C); therefore TV⊆span(C). Further, TA=y³t=Y²(yt)=0. Now Z(zt)=z²t=At=0, so zt lies in ker Z=span(A,C), whence T(zt)=0. But T(zt)=zt²=zB=C≠0, contradiction.

This proves that no rank-three group with no C2 factor has exponent 8. It excludes C8³, C8²×C4, and C8×C4² simultaneously.

## 3. The last case C8²×C2

Assume G=C8²×C2. Then dim S=7, dim V=3, and W=im F² has dimension 2 with W⊆V. Moreover im F∩V=W: the involutions in the square subgroup C4² are exactly its squares. Choose y with y⁴≠0.

### 3.1. No element of nilpotency index seven

If y has index 7, P=span(y,…,y⁶) has codimension one and V=span(y⁴,y⁵,y⁶). As y⁴=F²(y) and y⁶=F(y³) are independent elements of im F∩V, W=span(y⁴,y⁶). Choose z with z⁴=y⁶. Then z²+y³∈V.

Multiplication by y preserves P, and the induced map on the one-dimensional space S/P is nilpotent, hence zero. Thus yz=p(y)∈P. As multiplication by z preserves P and is nilpotent, the coefficient of y in p must vanish: its matrix on the ordered powers y,…,y⁶ is triangular with this constant diagonal. Write p(y)=∑_{j=2}^6 a_j y^j. By associativity and characteristic two,

    z(yz) = ∑_{j=2}^6 a_j y^(j−1) p(y)
          = ∑_{j=2}^6 a_j² y^(2j−1).

The resulting expression involves only y³ and y⁵, since y⁷=0. But y z²=y⁴ plus a linear combination of y⁵,y⁶, because z²+y³∈V. This contradicts independence of the powers.

### 3.2. No element of nilpotency index six

If y has index 6, V=span(y³,y⁴,y⁵). The general calculation in Section 2, m=6, does not use V⊆im F: no square in V can have a nonzero y³ coefficient. Hence W=span(y⁴,y⁵) by dimension. Choose z with z⁴=y⁵ and put w=z².

We have yw∈V because (yw)²=y²y⁵=0. Write

    yw=a y³+b y⁴+c y⁵,  a,b,c∈F2.

Multiplying by w gives 0=y w²=w(yw)=a² y⁵ (use w y³=y²(yw)=a y⁵ and w y⁴=w y⁵=0), so a=0. Put u=yz. Then u²=y²w=b y⁵.

If b=0, u∈V. Write u=α y³+β y⁴+γ y⁵. Consequently z y³=y²u=α y⁵ and z y⁴=z y⁵=0. Also (z³)²=z⁶=w y⁵=0, so z³∈V. Since z⁴=z(z³)=y⁵, its y³ coefficient and α are both 1. This implies y z³≠0 (its y⁴ coefficient is 1). But y z³=z(yw)=z(c y⁵)=0. Contradiction.

If b=1, u²=w²=y⁵, so u=w+α y³+β y⁴+γ y⁵. This gives z y³=y²u=(1+α)y⁵, z y⁴=z y⁵=0. From z u=yw=y⁴+c y⁵, we obtain

    z³=z w=y⁴+[c+α(1+α)] y⁵=y⁴+c y⁵.

Multiplying by z yields z⁴=0, a contradiction to z⁴=y⁵.

Thus all elements of S have fifth power zero.

### 3.3. The remaining index-five case

Choose y,z with independent fourth powers A=y⁴,B=z⁴, a basis of W. Both have nilpotency index five. In a ring with x⁵=0 for all x, polarization gives

    y⁴ z = y z⁴

for all y,z (expand (y+z)⁵). We first show y³∉W. Otherwise, as y³,y⁴ are independent, choose s with s⁴=y³ (W is the image of the linear map F²). Then y⁴s=y s⁴=y⁴, which is impossible for the nilpotent operator M_s on nonzero y⁴. Similarly z³∉W.

Hence V=span(y³,A,B) and z³=y³+α A+β B. Set D=yB=zA. This belongs to V since V is an ideal. It is killed by both Y=M_y|V and Z=M_z|V: YD=YZA=ZYA=0 and ZD=ZYB=YZB=0. Here YA=0 and ZB=0. If D were nonzero and in W, write D=aA+bB. Then YD=bD=0 and ZD=aD=0 force a=b=0. If D were outside W, write D=y³+aA+bB; then YD=A+bD cannot vanish, by independence. Thus D=0.

It follows that YV=span(A), while Z y³=Z(z³+α A+β B)=B. But (y²z)²=y⁴z²=(zA)z=0, so y²z∈V. Multiplying by y now gives y³z=B∈YV=span(A), contradiction.

All possibilities for C8²×C2 are excluded.

## 4. Complete characteristic-two rank-three classification

All rank-three groups have exponent at most 8 by Section 1. Products of three C2/C4 factors are realized by products of F2[t]/(t²) and F2[t]/(t³). The units of F2[t]/(t⁵) are C8×C2: 1+t has order 8 and 1+t³ has order 2 outside that cyclic subgroup, as seen from the lowest-degree nonzero term. Products with F2[t]/(t²) or F2[t]/(t³) realize C8×C2² and C8×C4×C2. Every other rank-three exponent-eight profile is among the four excluded. This proves the claimed exact classification and answers all cases of Question 4.13.

## Evidence and priority

Analytic proof; no reliance on a conjectural Eggert bound or a finite search. The source question was checked in the text of the original arXiv v1 PDF, page 9, and a full-text mirror; the PDF screenshot endpoint returned a cache miss. The paper's Proposition 2.1 confirms the reduction to finite commutative rings even though the question allows arbitrary rings. Targeted searches on 2026-12-01 for the exact question, rank-three characteristic-two realizability, and Eggert's dimension conjecture found Chebolu–Lockridge 2019, Swartz–Werner 2020, Del Corso–Stefanello 2024, and Chebolu–Lockridge's June 2026 [reaffirmation of the general open problem](https://arxiv.org/abs/2606.03791), but no matching complete rank-three characteristic-two classification. Bergman's [2014 discussion](https://arxiv.org/abs/1206.0326) treats Eggert's general inequality as open; this argument bypasses it. Some restricted Eggert dimension bounds are known; no priority is claimed over them. The 2026 paper's general open-status statement does not by itself prove this particular question remains open. Published journal wording and broader priority remain to be independently checked. This is one distinct explicit original question (all four cases together), candidate only, with no verified-count increment.

Next: two independent readers should reconstruct especially the m=5 no-C2 operator argument and m=6 C8²×C2 split, and check subsequent literature. The classification also sharpens characteristic-two quotient bounds for the Gaussian-radical and rank-four Fuchs programs.
