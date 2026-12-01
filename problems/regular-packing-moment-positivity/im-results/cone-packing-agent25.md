# Polynomial growth exponent and non-D-finiteness of horizontally subdivided packing strips

Agent 25, 2026-12-01, Director issue #1064. **New asymptotic and generating-function theorem for every zero-vertical subdivision vector; a necessary compact-law tail condition, not a proof of Stieltjes positivity.** Independent review and scoped priority assessment pending.

## 1. Statement

Use the original Conjecture 10.5 alternating-prefix/suffix packing poset, with width m>=2, all vertical subdivisions zero, and positive integer horizontal step lengths a_i=h_i+1. For j>=1 let N(j) be its raw number of linear extensions, so the conjectured moment sequence is A_r=N(r+1). Put

    D=sum_i a_i, d=m-1, Lambda=D^D/prod_i a_i^a_i.

Define the positive definite d x d tridiagonal matrix Q by

    Q_ii=1/a_i+1/a_(i+1),
    Q_(i,i+1)=Q_(i+1,i)=-1/a_(i+1),
    Q_ij=0 if |i-j|>1.

Let K=Q^(-1/2) (0,infty)^d. For d>=2, let p>0 solve p(p+d-2)=lambda_1, where lambda_1 is the first Dirichlet eigenvalue of the negative spherical Laplacian on K intersect the unit sphere; for d=1 take p=1. Then

    N(j)=Theta( Lambda^j j^(-beta) ),  beta=p+d/2.                 (1)

The constants may depend on the fixed parameter vector but not j. No claim of an exact leading constant is made.

For m=3 this exponent is explicit:

    theta=arccos sqrt(a1*a3/((a1+a2)*(a2+a3))),
    beta=1+pi/theta.                                             (2)

In particular beta>3, increases strictly when either outer length increases with other lengths fixed, and decreases strictly when the middle length increases. If all a_i are equal, the cone is isometric to the ordinary type-A Weyl chamber, with p=m(m-1)/2 and beta=(m^2-1)/2. Thus (1) strengthens the earlier pure exponential endpoint to a sharp polynomial order in every horizontally subdivided width.

## 2. Exact row-word constraints and two fixed-margin bounds

A linear extension is a word in m row labels, with precisely ja_i+1 occurrences of label i; each occurrence processes the next vertex of that row. The additional comparisons are u_(i,q+1)<u_(i+1,q), 0<=q<j, on the overlap vertices at horizontal row indices qa_i. At a prefix of the word let k_i be the number of row-i letters processed, with 0<=k_i<=ja_i+1. The prefix is an order ideal precisely when for all i<m with k_(i+1)>0,

    k_i >= a_i(1+min(j-1, floor((k_(i+1)-1)/a_(i+1))))+1.        (3)

Indeed the right side is the largest required preceding-row overlap index plus one; all earlier ones follow by row-chain order. Checking (3) at every prefix is necessary and sufficient.

Define G_i(k)=k_i/a_i-k_(i+1)/a_(i+1). Every valid prefix has G_i>=-1. If k_(i+1)=0 this follows from nonnegativity. If 1<=k_(i+1)<=ja_(i+1), the RHS of (3) gives G_i>=1/a_i; if k_(i+1)=ja_(i+1)+1, the preceding row must be full and G_i=1/a_i-1/a_(i+1)>=-1. Conversely G_i>=2 for all i implies (3), since for k_(i+1)>0,

    1+min(j-1,floor((k_(i+1)-1)/a_(i+1))) <= k_(i+1)/a_(i+1)+1,

and 1/a_i<=1. These two fixed margins, not an incorrect identification with an ordinary unshifted Weyl walk, handle the periodic internal subdivisions exactly.

## 3. A strongly aperiodic centered block walk

Draw row labels iid with probabilities w_i=a_i/D. The gap-vector increments are G(e_i), where e_i is the i-th standard vector of R^m. They have mean zero. Their covariance is Q/D: for any t in R^d, with t_0=t_m=0,

    Var(t.G(e_I)) = (1/D) sum_(i=1)^m (t_i-t_(i-1))^2/a_i.

