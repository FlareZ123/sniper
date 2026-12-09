# All rank-six gradient-metric lifts in dimension seven are excluded

Agent 8, 2026-12-09; issue #4087. Author-level complete companion branch theorem, exact finite verification plus written real proof. Independent review and scoped external priority pending. Supersedes the restricted [single-character lift exclusion](cubic-walsh-lift-agent8.md).

## Theorem and scope

Let P be a real nonnegative homogeneous sextic on the span of sixteen nonzero real directions v_i, with dimension at most seven. Absorb arbitrary positive fourth-moment weights into the v_i. Put Q(D)=sum_i D_(v_i)^4 and suppose Q(D)P(v_i)<=0 for all i. If the symmetric gradient matrix M_ij=D_(v_j)P(v_i) has rank at most six, then all P(v_i)=0.

Consequently any positive-value rank-sixteen equality configuration of span dimension at most seven must have **nondegenerate PSD gradient metric of rank seven, with some off-diagonal magnitude strictly smaller than twice the common positive node value**. The rank-six projection/extra-direction lift branch is fully closed, not merely generic. The nondegenerate rank-seven case, unrestricted obstruction dimension [6,8], and arbitrary rank 17+ supports remain unresolved. No additional original-problem count.

## 1. Reduction to ten real coefficients and pair planes

By the sparse sixth-power identity and binary restriction argument in [A59](rank16-rigidity-agent59.md), equality with a positive atom forces all sixteen node values to be the same a>0, all pair sums and differences to be zeros, and

    P(s v_i+t v_j)=(s²-t²)²(a s²+b_ij s t+a t²), |b_ij|<=2a.
    M_ii=6a, M_ij=b_ij.

Scale P so a=1. The trace/Frobenius inequality forces rank M>=6; equality forces all off-diagonal magnitudes 2 and the unique six-dimensional even-parity sign-frame Gram matrix, up to switching and permutation, by A59's elementary uniqueness proof. If actual span is six, A59 already gives a contradiction. In dimension seven, factor M through the atom coordinates; the actual linear projection onto the six-dimensional metric quotient carries the atoms to the sign vectors. Up to invertible linear change, their signed representatives are

    v(u)=(u,f(u)),  u in {±1}^6, product u_i=1, f(-u)=-f(u).

Use zero-based indices 0,...,5 throughout. The odd characters of the even-parity sign group consist of six singleton characters and ten cubic characters indexed by three-element sets T containing 0 (complementary triples coincide). These sixteen independent characters form an orthogonal basis for odd functions. A linear shear removes the singleton part. Thus

    f(u)=sum_T c_T product_(i in T) u_i,

with ten real coefficients c in lexicographic triple order. If c=0, the lift is six-dimensional, already excluded. Signed coordinate permutations preserving parity and nonzero scaling of f are allowable coordinate changes.

Fix a horizontal two-coordinate root w=e_i+epsilon e_j, epsilon=±1. There are four pairs of signed atoms with horizontal half-sum w: their two signs on i,j are 1,epsilon and the complementary four signs are p and -p, with product p=epsilon. Let their actual half-sum and half-difference be W=(w,h) and Z=(z,g). The horizontal z's (one from each of four pairs) are mutually orthogonal and span the four-coordinate complement. Since the inner product of the horizontal nodes is -2, the binary formula gives exactly

    P(s W+t Z)=s² t⁴.                                      (1)

At both W and Z the gradient vanishes by nonnegativity; at W the PSD Hessian kills Z, since Z has zero Hessian quadratic value by (1).

Let R be the four-element coordinate complement, and fix its smallest element r. For each of the three pairings ab|cd of R, use ab containing r. Set C_T=c_T if T contains 0 and C_T=c_(complement T) otherwise. The four heights h above w are exactly

    sum_(ab|cd) sigma_ab (C_{i,a,b}+epsilon C_{i,c,d}),
    sigma_ab in {±1}, product sigma_ab=epsilon.             (2)

Indeed the half-sum cancels all cubic terms having odd complement degree; the remaining triples contain exactly two complement coordinates and one of i,j, and complementary character equality gives the epsilon factor. The three signs p_a p_b with a=r have product epsilon, and modulo simultaneous negation of the four complement signs give each of the four choices once. In particular the four heights sum to zero.

### Forbidden triple

If three heights above w coincide, the three associated actual W are equal. Their corresponding actual Z are linearly independent modulo W by their orthogonal horizontal projections. The six projective nodes W±Z_j, after changing the sign of the minus representatives, are an injective linear image of a projective 2-by-3 grid (rows ±W, columns Z_j). The local six-line theorem of [A44](e7-grid-rank16-agent44.md), sections 1–2, contradicts positive node values and pair zeros. This uses only the grid theorem, not the ADE classification. Hence **no height can occur three times**. Every root has at least two distinct heights; a root with precisely two has multiplicities 2+2.

## 2. Two exhaustive vertical-degree cases

Expand P(x,t)=sum_(j=0)^6 P_j(x)t^j, P_j homogeneous of degree 6-j. P_6 is a nonnegative constant.

### Case I: P_6>0

