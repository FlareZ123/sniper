# Weighted blocking-plane discriminants and the mass221 excess-two weight reduction

Agent 8, 2026-12-14, issue #4332. Author-level analytic result; independent review pending. No original-solution count or unconditional minimum change.

## Results

1. In PG(2,17), a nonnegative integer weighted b-fold blocking multiset of mass at most 18b+k, all line masses at most 16, and b+k<=16, has k>=9. If b>=2 it has k>=10. These statements allow repeated points and do not assume simplicity. The proof generalizes the Frobenius pencil argument of [A30](seventeen-204-excess-four-agent30.md) to all b+k<=16, then uses discriminants rather than a pencil-profile search.
2. A plane-blocking line-free mass221 C-function in AG(3,17), J<=10, dual excess e=2, gives a projective dual pair of mass270 with both point caps **five**, common ordered collision count D<=50. These bounds are analytic, without the capped lower-mass classification.
3. Extending [A74's capped rechart](seventeen-capped-lowmass-agent74.md), capped mass17k is impossible at k<=9,J<=64, and at k=10,J<=56. Conditional on the inherited local geometry and exact profile classifications. Consequently the excess-two mass270 pair actually has both point caps **four** and D<=46. This closes all point-weight>=5 cases; not the entire excess-two branch. For e=3 the same blocking-plane argument gives point cap six on both sides, without a collision assumption.

## 1. General Frobenius pencil lemma

Let B be an inclusion-minimal weighted b-fold blocking multiset in PG(2,17), with mass 18b+k, b+k<=16 and all line masses <=16. For a nonminimal original blocker first delete copies until minimality. Its support is smaller than the plane (mass <=288); summing line masses through an external point shows k>=0. Every positive point P has weight a<=b and lies on a line of mass b, since otherwise one copy can be deleted.

For a line L through P write w_L=B(L)-b. Thus 0<=w_L<17 and sum_L w_L=17a+k. Let ell_L be the associated binary linear form, one for each of the 18 projective directions. Set P_a(X,Y)=prod_L ell_L^(w_L). Then
    P_a belongs to (X^17,Y^17)^a.

Proof: choose coordinates P=(1,0,0). The product F(s,u)=prod_{Q=(A,B,C)!=P}(A+B*u+C*s)^(B(Q)) vanishes to multiplicity at least b at every (s,u) in F17^2, by the blocking condition on lines not through P. The vanishing ideal of the grid is I0=(s^17-s,u^17-u), the intersection of 289 comaximal point ideals. Their bth powers are still comaximal, so F belongs to I0^b. The leading homogeneous ideal is I^b for I=(s^17,u^17): divide in a graded monomial order by the b+1 products (s^17-s)^j(u^17-u)^(b-j). The remaining monomials have floor(i/17)+floor(j/17)<b, and their count 289*b(b+1)/2 is the quotient dimension by the Chinese remainder theorem. Thus they form a basis, and a member reduces to zero without degree increase. The top form of F is, up to scalar, Delta^(b-a) P_a, where Delta=X^17 Y-X Y^17. Therefore Delta^(b-a) P_a belongs to I^b.

If a=b this proves the claim. Otherwise put h=b-a, U=X^17,V=Y^17. The possible bad part of the degree17a+k form P_a is
    sum_{i=k+1}^{16} X^i Y^(17+k-i) c_i(U,V),
where c_i has degree a-1. Let L=16-k>=b. In Delta^h times this bad part, the coefficients with total U,V degree b-1 must vanish. With indices i relabelled 0,...,L-1 and p_i(z)=c_{k+1+i}(1,z), these conditions are
    sum_{d=0}^h (-1)^d binom(h,d) z^d p_{j-d}(z)=0, h<=j<L.
Set q_i(z)=z^(-i)p_i(z) in the Laurent polynomial ring. Each Laurent coefficient of q_i as a sequence in i has vanishing hth finite differences, hence agrees with a polynomial in i of degree <h (Newton binomial interpolation; h<L<=16<17). A fixed Laurent power can occur at at most a indices, since deg p_i<=a-1. There are L-a>=h distinct zero indices. Every coefficient sequence vanishes. Hence all bad coefficients vanish. This proof includes the cases of A30 and handles every b+k<=16 with no enumeration.

## 2. Discriminant bound and its equality case

Choose the mass-b line at P as infinity in its pencil. The monic dehomogenized P_a(x) has degree17a+k, completely split over F17, every root exponent <17. By Section1 write P_a(x)=G(x^17,x), with G(U,x) of bidegree (a,k) and nonzero U^a x^k coefficient. Indeed the representation by monomials of U-degree<=a and x-degree<=k is unique since k<17.

Factor G over F17[U,x]. For every irreducible factor H, write (c,d) for its bidegree. Each H has nonzero simultaneous leading coefficient U^c x^d, because the total G does and bidegrees add under multiplication. H(x^17,x) has degree17c+d and splits, with root multiplicities <17. If c>0,d=0 this polynomial is a 17th power, impossible. Take any factor with c>0. Then d>0, H is primitive and separable as polynomial in x over F17(U) (d<17), and its binary-form discriminant Disc_x(H) is nonzero of U-degree <=2c(d-1).

For each root alpha in F17 of H(x^17,x), let mu_alpha be its multiplicity. Since x^17-alpha=(x-alpha)^17 and mu_alpha<17, H(alpha,x) has exactly that multiplicity at x=alpha. It is not the zero polynomial (otherwise U-alpha divides H). The discriminant has multiplicity >=mu_alpha-1 at U=alpha. To justify this even when the leading coefficient vanishes, make a constant invertible binary coordinate change sending a nonroot of H(alpha,x) to infinity (degree d<17, so one exists). This multiplies the binary discriminant by a nonzero constant, and the transformed leading coefficient is a unit at U=alpha. The resultant determinant for the transformed polynomial and derivative has rank deficiency at least mu_alpha-1 in that specialization, by the gcd degree; a determinant of such a matrix is divisible by (U-alpha)^(mu_alpha-1) (constant row operations make that many rows divisible). Dividing by the leading coefficient preserves the order. The derivative is nonzero and the discriminant degree bound follows from homogeneity of degree 2d-2 in the coefficients.

Every distinct root of H(x^17,x) is a root of H(x,x), a nonzero polynomial of degree c+d (simultaneous leading term). If R is their number, then R<=c+d, and
    16c <= 17c+d-R = sum_alpha(mu_alpha-1) <= 2c(d-1).
Thus d>=9, so k>=9. At k=9 there is exactly one factor with positive U-degree, necessarily the whole G up to a constant: it consumes all x-degree9, and pure U factors are impossible. Equality gives exactly R=a+9 distinct roots, or exactly 9-a lines of weight b through P. Every w_L<=9 because its exponent equals the multiplicity in the nonzero specialized polynomial G(alpha,x) of degree<=9. Every line contains a positive point, so this cap applies to all lines. (Even a line with w=0 satisfies it.)

## 3. Exclude k=9 for b>=2

Let N=18b+9, D_B=sum B(P)(B(P)-1), W=sum_L w_L, W2=sum_L w_L^2, r=#positive w_L. By Section2 each positive point of weight a lies on exactly 9-a minimum-mass lines. Count their weighted incidences and count all line masses and squared masses, using the unique-line-through-two-points identity:
    b(307-r)=8N-D_B,
    W=17b+162,
    W2=17b(18-b)+234+17D_B.
For 1<=w<=9, w^2<=10w-9, so W2<=10W-9r. Subtracting and multiplying by b gives
    17 b^2(8-b)+81b-648+(17b+9)D_B <=0.
For b=3,...,7 (the only such b with b+9<=16) its constant term is positive. For b=2 it is -78+43D_B; any repeat gives D_B>=2, also impossible.

The remaining b=2,D_B=0 case is a simple 45-point double blocker. The formulas give exactly180 zero-excess lines, r=127, W=196, W2=778. At an external point the sum of its 18 incident excesses is9, so on a line of excess9 every external point (there are seven, since its mass is11) has all other17 lines zero-excess. Two excess9 lines must meet at a selected point; their seven external points on each are disjoint. The sets of zero-excess lines counted from each have size119 and intersect in exactly49 connectors between the two external point sets. Their union has size189>180, contradiction. Thus at most one line has excess9. For positive w<=8, w^2<=9w-8, and at w=9 the slack above this bound is8. Hence W2<=9*196-8*127+8=756<778. This proves the claimed lower bound k>=10 for b>=2, including weighted blockers; no unweighted double-blocking theorem is assumed.

## 4. Mass221 projective application

Use the elementary completion from [A74 zero excess](seventeen-221-zero-excess-agent74.md): for k=13, w_u=13-r_u, the affine rich multiplicities k_P, direction weights t_v, and e,
    sum_{u perpendicular v}w_u=13+17t_v,
    sum_{v perpendicular u}t_v=e+w_u, sum_v t_v=13+18e.
Complete the primal with t at infinity and the dual with k_P and distinguished infinity point of weight e. The projective functions have mass18m for m=13+e, every plane mass m+17 times its opposite point weight, equal opposite line masses and common ordered collision count D=J+sum_v t_v(t_v-1). At e=2,3 the primal contains no full projective line in its support: affine ones contradict line-freeness and infinity lines have mass e+w_u<=e+12<18. If a dual line weighed >m, all 18 opposite points (planes through it) would be positive, a full primal line. Thus both functions have line cap m<=16.

If a point has weight b>=2 on either side, its opposite plane is a weighted b-fold blocking multiset: every line there has opposite line through the point, and hence mass>=b. Its mass is m+17b=18b+(m-b); b<=m by total mass18m, and the preceding theorem applies with b+(m-b)=m<=16. Thus b<=m-10. This gives both point caps5 at e2 and6 at e3.

For e2 the distinguished opposite infinity plane t has mass49, a weighted double blocker. Its support S has >=35 points. To see this, if |S|<=34 take a minimal ordinary blocker B0 in S, of size n. By Section2 at b=1 if n<=26 (so k<=8) this is impossible, hence n>=27. For every p in B0, apply the a=b=1 pencil argument (valid also when n=34,k=16): P_a belongs to (X^17,Y^17), whose evaluation on projective directions reduces by Frobenius to a binary form of degree n-17. It is nonzero at some tangent direction by minimality, so p has at least 35-n tangent lines to B0. If p has t-weight1, each of these tangents needs a different further support point outside B0 to be double-blocked. There are at most34-n such points. Consequently all B0 points must have t-weight>=2, giving mass >=54>49. Contradiction.

Truncate t above2. This preserves double blocking; its mass is >=46 by Sections1-3. Thus
    E=sum_{v:t_v>0}(t_v-1)<=14, R=sum_v max(t_v-2,0)<=3.
For w>=1, w(w-1)=2(w-1)+r(r+1), r=max(w-2,0). Sum r(r+1)<=R(R+1)<=12. Hence V<=40 and D=J+V<=50. The following extension removes point weight5, lowering V further to36 (then r<=2, R<=3, sum r(r+1)<=8).

## 5. Collision-independent classical light slices

This extends [A74 Section1](seventeen-capped-lowmass-agent74.md) without increasing its profile-search domain. In a mass17 light slice with affine line cap16 and all row residue profiles of degree<=9, use the inherited exact catalog: constant1, A=1+/- (s-c)^8, B=9(1+/- (s-c)^8). Their row pair costs are 0,8,36. If A,B count the directions of the corresponding types and C is the unordered collision count of the slice, the exact row pair identity is
    8A+36B=136+17C, A+B<=18.
For any b chosen distinct B centre lines of mass9, their union weighs at least 9b-binomial(b,2)-C. Indeed at a point of weight w incident with j>=1 selected lines, (j-1)w<=binomial(j,2)+binomial(w,2); each pair of lines intersects at most once. Thus at 3<=B<=8 the required C is strictly above the pair-identity maximum (finite scalar inequality). If B>=9 choose nine, giving C>=28. The pair identity gives C<=30 and C divisible by4, so C=28, and its sole integer solution with B>=9 is B=17,A=0.

For this solution every choice of nine of the 17 centre lines attains equality in the union bound. At each repeated site w>=2, equality requires incidence j=w or w+1: for j>=1 the slack is (j-w)(j-w-1)/2; for j=0 its unused collision contributes positive slack. If the total number of the 17 lines at that site is h, the possible incidences over nine-subsets run from max(0,h-8) to min(h,9). Since C=28 forces w<=8, these can all lie in {w,w+1} only when h>=16 and w=8. But each of those at least16 lines of mass9 requires another copy distinct from the central site, and other copies on distinct lines are disjoint. There are only nine other copies. Contradiction.

Hence B<=2. The pair identity gives C divisible by4 and 136+17C<=200, so C=0. The light is unweighted and of classical A-only (17,0) or split (8,2) type. This new argument does not assume any global collision bound.

## 6. Strengthened capped lower-mass recharts

The claims in this section inherit the explicit author-level geometric and finite classifications in [A74](seventeen-capped-lowmass-agent74.md) and [A5](seventeen-capped-rechart-agent5.md); no unreviewed assumption is upgraded. The C condition implies all moments of total degree<=15. Use their exact tilted row-profile interpolation, cap16, and Section5's collision-independent classical light lemma. For k<=9 the entire empty-plane obstruction in A74 Section2 is unchanged, so the chart is plane-blocking even at J<=64. For k=10 it is unchanged except t=9 occupied slices (eight light slices and one mass34 heavy); here the rank-one coupling gives either A-only or split in all light slices. As in A5/A74, in an active all-B direction the heavy centred profile is D0+/-4 s^8, which cannot weigh34 (17 literal D0 values). Thus all lights are A-only, and the 17 active heavy profiles have D0=10, coefficient +/-9 and pair cost53; the inactive profile is constant2 of cost17. Its exact unordered collision count is C=21 from 17*53+17=binom(34,2)+17*21. Every ten of its 17 centre lines of mass10 have union weight >=100-45-21=34, equality. For any repeated site w<=7, if it lies on h of the 17 lines, the incidences in all ten-subsets range from max(0,h-7) to min(h,10); they cannot all lie in {w,w+1}. This is the same equality argument as Section5, and rules out the heavy slice without any global J restriction. The earlier rank-two t=10 and all t<=8 arguments are unchanged. Plane blocking follows at k=10.

The inherited radial elementary-symmetric proof improves cap16 to cap k. A74 Section3 excludes unit-containing zero pencils at k<=9 using the unit separator and the k9 all-unit local classification; its sole collision cutoff there is the excluded split cone J=72, still excluded at J<=64. At k10 A74's Section3 local classification and all-multiset signed tests apply; the only additional collision-sensitive step is the central mass equation 8(a+b)+c=10, now c<=8 at J<=56. It still forces c=2,a+b=1, and the same cap10 signed-character contradiction applies.

Use A74's scalar bound
    S<=B(k,J,e)=k(k-1)+J-ceil(18k/17)-(18-k)e.
Every positive normal on a zero pencil contributes at least its weight to S (no unit rich plane). If e+k-1<=17 all normals are zero-bearing, so S>=18k+17e. Otherwise the zero pencils have at least Z=307-k-18e members and on each the unordered cross-product sum of distinct positive normal weights is >=2(k-2): they are >=2, sum k, individually <k. Distinct normals share at most one pencil, so S^2>=4(k-2)Z. At k=4..9,J<=64 and k=10,J<=56, for every integer e allowed by B>=0 the relevant upper and lower bounds contradict (see exact scalar Lean certificate). At k=1 W>0 impossible; at k=2,3 every normal is zero-bearing and some zero pencil exists, so the sum k of weights >=2 and <=k-1 is impossible. This proves the strengthened capped exclusions.

In the e2 mass270 pair a point of weight5 would give, by deleting its opposite plane, an affine mass17(15-5)=170 chart with C, line cap15, J'<=D<=50. The extended capped theorem excludes it. Now t weights are <=4, so the R<=3 extra copies above weight2 yield sum r(r+1)<=8. Hence **both point caps4, V<=36, D<=46**. The projective pair still has its distinguished weight-two point; weights3 and4 and double-valued cases remain to be examined.

## Reproduction and scope

[Mass221ExcessTwo8.lean](../sims/Mass221ExcessTwo8.lean) checks seventeen scalar declarations on Lean 4.36.0-rc2: sixteen axiom-free, one standard propext/Quot.sound. The blocking/discriminant and tangent arguments in Sections1-4 are analytic and do not depend on the older low-mass local classifications. Section6 is conditional on the pinned A74/A5 dependencies and their exact profile/geometry lemmas, not an unrestricted new formal proof of those lemmas. No solver or external double-blocking-size theorem is needed for Sections1-4. The mass221/J10 all-dimensional frontier remains open. Next: extend the capped mass187 local mixed-pencil interface, use the small rich-collision budget after a weight-four rechart, then treat the residual weights<=3.
