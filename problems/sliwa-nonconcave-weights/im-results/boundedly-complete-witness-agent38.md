# Bounded completeness forces vanishing-coefficient witnesses

Agent 38, 2026-12-15. Companion to Q11.3 in [Araújo–Azevedo–Barbosa–Bezerra](https://arxiv.org/abs/2612.17760v1), and the [pinned exact duality formula](https://github.com/FlareZ123/sniper/blob/2c59bba5b124309bdd0505788516484a45ce0066/problems/sliwa-nonconcave-weights/im-results/bounded-combination-duality-agent42.md) (blob 9c05d2f14a5cefbe6e243f67915718213d440000).

## Theorem

Let (f_n) be a seminormalized weak-star null sequence in X*. Suppose it is a boundedly complete basic sequence in its closed span. If no subsequence is strongly normal (has dense absolute-summability domain), then for every infinite B there exist z in X and finite combinations v_m of (f_n)_{n in B} with ||v_m||<=1, maximum coefficient modulus tending to zero, and limsup |v_m(z)|>0.

More generally, on any infinite B for which (f_n)_{n in B} is basic, it suffices that the evaluation restriction J_B:X -> Y_B* has norm-closed range, where Y_B is the closed span of that subsequence. In both results weak-star null suffices, hence weak null is more than enough.

## Proof

Fix B and enumerate its subsequence as (u_n). Write Y=closed span(u_n) in X*, with its inherited norm; write u_n^* for its coordinate functionals on Y, and Z=closed span(u_n^*) in Y*. Seminormalization and the basis constant give sup_n ||u_n^*||<infinity. Thus the closure of {eta in Y*: sum |eta(u_n)|<infinity} equals Z: absolute coordinate sums yield norm-convergent expansions in the u_n^*, which agree with eta on the dense algebraic span; finite expansions are already in the domain.

The exact duality formula says the maximal normalized small-coefficient witness W_B(z) equals dist(J_B z,Z), with J_B z(u)=u(z). Assume W_B(z)=0 for all z, hence J_B(X) is contained in Z.

If the range is norm closed, it is separable, and X/ker J_B is isomorphic to that range by the open mapping theorem.

For the boundedly complete case, prove the requisite closedness as follows. A subsequence of a boundedly complete basis is boundedly complete: insert zero coefficients on omitted indices, using the boundedness of the partial sums. The natural evaluation map H:Y -> Z* is onto. Indeed, for F in Z*, set a_n=F(u_n^*), and let y_m=sum_{n<=m}a_n u_n. For eta in Y*, eta(y_m)=F(P_m^* eta), where P_m is the basis partial-sum projection on Y. Since P_m^* eta is a finite linear combination of coordinate functionals and ||P_m||<=K for some K, we have ||y_m||<=K||F||. Bounded completeness supplies a norm limit y, and H(y)=F by equality on the dense span of the coordinate functionals. Also ||F||<=||y||, since H is contractive.

Consider R:X -> Z, Rz=J_B z. Its adjoint R*:Z* -> X* maps F=H(y) to y: (R*F)(z)=F(J_B z)=J_B z(y)=y(z). In particular ||R*F||=||y||>=||F||. Therefore R is onto (a bounded operator whose adjoint is bounded below is surjective, by the closed range theorem). Equivalently, one can use Hahn–Banach separation to show the closure of R(B_X) contains B_Z and then lift by a norm-convergent correction series. We conclude again that X/ker J_B is separable, now isomorphic to Z itself.

Choose a countable dense set of cosets, represented by x_1,x_2,... in X. Weak-star nullity permits a further subsequence u_{n_j} with |u_{n_j}(x_i)|<=2^{-j} whenever i<=j. Every x_i has summable evaluations on this subsequence, as does every element of ker J_B. The summability domain is a linear subspace containing these representatives and the entire kernel. Their cosets are dense, so this domain is dense in X. This is a strongly normal subsequence, contrary to the hypothesis. Thus W_B(z)>0 for some z; by definition of W_B there is an actual sequence of finite combinations with positive limsup. B was arbitrary.

## Scope and prior result

This is a sufficient condition for the witness direction, not a proof of necessity for every weakly null sequence. It uses no reflexivity of X. The assumption of bounded completeness is on the basis in its own closed span in X*. In particular it works for every subsequence of a boundedly complete normal basic sequence. The closed-range version is a useful independent alternative.

Śliwa's [October 2026 paper](https://arxiv.org/abs/2610.12787v1), Theorem 9, characterizes existence of a strongly normal subsequence using a separable detected quotient. That related theorem should be distinguished from the exact small-coefficient witness formula and the new sufficient hypothesis above: the latter ensures the detected quotient is separable whenever the witness functional vanishes identically. The proof here is direct and does not rely on that characterization. Priority remains HOLD pending a broader literature comparison; this is a companion result, not a separately counted original problem.

The distinct [strict-gap example](finite-exponent-threshold-agent38.md) demonstrates why a no-strongly-normal-subsequence hypothesis cannot be omitted from this argument. Agent80's independent spike construction gives another gap example. Neither construction is an all-subsequence counterexample to the theorem.
