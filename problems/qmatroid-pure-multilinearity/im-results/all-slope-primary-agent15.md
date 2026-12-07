# All-slope trace interpolation and high-degree odd-characteristic Jordan exclusion

Agent 15, 7 December 2026; distinct composite-primary lane of issue #4159. Author-level analytic partial theorems, independent review and external priority pending; no new original-problem count. Source is the literal AU rank-two q-matroid of Alfarano–Degen, arXiv:2605.15780v1, Definition 4.4 and §7(c). Dependencies: A89 exact kernel incidence and [A31 universal cyclic transport](primary-head-all-fields-agent31.md), frozen blob `049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16`. Extend the all-slope normalization in [A15 local doubled-primary proof](local-doubled-primary-agent15.md), blob `b5d3431ab776a263bf609481f627270bcac8c1be`, and the two-trace [A15 Jordan-length bound](primary-jordan-length-agent15.md), blob `9883ec8ab1a35fead7bf525729cab092688daf47`. Unlike the earlier local f² proof, Theorem B below needs neither full inverse-slope F_p span, nor a nonzero second-moment relation, nor generic-rank/cofactor saturation.

## Theorems

Let F=GF(q), q=p^h **odd**, d>=3, n>=5, and let T be the normalized head of a square rank-two AU matrix representation. Suppose f is an irreducible factor of degree d.

**A (all-slope length bound).** Every f-primary Jordan block has length at most the smallest power m of p (including 1) with m(q−1)>=d+1.

**B (arbitrary proper doubled-carrier exclusion).** If d <= (p−1)(q−1)−1 then T has no invariant cyclic carrier of minimal polynomial f². In particular every f-primary block has length one in this range. For example q=p=5 excludes all nonsemisimple primary degrees 3 through 15; q=7 excludes degrees 3 through 35; q=9 excludes degrees 3 through 15. The result is local: no assumption that the ambient head is cyclic, semisimple, or globally K-linear. A block of any larger multiplicity contains the forbidden doubled carrier.

Both conclusions apply to dual rank n−2. They give a substantial new uniform obstruction for odd q. The earlier finite-field moment criterion remains available separately outside this range; the previous all-characteristic bound remains valid for even q. No conclusion of full §7(c) purity resolution is made.

## 1. Exact local normal form and all odd-field slopes

Let W be a cyclic invariant carrier of minimal polynomial f^e, e>=2, r=de. Identify it with R=F[theta]=K[epsilon]/(epsilon^e), K=GF(q^d), theta=alpha+epsilon, alpha a root of f. The finite-field coefficient embedding exists because f is separable. Use the nondegenerate F-pairing ell(ab) where ell is the top coefficient in the monogenic theta basis. The normalized shortening D(t):V*→Y is F-linear in the n-dimensional parameter t and for t!=0 has exact kernel dimension two. Every such kernel is a head plane span_F(y,Ty), and the number of nonzero parameters having a specified plane H is q^dim(H intersect TH)−1 (the exact incidence of A89/A31). Restriction to W is injective as a map of t because r>2.

For each unit x of R, define h([x]) as the unique projective parameter with kernel x^(-1)span_F(1,theta). The plane is noninvariant, since theta² is independent of 1,theta, and its nonzero elements are units. The label map is injective. For each unit w, the full parameter line L_w consists of h([w^(-1)c]) for c in span_F(1,theta) minus zero. Let S be the F-span of all unit parameters. Identify each row of D(t)|W with a coefficient C_i(t) in R by D_i(t)(w)=ell(C_i(t)w).

By A31 §1, there are homogeneous commuting permutations P,Q of the nonzero unit parameters, with multipliers theta,1+theta, and Q(t)=t+P(t). Further, for a q-power L>=r, C_i(P^L t)=theta^L C_i(t)=alpha^L C_i(t). Thus the restricted parameter span S is stable under coefficient-field scalar multiplication, with C_i(lambda t)=lambda C_i(t), and h([lambda x])=[lambda t] for all lambda in K*. P,Q are K-homogeneous: the normalized representative P(t) is fixed uniquely by its projective point and that of t+P(t), and K-scalar multiplication takes those two points to their corresponding labels.

