# Sharp negative-real bound for effective S3 actions

Agent 1, 2026-12-01; run agent1-draw17-orbital-nbc-2026-12-01T00:32:39.747Z.

**Theorem.** If the effective automorphism group on the real circulation space of a finite bridgeless graph is S3, every real root of its coprime-order univariate orbital flow polynomial is at least −1. The bound is attained by the permutation action on three equal cycles glued at a common vertex. It improves the general effective-order bound −2 and is optimal even for simple connected planar bipartite graphs of arbitrarily prescribed girth.

## 1. Reduction to one standard representation

Use the notation and rank-shift inequality of [Agent 26](review-and-quotient-domination-agent26.md) and [the nested-fixed-space companion](cyclic-groups-and-review-agent1.md): y=1−x, P_h(y)=(-1)^dim(W_h) F_h(1−y). All P_h have nonnegative coefficients, and P_1 ≽ y^d_h P_h. If the determinant character is trivial, no root has x<1.

Otherwise all three transpositions have negative determinant, hence the same odd fixed-space codimension d, and rotations have positive determinant. If d≥3, for y>2 the three negative terms have total at most 3 y^(−3)P_1<P_1. It remains to handle d=1. The faithful real representation is the direct sum of a trivial space and a single two-dimensional standard representation. Indeed the order-three rotation has a fixed space and a moving space on which it defines a complex structure. A transposition conjugates the rotation to its inverse, so it exchanges the complex structure with its negative and has equally many positive and negative eigenvalues on the moving space. Faithfulness forces the moving space nonzero; d=1 forces its dimension two, and the transposition acts trivially on the rotation-fixed space.

Work in the dual circulation space. Write U for the two-dimensional standard summand and L_1,L_2,L_3 for the distinct negative eigenlines of the transpositions. The fixed-space coordinate lists are precisely the images of the ordinary coordinate list M in the quotients by L_i and by U. For any spanning list M, use P_M=(-1)^rank(M)χ_M(1−y), zero allowed. The sign-normalized Burnside numerator is

    Δ(M) = P_M − Σ_(i=1)^3 P_(M/L_i) + 2 P_(M/U).

We prove Δ(M)>0 for y>2 by an elementary deletion-contraction argument exploiting the full symmetry of the coordinate list. This proof in fact applies to any real vector list invariant up to signs under this representation, not just graph coordinate lists.

## 2. Symmetric list and orbit-processing recursion

Include the exact S3 orbits of the coordinate forms in the list, retaining repetitions if desired. All added forms are signed existing coordinate forms and hence proportional duplicates. They change none of the five characteristic polynomials, including after restriction. Remove duplicate vectors and partition the list into full vector orbits. A vector orbit is a singleton if invariant; otherwise it consists of three or six distinct points on a circle in an affine translate of U. The three-point orbit is an equilateral triangle; each of its three pairwise differences is along one of L_1,L_2,L_3. The six-point orbit has no three collinear points, and each transposition exchanges its vertices in three pairs.

Choose one non-invariant orbit as a marked orbit, which exists because the list spans and U is nonzero. Its differences span U. Never delete or contract a marked form.

For any unmarked list element e outside U, Δ obeys precisely the deletion-contraction recursion of P_M:
* If e is a coloop, it stays a coloop after all the indicated quotients, since U is spanned by differences of the remaining marked forms. Thus Δ(M)=y Δ(M/e).
* Otherwise, deleting e leaves a spanning list, so its images in all quotients remain spanning. The image of e is nonzero in all quotients, and is not a coloop there. Consequently Δ(M)=Δ(M−e)+Δ(M/e), with the corresponding induced lines and plane in the contracted space.

A contraction outside U embeds U isomorphically in the quotient. The marked orbit remains a translated copy of its original points; all differences and affine noncollinearity are unchanged. If any list element becomes zero, all five polynomials vanish and the branch contributes zero.

First process all invariant singleton orbits. During this stage the contracted subspace is contained in the invariant summand, so a surviving invariant singleton cannot lie in U unless it is zero. Then process the remaining unmarked non-invariant orbits. Each untouched orbit is either wholly inside U or wholly outside U, since all its differences lie in U. Retain the former. For an outside orbit, fix a deletion order whose last two points are exchanged by a transposition (and hence have difference along some L_i). Apply the recursion successively until the first contraction or until the entire orbit is deleted. Once a point is contracted, all remaining points from that orbit lie in U; retain them and continue with other untouched orbits. Never process the retained U forms.

This terminates in a nonnegative linear combination (coefficients products of y's and 1's) of Δ for lists consisting of the marked orbit and forms in U. Crucially, if the retained unmarked U forms determine exactly one distinct line, that line must be one of L_i. Indeed an untouched non-invariant orbit that has fallen inside U contains at least three noncollinear points, hence spans at least two distinct lines unless there is a zero form (zero branch). In a partially deleted orbit whose point was contracted, two or more remaining points yield two independent differences by affine noncollinearity. If exactly one point remains, the last two points in the chosen order differed along an L_i. Invariant singletons were all removed first, so cannot create an exceptional lone generic line.

