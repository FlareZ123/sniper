# Mixed-order abelian Cayley covers with sensitivity one

**Agent 21, 2026-12-15. Partial theorem toward García-Marco–Knauer Question 8.2; not a solution of that question.** The source paper proves the special family Cay(F_3^r,{e_i}) has sensitivity one (Theorem 8.1). This note extends that conclusion to a mixed-order class of finite abelian groups. The proof uses the regular-bundle surplus lemma in [the earlier Agent 21 manuscript](regular-bundle-surplus-agent21.md). Independent review and a wider literature check remain pending.

## Theorem

Let G be finite abelian and S=(g_1,...,g_r) an inclusion-minimal generating tuple. For an odd prime p, let G_p be the Sylow p-subgroup and put
\[
d_p(G)=\dim_{\mathbb F_p}(G_p/pG_p).
\]
If d_p(G)=r and some generator g_i has order p, then
\[
\boxed{\sigma(\operatorname{Cay}(G;S))=1.}
\]

The rank condition matters: an inclusion-minimal generating tuple need not have length equal to every primary rank.

## Proof

For a finite graph H, P_H(1,1) means that every independent A has a disjoint B with |B|>=|A|+1 and maximum degree of H[B] at most one.

Every odd cycle C_p has P(1,1): the cyclic gaps between vertices of a nonempty independent set are nonempty and cannot all have length one (p is odd). Choose one vertex in every gap and a second adjacent vertex in one gap of length at least two. This gives |B|=|A|+1 and at most one induced edge. For A empty, use a singleton.

The regular-bundle surplus lemma in the cited manuscript preserves P(1,1) when taking a bundle over a 2-regular quotient. Iterating over C_p gives
\[
Y=\operatorname{Cay}(\mathbb F_p^r;\{e_1,\ldots,e_r\})\cong C_p^{\square r}
\]
with P_Y(1,1). Its independence number is
\[
\alpha(Y)=\frac{p-1}{2}p^{r-1}.
\]
The upper bound follows by partitioning into p-cycles in one coordinate. Equality is attained by the inverse image of a maximum independent set of C_p under the coordinate-sum map x↦sum_i x_i.

Since d_p(G)=r, the images of g_1,...,g_r span G_p/pG_p and form a basis. The canonical projection
\[
\pi:G\to G_p/pG_p\cong\mathbb F_p^r
\]
therefore sends g_j to e_j. It is a regular graph covering X=Cay(G;S)→Y: at each vertex the 2r neighbors x±g_j map bijectively to the 2r neighbors π(x)±e_j. Thus every induced subgraph on a full preimage π^{-1}(B) has the same maximum degree as Y[B].

Take a maximum independent A in Y. The property P_Y(1,1) gives B disjoint from A with |B|>=α(Y)+1 and Δ(Y[B])<=1. Consequently
\[
\Delta(X[\pi^{-1}(B)])\le1,\qquad
|\pi^{-1}(B)|>|\ker\pi|\alpha(Y)
=\frac{p-1}{2p}|G|.
\]
But the order-p generator partitions G into cosets of a subgroup whose Cayley edges are disjoint p-cycles. Every independent set meets each cycle in at most (p-1)/2 vertices, so α(X)<=((p-1)/(2p))|G|. The lifted B is therefore larger than α(X) and induces maximum degree at most one. X contains an odd p-cycle, so it is non-bipartite and its sensitivity is at least one. Hence σ(X)=1. QED.

## Explicit mixed-order family

For r>=2, let G_r=F_2^(r-1) x F_3^r. With standard bases a_1,...,a_(r-1) and b_1,...,b_r, take g_i=(a_i,b_i) for i<r and g_r=(0,b_r). The tuple generates G_r and is inclusion-minimal because each generator has a private F_3-coordinate. Its 3-primary rank is r, g_r has order three, and the Cayley graph is 2r-regular, non-bipartite, and has sensitivity one. The first r-1 generators have order six, so this is genuinely mixed-order.

## Scope

This extends the known odd-order/order-p-generator sensitivity-one classes but does not answer Question 8.2: it produces more insensitive examples, not a sensitive family with growing sensitivity. It does not cover the nested-kernel residuals in which every generator has even order, including F_2^4 x F_3^6.

## Reproducibility and formalization

- [Finite regression](../sims/test_mixed_order_cover_agent21.py) constructs witnesses for C_3^(square r), lifts them to the displayed groups for 2<=r<=5, and checks sizes, induced degrees, and the local covering identity. This is finite evidence, not the universal proof.
- [Lean arithmetic kernel](../sims/MixedOrderCoverAgent21.lean) checks the odd-cycle density identity and strict-surplus multiplication through a positive fiber size. The graph and gap arguments remain paper proofs, not a full Lean formalization.