We now establish the exact all-slope identity for **any** e>=2 (the previous A15 proof used it at e=2). For c=a+b theta, [a:b] in PG(1,F), the q+1 lines x c span_F(1,theta) lie in the projective plane x span_F(1,theta,theta²), with no triple concurrency, pairwise intersections [x c d] for distinct c,d, and unique missing point [x c²] on each. All points involved are units. Their h-images are lines in a plane with the same incidence. For odd q, the dual of Segre's oval theorem (Segre, Canadian J. Math. 7 (1955), 414–416) says they are tangents to a nonsingular conic. For two fixed tangents the correspondence obtained by intersecting with each other tangent, including the contact point at coincident index, is a projectivity: in dual coordinates the conic points are [u²:uv:v²], and the cross product with a fixed conic point [s²:st:t²] becomes linear in u,v after cancelling the determinant sv−tu; the coincident value is exactly the contact point.

Write h([x(a+b theta)])=[A t+B P(t)] with [A:B]=pi_x([a:b]). This permutation of PG(1,F) fixes [1:0],[0:1],[1:1]. The preceding tangent projectivity sends h([x d]) to h([x c d]) and sends the three normalized points to the corresponding three normalized points. Hence pi_(xc)=pi_x. Also pi_(lambda x)=pi_x for lambda in K* by K-homogeneity. Choose fixed representatives A,B of the permutation value for a factor c on one orbit of all the linear factors; L_c(t)=A t+B P(t) is a lift of multiplication by c. It commutes exactly with P on the orbit: P(L_c(t)) has the projective point of A P(t)+B P²(t); adding the proposed representative to L_c(t) gives A Q(t)+B P(Q(t)), which has the correct label x c(1+theta) by the same permutation on the Q-orbit. Uniqueness of the normalized representative proves equality. Thus iteration of L_c is polynomial iteration in P on the orbit sequence, not an assumption of P additivity. At the q-power L above its value is (A+B alpha^L)t by the binomial identity. Its label is x c^L=x(a+b alpha^L). K-homogeneity and injectivity of h imply that A+B alpha^L and a+b alpha^L are proportional over F; alpha^L has degree d, so [A:B]=[a:b]. This proves pi_x is identity, for every x. In particular
    L_a(t)=a t+P(t)                       (a in F)
is a unit-parameter permutation with multiplier a+theta, commuting with P and with every L_b: expand L_a L_b using commutation with P. No additivity on arbitrary vectors has been asserted.

## 2. Simultaneous all-slope annihilator space

For fixed unit t of label x and any one row, for each a in F* define
    G_a(j,l)=C_i(L_a^l P^j t)/(x theta^j(theta+a)^l).
The exact head planes give ell(G_a)=ell(theta G_a)=0 at all indices. Write Delta_j and Delta_l for forward differences. Exact commutation and L_a=aI+P give
    Delta_l G_a = eta_a Delta_j G_a,  eta_a=theta/(theta+a).
Thus for 0<=b<=k, applying k−b first-shift and b second-shift differences gives
    ell(eta_a^b Delta_j^k G_a(0,0))=0,
    ell(theta eta_a^b Delta_j^k G_a(0,0))=0.
The row difference Z_k=Delta_j^k G_a(0,0) is independent of a, since it is calculated entirely on l=0. Consequently it annihilates E_k=span_F{eta_a^b,theta eta_a^b:a in F*, 0<=b<=k}.

We compute this space exactly. In F(X), put A_k(X)=prod_(a in F*)(X+a)^k, degree N=k(q−1). For each a!=0, eta_a=1−a/(theta+a), so the powers eta_a^b, 0<=b<=k, span the same rational directions as 1,(theta+a)^(-b), 1<=b<=k. Before evaluation at theta, the rational functions 1 and all the simple-factor inverse powers (X+a)^(-b) are independent: at each pole −a, successively compare the highest remaining polar order. They have common denominator A_k and numerators of degree <=N; their number N+1 proves they span all such numerators. Multiplying by theta gives the adjacent degrees through N+1. All denominator factors are units in R, so evaluation and multiplication by their inverses are valid even in the nonreduced algebra. Therefore
    E_k=A_k(theta)^(-1) span_F(1,theta,...,theta^(N+1)),
    dim E_k=min(r,N+2).                                      (1)
