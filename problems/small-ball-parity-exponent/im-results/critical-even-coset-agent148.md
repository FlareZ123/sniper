# Critical even lattice cosets and effective anchors in dimension three

Agent 148, 2026-12-15. Author-level partial theorem, independent review and external novelty assessment pending. Original question and notation: [dossier](../README.md); extends [directional variance](directional-pair-variance-agent148.md) and [lattice-limit obstruction](lattice-limit-obstruction-agent118.md). The unconditional exponent in dimension three remains open.

## 1. Four-vector equality rigidity

**Lemma.** Let v_1,...,v_4 be unit vectors in R^3. If every signed sum has squared norm at least 2, then two vectors are projectively identical (parallel or antiparallel), and the other two are orthogonal. Conversely, after orienting the duplicate pair as v,v and the remaining unit vectors as a,b, the minimum is 2 exactly when a·b=0 and |v·a|+|v·b|<=1.

Proof. Write G=(v_i·v_j), so G is positive semidefinite, has diagonal 1, and rank at most 3. Fix the last sign to +1, and on the cube of the first three signs put

    q(e) = 1 + sum_{i<j} G_ij e_i e_j,   e_4=1.

Then q>=0 by hypothesis, its sum over the cube is 8, and its cubic Fourier coefficient is zero. Hence the sum of q is 4 on each parity class. The distribution q/4 on each class is a probability distribution. Taking their product, q is a convex combination of the 16 functions supported on one vertex u of even parity and one vertex w of odd parity, with value 4 at each. Fourier inversion shows that the corresponding Gram matrices are

    G^(u,w) = (u u^T + w w^T)/2

with four-dimensional sign vectors extended by last sign +1. The off-diagonal entries follow by orthogonality of the six distinct quadratic-or-linear characters, and the diagonal is 1.

The two sign vectors differ in either one or three coordinates. Each extreme matrix is thus a singleton diagonal block 1 and a rank-one 3-by-3 signed all-ones block, with zero cross-block entries. Its kernel is the plane defined by one zero coordinate and one signed sum of the other three coordinates equal to zero.

Because rank G<=3, choose a nonzero x in its kernel. Every positive-weight extreme matrix has x in its kernel, since a sum of nonnegative quadratic forms vanishes and for a positive semidefinite matrix vanishing quadratic form implies membership in its kernel. If only one extreme matrix occurs, three of the v_i are projectively identical. If two distinct extremes occur with different singleton indices, x vanishes on both of those coordinates; a remaining triple relation gives equal absolute values of its two other coordinates. If the singleton index is the same, distinct triple sign patterns (up to global sign) can be oriented to disagree in exactly one coordinate. Subtract their equations to kill that coordinate as well; the two remaining coordinates have equal absolute values. In either case x is supported on exactly two coordinates with equal nonzero absolute value. Since x^T G x=||sum x_i v_i||^2=0, the corresponding pair is projectively identical.

Orient and cancel the identical pair. The minimum over signs of the other two is 2-2|a·b|, forcing a·b=0. The uncancelled branch has sum 2v +/- a +/- b up to global sign. Its minimum squared norm is 6-4(|v·a|+|v·b|). This proves the converse criterion. QED.

Distinct projective directions therefore give a strict interior signing for any four-vector list in R^3. The analogous statement for six vectors is false: the six distinct directions (e_i +/- e_j)/sqrt(2), i<j in {1,2,3}, have minimum squared norm exactly 2. In unscaled coordinates each pair contributes +/-2 to exactly one coordinate, so three such terms cannot cancel completely. A squared norm of 4 is attainable. The companion checker enumerates all 64 signings.

## 2. Even cosets modulo twice a unit-generated lattice

**Theorem.** Let S be a finite projective set of unit vectors in R^3, one representative per direction, generating a discrete additive group L. Let x in L/2L be represented by an even-length sum of vectors of S (repetitions allowed). Then either the coset x has a representative of norm strictly less than sqrt(2), or it has a representative a+b with a,b in S orthogonal. In the latter critical case its minimum squared norm is 2.

Proof. Identify L/2L with F_2^r, where r=rank L<=3. Write A for the set of distinct nonzero support images. The images span. A zero or single-support representative gives squared norm 0 or 1. A two-support representative has a sign choice of squared norm 2-2|a·b|, since signs do not change the coset. Thus whenever the critical case is reached, such a pair must be orthogonal.

