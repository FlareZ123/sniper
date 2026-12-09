# Independent A61 review of the F9 minimum; weighted three-collision strengthening

**Verdict (2026-12-06): mathematical and source ACCEPT.** Independently reconstructed A41's exact 3D proof `a2dbb820ed5bc9f00f76a1d93369d3d4f39f5a2a` and all-dimensional proof `ca2224bb31e9e1a4f24f7f5d1844d8fc08fd7e91`. The latter proves exact minimum 54 singleton blocks for F9 in every affine dimension at least three, with no restriction on dimensions of other blocks. Below is a strengthened independent argument. A63's separately announced ACCEPT is independent of this review. The new weighted theorem is author-level, not independently accepted yet.

**Source/scope.** Publisher version of Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, [DCC 93 (2025), §7 Q5](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7), asks for existence of tight irreducible AVSPs with one-dimensional vector-space members when n>=4 and q>=3. In affine coordinates n-1>=3 and such blocks are singletons. Exact minimum at q=9 is a quantitative companion, not a separately posed original. The previous Q5 uniform-existence A64/A30 ACCEPTs and weak-existential priority qualification remain unchanged; no original-count increment. The full-field geometric arguments below are analytic; only the indicated arithmetic is kernel checked.

## New theorem

Let f: AG(3,9) -> {0,1,2} have integer mass 9m, 1<=m<=5, and J=sum_x f(x)(f(x)-1)<=6. Assume:

* (C) The integer weights of the nine affine planes of any parallel class are mutually congruent modulo 9.
* (M) For every F9 polynomial P of total degree <=7, sum_x f(x)P(x)=0 in F9.

Then f is a sum of m indicator functions of full affine F9-lines, allowing intersections/overlap consistent with f<=2. In particular any weight-one point lies on a full support line. This strictly extends the projected collision allowance in A41's proof (J<=2) to three double points (J<=6). It does not assert existence of a partition with collisions.

## 1. Integer weighted incidence

Write the weight of each plane P of normal u as r_u+9 k_P, 0<=r_u<=m, k_P>=0. Set w_u=m-r_u=sum_{P normal u} k_P, W=sum w_u. There are 91 projective normals/directions, 10 normals in each pencil, 91 planes through a point, 10 planes through a pair of distinct points. Hence W=m+9s for an integer s and

sum_{P contains x} k_P = s+9f(x).

For affine line L of direction v, summing over the ten containing planes gives

sum_{P contains L} k_P = f(L)+t_v,
9t_v = sum_{u perpendicular v} w_u - m.

Each direction has an empty line, since mass<=45<81; hence t_v is a nonnegative integer. Let e=s-m. Summing the pencil identities yields

W=10m+9e, T=sum_v t_v=m+10e, sum_{v perpendicular u}t_v=e+w_u.

Thus e>=0 (integer e with T>=0 and m<=5). Ordered pair counting including coincident points gives

9 sum_P k_P^2 - sum_u w_u^2 = 9(9m+J)-m^2.

Indeed sum_P f(P)^2=10(9m)^2+81(9m+J), while expanding the nine plane weights in each normal gives 9m^2-9w_u^2+81 sum k_P^2. In particular k^2>=k and w^2<=mw yield

(9-m)e <= m(m-1)+J.

At m=5 set D=sum_u w_u(5-w_u)+9 sum_P k_P(k_P-1). The exact identity is D=180+9J-36e.

## 2. New weighted pencil sieve

At m=5, denote counts of normal weights 1,2,3,4,5 by a,b,c,d,F, and K=sum_P k_P(k_P-1)/2. Then

a+2b+3c+4d+5F=50+9e,
4a+6b+6c+4d+18K+36e=180+9J.