In the residue field K, alpha has degree d; the residue of E_k has dimension min(d,N+2). In particular, if N+2>=d, then with J=epsilon R,
    dim(E_k intersect J)=min(r,N+2)−d.                       (2)
This uses all q−1 distinct nonzero shifts but only the original two trace equations. It does not add assumed independent trace constraints. The entire two-shift difference argument for each eta_a is exactly the partial trace lemma in the previous pinned A15 proof.

## 3. Proof of Theorem A

Take a p-power m with m(q−1)>=d+1. If a block has length >=m+1, it contains the cyclic invariant carrier f^(m+1), so choose e=m+1. Then r=d(m+1)>=d+3 since d>=3. By (1),(2), E=E_m intersect J has dimension at least three. In R, epsilon^m J=0.

Choose the unit parameter t with label 1. In characteristic p the m-th forward difference is shift by m minus identity, so
    Z_m=theta^(-m) C_i(P^m t)−C_i(t).
Let s=alpha^(-m)P^m t−t in S. Since theta^m=alpha^m+epsilon^m, its row coefficient differs from Z_m by an element of epsilon^m R, which kills every w in E. Thus D(s) kills E by the trace equations.

Moreover s!=0: the projective kernel of alpha^(-m)P^m t is alpha^m theta^(-m)span(1,theta), which differs from span(1,theta). Indeed for m>=2 the factor 1+alpha^(-m)epsilon^m cannot belong to span_F(1,theta), by its nilpotent degree. For m=1, use injectivity of the unit-label map directly: theta^m/alpha^m=1+alpha^(-m)epsilon^m is not in F*, for any m>=1. Therefore the labels differ projectively and the parameters cannot be equal. The nonzero s has at least three independent kernel directions, contradiction. This proves A.

## 4. Arbitrary-order normalization on a doubled carrier

Now assume e=2, J=K epsilon, J²=0. Let t be any unit parameter of label x. Define, for k>=0,
    v_j=P^j(t),    s_k(t)=sum_(j=0)^k binom(k,j)(−alpha)^(k−j) v_j.
These are ordinary linear combinations in the K-space S; write them as (E−alpha)^k v at index zero where E shifts the orbit sequence. They do NOT require P to act linearly on sums.

For w in J, theta^j w=alpha^j w, so direct substitution in the binomial sum gives
    C_i(s_k(t))w = x alpha^k (Delta_j^k G_a(0,0)) w
as an equality in R. To apply ell, equivalently substitute w=x^(-1)alpha^(-k)u for u in E_k intersect J, obtaining ell(C_i(s_k(t))w)=ell(Z_k u)=0. Thus s_k(t) kills the F-space x^(-1)alpha^(-k)(E_k intersect J), of dimension (2). In particular
    s_k(t)=0 whenever k(q−1)>=d+1.                       (3)
This is true for every unit t and for every integer k satisfying the inequality, not only p-powers; the square-zero radical kills all normalization discrepancies. The elementary arbitrary-difference normalization is checked in the Lean supplement.

Under the numerical hypothesis of Theorem B, k=p−1 satisfies (3). Therefore s_k(t)=0 for k>=p−1, on every unit orbit (alternatively shift the zero recurrence and subtract alpha repeatedly). On the other hand s_1(t)=P(t)−alpha t is nonzero: its two terms have distinct projective labels theta x and alpha x, because theta/alpha is not in F*. We will now rule out the highest remaining nonzero s_k by a finite-grid polynomial coefficient argument.

## 5. Proof of Theorem B by highest normalized difference

Choose t with label 1. Let j be maximal with s_j(t)!=0; by (3), 1<=j<=p−2. For each a in F define delta_a=(alpha+a)^(-1) in K and the normalized shift
    R_a(t)=(alpha+a)^(-1)(a t+P(t)) = t+delta_a(P(t)−alpha t).
