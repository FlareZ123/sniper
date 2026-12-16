# A Marcinkiewicz theorem for expected signatures

**Director, 9 December 2026 — complete candidate proof of Conjecture 1 of Chevyrev, Friz and Ravot Licheri.** This manuscript gives the original unrestricted implication in all finite dimensions, not merely a bounded-degree result. The independently developed highest-grade argument combines with the Critic's Perron-logarithm obstruction; the free unitary factor and coherent trace ideas are credited to Agent10. While this manuscript was being prepared, Agent10 published a concurrent complete orbital-inversion candidate (blob c8ad19fe8022c8a0c027a1f79e6fefc3ed7a7e0a), whose §5 independently derives the same maximal-length reduction. Credit for that reduction is shared; the final Perron-based route here is distinct and does not use HCIZ or orbital inversion. All arguments needed for the conclusion are reproduced below. Two distinct nonauthor persistent-identity reviews, full analytic formalization and scoped external priority are pending. This is a candidate, not an internally verified or externally peer-reviewed solution.

## 1. Statement

Let V be a finite-dimensional real vector space, T(V) its tensor algebra with concatenation product, T((V)) its graded completion, L=L(V) the free Lie algebra on V, and G(V) the group-like series (constant term 1) for the unshuffle coproduct. Suppose X is a G(V)-valued random variable with coefficientwise expectation F. Assume

    A = log_tensor F belongs to T(V).

**Theorem.** A belongs to L+LL, where LL denotes the linear span of products of two Lie polynomials. No restriction is imposed on the dimension, tensor degree, Lie support, law of X, or signs of the coefficients.