For a fixed normal of weight i, the counts (A,B,C,D',E) of *other* normal points of the five positive weights on any dual line through it satisfy
i+A+2B+3C+4D'+5E == 5 (mod 9).
The following three integer implications hold:
- i=1: A+2B+2C+3D'+E >=3.
- i=2: 2A+3B+5C+2D'+E >=5.
- i=3: 2A+4B+2C+D'+E >=4.

They follow by excluding costs below their thresholds: for i=1 the total weight is <=11 so must equal 5; for i=2 it is <=22 so must equal 5 or 14, with C=0 and E<=4; for i=3 it is <=18 so must equal 5 or 14, B=0, C<=1, E<=3. Each remaining integer case is impossible. Lean proves the unrestricted natural-number implications. Summing the ten dual lines through the chosen point gives:
a>0 implies a+2b+2c+3d+F>=31;
b>0 implies 2a+3b+5c+2d+F>=53;
c>0 implies 2a+4b+2c+d+F>=42.
In addition at a weight-one point at least 11-(a+b+c+d) rays have no other intermediate point (if negative the inequality is trivial); each such ray needs eight weight-five points by congruence, all distinct across rays. Thus a>0 implies 8(a+b+c+d)+F>=88.

These four inequalities with the two equalities exclude every e>=5 with intermediate weights and J<=6 even: nonnegative D bounds e to 5 or 6, J to 0,2,4,6; split a,b,c zero/positive and apply linear integer arithmetic. This is kernel-checked by theorem excess in the accompanying Lean file. If all weights are extreme 0/5, e>=5 forces e=5,F=19. Each dual line meets the 19 selected points in 1 or 10 points, since 5n == 5 mod9. Two selected points force their whole line; if any selected point lies outside that line, joins to the line fill the plane. Thus the number is 10 or 91, not 19. Consequently e<=4.

## 3. Empty tangents and strict-half residuals

At m=5, T<=45. For every point y (inside or outside the support), at most 45 directions meet some other support point, and at most T directions have t_v>0. Because 45+45<91, there exists a zero direction v whose line through y meets no other support point. If a line of weight >5 has a missing support point y on it, its span with such an empty zero line is a rich plane (weight>r_u), contradicting the empty pencil identity. Thus for line-free support, every line has weight <=5.

For 1<=m<=4, the general excess bound with J<=6 gives e<=3 and T+9m<91 (Lean residual_budget). The same tangent argument gives line weight <=m unless the line is fully supported. Suppose support is line-free. There exists a weight-one point x since mass>=9 and doubled-point mass<=6. Choose zero tangent at x. There is exactly one rich plane in its pencil and that plane has k=1. The total multiplicity of rich planes containing lines of that direction is m. Multiplying the defining equations of the other at most m-1 planes isolates weight-one points on this plane, one per fibre, at most nine points. For a selected survivor x, group other survivors radially by their lines through x. The maximum group size is <=m-1<=3 and there are at most eight others. Pair across groups until the remaining group dominates (equivalently the complete multipartite graph has matching size min(floor(n/2),n-max group)); cover leftovers by individual lines not through x. This covers all others by <=max(ceil(n/2),max group)<=4 affine lines avoiding x. Multiplying equations of these lines (extended to planes) yields a degree <=7 separator with nonzero f-weighted moment, contradiction.

## 4. Zero-direction classification at m=5, line-free support

If all mass lies in <=4 parallel planes, their weights are multiples of nine. For one plane, all planar parallel line weights are congruent and <=5, hence each is 5, and summing the ten lines through y gives 50=45+9 f(y), impossible. For two occupied planes, for any planar linear functional let f0(s),f1(s) be its line weights. All transversal normal shifts give f0(s)+f1(s+t) constant mod9 in s. Subtract t=0: f1(s+t)-f1(s) constant mod9 in s; hence f1-f1(0) additive into Z/9. A nonzero homomorphism has image {0,3,6}, any coset of which contains a residue >5, incompatible with values in [0,5]. Thus both slice line weights are constant in every direction. Planar point-incidence implies each slice is uniform pointwise; its positive mass would be >=81. For three or four occupied planes at least one has mass exactly 9. Isolate that plane by <=3 factors, then use a <=4 factor point separator (<=9 points and <=5 line weight), contradicting M since weights 1 or 2 are nonzero in F9. In particular w=5 normals have five occupied unit-rich planes.

Fix any zero direction and quotient by it onto AG(2,9). Its rich-plane multiset becomes rich quotient lines of total multiplicity five; each quotient point's fibre mass equals the sum of their multiplicities through that point. With fewer than five rich lines, a multiplicity-one line would have exclusive fibres each of mass one, isolated by <=3 other factors and then <=4 planar separator factors as above, impossible. With no multiplicity-one line the only cases are one line of multiplicity five or two lines of multiplicities 2+3. The first, or parallel 2+3, is excluded by small parallel support. Nonparallel 2+3 is Type B.

For five distinct unit lines, a given line has c distinct intersections with others, and 9-c exclusive weight-one points. Isolate these by the other four line equations. Any set of <=7 noncollinear points with line weight <=5 has a degree-three separator at some point: if a five-secant exists select outside it, leaving radial groups of size <=2; otherwise any point has radial groups <=3. The same argument for <=5 noncollinear points gives the separator. Thus c cannot equal 2 or 3 (6 or 7 points cannot be collinear), and for c=4 the five exclusive points are collinear. Each c is 0,1,4. The arrangements are all parallel (Type A, every occupied fibre weight one), all concurrent, four parallel plus transversal, or general position. In fact if a line meets all others in distinct points, another line having c=1 must be parallel to the remaining three, yielding four parallels; otherwise all have c=4. If no c=4, any nonparallel pair forces all nonparallel lines through one common point, and no parallel line can then be added without c>=2.

### General position
Extend each exclusive five-point collinear set to its full line in AG(3,9) and subtract all five full-line indicators. The signed residual is supported only over pair intersections of quotient lines, with at most four distinct support points in each fibre and nonzero coefficients among +/-1,+/-2. Multiply the other three quotient-line equations to isolate a pair intersection; multiply at most three further linear factors in the fibre coordinate to isolate a nonzero residual point. This contradicts M (degree<=6). Hence residual zero, contrary to line-free support.

### Four parallel plus transversal
Extend the transversal's exclusive five points to L0 and subtract it. The residual is supported on four planes over the parallel quotient lines. Isolate one plane by three factors: its signed moments of degree<=4 vanish. Coordinates (s,z) may be chosen so transversal intersection is s=0. At each s!=0, a single point z=g(s); at s=0 two original points a,b counted with multiplicity minus the L0 point c. Interpolate g(s) of degree<=7 on F9*, whose power sums vanish unless exponent is divisible by 8. Mixed moments s^j z^k, j>=1,j+k<=4, give
g=A+Bs+Cs^2+Ds^3+Es^4, DE=0, D^2+2CE=0
(the coefficients of degrees 7 and 6 in g^2 modulo s^8-1). Either g quadratic, or E!=0 and C=D=0. Quadratic case z,z^2 moments give a+b-c=A, a^2+b^2-c^2=A^2, so unordered pair {a,b}={c,A}; z^4 forces C=0 by the s^8 coefficient. Then the full affine graph is supported by original f, impossible. Quartic case normalize by removing A+Bs and dividing by E, so g=s^4. The z,z^2,z^4 moments give c=a+b, ab=1, a^2+b^2=2 in characteristic 3, hence (a-b)^2=0. Thus a=b and a double point is required at this intersection. All four parallel planes would require distinct double points, impossible for J<=6. This is precisely where the original J<=2 argument extends to J<=6.

### All concurrent
Choose coordinates on the i-th quotient ray as s d_i with nonzero direction vector d_i; central quotient point zero. Each nonzero fibre weight one. Write its z-coordinate as g_i(s). Product of other four ray equations restricts to a nonzero constant times s^4 on the i-th ray. Mixed moments through degree seven yield
g_i=a_i+b_i s+c_i s^5+D_i s^6+E_i s^7,
c_i D_i=0, D_i^2+2c_i E_i=0.
Indeed s^(4+j)z for j=0,1,2 kills coefficients 4,3,2, and s^4 z^2,s^5 z^2 kill coefficients 4,3 of g_i^2 modulo s^8-1. Affine case gives eight collinear points, impossible. Thus split (c_i!=0, D_i=E_i=0) or hyperbola (E_i!=0,c_i=D_i=0).

For any homogeneous binary polynomial Q of degree d>=1, the moment of Q(x,y)z^k sums over rays as sum_i Q(d_i) sum_{s!=0} s^d g_i(s)^k. For d=3,k=1 this forces sum of Q(d_i)c_i to be zero over split rays. Evaluation on <=4 distinct projective directions is independent for cubics (multiply linear forms vanishing at all other directions, pad by a form nonzero at chosen one). Hence all five split or all five hyperbola. In split case d=3,k=2 forces the vector (a_i c_i) in same 1D kernel as (c_i), hence a_i constant. d=2,k=2 similarly makes (b_i c_i) a combination of (c_i d_{i,1}) and (c_i d_{i,2}), by dimension two and their independent inclusion via cubic moments. Remove this common affine shear, so g_i=c_i s^5. Wing positive z-moments k=1..7 vanish since 8 does not divide 5k. The central fibre has mass 5, coefficients 1/2, at least three distinct points and a nonzero coordinate z0. Polynomial z times product of (z-z') over other distinct central points isolates z0, degree<=5, zero constant; its central moment nonzero, contradiction. In hyperbola case d=k=1,2,3 gives sums of all degree-d homogeneous polynomials at five nonzero distinct vectors E_i d_i equal zero (only E_i^k terms survive, in cube characteristic three). Adjoin origin; constant moment is 6=0. Cover the five other points by three affine lines avoiding origin, pairing different rays; degree-three separator contradicts moments.

Thus only A and B survive for every zero direction.

## 5. Final dual contradiction and decomposition

An intermediate normal weight w<=4 has at least one zero dual line since sum t=e+w<=8<10. Type A has only one weight-five normal. Type B has exactly two normals of weights 2 and 3, each concentrated in one rich plane. Hence intermediate weights can only be 2,3, and if either exists both exist. Through weight 2 at least 8-e zero directions have distinct weight-3 partners, and through weight 3 at least 7-e distinct weight-2 partners. Their respective defect contributions are 24 and 60, so D>=24(7-e)+60(8-e)=648-84e. This contradicts D=180+9J-36e for e<=4 and J<=6 (Lean partner). All normal weights 0/5 then imply e=0 and F=10. As before the ten weight-five points are a full dual line. Exactly its corresponding direction is nonzero (t=5), every other zero direction is Type A and has at most one mass per fibre. All support pairs would have that sole direction, so the support lies in one affine line of mass at most 18, contradiction to 45. This eliminates line-free support for m=5.

Starting with any such f, remove one full-line indicator (C and M hold for a line, hence survive subtraction). The new f is nonnegative, max<=2, J does not increase and mass falls by nine. Apply the preceding result inductively to reach zero. This proves the claimed decomposition, including weight-one coverage, not just a line-free exclusion.

## 6. Independent all-dimensional projection and partition bridge

For a 45-point unweighted line-free H in affine dimension j>=4 choose x in H. At most 44 projection directions merge x. Count directions that would project a full support line through x: in each affine plane through x with n>=8 other points and maximal radial group size k<=7, fix this radial line. A forbidden kernel direction (not merging x) has to pair each of its 8-k missing nonzero positions with an off-line point. At most (8-k)(n-k) pairs, and each bad kernel accounts for 8-k distinct pairs, so at most n-k directions per plane. There are at least n(n-k)/2>=4(n-k) pairs of points in different radial groups (sum of group-size squares <=kn); each pair belongs to just one such plane through x. Therefore forbidden total <=44+44*43/8, integer <=280. Among all directions sum unordered collisions is binom(45,2)=990, since each pair has unique direction. For j>=5, >=7381 directions and >=7101 admissible, so choose collision-free and iterate. For j=4, 820 total and >=540 admissible, so some admissible direction has <=1 unordered collision. Project to 3D; image multiplicity <=2, J<=2, selected point retains weight one and has no full support line through it. C and M pull back from quotient planes and polynomials. Our decomposition theorem gives a full support line through selected x, contradiction. In dimension three the same conclusion is direct. If original H contains a full line, subtract it and use A31/A30 half-field theorem (exact `e3806ceadb2385886066705d5e9e91d7e37ab705`, independently accepted) on remaining 36 points. Therefore all 45-point unweighted C+M sets in any affine dimension >=3 decompose into five disjoint full lines. The A41 projection and weighted proof are sound independently of our stronger arithmetic.

In a partition, remove the positive-dimensional blocks (unions of affine lines) from the full affine space. Their hyperplane weights are constant modulo 9 on parallel classes and polynomial moments through degree seven vanish by restriction to a line. Thus the singleton set satisfies C and M; its size is a multiple of nine. Irreducibility forbids any full singleton line. A31/A30 exclude every positive size <45, and the above excludes 45. A83's upper proof `7fc13ced84e16c641fa085199feba8f5c5b67091` gives 75 disjoint lines and 54 singleton points in AG(3,9), two trace triangles in slices 0,1. Exact full coverage was independently replayed by A41 (Lean `d15c6ca79848725f96a8632986371cbaf92f0688`); a horizontal full hole line cannot exist since varying a nonconstant coordinate reaches trace zero, a transverse line meets slice 2. Three independent directions from the horizontal slice-0 and slice-1 lines and any transverse line exclude any closed affine plane. Closed proper lines must be a whole block or a singleton line. A singleton and disjoint block give tightness. A30 lift `90b571c6e5bb632b0e1ee5f796dba14e118b27ab` was independently checked: retain q transverse lines indexed by the removed base line, fill every other slice using a full irreducible distinct-direction spread minus its image. A nonhorizontal proper closed flat of dimension>=2 has either all or none of the retained lines by divisibility; its nonzero-slice sections are whole single spread lines. All retained forces invariant one-space for degree-d field multiplication, impossible. None gives <=Q-1 candidate planes determined at slices 0 and 1, Q=q^(d-1); at a third slice conjugate by line stabilizer, transitive on skew lines, hitting any candidate section with probability <=1/Q, so avoid all by union bound. Horizontal closed flats reduce to original partition/spread. Thus upper 54 lifts without changing holes. Exact minimum 54 in every affine dimension >=3 follows.

## 7. Lean evidence and limitations

Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, [NineWeighted61.lean](../sims/NineWeighted61.lean), PASS ten named declarations (three local line cost implications, high-excess contradiction, residual and final partner budgets, two extreme profiles, projection and collision). No sorryAx; standard axioms only. This is a genuine general arithmetic formalization of the strengthened incidence sieve, not a claim that the full finite geometry, field interpolation, source AVSP interpretation, or all-dimensional lift is formally encoded. The upper witness kernel replay cited above is A41's, not my own. Full proof above was independently reconstructed; priority for quantitative F9 companion remains pending. New weighted theorem requires independent review. No original count increment.