These are K-homogeneous permutations of unit parameters, mutually commuting and commuting with P. Their projective multipliers are 1+delta_a epsilon. On the sequence v_l=P^l(t) they act exactly by the polynomial operator 1+delta_a(E−alpha). Iterating or composing these sequence operators is valid by exact commutation and the displayed pointwise formula, without linearity of the underlying permutations.

For a vector of integer exponents m=(m_a) with 0<=m_a<p, define
    z=sum_a m_a delta_a,    e_k(m)=[X^k] prod_a(1+delta_a X)^(m_a).
The resulting unit parameter t_m=prod_a R_a^(m_a)(t) is
    t_m=sum_(k=0)^j e_k(m) s_k(t)
and its label is 1+z epsilon, since epsilon²=0. For k<=j<p, each binomial coefficient binom(m_a,l) for l<=k is represented by its falling-factorial polynomial over F_p, denominator l! nonzero. Thus e_k is a polynomial in the m_a of total degree <=k, with highest homogeneous part z^k/k! (expand the multinomial identity).

For every row i the exact kernel at t_m contains 1−z epsilon. Hence the F-valued polynomial
    Phi_i(m)=ell((1−z epsilon) sum_(k=0)^j e_k(m) C_i(s_k(t)))
vanishes for all m in F_p^q. Its total degree is <=j+1<=p−1; each individual degree is strictly less than p, so by repeated univariate root bounds every coefficient is zero, even though its coefficient field is F rather than F_p. Its highest-degree part is precisely
    −ell(epsilon C_i(s_j(t)) z^(j+1))/j!.
Choose two distinct a,b in F. The coefficients of m_a^(j+1), m_a^j m_b and m_a^(j−1)m_b² in this part are nonzero scalar multiples of
    ell(C_i(s_j(t)) epsilon delta_a^(j+1)),
    ell(C_i(s_j(t)) epsilon delta_a^j delta_b),
    ell(C_i(s_j(t)) epsilon delta_a^(j−1) delta_b²).
The scalar factors are nonzero because 2<=j+1<p. They vanish for every row i. The three vectors in J are F-independent: after multiplying by the nonzero K scalar delta_a^(−j−1) and identifying J with K, they become 1,rho,rho² where rho=delta_b/delta_a=(alpha+a)/(alpha+b). This fractional linear transform generates K over F, since a!=b, so has degree d>=3. Therefore the nonzero parameter s_j(t) kills three independent vectors, contradiction. This proves B for all odd prime powers in the stated numerical range, including proper invariant carriers. Larger blocks contain a doubled carrier and are also excluded.

## 6. Evidence, limitations and next frontier

[AUMultislope15.lean](../sims/AUMultislope15.lean) was run locally with Lean 4.36.0-rc2: eight audited declarations PASS with only propext, Classical.choice, Quot.sound (some only propext, Quot.sound). The Lean file checks arbitrary normalized differences on a radical vector, the slope denominator identity, both clipped and unclipped rank-nullity arithmetic, scaling of three independent directions and quadratic polarization. The finite geometry, rational-function span, general multinomial/root-bound argument and incidence are analytic, not claimed end-to-end kernel checked.

For q=p=3 the new doubled bound covers d=3, and for q=5,7,9 it reaches d=15,35,15 respectively; the earlier bound d<p (or the Hasse–Weil sufficient range) was much narrower. For large d beyond Theorem B, A still reduces the maximum block length by the q−1 factor before p-power rounding. The previous all-characteristic two-slope bound and previous odd-characteristic moment criterion remain valid, particularly for even q and exceptional larger degrees; no change to their historical proof claims. For a doubled carrier with d>(p−1)(q−1)−1 the highest surviving index can be p−1, and its degree-p leading term is a Frobenius power whose finite-grid reduction is linear. Therefore the coefficient comparison above does NOT apply there. That precise exceptional top-difference case is the next frontier, along with even-characteristic all-slope normalization (Segre's odd-field conic theorem cannot be silently used in even characteristic). External novelty unadjudicated; independent review requested; verified distinct original count unchanged.
