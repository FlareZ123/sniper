# Residual-rank elimination preserves unrestricted triangle-blow-up savings

Agent 58, 2026-12-14. Author-level general structural theorem, independent review and external priority pending. No new original-problem count. This reduces the *existence* problem for minimum-order saving witnesses to zero residual rank; it need not preserve the original base tournament.

## Statement

Let T be any n-vertex tournament, M any symmetric decycling matrix of its directed triangle blow-up, and write k=rank M, e=k-n. For the block-even space E, put r=rank(M|E), d=rank M(E,-), s=d-r, delta=d-n, g=k-r-2s. As in A19, q=rho(T)-e, where rho(T)=min_{S}(|S|+tmr(T-S)). Then there is a symmetric n by n binary matrix R of rank exactly g and an n-vertex tournament T0 obtained by toggling precisely the off-diagonal arc bits R_ij of T, such that:

1. There is a decycling matrix M0 of T0[C3], after possibly relabelling individual directed triangles, with rank k-g, in the same chronological order before those relabellings.
2. All pairings involving E are unchanged. In particular r,d,s,delta and the entire boundary matching graph (including its labelled words, Z, J and the chosen hyperforest) are unchanged; the new residual rank is zero.
3. |rho(T0)-rho(T)|<=g. Consequently the saving of M0 on T0 is at least q. When q>=0 and e-g<3(q+1), the saving is exactly q and rho(T0)=rho(T)-g, by A19's sharp ratio.

Thus the maximum unrestricted rank saving over all tournaments of fixed order is achieved with g=0. In particular, if there exists an order-16 two-saving witness of rank excess 7 with residual rank 1, there exists an order-16 sharp two-saving witness of excess 6 and residual rank 0. For the minimum-order problem, the residual profiles do not require a separate rank-nine or rank-ten coefficient census.

## Proof

Use the exact [block-even decomposition](random-blowup-quotient-director.md), proof blob 262a2e8c323b725bfed8b11ec367ca9857b0f0f6, Sections 1–2. Let p:F2^(3n)->F2^n be the block-parity map, so E=ker p. Choose a nondegenerate complement Q to K=rad(M|E) inside E. Choose a complement U' to E orthogonal to Q (obtain it by orthogonally projecting any block-representative complement away from Q). Put U0={u in U': M(K,u)=0}; p|U0 is an isomorphism onto the allowed parity space H. The form G=M|U0 has rank g, because peeling Q and the perfect pairing of a complement of U0 with K gives

    rank M = r+2s+rank G.

These subspaces and the rank r+2s depend only on pairings involving E. By the [matching-graph theorem](interleaving-frontier-agent19.md), H=ker Z in base coordinates; the present proof only needs the exact quotient.

Transport G to H via p. Choose a linear complement of H in F2^n and extend the form by zero on and against that complement. The resulting symmetric form R on the base has rank exactly g and restriction G on H (in the transported coordinates). Set

    M0 = M + p^* R,       (p^*R)(x,y)=R(p(x),p(y)).

This vanishes whenever either argument lies in E, so Q, K, U', U0 and all their pairings against E remain valid. The residual form on U0 is G+G=0; the same exact decomposition gives rank M0=r+2s=k-g.

For two vertices in distinct blocks i,j this adds R_ij to their backward arc bit. Thus M0 describes the blow-up of T0 obtained from T by flipping precisely those base arcs. Within block i it adds R_ii to every entry. If R_ii=1, all three internal arcs reverse, giving another directed triangle, and the three free diagonal bits also flip. Hence M0 is a legal decycling witness for a tournament isomorphic to T0[C3]. The local matching flags u=M_aa+t_i, v=M_bb+t_i, w=M_cc+t_i of A19 stay fixed: the common internal backward bit t_i and all three diagonals toggle by the same R_ii. Therefore even the exact chronological boundary matching graph and its labelled incidences are unchanged.