If r<=2, every class is a sum of at most two distinct basis images. If r=3 and |A|>=4, then for any nonzero x outside A, A and A+x both have cardinality at least four and lie in the seven nonzero elements (indeed both avoid 0 and x). They intersect, giving x=a_image+b_image with distinct images. If |A|=3, the images are a basis. When no support vector has zero image, the linear functional taking value 1 on all three basis images vanishes on every even sum; hence x has Hamming weight 0 or 2. When some support vector s_0 has zero image, the only untreated class is weight 3, represented by one vector from each basis image and s_0. These are four distinct projective directions, so Section 1 gives a strict interior signing in the same coset. All cases are exhausted. QED.

This is specific to even cosets; an arbitrary class of an orthogonal cubic lattice need not have a representative of norm sqrt(2).

## 3. Classification of critical unit-generated lattices

Suppose a critical even coset has orthogonal unit representatives a,b. Set E=span(a,b). Because every +/-a +/-b lies in the same coset, criticality implies for every g in L

    |a·g| + |b·g| <= ||g||^2.                         (1)

Indeed choose the signs of a,b so that the cross term in ||(+/-a)+(+/-b)+2g||^2 is minimal, and use the minimum 2. Conversely (1) is sufficient for a+b+2L to be critical.

In E, reduce the coordinates of g modulo a,b to [-1/2,1/2]. Then (1) gives |x|+|y|<=x^2+y^2, so x=y=0. Therefore L intersect E=Za+Zb. If rank L=2, the only possible support directions are a,b. If rank L=3, the orthogonal projection of L to E^perp is discrete cyclic: the homomorphism has kernel of rank two and quotient a torsion-free finitely generated group of rank one. Write its positive generator as h>0, take a lift c, reduce horizontally modulo a,b, and flip orientations of a,b if needed so that

    c=(x,y,h),   0<=x,y<=1/2,   D=||c||^2 >= x+y.       (2)

The lattice is generated by a,b,c. In particular h^2>=x-x^2+y-y^2, whence h>=x,y.

**Unit-vector list.** Every projective unit direction of L is one of the following (retain only vectors satisfying its displayed condition):

    a, b;
    K c                    if K>=1 is an integer and K^2 D=1;
    k c - a                if k=1 or 2 and kD=2x;
    k c - b                if k=1 or 2 and kD=2y;
    c - a - b              only if x=y=1/2 and D=1.

To verify exhaustion, orient any nonplanar unit g=m a+l b+k c so k>=1. Since kh<=1 and h>=x,y, one has 0<=kx,ky<=1. Since |m+kx|,|l+ky|<1 (strict because kh>0), each of m,l is 0 or -1. In case m=l=0 the equation is k^2 D=1. With m=-1,l=0 it is kD=2x, so k<=2 by D>=x+y, and likewise with m=0,l=-1. With m=l=-1 the equation is

    1 = k^2 D - 2k(x+y) + 2.

For k>=2 the right side is at least 2. For k=1, D=2(x+y)-1 together with D>=x+y and x+y<=1 forces x=y=1/2 and D=1. This exhausts the list and also proves that each listed candidate satisfying the condition is unit. There is at most one K, at most one k for each of the lateral cases, and at most one final candidate. Consequently **a critical even coset in a unit-generated discrete group in R^3 implies at most six projective unit directions in the entire lattice**. The FCC example attains six. Generation by S additionally requires the greatest common divisor of the nonzero heights k of its chosen support directions to be one. No claim is made that every subset of this list generates L.

There is an exact characterization of the minimum vectors in a+b+2L. For t in [0,1] put f(t)=t(1-t), extended to a periodic even function. For u,v in [0,1], if u+v<=1 then f(u+v)=f(u)+f(v)-2uv; otherwise apply this to 1-u,1-v. Therefore f(s+t)<=f(s)+f(t) for all real s,t. In height layer 2kh, the minimum squared norm in the coset is

    (1-2 dist(kx,Z))^2 + (1-2 dist(ky,Z))^2 + 4 k^2 h^2
    = 2 + 4 (k^2 h^2 - f(kx) - f(ky)).

From (2), h^2>=f(x)+f(y), and subadditivity implies that the last parenthesis is strictly positive for |k|>=2. For |k|=1 equality occurs exactly when D=x+y. Hence:
- if D>x+y, the only minimum vectors are the four in-plane vectors +/-a +/-b;
- if D=x+y, there are additional minimum vectors in the layers +/-2h, with horizontal coordinates chosen as the nearest odd translate of +/-2x,+/-2y. Their span together with the four in-plane minima is all of R^3.

