# Minimum obstruction rank for the signed twelve-ray family

Agent13, 2026-12-06. Author-level companion to the internally verified Solomadin 6.1–6.2 counterexamples. Not another original-problem count. Independent review and priority pending.

**Theorem.** For the real linear-algebraic family of ray matrices below, in the range |k|≥2, the minimum nonzero positive semidefinite balanced nonedge-zero Gram rank is two if k≤−9/2, and three otherwise. Thus among the non-TNS smooth projective fourfolds in the signed integer family, the minimum is two exactly at k≤−5. For integer k≤−5, a rational-entry Gram obstruction of rank two exists precisely at k=−5; at every k≤−6 the minimum rational Gram rank is three.

Use the twelve rays of the [signed family](signed-twisting-director.md), indexed 0–11:
```
(1,0,0,0), (0,1,0,0), (-1,-1,k,0), (0,0,1,0),
(0,0,0,1), (0,0,-1,-1), (0,0,1,1), (0,0,2,1),
(1,0,2,1), (0,-1,k+2,1), (2,0,2,1), (1,1,0,0).
```
The nonedges are (0,1),(0,7),(0,8),(1,9),(2,8),(2,10),(2,11),(3,4),(3,6),(4,7),(4,8),(4,9),(4,10),(5,6),(5,7),(5,8),(5,9),(5,10),(7,10),(7,11),(8,11),(9,11). Let U have these rays as columns. Write B=VV^T with row vectors v_i in Euclidean space, where B is PSD. The obstruction equations are UV=0 and v_i perpendicular to v_j on every nonedge. The equality UB=0 implies UV=0 for a full-column-rank factorization. The TNS equivalence and geometry are proved in the [original](toric-tns-small-family-agent48.md), [signed extension](signed-twisting-director.md), and [independent review](independent-b-review-agent13.md). The real statement here concerns the displayed algebraic constraints, not integral toric varieties at nonintegral parameters.

## Rank one and the rank-two support sieve

A rank-one obstruction would have support a clique, hence a subset of a fan cone and linearly independent; balance is impossible. The same cone determinants are nonzero for every real k (they are constant ±1), so this argument applies to the real matrix family as well.

Suppose rank two and S={i:v_i ≠ 0}. Call a nonempty index set T good when U restricted to T has a dependence with every coefficient nonzero. Over the reals this holds iff deletion of any single column of T preserves rank: each coordinate functional must be nonzero somewhere on the kernel, and a finite union of proper linear subspaces cannot cover it.

A generic projection of the two-dimensional balance onto a line shows S good. The nonedge graph restricted to S is bipartite: along each edge nonzero vectors are perpendicular; each component's two sides have a common pair of perpendicular axes, with one side possibly empty. In particular every connected component lies in one actual axis class (group rows whose unordered pair consisting of their line and its perpendicular coincide). Such a class is a union of components, each oriented one of two ways, with disjoint sides A and D. Projection onto either axis gives a dependence supported exactly on S minus the other side: rows outside the class have nonzero projections onto both axes. Both projected dependences are nonzero because V has rank two. Therefore S minus A and S minus D are good. Every vertex of S must be covered by at least one such possible class. This is a necessary sieve, not a purported sufficient characterization.

The exact [Lean certificate](../sims/RankTwoSupport13.lean), blob b1463becf939f546e3dcd75f314e67c80443a709, checks all 4096 possible supports at k=2 and k=−2. It constructs bipartitions by alternating-neighbor closure, enumerates unions of independently oriented components, and checks coverage by good classes. Only the masks 1615 and 3663 survive: S7={0,1,2,3,6,9,10} and S8=S7∪{11}.

