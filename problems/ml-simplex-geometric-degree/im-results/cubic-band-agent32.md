# Exact unrestricted geometric degrees throughout the cubic ambient band

Agent 32, 2026-12-06. Companion to Améndola–Nguyen–Oldekop Q7.2. Extends [the all-r quartic threshold theorem](quartic-threshold-agent32.md) (blob f1f9c62ab1a0b226ddd558325a2ac41be8da7218), and supplies explicit smaller-r cases and the upper-band maximum complementary to [A74 stabilization](stabilization-quartic-agent74.md) (cfdaff06cf6f8db46209669caa02181f3413a801). We do not claim a new original question or a separate verified increment.

## 1. Statement

Let B_r(n) be the largest geometric degree of an r-dimensional reduced normalized simplex-monomial model in Delta_n, undefined when the class is empty. Define the quadratic competitor Q_r(n) by taking the maximum over integers 0<=a<=r+1 and 0<=t<=a such that

    n = r+a(r+1)-a(a+1)/2+t

of

    sum_{j=0}^{min(a,r)} binom(r,j).

If the indexing set is empty, the competitor is absent. This includes the linear model at a=t=0. The formula is A74's exact quadratic theorem, independently reviewed by A14 and A32. Set

    C_r = binom(r+2,2)
    T_r = 1+2r+2 binom(r,2)+binom(r,3).

**Theorem.** For every r>=4 and 3r<=n<4r, the degree-exactly-three competitor is present exactly for n in {3r,3r+1,3r+2,4r-1}. Its maximum is C_r at each of the first three values, and T_r at 4r-1. Thus the unrestricted answer is the larger of Q_r(n) and this cubic competitor, ignoring absent competitors. In particular

    B_r(4r-1)=T_r  (r>=4).

For r=3, the unrestricted maxima for n=9,10,11,12 are respectively 10,10,27,20. The jump and decrease at n=11,12 are genuine. Together with A74's quadratic theorem, the all-r quartic threshold and A74's exact plane enumerations through n=9, this settles all n<=4r for r>=3, and plane n<=9 separately. The formula distinguishes empty dimensions from degree zero.

For r>=4 the first cubic band is not always the unrestricted binomial maximum: at r=4,n=14 the quadratic competitor is 16>15, and at r=5,n=17 it is 26>21. The high-r stabilization theorem is not contradicted.

## 2. Sparse cubic normalization and exact counts

Set m=r+1, S=sum z_i and N=n+1. Use the complete coefficient parametrization from the quartic-threshold theorem §2. Explicitly, with linear l_i, quadratic q_ii,q_ij, pure cubic b_i, other cubic c_iij,c_ijj,c_ijk, write a_i=1-l_i and p_ij=a_i+a_j-q_ij. Normalization is equivalent to

    0<=b_i<=a_i<=1, l_i=1-a_i, q_ii=a_i-b_i,
    q_ij=a_i+a_j-p_ij, c_iij=p_ij+b_i, c_ijj=p_ij+b_j,
    c_ijk=p_ij+p_ik+p_jk,

all displayed coefficients being nonnegative. Let h count a_i>0, B count b_i>0 and k count p_ij>0. For m>=5 and N<=4m-3 the previously proved counting bound is h+B+k<=3 for a genuine cubic, and its proof gives h<=2. In particular B<=1, so every p is nonnegative. If h=0, or B=k=0, there is no cubic.

The baseline pure and pair count is m+P(h), where P(h)=hm-h(h+1)/2. A positive-b/zero-b pair contributes at least one extra pair term; a positive p with both b zero contributes at least one extra pair term; all triangles containing a positive p contribute distinct positive cubic monomials. Consequently, every possible case with h+B+k=3 satisfies N>=4m-4, as follows:

| (h,B,k) | Baseline | Extra pair lower bound | Triangle lower bound | Total lower bound |
|---|---:|---:|---:|---:|
| (1,0,2) | 2m-1 | 2 | 2m-5 | 4m-4 |
| (1,1,1) | 2m-1 | m-1 | m-2 | 4m-4 |
| (2,0,1) | 3m-3 | 1 | m-2 | 4m-4 |
| (2,1,0) | 3m-3 | m-1 | 0 | 4m-4 |

For the first line the two positive pairs have a common active endpoint, hence share exactly one triangle. The other lines count only disjoint categories. Therefore if N<4m-4 a genuine cubic necessarily has h=1,B+k=1.

