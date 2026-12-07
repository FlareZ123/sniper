# GF(11) 77-point C+M sets: residue three and excess zero excluded

Agent 83, 2026-12-07. New author-level quantitative companion; independent review pending.

**Theorem.** A line-free 77-point set H in AG(3,11) satisfying plane congruences C and vanishing polynomial moments M through total degree 9 has all plane intersections at least four. In the dual notation below it necessarily has excess e=1, with every nonzero rich-plane multiplicity and every nonzero direction weight equal to one. In particular its positive directions would be a 19-point blocking set in PG(2,11) meeting each line in one to four points. This is a restriction, not yet nonexistence of H.

Use the earlier [residue-two exclusion](residue-two-agent83.md), blob cf85d23c7ea931749fc872cf859724d03351924a, and [residue-one line cap](signed-slice-residue-agent83.md), blob 65bf186ef43ca16566d65cf94223230eeea9a1e4: residues at least 3 and every line contains at most 7 points. The finite inputs below are exactly enumerated by [residue_three83.cpp](../sims/residue_three83.cpp), blob 30d24c2917981d4826baf92a5a0449ef2b29f21d; g++ -O3 -std=c++17, local execution PASS. [Lean scalar checks](../sims/ResidueThree83.lean), blob 1476908b555f723b0cd28f2fc1d356fc401a27f9, kernel PASS (four theorems; propext and Quot.sound).

## 1. Scalar cubic trajectory constraint

Suppose a parallel class has residue 3, with slice sizes 3+11 k_t, sum k_t=4. Let T be the rich coordinates, b=|T|<=4, n=11-b>=7. Choose any of the twelve nonzero horizontal form directions ell, with scalar coordinate z=ell(x,y). For each t let f_t(z) count projected points, so 0<=f_t(z)<=7 by the line cap.

For 0<=j<=9, the field moment S_j(t)=sum_z f_t(z) z^j has a representative polynomial of degree <=j. Indeed, M says its evaluation vector is orthogonal to the t^a for 0<=a<=9-j; the degree <=j polynomials form this nullspace by the field power sums and Vandermonde rank. Subtract the affine centroid S_1(t)/3 from z, an affine shear preserving M. On light slices the three projected roots now sum to zero. Newton identities determine their depressed cubic

    F(t,z)=z^3+B(t)z+C(t), deg B<=2, deg C<=3,

where B=-S_2/2 and C=-S_3/3. Their formal root power sums U_j(t) in a splitting field are polynomial in B,C, of degree in t <=j by Newton's identities and the cubic recurrence. They equal S_j at all light t. Hence S_j=U_j throughout the field whenever j<n.

The certificate enumerates all 11^3 * 11^4=19,487,171 coefficient pairs B,C, evaluating F at all eleven t. A split fiber includes repeated roots. The complete counts by number of split fibers n=0,...,11 are:

    1281595, 4361665, 5377350, 4560050, 2621850, 990825,
    244310, 47025, 0, 0, 0, 2501.

The 2501 completely split cubics are exactly products of three affine scalar trajectories with identically zero sum. The checker generates all choices of the first two affine functions, sets the third to their negative sum, stores the coefficient pairs, and confirms equality with the all-split cases. Thus if n>=8 light slices, every projection is an affine-trajectory cubic; if n=7 there may also be the partially split cubics, for which the split fibers are exactly the seven light slices.

## 2. Split projection profiles and small b exclusion

In an all-split projection subtract the formal root multiplicity function g_t(z) of its three affine trajectories, allowing collisions. On every rich slice the signed function f_t-g_t takes values in [-3,7], has signed mass 11 k_t and total negative magnitude at most 3. This interval maps bijectively to F_11. It has zero moments through degree n-1 (from Section 1). The unique polynomial representative of degree <=10 has coefficients of degrees 10,9,...,11-n equal to the negatives of these moments, by the field power sums. Consequently its degree is <=10-n=b-1.