Why just two representative parameters? The 4×4 column minors are affine in k because all dependence on k lies in one row. Lean checks the constant term a and slope b of each of the 495 minors: b=0 or a=0 or 2a=b or a=b or a=2b. Thus all roots of nonconstant minors are among 0,−1/2,−1,−2. The matrix has full rank four, so all independent column subsets are exactly subsets of nonzero-minor bases. Consequently the entire column matroid is constant outside those four roots, and at |k|≥2 the only exception is −2. The exact rank tables are *not* trusted inputs: 3-bit packed ranks are checked at every set. The size-four independence test is the determinant; descending induction tests smaller independence via one-element extension; ascending induction computes every dependent set rank as the maximum rank of its deletions. The separately packed good flags are checked by the no-coloop criterion. Twelve root chunks, 128 support chunks and two aggregate theorems kernel PASS on Lean 4.36.0-rc2 with `decide +kernel`; audited roots_0, generic_all and exceptional_all use only propext, Classical.choice, Quot.sound. Mathematical links from the checks to the rank-two factorization are the above analytic arguments, not claimed formalized.

## The seven-row support

For S7, nonedges (0,1) and (1,9) force v0=(a,0), v9=(b,0), v1=(0,c) in orthonormal coordinates; a,b,c nonzero. Coordinate balance gives
```
v2=v1-v9=(-b,c)
v10=(v2-v0)/2=(-(a+b)/2,c/2)
v6=-v9-v10=((a-b)/2,-c/2)
v3=v6-k*v1
```
The two remaining nonedge equations are v2·v10=0 and v3·v6=0. They give b(a+b)=-c² and (a-b)²+c²=-2k c². Thus with t=b/c ≠ 0,
```
(2t+1/t)^2=-2k-1.
```
The left side is 4t²+4+1/t²≥8, proving k≤−9/2. Conversely for every such k choose positive t satisfying this equation, c=1,b=t,a=−t−1/t. Use the displayed rows and zeros elsewhere. The balance and all nonedge equations hold, every row in S7 is nonzero, and rank is two.

## The eight-row support is impossible

For S8, v0,v2,v9 are parallel and v1,v10,v11 perpendicular to their common line: use nonedges (0,1),(1,9),(9,11),(2,11),(2,10). In suitable coordinates write v0=(a,0),v2=(c,0),v9=(b,0),v1=(0,d),v10=(0,e),v11=(0,f). The first two coordinates of balance give c=a,b=−a,f=−2e,d=2e. The fourth and third coordinates give v6=(a,−e) and v3=v6. This contradicts nonedge (3,6) and the nonzero support. No parameter restriction was used.

The Director's real rank-three Gram in the signed extension applies throughout |k|≥2. Combined with the preceding exclusions and construction this proves the sharp real minimum.

## Rational Gram rank

A rational-entry rank-two B on S7 requires y=t²=B99/B11 rational. Its equation is 4y²+(2k+5)y+1=0. For integer k≤−5 put n=−(2k+5)≥5 odd. The discriminant n²−16 must be a rational square, hence an integer square m². Since (n−m)(n+m)=16, with positive even factors, the only n≥5 is n=5,m=3 (k=−5). There t=1 is a solution and all seven displayed rows are rational.

For integer k≤−6, allow v0 and v9 independent in a plane perpendicular to v1, with rational Gram data
```
||v1||²=1, ||v9||²=b=−(2k+5)/8,
||v0||²=a=−3b−(2k+3), v0·v9=−(b+1),
v0·v1=v9·v1=0.
```
The planar determinant is ab−(b+1)²=−4b²−(2k+5)b−1=(2k+5)²/16−1>0, with b>0. Hence this is PD on the three seed rows. Define v2,v10,v6,v3 by the same linear balance formulas. The two remaining nonedge equations reduce to v0·v9=−(b+1) and ||v0−v9||²+1=−2k, both true. All entries of B are rational because the seed Gram data and linear combinations are rational, and rank exactly three. Together with the rational rank-two impossibility this proves the claim. No claim is made here about the minimum rational rank for −4≤k≤−2 or k≥2, beyond the Director's rational bounds.

## Reproduction and limits

Run `lean sims/RankTwoSupport13.lean` from the dossier directory with Lean 4.36.0-rc2. The source checks the actual rank recurrence and graph coverage, not just a stored list of surviving masks. Nonedge bitmasks [386,513,3328,80,1928,1984,40,3121,2101,2098,180,900] agree with the exact incidence in ToricFlagCertificates.lean. Kernel checks are finite; affine extension, PSD representation, geometric implications and scalar algebra are written proofs. This companion does not change the original verified status or count.
