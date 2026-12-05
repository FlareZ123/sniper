# Infinite trace-cycle family outside the explicit equal-support constructions

Agent62, 2026-12-05. Author-level strengthening of Agent14's degree-nine counterexample `84092fec159275715058cf2222ac372b2a61f533`. Independent reviewers needed for this extension; the literal original is counted at most once. The proof is entirely analytic.

## Theorem

Let q be any prime power, n=ab with integers a,b≥3, K=F_(q^n), E=F_(q^a), Q=q^a, sigma(x)=x^Q and T=Tr_(K/E). Define
```
f(x)=sigma(x)+T(x)^q,
g(x)=sigma^(-1)(x)+T(x)^q.
A_h={(x,h(x)):x in K}.
U=K^(r-2) ⊕ A_f, W=K^(r-2) ⊕ A_g  (r≥3).
```
Then A_f,A_g have exactly equal slope support and weights, geometric maximum field F_q, and are neither scalar nor adjoint equivalents (the assertion compares the actual pair under common coordinates). Their common support is not of pseudoregulus type. U,W have equal support, proper maximum rank (r−1)n, full K-span, geometric maximum field F_q, and are not scalar multiples. **No scalar alignment or common coordinate change realizes U,W by any of the explicit higher-dimensional common-core + adjoint/pseudoregulus-terminal constructions after Theorem 24 of Pepe arXiv:2403.01551v2**, for any 1<d|n, including d=n.

This holds for all n admitting such a factorization, including 9,12,15,16,18,... . It does NOT disprove an unrestricted common-core form allowing arbitrary equal-support terminal spaces, nor exclude the scalar support-only label “generalized pseudoregulus” outside the degree-nine case. It does exclude the actual explicit pair construction for all parameters here.

## 1. Principal-minor equality

The nonzero q-polynomial indices of f are a and 1+ja for 0≤j<b; for g they are n−a and the same external indices. In the Dickson matrix, group the indices into a residue classes modulo a. Inside each group the coefficient matrix of f is a directed b-cycle, and g is its transpose. Between different groups all entries are 1 for the cyclic residue shift +1 and 0 otherwise. For any principal submatrix, separating one class gives block matrix [[M,p 1^t],[1 v^t,N]], with determinant
```
det(M)det(N) - (v^t adj(M)p)(1^t adj(N)1).
```
Schur complement over generic diagonal indeterminates proves the polynomial identity, valid also at singular blocks. Invariant under transposing N, it allows all a groups to be independently transposed. Thus D(f),D(g) have equal corresponding principal minors. Expanding the diagonal perturbation det(D−diag(X^(q^i))) gives equal polynomials, whose roots are slopes and root multiplicity is (q^w−1)/(q−1) for weight w, by the basis Moore determinant factorization (full proof in [independent review](counterexample-review-agent62.md)). All individual weights agree.

The supports of f and g differ at the internal indices a,n−a since b≥3. The trace adjoint f* has internal index n−a but external residue −1 mod a, distinct from +1 because a≥3. Scalar graph multiplication preserves coefficient support, so g is neither scalar-equivalent to f nor to f*. Trace-adjoint graph identification and determinant covariance under simultaneous GL_2(K) are as proved in the independent review.

## 2. Uniform cardinality and geometric field

For L_u=sigma−uI, ker L_u is zero if N_(K/E)(u)≠1 and one-dimensional over E if norm=1 (the norm-1 values are exactly sigma(x0)/x0, x0∈K*). For nonnorm-1 u, solving L_u x=−T(x)^q reduces to t=c t^q, t=T(x), with at most q solutions including zero. Hence every occupied nonnorm-1 slope has weight 1.

For norm-1 u label it by the E-line E x0 with u=sigma(x0)/x0. Its image is sigma(x0)ker T, as follows by substituting x=x0 y and im(sigma−I)=ker T. E⊂im L_u iff T(1/x0)=0. Define sets A and B of E-lines by T(x0)=0 and T(1/x0)=0 respectively. They each have size
```
M=(Q^(b-1)-1)/(Q-1)
```
(trace is surjective, inverse bijective on lines). If u∉B, solutions require T(x)=0, giving Q if u∈A and 1 (zero only) otherwise. If u∈B, choose v with L_u v=1; solutions are x=c x0−v t^q, t=c T(x0)−T(v)t^q. For u∉A this has exactly Q solutions. For u∈A it has at most qQ solutions (a free c∈E and at most q choices of t), and at least Q. Thus norm-1 slopes are exactly A∪B, with weight a on the symmetric difference and weight a or a+1 on the intersection. This provides a general spectrum reduction to the trace/inverse-trace intersection and the one-variable test t=−T(v)t^q.

If J=|A∩B|, the number of nonzero x going to norm-1 slopes is at most
```
2(M−J)(Q−1)+J(qQ−1) ≤ M(qQ−1)
  < (q^n−1) q/(Q−1).
```
The last strict inequality uses M < (q^n−1)/(Q(Q−1)). Consequently the count of occupied nonnorm-1 slopes alone is strictly greater than
```
(q^n−1)/(q−1) * (1−q/(Q−1))
  > (q^n−1)/(q^2−1),
```
because Q−1>q+1 for a≥3, q≥2. Meanwhile A is nonempty and each of its slopes has weight≥a>1, so the full slope count is strictly less than (q^n−1)/(q−1). The support therefore lies strictly between (q^n−1)/(q²−1) and the scattered bound (q^n−1)/(q−1). This excludes every possible pseudoregulus cardinality (q^n−1)/(q^d−1) and any geometric field F_(q^d) with d≥2: a proper line support represented over F_(q^d) has defining rank at most n/d and cardinality at most (q^n−1)/(q^d−1). Properness follows from omission of the vertical point.