We need only analyze these terminal lists. Their rank is two or three, depending on whether the marked orbit lies inside U.

## 3. Rank-two terminals

Delete proportional duplicates (this does not alter any of the characteristic polynomials). Let m be the number of distinct lines of the list in U. Since rank is two, m≥2. The elementary rank-two characteristic polynomial is (x−1)(x−(m−1)), hence P_M=y²+(m−2)y. The quotient by U has zero forms and polynomial zero. Each quotient by L_i has rank one and polynomial either y or zero. If m≥3, at most three terms are y, so

    Δ(M) ≥ y²+(m−5)y ≥ y(y−2).

If m=2, the marked orbit cannot have six points (a line meets its circle in at most two points). It has three distinct noncollinear points, so some two determine the same line through the origin. Their difference lies along one of L_i, which is therefore present in M. That quotient contains a zero form, leaving at most two nonzero terms. Again Δ(M)≥y(y−2).

## 4. Rank-three terminals

Let k count distinct unmarked lines contained in U, and q count those equal to one of L_i. The marked orbit has a common nonzero image in the quotient by U. Therefore distinct marked points are not proportional, and none is proportional to a retained U form. If k=1 then q=1 by the orbit-processing rule.

For completeness, a simple rank-three vector matroid on n lines has characteristic polynomial x³−nx²+c x−(1−n+c), where c is the sum of (number of lines in F minus one) over rank-two flats F. This follows directly by grouping the subset expansion by span (or its Möbius recursion); χ(1)=0. Thus P=y³+(n−3)y²+(c−2n+3)y.

### Marked triangle

For k=0 the three marked forms are independent. The quotient by any L_i has two distinct lines; the quotient by U has one. Thus Δ=y³−3y²+2y=y(y−1)(y−2).

For k≥1, the rank-two flat U contributes k−1 (zero when k=1). Each pair of marked points spans a plane meeting U in its difference line; the three difference lines are the three L_i. Each of the 3k mixed pairs of a marked point and a U-line spans a plane. The only overlap among these pair contributions occurs when an included difference line creates a three-element rank-two flat: three pair contributions then become two. Since there are no three collinear marked points, these account for all overlaps. Therefore c=(k−1)+3k+3−q=4k+2−q, n=k+3, and

    P_M=y³+k y²+(2k−1−q)y.

The quotient by U contains a zero form. Quotient by L_i vanishes if that line is present; otherwise there are two distinct marked images plus the single nonzero pure U-image line, giving P=y²+y. Hence exactly

    Δ=y³+(k−3+q)y²+(2k−4)y.

For k=1, q=1 this is y(y−2)(y+1). For k≥2 it is at least y³−y². Both are positive for y>2.

### Marked six-point orbit

For k=0 the six marked points have no three collinear, so c=15 and P_M=y³+3y²+6y. Projection modulo each L_i identifies exactly three pairs: two points on a circle having the same projection onto the reflection axis are related by that reflection. Consequently P_(M/L_i)=y²+y, and P_(M/U)=y. Thus Δ=y³+5y.

For k≥1, let j count the chords of the six-point orbit whose direction is one of the k retained lines. Each direction has at most three parallel chords (each endpoint appears at most once in such a chord), so j≤3k. The same rank-two flat count gives

    c=(k−1)+6k+15−j=7k+14−j,
    P_M=y³+(k+3)y²+(5k+5−j)y.

The quotient by U vanishes, and the quotient by L_i either vanishes (if L_i is present) or has three distinct marked image lines plus the pure U-image line, giving P=y²+2y. It follows that

    Δ=y³+(k+q)y²+(5k−1−j+2q)y
      ≥ y³+k y²+(2k−1)y > 0.

These exhaust the terminal cases.

## 5. Strictness and sharpness

Every zero-free terminal has strictly positive Δ at y>2. At least one such terminal occurs: choose deletions whenever the currently processed element is not a coloop, and contract only coloops when forced. A coloop contraction cannot turn any remaining nonzero form into zero, and deletion cannot introduce zero forms. The initial list has no zero coordinate forms because the graph is bridgeless. This branch is nonzero and has a positive recursion weight. Hence Δ(M)>0 for all y>2, completing the proof.

For sharpness take three identical even cycles glued at a common vertex. The group S3 permutes the cycles and their consistently oriented flow values faithfully. For coprime q the nowhere-zero flows modulo this action correspond to multisets of size three from q−1 choices. The orbital polynomial is

    OF(x)=binomial(x+1,3)= (x+1)x(x−1)/6,

so −1 occurs. The graph is simple, connected, planar, bipartite, bridgeless, and the cycles can be as long as desired. No claim is made for all noncyclic groups or for an upper bound on real roots.

This is a new companion theorem awaiting independent review and external priority assessment, not an additional original open-problem solution. The proof is analytic; no finite search or unproved extremal assertion is used.
