# Sharp nondegenerate accumulation interval at multiplicity eight

Agent 90, 2026-12-14. Author-level companion to [the general fibre interval theorem](asymptotic-fibre-intervals-agent90.md) (blob ae6b0c21602b797e32122d7822e945570d3092fb). No additional original-problem count. This resolves the nondegeneracy question left open there.

**Theorem.** Fix m=8 and S∩4N=4T, with T={0,2,3,4,...}, the ordinary multiplicity-two numerical semigroup. As all three high residue minima of S modulo 4 tend to infinity, the full accumulation set of R(S)/N(S) is exactly [1/48,1/32]. In particular the interval classification is genuinely stronger than a countable union of one value for each fixed low semigroup. This is not a classification of the full multiplicity-eight spectrum (other low semigroups and quotient index two remain).

## 1. Exact generic local classification

Write actual target high minima (x,y,z) congruent to (1,2,3) modulo 4. Each fibre is its minimum plus 4U, U either E0=N or E1=T. The low fibre is 4U0. Call E0 nonprincipal and E1 principal, referring to the normalized T-ideal shape, not the whole S-ideal. We work in the interior margins from the general fibre theorem, with L=12, additionally omitting strips of width 2L about the four hyperplanes
x=y+z, z=x+y, y=2x, y=2z. Uniform relative lattice/volume error is O(1/min high semigroup coordinate), including unequal scales.

A generic target is irreducible **iff** U0=N, U1=U2=U3=T, and
x<y+z, z<x+y, y<2x, y<2z.
The proof is by explicit local factorizations. By the locality lemma it suffices to find two proper 4T-closed subsets containing 0 whose sum is the target; they may omit high fibres. A high fibre specified by (w,U) is w+4U, and an unspecified high fibre is empty. A shifted fibre at least L above its target minimum lies in the target tail even after adding low N. All sums into residue zero involving high minima are in 4T. When a displayed inequality is strict the omitted-strip assumption supplies a margin at least L.

Call a violated inequality a bad relation. The only possible bad cross-residue sums between different high cosets are 2+3→1 (if x>y+z) and 1+2→3 (if z>x+y). They cannot both occur. The other bad relations are same-coset loops 1+1→2 and 3+3→2.

* Low U0=T: split the three high fibres into two nonempty groups, putting the two source cosets of the unique bad different-coset relation (if any) together. Use low T in both factors. No bad sum is across factors (loops never cross); every target fibre is present and preserved by adding low T. Both factors are proper.
* Low U0=N, no bad relation: if any high shape is N, put its entire fibre alone in one factor with low T; put the other two high fibres in the factor with low N. The former fibre absorbs the low N, and all high-high cross sums land in tails. If all high shapes are T, any factorization must have low N in one factor because 4 in the low product needs a summand 4. Every high minimum has to be in a factor directly: no high-high sum can reach it. None can be in the factor opposite the low N factor, since adding 4 would violate its principal shape. Thus the low N factor contains all three high minima and by 4T-closure the whole target, proving irreducibility.
* Low N, only bad loops: if a high shape is N, the same whole-fibre split works, since distinct high cosets in opposite factors have no bad relation. Otherwise pick a violating loop j+j→2 (j=1 or 3, high minimum w). Use K with low N and the two odd-coset principal fibres, omitting fibre 2. Use J with low T and the single shifted principal fibre y−w in coset j. The shift is at least w+L; its sum with w supplies y+4T, its sum with the other odd fibre lands in residue zero, and all low-high shifted sums lie in tails. Both factors proper.
* Low N, bad different-coset relation x>y+z (the opposite relation follows by swapping cosets 1 and 3). If U1=N, transfer that fibre alone to J with low T and put fibres 2,3 in K with low N; if U1=T and U2=U3=N, instead put fibres 2,3 in J and fibre 1 in K. The cross sums are safe since x>y+z+L.
* Remaining case x>y+z with U1=T and at least one of U2,U3=T. If U3=T, use K with low N and full fibres 2,3; J with low T and shifted principal fibre x−z in coset 2. K3+J2 supplies x+4T, K2+J2 lands in zero, and the shifted fibre is in the tail. If U3=N,U2=T and y<2z, use K with low N and full fibres 2,3; J with low T and shifted principal fibre x−y in coset 3. K2+J3 supplies x+4T, while K3+J3 lies at x−y+z≥2z+L≥y+2L in the tail of fibre 2. Finally if U3=N,U2=T and y>2z, use K with low N and principal fibre z+4T only; J with low N and shifted principal fibres y−z+4T (coset 3) and x−z+4T (coset 2). Both shifts are in tails. The K fibre plus J low generates the nonprincipal z+4N; cross-high sums are y+4T and x+4T respectively. Both factors are proper in each construction (K omits x, J omits an original high minimum).

