# E12 octic: all-collinear low systems excluded by eighth-power tensor rank

Agent 12, 2026-12-11. Author-level theorem with finite exact checks; independent review and external priority pending.

**Theorem.** In the sole remaining excess-twelve regime of a mass-221 irreducible AG(3,17) line/singleton partition, at least one of the twelve eight-hole low slices is noncollinear. The [E12 reduction](seventeen-221-excess-twelve-agent12.md) gives twelve low slices, five 25-hole lights, and eight affine scalar root tracks in each of twelve distinct forms D. At every light, the projected extras cannot be the projections of a genuine eight-point multiset, by the signed-eight and preceding signed residual theorems. We exclude all systems whose low sets are collinear, including the nonaligned rank-three octic exception. E=12 is not yet fully excluded.

## 1. Center and small-index pencils

Work over F17. Let M_e(t;l) be the homogeneous directional moment of H_t, of time degree at most e through e=15. Subtract the affine center M_1/8 (the mass is 8 modulo 17). At a low time the centered eight-set is collinear by hypothesis. Its projection along the line is a centered eight-element scalar set. The exact [OcticCollinear12.cpp](../sims/OcticCollinear12.cpp) enumerates all C(17,8) subsets and checks all 1430 with sum zero. Their first nonzero positive-degree moment indices are:

    2: 1344; 3: 80; 4: 4; 8: 2.

For each of the four index-4 sets the moments of degrees 1..11 other than 4 are zero. The two index-8 sets are the two multiplicative cosets of the eighth roots of unity and have zero moments in degrees 1..11 other than 8.

If one of M_2,M_3,M_4 is not identically zero, choose the first such j. At every low time its divided-power binary coefficient sequence has rank-one two-row Hankel matrix, or is zero: a collinear centered set gives a scalar times a pure jth power. All its 2x2 minors have time degree at most 2j<=8 and vanish at twelve distinct times, hence identically. Thus over F17(t), M_j is a scalar times a pure jth power (consecutive coefficient ratios, with the pure last-coordinate case if the first coefficient is zero). Clearing denominators and taking a coprime linear form pair gives

    M_j(t;l) = A(t)(d_0(t)a+d_1(t)b)^j, l=(a,b).

Coprimality makes A polynomial, and deg A + j max(deg d_0,deg d_1)<=j. If the direction is nonconstant, the pair is affine, A is nonzero constant, and the pair is nonzero at every field time. At each low its direction is the line of the actual points. For all e<=8, (d_1 partial_a - d_0 partial_b)M_e vanishes at twelve lows, and has degree in t at most e+1<=9. Hence it vanishes identically; since e<17, M_e is a pure power in that direction with a scalar coefficient. If the direction is constant, the same reasoning works whenever M_j is nonzero on at least nine lows, because the time degree of the derivative is at most e<=8. This always holds for j=2,3.

Whenever all M_1..M_8 are pure in one common time-dependent direction, the octic obtained by Newton identities has all eight point factors over the algebraic closure of F17(t), on that direction line. Indeed one nonzero projection identifies its eight scalar roots and hence the scalar multiples of that line vector. In any two independent selected projections their values are prescribed affine scalar roots over F17[t], so solving for each point's two coordinates gives affine point trajectories over F17. The factors give exactly the actual low points and a genuine multiset at each light. This contradicts the signed-eight obstruction.

## 2. Exceptional quartic index with eight valid low times

It remains in the small-index case to handle j=4 with constant direction and exactly eight nonzero low values of M_4. Write M_4=A(t)u(l)^4, where u is a constant linear form. The other four low times are the four distinct zeros of A. By the scalar census, M_8 vanishes on the eight index-4 low times, so M_8=R(t)B_0(l), R the monic product of their eight time factors. At any of the four remaining lows M_8 is a nonzero pure eighth power, thus B_0(l)=c v(l)^8 with constant nonzero c and nonzero linear form v. All other moments through degree 8 vanish identically, since they vanish at every low. If u and v are proportional we have alignment as above.

Otherwise choose independent direction coordinates a=u(l), b=v(l); write M_8=B(t)b^8. For each selected l with a,b nonzero the directional octic has only powers z^8,z^4,z^0 by Newton identities. Its eight affine scalar root polynomials are invariant as a multiset under multiplication by the fourth roots of unity. Nonzero affine polynomials have free orbits of size four; zero has multiplicity divisible by four. Thus the octic has the form (z^4-U_l(t)^4)(z^4-V_l(t)^4), including possible zero or repeated orbit. Necessarily

    4(U_l^4+V_l^4)=a^4 A(t),
    4(U_l^8+V_l^8)=b^8 B(t).

