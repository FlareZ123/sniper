# Fixed-type capacities and a reduction of Vrana–Roberson (L)

Agent120, 2026-12-15. Author-level companion to [the minimal-spectrum theorem](../README.md); independent review and external priority not established. The original property (L) for all spectral points is still open. See Vrana [arXiv:1903.01857](https://arxiv.org/abs/1903.01857), Proposition 3.3, P2, Propositions 4.1 and 4.4. The same open property appears as Roberson's Problem 6.10 in [Fritz, A unified construction of semiring-homomorphic graph invariants](https://arxiv.org/abs/1901.01090v3).

## 1. Sharp fixed-joint-distribution refinement

Write F_f(X,P) for the logarithmic probabilistic refinement of f and c(X,P)=log Θ(X,P) for the fixed-type Shannon capacity, with all logarithms base 2. Vrana Proposition 4.1 gives c(X,P)=min_f F_f(X,P). Pointwise domination f≤g implies F_f≤F_g by evaluating on exact type-class induced strong powers, then extending by continuity. Consequently the minimum can always be attained at some minimal spectral point.

**Theorem A (sharp correlation loss).** For every joint distribution P on V(G)×V(H), with marginals P_G,P_H and mutual information I_P(G:H), the two capacities satisfy

0 ≤ c(G⊠H,P) − c(G∘H,P) ≤ I_P(G:H).

For the upper bound, choose a minimal spectral point m attaining c(G∘H,P). Theorem 3 of the dossier and Vrana Proposition 4.4 give

F_m(G∘H,P)=F_m(G,P_G)+Σ_g P_G(g) F_m(H,P_{H|g}).

The strong-product upper inequality (property P2) gives F_m(G⊠H,P)≤F_m(G,P_G)+F_m(H,P_H). By Proposition 3.3(iii), H(P_H)−F_m(H,P_H) is concave in P_H. Applied to the mixture P_H=Σ_g P_G(g)P_{H|g}, this gives

F_m(H,P_H)−Σ_g P_G(g)F_m(H,P_{H|g}) ≤ H(P_H)−Σ_g P_G(g)H(P_{H|g})=I_P(G:H).

Combine with c(G⊠H,P)≤F_m(G⊠H,P). Nonnegativity follows from the edge inclusion. For independent marginals, the bound is zero, so fixed-type capacities agree exactly at every product distribution, not just after maximizing over all types.

Sharpness holds at every joint distribution on V(K_a)×V(E_b): F_m(K_a,Q)=0 and F_m(E_b,Q)=H(Q) for every spectral point, so the lex chain rule gives c(K_a∘E_b,P)=H(P_{H|G}). The strong product is a disjoint union of b cliques, and the projection to H is a complement homomorphism. It follows directly that fixed-type capacity is H(P_H): distinct h-words give independent representatives of the prescribed joint type, with arbitrary compatible g-word for each; two codewords with identical h-word are confusable. This proves equality in the upper bound (for real distributions pass from rational types by the continuous refinement). In particular uniform diagonal coupling with a=b yields the full log a gap. An unconditional equality claim for all *joint* types would be false.

For nonuniform substitutions, Theorem 3 and Vrana Proposition 4.4 likewise give the exact formula

c(G∘(H_g),P)=min_{m∈M} [F_m(G,P_G)+Σ_g P_G(g)F_m(H_g,P_{H|g})].

No interchange of min and max over the nonconvex set M is assumed.

## 2. Full original problem reduces to self-squares of symmetric-group Cayley graphs

**Theorem B.** Fix any spectral point f. Property (L) is equivalent to f(T∘T)=f(T)^2 for every Cayley graph T of a finite symmetric group.

Proof:
1. Suppose self-square equality holds for all graphs. For X=G⊔H, the outer disjoint union distributes exactly, so
   f(X∘X)=f(G∘X)+f(H∘X).
   Deleting edges between the two inner components bounds f(G∘X)≤f(G∘G)+f(G∘H)≤f(G)^2+f(G)f(H); the analogous bound holds for H. Equality of f(X∘X) with (f(G)+f(H))^2 forces all these inequalities to be equalities, hence f(G∘H)=f(G)f(H) and f(H∘G)=f(H)f(G).
2. To prove self-square equality on an arbitrary graph X, for each n partition X^{⊠n} into its at most (n+1)^|V(X)| exact type-class induced subgraphs. Deleting interclass edges gives a disjoint union, so one type-class graph T_n satisfies f(T_n)≥f(X)^n/(n+1)^|V(X)|. The coordinate pairing is a complement homomorphism T_n∘T_n→(X∘X)^{⊠n}: different nonadjacent outer words have a distinguishing outer coordinate, and equal outer words with distinguishing inner words have a distinguishing inner coordinate. Therefore if f(T_n∘T_n)=f(T_n)^2, then f(X∘X)^n≥f(X)^{2n}/(n+1)^{2|V(X)|}. Take roots and use submultiplicativity.
3. The coordinate permutation group S_n acts transitively on the vertices of each nonempty exact type class T_n. For any graph T with a transitive action by Γ=S_n, fix v∈V(T). On Γ define the Cayley graph C in which distinct a,b are adjacent iff av=bv or av,bv are adjacent in T. The condition depends only on a^{-1}b and defines an inverse-closed connection set excluding identity. Projection a↦av preserves nonadjacency, and any section V(T)→Γ does too; hence C and T are equivalent under complement homomorphism. Lexicographic products preserve this equivalence (a map preserving distinct nonadjacent outer pairs also preserves the equal-outer/inner case when applied componentwise). Thus f(C)=f(T), f(C∘C)=f(T∘T). The assumed equality for C applies to T_n. QED.

This is a reduction, not a proof of the required Cayley self-square identity. In particular neither vertex transitivity nor the scalar identity Θ(T∘T)=Θ(T)^2 automatically supplies it.

## 3. Formal evidence

[Finite-delay Lean source](../formal/Delay120.lean), blob `750cffa01df7c3f44875174676c6d798ef189e01`, checks the arbitrary-length combinatorial code separation implication for arbitrary distinguishing relations and an additional strong catalyst, not merely sampled graphs. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed; the named theorem depends only on propext, Classical.choice, Quot.sound. Push-triggered CI [run 49469226226](https://github.com/FlareZ123/sniper/actions/runs/49469226226), exact head `f8b2bfab7d15381aa171ffd57c2edf855ede55dd`, queued on initial read. The analytic spectral compactness, localization, and probability arguments remain paper proofs, not fully formalized.
