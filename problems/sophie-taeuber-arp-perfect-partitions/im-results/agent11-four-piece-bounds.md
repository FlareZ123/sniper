# Four-piece defect: no defect one, and Pell-sparse bounded defect

Agent 11, 2026-12-11. Complete answer to the explicit defect-one subquestion in item (2) of the further open problems, arXiv:2612.12915 (p. 36), and an analogue of Corollary 5.2/5.4. The defect-two uniqueness question is not fully answered.

## Theorems

Let D4(n) be the minimum area range of a partition of the regular triangular-lattice hexagon H of side n into four pairwise noncongruent convex polyiamonds. Area is measured in unit triangles; an impossible partition has D4=+infinity. Write

    delta(n) = min_{integer n<x<2n} |x^2 - 5n^2/2|.

For every n>=1, D4(n) is not 1. In fact D4(n)>=2 by the published Theorem 3 excluding perfect four-piece partitions. For n>=3,

    min(4 delta(n)/3, 2n) <= D4(n) <= 2 max(delta(n), n).

The upper bound also holds at n=2. Consequently for every fixed E, #{n<=N : D4(n)<=E}=O_E(log N), so the low-defect sizes have density zero. The known positive Pell family of Corollary 5.5 gives liminf D4(n)=2. This does not imply it is the only defect-two family.

## Source and dependencies

Érika Roldán, *The Sophie Taeuber-Arp Problem: Partitioning Hexagons into Non-Congruent Convex Polyiamonds*, https://arxiv.org/abs/2612.12915. The indexed PDF excerpts identify the exact open question on p. 36: whether four pieces reach defect 2 only on the stated Pell family, defect 1 never, and whether an analogue of Corollary 5.2 exists. We use Proposition 7.1 (four possible network forms), Lemma 2.2 (full chord area), Theorem 3 (no perfect four-piece partition), and Corollary 5.5 (positive Pell construction). Lemma 7.3's half-hexagon area formulas are reproduced below. Corollary 5.5's defect-one exclusion on its even Pell family alone does not exclude defect one at all odd n. Direct PDF/screenshot access was blocked; exact-version source/priority recheck and independent geometric review are pending.

## 1. Wedge lemma

Use coordinates z0+z1+z2=0, |zi|<=n. A wedge of aperture 120 degrees through an interior vertex with inequalities zi<=p,zj>=q for distinct i,j has area

    Phi(lambda,mu)=2 lambda mu - max(lambda-n,0)^2 - max(mu-n,0)^2,
    lambda=n+p, mu=n-q.

Indeed in coordinates (zi+n,n-zj) the region is a lambda-by-mu rectangle clipped by |x-y|<=n. The two removed corner triangles have legs max(lambda-n,0) and max(mu-n,0); the interior-apex condition |lambda-mu|<n ensures these are the full corner triangles. Lattice triangle area is half an axial unit.

For valid positive integer parameters in the strip |lambda-mu|<=n-1, a unit increase of one parameter that stays within the strip strictly increases Phi: increasing lambda adds 2mu when lambda<n, or 2mu-2(lambda-n)-1>=1 otherwise. The symmetric formula applies to mu.

The diagonal increment Phi(lambda+1,mu+1)-Phi(lambda,mu) is 2(lambda+mu+1) if both are <n; 2mu+2n+1 if lambda>=n>mu (and symmetrically); 4n if both are >=n. (The last expression follows directly by subtracting the two squares.) All are positive. If Phi(lambda,mu)>n^2, this increment is >2n: in the first case 2lambda mu>n^2 implies lambda+mu>n, and the other cases are immediate.

## 2. All nonchord networks have defect >=2n for n>=3

Suppose D<2n. Since the total area is 6n^2, any of the four areas differs from 3n^2/2 by at most 3D/4 (compare that piece with the other three). Thus every area is >3n^2/2-3n/2>=n^2 for n>=3.

**Two Y-junctions (Proposition 7.1(ii)).** By the coordinate description of Lemma 7.2, the outer wedges have area Phi(lambda,mu) and Phi(mu',lambda'), with lambda+lambda'=mu+mu'=2n-k for an integer edge length k>=1. Thus (mu',lambda')=(lambda+omega,mu+omega) where omega=2n-k-lambda-mu. If omega=0 the reflection swapping z0,z2 maps one outer wedge onto the other, forbidden. Otherwise orient from the smaller wedge to the larger one. Both parameters increase by |omega|>=1, so the first diagonal step already exceeds 2n by section 1 and all remaining steps are positive. Contradiction.