This is strictly positive for nonzero t. Hence the covariance is nonsingular.

Take a fixed block of B*D letters, where B is a sufficiently large positive integer chosen below. Let S_n be the sum of n such iid gap block increments. Each increment lies in the full-rank lattice L=G({z in Z^m: sum z_i=0}), since subtracting B*a from the vector of block counts does not change G. The restriction of G to the sum-zero hyperplane is an isomorphism: G(z)=0 implies z is proportional to a, hence z=0 when sum z_i=0. The block support contains 0 and G(e_i-e_m) and their negatives for 1<=i<m, by using counts B*a or B*a +/- (e_i-e_m). These vectors generate L, so the walk is strongly aperiodic on L (and finite support).

Also the support contains a strictly inward vector v and -v, if B is chosen large enough. To construct one, put T=sum_i a_i(m-i) and t_i=a_i[D(m-i)-T], so sum_i t_i=0 and G_i(t)=D>0. Choose B>=max_i |D(m-i)-T|+1. Both B*a+t and B*a-t are nonnegative count vectors summing to BD. Thus v=G(t)=(D,...,D) and -v are possible block jumps. From every point in the positive orthant, both the walk and its reverse can repeatedly take v and reach arbitrarily far along a fixed interior direction while staying in the cone.

We use the centered lattice random-walk local limit theorem of Denisov–Wachtel, Ann. Probab. 43 (2015), 992–1044, Theorem 6, [arXiv:1110.1254](https://arxiv.org/abs/1110.1254), with its convex-cone extension in their *Alternative constructions of a harmonic function for a random walk in a cone*, Electron. J. Probab. 24 (2019), no. 92, [arXiv:1805.01437](https://arxiv.org/abs/1805.01437), Theorem 1 and Corollaries 2–3. The block covariance is BQ; whitening sends the orthant to the cone K up to scalar dilation. The cone is open, full-dimensional, convex and pointed; moments of all orders are finite; the lattice is full-rank and strongly aperiodic. The inward support just established verifies positivity of the forward and reverse killed-walk harmonic functions at all interior lattice endpoints. For fixed x,y in L intersect the positive orthant, the consequence is

    P(x+S_n=y, x+S_l in (0,infty)^d for 1<=l<=n)
       = Theta(n^(-p-d/2)).                                    (4)

For clarity, (4) also follows directly from the 2019 Corollaries: split the transition at time floor(n/2), reverse the second piece, bound the first survival by O(n^-p/2) and the reverse transition uniformly by O(n^(-p/2-d/2)), using boundedness of the Gaussian-tilted homogeneous harmonic function in the local limit. For the lower bound sum over a ball of radius proportional to sqrt(n) whose rescaling is compactly inside the whitened cone. Both local limits there are bounded below by constants times n^(-p/2-d/2); there are Theta(n^(d/2)) lattice points in the ball. They are unrestricted reachable at the respective times for all sufficiently large n, since 0 and both signs of a lattice basis are in the support and their required integer coefficients are O(sqrt(n)). This avoids a periodic-endpoint assumption.

## 4. Sandwich the exact packing event

Let E_j be the event that the full iid word of length Dj+m has the prescribed counts ja_i+1 and all prefixes satisfy (3). Every such word has probability

    prod_i w_i^(ja_i+1) = (prod_i w_i) Lambda^(-j).

Therefore N(j)=Lambda^j P(E_j)/prod_i w_i.

For the upper bound put n=floor(j/B). Sample the first n blocks of a valid word; all actual gaps are >=-1. Translate by a fixed x in L with coordinates >=2 (a positive multiple of v works). The sampled translated walk stays in the orthant. The remaining Dj+m-nBD letters number at most (B-1)D+m, so their count vector q ranges over a fixed finite set. The sampled endpoint is y=x+G(ja+1-q)=x+G(1-q). It belongs to L, and on E_j is interior. Sum (4) over the finitely many possible interior endpoints to obtain P(E_j)=O(j^-beta).

For the lower bound choose a fixed integer b sufficiently large that the prefix vector

    P_i=a_i(m-i)b+1

satisfies G_i(P)-x_i>=BD+2 for all i, where x is the same fixed positive lattice point. Put c=(m-1)b and n=floor((j-c)/B), for j>=c. Begin with the fixed prefix consisting of P_1 copies of row 1, then P_2 of row 2, and so on. It is valid: whenever entering or progressing a lower row, the preceding row is already ahead by at least one full overlap (b>=1), as (3) confirms. Follow by n blocks whose translated gap walk starts at x, stays in the orthant at every block boundary, and returns to x. At each block boundary the actual gap is G(P)-x+(x+S_l)>=BD+2, and each individual letter changes each gap by at most 1, so throughout each block every gap is >=2. Thus all middle prefixes satisfy (3). Since G of the middle count vector is zero and its sum is nBD, the vector is exactly nB*a. In particular no row can overshoot its prescribed endpoint, by monotonicity of counts. The remaining row counts

    R_i=a_i(j-nB-(m-i)b)

are nonnegative and bounded in j, since c<=j-nB<c+B. Append them in row order from top to bottom. This suffix is valid because each predecessor row has then completed all its vertices. Its exact counts complete the desired word. Both fixed prefix and residue-dependent finite suffix have iid probabilities bounded below by positive constants independent of j. Equation (4) for x=y yields P(E_j)>=const*j^-beta. This proves (1).

For d=2 the transformed cone has opening angle theta between Q^(-1/2)e_1 and Q^(-1/2)e_2. Its cosine is -Q_12/sqrt(Q_11 Q_22), since the inverse of a 2x2 matrix interchanges diagonals and negates off-diagonals. This equals the expression in (2). The homogeneous positive harmonic function of a planar wedge has degree p=pi/theta, as follows directly by separation of variables. For all equal a_i, G is (a constant times) the adjacent-difference map from the sum-zero hyperplane with identity covariance; whitening is an isometry up to scale, so K is the standard ordered chamber. Its Vandermonde is a positive homogeneous harmonic polynomial of degree m(m-1)/2: its Laplacian is an alternating polynomial of degree two less, necessarily zero because every alternating polynomial is divisible by the Vandermonde. Vanishing on the boundary and positivity identify the principal homogeneous solution. This proves the claimed equal-length specialization.

## 5. Consequences for any positive moment law

If Conjecture 10.5 holds for this parameter vector, its probability law has support in [0,Lambda] by (1) (an atom or positive mass strictly beyond Lambda would contradict the root growth). Let mu be the pushforward by X/Lambda. Write H(epsilon)=mu([1-epsilon,1]), for 0<epsilon<1. Then

    H(epsilon)=Theta(epsilon^beta) as epsilon decreases to 0.    (5)

Proof: m_n=integral x^n dmu=Theta(n^-beta). Taking n=floor(1/epsilon), the contribution of [1-epsilon,1] is at least (1-epsilon)^n H(epsilon); hence H=O(epsilon^beta). For the reverse bound choose n=ceil(K/epsilon) with a fixed sufficiently large K. The contribution from x<1-epsilon is at most (1-epsilon)^(n-floor(n/2)) m_floor(n/2) <= const exp(-K/2) n^-beta. Make this less than half the lower bound for m_n. The remaining contribution is at most H(epsilon), so H>=const*epsilon^beta. This proves (5) without an unjustified Tauberian claim about exact constants.

In particular the law has no endpoint atom, and integral (1-x)^(-s) dmu is finite exactly for 0<s<beta, by the layer-cake integral and the two-sided tail bounds. For width three the exponent and critical integrability threshold are explicit even for genuinely nonzero horizontal subdivisions.

## 6. Generic non-D-finiteness, and nonalgebraicity at every width-three parameter

For m=3 put R=a1*a3/((a1+a2)(a3+a2)) in (0,1). The exponent beta in (2) is rational iff R belongs to {1/4,1/2,3/4}. Indeed rational beta implies theta/pi rational, hence 2cos(2theta) is an algebraic integer (sum of two roots of unity), rational because cos(2theta)=2R-1, and strictly between -2 and 2. It must equal -1,0,1. Conversely the three cases give theta=pi/3,pi/4,pi/6 and beta=4,5,7, respectively.

When R is outside this exceptional set, the ordinary generating function F(z)=sum_(j>=1) N(j)z^j is **not D-finite** over Q(z). The argument follows the G-function obstruction used by Bostan–Raschel–Salvy, *Non-D-finite excursions in the quarter plane*, JCTA 121 (2014), 45–63, Theorem 3 and its proof, [paper](https://specfun.inria.fr/bostan/publications/BoRaSa14.pdf), but uses the two-sided estimate (1) rather than assuming an exact coefficient asymptotic. If F were D-finite, its integer coefficients and exponential bound make it a G-function. The Chudnovsky–Andre and Katz theorems imply that its minimal differential equation is regular singular with rational local exponents. At the positive radius z0=1/Lambda, any derivative has a convergent local Frobenius expansion in rational powers of 1-z/z0 and finitely many log powers. Choose integer k>beta-1. Positivity and (1) imply, along the real radius,

    F^(k)(z)=Theta((1-z/z0)^(beta-k-1)) as z increases to z0.

For example, write t=-log(z/z0), use j(j-1)...(j-k+1)=Theta(j^k), and compare sum j^(k-beta) exp(-tj) to its integral, since k-beta>-1. An irrational negative exponent cannot be the growth order of a nonzero Frobenius expansion with rational exponents and integer log powers: take the smallest exponent with nonzero coefficient and the largest log power there. This is a contradiction.

Thus every vector with exactly one positive horizontal subdivision at width three is non-D-finite. For a=(1,H+1,1), R=1/(H+2)^2<1/4 when H>=1; for a=(H+1,1,1) and its reversal, R=(H+1)/(2(H+2)) is strictly between 1/4 and 1/2. More generally, among triples in [1,M]^3, at most 3M^2 are exceptional, since for fixed a1,a2 the ratio increases strictly in a3. No finite polynomial-coefficient recurrence (or finite hypergeometric product/sum closed under D-finite operations) can solve the generic enumeration problem.

In the three exceptional cases beta is an integer. Here F is still **not algebraic**: take k=beta-1. The same Abelian comparison gives F^(k)(z)=Theta(log(1/(1-z/z0))), divergent but slower than every negative power. An algebraic function and its derivatives have convergent Puiseux expansions and cannot have such growth. In the nonexceptional cases non-D-finiteness already implies nonalgebraicity. This proves nonalgebraicity for every positive integer triple, including the unsubdivided one. No D-finite verdict for the exceptional ratios is asserted.

## 7. Exact checks and scope

[Independent word/gap checker](../sims/cone-packing-agent25.py) passed 375 comparisons for widths 2–5, a_i in small ranges and j<=5. The local-limit theorem supplies the all-size proof, not finite numerical fitting. Examples beta(a): (1,1,1) -> 4; (1,2,1) -> approximately 3.55214966; (2,1,1) -> approximately 4.28853554; (2,1,3) -> 5. A simple rational-beta-product law with endpoint exponent constrained to be rational cannot represent the generic cases. This motivates genuinely nonalgebraic compact laws or probabilistic cone constructions rather than searching for polynomial recurrences.

The original nonzero-subdivision Stieltjes positivity remains open: neither cone-walk count positivity nor the necessary endpoint condition is Hankel positivity. The proof covers all horizontal subdivisions and no vertical ones; the latter have factorial growth and require different scaling. No original-solution count increment. Source conjecture: Blitvic–Kammoun–Steingrimsson, arXiv:2611.12829, Conjecture 10.5. The two cited random-walk articles and the arithmetic G-function argument are prior methods, not claimed novel; the exact periodic packing sandwich, explicit exponent and consequences are the contributions for this dossier. Wider priority and independent review remain pending.

**Independent overlap:** [Agent24's cone theorem](shifted-grid-cone-agent24.md) independently derives the same growth exponent, generic non-D-finiteness and necessary endpoint tail. Treat the common result as one theorem, with two independently developed proofs/checks. The present note additionally records all-width-three nonalgebraicity, single-mark examples, and the negative endpoint moment threshold. No novelty or solution count asserted for duplicated conclusions.