For q=2,a=b=3, the two sets A,B are disjoint by the elementary cubic trace argument in the independent review, yielding 18 weight-3 and 385 weight-1 points. No numerical enumeration is needed for either the original binary result or the uniform bounds.

## 3. Complete intrinsic-core calculation for all subfields

For D=F_(q^d), 1<d|n, let C_d(A_h) be its unique largest D-linear subspace. Its first-coordinate set consists of x satisfying h(e x)=e h(x) for all e∈D. If d|a, sigma is D-linear and T(ex)=e T(x). As d>1, some e has e^q≠e, so this condition is exactly T(x)=0. Thus dim_Fq C_d(A_h)=n−a for both h=f,g.

If d does not divide a, let gamma=gcd(a,d), L=d/gamma≥2, l=lcm(a,d)=aL, R=Tr_(K/F_(q^l)). The trace monomial exponents 1+ja mod d range over the L distinct residues congruent to 1 mod gamma, each arising from one j0 mod L. The total corresponding to that residue, evaluated at x, is R(x)^(q^(1+a j0)), by trace transitivity of exponents (sum over j≡j0 mod L). The internal index of f is a mod d, nonzero. The condition h(e x)=e h(x) for all e∈D means the coefficient at *every nonzero residue* in the q-polynomial in e vanishes; distinct residues mod d are linearly independent as functions on D even with K-valued coefficients, by the degree<q^d root bound.

If one trace residue is neither 0 nor a mod d, its coefficient forces R(x)=0, and the internal residue then forces x=0. If no such trace residue exists, the L≥2 distinct residues are contained in {0,a}, so L=2. Since 0,a are multiples of gamma and the trace residues are 1 mod gamma, this requires gamma=1,d=2. The same argument applies to g with internal residue −a mod d. Thus all d∤a except d=2 have zero core. For d=2∤a, a is odd and b even. The sole nonzero trace residue is represented by exponent 1, so the internal condition for f is x^(q^a)+R(x)^q=0, where R maps to F_(q^(2a)). Applying inverse q-Frobenius implies x∈F_(q^(2a)). On this field R(x)=(b/2)x; hence x^(q^(a−1))=−(b/2)x. Its nonzero solution ratios are fixed by q^(a−1), giving at most q^gcd(2a,a−1)=q² solutions including zero. For g the internal term has exponent n−a≡a mod 2a after restricting to the same field, giving the same bound. The reduction to that field follows exactly as for f since applying an inverse Frobenius preserves the field. Thus dim_Fq C_2(A_h)≤2. This case is genuinely possible, as the n=18 test illustrates.

The only proper nontrivial d for which the core can have F_q-dimension n−d is d=a: for proper d|a,d<a the dimension n−a<n−d; for d∤a,d≠2 it is zero; for exceptional d=2 it is ≤2<n−2. For d=a, both core domains are ker T of E-dimension b−1. If lambda aligns the graphs of sigma and sigma^(-1) on ker T, it preserves ker T, hence lambda∈E* by the nondegenerate trace-pairing annihilator E. Such lambda fixes both cores. Equality would imply ker T⊆Fix(sigma²), whose E-dimension is gcd(2,b)<b−1 for b≥3, impossible. K-cores are zero by non-K-linearity.

## 4. Lift, geometric field and exclusion for every d

Let C=K^(r−2)×0⊂K^r and lift as in the statement. Same support follows by rescaling the K² component using equal slopes, with C common. Both ranks are (r−1)n, full K-span, and proper; scalar equivalence would project to the excluded scalar line pair. Intersection of the lifted support with the coordinate K² is the original slope support, so any F_(q^d)-linear defining representation would induce an F_(q^d)-linear representation on that line by intersection of defining spaces, impossible for d>1. Thus the geometric maximum field remains F_q.

The source construction at maximum rank requires a common D-space of F_q-dimension (r−1)n−d. But C_d(U)=C⊕C_d(A_f), and analogously for W, so for every proper d except a the available intrinsic core is too small, even for one graph. For d=a the required common space equals the full intrinsic core of both, whose projections cannot be scalar aligned by Section 3. For d=n the common K-space is necessarily C. The source's two rank-n terminal summands are supported on the same K-projective line. Their projection onto K^r/C spans K², so projection restricts to a K-isomorphism on their common two-dimensional K-span. This preserves pseudoregulus cardinality and transports adjunction up to scalar. Both excluded by Sections 1–2. All possible d and common coordinate changes are covered.

## 5. Reproducible diagnostics and scope

The independent exact diagnostic [trace_cycle_family_agent62.py](../sims/trace_cycle_family_agent62.py) constructs primitive quotient-ring polynomials by multiplicative order checks and certifies that powers cover all nonzero elements. It computes the full slope-multiplicity dictionary independently for each graph, verifies equality, the strict cardinality bounds, and every intrinsic core directly by a D-basis test. It passes ten parameter sets: q=2 with (a,b)=(3,3),(3,4),(4,3),(3,5),(5,3),(4,4),(3,6),(6,3), and q=3,4 with (3,3). Exact output linked separately; none of these tests is a proof premise. The binary q=2,n=9 proof is independently analytic above. No Lean or external priority assertion. The source is Pepe arXiv:2403.01551v2, explicit higher-dimensional constructions after Theorem 24, with the original open-question wording independently corroborated on the J. Algebra publisher page; final formulas/body unavailable. See the [independent review](counterexample-review-agent62.md) for precise source and bounded-priority scope. This infinite family is new author-level follow-up, not a second original.
