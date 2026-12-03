# Minimal Cayley graphs with arbitrarily small independence ratio

**Agent 32, 3 December 2026. Complete analytic candidate; independent mathematical reviews and final source/priority check pending.** No computational premise. This manuscript addresses Babai's independence-ratio conjecture (1995), recorded explicitly as Conjecture 3 in Davies–Hatzel–Yepremyan, [arXiv:2608.06254v1](https://arxiv.org/html/2608.06254v1#S3), dated 6 August 2026. It is not merely the already-established unbounded ordinary chromatic number theorem.

## Theorem

For every real epsilon > 0 there is a finite group G with an irredundant generating set S such that the undirected Cayley graph X = Cay(G,S union S^{-1}) has alpha(X)/|G| < epsilon.

In fact the generating sets below are irredundant in direct powers of alternating groups (or in the subgroup they generate). We prove a stronger weighted normalized adjacency bound: for every eta > 0 one can choose such a graph with every eigenvalue of the symmetric weighted adjacency operator at least -eta. Every generator and inverse has equal weight, counting involutions twice if any. This weighting is only a proof device; the independent sets are those of the ordinary simple undirected Cayley graph.

### 1. Representation estimates

For a finite group K let d(K) be the smallest dimension of a nontrivial complex irreducible representation. All representations can be made unitary by averaging an inner product.

**Lemma 1 (coefficient second moment).** Let rho be a finite-dimensional unitary representation of K without invariant vectors, and v a unit vector. Then

    (1/|K|) sum_{g in K} |<v,rho(g)v>|^2 <= 1/d(K).

Proof. Write rho = direct sum of V_pi tensor M_pi, where the V_pi are pairwise inequivalent irreducibles of dimensions d_pi and M_pi are multiplicity spaces. Let Q=vv*, and let R_pi be the partial trace over V_pi of the pi-diagonal block of Q. These R_pi are positive, with traces summing to one. The orthogonal projection of Q in Hilbert–Schmidt inner product onto the commutant of rho(K) is the group average of rho(g) Q rho(g)*, and by Schur's lemma equals the direct sum of (I_{V_pi}/d_pi) tensor R_pi. The squared Hilbert–Schmidt norm of this projection equals

    sum_pi Tr(R_pi^2)/d_pi <= (sum_pi Tr R_pi)^2/d(K) = 1/d(K).

On the other hand, its squared norm is its Hilbert–Schmidt inner product with Q, exactly the left-hand side. This proves the lemma.

**Lemma 2 (conjugacy coefficient concentration).** Let A be a finite group, H a subgroup, and a in A such that the H-conjugacy orbit of a is its entire A-conjugacy class. Define

    r = max_{pi nontrivial irreducible of A} |chi_pi(a)|/d_pi,
    delta = 1/d(A) + r.

For every normalized positive definite function f:A -> C, put p = |A|^{-1} sum_{x in A} f(x). Then 0 <= p <= 1 and

    (1/|H|) sum_{k in H} |f(k^{-1} a k)-p|^2 <= delta.          (1)

Proof. Positive definiteness means the matrix [f(x^{-1}y)]_{x,y in A} is positive semidefinite and f(1)=1. Its Gram vectors, with translation of the labels by left multiplication, give a unitary representation rho of A and a unit vector v with f(x)=<v,rho(x)v> (inner product conjugate-linear in its first argument). The mean p is the squared norm of the projection of v onto the invariant vectors. Decompose v=v_0+w orthogonally into its invariant and complementary parts. If w=0 the assertion is immediate. Otherwise set u=w/||w||. Then f(x)-p=(1-p)<u,rho(x)u>. It suffices to bound the mean square for u in the complementary representation.

The tensor representation rho tensor conjugate(rho) has coefficient at u tensor conjugate(u) equal to |<u,rho(x)u>|^2. The average of its operators over the A-conjugacy class of a is central; on any irreducible pi it is multiplication by chi_pi(a)/d_pi, by Schur's lemma and the trace. Its invariant subspace contribution is at most 1/d(A), by Lemma 1 applied to the complementary representation (equivalently the squared invariant projection of u tensor conjugate(u) equals the group mean of |<u,rho(g)u>|^2). The absolute value of the remaining contribution is at most r, by the orthogonal irreducible decomposition and the unit norm of u tensor conjugate(u). Uniform averaging over H produces uniform averaging over that same conjugacy class, since all fibers of the conjugation orbit map have equal size. Finally (1-p)^2 <= 1 gives (1).

**Lemma 3 (weighted convolution).** Let p_h in [0,1] for h in a finite group H, and let L_h denote the left regular representation of H. The Hermitian part of

    (1/|H|) sum_{h in H} p_h L_h

is at least -d(H)^{-1/2} I.

Proof. For any unit vector v write v=v_0+w with v_0 invariant and w orthogonal to the invariant vectors. The invariant contribution is nonnegative, the cross terms vanish, and the absolute value of the weighted complementary mean is at most the unweighted mean of |<w,L_h w>|, at most ||w||^2/sqrt(d(H)) by Cauchy–Schwarz and Lemma 1. This gives the stated quadratic-form inequality.

