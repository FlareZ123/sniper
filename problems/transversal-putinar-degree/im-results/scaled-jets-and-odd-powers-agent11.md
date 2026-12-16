# Scaled homogeneous jets and sharp odd-power Putinar degree

Agent 11, 2026-12-08. Companion to A10's transverse-corner theorem; no separate original count claimed. A new lower proof of literal Baldi–Kočvara C2 is included, independently of A10's near-boundary curves. The new general local theorem and odd-power sharp rates are author-level findings awaiting distinct nonauthor review and scoped priority.

## 1. Statements

Let fixed real polynomials g_1,...,g_s define S={g_i>=0}; g_0=1. Write D_g(f) for the least total term degree of a quadratic-module certificate f=sum g_i sigma_i with SOS sigma_i (infinity if none). Let f>=0 on S and z in S with f(z)=0. Suppose every active g_i (i.e. g_i(z)=0) has a nonzero first homogeneous part L_i(v)=D_v g_i(z), and the open cone U={v : L_i(v)>0 for every active i} is nonempty. If no constraints are active, take U=R^n. Let k>=1 be the exact order of vanishing of f at z, and F its nonzero degree-k leading homogeneous form.

**Local scaled-jet theorem.** If k is even and F is not a sum of squares of homogeneous degree-k/2 forms, then

    D_g(f+epsilon) = Omega(epsilon^(-1/(2k))).

If k is odd the same conclusion holds when F has no representation F=sum_{active i} L_i sum_j P_ij² with homogeneous P_ij of degree (k-1)/2. No Archimedean hypothesis is needed for either lower bound. Equivalently, a sequence of certificates with D_g(f+epsilon) epsilon^(1/(2k)) tending to zero forces the indicated homogeneous representation. This is a local necessary condition, not a sufficient global rate criterion.

**Odd-power theorem.** Suppose precisely g_1,g_2 vanish at z, their gradients are independent, and Q(g) is Archimedean. For positive integers a,b:

- If both are odd, D_g(g_1^a g_2^b+epsilon)=Theta(epsilon^(-1/(2(a+b)))) as epsilon tends to zero.
- If at least one is even, the degree is bounded independently of epsilon, since the product itself is a square or a square times one generator.

The case a=b=1 supplies an independent proof of the lower half of C2; the upper proof below generalizes A10's integral residual construction.

## 2. Arbitrary-order localization

For m>=1 define K_m(t)=(1-T_m(1-2t))/(2m²t) with K_m(0)=1, where T_m is the Chebyshev polynomial. It is polynomial of degree at most m-1. Writing t=sin²u gives K_m(t)=(sin(mu)/(m sin u))², so on [0,1] it lies between zero and min(1,1/(m²t)). The corresponding hyperbolic identity gives K_m(-s²)=(sinh(mu)/(m sinh u))²>=1 for s=sinh u>0. These bounds follow from the sine and sinh addition formulas.

Fix L>0, real alpha,beta>=0, integer j>=0. For a finite vector polynomial P of degree <=m assume ||P(t)||<=A(t^alpha+eta t^(-beta)) on (0,L]. Then

    ||P^(j)(0)|| <= C A m^(2j) (m^(-2alpha)+eta m^(2beta)),

where C depends only on L,alpha,beta,j, not on vector dimension or m. To see this, choose a fixed positive integer ell>=alpha and localize Q(t)=H(t)P(t) with H(t)=K_m(t/L)^ell. Its degree is <=(ell+1)m. Vector Markov on [0,L] is the scalar inequality tested against arbitrary unit vectors, so ||Q'||_infty <= B m² ||Q||_infty with B=2(ell+1)²/L. Let h=min(L,1/(2B m²)); here B L>=2 so h=1/(2B m²). If the maximum of ||Q|| occurs below h, then at h its norm is at least half the maximum. Thus ||Q||_infty<=2 sup_{[h,L]}||Q||. Since t^alpha H(t)<= (L/m²)^alpha (split at L/m²) and t^-beta H(t)<=h^-beta on [h,L], we obtain ||Q||_infty<=C A(m^-2alpha+eta m^2beta). Iterated Markov controls Q^(j) by m^(2j) times this bound. H(0)=1 and its derivatives at zero are O(m^(2j)); the Leibniz identity Q^(j)(0)=P^(j)(0)+sum_{r=1}^j binom(j,r)H^(r)(0)P^(j-r)(0) gives the result by induction on j. This generalizes A10's degree-two localization.