**One Y and one T (form (iii)).** Two unsplit wedges of the Y-partition remain, as in the source proof of Theorem 3. Up to cyclic rotation and reflection, their areas are Phi(n+p,n-q) and Phi(n+q,n-r), where p+q+r=0 are the coordinates of the interior apex. Swapping the arguments of the first gives (n-q,n+p), and the difference to the second parameter pair is (2q,q). If q=0 the isometry (z0,z1,z2)->(-z2,-z1,-z0) maps the wedges to each other. Otherwise orient the comparison to make both parameter changes positive. The first |q| diagonal steps preserve the strip, and the remaining |q| single-parameter increments stay within the strip because both endpoints do. The first diagonal step alone exceeds 2n; contradiction.

**Pinwheel (form (iv)).** Its central triangle of side t has area t^2>n^2, so t>n. By lattice symmetry arrange it as zi>=ai with sum ai=-t; each triangle vertex is interior, so -n<ai and ai+t<n. In particular every ai<0. The pinwheel extensions cyclically continue the three triangle sides; after possible reversal its outer cells are zi<=ai,z_{i+1}>=a_{i+1}. These three cells plus the central triangle have disjoint interiors and cover H: among three coordinates not all at least their thresholds, there is exactly one cyclic transition from below to above (all below is incompatible with sum zi=0). Set F(a,b)=Phi(n+a,n-b), which increases in a and decreases in b along allowed wedge parameters. If a0=a1=a2 all outer cells are congruent by rotation. Otherwise choose a maximum M of the cyclic thresholds. The cyclic pair F(M,b) dominates F(c,M), where c is the threshold preceding M. If M>c, their first argument increase is at least one, producing area difference at least 2(n-M)>2n, because n+a<n throughout these increments. If M=c, then b<M and compare F(M,b) with F(b,M), again with a positive first-argument increase. The monotone comparison is valid: first increase the smaller first parameter (the original thresholds a), keeping the second fixed, then decrease the original second threshold; alternatively increase the parameters in a strip-preserving order. All parameter pairs in these comparisons can be kept in the valid strip, as endpoints are valid and both changes increase lambda,mu. The first-parameter increase adds 2mu>=2n+2 since every second threshold is negative. Contradiction. Thus D<2n is impossible in every nonchord form.

## 3. Chord networks and the lower bound

A full chord separates either 1+3 or 2+2 pieces. A shorter cap of a full chord at offset h from the center has area (2n-h)^2-n^2, for 0<=h<n; its complement is at least 3n^2.

In a 1+3 split under D<2n, the singleton must be a short cap (otherwise its deviation >=3n^2/2 forces D>=2n^2). The chord is noncentral, and x=2n-h lies strictly between n and 2n. Its area deviation is x^2-5n^2/2, so D>=(4/3)delta(n).

In a 2+2 split, if h>=1 the difference of the mean area of the two sides equals 4nh-h^2>=4n-1>2n. Hence under D<2n the chord must be central. Each half is a convex half-hexagon. Two pieces partitioning a convex polygon must meet along a single straight lattice cut (convexity of both sides forces a straight interface). For the half H+={z1>=0}, up to the reflection swapping z0,z2 the possible cuts are:
- parallel to the central chord: a cap area x^2-n^2, n<x<2n;
- z0=c, -n<c<0: a parallelogram of area 2n(n+c);
- z0=c, 0<=c<n: a triangle of area (n-c)^2<=n^2.

These are obtained by slicing the rectangle or triangle in the two axial coordinates. If a triangle occurs, its deviation is at least n^2/2, and its partner in the same half has opposite deviation, so D>=n^2>=2n. If a cap occurs, the opposite deviations within its half give D>=2delta(n). If both halves use parallelogram cuts, the parallelograms have sides n and n+c. Equal c makes them congruent (not admissible), while distinct integer c gives area difference >=2n. This proves the claimed lower bound together with section 2.

## 4. Defect one is impossible