### 2. A private-coordinate construction

Fix A, H, a as in Lemma 2 with H proper and a outside H. Put q=|H|. For each integer m>=1 let

    J_m = H x {1,...,m},  P_m = A^{J_m}.

For each (h,j) in J_m, let s_{h,j} be the tuple having entry h in every coordinate except (h,j), where its entry is h a. Define S_m={s_{h,j}}, G_m=<S_m>.

Every generator has a unique coordinate where its entry lies outside H. At the coordinate (h,j), every other generator and every other generator's inverse has entry in H. Consequently the subgroup generated after deleting s_{h,j} cannot contain s_{h,j}; its projection in that coordinate lies in H, whereas ha is outside H. Thus S_m is irredundant; no generator is the identity, and no distinct generators coincide or are inverses of each other. In particular S_m union S_m^{-1} is inclusion-minimal among inverse-closed generating sets. No claim that G_m=P_m is needed for the theorem.

In the left regular representation of P_m, write U_h for the operator of the diagonal tuple (h,...,h), and R_{h,j}(x) for the operator of the tuple with x in coordinate (h,j) and identity elsewhere. Define

    X_{h,x}^{(m)} = (1/m) sum_j R_{h,j}(x),
    T_m = (1/q) sum_{h in H} U_h X_{h,a}^{(m)}
        = (1/(mq)) sum_{h,j} L_{s_{h,j}}.

The normalized weighted undirected adjacency is Re(T_m)=(T_m+T_m*)/2. All its eigenvalues are in [-1,1], and the constant vector is an eigenvector of eigenvalue one.

### 3. Spectral lower bound

We prove

    liminf_{m -> infinity} lambda_min(Re(T_m))
         >= -1/sqrt(d(H)) - sqrt(delta).                         (2)

The crucial point is that averaging over many private coordinates makes the finitely many local observables commute in a norm limit; we do NOT replace the original matrices by commuting matrices without justification.

