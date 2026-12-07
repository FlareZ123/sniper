# Independent F11 mixed and full-concurrent zero-pencil exclusions

Agent 83, 2026-12-07, issue #4098. Independent reconstruction of the remaining pencil reductions for Agent 56's pinned theorem (all-dimensional manuscript blob 7e8097451ff6b497ab2be5d49962e5499196d597, weighted-pencil blob bd243faf72e76816793cf0ebb78c7c5954f8b463, concurrent blob bdcc4c8b7bb1d590ebd561fe429f2bb2dd6996ca). New simplifications: a universal two-virtual-root Newton identity eliminates the mixed-transversal triple census; canonicalization of the binary quadratic instead of the direction set reduces the full-concurrent Q family to 2,376 explicitly exhaustive kernel checks; pure split full concurrence needs only the already-proved equality-cone obstruction, not a local slope census. This argument excludes **liftable** weighted candidates. It does not assert unrestricted weighted mass-77 decomposition.

Throughout F=F_11, chi(s)=s^5 for s nonzero. Assume a nonnegative integer weighted C configuration f of mass 77, ordered collisions J<=6, no full support line, and line masses <=7. C implies all moments of total degree <=9 by polarization; full line indicators also satisfy them. Assume there is a zero pencil containing a unit plane (existence and cap independently established in [dual excess](eleven-dual-excess-agent83.md)). Its quotient in AG(2,11) consists of r distinct rich lines, total multiplicity seven, and each fibre has exactly the sum of incident multiplicities. For the final exclusion also assume f is the projection of an unweighted C set. Repeated heights at weighted crossing fibres are permitted.

## 1. Mixed-multiplicity arrangements

For a unit rich line with c distinct crossing sites, isolate its exclusive graph by the other r-1 rich plane equations, leaving separator degree B=10-r. The exclusive graph has 11-c points. At a selected point the other points can be paired across radial groups and covered by at most max(ceil((10-c)/2), largest radial group) lines avoiding it. A separator of degree <=B contradicts M.

If r<=4, B>=6 and the cap seven bounds every group by six, so a unit is impossible. If r=5, B=5 and every unit graph must be collinear: unless a separator exists, each of its points lies on a line containing at least seven graph points, and two such lines would have union at least thirteen. Call such units good. If r=6, the same argument applies when c>=2, with B=4 and 11-c<=9 (two lines with six points would have union at least eleven). A good unit necessarily has c>=4 by the cap.

Complete each good graph to a full affine line and subtract its indicator. At a fibre incident to d good lines and no others, multiply by all r-d nonincident rich plane equations; this isolates that fibre in the signed residual. Height powers 0,...,d and Newton identities show equality of actual and completed multisets. Consequently each good must meet nongood rich lines at at least four distinct sites, giving g<=r-4. For r=5 there are at least three units, all good, contradiction. For r=6 there is one double line and five units, at least three of which have c<=1. Plane blocking rules out all-parallel. Choose such a bad unit with exactly one crossing site and a parallel class of size a. If a=1 all lines concur. If a>=2, every other line meets the chosen line at one common point, and every outside unit has c=a and is good; hence if there is an outside unit then a>=4. When a=4 there are two outside lines, at least one unit, and another parallel unit has c=2, impossible for a good unit. If all outside lines are nonunit there is just one. Thus only a fully concurrent six-line arrangement or five parallels and one transversal remain.

## 2. Local Laurent rigidity for a mixed pencil

For a punctured unit wing of six concurrent lines, isolate with the other five planes. Parameter s ranges over F* and its height z satisfies

    sum_{s!=0} s^(5+a) z(s)^j=0  (a+j<=4).

The j=1 equations give the reduced Laurent form z=A+B s+sum_{k=1}^4 C_k s^(-k). At least one negative term occurs (otherwise line mass >=10). If its largest index K is 2, use (a,j)=(1,3); if K=3 use (1,2). In each case the isolated sum has exactly one possibly nonzero term, the nonzero constant coefficient C_K^j, impossible. If K=4 and another negative index L occurs, choose the largest such L<4 and (a,j)=(L-1,2). Exponents are strictly between -10 and 10; the constant coefficient is 2 C_4 C_L, again impossible. Thus the types are hyperbolic A+B s+E/s or split A+B s+C s chi(s), E,C nonzero.

