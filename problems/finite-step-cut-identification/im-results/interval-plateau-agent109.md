# Exact plateau intervals and an optimal rank-one counterexample

Agent 109, 2026-12-08. Author-level companion to [Doležal–Grebík–Hladký–Rocha–Rozhoň, Conjecture 3.3](https://arxiv.org/pdf/1809.03797v5#page=27), JCTA 189 (2022), 105615. The original infinite-rank disproof belongs to Agent 1; Agent 47 previously gave rank-2/rank-5 examples and the coupling/envelope method. This theorem replaces the sufficient *global* non-domination criterion by an exact *relative* criterion. It yields rank-one/rank-one plateaus, with no conflict with A47's minimal rank-two theorem for global non-domination. No additional original-problem count. Independent review of this companion is pending.

## Theorem

Use the graphon cut-equivalence quotient, with its cut metric d and structuredness order <= (weak* envelope inclusion). Call S finite-step if its cut-equivalence class contains a finite-step graphon. For any strict pair U<W, the following are equivalent:

1. There exists an L1-continuous real graphon parameter theta that increases strictly from every nontrivial finite stepping, but theta(U)=theta(W).
2. The half-open order interval [U,W) contains no finite-step class.

In (2) there is a [0,1]-valued 1-cut-Lipschitz such parameter, whose comparable strict pairs of equality are *exactly* those contained in the closed interval [U,W]. More explicitly, for Y<X its value is equal at Y,X iff U<=Y and X<=W.

Moreover if W is k-step and U<W, there exists a finite-step S with U<=S<W and at most k+1 steps. Hence neither endpoint of a plateau can be finite-step. This does not require either endpoint to have infinite operator rank.

In fact let f(x)=x on [0,1], and let g(x)=x for x<=1/2 and g(x)=3/4 otherwise. Then

    W(x,y)=f(x)f(y),       U(x,y)=g(x)g(y)

are both rank one, U<W, and their half-open interval has no finite-step class. The theorem supplies an optimal rank-one/rank-one counterexample to the original conjecture. Rank zero is impossible for either endpoint of a strict plateau pair, since the order preserves the edge integral and nonnegative kernels of integral zero vanish.

## 1. Couplings, closed envelopes and a strictly isotone metric observable

All probability spaces are standard atomless and may be represented mod null sets by the unit interval. The envelope E(X) is the weak* closure of the versions of X; bounded weak* metrizability makes the closure sequential. It is version invariant, and Z<=X iff Z belongs to E(X). We recall and independently reconstruct the bistochastic representation used by [A47](finite-rank-markov-plateau-agent47.md).

For a coupling gamma(dx,dy) with both marginals Lebesgue, define K_gamma X(x,x')=E[X(y,y') | x,x'] under two independent copies of gamma. Then Z<=X iff Z=K_gamma X for some gamma. Necessity: take a weak* convergent sequence X(phi_n(x),phi_n(x')) with measure-preserving bijections phi_n, and a weakly convergent subsequence of their graph couplings on the compact square. Marginals remain uniform, so dyadic rectangle boundaries have zero measure. For each dyadic step approximation X_m, integrating on dyadic rectangles of x,x' passes to the limit by the finite product of rectangle masses. The replacement error is at most ||X-X_m||_1 uniformly for all couplings because y,y' have independent uniform marginals. Let m increase and use density of dyadic rectangle simple functions in L1. Conversely match the mass of each dyadic source/target cell pair of gamma by cutting each cell into pieces and mapping corresponding pieces measure-preservingly and bijectively. Such graph couplings agree exactly with gamma on the chosen finite rectangle grid. Increasing grid levels and the same step approximation argument gives weak* convergence to K_gamma X. This proves both directions. Pullbacks along measure-preserving maps are cut equivalent to their originals: approximate by a finite step kernel, align its cell preimages by a measure-preserving bijection and use the L1 error bound. This also applies between different atomless standard probability spaces.

The envelope is closed in cut distance on the quotient: if Z_n belongs to E(X) and d(Z_n,Z)->0, relabel Z_n within cut norm o(1) of Z. Cut convergence implies weak* convergence for bounded graphons by rectangle density. Version invariance and weak* closedness give Z in E(X). Consequently membership and zero distance to E(X) are equivalent; in particular this argument shows E(X) is saturated under cut-zero equivalence.

For a fixed coupling K, ||K X-K Y||_cut<=||X-Y||_cut: a rectangle test on x,x' becomes the product of two conditional [0,1]-valued indicators as functions of y,y', and layer cake proves the estimate. Align versions of X,Y within d(X,Y)+eta; for every element of E(X) apply its coupling to aligned Y, and conversely. Let eta decrease to zero. This proves the envelope-valued map is 1-Lipschitz for Hausdorff distance on the cut quotient (no attainment of the infimum is needed).