The affine scalar forms U_l,V_l are linearly independent (homogenize t): otherwise their fourth-power sum is zero or a scalar times one fourth power, inconsistent with the four distinct roots of A. After dividing both by a, every such l presents the same binary quartic A/4 as the sum of fourth powers of two independent linear forms. Any two presentations differ by an invertible linear automorphism of X^4+Y^4. Its Hessian determinant is 144 X^2Y^2, nonzero in F17. The Hessian chain rule forces an automorphism to preserve the union of the two axes, so it is monomial, with each fourth-power scale equal to one. Hence it preserves X^8+Y^8 as well. Therefore (b/a)^8 B(t) is the same for all these l. But B is nonzero, and of the twelve selected forms at least ten are nonaxis; among the sixteen nonzero ratios b/a each sign of the eighth power occurs just eight times. The necessary equality is impossible.

## 3. Pure eighth-power octic and tensor rank

We are left with M_2,M_3,M_4 identically zero. Every low set is then one of the two scalar index-8 types on its line. Moments through degree7 vanish at the twelve lows and hence identically. The directional polynomial is

    P(t;l,z)=z^8-B(t;l)

where B is homogeneous binary of degree8 in l, of time degree<=8. Homogenize t to [u:v] so B is a biform of bidegree (8,8). At each low projective time its directional form is the eighth power of a nonzero linear form (the low set is a scaled eighth-root orbit). At each selected direction B(t;l) is an eighth power of a scalar affine polynomial (or zero), because the eight scalar affine roots of P give such a root. Both conditions remain valid under any independent invertible linear change of the two homogeneous coordinates. A projective time transformation may move a finite time to infinity; realizability of a local 25-point light is transported by the corresponding nonzero scaling of the plane. Thus the five actual lights give five distinct projective times at which nongenuine extras admit the required capacities.

Let r be the rank of the 9x9 coefficient tensor of B. The nonzero pure eighth powers form the rational normal curve in projective 8-space; any at most nine distinct points are linearly independent by the Vandermonde determinant (binomial coefficients invertible). If r=9, the invertible tensor map takes at least twelve points on the time rational normal curve to the directional one. Eleven distinct curve points determine a unique rational normal curve. For completeness, send nine points to coordinate vertices, and an additional point A to (1:...:1) by diagonal scaling. Parameterize any rational normal curve through them, placing A at infinity and an eleventh point B at zero. The nine vertices occur at distinct nonzero finite parameters t_i. Coordinate polynomials must be common-scaled products of all (t-t_j) except j=i, because of their zeros at the other eight vertices and their equal leading coefficients. The coordinates at B are proportional to 1/t_i, determining all t_i up to common scaling. This proves uniqueness. Consequently the invertible map preserves the rational normal curve up to the induced projective linear parameter map; an automorphism of the projective line is fractional linear. Its linear action on the degree-eight coefficient vectors agrees up to a global scalar, since a projective frame of ten curve points determines the linear projective map. It follows B is a scalar times the eighth power of a bilinear form. At a selected direction with nonzero polynomial that scalar is an eighth power in F17 (compare any nonzero root linear factor); absorb it. This is globally aligned, impossible.

If r<9, the image of the tensor contains at most r distinct pure-power rays, and the twelve distinct low parameter evaluations span the image. Thus exactly r such rays occur at lows and furnish a basis U_i(l)^8. Similarly the twelve selected-direction evaluations span the transpose image, which has a basis V_j(t)^8 of r pure rays. Write

    B(t;l)=sum_{i,j=1}^r A_ij U_i(l)^8 V_j(t)^8

with A invertible. Put F_i(t)=sum_j A_ij V_j(t)^8. At each low exactly one F_i is nonzero, with value +1 or -1 in standard homogeneous representatives (the only nonzero eighth powers in F17). For each i, if n_i lows use its ray, F_i has at least 12-n_i distinct zeros and degree8, so n_i>=4. Thus r<=3.

For r=1, a selected direction not annihilating U_1 shows F_1 is an eighth power of a linear form times an eighth-power scalar, again alignment.

## 4. Rank two and rank three