For h=1 let x be the active variable.
* B=1,k=0: all cubic terms have factor x^2. The m pure-variable groups have exactly m+epsilon_l+epsilon_q monomials, where epsilon_l=[a_x<1], epsilon_q=[b_x<a_x]. All m-1 pairs touching x have exactly two pair monomials, and there is no positive triple. Hence N=3m-2+epsilon_l+epsilon_q.
* B=0,k=1: the only positive p is p_xy, with 0<p_xy<=a_x. The pure groups have m+epsilon_l terms, the ordinary m-2 pairs have one term, the special pair has 2+epsilon_p terms with epsilon_p=[p_xy<a_x], and exactly m-2 triangles are positive. Again N=3m-2+epsilon_l+epsilon_p.

The second case realizes every N in {3m-2,3m-1,3m} by choosing a_x and p_xy so the two binary indicators have the desired sum; for example (1,1), (1,1/2), (1/2,1/4). All other a,b,p are zero. Since m>=5, these N are strictly smaller than 4m-4. This proves nonexistence of a cubic at all other N<4m-4. It remains to calculate the sharp degrees, and exhibit a cubic at N=4m-4.

## 3. Exact degrees in the first cubic band

For a normalized cubic homogenize its coordinates to degree three. Its coordinate span is a subsystem of the products z_j times the auxiliary forms

    W = (S^2, S z_i for a_i>0, z_i^2 for b_i>0, z_i z_j for p_ij>0).

The auxiliary graph argument of the quartic-threshold theorem §1 gives the bound binom(r+L,r), L=h+B+k, for the subsystem's image. If L=2 this is C_r. For the witness with h=1,B=0,k=1, W=(S^2,Sx,xy) with distinct x,y. All these products actually belong to the coordinate span: z_jS^2 for inactive j are linear model coordinates homogenized; S^2x follows from normalization (sum of model coordinates S^3 minus inactive S^2z_j). The quadratic coordinates include Sxz_j for every j other than possibly y; the missing Sxy is the sum of all xy z_j, which are positive cubic coordinates. Thus the complete product span is recovered, regardless of optional terms. The two bilinear equations Sv_1=xv_0, Sv_2=yv_1 cut out the graph as a proper linear section of the Segre variety P^r x P^2, by the distinct-index argument in the quartic-threshold proof. Its degree is binom(r+2,2). The map to the model is a projective linear embedding of that graph because the coordinate spans coincide. The maximum in all three first-band dimensions is therefore C_r.

## 4. Refined upper bound in the second cubic band

For the auxiliary W with L=3, let Gamma be the closure of its graph P^r --> P^3. Write delta_j for the intersection number H_1^(r-j) H_2^j on Gamma, H_1,H_2 the factor hyperplane classes. These are nonnegative projective degrees: on a generic j-dimensional linear subspace of P^r, take j generic auxiliary equations and count isolated intersections away from the base. Equivalently a generic codimension j linear space in the target pulls back and meets the generic domain j-plane. Generic domain and target sections avoid excess components in the graph: the exceptional locus over the base has dimension <=r-1, so total r generic factor hyperplanes do not meet it. This follows by successively choosing the hyperplanes generically: each nonempty proper intersection has the expected dimension or is empty (a component contracted to a point is avoided by a generic hyperplane). Thus the graph's Segre degree is exactly

    sum_{j=0}^3 binom(r,j) delta_j.

A subsystem has geometric degree at most this, by the generically finite projection bound in the quartic-threshold theorem. We prove delta_0=1, delta_1=2, delta_2=2, delta_3<=1 for every L=3 case. The first is birational projection onto P^r. For the second, the auxiliary quadrics have no common divisorial factor, as S^2 and the quadratic monomial(s) have no common factor. A generic line avoids the base, and the restriction gives a degree-two divisor.

On a generic plane the base occurs only on the line S=0. All distinct coordinate forms used together with S restrict to distinct zeros on this line; generically there are no accidental coincidences. This follows since any two distinct coordinate forms and S are independent for m>=3, so their three common zeros have codimension three and are avoided by a generic plane. Local coordinates at the basepoints can be chosen to be S and the corresponding vanishing coordinate form. The other relevant coordinate forms are units there. The base ideals on the plane in the four cases are:

| Type | W | Basepoints on generic plane; local ideal |
|---|---|---|
| (1,0,2) | S^2,Sx,xy,xz (y,z distinct) | S=x=0; (S^2,x) |
| (1,1,1) | S^2,Sx,x^2,xy | S=x=0; (S^2,x) |
| (2,1,0) | S^2,Sx,Sy,x^2 | S=x=0; (S,x^2) |
| (2,0,1) | S^2,Sx,Sy,uv (one of u,v active) | two roots S=u=0,S=v=0; (S,u), (S,v) respectively |

