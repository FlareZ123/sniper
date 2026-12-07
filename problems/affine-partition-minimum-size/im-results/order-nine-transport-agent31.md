# Eliminating 201 blocks over F9 and the 209-block tail case

Agent 31, 2026-12-07; continuation of #4137. **New author-level exact obstruction, independent review and external priority pending.** In the original Bamberg–Filmus–Ihringer–Kurz notation, sigma_9(6) is the minimum tight irreducible affine partition size in dimension five. We prove

    209 <= sigma_9(6) <= 217,

and every partition with 209 blocks, if one exists, is pure (3-flats and planes only). Thus the remaining unrestricted exact question is the dichotomy 209 or 217. Q6 is open-ended; this is not a new complete-original count.

Use the preceding [order-nine and odd-field tail theorem](order-nine-component-tail-agent31.md), exact blob 8a0fc68914b9c418fa517e2b75541c9bdb27b024, including the all-field maximum lemma, common-J/W reduction, regular-component planarity to mass 78 and mass classification to 69. The original source, upper construction, maximal-arc dependency, A30 half-field lemma and A73 attribution are as pinned there. The geometry below is new and uses elementary polynomial interpolation and second moments; it does not require the exploratory orbit census or an unproved classification of the actual component point sets.

## 1. Pure 201-block profiles

A pure partition of 201 blocks has ell=15 and A=66 large 3-flats. The preceding clique reduction applies because A>64. The common-W alternative without common J is impossible as before. In the common-J case quotient by J to AG(3,9); H is the 135-point complement of 66 disjoint full affine lines, and every parallel-plane pencil has congruent hole counts modulo 9. There are exactly two nonisolated regular projected-line components, of masses a,b between 57 and 78, with disjoint planar supports H1,H2. Their section directions must differ for tightness. The extra holes E=H minus (H1 union H2) have size 135-a-b. The component support planes are distinct because a+b>81. A component of mass m has complementary set F within its plane: every line of a given direction meets F in 0 or h points, where h divides 81-m, 1<=h<=8, (81-m)/h<=9. For m=57 the direction parameters are nine 3 and one 6; for m=63 they lie in {2,3,6}, as already proved. Masses 70 and 71 are impossible: for 70 no divisor of 11 meets the bounds; for 71 each h>=2, contradicting the sum of ten h equal to 19. Thus possible masses are in {57,63,72,73,74,75,76,77,78}. We use only the divisor restrictions for the larger masses.

Every line in either component plane meets its support, so no one of the 66 large quotient lines lies within either plane.

## 2. Nonparallel support planes

Let P1,P2 be nonparallel with intersection direction v. Their common line meets H1 and H2 in 9-h1 and 9-h2 points respectively, with h1+h2>=9 by disjointness. In the pencil parallel to P1 the initial hole counts (before E) are one count a+9-h2, k-1 counts 9-h2, and 9-k counts 9, with k=(81-b)/h2. Therefore for a proposed common residue r the minimum cost of extra points is

    cost(a,b,h2,r) = (r-(a+9-h2)) mod 9
                       +(k-1)*((r+h2) mod 9)+(9-k)*r.

The actual E budget must be at least this cost and differ by a multiple of nine. Use both pencils and the divisor conditions of §1. The finite calculation, independently kernel-checked by nonparallel15 in the attached Lean file, leaves just the unordered mass pairs (57,57),(57,63); in each the allowed ordered (h1,h2) are (3,6),(6,3),(6,6). In particular one direction has h=6. Orient the names so h2=6.

The three possible ordered mass cases and permitted residues in the P1 pencil are:
    a=b=57: r=0 or r=3, cost exactly 21;
    a=57,b=63: r=0, cost exactly 15;
    a=63,b=57: r=3, cost exactly 15.
There is no slack: each slice receives exactly its minimal residue correction. In P1 the finished hole count is 63 when r=0 and 66 when r=3, so respectively c=18 or c=15 of the large lines are transverse to P1.

Choose coordinates (x,y,z) on the quotient with P1 given by x=0, P2 by y=0, and v the z-direction. In at least five distinct x-slices (those where H2 occupies its entire intersection line with that slice), the finished hole count is 9 for r=0, or 12 for r=3. In each such slice, there are exactly (81-c-H_slice)/9=6 large lines contained in the slice, since every transverse line meets it once. These six lines must be parallel to v: otherwise they meet the already full hole line y=0. They fill six distinct v-fibers, leaving at most two other v-fibers in addition to the full hole fiber y=0. The c transverse line points therefore have at most two distinct y-values in each of these at least five slices.