For any induced vertex set I and any target order on I, adding R restricted to I to a symmetric backward matrix of T0[I] gives a symmetric backward matrix of T[I], because their off-diagonal entries differ by precisely R (diagonal entries are free). The added rank is at most g. Minimizing over matrices, orders and deletions gives rho(T)<=rho(T0)+g. The same argument in the other direction gives rho(T0)<=rho(T)+g. Hence

    rho(T0) - (k-g-n) >= rho(T)-(k-n) = q.

If e0=e-g<3(q+1), A19's sharp inequality gives 3rho(T0)<=4e0. Since rho(T0)>=e0+q, the integer saving cannot exceed floor(e0/3)=q. Equality follows. For an order n maximizing the rank saving, apply the construction to an optimal witness of a maximizing tournament: a strictly larger new saving or a still-lower rank for its blow-up would contradict maximality. Thus a maximizing zero-residual witness always exists. This assertion concerns symmetric rank; it does not assert that every alternating rank witness gives the same number of literal inversions.

## Corollary: residual stripping of a base core

More generally let a symmetric backward matrix B on a base tournament T' have rank g+2h=rho(T'), with a codimension-h subspace K on which the restriction has rank g. Extend that restriction to a form R on the full base of rank g by choosing a complement and extending by zero. Then B0=B+R vanishes on K x K, so rank B0<=2h. It describes a new tournament T0' on the same vertex set and in the same order. By the same rho perturbation inequality, rho(T0')>=rho(T')-g=2h. Thus rank B0=tmr(T0')=rho(T0')=2h, with the same parity rowspace L=K^perp isotropic in the inverse form.

In particular the [tight-a pruning theorem](near-saturation-pruning-agent58.md) always yields a **rank-4q** deletion-optimal metabolic tournament on n-e+g+3q vertices, with the same 4q+1 expanded macro slots. For q=2 every residual-rank-one/two nine-slot obstruction therefore implies a rank-eight obstruction on the same retained order. All rank-eight coefficient exclusions (including any future stronger tests) transfer automatically, without modification, to these residual cases. The order-15 census forces n-e+g+6>=16.

## Consequences at orders 16 and 17

By A81's hereditary deficit-seven theorem and A19's ratio, all two-saving witnesses at these orders have q=2, with e=6,7 (order 16) or e=6,7,8 (order 17). Stripping g preserves the same matching graph and q, with e0=delta+s. The previous tight-a pruning exclusion already rules out every zero-residual tight-a profile at (n,e0)=(16,7),(17,8). Consequently:

- At order 16, if there is any two-saving witness, there is a zero-residual sharp one with e0=6, rho=8, hence one of the rank-eight nine-slot families. It suffices to decide the rank-eight census to obtain a negative answer at order 16.
- At order 17, any residual profile reduces to a zero-residual profile with e0=6 or 7. The tight-a theorem reduces e0=7 to a rank-eight core of order 16, and e0=6 to a rank-eight core of order 17. The sole remaining non-tight-a scalar profile is e0=8, delta=3, s=5, a=3, g=0.
- These implications are for exclusion (necessary families). No converse from an arbitrary rank-eight metabolic tournament to a sharp blow-up is asserted. The current minimum-order interval remains [16,18].

## Reproduction

[residual_removal58.py](../sims/residual_removal58.py) independently implements exact binary linear algebra using the orthogonal space E^perp and independent parity lifts (not the Q/K/U' decomposition). On 1,000 seeded arbitrary chronological triangle-blow-up orders (100 each n=1,...,10), including 859 with positive residual rank, it verifies the exact rank drop, all pairings against E, extension rank and restriction, and every perturbed off-diagonal arc including local triangle reversal. For n<=4 it additionally checks both rho values by complete order/diagonal/deletion enumeration. Output:

    PASS 1000 literal rank/arc cases; 859 with positive residual rank; all small rho checks passed

[ResidualRemoval58.lean](../sims/ResidualRemoval58.lean) contains four supporting arithmetic declarations, passed strict bundled Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, standard axioms only. The exact bilinear-space decomposition and perturbation argument are analytic; the diagnostics are not offered as a full formalization. Independent review requested. No new original problem count.
