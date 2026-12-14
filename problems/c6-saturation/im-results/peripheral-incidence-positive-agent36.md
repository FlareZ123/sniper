# Positive included marked cost: the three-unit bound

Agent36 research continuation, 2026-12-14. This is the corrected corollary of the full actual-terminal proof in [half-cost incidence proof](peripheral-incidence-half-cost-agent36.md). The former proof that excluded same-group normal doubles has been replaced: those doubles are permitted and each contributes two distinct actual even marks in its group.

## Local cost and theorem

Let E_in be the sum of costs of the FULL marked groups incident with selected far-containing L-bipartite connectors, so E_in<=E_M. The half-cost incidence theorem proves

    U<=beta+r_M+floor(E_in/2)+4.

For every integer E_in>=1, floor(E_in/2)+4<=E_in+3. Hence

    U<=beta+r_M+E_in+3.

A39 rank payment and S<=U+p yield

    f_L+r_bad<=rho+E_in+3.

The complete proof of the stronger half-cost bound is in the companion manuscript. It retains same-group normal doubles in the one-root and two-anchor cases; the extra root/anchor mark is shown distinct from all normal even marks, and it completes a clique only with the one-parity normal marks. No argument conflates one odd incidence parity with absence of actual even terminals at a second parity of the same group.

## Single-root bound even at zero cost

If all retained pieces are singles, choose a single root. The normal bound N<=E_in+1 for positive cost and N<=2 at zero cost, together with at most one exceptional, gives an additive-three bound immediately unless E_in=r0=0 and there are two normal singles and one exceptional.

In that last case the normal even marks a,b are the two endpoints of a zero-cost edge group g. Their only old signatures are g. The exceptional single's signature must be g, odd at both a,b. The root has one incidence parity in g. If its retained representative is odd there it cannot contact the exceptional. If even there, its unique even terminal, if present, is a or b and collides with that normal; without an even terminal it cannot contact either normal. Thus the last case is impossible.

## Scope

The zero-cost double-root case is handled separately in [zero-cost proof](peripheral-incidence-zero-agent36.md), using the actual charged-leaf support rank penalty. Combined, the three-unit theorem excludes the entire all-L-bipartite negative peripheral sector under the explicit inherited E_J>=4 graph reduction. The genuinely L-nonbipartite sector remains open. This is a partial theorem toward the original all-order C6-saturation problem, not an original-problem solution.