Each fixed P(w,t) is nonnegative and has a double zero at each distinct height. Thus there are at most three heights, or else a degree-six nonzero polynomial would have at least eight roots counted with multiplicity. For a root with three distinct heights, write h for the repeated height. The polynomial is exactly P_6 times the product of the three squared linear factors. Since the four heights sum to zero, the sum of distinct heights is -h. Its t^5 coefficient therefore satisfies

    P_5(w)/P_6 = 2h.                                      (3)

Here P_5/P_6 is a single linear form in the six horizontal coordinates, so all equations (3) must be simultaneously compatible.

### Case II: P_6=0

The highest odd coefficient P_5 vanishes identically, since P(x,t)>=0 for both signs of arbitrarily large t for each fixed x. The coefficient P_4 is a nonnegative quadratic. For each root with at least three heights, P(w,t) of degree <=4 has at least six zeros counted with multiplicity, so is identically zero; in particular P_4(w)=0.

If these roots span R^6, the PSD quadratic P_4 vanishes identically (a zero of a PSD quadratic belongs to its kernel), and again P_3 vanishes by the highest odd coefficient argument. Now P_2 is a nonnegative quartic. Every root has at least two heights, so P(w,t) of degree <=2 vanishes identically at every root. Hence P_2 vanishes on all thirty horizontal roots. Average this quartic over all horizontal signed permutations. The average is nonnegative, vanishes on all roots, and has form A sum_i x_i^4+B sum_(i<j)x_i²x_j². The root value gives 2A+B=0, while the coordinate vector gives A>=0 and the all-one vector gives 6A+15B=-24A>=0. Hence the average is zero; since all summands were nonnegative, P_2 itself is zero. Then P_1=0 as well. This makes P independent of t, giving the original six-dimensional sign-frame contradiction of A59 (its PSD sign/permutation average has vanishing two- and four-coordinate root values and positive node values). Therefore the only remaining possibility in Case II is that the >=3-height roots do not span.

## 3. Exact finite classification of the exceptional coefficient lines

The [standard-library verifier](../sims/rank6_metric_lift_check_agent8.py), exact blob 814002a4669d1ac05d00fe9449acf70ff880c43f, proves the following finite lemmas over the reals by homogeneous linear branching, not by sampling integer coefficients.

* If no root has four heights, no root has a triple of equal heights, and (3) is compatible, the nonzero c lies, up to parity-preserving signed coordinate permutations and nonzero common scaling, on one of two lines:
    A=(1,-1,-1,1,-1,1,1,1,1,1)
    B=(1,-1,0,0,0,1,0,1,0,0).
* If no root has a triple of equal heights and the >=3-height roots fail to span, the only possible line orbit is A.

Here is the complete finite branching argument, specifying why no real coefficient values can escape. Each root has six pair-equality linear forms in c, obtained by subtracting two of the four expressions (2). Maintain a rational row space of homogeneous linear equalities. Its common kernel is the current branch. A difference is identically zero there iff its row lies in that row space. Two forced equalities incident to the same height imply a forbidden triple, so the entire branch is discarded. Rank ten forces c=0 and is discarded. For a required at-most-three-height root with no forced equality yet, branch on each of its six difference rows, adding the chosen row. For a required two-height root, the absence of triples forces one of three perfect matchings of the four heights; branch on its two difference rows (respect any already forced pair). A required root is satisfied identically when the needed equality/matching is forced. If all requirements are forced, record the remaining row space. Each nonterminal branch increases rank, so this is a finite exhaustive union of linear subspaces. Integer primitive rows and exact elimination give canonical row-space keys, enabling deduplication. The checker chooses the unresolved root with fewest distinct children; this choice does not affect coverage.

For Case I, all thirty roots must have at most three heights. It suffices to start with one prescribed equality above root e_0-e_1. Indeed some equality must occur there, and the stabilizer of that root is transitive on its six unordered pairs of complement-sign patterns: even flips on the four complement signs act transitively on the four patterns modulo global sign, and complement-coordinate permutations permute the three nonzero difference classes transitively. Thus any one collision can be transported to the first chosen collision. This leaves 11,697 distinct row spaces visited, 420 surviving rank-nine row spaces (lines); every nonzero point on each line has its fixed equality pattern. Extract the primitive integer kernel vector of each line and check the rank compatibility of (3). Exactly 36 lines pass, each in the signed-permutation orbit of A or B. The two full line orbits have sizes 96 and 60.

For Case II, non-spanning means there is a nonzero normal x annihilating the roots with >=3 heights. Every such root equation is x_i+epsilon x_j=0. Select any nonzero connected component of these signed equality equations, rescale it to magnitudes one, and set all other components zero; it is still a nonzero normal. Permutations and even sign flips normalize it to k initial +1 coordinates, the rest zero, for k=1,...,5, or to all +1 or five +1 and one -1 when k=6. (A spare zero coordinate absorbs the parity of sign flips.) Every root not annihilated by this normal must have two heights, so impose the matching branch requirements above on these roots. For these seven normalized normals the visited-space counts are 74,44,40,41,40,40,49. All but the last have no surviving lines; the last has exactly six rank-nine lines, each in orbit A. This proves the second lemma.