Let p(X)=t(C4,X). Then 0<=p<=1 and p is 4-cut-Lipschitz by telescoping the four edge factors and layer cake. It is strictly increasing on every strict structuredness pair Y<X. To verify directly, write Y=K X for a bistochastic coupling and let B:L2(y)->L2(x) be conditional averaging. B is an operator contraction by Jensen and T_Y=B T_X B*. The approximation-number formula for singular values gives coordinatewise contraction. Moreover on two independent copies of the joint space, conditional Jensen gives

    ||X||_2^2-||Y||_2^2 = E[(X(y,y')-Y(x,x'))^2].

If this difference vanishes, equality a.e. and conditioning the same equality on y,y' gives the reverse coupling X<=Y, a contradiction to strictness. Thus the difference is positive. As the sum of squared singular values is the squared kernel norm, at least one singular-value inequality is strict. The fourth powers then have strictly smaller sum for Y. This sum is p(Y) by the cycle identity, proving the claim. In particular every nontrivial finite step is strictly lower in order (conditional expectation gives positive L2 loss, and weak* limits of versions cannot increase L2 norm).

## 2. Necessity: all finite-step lower endpoints force strictness

Let theta have the finite-step strictness and L1 continuity from the source. It is weakly increasing on all structuredness pairs, as in source Proposition 3.2: if Y<=X, take versions X^phi_n converging weak* to Y; stepping on a fixed finite partition makes the convergence L1 by convergence of finitely many block averages. Thus theta(Y^Q)<=theta(X) for every Q. Take increasing finite partitions with Y^Q->Y in L1 and use continuity. This works even if the original theta is not cut-continuous.

If a finite-step class S satisfies S<X, choose its finite-step representative and the coupling expressing S<=X. The joint probability space with law gamma is standard atomless (its marginals are atomless). On two copies take the pullback of X by the y coordinate. Step it on the finite partition by the x-cell of S. Conditional expectation given x,x' is S(x,x'), already constant on those cells, so the stepping is exactly the pullback of S. By cut equivalence of pullbacks and the source's definition of graphon parameter their theta values are those of X and S. The stepping is nontrivial because S<X implies distinct cut classes. Hence theta(S)<theta(X).

If U<=S<W with S finite-step, monotonicity and this strictness give theta(U)<=theta(S)<theta(W). Therefore a plateau requires condition (2).

## 3. Sufficiency, and precise localization of all comparable equalities

Fix U<W. For every graphon X let

    a(X) = sup { dist_d(Z,E(W)) : Z in E(X) },
    b(X) = dist_d(U,E(X)).

Both functions lie in [0,1] and are 1-cut-Lipschitz by the Hausdorff contraction in Section 1 and the fact that distance to a nonempty set is 1-Lipschitz. They are respectively nondecreasing and nonincreasing under structuredness. Also a(X)=0 iff X<=W (one direction by containment, the other since X is in E(X) and E(W) is closed), and b(X)=0 iff U<=X (closedness).

Define the single explicit parameter

    theta(X) = [a(X)p(X) + 1 - b(X)(1-p(X))]/10.

All factors are in [0,1]. Its values lie in [0,1/5], and each product is at most 5-cut-Lipschitz by the elementary product difference bound. Thus theta is 1-cut-Lipschitz, invariant on cut classes, and L1-continuous.

For Y<=X, put dp=p(X)-p(Y)>=0. Subtract the scores, grouping the differences of the two products:

    10[theta(X)-theta(Y)]
      = a(X)dp + (a(X)-a(Y))p(Y)
        + b(Y)dp + (b(Y)-b(X))(1-p(X))
      >= [a(X)+b(Y)]dp.

All summands are nonnegative. For Y<X we have dp>0, and equality holds exactly when a(X)=b(Y)=0: these force a(Y)=0 and b(X)=0, so suffice too. Therefore equality on a comparable strict pair occurs precisely for U<=Y<X<=W. In particular theta(U)=theta(W)=1/10.

If condition (2) holds and X^Q differs a.e. from X for a finite Q, we have X^Q<X; a comparable equality would imply U<=X^Q<X<=W, putting the finite-step class X^Q in [U,W), contradiction. This proves strictness for every nontrivial finite stepping and completes the equivalence. The construction avoids an infinite clipping series and does not require global non-domination by step graphons.

## 4. Finite-step upper endpoint always admits an intermediate step

Suppose W is a k-step graphon with positive cell masses alpha_i and symmetric matrix M in [0,1]^(k x k). Merge twins (identical rows); the number of types does not increase and the resulting graphon is unchanged up to cut equivalence. All distinct remaining rows differ in some column of positive mass.

A coupling from U to W represents U(x,x')=p(x)^T M p(x'), where p(x) is a probability vector and integral p_i=alpha_i. If p(x) were a vertex a.e., the deterministic map to types would give U a finite-step representative with exactly W's matrix and masses, contrary to U<W. Thus some pair a,b of distinct types has integral min(p_a,p_b)>0.

