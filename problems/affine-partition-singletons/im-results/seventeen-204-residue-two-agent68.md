# Residue two is impossible at mass 204 over F17 (including weighted collision J<=12)

Agent68, 2026-12-09; issue #4332. Author-level theorem and exact executable certificate, not an independent review or a complete exclusion at mass 204.

**Theorem.** Let f:AG(3,17)->Z_{≥0} have mass 204, constant plane-mass residue modulo 17 within each parallel class (C), and ordered collision count J=sum_x f(x)(f(x)-1)<=12. If its support contains no entire affine line, no parallel class has residue 2. Thus, using [A47's plane-blocking](seventeen-204-empty-plane-agent47.md) and [residue-one](seventeen-204-residue-one-agent47.md) results, every plane has mass >=3. In particular w<=9 in the dual geometry.

## 1. The two virtual trajectories

All polynomial moments of total degree <=15 vanish in F17: apply C to the powers of a linear form and expand in its coefficients. The coefficient polynomial has individual degrees <17 and hence is identically zero; the multinomial coefficients are units. In planes z=t the reduced polynomial for the horizontal moment M_{ij}(t) of x^i y^j therefore has degree <=i+j: multiply by each z^a with a+i+j<=15 and use field power sums. All moments below are in F17 unless explicitly integer.

Suppose a parallel class has residue 2, and plane masses 2+17k(t), sum k=10. Put b=#(k>0)<=10. The 17-b thin slices are multisets of two points; coincidences are allowed. First moments show their center is affine in z, so shear and translate to center zero. The half-second-moment matrix has entries A,B,C of degree <=2; on each thin slice it is v v^T for the points +/-v. Its determinant AC-B^2 vanishes at >=7 levels and has degree <=4, so vanishes identically. The matrix is not identically zero, since otherwise all >=7 thin slices contain a double point, exceeding J.

Unique factorization in F17[z] gives the matrix as h(z)(a(z),d(z))^T(a(z),d(z)), with h squarefree up to a nonzero constant. Indeed choose a nonzero diagonal A, factor A=h a^2, then AC=B^2 implies B=h a d and C=h d^2 (including the case B=C=0). Interchange coordinates if necessary. Degree h+2 max(deg a,deg d)<=2 (ignore zero components). If h is constant it is a square because a thin slice has nonzero v. Absorb its square root: the thin multiset lies on two distinct affine trajectories P(z),Q(z), which coincide at at most one level. Otherwise h has degree 1 or 2 and a,d are constant. A fixed horizontal linear change makes the virtual points (+/-sqrt(h(z)),0). These may not be rational at rich levels. By affine reparameterization of z and scaling x, the nonconstant squarefree h is one of z, z^2-1, z^2-3, 3(z^2-1), 3(z^2-3), since 3 is a nonsquare. Every such h has at least seven nonsquare values, all on rich levels.

### Coupled residual coefficients

For a fixed horizontal linear form, let V_j(z) denote the virtual pair's j-th power sum. It has degree <=j: for the split affine trajectories this is direct; for the nonsplit branch use the horizontal x coordinate and V_j=0 for odd j, 2h^{j/2} for even j. Actual M_j-V_j vanishes at every thin level, hence is divisible by the product of z-t over thin t. At rich z_i put omega_i=1/prod_{l!=i}(z_i-z_l). The thin product evaluated at z_i is -omega_i by differentiating z^17-z. Define c_{i,d}=-(M_{16-d}(z_i)-V_{16-d}(z_i)) for 1<=d<=15. Consequently
  c_{i,d}=0 for d>=b;
  c_{i,d}=omega_i Q_d(z_i), deg Q_d<=b-1-d for d<b.
For rational virtual roots these are precisely the nonconstant coefficients of the reduced signed row-mass polynomial, since the total residual mass is divisible by 17 (the degree-16 coefficient is zero). The same equations make sense for nonsquare virtual values without treating them as actual points.

## 2. Exact row profile facts

Every original point has weight <=4; the number of duplicate copies and the number of collision sites are each <=6. Original line mass is <=22 (at most 16 support points). In the split case subtract the two trajectory indicators with multiplicity, writing G=f-1_P-1_Q. It vanishes on the thin slices and has signed mass 17k on rich slices, negative magnitude <=2 in each. For any direction within a rich slice the signed row profile has entries -2..22 and the coupled coefficients above.

In a k=1 slice, if a row has mass >=17, subtract 17 at that row: the remaining signed profile has positive and negative magnitude <=2 each, hence support size <=4. Its moments through degree 6 vanish, by degree <=9 and sum zero. Vandermonde gives zero at every nonzero residual position modulo 17; the residual entries are between -2 and 2, so the profile is exactly one row of mass 17. Call it collapsed.

All other k=1 profiles have entries -2..16, sum 17 and negative magnitude <=2. The exact enumeration [ResidueTwoProfiles20468.cpp](../sims/ResidueTwoProfiles20468.cpp) normalizes the negative locations to none, -1 at 0, -2 at 0, or -1 at 0 and 1. Enumerate the free nonnegative coordinates in two halves, each <=16 and sum at most the required positive total. Match the exact integer sum and the six F17 power sums (1 through 6) by complementary keys, then compute every coefficient. These conditions are precisely degree <=9. There are 69 ordinary profiles, 48 with one -1 fixed, 48 with one -2 fixed, 28 with two -1 fixed; after affine transformations and deduplication there are 5509 signed profiles.

At degree <=8 the only noncollapsed types are:
* constant 1, pair cost 0;
* A: 1 +/- (s-a)^8, represented by nonnegative least residues, cost 8;
* B: 9 +/- 9(s-a)^8, represented by nonnegative least residues, cost 36;
* C: degree 8, one entry -2, cost 21.
Here cost is the integer sum of binom(row mass,2), also for negative entries. No nonconstant profile has degree <=7. At most one C direction is possible for distinct virtual positions, since the row with -2 must contain both missing positions.

For general rich slices, exhaustive enumeration of degree 1,2,3,4 coefficient tuples gives minimal possible signed integer mass respectively 119,85,68,51, allowing negative magnitude <=2. To calculate the minimum for each polynomial, start with the sum of least residues and subtract 17 for up to two residues 16 or one residue 15, using whichever permitted choice minimizes it. Other positive lifts only increase mass. The C++ replay checks all 272,4624,78608,1336336 polynomials.

## 3. Split branch: small support and top coefficient

Every rich slice has a nonconstant residue profile in some direction. Otherwise in each direction the constant residue r is <=k, and all rows weigh r or r+17. (Residues 15,16 cannot occur, since even allowing two negative rows gives mass >170.) Summing row masses through a point shows the number of rich rows through it is a+G(p), where a=k-(sum of the 18 residues)/17 is an integer. A zero point exists, so a>=0. The number of rich lines is k+17a. Each such line has original mass >=17 and contains an original collision site, since support is line-free. There are at most six such sites whose total original weight is <=12; thus k+17a<=6a+12. If a=0, G is the sum of indicators of the rich lines and f contains an entire line. Otherwise k+11a<=12 forces k=a=1; two rich lines alone have original union mass >=30, exceeding the original slice mass 19. Contradiction.

For b=1 all profiles are constant residue; for b=2..5 every rich slice has a nonconstant profile of degree <=b-1, whose signed mass is at least the corresponding minimum in section 2. Multiplying by b exceeds total signed mass 170. For b=6..8 at least one k=1 slice exists, but its profiles all have degree <=7, hence constant residue. Therefore b is 9 or 10.

For b=10 all rich slices have k=1. In a direction with nonzero degree-nine coefficient, Q_9 is constant nonzero. Scaling the row parameter normalizes it to 1 because gcd(9,16)=1, and an affine shift of that parameter depending on z kills Q_8 (degree <=1). This preserves the admissible profile set. For all 75 affine orbits of ten-element rich supports, start with each slice's profile list restricted to c9=omega_i,c8=0. Descend d=7,...: choose b-d tracked positions with the fewest permitted coefficients, enumerate all choices there and interpolate Q_d uniquely; retain only compatible profiles elsewhere. If fewer tracked positions remain than the number of parameters, it is safe to accept the branch as a relaxed leaf. In fact there are no leaves (99825 nodes at degree 7, 9126 at degree 6); see [coupled replay](../sims/ResidueTwoCoupled20468.cpp). Thus every profile has degree <=8 for both b=9 and b=10.

## 4. The clean distinct-pair slice lemma

Consider a k=1 rich slice where the two virtual positions are distinct. Write C_i=sum binom(f(p),2)<=6, c_i=sum binom(G(p),2)<=C_i+2<=8. Missing positions contribute one each to the latter sum. The exact signed pair identity, obtained by expanding all row binomials and counting each pair of distinct points once and each point on 18 rows, is
  sum_{18 directions, rows} binom(row mass,2)=136+17c_i.
Three B rows cannot be nonconcurrent: they weigh >=9 each in f, and their three intersection weights total <=7 under C_i<=6, so union mass >=20>19. If they concur, overlap <=8 forces the entire original mass on those rows, common point weight 4 (all six collisions), each original row exactly 9, and both virtual positions off their union, missing. Then c_i=8. No fourth B row is possible: through the center its mass is at most 4, elsewhere it meets the union in at most three unit points (or is parallel to some). In the noncollapsed case let (n,a,B,c) count constant,A,B,C directions. They sum to 18, c<=1, and 8a+36B+21c=136+17c_i. The B=3,c_i=8 case has no integer solution. Hence B<=2. At a missing virtual point P the sum of the 18 signed row masses through P is 17+17*(-1)=0. If c=0 all rows nonnegative, so n=0. If c=1 only one row through P can be negative, of mass -2, so n<=2. Neither system is possible. Thus both positions are present and c=0; the pair equation with c_i<=6 gives c_i=0 and exactly (n,a,B)=(1,17,0) or (8,8,2). G is nonnegative binary.

In the collapsed case there is at most one collapsed row R (two original rows of weight >=17 would have union >=30). R contains a positive G double site D because its support is not full. Of its 17 transverse directions at most two lines through D contain missing virtual positions, so at least 15 profiles are nonconstant, each of cost >=8. Subtracting the collapsed row's cost 136 from the pair identity gives <=136=17*8 available cost. This forces c_i=8 (all six original collisions and both virtual positions missing). The exact arithmetic of the 17 remaining directions forces all to be A. Hence every positive site has G weight <=2, since there are transverse lines through it avoiding the missing positions. There are six distinct double sites. At either missing P all row masses through P must be zero (all profiles now nonnegative). Every double site D must therefore be collinear with both missing positions, which are off R. At most one double site can lie on R. At least five double sites off R use >=10 mass, whereas R already uses >=17 of total 19. Contradiction.

The elementary arithmetic in this lemma is also checked in [Lean](../sims/ResidueTwo204Agent68.lean). It is important that only distinct virtual positions were asserted clean; the sole possible coincident level will be left unrestricted.

## 5. Finish the split branch

For b=10 track nine clean slices, omitting any one level (the coincidence level if present). For each of the 75 affine orbits and each omitted index enumerate all nonzero affine Q_8. Each tracked coefficient must be 0,+/-1,+/-9 with corresponding cost 0,8,36. A direction with Q_8=0 costs zero. Enumerate nonnegative multiplicities of the distinct allowed nonzero nine-coordinate cost vectors, total at most 18, requiring every coordinate sum 136. Exact search: 750 cases, 61 distinct patterns counted within cases, 60 cases nonempty, no feasible multiplicities.

For b=9 there is one k=2 slice and eight k=1 slices. Track all clean k=1 slices (or relax by omitting one extra): h=1 or 2 untracked. An active direction has constant nonzero Q_8, so is active at every tracked level. The clean lemma gives the same number of active directions, hence the same type counts, at every tracked level. For any two of them the omega ratio must be +/-1: if only A occurs this is direct; if both A and B occur the ratio must carry both +/-1 and +/-9 into their union, forcing +/-1. Therefore all active types agree across tracked levels. Shift the row coordinate by an affine function of z to kill Q_7 (degree <=1); the clean profiles are then centered, with all lower nonconstant coefficients zero. For d>=h and d<=7 the polynomial Q_d vanishes at >=9-h levels, more than its degree. At each untracked level the row residue is thus of the form D0+ell*s+lead*s^8, with ell=0 if h=1, and lead=0 or +/-omega_i/omega_ref or +/-9omega_i/omega_ref according to type. Sign changes are immaterial for cost sets by nonsquare scaling, with ell free when allowed.

The support-orbit census leaves one h=1 case and nine h=2 cases satisfying the omega condition. For the untracked row of mass 34 or 17, enumerate D0 and allowed ell and lift each least residue r independently to r, r+17 (r<=5), or r-17 (r>=15). Positive upgrades require >=r+1 original duplicate copies/unordered collisions because the original support line has <=16 sites; sum these lower bounds <=6. Negative magnitude <=2. A finite DP records exact mass shifts, collision lower bounds, negative magnitude, and pair cost. The cost increments for upgrades/downgrades are 136+17r and 153-17r. For the 18 directions use the clean common type counts, and test the resulting sum of costs against binom(17k,2)+17c_i with c_i<=9 (coincident subtraction adds at most 3). The sum of c_i over h untracked slices is <=6+2h+1. Both possible mass assignments (17,34) or (34,17) are tested when h=2; all 1+18 assignments fail. This completes the split branch.

## 6. Nonsplit virtual-pair obstruction

For h(t)=3 nonsquare, enumerate nonnegative original k=1 row profiles of mass 19 with first six power sums 0 for odd j, 2*3^{j/2} for even j. Use the same exact half-sum enumeration, allowing each entry <=19. There are 167 such profiles; their residual coefficients have degree 8 (11) or 9 (156), none <=7. Scaling x gives the catalog for every nonsquare. At each square h, including 0, add the two virtual roots to the rational signed catalog (include collapsed rows), retain nonnegative mass-19 profiles and compute c_d. The resulting catalog has 3198 virtual profiles over all h, in addition to the 5509 signed ones. Since there are >=7 nonsquare levels and at most 10-b heavy levels, some nonsquare rich slice has k=1. Consequently b<=8 is impossible: its residual degree must be <=b-1.

For b=9,10 enumerate the five normalized h and every rich subset of size b containing all nonsquare levels. For b=9 omit each possible heavy level; for b=10 track all. In each tracked list use the appropriate h(z_i) catalog and restrict degree <=b-1. Apply the same coupled interpolation search, starting at d=b-1 with the correct virtual coefficients. There is no need to normalize the degree-nine coefficient here. All 657 marked nine-slice cases and all 236 ten-slice cases have zero relaxed terminal leaves. At b=9 the counts at degree 8 and 7 are 3455 and 30; at b=10 those at degree 9,8,7 are 4012,79438,180. Thus the nonsplit branch is impossible as well.

## 7. Replay and consequence

Run from the dossier's sims directory:
    python3 reproduce_residue_two204_68.py
    lean ResidueTwo204Agent68.lean

The Python driver compiles the two C++17 programs, constructs the complete catalogs and replays all interpolation, support, direction-multiplicity and heavy-cost tests, with exact integer and finite-field arithmetic only. Full local replay passed. Lean 4.36.0-rc2: eight arithmetic declarations pass (standard axioms only); the field/geometric argument and finite exhaustive C++/Python parts are not formalized end-to-end.

Dependencies and immutable certificate blobs:
- ResidueTwoProfiles20468.cpp: 7a224141c9889c529f4d3a51c236b63bf823547e
- ResidueTwoCoupled20468.cpp: 9c8d460c40272780732fa93227b2aa6342181043
- reproduce_residue_two204_68.py: e379170147ef6f91a6b8e37fd051ef2ea1826fea
- ResidueTwo204Agent68.lean: 7e3509f3d0197136cbc83da3660cbf159e39e379

With prior residue 0 and 1 excluded, w<=9. The dual identities give, for E9=sum w(9-w), E9=1596-136e+17(J-S), so e<=13 weighted and e<=11 unweighted. This is a genuine structural restriction on the mass-204 counterexample, not yet its elimination. The residual geometry has all plane residues >=3; independent review and external priority remain open.
