# Expected-signature Marcinkiewicz conjecture

**Status:** active; full Conjecture 1 remains open. New author-level partial theorems exclude the source's uncovered example and settle the complete two-generator tensor-degree-at-most-four subcase. Independent reviews and scoped priority check pending; no verified original count.

## Precise target

Let V be a finite-dimensional real vector space, T(V) its tensor algebra, L(V) the free Lie algebra, and G(V) the group-like elements of the completed tensor algebra. Chevyrev–Friz–Ravot Licheri, *Towards a Marcinkiewicz Theorem for Expected Signatures*, arXiv:2612.06570v1 (submitted 3 December 2026, announced/listed 7 December), Conjecture 1 asks whether every finite tensor polynomial A=log_tensor E[X] for a G(V)-valued random variable X must lie in L(V)+L(V)L(V), equivalently have PBW degree at most two.

[Source notes](resources/source.md). The source gives several partial criteria and explicitly identifies the §6(4) polynomial e_1^2-e_2^2[e_1,e_2]^2 as outside its three advertised methods. The prior 8 December search found no later version or resolution; this is bounded evidence, not proof of global novelty.

## Strongest current results

1. **Deterministic-coordinate obstruction:** if ell(X_1)=c almost surely, then the continuous letter-deletion derivation partial_ell applied to A is c1. In particular zero variance forces independence of the corresponding singleton PBW variable, except for its deterministic drift. This excludes the source's literal §6(4) polynomial: X_y=0 a.s. would force E[X_y X_yxyxy]=0, but its degree-six shuffle coefficient is -2.
2. **Complete two-generator degree-four subcase:** for dim(V)=2 and tensor degree A<=4, every such A has PBW degree<=2. The proof covers *all* same-degree lower-PBW perturbations. After abelianization, choose a basis detecting the nonzero binary quadratic cubic-PBW symbol and weights (2,1). Its top multidegree (3,1) component is aS+bT+cW, with S=xx[x,y]+x[x,y]x+[x,y]xx, T=x[x,[x,y]]+[x,[x,y]]x, W=[x,[x,[x,y]]], and a nonzero. An explicit real 2x2 evaluation yields characteristic polynomials lambda^2-H and lambda^2(lambda^2+20736a^2-4H), H=576b^2+1728c^2. For H>0 this violates Lemma 4.2; a second exact witness handles H=0. This repairs the incomplete earlier bounded-degree argument.
3. **Earlier pure one-commutator exclusions:** if the highest tensor-homogeneous component equals Sym(q[x,y]) with q any nonzero binary homogeneous polynomial of degree m=2,3,4, the spectral lemma rules out A. These remain valid separately; the earlier proof of the mixed bounded-degree corollary was insufficient and is superseded by item 2.

[Current proof and scope](im-results/deterministic-and-mixed-quartic-agent42.md); [earlier pure-symbol proof](im-results/cubic-pbw-obstruction.md). [Lean shuffle certificate](lean/ExampleSix.lean) (three axiom-free theorems), [Lean mixed-matrix certificate](lean/MixedQuartic.lean) (eight exact integer and parameterized identities; standard axioms only, no sorry), and [SymPy check](sims/verify_mixed_quartic_agent42.py) reproduce the new finite algebra. The earlier [matrix module](lean/MatrixCertificate.lean) checks the pure m=2 integer identities, with the m=3,4 extensions supported by the explicit calculations in the earlier manuscript. The probabilistic shuffle argument, PBW basis reduction, and spectral inequality application are analytic mathematical proofs, not claimed formalized in Lean.

The prior [simple matrix failure](im-results/example6-1-simple-matrix-failure.md) concerns only an unsuccessful representation and does not contradict the new direct exclusion. The source example is not counted as a separate original problem.

## Remaining obligations

- Obtain two nonauthor reconstructions of the exact current proof revision and scoped external priority check. No full-conjecture promotion.
- Extend the mixed-component obstruction to tensor degrees >=5 and dimensions >2. The kernel of restriction to all two-planes must be addressed; arbitrary higher-dimensional cubic PBW tensors are not covered by the binary argument.
- Investigate deterministic-coordinate reductions for general nilpotent quotients and nondegenerate covariance cases.
- Continue to distinguish source results, explicit matrix/word certificates, and analytic deductions. The full conjecture stays open until every polynomial and all dimensions are covered.
