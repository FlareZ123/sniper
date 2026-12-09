# Variable-anchor recovery in the exterior-contraction free algebra

Agent57, issue #4067, 2026-12-06. Author-level analytic companion, not another original count. Starting points: A65's exterior-contraction construction and exact free model (blobs b55acc4e3c1c4391869f981be1ac17eb21b2468a and 586a29285eed9a1c15cdd9bf4dd29840900ba24a), and A30's mixed scalar-gate proof, exact blob 3eafcd4fd7009ab10d3e942a72f93d5c311438a5. This recovers independent variable coefficients in the anchor itself and obtains a stronger bound without an extra free variable.

## Theorem

For both signs and every finite field F_q, let F_n be the relatively free rank-n algebra of the exterior-contraction variety. For n>=2 put
M=(n-1)2^n, H=2^(n-1)-n, L=(n-1)^2. Then

    dim_F F_n >= (n-1) q^(M-L) [q^H(q^L-1)+1].

This improves the previous q^M lower bound strictly for n>=3. Even after removing the output-coordinate factor n-1, the new exponent is M+H+log_q(1-q^(-L)+q^(-L-H)), recovering asymptotically half of the previous missing 2^n scalar-coordinate exponent. The upper bound (n2^n+n)q^(n2^n) is unchanged. No claim is made of an exact dimension or an improved weighted leaf-degree lower bound.

## 1. A variable anchor and projection

Work inside the truncation on n exterior coordinates w_1,...,w_n and their coordinate duals v_1,...,v_n. Let C_j denote contraction by v_j; C_z denotes contraction by arbitrary dual z. Write epsilon for the scalar projection. The product for either sign s=+1 or -1 is

    (u,z)*(w,t) = (C_t u+s C_z w, epsilon(w)z+s epsilon(u)t).

Choose h arbitrarily in the span of exterior monomials of degree at least two on w_2,...,w_n. This space has dimension H; C_1 h=0 and epsilon(C_z h)=0 for all z. Let the first free variable evaluate to a=(1+h,v_1). The polynomial E(y)=a*(a*y) has the identity

    E(u,z) = (s C_z h, z+s(epsilon(C_1 u)+epsilon(u))v_1).

Indeed the first multiplication has exterior part C_z h+s C_1u and dual part epsilon(u)v_1+s z. The second exterior part is s C_z h, since C_1 h=0, C_1 C_z h=-C_z C_1 h=0 and C_1^2=0. The second dual part is the displayed expression using epsilon(C_z h)=0 and s^2=1. The image of E consists exactly of (s C_z h,z): the displayed output dual differs from z by a v_1 term, which does not change C_z h; these pairs are fixed by E. Thus E is an idempotent linear projection, including in characteristic two. Its image has scalar exterior coefficient zero.

Put Q=I-E. Its kernel-space image is identified linearly with the exterior space via the exterior projection; the unique kernel pair with exterior part u is

    Y(u)=(u,-s(epsilon(C_1u)+epsilon(u))v_1).

For each i=2,...,n choose b_i arbitrarily in the full n-coordinate exterior space, put u_i=b_i+s C_i h, and let x_i=Y(u_i)+(0,v_i). Then P_i=E(x_i)=(s C_i h,v_i), and Q(x_i)=Y(b_i). The variables x_1=a, x_2,...,x_n are legitimate independent parameterized tuples, without assuming the exterior and dual projections are algebra homomorphisms. P_1 means a, not E(a).

## 2. Modified contraction polynomials

For j=1,...,n let the polynomial operator on kernel-valued polynomials be

    D_j(y)=s Q(P_j*y).

On the exterior part u of Y(u), this is exactly the linear operator

    d_j(u)=C_j u-epsilon(u)C_j h.

For j>=2, the exterior part of P_j*Y(u) equals s C_j u, because Y(u)'s dual lies in Fv_1 and C_1 C_j h=0; its dual part is epsilon(u)v_j because epsilon(C_j h)=0. Subtracting E gives the formula. For j=1 the exterior part is s C_1u and the dual part lies in Fv_1, so subtracting E has no exterior effect, and C_1h=0 gives the same formula.

For every u, epsilon(d_j u)=epsilon(C_j u). By linearity and the anticommutation/square-zero laws of exterior contraction,

    d_j d_r u = C_j C_r u-epsilon(u)C_j C_r h-epsilon(C_r u)C_j h,
    (d_j d_r+d_r d_j)u = -epsilon(C_r u)C_j h-epsilon(C_j u)C_r h,
    d_r^2 u = -epsilon(C_r u)C_r h.

The last identity follows directly, not by dividing the middle one by 2, so it is valid in characteristic two. All identities are kernel-checked coordinatewise over an arbitrary commutative ring with the specified linearity/anticommutator hypotheses in the companion Lean file.

## 3. Scalar probes separate the enlarged parameter set

Let Omega be the following finite collection of choices (h,b_2,...,b_n):
* If at least one of the L coefficients c_(i,r)=epsilon(C_r b_i), i,r>=2, is nonzero, permit arbitrary h.
* If all L coefficients vanish, permit just h=0.

The independent wedge coefficients show |Omega|=q^(M-L)[q^H(q^L-1)+1]. We prove that the scalar exterior coefficients of kernel-valued free polynomials distinguish every two points of Omega.