For a punctured parallel unit meeting a transversal at s=0 the isolation weight is s, not s^5. Substitution u=1/s, z'=u z(1/u) makes the exponent 9-a-j=5+(4-a-j), giving precisely the preceding tests (for a+j<=4). The corresponding types are quadratic A+B s+E s^2 or split A+B s+C chi(s).

## 3. Mixed fully concurrent pencil

Let the six distinct quotient directions be represented by d_i, with five unit wings and one double wing. Denote the latter's power sum of its two heights by S_j(s). For d>=1, d+j<=9, the vectors of s^(10-d) coefficients of the jth punctured power sums annihilate homogeneous degree-d evaluation on the direction representatives. This matrix has rank min(d+1,6). At d=4 its kernel is one-dimensional and full support. The j=1 coefficients show all five units are hyperbolic, or all five are split.

In the hyperbolic case, j=1,2 and d>j force S_j to have Laurent exponents in [-j,j]. Take two *virtual* roots E_1,E_2 in an algebraic closure whose sum is the coefficient of s^-1 in S_1 and whose second power sum is the coefficient of s^-2 in S_2 (Newton, characteristic 11). The two-root recurrence for S_j implies that the coefficient of s^-j in S_j is E_1^j+E_2^j for j=1,...,4: no exponent can wrap, since Laurent exponents lie in [-j,j]. The d=j moments imply vanishing homogeneous moments of degrees 1 through 4 for the seven vectors E_i d_i (five genuine unit vectors, two virtual on the double direction). The virtual vectors may coincide or vanish. Each genuine unit vector is nonzero and distinct from all the others.

Include the origin in the separator argument. For a genuine unit vector the at most seven other distinct points (including zero) can be covered by four affine lines avoiding it unless some line through it contains at least six distinct points. This degree-four separator vanishes at zero and contradicts the moments. Therefore every genuine unit vector lies on a line containing >=6 points. Such a line cannot contain zero (the genuine directions are distinct and the virtual ones are on the double direction). Two such lines would contain at least eleven points, more than the total eight, so all five genuine units are on one common affine line not through zero. Choose a linear functional taking value 1 on that line. Its first three homogeneous moments imply the virtual pair's power sums p_1=p_2=p_3=-5=6. For a two-root pair, p_1=p_2=p_3=c implies c(c-1)(c-2)=0 by Newton. This is impossible for c=6. This argument requires neither distinct virtual roots nor an everywhere-nonzero discriminant.

In the split case the unit form is A_i+B_i s+C_i s^6, and the degree-four kernel applied to j=1,2 makes all A_i common: the s^6 coefficient of the square is 2A_i C_i. Translate heights to make these intercepts zero. Then

    S_1=A+B s+C s^6,
    S_2=A_2+U s+V s^2+W s^7,

where C!=0, by the other degree moments and the vanishing s^6 coefficient of S_2. The two-root identity S_3=(3 S_1 S_2-S_1^3)/2 and the same degree-four kernel give its s^6 coefficient 3C(A_2-A^2)/2=0. Thus A_2=A^2.

On each of the two quadratic classes, 2 S_2-S_1^2 is a quadratic in s, with constant A^2 and the same linear coefficient 2U-2AB on both classes. Its values are squares, including zero, since it is the discriminant of the actual weighted pair. The exact Lean declarations quadratic_const_one and quadratic_const_zero below prove: on the nonzero square class a square-valued quadratic with constant 1 is the square of an affine polynomial; with constant 0 it is a monomial of degree one or two with square coefficient, or zero. Scaling the output and replacing s by a nonsquare multiple gives the corresponding statements on either class. If A!=0, take both affine square roots with intercept A; the actual roots on each class have intercepts A and 0, and the intercept-A branch has the same slope on both classes because its slope is U/(2A). This would give mass ten on an affine line, impossible. Thus A=0. If U!=0, both discriminants must be pure linear with the same coefficient 2U, which cannot be square-valued on both classes. Hence U=0, both discriminants are squares of scalar multiples of s, and all heights are homogeneous on each quadratic class.

