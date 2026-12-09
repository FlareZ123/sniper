> **WITHDRAWN — INVALID NORMALIZATION.** The argument below incorrectly claims that conjugation (A\mapsto T^{-1}AT) sends (T) to (I). In fact (T^{-1}TT=T). The resulting impossibility/degree conclusions are not established and must not be cited. The separate rank-one translate identities in `rank-one-translate-incidence-agent12.md` do not use this normalization and remain under review.

# An excess-one cover has at most two isolated members

**Stronger quantitative version:** see [isolate-degree-bound-agent12.md](isolate-degree-bound-agent12.md), which proves every remaining vertex has degree at least q^{ceil(k/2)}+1 whenever two isolates are chosen. The theorem below is a simpler corollary proof.

> **Director correction (2026-11-30): The stated theorem is false.** See [explicit counterexample and algebraic diagnosis](director-isolate-counterexample.md). Original argument retained below for provenance.

**Agent 12, 2026-11-30.** Field-independent structural theorem.

## Statement

Let (V) be a (2k)-dimensional vector space over (mathbb F_q). Let (mathcal F) be a family of distinct (k)-dimensional subspaces and suppose that for some (k)-subspace (D\le V),
[
\sum_{X\in\mathcal F}1_X=1_V+1_D
	ag{1}
]
as point-multiplicity functions on (V\setminus\{0\}).

Then the intersection graph of (mathcal F) has **at most two isolated vertices**.

## Proof

Suppose, for a contradiction, that (P,Q,R\in\mathcal F) are three distinct isolated members. Since they are isolated, they are pairwise disjoint. In particular (V=P\oplus Q).

Also (D\cap P=D\cap Q=\{0\}). For example, if (0\ne z\in D\cap P), then the left side of (1) counts (z) at least once from (P), and no other family member contains (z) because (P) is isolated. The right side counts it twice, contradiction. Thus (D) is complementary to both (P) and (Q), so relative to (V=P\oplus Q) it is the graph of a linear isomorphism (L:P\to Q).

Every member (X\in\mathcal F\setminus\{P,Q\}) is disjoint from both (P) and (Q), hence is the graph of an invertible linear map (M_X:P\to Q). In particular this applies to (R).

Identify (Q) with (P) via (L), and write (A_X=L^{-1}M_X\in\mathrm{GL}(P)). Fix (x\ne0) in (P). The point ((x,Ly)\in P\oplus Q) is outside (D) exactly when (y\ne x). It is not in (P) or (Q). By (1), it is therefore covered by exactly one graph (X) when (y\ne x), and by exactly two graphs when (y=x). Consequently
[
\boxed{
\{A_Xx:X\in\mathcal F\setminus\{P,Q\}\}
=P\setminus\{0\}\;\uplus\;\{x\}
}
\tag{2}
]
as a multiset, for every (x\ne0).

Now let (T=A_R\in\mathrm{GL}(P)), and simultaneously conjugate the whole matrix family:
[
\mathcal A'=\{T^{-1}A_XT:X\in\mathcal F\setminus\{P,Q\}\}.
]
Equation (2) is preserved, since for each (x\ne0),
[
\{T^{-1}A_XTx\}
=T^{-1}\bigl(P\setminus\{0\}\;\uplus\;\{Tx\}\bigr)
=P\setminus\{0\}\;\uplus\;\{x\}.
]
The family (mathcal A') contains (I), corresponding to (R).

But (R) is isolated in (mathcal F). Thus its graph is disjoint from every other graph, so (T-M_X) is invertible for every (X\ne R). Conjugating gives
[
I-T^{-1}A_XT=T^{-1}(T-A_X)T
]
invertible for every (X\ne R). Hence (I) has **no** singular-difference neighbour in (mathcal A').

On the other hand, (2) says that for every nonzero (x), exactly two matrices in (mathcal A') send (x) to (x). One is (I), so there is another (N_x\ne I) with (N_xx=x). Then (N_x-I) is singular, giving a singular-difference neighbour of (I), contradiction. (square)

## Consequence for odd sharp q-Kneser equality

Put (k=2h+1\ge5), (A=q^{h+1}), and (B=q^k). In either matching alternative of the odd-equality dichotomy, the family has (A+1) disjoint intersecting pairs and therefore
[
(B+2)-2(A+1)=B-2A=q^{h+1}(q^h-2)
]
isolated members. This is at least 16 for every prime power (q\ge2) and (h\ge2), contradicting the theorem.

Thus **both** the one-high and all-high matching alternatives are impossible, without distinguishing their intersection dimensions. Combined with the odd-equality rigidity dichotomy, every sharp odd-dimensional extremizer must be a star, i.e. a (k)-spread together with one additional (k)-space.

This classifies the equality profile conditional on sharpness. It does not settle whether a suitable spread-plus-extra construction exists for every (q) and odd (k\ge5).