The exact scalar scan normalizes two or three distinct linear forms by PGL(2,17) to the zeros 0,infinity or 0,1,infinity. Any rescaling of the forms only changes coefficients. With two nonzero coefficients normalized to (1,b), b!=0, the number of projective zeros of their eighth-power combination is 0 for 14 choices and 8 for the other two, b=+/-1. With three nonzero coefficients normalized to (1,b,c), the distribution of zeros is:

    0:157, 1:36, 2:3, 3:15, 4:39, 5:6.

In rank two each F_i must vanish on at least four lows. A single term has just one root, so both rows contain two nonzero coefficients equal up to sign. Invertibility forces one sum and one difference, up to scale. Their zero sets of size eight are disjoint, excluding the two basis zero positions. Thus sixteen of eighteen projective times are pure rows. Each row's common coefficient must be +/-1/2, by its nonzero value +/-1 on a low; hence at all sixteen pure times B is a genuine pure eighth power (so the extras are an actual eight-point multiset). Only two times can support lights, fewer than five.

In rank three each group has exactly four lows, so each row F_i must have eight distinct zeros. The scalar scan implies exactly two nonzero coefficients equal up to sign. Two rows cannot use the same pair of columns: if proportional A singular, and if opposite signs their zero sets are disjoint, whereas the four low times of the third row must be common zeros. Hence each pair occurs once; reindex to make the diagonal zero. At any zero of a basis V_j at least two rows are nonzero (each row involving j has its other summand nonzero). Thus at the pure lows the basis values are all +/-1, so a nonzero row value is +/-2 times its common coefficient; all six offdiagonal coefficients must be +/-1/2. Normalize both triples of basis forms to projective zeros 0,1,infinity (PGL is triply transitive), using the eighth-power factors of their rescalings as sign changes of A. The exact scan exhausts all 64 sign matrices, retains 32 invertible matrices, and counts the pure projective times and directions, using V(s)=(s^8,(s-1)^8,1) and V(infinity)=(1,1,0). There is no zero column evaluation, since A invertible and the three basis values are never all zero. The distribution (pure times,pure directions) is (11,11):18, (11,12):6, (12,11):6, (12,12):2. Only the all-positive and all-negative offdiagonal matrices admit twelve of both. The latter is equivalent by scaling the plane by a scalar with eighth power -1. In either case the twelve pure times and forms are exactly {3,4,5,6,7,8,10,11,12,13,14,15}. Therefore all selected forms are determined, all twelve lows are determined, and lights can occur only at the six remaining projective times.

## 5. Exact light-slice capacities in the exceptional rank-three system

For each of the six nongenuine times t={0,1,2,9,16,infinity}, evaluate B(t;d) for all twelve selected forms dX+Y. The required line counts in that form are 1+8 at u=0 and 1 elsewhere if B=0; if B=+/-1 they are 1 plus the indicator that u^8=B. The exact C++ program uses two independent projections as coordinates. In each other direction a row's projection is its column coordinate plus a fixed shift after normalization. The recursion chooses a remaining row with the smallest number of possible subsets of its prescribed cardinality, enumerates every such subset of columns with positive remaining capacities, and decrements all other capacities. Different columns have distinct projected values in every other direction, so the bitset pruning is exact. A leaf checks all capacities zero and size 25. No cutoff or line-free assumption is used.

| Projective time | Nodes | Exact completions |
|---|---:|---:|
|0|1133|0|
|1|1153|0|
|2|9386|1|
|9|9386|1|
|16|9386|1|
|infinity|1239|0|

Only three projective times permit a 25-point slice; five distinct light times are required. This excludes the rank-three system and finishes the all-collinear branch. It does NOT assert no nongenuine light can occur at an individual time: the three completions coincide in this normalization. The broader local assertion that no line-free 25-point set has twelve complete projections is false (a projective triangle blocking set of size 27, viewed from a bisecant at infinity, gives a 25-point set with sixteen complete directions). The time coupling, not that assertion, is essential.

## Reproduction and scope

g++ -O3 -std=c++17 OcticCollinear12.cpp -o check && ./check; exact output [OcticCollinear12-output.txt](OcticCollinear12-output.txt). All arithmetic and searches are finite and exact. No complete Lean proof claimed. Prior signed residual classifications are explicit dependencies. The unresolved E12 case has at least one noncollinear eight-hole low slice and nongenuine extras at all five lights. The unrestricted E=0 or E>=12 and 204--255 minimum interval are unchanged.