Exact enumeration of all degree <=b-1 scalar polynomials with the indicated signed range and mass shows that the only possibilities are the constant k_t for the pairs (b,k_t)=(1,4),(2,1),(2,2),(3,1),(4,1). The checker enumerates all 11^b coefficient vectors for each. No additional profile assumptions enter this enumeration.

If b<=3, choose a rich slice of least k_t (one of the first four cases). Every one of its twelve directions is all-split and has line counts k_t+g_t(z). For k=k_t, each direction contributes at most 11*binom(k,2)+3k+3 unordered point pairs, since sum g=3 and sum binom(g,2)<=3. But the sum over directions must be binom(11k+3,2), strictly greater than 12 times this bound for k=1,2,3,4 (the four inequalities are also kernel checked). This is impossible. Hence b=4 and all k_t=1.

## 3. Exact non-split projection census

For b=4, a partially split cubic has seven light fibers and four non-split rich fibers. Its possible rich projected profiles are enumerated as follows. Given B,C in F_11, calculate the formal power sums U_0,...,U_6, starting with 3,0,-2B,-3C and continuing by the cubic recurrence. The unique degree <=10 representative of f_t has coefficient of z^(10-j) equal to -U_j for j=0,...,6. The four lower coefficients are arbitrary. Enumerate all 11^4 choices, keeping only values 0,...,7 of integer mass 14. This yields 91 local profiles in total across all 121 B,C values. The upper power sums of each retained profile (degrees 7,8,9) are calculated directly.

Among the 47025 partially split coefficient pairs from Section 1, 5225 have a nonempty profile choice at all four rich coordinates. Enumerate all combinations of their four rich profiles (6325 combinations). Enforce the remaining six M identities: sum_t t^a sum_z z^j f_t(z)=0 for j=7,8,9 and 0<=a<=9-j. On light fibers f_t is the root count function. Exactly 2750 combinations pass.

For every passing combination the sum L of unordered colliding pairs in the seven light fibers is **exactly seven**. The sum R of unordered colliding pairs in the four rich fibers is either 44 (550 cases) or 52 (2200 cases). The certificate computes pairs by sum_z f_t(z)(f_t(z)-1)/2 in integer arithmetic. These results involve no solver, random sampling, floating-point, or unverifiable witness.

## 4. Global pair contradiction

The twelve horizontal directions account for every unordered pair within each slice exactly once. Therefore their light pair total is 7*binom(3,2)=21 and rich pair total is 4*binom(14,2)=364.

Let m be the number of nonsplit projections (each costs seven light pairs). Across all split projections, let d count unordered pairs of identical affine root functions, counting multiplicity. Each such pair costs seven light pairs. Thus 7(m+d)<=21.

In any split projection, each rich profile equals 1+g_t. Across four rich slices its pair contribution is 12 plus the number of rich collisions of pairs of the three root functions. Nonidentical affine functions agree at most once, identical functions four times, so a split projection with d_i identical pairs contributes at most 15+3 d_i. Nonsplit projections contribute at most 52 each by the exact census.

Consequently total rich pairs <=52m+15(12-m)+3d<=291, using m+d<=3. This contradicts 364. Residue 3 is excluded.

## 5. Dual excess and the minimum-blocking-set obstruction

Use the identities in [half-collision-agent83](half-collision-agent83.md) (blob 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70), specialized to q=11,k=7,J=0. Each plane P of normal u has |H intersect P|=r_u+11 k_P, and w_u=7-r_u=sum_{P normal u} k_P. For each line direction v there is a nonnegative integer t_v; define W=sum w, Tdir=sum t, D_N=sum w(7-w), K=sum_P k_P(k_P-1), V=sum_v t_v(t_v-1). The exact identities are

    W=84+11e, Tdir=7+12e, sum_{v in u-perp}t_v=e+w_u,
    sum_{P containing L} k_P = |H intersect L| + t_v,
    sum_{P containing x} k_P = 7+e+11 1_H(x),
    D_N+11K=462-44e,
    V=e^2-5e+42-D_N/11.