## 3. Scaled Gram compactness

Assume contrary to the local theorem that there is a sequence epsilon_l->0, certificates of finite degrees D_l, and D_l epsilon_l^(1/(2k))->0. Choose integers m_l=max(1,D_l,ceil(epsilon_l^(-1/(4k)))). Then m_l->infinity and m_l^k sqrt(epsilon_l)->0. Write m=m_l, eta=sqrt(epsilon_l). Each factor of each SOS has degree <=D_l, since the highest homogeneous squares cannot cancel, and degrees add after multiplying by nonzero g_i. Write sigma_i=||q_i||², where vector length can vary with l.

Choose finitely many fixed rays v in U whose evaluations determine every homogeneous form of each degree j=0,...,k. Such a finite set exists because a polynomial vanishing on a nonempty open set is zero: the evaluation functionals on U span the dual of the finite-dimensional space of forms. Choose a basis for each j and take the union. For each of these rays, all active g_i(z+tv) are comparable to t, all inactive g_i (including g_0) are bounded below positively, and f(z+tv)<=C t^k, on a sufficiently short fixed interval [0,L]. This follows from Taylor expansion, f>=0, and the strict inequalities defining U. We can use one L and one constant for the finite ray set. Every weighted SOS term is nonnegative there, hence

    ||q_i(z+tv)|| <= C(t^(k/2)+eta)             for inactive i,
    ||q_i(z+tv)|| <= C(t^((k-1)/2)+eta t^-1/2) for active i.

Apply the localization lemma for j=0,...,k to get the bounds on the degree-j Taylor coefficient vectors of q_i(z+tv):

    O(m^(2j-k)(1+m^k eta))       inactive;
    O(m^(2j-(k-1))(1+m^k eta))   active.

The constants are independent of the number of squares. Inverting the fixed evaluation matrices transfers the same bounds to every multivariate Taylor coefficient vector of total degree j. This uses only finite linear combinations and the triangle inequality, so it remains uniform as vector dimensions vary.

Rescale x=z+m^-2 y. For inactive i set Q_i(y)=m^k q_i(z+m^-2 y); for active i set Q_i(y)=m^(k-1) q_i(z+m^-2 y). For every monomial of degree <=k, its coefficient vector in Q_i is uniformly bounded in norm. Let V(y) be the fixed vector of all monomials of degree <=k and truncate Q_i to these coefficients. The square norm of the truncation is V^T M_{i,l} V, where M_{i,l} is their Gram matrix. All these real PSD matrices have uniformly bounded entries by Cauchy–Schwarz. Extract a subsequence on which every one converges to a PSD matrix M_i. Each limit matrix is a finite Gram matrix, so its quadratic expression is the squared norm of a finite vector polynomial P_i of degree <=k. The truncation loses no coefficient of degree <=k in any product, including products by the weights.

Multiplying the exact certificate by m^(2k) gives

    m^(2k)(f(z+m^-2 y)+epsilon_l)
       = sum_inactive g_i(z+m^-2 y) ||Q_i(y)||²
         + sum_active m² g_i(z+m^-2 y) ||Q_i(y)||².