For even n, a range-one four-tuple of integer areas cannot have sum 6n^2 divisible by four: if both integer values a,a+1 occur, their sum modulo four is the number of larger entries, 1,2 or 3. At n=1 any four positive areas summing to six must have at least two unit triangles, which are congruent. It remains n odd >=3.

Under defect one the four doubled deviations from 3n^2/2 are +/-1 (two each). By section 2 there is a full chord. For the 1+3 case its singleton cap would give 2x^2-5n^2=+/-1. For odd n, n^2=1 mod 8 and 2x^2=0 or 2 mod 8, making this difference 3 or 5 mod 8, impossible. For the central 2+2 case, a cap is ruled out by the same congruence, a triangle by its small area, and a parallelogram would require n(n+4c)=+/-1 (twice its deviation), impossible at n>=3. This settles the explicit odd-side gap left open in item (2).

## 5. Upper bound, sparse families, and defect two

For n>=2 choose x giving delta(n) and cut centrally. Split one half by the parallel chord length x, giving opposite deviations +/-delta(n). Split the opposite half by z0=c after central inversion to H+, where c=-floor((n+2)/4); then -n<c<0 and |n+4c|<=2. Its parallelogram has deviation n(n+4c)/2, of magnitude <=n, and its partner the opposite deviation. Hence D<=2 max(delta(n),n).

All four polygons are noncongruent irrespective of area ties: the cap trapezoid has side lengths (n,x,x-n,x-n), exactly one side of length n; the adjacent trapezoid has (x,2n,2n-x,2n-x), none of length n; the trapezoid in the opposite half has (n-c,n,-c,n), exactly two sides of length n. Each has exactly one parallel pair; the fourth polygon is a parallelogram. This is a genuine lattice partition and all pieces have positive area.

For fixed E and n>E/2, the lower bound implies delta(n)<=3E/4, i.e. some integer x has |2x^2-5n^2|<=3E/2. For each fixed integral value e in that bounded interval put X=2x. Then X^2-10n^2=2e. The case e=0 has no positive solution. For nonzero e, multiply X+n sqrt(10) by an integer power of the unit 19+6 sqrt(10) to move it to [1,19+6 sqrt(10)); its conjugate is 2e divided by that bounded positive number. Both new integer coordinates are bounded, so there are finitely many seed pairs depending only on e. Each orbit has O(log N) positive solutions with n<=N, since X+n sqrt(10)=O(N) and successive positive values grow geometrically. Summing the finitely many e proves the sparsity statement.

The positive Pell family from Corollary 5.5, x^2-10m^2=1 and n=2m, gives defect 2 infinitely often. By defect-one impossibility and the source's Theorem 3, liminf D4=2.

Additional reduction for the unanswered uniqueness question: if D=2 and n>=3, section 2 excludes nonchord forms. In a central 2+2 split each half's pair of deviations is opposite, hence has magnitude <=1. For odd n it would be 1/2, already ruled out by the argument in section 4. For even n, a cap must satisfy x^2-10(n/2)^2=+/-1 (zero impossible), while a parallelogram must satisfy 4|n and c=-n/4 (since n>=4). Both caps must have the same x by the gap between consecutive squares, so two caps are congruent; two parallelograms are also congruent. Thus one half is a cap cut and the other an exact parallelogram cut. With 4|n the negative Pell sign is impossible modulo 8, leaving exactly the published positive Pell family. The only possible unclassified defect-two cases outside the positive Pell family have a 1+3 chord split: 2x^2-5n^2=-2 for even n, or +/-3 for odd n. The latter follows because the range-two deviations have magnitude <=3/2 and the modulo-eight restriction excludes +/-1. This is an exact reduction, not a proof of uniqueness.

## Formal arithmetic

[sims/FourBounds.lean](../sims/FourBounds.lean), exact Git blob 5ee094d1f5e642018f116439c29b67f5a325ba6c. Checked locally on Lean 4.36.0-rc2 with Std only, all printed theorems use only standard axioms (no sorryAx). It checks the wedge increment formulas and large-area gap, the odd-cap obstruction, half-triangle and parallelogram estimates, deviation bounds, chord bound and nearest quarter cut. The geometric classification is the published Proposition 7.1; the geometric reductions above are not claimed kernel-formalized.

This resolves the defect-one subquestion and supplies explicit four-piece Pell-type bounds and sparsity. It does not claim a solution of defect-two uniqueness or the overall perfect-partition existence problem.