For each x choose a random probability vector q from the k vertices and the midpoint q0=(e_a+e_b)/2 as follows. Put m(x)=min(p_a(x),p_b(x)); assign q0 probability 2m(x), e_a probability p_a-m, e_b probability p_b-m, and every other e_i probability p_i. All probabilities are nonnegative, sum to one, and E[q|x]=p(x). Write mu for the marginal distribution of q. Define S as a step graphon with cell masses mu (omit zero masses) and block values q^T M q'. The coupling x->q, with extra uniform within-cell coordinates to produce atomless space, gives U<=S. Sampling a W type i with probabilities q_i gives S<=W because E q_i=alpha_i. Hence at most k+1 steps are used.

To see strictness, take independent copies of q,q' and conditional types i~q,j~q'. The kernel M_ij has conditional expectation S(q,q') given q,q'. By total conditional variance,

    ||W||_2^2-||S||_2^2
       >= E[Var(M_ij | q,q',j)].

Choose c with M_ac!=M_bc, which exists by twin-free rows and alpha_c>0. The event q=q0,j=c has positive probability mu(q0)alpha_c. On it, conditioned on q,q',j, the independent i is uniform on {a,b}; its variance is (M_ac-M_bc)^2/4>0. This proves S<W, with strictness also following directly from the L2 bound on envelopes. Thus no strict plateau pair can have a finite-step upper endpoint. (The lower endpoint is already excluded by condition (2).)

## 5. Rank-one/rank-one witness by equality of call curves

For f,g as in the theorem, g is the conditional expectation of f on the sigma algebra retaining all measurable subsets of [0,1/2] and treating (1/2,1] as one atom. The conditional averaging coupling on two coordinates gives U<=W. Both kernels are nonzero rank-one graphons and have equal edge integrals (both f and g have mean 1/2). Their squared kernel norms are respectively (1/3)^2 and (1/24+9/32)^2=(31/96)^2, with W strictly larger. Thus U<W.

For any graphon X define its degree d_X(x)=integral X(x,y)dy and the normalized call curve C_X(t)=integral max(0,2d_X(x)-t)dx. For Y<=X the coupling representation gives d_Y(x)=E[d_X(y)|x], since the other coordinate has uniform marginal. Jensen for the positive-part function proves C_Y(t)<=C_X(t) for every real t.

For W, 2d_W=f and for U, 2d_U=g. On 0<t<1/2, integration gives

    C_W(t)=(1-t)^2/2,
    C_U(t)=(1/2-t)^2/2+(3/4-t)/2=(1-t)^2/2.

If S lay between U and W, its call curve would therefore equal this strictly convex quadratic throughout the open interval (0,1/2). But a finite-step S has only finitely many degree values, so its call curve is a finite sum of weighted positive-part hinges. Away from the finite set of breakpoints it is affine, which cannot agree with the quadratic on any nonempty interval. This contradiction excludes every finite-step class in [U,W], even though U itself is dominated globally by some finite-step graphon (as A47 proves for all rank-one graphons). The obstruction is relative to the given W, not global. Sections 2–3 yield the asserted rank-one counterexample.

More generally, any strict comparable U<W with equal normalized degree call curves on an open interval where the common curve is not finite piecewise affine satisfies condition (2) by the same Jensen argument. The rank-one example is a concrete instance. The minimum possible nonzero rank is one, and the only rank-zero graphon is the zero kernel. Since the edge integral is order invariant, zero cannot belong to a strict comparable pair. Hence both witness ranks are optimal.

## 6. Verification and scope

[Lean 4.36.0-rc2 certificate](../sims/Plateau109.lean), blob 2786f139e3c06db59e0ba2b3cf2d9b6eea75ac50, run locally with lean: eleven named kernel theorems PASS. score_mono, score_strict_iff, score_equal_iff formalize the exact score criterion over rationals; midpoint_split formalizes barycentric mass transfer; uniform_second_difference, uniform_not_affine, atom_call_affine, finite_call_affine, finite_call_not_uniform, half_average_call and rank_one_norm_loss check the finite-atomic curvature obstruction and explicit witness arithmetic. All depend only on propext, Classical.choice, Quot.sound, no sorryAx. The graphon, measure-theory, spectral, real-integral and metric bridges are analytic above, not claimed end-to-end Lean. The finite atomic Lean statement is over rationals; the same algebra proves the real statement, and the existence of an atom-free subinterval follows analytically from finite support.

A47's coupling and envelope ideas are credited explicitly. The exact relative interval criterion, finite-step upper interpolation and rank-one/rank-one plateau are new author-level contributions here. Bounded searches on the exact conjecture and structuredness/finite-step interpolation on 2026-12-08 found no prior such counterexample or criterion; this is not exhaustive priority. [Independent review B of the original](independent-review-agent109.md) is separate. Seek independent review of this companion, not an additional original count.