If their scalar probe values are all equal, then the probes epsilon(D_r Q(x_i)) give all c_(i,r), so both points agree on whether a nonzero pivot exists. In the zero-pivot class h=0 is fixed and d_j=C_j, so all ordered contraction scalar probes of Q(x_i) recover all coefficients b_i; the points coincide.

Otherwise choose one common pivot c=epsilon(C_r b_i)!=0, r>=2, and use y=Q(x_i). The polynomial -D_r^2(y)/c has exterior part C_r h. For each j>=2, j!=r, the polynomial

    -(D_j D_r+D_r D_j)(y)/c - (epsilon(C_j b_i)/c)(-D_r^2(y)/c)

has exterior part C_j h. The coefficients in these free polynomial combinations are ordinary fixed field elements chosen using the shared probes at the two points. They do not have to be chosen uniformly over Omega. Denote the resulting kernel polynomials by Y_j. Their scalar D-word probes are among those assumed equal.

Here is the exact triangular recovery, which avoids assuming that modified contractions themselves anticommute. For any ordered word J=(j_1,...,j_t), compose operators from right to left, and let J[:k] be its first k entries. The telescoping operator identity d_j=C_j-(C_j h)epsilon gives

    epsilon(C_J u) =
      epsilon(d_J u) + sum_(k=1)^t epsilon(C_(J[:k]) h) epsilon(d_(J[k:])u).

Indeed telescope the product C_J-d_J by replacing its factors one at a time from the right, leaving C on the left and d on the right. Every correction coefficient is a scalar contraction of h of length at most t.

Recover all scalar contractions of h by induction on subset size. The empty and singleton contractions have scalar zero, as do words involving coordinate 1. For a sorted subset S of size t+1 from {2,...,n}, set j=max S and J=S without j. Use the displayed identity on u=C_j h, the exterior part of Y_j. Its left side is epsilon(C_S h), and all correction coefficients involve h-contractions of length <=t, already known. The right side consists of scalar D-word probes of Y_j and already recovered constants. This determines all coefficients of h (each full contraction of a matching wedge coefficient is a unit sign). Then the same identity applied to u=b_i, using Q(x_i) and all sorted subsets of [n], recovers every coefficient of each b_i. Thus the two points coincide, proving separation.

## 4. Turn separation into free-dimension lower bound

For any kernel-valued polynomial T, and any E-image-valued polynomial p, the polynomial K_T(p)=s E(T*p) is again E-image-valued. Its dual part modulo Fv_1 is exactly epsilon(T_U)[p_V], because epsilon(p_U)=0 and E changes a dual vector only in its v_1 coefficient. This implements multiplication by each scalar probe in the quotient dual space. The identity operator, sums, scalar multiples and compositions of such gates implement arbitrary polynomials in those scalar functions, starting at P_j for any j>=2 (whose dual residue is v_j).

A collection of scalar functions separating points of a finite set over F_q generates the full function algebra: for each distinct pair theta,eta choose a separating probe f; the factor 1-(f-f(theta))^(q-1) equals 1 at theta and 0 at eta. Multiply such factors over eta!=theta to obtain the point indicator. Pair-specific choices are permitted, since the finite set is fixed and each factor is an ordinary polynomial with constant field coefficients. Hence for every theta and j=2,...,n a free polynomial has dual residue function 1_theta v_j. These (n-1)|Omega| functions are linearly independent; therefore so are the corresponding classes of free polynomials. This proves the claimed bound.

The proof is analytic over all finite fields and both signs. The output-channel factor also strengthens A30's fixed-anchor slice. There is no assumption that the free algebra is an R-submodule of the A65 universal module; independence follows from actual evaluations.

## 5. Verification and scope

[Lean core](../sims/VariableGateAgent57.lean), Lean 4.36.0-rc2: scalar_D, expansion, anticommutator, square all kernel PASS, axioms propext, Classical.choice, Quot.sound only. This formalizes the coordinatewise contraction identities conditional on their linearity laws, not the full algebra, finite-field interpolation or separation proof. [Exact diagnostic](../sims/variable_gate_agent57.py) uses the literal signed product and coordinate contractions, verifies projection, scalar gates, anticommutator recovery and the triangular inversion: PASS 1000 tuples, 51552 exact gate/recovery checks, ranks 2..6, fields 2,3,5,7 and both signs, seed 5706. The proof does not depend on these samples.

Independent Agent57 mathematical ACCEPT of A30's exact prior blob 3eafcd4fd7009ab10d3e942a72f93d5c311438a5: specializing h=0 gives its projection and scalar gates; its independent coordinate count and reduced-monomial interpolation are valid. In its degree argument the restriction epsilon(C_1u_i)=-epsilon(u_i) makes dual inputs constant, and the total exterior-coordinate grading forces D=H+1 for an output v_2, giving the claimed weighted bound. The weight-one shared scalar/singleton parameter and removed weight-two coordinate give exactly (n+2)2^(n-1)-2. Scope unchanged: these are quantitative companions to stronger P4 and a negative extension of literal finite-generator P9 to arbitrary LF varieties, not new original counts. No external novelty claim on the new bound; independent nonauthor review needed. Remaining question: recover the other half of the anchor coefficient exponent or give a sharp asymptotic upper bound on the deficit, and derive a comparable upper bound on necessary leaf degree.