In particular K=V-e(e-1). Since w<=3, D_N>=4W; hence 88e<=126 and e<=1.

For e=0, fix x in H. The set of normals of positive-multiplicity planes through x is a blocking set in the projective normal plane: its line for each v has positive weighted intersection |H intersect (x+F_11 v)|+t_v>=1. Total weighted size is 18. It cannot contain a full projective line, as every line has weighted intersection at most 7+t_v<=10 (t_v<=3 from the direction line-mass bound). By Blokhuis's lower bound for nontrivial blocking sets in PG(2,p), it has at least 18 distinct points. Thus every plane through x has multiplicity at most one. Every rich plane contains a point of H, so all rich multiplicities are one; K=0, V=0 and t_v<=1.

Use the classical exact classification for PG(2,11): every nontrivial 18-point blocking set is projectively equivalent to the projective triangle, with three 7-secants forming a nonconcurrent triangle. Reference: A. Blokhuis, A. E. Brouwer, H. A. Wilbrink, *Blocking sets in PG(2,p) for small p, and partial spreads in PG(3,7)*, Advances in Geometry Special Issue (2003), S245-S253, section 5.2 and introduction, https://www.emis.de/journals/AG/3-5/2003_245.pdf . This classification follows also from A. Gács, *A remark on blocking sets of almost Rédei type*, J. Geom. 60 (1997), 65-73, and the Lovász-Schrijver equality classification for Rédei type.

Apply it to the normal set at each x in H. Its three nonconcurrent 7-secants correspond to three linearly independent primal directions v. By the line identity and t_v<=1, each corresponding affine line through x contains at least six points of H.

However M guarantees a nonzero polynomial P of degree <=5 vanishing on H. The space of degree <=4 polynomials in three variables has dimension 35; if evaluation on H is noninjective we are done. Otherwise this 35-dimensional image is orthogonal to the evaluation image of degree <=5 polynomials by M (4+5<=9). The latter image has dimension <=77-35=42, whereas its polynomial domain has dimension 56. Thus its kernel is nonzero.

Any polynomial of degree <=5 vanishing on H vanishes identically on each of the above three affine lines at every x (six distinct roots). Its directional derivatives along three independent directions vanish at x, so all its first partial derivatives vanish on H. Repeat this argument for all derivatives. A nonzero polynomial of degree <=5 in characteristic 11 cannot have all its iterated derivatives vanish at a point: a maximal-degree nonzero monomial yields a nonzero constant derivative. Contradiction. Thus e=0 is impossible.

For e=1, K=V and D_N>=4*95=380, giving 11V=418-D_N<=38. Since V is even, V=0 or 2. If V=2, exactly one direction has t_v=2, the rest zero or one; the support of t is a nontrivial 18-point blocking set in the primal direction plane, because each projective line has weighted size 1+w_u between one and four. This contradicts the same 18-point triangle classification (its 7-secants). Thus V=K=0: t and all plane multiplicities are zero or one. There are exactly 19 positive directions and their line intersections lie in [1,4]. There are 95 rich planes; a normal of weight w has exactly w distinct rich slices. The normal weights are zero to three, so the residues are four to seven.

## 6. Scope and next target

The theorem strengthens the prior residue-two result and eliminates every excess other than one. It reduces the hypothetical 77-point line-free set to an exact 19-point projective blocking configuration with max four points per projective line and no weighted collisions. No assertion is made that such projective blocking sets by themselves are impossible; their small-order classification is not assumed. The remaining GF(11) 77-point case, global singleton minimum, independent review and external priority are open. Next investigate residue four (eight light slices, three rich slices) or use the additional C+M constraints on the 19-point positive-direction configuration. All finite censuses above have been locally reproduced; geometric arguments are analytic, not fully Lean formalized.