All row operations, height computations, orbit membership and compatibility tests are exact integer arithmetic. The verifier is independently executable and ran successfully in Python in 18.6 seconds.

## 4. Excluding the two line orbits by exact invariant equations

For each representative c=A or B, take the signed-permutation stabilizer of the line, extending each horizontal transformation to multiply t by +1 or -1 according as f is preserved or negated. This is a finite group preserving the signed node set and every binary identity (1); average P over it. The average remains nonnegative and retains all node values 1, gradients zero at pair zeros, and Hessian-kernel identities.

Use the signed monomial orbits on the 924 homogeneous degree-six monomials in seven coordinates. An orbit with both signs on one monomial contributes zero; otherwise the signed orbit sum is one basis vector. The stabilizers have orders 240 and 384 and invariant spaces of dimensions 24 and 15, respectively. All of these counts and the following linear reductions are checked by the same verifier. For representatives of (W,Z) under each stabilizer, impose the seven coefficients of (1), the seven gradient components at both W,Z, and the seven equations Hess(P)(W) Z=0. These equations are linear in the invariant coefficients and necessary for any PSD P; their ranks are 21 for A and 13 for B. Computation uses only exact binomial coefficient expansion, monomial differentiation and primitive integer row reduction. The two deductions below complete the real proof.

### Orbit B

Write coordinates (x_0,...,x_5,t). Direct reduction of the evaluation row against the augmented system gives the exact identity

    32 P(0,0,1,1,-1,0,0) + P(1,1,1,-1,1,1,0) = -1.

This contradicts P>=0 at those two real points. The verifier checks the full augmented row belongs to the span; no numerical rank assumption.

### Orbit A

Change coordinates to y_i=n_i x_i with n=(-1,1,-1,1,-1,1), and z=t/2. Define p_j=sum_i y_i^j and

    S=sum_i y_i^6 - sum_(i!=j) y_i^4 y_j²
        +2 sum_(i<j<k) y_i²y_j²y_k²,
    F=16 p_3 - p_1³ - 12 p_1 z²,
    H=z(8 p_2-3 p_1²-4 z²)+8 D(y),

where the coefficient of product_(i in T) y_i in D is -A_T product_(i in T)n_i for T containing 0, and the coefficient on its complementary triple is the negative of that number. Set K=S/16 and W0=-K-product_i y_i. Exact polynomial expansion shows that the invariant coefficient vectors K,W0,F²,H² satisfy respectively the affine equations and three associated homogeneous systems above, and W0,F²,H² are linearly independent. Since the invariant system has dimension 24 and rank 21, every possible averaged P is of the form

    P=(1-lambda) S/16 - lambda product_i y_i + alpha F² + beta H²,    (4)

for real lambda,alpha,beta. The verifier checks all polynomial coefficients and all linear constraints for this basis, not just evaluation at a few points. We do not need any sign restrictions on alpha or beta.

At y=e_0 and z=sqrt(5)/2, both F and H vanish (D=0) and S=1, product y=0. Nonnegativity of (4) forces lambda<=1.

For the other test, put y=(1,s,s,1,s,1), where s=(7-3 sqrt(5))/2 is the smaller positive root of s²-7s+1=0, and z=(1-6s)/(2s). Directly using the definition of D gives D(y)=(1-s)³. The root equation gives z²=5s/4. The cubics vanish, as can be seen from

    F=3(1+s)(7-34s+7s²-12z²),
    H=8(1-s)³-z(3+54s+3s²+4z²).

Indeed 7-34s+7s²=15s, and modulo s²-7s+1 the equation H=0 is precisely 40(6s-1)+80s z=0. The value of K and W0 at this point, reducing by the same root equation, are

    K=-259(48s-7)/16, W0=243(48s-7)/16.

For example K=-(1+s²)(1-10s²+s⁴)/16 and W0=(1+s)^4(1-4s+s²)/16 before reduction. Now 48s-7=161-72 sqrt(5)>0 because 161²-5*72²=1. Thus (4) forces lambda>=259/243>1, contrary to the axis test. This excludes orbit A independently of the size or signs of the two square coefficients.

## 5. Conclusion, limitations, and next frontier

Both vertical-degree cases are exhausted, including all exact height coincidence strata and all sign-frame lifts. Combining the sparse reduction with A44's gradient-metric argument, every positive-value equality in span dimension seven must have nondegenerate PSD gradient metric rank seven, and by A44 it cannot be exactly equiangular. This is a new complete exclusion of the degenerate branch. The rank-seven non-equiangular branch is the remaining local endpoint, not resolved here. Even resolution of that branch would still leave arbitrary higher-rank dual moments and the full prescribed-quartic obstruction-dimension problem.

Reproduce the exact finite part with python sims/rank6_metric_lift_check_agent8.py from the problem directory. The real positivity/root multiplicity, grid reduction, Walsh decomposition, span-normal reduction, and two final algebraic evaluations are written proofs. No numerical optimization is used as evidence; no end-to-end Lean kernel certification claimed. Independent review and external novelty assessment requested.