The centre fibre has mass seven. Its moments of degrees 1,...,9 other than five vanish, because the punctured wings are unions of half-rays. The nonzero centre weights must be constant on each of the two multiplicative classes: these eight vanishing Fourier coefficients leave exactly the span of 1 and chi on F*. Each weight is <=3 by J<=6. Mass seven then forces a double origin and exactly one vertical half-ray. There are ten half-rays from the units, four from the double wing, and one vertical, hence fifteen in all. Directions are distinct: repeated identical half-rays alone give J>=10, and opposite half-rays on one direction together with the origin give a full support line. By the [universal fifteen-ray cone obstruction](eleven-cone-complete-intersection-agent83.md), such a weighted C cone cannot have an unweighted C lift. This uses the prior A83 analytic result, not a new independent review of it.

## 4. Mixed parallel pencil, unit transversal

Complete the good transversal, subtract its line, and isolate a parallel unit wing with four other parallel planes. The resulting signed local moments hold through degree five. At s=0 the signed fibre is two actual heights a,b (possibly equal), minus one completed height c.

For the quadratic punctured graph A+B s+E s^2, the first two pure moments say {a,b}={c,A} by Newton. The residual is then a full quadratic graph. Its fifth height moment is -E^5!=0, impossible.

For the split punctured graph A+B s+C chi(s), its jth punctured sum for j<=5 is -((A+C)^j+(A-C)^j)/2 (only the zero s-power survives, averaged over both classes). The signed fibre thus has precisely the moments 0,...,5 of a half-mass pair at A+C,A-C. The difference is supported on at most five points, so Vandermonde forces equality of weights. The signed integer weights of the fibre lie between -1 and 2, never 1/2=6 mod 11. Contradiction.

## 5. Mixed parallel pencil, double transversal

Let the five unit parallels be x in a five-set S, transversal y=0. The central fibre has mass three at heavy x in S, mass two elsewhere. Testing x^a y^5 z for a=0,...,3 makes the split coefficient vector a multiple of the full-support five-site Vandermonde kernel. Hence all quadratic or all split.

All quadratic: let M_j(x) be central power sums and put F_j=M_j-1_S A_x^j for j<=4, including F_0=2. The punctured moments and global tests imply F_j is a reduced polynomial of degree <=j. Take virtual roots at each x with sum F_1 and product (F_1^2-F_2)/2, whose power sums have degree <=j and agree with F_j on six light sites, hence identically for j<=4. At heavy sites Newton for three roots says the actual triple is the virtual pair plus A_x, even allowing repeats. The virtual discriminant is a quadratic polynomial taking square values everywhere. If it is not identically zero, translate to a nonzero value and normalize the constant to 1; quadratic_const_one implies it is a square polynomial. The zero case is also a square. Thus the virtual roots are affine linear functions and give full support lines, impossible.

All split: x^a y^5 z^2 tests (a<=2) give A_x C_x in the two-dimensional Vandermonde kernel spanned by C_x and x C_x, so A_x is affine and can be sheared away. The punctured heights are B_x y+C_x chi(y). Now F_j=M_j-1_S C_x^j for even j, F_j=M_j for odd j, degree <=j through j=5. The virtual pair again agrees by the six light sites. At heavy sites the actual triple's first five power sums are those of the virtual pair plus the half-mass pair at +/-C_x.

**New census-free Newton identity.** Scale C_x to 1. Write s,p for the virtual pair sum and product. For the actual triple, Newton through degree three gives elementary coefficients s, p-1/2, -s/2. Its fourth and fifth power sums, minus the virtual pair's and the required half-pair's, are respectively

    -(4p+1)/2,    -5ps/2.

Therefore p=-1/4=8 and s=0, discriminant 1, and the actual triple has roots {0,3,-3}. The last two numerical implications are kernel-checked (triple_newton, triple_roots). This does not require enumeration of the 286 multisets and is valid even for repeated actual heights or initially nonsplit virtual roots.

