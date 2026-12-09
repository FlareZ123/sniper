# No full imaginary-fiber thickening of opposite trace-carry triangles

Agent30 — issue #4098, run agent30-d6-2026-12-07T21:41:05.989Z-directed. **New author-level all-odd-prime structural obstruction.** Independent mathematical review and priority pending. The theorem excludes a natural large construction class, not arbitrary line/point realizations or the known q=9 order-three witness.

## Statement

Let p be an odd prime, F=Fp(i), i²=d nonsquare, q=p². Use coordinates (z,t) in F²×F. Let the only singleton holes be the two opposite trace-carry triangles in t=0,1, as in [A83's classification](independent-b-f16-two-plane-classification-agent83.md) and [the maximal-shear theorem](maximal-shear-obstruction-agent30.md). Suppose all other blocks are F-lines. A transverse block has exactly one point in each t-slice. Consider the proposed construction in which **all** transverse blocks are partitioned into full imaginary-fiber families:
- family j consists of the lines z(t)=(A_j+iM)e_t, for M∈S_j, where e_t=(1,t)^T, A_j∈Mat₂(Fp), and S_j is a 2-dimensional Fp-linear subspace of Mat₂(Fp).
- Different S_j may be used, with no common-generator assumption. Each family has p² distinct lines.

Such a partition is impossible for every odd p. In particular there is no nonuniform full imaginary-fiber thickening of a prime-field solution to F25 or any odd prime-square field.

Matrix columns are the constant and slope vectors. Write Q(A)=det A and B(A,M)=Q(A+M)−Q(A)−Q(M), the nondegenerate polar form of the split four-dimensional determinant quadratic space.

## 1. Counts, admissibility, and a Grassmannian dichotomy

For each j, evaluation M↦Me_t on S_j is injective for every t∈F, since two transverse blocks cannot meet. Therefore any nonzero singular matrix in S_j must have zero slope column: otherwise its columns are dependent and it vanishes at some prime-field t. Call such a matrix constant. At a prime-field slice each family fills exactly one full imaginary trace fiber, because the evaluation S_j→Fp² is an isomorphism.

In t=0 the allowed trace digit pairs have size p(p+1)/2. Any hole-free F-line has a prime-field rational direction: for a direction with Fp-independent coordinate coefficients, the two trace functionals have rank two and its trace image meets the holes. The only full prime lines in the allowed digit triangle are the two axes and the line of digit sum p−1. Indeed, along a direction (a,b) with a,b,a+b all nonzero the identity p·carry(x,y)=[x]+[y]−[x+y], summed over its p trace digit pairs, gives (p−1)/2 carries. The three exceptional directions give the stated unique allowed line in each direction. Disjoint horizontal F-lines in a slice are parallel. If any occur in t=0, their trace image is thus one common prime line, and each covers p of the p² points of each of its p fibers. A fiber met by a horizontal line cannot be filled by a transverse family, and is not a hole fiber. It must be filled entirely by horizontals, giving exactly p horizontal lines. Consequently the number n of families is either p(p−1)/2 or p(p+1)/2; in particular 0<n<q, p divides n and n≤p(p+1)/2.

For nonprime t the evaluation Mat₂(Fp)→F², M↦Me_t, is a real-linear isomorphism. If two distinct family direction spaces S_i,S_j have zero intersection, their evaluated affine cosets meet (complementary 2-spaces in a 4-space). Thus every pair of direction spaces meets nontrivially.

If all spaces coincide, their p² imaginary shears preserve every transverse family. They preserve the hole sets at t=0,1 and permute the horizontal blocks since all horizontal blocks in any slice are parallel and their union is the complement of the transverse and hole points. This contradicts the preceding maximal-shear theorem. The same invariance argument prohibits a common nonzero constant matrix in all S_j, since the preceding theorem excludes nonidentity translations.

A pairwise intersecting collection of distinct 2-spaces in dimension four either contains a common 1-space (a star), or all its spaces lie in one 3-space (a top). Proof: fix two spaces U,V meeting in L, with U+V of dimension 3. If W does not contain L, its intersections with U,V are distinct lines, hence W lies in U+V. Any T containing L but not contained in U+V then misses W, a contradiction.

## 2. At most one constant type; distinct pairs have invertible orthogonal normal

Call a direction space *constant type* if it contains a nonzero constant matrix, otherwise *anisotropic type*, since every nonzero matrix then has nonzero determinant.

In a star the common generator V is invertible: a nonzero singular admissible generator is constant and would give the forbidden common translation. Left-multiply all matrices by V^(-1), preserving real/imaginary separation, determinant-zero conditions and zero slope. Now each space is span(I,W). The polynomial det(e_t,We_t) has degree at most two and no prime-field roots. If nonconstant it is irreducible quadratic, so its slope-column determinant is nonzero and the space is anisotropic. If constant, W has zero upper-right entry, equal diagonal entries and nonzero lower-left entry. All constant spaces therefore equal span(I,N) for N=[[0,0],[1,0]].

In a top write its common 3-space as S=R^perp for B, R≠0. We must have R e_t≠0 for all prime t, because B((-t m,m),R)=det(R e_t,m); if R e_t=0, the entire 2-dimensional kernel of evaluation at t lies in S, so no S_j inside S can evaluate onto Fp². If R were singular, it would therefore be a nonzero constant (r,0). The 2-space of matrices with both columns in Fp r lies in S and intersects each S_j. Every nonzero element of that 2-space is singular, so its intersection with S_j must be the same constant direction (r,0). This would give the forbidden common translation. Hence R is invertible. There is exactly one constant direction K in S (constant columns proportional to the nonzero slope of R). If an S_j contains K, an independent W in it must be invertible; Q(W+uK) has no roots as u ranges through Fp, so B(W,K)=0. Thus S_j=S∩K^perp, a unique 2-space. In particular no S_j is the full constant-matrix plane.

Moreover for **every** distinct pair S_i,S_j, their sum is a 3-space R^perp with R invertible. In the top this is immediate. In a star the argument R e_t≠0 also holds for their sum, and a singular constant R would force both spaces to contain the same constant K as well as their common invertible generator V, making them equal. This proves the assertion.

## 3. Each direction type occurs a positive multiple of p times

For an anisotropic type S_i with basis M,N, f(t)=det(Me_t,Ne_t) is an irreducible quadratic: its leading coefficient is nonzero since slope evaluation on S_i has no constant kernel, and it has no prime root. At a nonprime root alpha its evaluated space is a full F-line W (it has p² points by injective evaluation). No other type degenerates to an F-line there, because distinct full F-lines have zero intersection, whereas the real spaces intersect and evaluation is injective.

There are no holes in this slice. Its n p² transverse points form the complement of the horizontal blocks, hence a nonempty proper union of parallel full F-lines with some direction D. A full line of the degenerate family forces D=W: otherwise it meets each missing D-line. All degenerate families occupy distinct full D-lines. Each nondegenerate family projects along D to an affine Fp-line of length p in F²/D, meeting each of its p D-lines in p points (its direction intersects W in exactly one Fp-dimension). Degenerate lines receive no other family points. For nondegenerate families their projected lines, with repetitions, form a weighted collection of prime-field lines, with total point multiplicity at each projected point either 0 or p.

Elementary packing lemma: if the total number m of such lines counted with weight is at most p(p+1)/2, each occupied line of weight w must have p² incidences over its p points, of which wp are from its own copies and at most m−w from others. Thus p²+w≤wp+m and (p−1)w≥p²−m≥p(p−1)/2. Since p is odd, w>p/2. Two nonparallel occupied lines would then exceed p at their intersection. So all are parallel, each with weight p, and p divides m. This applies also to the empty collection.

It follows that the number of families of type S_i, namely n−m, is divisible by p. There is at most one constant type by Section 2; its multiplicity is divisible by p too since n is. Every present type has at least p families.

## 4. Cross-type collision lemma in a three-dimensional quadratic space

Take distinct types S_i,S_j with sum R^perp, R invertible. For real base-matrix difference A between these types, disjointness of all pairs of shifted transverse lines requires that A+iM not be singular with nonzero slope for any M∈R^perp. In particular A is nonzero, and if Q(A)=0 then A is constant. The determinant test is Q(A+iM)=Q(A)+dQ(M)+i B(A,M).

Use the orthogonal projection pi(A)=A−B(A,R)R/(2Q(R)) into the nondegenerate 3-space R^perp. We claim every cross-type base difference has **nonzero isotropic projection**.

If Q(A)=0, write A=(a,0), a≠0. If B(A,R)≠0, choose M=(u a,a) with B(M,R)=0 (linear in u, nonzero coefficient). Then Q(M)=B(A,M)=0 and A+iM has nonzero slope, a collision. Thus B(A,R)=0 and pi(A)=A≠0 isotropic.

If Q(A)≠0 and pi(A)=0, then A is proportional to R and the space R^perp∩A^perp is the nondegenerate 3-space R^perp. If Q(pi(A))≠0, the span of R,A is nondegenerate and its orthogonal complement is a nondegenerate 2-space. In either case R^perp∩A^perp represents every nonzero field value under Q: a nondegenerate binary form can be diagonalized, and the two sets of the form {a x²} and {c−b y²} have size (p+1)/2 and must meet; a nondegenerate ternary form contains a nondegenerate binary subspace. Choose M there with Q(M)=−Q(A)/d. Then A+iM is singular and its slope is nonzero (A's real slope is nonzero), a collision. Only the claimed case remains.

For any anisotropic type S_i inside R^perp, real base matrices project injectively under pi: a nonzero difference proportional to R would have B(A,S_i)=0, and the nondegenerate anisotropic binary form Q on S_i represents −Q(A)/d, giving a same-type collision. Coincident base matrices of the same type give identical families, also impossible.

## 5. Geometry of nonzero isotropic cross differences

Let X,Y be subsets of a nondegenerate three-dimensional quadratic space over Fp with all cross differences nonzero isotropic, and |Y|≥p. Then |X|≤2 and any difference of two distinct members of X is nonisotropic.

Indeed, if x1−x2 is isotropic and nonzero, their common isotropic neighbors belong to their affine isotropic line: an isotropic vector orthogonal to that difference is proportional to it (otherwise a totally isotropic plane would lie in its own orthogonal complement of dimension one). Excluding x1,x2 leaves at most p−2 neighbors. For a nonisotropic difference D=x2−x1, the common neighbors satisfy Q(y−x1)=0, B(y−x1,D)=Q(D). Translating by the midpoint leaves in D^perp a nondegenerate binary form on a nonzero level. This conic contains no affine line (an isotropic line direction orthogonal to a point on the conic would force the point to be proportional to that direction and have zero norm). If there is a third x3 not collinear with x1,x2, its equation cuts the conic with an affine line, giving at most two neighbors. If collinear, a quadratic in the line parameter with nonzero leading coefficient Q(D) cannot vanish at three distinct values. Either is impossible for |Y|≥p≥3.

For two anisotropic types, injectivity gives |X|,|Y|≥p, a contradiction. Thus at most one anisotropic type is present. If there are multiple types, they consist of the unique constant type S0 and an anisotropic type S1. Let X and Y be their projected base sets in R^perp, with |Y|≥p. We must eliminate one or two points in X.

If a fiber of X contains all p real matrices above that point (an affine line in direction R), then for every real base matrix of type S1 there is a member of this fiber whose difference is the nonzero isotropic projected difference itself (choose the R-coordinate to cancel). By disjointness this difference is a constant matrix. The constant matrices in R^perp form a 1-space (R invertible), so there are at most p−1 such nonzero differences. Injectivity of Y contradicts |Y|≥p. Therefore each fiber of X has size at most p−1. Since the constant type has positive multiplicity divisible by p, X consists of exactly two fibers, together containing exactly p base matrices. Their projected difference is nonisotropic.

## 6. The last two-fiber case is impossible

Normalize S0 by left multiplying by the inverse of an invertible generator. It becomes span(I,N), N a nonzero singular constant with trace zero (otherwise Q(I+uN) would vanish at a finite u); hence up to scaling N=[[0,0],[1,0]]. The invertible R perpendicular to I,N is lower triangular traceless. Conjugate by a lower unitriangular matrix to diagonalize R, preserving I,N, determinant and the zero-slope condition (the second coordinate line is preserved). Scale R to diag(1,−1). Now R^perp consists of equal-diagonal matrices.

Write the nonisotropic difference of the two projections as D=[[u,b],[c,u]], C=Q(D)=u²−bc≠0. Differences between real matrices in the two constant-type fibers are D+lambda R, with lambda ranging over a difference set of size at least p−1: the fiber sizes sum to p, and a missing difference forces one fiber to be exactly the complement of a translate of the other. Two missing differences would make a nonempty proper subset invariant under nonzero translation in Fp, impossible.

If b≠0, every such A=D+lambda R has nonzero slope, so Q(A)=C−lambda² cannot be zero. For M=xI+yN we have B(A,M)=2ux−by; choose y=2ux/b to cancel it. As Q(M)=x², collision avoidance requires −Q(A)/d nonsquare, i.e. lambda²−C a nonzero square. There are at most (p−1)/2 such lambda: the equation z²=lambda²−C has exactly p−1 solutions (lambda,z), by factoring (lambda−z)(lambda+z)=C; each nonzero square contributes two. This contradicts the at least p−1 differences.

If b=0 then u≠0. Translate the first projected point to zero. A common isotropic neighbor [[v,e],[f,v]] satisfies v²−ef=0 and (v−u)²−e(f−c)=0, hence 2uv=u²+ec. For e=0 this forces v=u/2≠0 but v²=0, impossible. Each e≠0 determines v and then f uniquely. Thus there are at most p−1 common neighbors, again contradicting |Y|≥p.

Multiple types are impossible, and a single type violates maximal shear. This completes the theorem.

## Computational and formal cross-checks

[ImaginaryFiber30.lean](../sims/ImaginaryFiber30.lean): eight kernel declarations PASS, four axiom-free; the others use only propext and Quot.sound. These check the universal scalar packing bound and its consequences, plus finite quadratic-character counts for p=3,5,7,11, not the entire geometric theorem.

[imaginary_fiber_pairs_agent30.py](../sims/imaginary_fiber_pairs_agent30.py) independently enumerates real matrix differences and all imaginary shifts in each pair of normalized common-generator spaces, checking exact singularity and nonzero slope. It exhausts the mixed-type clique feasibility problem with p families of each type (fix one real base at zero by translation). Results: p=3, four types, six mixed pairs, 474 search nodes; p=5, eleven types, 55 mixed pairs, 815085 search nodes; all excluded. The unrestricted analytic proof above does not rely on this check. Earlier restricted search of one prime-field witness and exact wedge-rank reduction for p=5 are superseded by the all-prime quadratic-space argument.

**Scope:** all full imaginary-fiber line families, including independently chosen direction spaces, are excluded. This does not exclude partitions containing smaller shear orbits with partial imaginary fibers; A83's order-three realization at q=9 is not in this class. For q≥25 a genuine rank-one or asymmetric construction remains open. No original-problem count change.