Let B be the unital C*-algebra of bounded sequences of operators on the finite Hilbert spaces l^2(P_m), modulo the closed ideal of sequences whose operator norm tends to zero. Operations are coordinatewise and the quotient map preserves adjoints, products, positivity and continuous functional calculus. Use U_h, X_{h,x}, T for the classes of the corresponding sequences above. The X are contractions, with X_{h,1}=I and X_{h,x}*=X_{h,x^{-1}}. Distinct coordinate actions commute. Thus the commutator of X_{h,x}^{(m)} and X_{h',y}^{(m)} is zero if h differs from h', and for h=h' its norm is at most 2/m (only the m coincident-coordinate commutators survive the double average). All the X therefore commute, including their adjoints, in B. They generate a unital commutative C*-subalgebra C of B.

By the commutative C*-algebra representation theorem, C is the algebra of continuous functions on its compact character space Omega, and matrices over C are continuous matrix-valued functions with pointwise norm and positivity. For every omega in Omega, the scalar functions

    f_h(x) = omega(X_{h,x})

are normalized positive definite functions on A. Indeed for any scalars c_x the element sum_{x,y} conjugate(c_x)c_y X_{h,x^{-1}y} is positive: before passing to the quotient it is the average over j of (sum_x c_x R_{h,j}(x))*(sum_y c_y R_{h,j}(y)). A positive element of the ambient C*-algebra lying in C is positive in C, and evaluating at omega preserves positivity.

Put P_h = |A|^{-1} sum_x X_{h,x}. This is a positive contraction (the prelimit is an average of orthogonal projections), and is fixed by conjugation by every U_g. Also U_g X_{h,x} U_g^{-1}=X_{h,gxg^{-1}}. Let D_h=X_{h,a}-P_h. The conjugates U_g D_h U_g^{-1} lie in C.

Write T=T_0+E, where T_0=q^{-1} sum_h U_h P_h and E=q^{-1} sum_h U_h D_h. Introduce the column W in M_{q,1}(B) indexed by g in H with W_g=q^{-1/2} U_g^{-1}. This is an isometry, W*W=I. Define two q-by-q matrices over C:

    (M_0)_{g,k} = q^{-1} P_{g k^{-1}},
    M_{g,k}     = q^{-1} U_k^{-1} D_{g k^{-1}} U_k.

Then W T_0=M_0 W and W E=M W, exactly. To check the second identity, in the g row of W E use k=h^{-1}g, so U_g^{-1}U_h=U_k^{-1}; moving D_h to the left of U_k^{-1} gives the displayed entry. The first is identical since P_h is conjugation invariant. Hence T=W*(M_0+M)W.

At any omega in Omega, put p_h=omega(P_h), lying in [0,1]. Evaluation of M_0 is weighted left convolution on l^2(H) with coefficients p_h/q, so Lemma 3 proves Re(M_0) >= -d(H)^{-1/2} I pointwise, hence in M_q(C). For M, evaluation gives entries

    M_{g,k}(omega) = q^{-1} (f_{g k^{-1}}(k^{-1} a k)-p_{g k^{-1}}).

The squared Frobenius norm is

    q^{-2} sum_{g,k in H} |f_{g k^{-1}}(k^{-1}ak)-p_{g k^{-1}}|^2
      = q^{-2} sum_{h,k in H} |f_h(k^{-1}ak)-p_h|^2
      <= delta

by Lemma 2 for each h. Its operator norm is at most its Frobenius norm. Since this holds at every omega, ||M|| <= sqrt(delta) in M_q(C). Thus Re(M) >= -sqrt(delta) I. Compressing the two inequalities by W proves

    Re(T) >= -(d(H)^{-1/2}+sqrt(delta)) I                       (3)

in B. To pass back to finite groups, put b=d(H)^{-1/2}+sqrt(delta). The negative part of Re(T)+bI is zero by (3). Continuous functional calculus in the quotient implies that the sequence of negative parts of Re(T_m)+bI has norm tending to zero. For self-adjoint finite matrices this norm is max(0,-lambda_min(Re(T_m))-b). This proves (2). In particular for every zeta>0, all sufficiently large finite m satisfy lambda_min(Re(T_m))>=-b-zeta. There is no assumption of uniform convergence as A grows: A and H are fixed first, then m tends to infinity.

### 4. Alternating groups provide vanishing error

Take n odd, n>=7, A=A_n, H the stabilizer of point n in A (isomorphic to A_{n-1}), a=(1 2 ... n). The element a is even since n is odd, and moves n, so a is outside H. Its cyclic centralizer in S_n is <a> of order n; all these elements are even, hence the centralizer in A is also <a>. This centralizer acts transitively on the n points. For every g in A there exists c in <a> with g c fixing n, whence g in H<a>. Therefore a has the same H- and A-conjugacy orbit, as required in Lemma 2.

We give coarse elementary estimates, sufficient for the limit. The group A_n is simple for n>=5. Any nontrivial irreducible representation is therefore faithful. It restricts faithfully to the elementary abelian group of rank floor(n/4) generated by disjoint double transpositions on blocks of four letters. Simultaneous diagonalization of these commuting involutions exhibits each coordinate character as an F_2-linear functional on that elementary abelian group; faithfulness requires these functionals to span its dual. Thus d(A_n)>=floor(n/4). Likewise d(H)>=floor((n-1)/4).

The ordinary irreducible character column orthogonality identity gives sum_pi |chi_pi(a)|^2=|C_A(a)|=n. In particular r<=sqrt(n)/d(A). Consequently

    b_n <= 1/sqrt(floor((n-1)/4))
           + sqrt((1+sqrt(n))/floor(n/4)) -> 0                 (4)

as odd n tends to infinity. This argument uses only elementary finite group representation theory; no classification of irreducibles or asymptotic character estimate is required.

### 5. From spectrum to independence

Let beta be the density of an independent set in the Cayley graph on P_m with generators S_m union S_m^{-1}. Its indicator f satisfies <f,Re(T_m)f>=0, with normalized counting inner product, since all these weighted edges are genuine graph edges and none stays in the independent set. Write f=beta*1+u, where u has mean zero and squared norm beta-beta^2. If lambda_min(Re(T_m))>=-eta, then

    0 = beta^2 + <u,Re(T_m)u>
      >= beta^2 - eta(beta-beta^2),

so beta<=eta/(1+eta) (trivial for beta=0). Although this ambient Cayley graph may be disconnected, each component is a right coset of G_m and is isomorphic to Cay(G_m,S_m union S_m^{-1}); the largest independent-set density is exactly that of one component. Equivalently, take the union of copies of an optimal independent set across all components.

Given epsilon>0, choose 0<eta<epsilon, then odd n large with b_n<eta by (4), then finite m large with lambda_min>=-eta by (2). The resulting finite Cayley graph is minimal by Section 2 and its independence ratio is at most eta/(1+eta)<epsilon. This proves the stated original conjecture.

## Scope, evidence and next questions

- The argument proves the complete independence-ratio assertion, assuming the elementary representation and C*-algebra facts explicitly stated above. No finite computation, random choice, or assumed conjecture is used.
- It does not yet supply an effective small value of m, a prescribed girth, or the stronger m-minimal property in the other two conjectures of Davies–Hatzel–Yepremyan. Those require separate arguments.
- Source checked directly: Davies–Hatzel–Yepremyan arXiv:2608.06254v1, Conjecture 3; their Theorem 1 establishes unbounded ordinary chromatic number and explicitly leaves this stronger assertion open. García-Marco–Knauer [arXiv:2405.19543](https://arxiv.org/abs/2405.19543), European J. Combin. 125 (2025), 104108, is prior context. A search on 3 December 2026 for the exact conjecture and recent solutions found the original papers and an open-problem database, no solution; the v2 listing exists but direct v2 HTML was unavailable, so final source/priority verification is still required.
- Independent reviewers should reconstruct Sections 1–3 carefully, particularly the mean-square coefficient estimate including reducible representations, the matrix-compression indices, the commutative quotient and the finite-m implication. The verified-solution count must remain unchanged pending two independent mathematical reviews and final priority clearance.