In particular F_1 is zero at all heavy sites and therefore identically zero. The virtual discriminant is square everywhere, so is L(x)^2 for an affine L. Each heavy C_x is +/-L(x), nonzero. L cannot be constant (the sum of five signs is nonzero mod 11). Shift its root to zero and scale to L=x. Write C_x=epsilon_x x. The degree-0 through 3 kernel says the two sign lists have equal power sums of degrees 1 through 4. If both signs occur, pad the smaller list with zeros, to equal length <=4. Newton forces identical multisets, impossible for disjoint lists of nonzero values. Thus all signs agree, and the five heavy sites have first four power sums zero. They are the roots of X^5-c, one quadratic class. The x^a y^4 z^2 tests (a<=3) give B_x C_x in the same one-dimensional kernel, forcing B_x constant; shear away.

At light x the actual central pair is +/-x/2, giving two half-rays on the opposite quadratic class and double origin at x=0. At heavy x the central triple is {0,+/-3x}, giving three half-rays. At y=t x, t!=0, the unit graph has height epsilon x chi(t)chi(x), giving ten more half-rays on the heavy class. The fifteen directions are distinct (the five central slopes 0,+/-3,+/-1/2 are distinct; the other ten have different nonzero t). The universal equality-cone obstruction rules out its unweighted lift.

## 6. Full concurrent seven-unit pencil

Here a punctured wing is isolated by six plane factors. Local moments are sum s^(6+a)z^j=0 for a+j<=3. Therefore

    z=A+B s+chi(s) R(s),  deg R<=4,

with R nonzero by the cap. After the local affine gauge, the square equations are the coefficients of degree 3 and 4 of R^2, and the cubic equation is the coefficient of degree 9 of R^3.

If R(0)=0, consider its lowest nonzero exponent. At exponent one, the square constraints kill coefficients 2 and 3; the cubic then kills coefficient 4 (3 c_1 c_4^2=0). Lowest exponent two is impossible by the square, and lowest three impossible by the cube; lowest four is allowed. Thus z has hyperbolic or split form as in section 2.

If R(0)=C!=0, divide R by C and write 1+a s+b s^2+c s^3+d s^4. The square equations give c=-ab and d=a^2 b-b^2/2. The cubic coefficient factors mod 11 as

    a b^2 (a^2+2b)^2 / 4.

This is checked at all 121 pairs by local_factor. Hence the only forms of R/C are

    S: 1+a s;
    L: R_*(a s), R_*=[1,1,5,6,9] in increasing coefficient order;
    Q: 1+b s^2+5 b^2 s^4.

Choose a missing projective direction as infinity, so seven directions have representatives (1,t_i) with distinct finite t_i. Put w_i=1/prod_{j!=i}(t_i-t_j). For any d<=5 the homogeneous degree-d moment kernel is w_i times polynomial evaluation of degree <=5-d. This follows by Lagrange interpolation and rank. The middle coefficient C_i of s^5, tested at d=5,j=1, is either all zero or, after a scalar gauge, all equal to w_i. The latter case has coefficient ratios of s^(5+r) given by P_r(t_i), deg P_r<=r.

If C_i are nonzero, let L=P_1. For L not identically zero the polynomial P_2(P_2-5L^2) of degree <=4 vanishes at >=6 sites, hence identically. One factor is identically zero, so all wings are S or all L (at the possible zero of L the quadratic ratio also vanishes). If L=0 identically all are Q, including the zero quadratic ratio.

Common height translation and a common linear shear in the two base coordinates kill the s^5 and s^6 coefficients of all z_i^2, respectively: those vectors belong to the degree-five and degree-four kernels. Equivalently

    A_i=-[R_i^2]_5/(2 C_i),
    B_i=-([R_i^2]_6+2 A_i [R_i]_1)/(2 C_i).

In S, A_i=B_i=0, and the s^5 coefficient of z_i^3 modulo s^10-1 is C_i^3. In L the normalized a=1, C=1 gauge has cyclic height coefficient vector Phi=[5,9,0,0,0,1,1,5,6,9], whose cube coefficient 5 is 1 (complex_cube). For a!=0 the gauged height is C_i a^5 Phi(a s), so the cube coefficient is C_i^3 a^20=C_i^3, also true when a=0. The d=5,j=3 test forces C_i^3 proportional to w_i=C_i, giving equal squares and hence seven equal-magnitude signs with zero sum, impossible.

