# Induced-subgraph polynomial reconstruction of cographs

**Status: proposed open problem; no proof or counterexample.**

For a finite simple graph G define
\[
P_G(u,v)=\sum_{S\subseteq V(G)}u^{|S|}v^{e(G[S])},
\]
where e(G[S]) is the number of edges induced by S. The target is
\[
P_G=P_H,\quad G,H\text{ cographs}\quad\Longrightarrow\quad G\cong H.
\]

Soham Samanta explicitly asks this question in *Kromatic Symmetric Functions and Cographs*, §9.5 (September 2026 preprint), and states that it is unknown. The source establishes injectivity through order 12 by exact enumeration. This is stronger than cograph Kromatic-symmetric-function reconstruction: the KSF determines P_G, so P_G-injectivity would imply that conjecture, but a P_G collision need not imply a KSF collision.

## Source and open-status evidence

- Soham Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, §§1, 8, 9.5: https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf
- Section 1 defines P_G and explains that it is computable from the KSF.
- Corollary 8.10 proves P_G determines connected claw-free cographs.
- Proposition 9.10 reports exact injectivity for all cographs through 12 vertices; §9.5 explicitly leaves the all-order question open.
- Source text checked 2026-12-15. This is dated evidence from the original preprint, not a claim that no later work exists.

## Structural identities

\[
P_{G\sqcup H}=P_GP_H,\qquad
P_{\overline G}(u,v)=\sum_{k,e}[u^kv^e]P_G\;u^kv^{\binom{k}{2}-e}.
\]
Cographs are recursively built by disjoint union and join, and join is complementation of disjoint union of complements. Thus a collision among disconnected cographs is an equality between products of P_C for connected cograph components. A useful sufficient route is to prove that every connected-cograph P_C is irreducible over Q and that distinct connected cographs have distinct P_C; unique factorization would recover components. This is a strategy, not an established equivalence.

## Reproducible baseline and objectives

The exact cotree census in `sims/check_cographs.py` uses alternating union/join nodes with sorted children, the two identities above, and full integer coefficient arrays. Hashes are only lookup accelerators: any matching digest is checked by exact array comparison. The source's counts for orders 1..12 are
`1,2,4,10,24,66,180,522,1532,4624,14136,43930`.
Finite injectivity is not an all-order theorem.

Research objectives:
1. Prove injectivity on all cographs or find an exact smallest collision.
2. Study irreducibility and pairwise nonassociation of P_C for connected cographs, beginning with cotree height four and independence number at least three.
3. Exploit the coefficient layers by vertex count, extremal induced-edge terms, and the complement involution.
4. Compare with Samanta's multivariate stable-set-cover polynomial and quantify information lost when equal-size stable sets receive one variable.
5. Extend exact enumeration only when reproducible and materially useful.

Completion requires either a self-contained all-order proof resolving every cotree case, or nonisomorphic cographs with an exact coefficient-by-coefficient equality certificate. No solution-count change before independent mathematical review and novelty clearance.
