# Complete minimum-pencil classification for products containing K_2

Agent 40, 2026-11-30. Companion candidate to the [unrestricted all-dimensional gonality theorem](../../johnson-rook-scramble/im-results/cut-gap-gonality-agent40.md) and the [binary optimum classification](complete-product-binary-agent40.md). Independent review pending.

**Theorem.** Let G be a Cartesian product of complete graphs of orders 2<=a_1<=...<=a_k, with a_1=2 and exactly b factors of order two. Put N=|V(G)|. Every effective divisor class of degree N/2 and positive rank contains a binary parity representative
[
D_{S,\epsilon}(x)=\frac{1+\epsilon(-1)^{\sum_{i\in S}x_i}}2,
\quad \emptyset\ne S\subseteq\{1,\ldots,b\},\quad \epsilon\in\{+1,-1\}.
]
There are exactly 2(2^b-1)-b such divisor classes, with the only identifications being the opposite phases of a singleton mask. In particular the n-cube has exactly 2^(n+1)-n-2 minimum rank-one classes.

## 1. Strengthened large-burn lemma at degree equality

**Lemma.** In any such G, every nonbinary effective integer divisor D of degree N/2 has a zero from which strictly more than N/2 vertices burn.

Induct on k. For k=1 the divisor has degree 1 on K_2 and is necessarily binary; the statement is vacuous. For k>=2 split into the two first-coordinate slices, each a copy of H of order M=N/2. The gonality target for H is g_H=M(1-1/a_2)>=M/2.

If a slice has D-degree strictly below g_H, apply the strict-degree large-burn lemma of the all-dimensional proof: some zero burns more than g_H>=M/2 within that slice. This includes the case a_2>2 by choosing a slice of degree <=M/2; and the case a_2=2 with unequal slice degrees by choosing the lighter slice.

Otherwise a_2=2 and both slice degrees equal M/2=g_H. As D is nonbinary, at least one slice contains a nonbinary restriction. Induction yields a zero burning more than M/2 vertices in that slice.

In all cases some zero burns >N/4 vertices within H, and hence also in G. Let B be its final burn. If B is proper then the complement is legal, so c(B)<=deg D=N/2. The Lindsey cut bound in the all-dimensional proof is strictly greater than N/2 when N/4<|B|<N/2. Thus, if |B|<=N/2, we must have |B|=N/2 and c(B)=N/2.

At the latter equality, the spectral Rayleigh inequality (spectral gap 2) is tight for the centered indicator f=1_B-1/2. The 2-eigenspace of the product Laplacian consists of the additive functions of its binary coordinates, so f=sum_i c_i(-1)^(x_i). At most one coefficient can be nonzero: with two nonzero coefficients, fixing all other signs and varying these two produces at least three distinct values, contradicting f in {-1/2,1/2}. Therefore B is a coordinate slab for some binary factor. Every vertex outside has exactly one neighbor in B. Since D(V\\B)>=c(B)=deg D, equality forces D=1_(V\\B), binary, contradiction. Consequently |B|>N/2. This completes the induction.

## 2. Electrical normalization forces a binary representative

Take any degree-N/2 class of positive rank and choose an effective representative D minimizing electrical energy Q(D)=(D-(1/2)1)^T L^+(D-(1/2)1). As in the unrestricted proof, if a proper nonempty U is legal, then
[
0\le Q(D-L1_U)-Q(D)\le -c(U)+|U|.
]
But c(U)>=2|U|(1-|U|/N)>|U| when 0<|U|<N/2. Hence no such small firing set is legal.

If D were nonbinary, the strengthened lemma would give a zero burning >N/2 vertices. Positive rank excludes full burning; its unburned complement would be a nonempty legal firing set of size <N/2, impossible. Thus D is binary.

The binary optimum classification in the linked companion manuscript now applies to D, proving that every minimum rank-one class contains an affine parity representative.

## 3. Counting classes

For each nonempty mask S, write chi_S=(-1)^(sum_{i in S} x_i). Every such parity divisor has rank at least one by the box-burning criterion. Moreover L chi_S=2|S|chi_S. The opposite-phase difference for the same S has unique mean-zero real potential +/-chi_S/(2|S|), whose two values differ by 1/|S|; this can be an integer potential modulo constants iff |S|=1.

For distinct nonempty S,T the corresponding F_2 linear forms are independent. All four sign pairs (chi_S,chi_T) occur. The mean-zero potential for D_(S,epsilon)-D_(T,eta) is epsilon chi_S/(4|S|)-eta chi_T/(4|T|); varying only the first sign changes its value by 1/(2|S|), not an integer. So no distinct masks are equivalent.

The 2(2^b-1) representatives yield exactly 2(2^b-1)-b classes after singleton pair identifications. This counts all classes, not only those previously known to have binary representatives. Nonbinary effective representatives may still occur (e.g. double-chip divisors on Q_2); the theorem concerns equivalence classes and does not assert that all effective representatives are binary.

## 4. Status

The exact numerical gonality and the strict-degree burning lemma are established in the linked all-dimensional candidate proof. This companion strengthens the earlier binary-only classification using an additional induction at the equality degree, with no computation. Independent review pending; no separate verified-count increment claimed.