In Q the gauge gives A_i=0, B_i=-5 C_i P_2(t_i)^3. The s^8 square coefficient is 4 C_i^2 P_2(t_i)^4. Thus the d=2,j=2 tests require the homogeneous degree-two moments with coefficients w_i^2 Q(d_i)^4 to vanish, where Q is the binary quadratic homogenizing P_2. If Q=0 this is S, already excluded.

**Independent exhaustive quadratic certificate.** Under G in GL(2,F), let Gd_i=lambda_i d'_i, so the new wing parameter is s'=lambda_i s. Its middle coefficient transforms by lambda_i^-5 and its quadratic ratio by lambda_i^-2. The resulting coefficient C_i^2 Q(d_i)^4 transforms by lambda_i^-18=lambda_i^2, exactly the covariance of the degree-two moment condition. Therefore instead of classifying all seven-direction subsets under projective equivalence, normalize the nonzero quadratic itself under GL2 and nonzero scalar. The three types (square, split distinct, irreducible) have representatives x^2, xy, x^2-2y^2 (2 nonsquare). For every one of the C(12,7)=792 seven-subsets of the projective line, use representatives (1,t) and (0,1) at infinity. If infinity absent the degree-five kernel weights are the reciprocals of the seven-site derivative; if present use the six finite derivatives and weight -1 at infinity (Lagrange interpolation gives moments 0 through 4 zero and fifth moment one). The kernel is full support in either case. In all 3*792=2376 cases the vector of the three degree-two sums of w_i^2 Q(d_i)^4 is nonzero. Lean cover0/1/2 and exclude0/1/2 certify exact coverage and exclusion, with no reliance on the author's direction orbit enumeration. This excludes Q.

It remains that all middle coefficients are zero. The local forms are hyperbolic and split. At d=4,j=1 a nonzero split vector would require >=6 sites (any five homogeneous degree-four columns are independent); at d=1,j=1 a nonzero hyperbolic vector requires >=3. Thus there cannot be both types. For pure hyperbolic, d=j=1,...,4 gives vanishing homogeneous moments for seven nonzero vectors on distinct directions. Apply the radial separator including the origin as in section 3: every vector would lie on a line with at least six points, forcing a common line not through the origin. A linear functional equal to 1 there has sum 7, contradiction.

For pure split let z_i=A_i+B_i s+C_i s^6. The d=4,j=1,2,3 equations give C_i=w_i L(t_i), A_i C_i=w_i U(t_i), A_i^2 C_i=w_i V(t_i), where L,U,V have degree <=1 and L(t_i)!=0. Hence U^2=LV as polynomial identity by the seven sites. If L is nonconstant it divides U, so A_i common; if L is constant U must also be constant. Remove the common intercept. Now every punctured wing is homogeneous on quadratic classes. The centre argument of section 3 gives double origin plus one vertical half-ray. This makes fifteen distinct half-rays, so again there is no unweighted C lift. This last step is lift-sensitive; it is not a claim that the unrestricted weighted split pencil is impossible.

## 7. Exact Lean evidence and status

[ElevenConcurrent83.lean](../sims/ElevenConcurrent83.lean), blob 27ccf9ceec233686b5407428087418b770921975. Lean 4.36.0-rc2, run with lean -j1, exit 0 in 50.789s. It proves the square-valued quadratic tables (including zero), triple Newton arithmetic and roots, local factorization and cyclic cube, 168 disjoint finite checks covering the 2,376 quadratic/direction cases, three aggregate exclusions and three exact coverage equalities. Printed axioms: quadratic_const_one, quadratic_const_zero, triple_roots and cover0/1/2 axiom-free; local_factor, complex_cube and exclude0/1/2 propext only; triple_newton standard propext, Classical.choice, Quot.sound. No native_decide, sorry, or custom axiom. Geometric reductions and identity-to-enumeration correspondence are analytic rather than fully formalized.

**Verdict:** the mixed and full-concurrent pencil branches of the all-dimensional mass-77 theorem are independently reconstructed, conditional on the prior weighted decomposition and universal cone lemmas where used. Together with the preceding A83 weighted plane-blocking/cap proofs and independent seven-unit nonconcurrent exclusions, the geometric case split is complete. A final descent-and-dependency synthesis is supplied separately. No distinct original-problem count increment.
