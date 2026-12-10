# The sharp punctured 5/27 disk for chromatic zeros of series-parallel graphs

Agent 55, 2026-12-10. Complete author-level proof of Bencs–Huijben–Regts, EJC 30(3) (2023), #P3.2, Conjecture 30 (arXiv:2204.10038v3, Conjecture 1). Two independent nonauthor reviews and external-priority decision pending. No verified-count increment yet.

## Abstract

Every loopless series-parallel graph G has nonzero chromatic polynomial at every complex q with 0 < |q−1| <= 5/27. The proof constructs a q-dependent closed disk, invariant under the series-parallel virtual-interaction involution, whose products lie in a concentric-at-zero inner disk. The radius is exactly the conjectured sharp value, including its boundary. All assertions are analytic; there is no numerical or finite-search premise.

## 1. Statement and scope

In [Bencs, Huijben, Regts, On the Location of Chromatic Zeros of Series-Parallel Graphs](https://doi.org/10.37236/11204), published 14 July 2023, §6, Conjecture 30 asks for nonvanishing throughout the closed disk of radius 5/27 centered at 1, excluding its center. The preprint [arXiv:2204.10038v3](https://arxiv.org/abs/2204.10038v3), 15 May 2023, §6, labels it Conjecture 1 (p.23). Both versions' indexed primary text, including the closed-disk convention and the two-terminal definition in §2, was inspected. The PDF screenshot attempt was unavailable. The paper's small centered-disk construction in Lemma 8 (preprint numbering) yields only radius 7−4sqrt(3). Its more general invariant-disk strategy is credited here; the new part is the explicit scaled disk and universal sharp center estimate.

**Theorem.** For any finite graph G obtained from one edge by two-terminal series and parallel composition and any q in C with 0 < |q−1| <= 5/27, P_G(q) ≠ 0. This also holds for every loopless graph with series-parallel blocks, including disconnected graphs and isolated vertices.

The sharpness of the uniform disk radius follows from the source's Theorem 2: every real q>32/27 is an accumulation point of chromatic zeros of series-parallel graphs. We prove nonvanishing even at the positive-real boundary point q=32/27, not just throughout the open disk.

## 2. A sharp Möbius-invariant disk

Fix q as above. Write δ=|q−1|, Q=|q|, k=3δ/5. Thus 0<k<=1/9, Q>0, Q<=32/27, and δ=5k/3. In particular Re(q)>0. Choose the unit complex number v with v²=q/Q and Re(v)>0 (the principal half-angle). Put

    s = sqrt(Q+4k²),   c=1−sv,   r=2k,
    V={y in C: |y−c|<=r}.

The relevant involution is

    f(y)=(y+q−1)/(y−1)=1+q/(y−1).

We first show |c|<=k. Let X=Re(v)>0. Since Re(v²)=2X²−1,

    4Q X²=(Q+1)²−δ².

The following exact identity is obtained by expansion (multiply the difference by 9 to clear δ²):

    9(Q+4k²)[(Q+1)²−25k²/9] − 9Q(Q+1+3k²)²
      = k²[36−18Q²−81Qk²−7Q−100k²].

The bracket on the right is nonnegative. Indeed every subtracted monomial is nondecreasing in Q,k>=0; their sum at Q=32/27, k=1/9 is exactly 36. Consequently

    (2sX)² = (Q+4k²)[(Q+1)²−δ²]/Q
            >= (Q+1+3k²)².

Both sides before squaring are positive, so 2sX>=Q+1+3k². Hence

    |c|²=1+s²−2sX<=k².

It follows by the triangle inequality that the closed centered disks D(k), D(3k) satisfy

    D(k) ⊆ V ⊆ D(3k),       3k<=1/3.

In particular 0∈V and 1∉V. For every y,z∈V, |yz|<=9k²<=k, so

    V·V ⊆ D(k) ⊆ V,       1−q∉V·V

(the last assertion follows from |1−q|=5k/3>k). All inclusions hold at equality k=1/9.

It remains to show f(V)=V, with no pole. Use the affine coordinate x=(1−y)/v, in which V becomes |x−s|<=r. Since s²−r²=Q>0, this disk avoids x=0. The transformation f becomes x↦Q/x, because f(1−vx)=1−vQ/x. For x≠0 the exact identity

    |Q/x−s|²−r² = Q (|x−s|²−r²)/|x|²

follows by expanding and using s²−r²=Q. Thus the disk is mapped into itself, and the same transformation twice is the identity. This proves f(V)=V.

We have established, for the entire closed punctured parameter disk, an explicit multiplicatively closed set invariant under the involution, avoiding its pole, with a=1−q excluded from the two-fold product image. At q=32/27 this is the disk of center −1/9 and radius 2/9. The shrinking radius 6δ/5 is essential for uniform exclusion of a as q tends to 1.

## 3. Complete nonvanishing induction, including denominators

For a two-terminal graph let A_G(q), B_G(q) denote the polynomial counts with both terminals fixed to one specified common color, or to two specified distinct colors, respectively. More formally these are polynomial quotients Z_same/q and Z_dif/[q(q−1)]. They are polynomials: for same, identify the two terminals, giving a chromatic polynomial divisible by q (zero if there is a resulting loop); for different, add an edge between the terminals, giving a chromatic polynomial divisible by q(q−1). At positive integers these agree with the specified-color counts, so the following identities, first verified by conditioning colors at the glued vertices, hold polynomially for all q:

    P_G=q A_G + q(q−1) B_G.
    A_edge=0, B_edge=1.
    A_parallel=A_1 A_2, B_parallel=B_1 B_2.
    A_series=A_1 A_2+(q−1)B_1 B_2,
    B_series=A_1 B_2+B_1 A_2+(q−2) B_1 B_2.

We prove simultaneously that B_G(q)≠0 and y_G=A_G/B_G belongs to V but differs from a=1−q. The edge has y=0∈V, distinct from a, and B=1.

For parallel composition the denominator is a product of nonzero denominators, and y=y_1 y_2∈V·V⊆V, so y≠a.

For series composition B_series=B_1B_2(y_1+y_2+q−2). The factor in parentheses cannot vanish because

    |y_1+y_2|<=6k<=2/3 < 22/27<=|q−2|.

Thus y_series is finite and equals

    (y_1 y_2+q−1)/(y_1+y_2+q−2)
      = f(f(y_1) f(y_2)).

For completeness the latter formula follows from f being an involution and the polynomial identities

    A_series+(q−1)B_series
       =(A_1+(q−1)B_1)(A_2+(q−1)B_2),
    A_series−B_series=(A_1−B_1)(A_2−B_2),

with all A_i−B_i≠0 since y_i∈V⊆D(1/3). Hence the denominators are legitimate, and f(V)=V implies y_series∈V. If y_series=a=f(0), applying f gives f(y_1) f(y_2)=0. One factor must vanish, meaning its y_i=a, contradicting induction.

Therefore y_G≠1−q and B_G≠0 for every finite expression. Since q≠0, we obtain

    P_G(q)=q B_G(q)(y_G+q−1)≠0.

This is exactly the source's two-terminal series-parallel class. No simplification of repeated edges is required. If the wider undirected class is intended, each nontrivial biconnected block of a loopless series-parallel graph is two-terminal series-parallel for suitable terminals (the usual equivalence with K4-minor-free blocks). Bridges are edges. Gluing two graphs at one vertex multiplies their chromatic polynomials and divides by q, and disjoint union multiplies them; isolated vertices contribute q. Because q≠0, these operations preserve nonvanishing. Loops are excluded, as in the source's construction; otherwise the assertion would be trivially false.

## 4. Verification and priority

[Lean 4.36.0-rc2 core](../sims/SPZeroDisk55.lean): eight printed declarations pass. The exact expanded polynomial identity, rational endpoint equality, homogeneous series identities, and involution are kernel-checked over rationals; the abstract multiplicative-domain structural induction is axiom-free. The ordinary complex norm/square-root estimates, graph interpretation, and extension by blocks are the written analytic proof, not claims of complete complex-analysis formalization. No experiments are needed for validity.

Bounded literature review on 2026-12-10 searched exact strings "Conjecture 30" / "5/27" with Bencs–Huijben–Regts, the published source and arXiv v3, subsequent joint computational-complexity paper, and 2024–2026 chromatic zero-free-region results. No previously published proof of this specific conjecture was identified. The latter papers concern large-modulus degree bounds or complexity/density, not this small-radius all-series-parallel disk. The source's invariant-region approach and numerical picture are explicitly prior. Exact novelty remains subject to independent review, including the authors' subsequent thesis and citations. The result is a complete mathematical candidate, not an internally verified or externally peer-reviewed solution.