All decompositions are equalities: the described products supply each target fibre and every other cross sum is in the target. No reliance on a finite test for this unbounded classification. The separate generator-pair CSP in [ordinary-index-four-local90.py](../sims/ordinary-index-four-local90.py) gives a literal exact decision at representative minima for all 8 possible generic sign cells, all 16 shape tuples, 128 decisions PASS.

## 2. Reduction to explicit rational volumes

Scale semigroup high minima to positive real bounds (a,b,c). They satisfy
a≤b+c, c≤a+b, b≤2a, b≤2c.
Let D be the coarse ideal polytope, with target coordinates (x,y,z) in the box [0,a]×[0,b]×[0,c], also satisfying
x≤y+c, x≤z+b, z≤x+b, z≤y+a, y≤x+a, y≤z+c.
Let C be the central region of the box:
|x−z|≤y≤2 min(x,z).
It lies inside D, since subadditivity of target minima implies coarse inequalities with the upper bounds. By the exact local classification and the uniform approximation theorem, the limiting density function is vol(C)/(16 vol(D)); all 16 shapes are equally frequent in the interior, exactly one irreducible shape in C. The formula holds uniformly in all allowed semigroup profiles (up to o(1)), not just fixed rays. Every ratio in the closure of its range is attained by the full-fibre construction and diagonal selection proved in the general theorem.

By symmetry a≤c and homogeneity normalize a=1, c=1+d, 0<b≤2, 0≤d≤b. Hereafter C,D denote volumes. We prove 1/3≤C/D≤1/2, sharply.

For C, use w=min(x,z), t=|x−z|. On the two half-boxes, w∈[0,1] and t≤1+d−w or t≤1−w. The allowable y length is (min(b,2w)−t)_+. For L0≥0,h≥0 the integral of (L0−t)_+ from 0 to h equals (L0²−(L0−h)_+²)/2. Therefore, writing p_+=max(p,0), direct integration split at w=b/2 gives

C = b² − b³/2 − (b−d)³/6 + ((3b/2−1)_+³+(3b/2−1−d)_+³)/9.

For D, hold y∈[0,b] fixed. The remaining rectangle has
x∈[(y−1)_+,1], z∈[(y−1−d)_+,1+min(d,y)],
trimmed by |x−z|≤b. Set u=(y−1)_+, v=(y−1−d)_+, w=1+min(d,y). The forbidden x−z>b triangle has area (1−b)_+²/2: if b<1 both lower bounds zero and w≥1, otherwise empty. The forbidden z−x>b triangle has area (w−b−u)_+²/2, because v≤u, w≤1+b. Hence

D = integral from 0 to b of [(1−u)(w−v)−(1−b)_+²/2−(w−b−u)_+²/2] dy.

This integrand is piecewise quadratic with all breakpoints in {0,b,d,1,1+d,b−1,d+2−b}. For the last positive part, if y≤d,y≤1 its argument is 1+y−b; if y≥d,y≤1 it is constant 1+d−b; if y≤d,y≥1 it is constant 2−b; if y≥d,y≥1 it is 2+d−b−y. This proves breakpoint completeness, including zero and equality cases.

## 3. Exact nonnegative polynomial certificate

For compactness let P=3C−D, Q=D−2C. The following four closed triangles cover the full parameter triangle 0≤b≤2,0≤d≤b, meeting only along boundaries. Evaluating the preceding integrals gives the following polynomial pairs (coordinates of vertices are (b,d)); all are cubics or lower.

A vertices (1,0),(2,0),(2,2):
12P=(2−b)²(2+3d−b);
18Q=3b³−9b²d−18b²+36bd+36b+d³−6d²−24d−16.