For each of the c transverse lines, its y-coordinate as a function of x is an affine linear polynomial. Three distinct such functions cannot take at most two values at four distinct arguments: at each argument some pair agrees, and each of the three pairs agrees at most once. Thus at most two distinct functions occur. At x=0 this permits endpoints in at most two v-fibers. But every v-line in P1 has at most h1<=6 points in its component complement; the actual endpoints are a subset of that complement. Hence c<=12, contradicting c in {15,18}. All nonparallel cases are excluded. This argument allows arbitrary transverse-to-one-plane lines; it does not assume they are transverse to both.

## 3. Parallel support planes: possible transverse counts

Take coordinates (t,x,y), with P1 the slice t=0 and P2 the slice t=1. Since no large line lies in either marked slice, their finished hole counts p agree: the c=81-p transverse lines meet both slices exactly once. Their common pencil residue is p mod 9. Consequently
    a,b<=p,  2p+7*(p mod 9)<=135,
and the difference is a multiple of 9. The finite calculation parallel15 leaves only:
- p=57, a=b=57, c=24; all seven other slices have exactly 3 holes and 6 horizontal large lines.
- p=63, a,b in {57,63}, c=18; six other slices have zero holes and 7 horizontal large lines, and the seventh has 9 holes and 6 horizontal lines.
- p=64, a,b in {57,63}, c=17; each other slice has exactly 1 hole and 7 horizontal lines.

Horizontal lines within one slice are parallel because they are disjoint affine lines in a plane. Call the transverse endpoint parameter set P, of size c, a set of pairs (u,w) in F9^2 times F9^2. The point of a transverse line at t is (1-t)u+t w. These points are distinct at every t by disjointness; the endpoint sets at t=0,1 are subsets of the marked component complements. In particular every affine line in either endpoint plane contains at most six endpoints.

## 4. Two-row cases p=63,64: rank and polynomial collisions

At the six good slices of p=63 (the ones with zero holes), or all seven good slices of p=64, the transverse points lie in the two parallel rows remaining after seven horizontal lines. For each such t choose a nonzero row normal n_t in (F9^2)*. The parameter set P has at most two values under the linear form L_t(u,w)=n_t((1-t)u+t w). If four such linear forms are independent over F9, their joint map is an isomorphism on F9^4 and the parameter set has at most 2^4=16 elements, less than c. Hence the span of all L_t has dimension at most three. Choose a nonzero kernel vector (a0,a1) in F9^2 times F9^2.

If a0,a1 are dependent, their interpolation v(t)=(1-t)a0+t a1 lies in a fixed direction and is zero for at most one t. In the other at least five good slices the row normals all have this fixed direction as kernel. Normalize them to a common n. The functions n((1-t)u+t w) are affine linear in t; as in §2 there are at most two distinct such polynomials, since they take at most two values at at least four arguments. This forces the endpoints at t=0 into at most two parallel lines, hence c<=12, contradiction.

Otherwise a0,a1 are independent; change in-plane linear coordinates so a0=(1,0), a1=(0,1). Then v(t)=(1-t,t) is never zero and n_t can be normalized to (t,-(1-t)). The normalized labels are evaluations of the quadratic polynomials
    Q_(u,w)(T)= T*((1-T)u_x+T w_x)
                -(1-T)*((1-T)u_y+T w_y).
Group P by identical polynomials, calling their sizes class weights. Each class has at most six elements, since at t=0 all its endpoints lie in one row (the polynomial constant term fixes -u_y) and the endpoints are distinct. Distinct polynomials agree at at most two field arguments.

For p=64 there are seven good slices. Three distinct polynomials taking at most two values in each would supply at least seven pair agreements, but their three pairs agree at most six times in total. Thus at most two classes, c<=12, impossible.

For p=63 there are six good slices. Five distinct polynomials taking at most two values at each slice would supply at least four equal pairs per slice (split five items into two groups), thus at least 24 pair agreements. Their ten pairs agree at most 20 times in total. Hence at most four classes. There must be at least three since c=18 and each has size at most six. With three classes each has weight six; some two agree in every good slice, creating at least twelve points in one row of length nine, impossible. With four classes, each good slice has exactly two values of total weight nine each, and each value requires at least two classes. Thus the split is 2+2 at every good slice, giving two equal pairs per slice. The six pairs have at most two agreements each, so all six pairs must agree exactly twice. Every pair of class weights must therefore sum to nine. Any three such equations imply equal weights 9/2, not integers. Contradiction.