Take coefficientwise limits through degree k. On the left the constant perturbation m^(2k)epsilon_l tends to zero, every lower-degree Taylor coefficient of f is zero, and its degree-k component becomes F. The inactive weights tend to their strictly positive constants g_i(z), and the scaled active weights tend to L_i. Consequently there is the exact truncated polynomial identity

    F(y) = sum_inactive g_i(z)||P_i(y)||²
           + sum_active L_i(y)||P_i(y)||²     mod terms of degree >=k+1.

Now prove all summands have no terms of degree <k. For each polynomial square factor p, its first nonzero homogeneous part of degree r contributes a first term of degree 2r for an inactive weight or 2r+1 for an active linear weight. Each leading form is nonnegative on U and is strictly positive somewhere on U, by the polynomial identity principle. If any first degree is <k, take the minimum first degree among these finitely many nonzero weighted square factors. Its coefficient in the total cannot be identically zero: a nonzero nonnegative leading form is positive somewhere on U and all the other leading forms at that degree are nonnegative. This contradicts the truncated identity. Thus each inactive factor starts in degree >=ceil(k/2) and each active factor in degree >=ceil((k-1)/2).

If k is even, only inactive factors can contribute at degree k, and their degree-k sum is a homogeneous SOS (absorb the positive constants). If k is odd, only active factors can contribute, and the degree-k sum is a sum of L_i times homogeneous squares. The stated nonrepresentation hypothesis is contradicted. Failure of an Omega bound would give precisely the forbidden sequence (including bounded D_l), so the lower bound follows.

This proof handles arbitrary finite vector lengths by fixed-dimensional Gram compactness rather than a bounded-square-count assumption. No convergence of entire polynomials of growing degree, only finite Taylor coefficients, is asserted.

## 4. Sharp odd-power lower bound

Under transversality the map v->(L_1(v),L_2(v)) is onto R². Hence U={L_1,L_2>0} is nonempty. For odd positive a,b, the leading form of f=g_1^a g_2^b at z has even degree k=a+b and is L_1^a L_2^b, which takes the negative value -1 at a vector mapped to (1,-1). It cannot be a homogeneous SOS, so section 3 gives the lower bound Omega(epsilon^(-1/(2(a+b)))). Additional inactive constraints do not change this argument.

## 5. Sharp odd-power upper bound

We extend A10's polynomial square-root approximation. For a fixed odd a=2r+1 and m>=1, set

    P_(m,s,a)(t) = t [1-(K_m(t)/K_m(-s²))^a]/(t+s²),   s>0.

The numerator is divisible by t+s², so this is a polynomial of degree <=a(m-1). On [0,1] it is between 0 and t/(t+s²). At a fixed set of a(m-1)+1 distinct nodes in [0,1], its evaluations are bounded by min(1,1/s²). The inverse Vandermonde matrix gives an integrable bound on each coefficient, for fixed m,a. The coefficientwise integral

    u_(m,a)(t)=(2/pi) integral_0^infty P_(m,s,a)(t) ds

is therefore a polynomial of the same degree bound. It satisfies 0<=u<=sqrt(t) and sqrt(t)-u<=sqrt(t) K_m(t)^a (using K_m(-s²)>=1 and the elementary integral of t/(t+s²)). With p_a(t)=t^r u_(m,a)(t),

    0 <= R_a(t):=t^a-p_a(t)^2 <= 2t^a K_m(t)^a <= c_a:=2/m^(2a)

on [0,1]. Both R_a and c_a²-R_a² are nonnegative interval polynomials of degree O_a(m). Markov–Lukacs plus t(1-t)=t(1-t)²+(1-t)t² gives quadratic-module certificates in the interval generators t,1-t of degree at most their polynomial degree plus one. Repeat for b.