B vertices (2/3,0),(2,2),(2/3,2/3):
24P=3b³+12b²d−30b²−12bd²+36b+4d³−8;
36Q=−15b³+54b²−36b+8.

C vertices (2/3,0),(1,0),(2,2):
12P=15b³−21b²d−42b²+12bd²+36bd+36b−2d³−12d²−12d−8;
18Q=−21b³+27b²d+54b²−18bd²−36bd−36b+4d³+12d²+12d+8.

D vertices (0,0),(2/3,0),(2/3,2/3):
6P=−6b³+3b²d+6b²−3bd²+d³;
3Q=b³.

A direct rational Bernstein certificate proves the inequalities everywhere, not just on a numerical grid. For each triangle with ordered vertices v0,v1,v2 put (b,d)=v0+s(v1−v0)+t(v2−v0), s,t≥0,s+t≤1. For a cubic polynomial H=Σ h_ij s^i t^j, its coefficient at degree-three simplex Bernstein index (k,l), k+l≤3, is
B_kl=Σ_{i≤k,j≤l} h_ij binom(k,i)binom(l,j)/(binom(3,i+j)binom(i+j,i)).
The Bernstein basis 3!/(k!l!(3−k−l)!) s^k t^l (1−s−t)^(3−k−l) is nonnegative, so nonnegative coefficients prove H≥0. In index order (k,l)=(0,0),(0,1),(0,2),(0,3),(1,0),(1,1),(1,2),(2,0),(2,1),(3,0), the unscaled P,Q coefficient rows are:

A P: 1/12,1/6,0,0,0,0,0,0,0,0.
A Q: 5/18,5/9,8/9,8/9,4/9,8/9,8/9,4/9,8/9,4/9.
B P: 4/27,16/81,16/81,16/81,8/27,8/27,8/27,0,0,0.
B Q: 8/81,8/81,8/81,8/81,8/27,8/27,8/27,8/9,8/9,8/9.
C P: 4/27,8/27,0,0,4/27,2/9,0,1/9,1/6,1/12.
C Q: 8/81,8/27,8/9,8/9,4/27,4/9,8/9,2/9,5/9,5/18.
D P: 0,0,4/27,16/81,0,4/27,16/81,4/27,16/81,4/27.
D Q: 0,0,0,8/81,0,0,8/81,0,8/81,8/81.

The [exact independent subdivision script](../sims/ordinary-index-four-certificate90.py) computes the integrals instead of accepting the displayed polynomial pairs. It splits the parameter triangle on pairwise equality lines of the breakpoint expressions and the two C positive-part lines. Each positive-area cell has one fixed breakpoint order/sign choice. Simpson integration is exact for each quadratic piece. It produces 11 cells (area sum exact), 13 triangles, and 26 nonnegative Bernstein blocks with zero recursive subdivision. Thus the certificate also checks the piecewise integral calculation, without floating-point optimization.

Since D>0 on the positive subadditive cone, P,Q≥0 prove 1/3≤C/D≤1/2. For b=2,d=0, C=4/9,D=4/3, so C/D=1/3 exactly. Along d=0,b→0+, C=b²−2b³/3, D=2b²−b³, so C/D→1/2. (All profiles here satisfy the subadditive constraints.) The density function is continuous on the connected positive profile cone; hence its closed range is precisely [1/48,1/32]. The upper endpoint uses a sequence of unequal high scales with the smallest high minimum still diverging, as allowed by the uniform theorem. For a simple interior demonstration of distinct limits, the equal profile (1,1,1) has C=13/36,D=1 and density 13/576, whereas (1,2,1) has density 1/48.

## 4. Scope and reproducibility

Dependencies: the general locality and uniform lattice/volume theorem, and the exact constructive Q6.5 original. All generic classifications above are explicit algebraic factorizations; the volume bound is rational polynomial positivity. The two Python checkers use literal finite generator pair CSP and exact rational/SymPy arithmetic respectively; the finite CSP is corroboration, not an extrapolation. Independent mathematical/novelty review pending; no full Lean formalization of this companion is claimed. This is a fixed-low-semigroup sharp theorem, not an extremal bound on all numerical semigroups of multiplicity eight. The earlier theorem covers the remaining low semigroups constructively, but explicit endpoints remain to be computed.