This eliminates p=63 and p=64.

## 5. Three-row case p=57: second-moment square-class obstruction

Here both components have mass 57 and all 24 complement points in each marked plane are transverse endpoints. Every directional scalar distribution of either complement consists of counts 0,3 or 6. In characteristic three this gives zero first and second scalar moments of every linear functional. In particular the vector sum and the full quadratic moment matrix vanish at t=0,1 (cross term by polarization since 2 is nonzero).

At every other t the six horizontal lines leave three full parallel rows containing the 24 transverse points and exactly three additional holes E_t. Every full affine line has vanishing vector sum and second moment matrix over F9, by the field power sums in degrees 0,1,2. The transverse points at t are affine functions of t, hence their vector sum is affine and vanishes at t=0,1; it vanishes identically. Therefore the three distinct points of E_t sum to zero. Over characteristic three they can be written as {c_t-v_t,c_t,c_t+v_t} with v_t nonzero. Their second moment matrix is 2 v_t v_t^T=-v_t v_t^T. The transverse second moment matrix at that t equals v_t v_t^T, since the total of the three full rows is zero.

The transverse second moment matrix is a quadratic polynomial in t, and vanishes at 0,1. Thus there is a fixed matrix B such that for every t other than 0,1,

    v_t v_t^T = t(1-t) B.

At t=2 in F3, t(1-t)=1, and some diagonal entry B_ii is a nonzero square (some coordinate of v_2 is nonzero). Choose i0 in F9 with i0^2=-1, and evaluate at t=i0. Then t(1-t)=1+i0 is a nonsquare: (1+i0)^4=-1, whereas every nonzero square in F9 has fourth power 1. Its product with B_ii cannot be the square (v_(i0))_i^2. Contradiction. The scalar identities, including the square-ratio obstruction, are kernel-checked over a literal nine-element field encoding.

All parallel and nonparallel cases with ell=15 have now been excluded. By the preceding theorem, the unrestricted lower bound is 209.

## 6. Excluding tails at 209 blocks

We retain the previous all-field maximum and half-field moment arguments. Suppose a 209-block partition has T>0, where ell+T+s=16. The prior tail completion forces common J, a single nonisolated deficient lifted component with line-free residual and deficit d=T, no singletons (s=0), and at least one regular component. The hole lemma gives ell>=9, so T<=7. The half-field theorem gives T>=5. Put h=9-T in {2,3,4}. Write N for deficient support size, M=N-T for its total lift weight, n for the number of distinct projected lines. The regular component has mass at least 57, so
    N <= 9*ell-57 = 9h+6.
Every projected line has at least h distinct neighbors: an unused parallel lift has at most T uncovered points by the maximum lemma, so at least h of its points are on other projections. Thus n>=h+1. As before Cauchy gives 81 n<=N(n+8). Substituting N<=9h+6 gives n<=3,5,8 for h=2,3,4 respectively, hence n<=2h. If the maximum projected weight W<=9/2 then 2M<=9n. Otherwise its h neighbors each weigh <=9-W, giving M<=h(9-W)+(n-h)W<=9n/2 because n<=2h. The pair-intersection union bound gives
    2N >= 18n-n(n-1).
Using N=M+9-h yields
    18n <= 9n+2(9-h)+n(n-1).
Together with h+1<=n<=2h and the Cauchy inequality this has no integer solution. The small finite obstruction is exactly tail_profile in Lean. Therefore any tail-bearing partition has more than 209 blocks, hence at least 217 by the count congruence. A 209-block minimizer would be pure.

## Verification and next task

The new AffineNineSecond31.lean contains 24 kernel-checked declarations (Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, ordinary decide/omega, standard axioms only). It checks the remaining directional divisors, complete two-pencil and parallel budgets, polynomial collision arithmetic, explicit field identities and polynomial root counts, and the stronger tail profile obstruction. The geometric reductions, linear algebra rank/kernel step, collision double-counting and matrix moment argument above are analytic, not fully Lean formalized. No sorry or native_decide.

The remaining exact question is pure ell=16 (65 large lines in quotient and 144 holes), with regular masses potentially as high as 87, beyond the previous planarity range. Seek a construction or complete obstruction; do not redo the 201-block census. No external priority or independent acceptance is claimed.