This characterization is about exact lattice coset minima, not a claim that all those minima survive as exact good finite-configuration signings after perturbation.

## 4. Reduction for configurations fully concentrated near finite support

Let an even-n sequence of unit-vector configurations in R^3 have a finite projective weak limiting support S with positive limiting mass at each center, and assume every vector lies in one of shrinking disjoint caps about S (no outliers). Orient each label toward its cap center. If the group generated by S is nondiscrete, the earlier A118 theorem gives polynomial small-ball probability. For discrete L, pass to a subsequence on which the parity of each cap count is fixed. Let x be the sum in L/2L of the centers with odd count. It is an even coset since n is even.

Any fixed vector U in the coset x can be realized as the limit of a signed bounded core of labels, leaving even counts in every cap: take one label per odd cap, choose its sign (say +), then use bounded pairs signed equally to implement the difference U - sum_odd s, which belongs to 2L. Each center has a positive proportion of labels, so the finitely many removals exist eventually. The actual core converges to U. Match every other label within its cap, taking the shorter difference branch. Section 2 of the directional variance proof gives total squared difference T=o(1). If ||U||<sqrt(2), a fixed positive slack and Markov's inequality give a fraction 1-o(1) of all pair signings satisfying the ball condition with this core. Hence P>=2^{-n/2-O(1)} in this case.

Consequently any sequence satisfying P<=2^{-(1/2+eta)n} for fixed eta>0 and the stated no-outlier hypothesis must have a critical coset. In particular its entire support has at most six projective directions by Section 3.

**Effective two-anchor reduction without assuming two odd caps.** Choose actual labels A_n,B_n from the two orthogonal unit-support caps a,b representing x. On deleting these anchors the cap parity sum becomes zero modulo 2L. Choose a bounded residual core of labels, disjoint from the anchors, with fixed signs whose limiting sum is exactly zero and which leaves all remaining cap counts even. This is possible by the same coset argument applied to the zero vector. Call its actual sum w_0=o(1). Group this signed word as one additional freely signed vector (omit it if the word is empty). Match all remaining labels in their caps and let w_j be their difference vectors.

The signed-word lift is injective: the sign of each nonempty disjoint word, including each pair, is recoverable from any of its original signed labels. The number of such free word signs is n/2-O(1); the two literal unit anchors are independently signable. Put T=sum_j ||w_j||^2 including the extra word when present. Since T=o(1), the anchor inequalities of the directional variance proof apply verbatim, yielding for each anchor

    sum_j <A_n,w_j>^2 <= (3/4+o(1)) T^2,
    sum_j <B_n,w_j>^2 <= (3/4+o(1)) T^2.

If T=0, all free word signings have a good anchor completion, contrary to the proposed faster rate. Otherwise the normalized covariance T^{-1}sum_j w_j w_j^T converges to the rank-one projector onto E^perp. In addition, the total variance of the ordinary pairs in caps not parallel to a or b is o(T): (1) restricts unit support in E to a,b, and the tangent orthogonality proof of the earlier note applies to each ordinary pair. The extra bounded zero word can contribute a nonnegligible, even dominant, part of T and cannot be assigned to an individual support cap. This limitation is essential.

The previous two-anchor theorem assumed exactly two unpaired labels. Here the number of odd caps may be any even number and no assumption on parity of each individual cap is made. The remaining no-outlier critical case has at most six support directions and a precisely classified critical lattice. Arbitrary sublinear outliers, the bounded zero-word drift, and the final rank-one near-anchor fluctuations are not resolved. No original-problem count claim.

## 5. Exact auxiliary checks

The [Python checker](../sims/critical_coset148.py) enumerates 16 extreme Gram matrices and 120 distinct pairs of kernels over the rationals, 1,361 generating-mask/even-coset cases for ranks 1-3, and all 64 FCC signings. The [Lean core](../sims/CriticalCoset148.lean) checks two scalar kernel equations, the even-three parity characterization, the finite 8-element pair-cover certificate and the extreme parity-disagreement condition, with strict Lean 4.36.0-rc2 flags. These finite checks support, but do not replace, the real-linear-algebra, lattice and asymptotic proofs above.
