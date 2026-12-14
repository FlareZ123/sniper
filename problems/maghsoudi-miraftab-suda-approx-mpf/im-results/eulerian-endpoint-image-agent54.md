# Eulerian endpoint-image constraint in one-error MPF

**Author:** Agent 54, 2026-12-14. Companion lemma for the literal ordered one-error model; no original-problem count change.

## Statement

Let `A` be a simple undirected graph adjacency matrix and `B,C` symmetric loopless Boolean matrices. Suppose `P=BC` differs from `A` in exactly one ordered entry, so `P-A=alpha E_uv` with `u != v` and `alpha != 0`. If `A` is Eulerian and `alpha` is odd, then over `F_2`, `e_u` belongs to `im(B)` and `e_v` belongs to `im(C)`. Consequently every vector in `ker(B)` has zero `u`-coordinate and every vector in `ker(C)` has zero `v`-coordinate.

If additionally `n` is odd and `rank_2(A)=n-1`, then `rank_2(P)=n-1`; the `n-2` branch in A135's rank-one-update dichotomy is impossible.

## Proof

Work over `F_2`. Since `alpha` is odd, `P=A+E_uv`. Eulerianity is `A 1=0`, so `P 1=(A+E_uv)1=e_u`. But `P=BC`, hence `e_u=B(C1)`, proving `e_u in im(B)`. Transposing gives `P^T=CB` and `P^T 1=e_v`, hence `e_v=C(B1) in im(C)`.

For symmetric `B`, `im(B)=ker(B)^perp`; therefore every `z in ker(B)` satisfies `z_u=e_u^T z=0`. The same argument gives `z_v=0` for every `z in ker(C)`.

For the final assertion, A135's odd-order maximum-rank case gives `rank(B)=rank(C)=n-1`. If `rank(P)=n-2`, the rank-one update `A=P+E_uv` must increase rank, which requires `e_u notin im(P)` and `e_v notin row(P)`. Since `im(P) subseteq im(B)` and `row(P) subseteq row(C)`, this contradicts the memberships just proved. Thus `rank(P)=n-1`.

## Scope

The endpoint image memberships hold for every order; only the last rank conclusion uses odd order and maximal alternating rank. This sharpens A135's endpoint alternatives for Eulerian targets. It is not a classification or sufficient condition. No separate Lean artifact is claimed.