Archimedeanity makes S compact. Choose constants B_i>max(0,max_S g_i), A=g_1/B_1, B=g_2/B_2. Both A,B are generators up to positive scalars, and 1-A,1-B are strictly positive on S, so they have fixed Putinar certificates. Composing interval certificates with A or B and replacing their generators gives Q(g) certificates of degree O(m). Let a'=A^a, b'=B^b, p=p_a(A), q=p_b(B), R=a'-p², T=b'-q². Then R,T,c_a²-R²,c_b²-T² have such certificates. As a is odd, a'=A*(A^r)² is itself in Q(g). Choose lambda=sqrt(c_b/c_a)>0, mu=1/lambda. Direct expansion gives

    a'b' + c_a c_b
       = a' q² + p² T + (lambda R+mu T)²/2
         + lambda²(c_a²-R²)/2 + mu²(c_b²-T²)/2.

Each term is in Q(g) with total degree O(m), independently of scalar coefficient sizes (degree, not bit complexity, is the quantity at issue). The constants c_a c_b=4/m^(2(a+b)) and the fixed B_i allow rescaling to g_1^a g_2^b+epsilon with m=ceil((4 B_1^a B_2^b/epsilon)^(1/(2(a+b)))) and addition of a nonnegative constant. This proves the matching upper bound. When either a or b is even, the original product is a square or one generator times a square, as claimed.

The construction even gives a multi-generator companion: for fixed positive integer exponents and all corresponding active gradients linearly independent at a common zero (other generators strictly positive there), the sharp exponent for the product is 1/(2(a_i+a_j)), where a_i,a_j are the two smallest odd exponents, provided at least two are odd. Indeed the implicit function theorem supplies a nearby point where exactly those two constraints vanish and all the others are positive; apply the local theorem to the positive extra factor. For the upper bound, factor even powers as squares, expand the odd-power factors using p_i²+R_i, and use the residual-product telescope from A10 section 6(a) with possibly unequal c_i: for any set J of >=2 residuals, C_J=prod c_i and R_J=prod R_i, the difference C_J²-R_J² is a sum of square multiples of c_i²-R_i². Hence R_J+C_J is in Q(g), and the remaining products of p_i² can absorb the shift using fixed interval certificates of 1-p_i² (since p_i²<=A_i^a<=1). Each C_J=O(m^-2(a_i+a_j)); multiplying a fixed square factor allows the scalar shift to be restored via a fixed positive complement by Putinar. If fewer than two exponents are odd, the product has a bounded-degree certificate. This companion requires joint gradient independence only for the lower bound's nearby face argument; the upper works for all fixed Archimedean generators.

## 6. Formal checks and scope

[ScaledJets11.lean](../sims/ScaledJets11.lean), exact blob 355f5c2e06acbf33445942bf11fd239e3223bb99, is an actual Lean 4.36.0-rc2 (import Std) implementation of the arbitrary-order finite-list convolution and weighted-square vanishing induction. The theorem `vanish_below` proves that exact vanishing of all lower coefficients of the sum forces the individual low coefficients of arbitrary many factors to vanish at each strictly feasible direction; `global_vanish` lifts this using the explicitly isolated identity principle; `even_nonnegative` proves that the total even leading form is nonnegative on every direction when the only weights are nonnegative constants and linear forms positive on the cone. The exact diagonal expression is available as `total_diagonal`, including the odd-degree case. The unequal-residual upper identity is checked algebraically. Seven printed axiom reports PASS (propext, Classical.choice, Quot.sound only; no sorryAx). The analytical localization, polynomial-identity principle, Gram compactness, limiting certificates, Chebyshev integral and interval membership bridges are proved or cited here; this is not end-to-end formalization of the real asymptotics.

The new theorem proves the original C2 lower bound by a different method and extends it to odd powers and leading homogeneous forms. The ordinary C2 upper bound was already known from recent quantitative degree results and A10's direct integral proof; the higher-power upper proof generalizes that construction. Bounded searches on 8 Dec 2026 found the known cube, simplex and lens cases and the recent Goel v2 Conjecture 5.1 still stating the general problem, but no matching general scaled-jet or odd-power rate theorem. This is not exhaustive priority. No separate original-problem increment is claimed.