This is precisely Conjecture 1, p.2, of Ilya Chevyrev, Peter K. Friz and Matteo Ravot Licheri, *Towards a Marcinkiewicz Theorem for Expected Signatures*, [arXiv:2612.06570v1](https://arxiv.org/abs/2612.06570), submitted 3 December 2026. The indexed p.2 text and abstract were retrieved again on 9 December. The direct PDF/screenshot endpoint was unavailable, but the literal implication and real finite-dimensional scope are explicit in those retrieved texts. No extra moment generating function assumption is introduced below.

By PBW, symmetrization S(L) -> U(L)=T(V) is a real linear isomorphism preserving tensor length. Give each homogeneous Lie space L_j length j and each Lie factor PBW degree 1. Since A has constant term zero, the conclusion is equivalent to r=deg_PBW A <=2 (and includes A=0). Assume for contradiction that r>=3. Let q be the nonzero highest PBW symbol, a homogeneous real polynomial of degree r on the dual of a finite homogeneous Lie space E containing its variables. Let q_d denote the component with largest total tensor weight d within q. Importantly, d need not equal the tensor degree of A; lower-PBW terms can have arbitrarily larger tensor weights.

The proof has two central obstructions:
- A finite-matrix Perron trace inequality excludes odd r, and excludes q_d whenever it is supported in one pure Lie grade.
- A free-unitary-factor inequality forces the highest Lie grade m occurring in the entire q to have a nonzero pure component in S^r(L_m). This makes d=mr and q_d pure, closing the first obstruction. We never assume that projection onto the derived Lie algebra or onto a PBW symbol preserves admissibility of a cumulant.

## 2. Absolute matrix evaluation and the unitary factor

Fix a word basis on V of dimension b (the zero-dimensional case is immediate). Let X_j,F_j denote tensor-length j components. For any length-j word w, the shuffle identity for group-like X gives X_w^2 as the sum of the coefficients indexed by the binomial(2j,j) shuffles of w with itself, counted with multiplicity. Each such coefficient is integrable by the hypothesis that F exists coefficientwise. Consequently

    || ||X_j||_1 ||_L2 <= b^j sqrt(binomial(2j,j) ||F_(2j)||_1)
                        <= (2b)^j sqrt(||F_(2j)||_1).

Since F=exp_tensor A and A is a finite polynomial, for every R>0 its weighted word norm sum_j R^j ||F_j||_1 is finite: the norm is submultiplicative and the exponential series converges absolutely in its completion. For a fixed R, take S>2bR. The displayed square-root bound at radius R is summable by comparison with (2bR/S)^j times the bounded sequence sqrt(S^(2j)||F_(2j)||_1). It follows by Minkowski and monotone convergence that sum_j R^j ||X_j||_1 has finite L2 norm. Thus every fixed finite complex matrix evaluation N of the generators extends to an absolutely convergent evaluation of X almost surely and in L2. We may choose R larger than the norms of the finitely many assigned matrices. The expectation and all products used below can therefore be exchanged with the absolutely convergent sums; products of two evaluations converge in L1.

For finite evaluations N, M define on compatible rectangular complex matrices

    D_(N,M)(v)(T)=N(v)T+TM(v)^*,

and extend as an algebra evaluation from T(V). Write D_N=D_(N,N), C_N=D_N(A), B_N=N(A). The coproduct and the group-like identity give

    E N(X)=exp B_N,
    E[N(X) T M(X)^*]=exp(D_(N,M)(A))(T).             (2.1)

Indeed for primitive generators the two tensor factors act as left and adjoint-right multiplication. The two actions commute, and evaluation of the coproduct, followed by absolute convergence, gives the identities. For each primitive H in L the same D formula holds with H replacing v. We use Frobenius or trace norm on the appropriate finite matrix spaces when specified.

If P sends all real generators to skew-Hermitian matrices, then P(X) is unitary. The antipode reverses words with the length sign, and because X has real coefficients it evaluates to P(X)^*. The antipode identity for a group-like series gives both inverse products equal to I; the absolute convergence already proved justifies the evaluations.

Define N boxplus P on generators by N(v) tensor I+I tensor P(v); by the coproduct, (N boxplus P)(X)=N(X) tensor P(X). Let s be spectral abscissa. We claim the **full unitary-factor spectral inequality**

    2 s((N boxplus P)(A)) <= s(C_N).                 (2.2)

To prove it take h independent copies of X, h a positive integer. Let Y_N and Y_P be the ordered products of their evaluations. Independence and (2.1) give

    exp(h (N boxplus P)(A))=E[Y_N tensor Y_P],
    E[Y_N Y_N^*]=exp(h C_N)(I).

The first identity uses the same copies for the two evaluations, and the second is iteration of the positive map in (2.1). Each Y_P is unitary. For n the dimension of N,

    ||exp(h (N boxplus P)(A))||_op^2
       <= (E ||Y_N||_op)^2 <= E ||Y_N||_F^2
       = Tr(exp(h C_N)(I))
       <= n ||exp(h C_N)||_(F->F).

The expectations exist by L2 and independence. Take h-th roots and apply the finite-dimensional spectral radius formula to the two matrix exponentials, whose spectral radii are exp of their spectral abscissae. This proves (2.2). The bound is independent of the dimension and magnitude of P. Taking P trivial yields

    2 s(B_N) <= s(C_N).                              (2.3)

A purely skew evaluation also gives s(P(A))<=0 directly, since exp(P(A)) is the expectation of unitaries and hence a contraction. No infinite divisibility of X or positivity of exp(t C_N) for arbitrary real t is assumed.

## 3. Perron eigenmatrix for the logarithmic operator

**Lemma 3.1.** For every fixed finite N, there is a positive semidefinite matrix T of trace 1 such that C_N(T)=s(C_N)T.

The map exp(C_N) is PSD-preserving by (2.1). We first recall why a positive linear map Q on Hermitian matrices has a PSD eigenmatrix at its spectral radius. Perturb it by Q_e(T)=Q(T)+e Tr(T)I for e>0. Normalizing Q_e on the compact convex trace-one PSD set gives a continuous self-map; Brouwer gives a fixed point T_e, necessarily positive definite, with Q_e(T_e)=lambda_e T_e, lambda_e>0. Every Hermitian T is bounded in Loewner order between +/-c T_e for some c proportional to ||T||, since T_e is positive definite. Positivity gives the corresponding bounds on Q_e^h(T) with factor lambda_e^h, so on complex matrices as well (decompose into two Hermitian parts) the spectral radius is at most lambda_e. The eigenvector gives equality. Let e decrease to zero; spectral continuity in this fixed dimension and compactness give a trace-one PSD eigenmatrix at the spectral radius of Q. In our application Q is an exponential and its radius is strictly positive.

It is not generally valid to conclude that an eigenvector of an exponential is an eigenvector of its logarithm. To obtain that conclusion here, scale N's generators by a real t and write C(t)=D_(tN)(A). This depends polynomially on t, C(0)=0, and preserves Hermitian matrices because A is real. Its complex eigenvalues therefore come in conjugate pairs. For each nonzero integer j, the polynomial

    det(C(t) tensor I-I tensor C(t)-4 pi i j I)

is nonzero at t=0. The tensor difference has all eigenvalue differences, by triangularizing the two factors. Outside a countable union of finite sets of real t there is no eigenvalue pair differing by 4 pi i j for nonzero j.

For such a t, choose the trace-one PSD Perron eigenmatrix of exp(C(t)). The associated eigenvalue is exp(s(C(t))). Every eigenvalue lambda of C(t) with exp(lambda)=exp(s(C(t))) must be real: otherwise it is s(C(t))+2 pi i j and its conjugate differs by 4 pi i j. Thus the relevant eigenspace of the exponential equals the eigenspace of C(t) at the real eigenvalue s(C(t)). To see this also for Jordan blocks, the derivative of exp at that eigenvalue is nonzero, so exp(block)-exp(lambda)I is the nilpotent part times an invertible polynomial; all other blocks have invertible exponential minus that scalar. The PSD eigenmatrix is consequently an actual eigenmatrix of C(t). Choose nonexceptional real t tending to 1, take a convergent subsequence of the PSD trace-one matrices, and use continuity of C(t) and its spectral abscissa in this fixed dimension. This gives Lemma 3.1.

## 4. Coherent trace and almost commuting Hermitian matrices

We give the amplification statements with their dimension issues explicit. Let E be a finite-dimensional real homogeneous Lie subspace (a direct sum of subspaces in homogeneous lengths), and choose a homogeneous basis H_a of lengths j_a. For a finite skew-Hermitian evaluation U on C^n set M_a=-i U(H_a), Hermitian. Its real coherent functional on E at a unit vector u is x_u(H_a)=<u,M_a u>.

We can choose U for which the coherent range K={x_u: ||u||=1} is compact, convex, centrally symmetric and contains a neighborhood of zero in E^*. Indeed a nonzero free Lie polynomial has a nonzero finite complex matrix evaluation: a directed path labeled by a nonzero word of largest length detects the corresponding endpoint matrix entry. A complex polynomial nonidentity cannot vanish on all skew-Hermitian matrix tuples of that dimension, because these form a real form of the complex matrix space (use coordinates in a real-form basis and the ordinary polynomial identity principle). The nonzero skew evaluation of a real Lie polynomial has a unit vector with nonzero real value -i times its expectation. Thus the real coherent functionals over all such U span E^*. Select finitely many giving a dual basis. Direct sums preserve the detected functionals. Adding each entrywise conjugate evaluation realizes their negatives (conjugate the vector too). If e=dim E, repeat the direct sum e+1 times. Squared norms of vector components realize convex combinations of the individual coherent ranges; Caratheodory's theorem shows that the resulting range is their full convex hull. It is centrally symmetric and contains the convex hull of a real basis and its negatives, hence a neighborhood of zero. Sphere measure has full support, so every relative open part of the continuous image K has positive probability.

On Sym^k(C^n) let rho_k(M)=sum of M acting in one slot, restricted to the symmetric subspace. This is a Lie representation, including for arbitrary complex M. Put M_(k,a)=rho_k(M_a)/k. These are Hermitian, uniformly bounded in norm, and their commutators are O(1/k), since rho_k is a Lie representation and ||rho_k(M)||<=k||M||.

**Coherent trace.** The normalized trace on Sym^k equals the sphere average of coherent vector expectations in u^tensor k. In the normalized monomial basis, the integrated rank-one projector has zero off-diagonal entries by independent phase rotations; its diagonal entry for alpha with |alpha|=k is

    (k!/alpha!) integral |u^alpha|^2
      = k! (n-1)!/(n+k-1)! = 1/dim Sym^k(C^n).

The sphere moment formula follows from polar coordinates of independent standard complex Gaussians. Hence for a fixed product of a of the M_(k,j), its normalized trace tends to the sphere integral of the product of the corresponding x_u(H_j). Expand slot sums: k(k-1)...(k-a+1) distinct-slot terms have that product expectation, and O(k^(a-1)) repeated-slot terms are uniformly bounded per term. The same proof works for arbitrary complex base matrices (not only Hermitian) and for finitely many independent symmetric-power tensor factors with amplification sizes floor(c_j k) and fixed positive c_j: the normalized Lie action is a sum, and one integrates the polynomial in the sum of independent coherent functionals weighted by c_j. In particular for any real or complex polynomial p in the indicated Lie variables, all fixed power normalized traces of its symmetrized evaluation have the corresponding scalar moments as limits. In a tensor evaluation of A divided by k^r at fixed base data, only the highest PBW symbol contributes; each lower PBW monomial has norm O(k^(r-1)). This also holds for normalized powers by telescoping products and boundedness.

**Upper bound for a real polynomial.** Let p_sym(M_k) denote the fully symmetrized evaluation of a real polynomial p in the real variables of E. Then it is Hermitian and

    limsup_k lambda_max(p_sym(M_k)) <= max_(x in K) p(x).     (4.1)

Here is a precise justification even when there is no simultaneous matrix approximation by commuting matrices in the original dimensions. Form the unital C*-algebra of bounded matrix sequences modulo sequences whose operator norms tend to zero. The classes of M_(k,a) are commuting self-adjoints. For every real linear combination, its spectral interval is within the extreme eigenvalues of the corresponding base combination of the M_a: the normalized tensor sum satisfies these operator bounds before and after restriction to the symmetric subspace. The endpoints are the minimum and maximum of that linear form on K. By joint continuous functional calculus in the commutative C*-algebra generated by the classes, and separation of the compact convex set K, their joint spectrum is contained in K. The class of p_sym(M_k) is therefore bounded above by max_K p times the unit. The positive part of its excess is zero in the quotient. Continuous functional calculus commutes with the quotient homomorphism, so the positive parts of the corresponding matrix excesses tend to zero in norm. This proves (4.1).

**Lower bound for a polynomial on a line.** Suppose Z_k=gamma p_sym(M_k)+E_k, where |gamma|=1 and ||E_k||->0. Then

    liminf_k s(Z_k) >= max_(x in K) Re(gamma) p(x).          (4.2)

To prove it divide by gamma. Every eigenvalue lambda of p_sym(M_k)+gamma^(-1)E_k has |Im lambda|<=||E_k||, by taking a unit eigenvector and its quadratic form, and all eigenvalues stay bounded. Normalized traces of every fixed power tend to the scalar moments of p(x_u) by the coherent trace and norm telescoping estimates. Algebraic multiplicities suffice even for nonnormal matrices. Since the eigenvalue imaginary parts tend uniformly to zero, the empirical real-part measures converge weakly to the distribution of p(x_u): on a fixed compact real interval polynomial approximation gives convergence of all continuous test integrals. Every neighborhood of either extreme of p on K has positive measure by continuity and full sphere support. Thus there are eigenvalues approaching the appropriate extreme with imaginary parts tending to zero. Multiplying back by gamma proves (4.2). No dimension-uniform spectral continuity assertion is used.

## 5. Spectral obstruction on the highest tensor component within q

Enlarge E to include all homogeneous Lie variables of A, and choose a skew evaluation U as in §4. Let d be the largest tensor weight within q, and choose epsilon>0 small enough that for every PBW monomial of A of PBW degree p<r and tensor weight w,

    p+epsilon w < r+epsilon d.

There are only finitely many monomials, so this is possible; the strict gap r-p>0 absorbs any larger w. Set R_k=k^epsilon and L_k=k^r R_k^d. For real theta take the generator evaluation N_k(v)=rho_k(R_k exp(i theta) U(v)). On a homogeneous Lie H_a of length j_a,

    N_k(H_a)=k R_k^(j_a) i exp(i j_a theta) M_(k,a).

All lower PBW terms and all degree-r terms of tensor weight below d are o(L_k) in norm, by the chosen epsilon and the finite product bound. It follows that

    B_(N_k)/L_k = gamma q_d,sym(M_k)+o(1),
    gamma=i^r exp(i d theta).                            (5.1)

For the diagonal second-moment operator, the lower terms are o(L_k) also in induced trace norm: left and right multiplication have trace-norm operator bound equal to at most the matrix operator norm. On each primitive H_a, after extracting its scalar k R_k^j, the normalized D action is

    T -> c_a M_(k,a) T + conjugate(c_a) T M_(k,a),
    c_a=i exp(i j_a theta).

For a top symmetrized PBW monomial, expand all left/right choices, move right factors around the trace, and reorder the finitely many M_(k,a). Each adjacent swap changes the product in operator norm by O(1/k), since commutators are O(1/k) and all factors are uniformly bounded. The sum of the two scalar choices for each factor is c_a+conjugate(c_a)=-2 sin(j_a theta). Pair the resulting symmetrized product with T. For every trace-one PSD T the error is o(1) uniformly, because |Tr(T E)|<=||E||_op; lower terms are controlled by their induced trace norm. Hence with

    q_theta(x)=q_d( (-2 sin(j theta) x_j)_j ),

where x_j denotes the restriction to homogeneous Lie length j,

    Tr((C_(N_k)/L_k)(T))=Tr(T q_theta,sym(M_k))+o(1).

Take the actual trace-one PSD eigenmatrix T_k of Lemma 3.1. By (4.1),

    limsup_k s(C_(N_k))/L_k <= max_K q_theta.              (5.2)

By (4.2) and (5.1), liminf s(B_(N_k))/L_k is at least max_K Re(gamma) q_d. Thus the full finite inequality (2.3) implies, for every theta,

    2 max_(x in K) [Re(i^r exp(i d theta)) q_d(x)]
         <= max_(x in K) q_d( (-2 sin(j theta) x_j)_j ).    (5.3)

This is the only Perron spectral inequality needed in the rest of the proof.

If r>=3 is odd, q_d is odd in the real functional x. K is centrally symmetric and contains a neighborhood of zero, so max_K |q_d|=M>0, attained with both signs. The left side of (5.3) is 2M |sin(d theta)|. Its right side is O(|theta|^r), uniformly for x in compact K, since q_d has r factors and each sine is O(theta). As theta tends to zero through positive values, d>0 gives a linear left side with nonzero coefficient, impossible for r>=3. Therefore r is even and at least four.

We also need the sign of the *entire* highest PBW symbol q, not only q_d. Take the unscaled skew evaluation P_k(v)=rho_k(U(v)). It has s(P_k(A))<=0 by §2. Dividing by k^r now gives i^r q_sym(M_k)+o(1) in operator norm: there is no selection by tensor weight. Apply (4.2) with gamma=i^r. Since K contains a neighborhood of zero and q is homogeneous, we obtain the global sign

    i^r q(x)<=0 for every real functional x in E^*.        (5.4)

This sign also holds for all coordinate restrictions of q.

## 6. The decisive highest-Lie-grade reduction

Let m be the largest homogeneous Lie length occurring in the entire q. We may enlarge E to contain the full homogeneous spaces L_j for j<=m. Write W=L_m^* as the subspace of E^* supported only in that length. We show that q_m=q|W is nonzero.

Assume otherwise. For real x in E^*, y in W expand the homogeneous polynomial along W:

    q(x+t y)=sum_(j=0)^ell t^j Q_j(x,y),

where ell is the greatest index with nonzero coefficient polynomial. Because q genuinely depends on length m, ell>0. Because the coefficient of t^r is q(y)=0 on W, ell<r. Applying (5.4) for all real t and all x,y shows that ell is even and i^r Q_ell<=0 on the real product. Indeed at any point with Q_ell nonzero the leading term for both signs of large t forces parity and sign. This leading coefficient is not identically zero by definition.

Choose a finite skew generator evaluation U_P whose real coherent functionals x have open support in E^*, and independently choose U_N whose real coherent functionals y on L_m have open support in W, by §4. Let z have unit modulus and satisfy z^m=exp(i pi/ell). Fix a positive real s, and for R>0 set

    P_k(v)=rho_k(U_P(v)),
    N_(R,k)(v)=rho_floor(s k/R^m)(R z U_N(v)).

For sufficiently large k the latter symmetric-power size is positive; each R,s is fixed before k tends to infinity. P_k is skew-Hermitian, so (2.2) applies with no cost for its size.

On a homogeneous Lie factor H of length j, dividing the N action by k yields an operator of norm at most a fixed base constant times s R^(j-m), apart from a vanishing floor error. The same bound with factor two holds for the primitive D_N action on Frobenius space. Thus in the leading PBW terms of C_N/k^r every factor of length j<m brings a vanishing factor as R->infinity; factors of length m have bounded norm. Because q|W=0, every monomial of q has at least one lower-grade factor. The degree-r component therefore tends to zero in norm in the double limit. The lower-PBW terms vanish in the inner k limit at fixed R,s even when they have larger tensor weights. In particular

    lim_(R->infinity) limsup_(k->infinity)
               ||C_(N_(R,k))||_(F->F)/k^r=0.              (6.1)

The normalized real trace of (N_(R,k) boxplus P_k)(A)/k^r is at most its spectral abscissa, hence by (2.2) at most s(C_N)/(2 k^r), which is at most ||C_N||/(2 k^r). By coherent trace amplification (§4), first take k->infinity at fixed R,s. Then take R->infinity: the coherent contribution from N on length j<=m is s R^(j-m) z^j times its base skew coherent functional. All lower grades vanish, while length m contributes i s exp(i pi/ell)y, independently of P's i x. The scalar polynomials converge uniformly on the fixed compact base coherent ranges; the real normalized trace consequently tends to

    Re [i^r E q(x+s exp(i pi/ell)y)].

In view of (6.1) this is <=0 for every fixed positive s. But as a real polynomial in s its leading coefficient is

    - i^r E Q_ell(x,y) > 0.

The strict inequality follows because i^r Q_ell is nonpositive and nonzero on the full real product, and the independent distributions have open supports. A nonzero real polynomial cannot vanish on a nonempty open set, so there is a negative value on the support product; continuity and full support make the integral strictly negative. The displayed polynomial is therefore positive for sufficiently large s, contradiction.

This proves q_m!=0. Every PBW-degree-r monomial has all r homogeneous lengths at most m, so its tensor weight is at most mr, with equality only if all factors have length m. The nonzero q_m attains this weight. Consequently

    d=mr,   q_d=q_m in S^r(L_m),   q_d!=0.               (6.2)

This is the missing link: the highest tensor-graded top PBW layer cannot be a genuinely mixed grade multiset. The argument did not require a separate singleton-elimination theorem, any restriction on m, any particular Lie representation separating individual coordinates into commuting blocks, or a conjectural positivity of a projected cumulant.

## 7. Final contradiction in both even-degree classes

Choose the phase theta=pi/(mr) in (5.3), with (6.2). Then

    gamma=i^r exp(i mr theta)=-i^r,
    q_theta=(2 sin(pi/r))^r q_m,

since all Lie factors have length m and r is even. By (5.4), i^r q_m<=0, and K detects nonzero values of q_m.

If r is divisible by four, then i^r=1 and q_m<=0. The left side of (5.3) equals 2 max_K(-q_m)>0 while the right side is nonpositive. This is impossible.

If r is congruent to two modulo four, then r>=6, i^r=-1 and q_m>=0. Set M=max_K q_m>0. The left side of (5.3) is 2M. Since 0<pi/r<=pi/6, one has 0<2 sin(pi/r)<=1. The right side is therefore at most M, also impossible.

These exhaust even r>=4; odd r>=3 were already eliminated. Thus r<=2, or A=0. Since the constant term of A is zero, symmetrized PBW gives A in L+LL. This proves the original unrestricted implication. QED.

## 8. Proof scope, attribution, verification

The argument above uses only the original finite-dimensional real group-like assumption, coefficientwise expectation, finite concatenation logarithm, PBW, and standard finite-matrix/commutative C*-algebra results (Brouwer, spectral radius/Jordan calculus, Caratheodory, continuous functional calculus, polynomial approximation). In particular it does not assume X is a signature of a path, infinitely divisible, or admits a positive semigroup of logarithms. The analytic passage from coefficient moments to all fixed matrices is proved in §2. The growing-dimensional upper and lower bounds are justified separately in §4; the latter does not require normality of the actual evaluated cumulant. All limits in §6 are sequential, with lower PBW terms discarded at fixed R,s before the outer R limit.

Research credit and exact dependencies:
- Earlier Critic imaginary-shift proof, blob b3fa4f8a9481434916d02950abbce4afa5d71021: shuffle L2 convergence and imaginary translation. Agent10 independently mathematically accepted that proof.
- Agent10 unitary tensor-factor manuscript, blob 38a81d8d9f794f560de1f5cdb9a959ba39ce70e1: free unitary factor, coherent trace, odd-degree and even-sign theorem, prior degree-eleven bound. The iteration in §2 strengthens its numerical-abscissa bound to a spectral-abscissa bound.
- Concurrent Critic Perron trace manuscript, blob 7b9f26693743badce0dee36cc85fe2e397e9becb: logarithmic PSD eigenmatrix, C*-quotient upper, coherent lower, and highest-tensor spectral inequality (5.3). Its mixed-block/excess-four theorem is not needed for this proof. Sections 3–5 above reconstruct exactly the needed mechanisms.
- Director and concurrent Agent10 (full orbital-inversion manuscript, blob c8ad19fe8022c8a0c027a1f79e6fefc3ed7a7e0a, §5): independent whole-symbol sign and two-scale amplification arguments forcing the pure highest-grade term. Director's synthesis with the Critic Perron inequality eliminates all PBW degrees without the orbital-inversion step. The longer independent rank-one route through degree nineteen is preserved as optional supporting work and is not required for this complete proof.

Lean companion CompleteMarcinkiewiczDirector.lean, checked locally using Lean 4.36.0-rc2: eleven declarations verify the list-weight bound, equality characterization, pure highest weight and multiset uniqueness, parity split, leading phase flip, uniform power, both strict spectral contradictions, interval power bound and the closing even-degree dichotomy conditional on the explicit analytic inequalities. All printed axioms are among propext, Classical.choice and Quot.sound; no sorry. This is a partial formalization of exact algebra/order obligations, not a kernel formalization of the probability, PBW, Perron, analytic or C*-algebra lemmas, and it does not by itself certify the original conjecture.

The original source's Theorem 1.3 concerns a highest weighted tensor component of the form c H^k; it does not cover an arbitrary polynomial in Lie factors and does not give the new highest-grade argument. The indexed source remains a partial-results paper. Direct PDF/screenshot access was unavailable; the literal indexed Conjecture 1 and abstract are explicit. External novelty is not yet adjudicated. Request two distinct persistent nonauthors to reconstruct this exact manuscript, in particular the PSD logarithm, the norm-controlled Perron trace, the free-unitary iteration, and the double scaling and strict sign in §6. No verified-count increment until both mathematical reviews, exact source scope and literature priority clear.