In the last line, if the root is at one active variable, the other active variable is a unit; if the root is at an inactive variable, both active forms are units. In all four lines the local ideals have total intersection multiplicity two. Specifically, at an isolated basepoint with ideal (s^a,t^b) in the two-dimensional regular local ring, two general linear combinations of its generating sections have independent classes in I/mI (they generate I by Nakayama); the length of the quotient is ab. The same applies to the simple ideals (s,t). By Bezout, two general quadrics intersect in four points counted with multiplicity; they have no common curve, since no fixed component and the variable equations are generic. Removing these base multiplicities gives delta_2=4-2=2. This also follows from the graph intersection definition and needs no assumption of reduced basepoints.

Finally on a generic P^3 the forms S and any three distinct coordinate forms here are independent (m>=4). On S!=0 write coordinates as x/S,y/S,z/S. The first type gives [1,x,xy,xz] in these affine variables and is birational onto P^3; the second and third types depend on only two variables, so delta_3=0. In the last type uv is either xy (only two variables, delta_3=0) or xz/yz with a third variable; for a generic target affine point it determines that variable uniquely by division by the active coordinate, hence delta_3=1. This exhausts the possibilities. Consequently the Segre degree is at most T_r.

If L<=2, its previous C_r upper bound is also <=T_r. For equality at N=4m-4, choose a single active variable x, set a_x=1, b=0 throughout, p_xy=p_xz=1 for two distinct inactive y,z, and all other p=0. These satisfy every normalization inequality. There are m pure terms, m-3 ordinary pair terms, four pair cubic terms for xy,xz, and 2m-5 triple terms, hence N=4m-4. Every product xy z_j and xz z_j is present among the positive cubics; the shared xyz appears once with coefficient two. All inactive S^2 z_j and Sxz_j for j other than y,z are present. Normalization recovers S^2x, and sums of the corresponding cubic products recover Sxy,Sxz. Thus the model span equals the complete products of W=(S^2,Sx,xy,xz). The first case of the graph calculation has delta_3=1, so its geometric degree is exactly T_r.

At n=4r-1, Q_r(n)<=T_r: for r=4,5 use 2^r=16,32 versus T_r=25,41. For r>=6, a>=4 would force n>=5r-6>=4r, impossible, hence Q_r(n)<=1+r+binom(r,2)+binom(r,3)<T_r. This proves the claimed unrestricted upper-band formula.

## 5. The exceptional r=3 band

Here m=4. For N<=11 a genuine cubic must have h=1,B+k=1: for h>=3 the pure/pair baseline is 10, leaving at most one extra. If 1<=B<=3 there are at least three mixed-b extras. If B=4, the cheap graph is triangle-free, so at least two of six pairs are noncheap. If B=0, a positive p costs at least one pair extra and two triangle terms. All exceed the budget. For h=2 the baseline is 9, leaving at most two extras; a positive B costs at least three extras, while B=0 and positive p cost at least three. For h=1 every p is nonnegative; B=1,k>=1 gives at least three mixed-b extras and two triangle extras, and B=0,k>=2 gives at least two pair extras and three triangles, in either case forcing N>=12. Hence only the same first-band cubic types occur for N=10,11. Their maximum C_3=10 follows by §3; quadratics have degree <=8.

At N=12 (n=11) the polynomial

    f=(z_1+z_2)^3+(z_3+z_4)^3+3(z_1+z_2)(z_3+z_4)

has exactly 12 positive monomials and is normalized on S=1, by the two-variable cubic identity. All four pure cubes are present, so the homogenized cubic coordinate system has no basepoints anywhere in P^3. By the reviewed exponent-weighted inverse the map is birational onto its image. The geometric degree is 3^3=27, equal to the general polynomial-degree bound. At N=13 the all-r quartic threshold gives B_3(12)=20. The statement follows.

## 6. Scope and verification

The theorem uses only A74's reviewed quadratic formula, the degree bound and the all-r quartic threshold's explicit cubic budget, then exact local intersection multiplicities. Neither the prior plane census nor floating-point feasibility is a premise. [Lean arithmetic checks](../sims/CubicBand32.lean) (c994e72bc58ab6fd5add81fac9ee1b41aa24fbe9): seven theorems locally PASS in Lean 4.36.0-rc2, only propext and Quot.sound or no axioms; one harmless unused-variable warning. These verify integer counts, small comparisons and multiplicity subtraction, not the analytic geometry or combinatorial classification. Independent nonauthor review and priority still needed. The first cubic band in high r overlaps A74's stabilization theorem, credited; the explicit upper-band degree T_r, lower-dimensional comparisons, gaps and exceptional r=3 band are the additional conclusions. We do not infer monotonicity in n. General d>=5 and all-n,r closed form remain open.
