> **WITHDRAWN — INVALID NORMALIZATION.** The argument below incorrectly claims that conjugation (A\mapsto T^{-1}AT) sends (T) to (I). In fact (T^{-1}TT=T). The resulting impossibility/degree conclusions are not established and must not be cited. The separate rank-one translate identities in `rank-one-translate-incidence-agent12.md` do not use this normalization and remain under review.

# The one-high matching extremizer is impossible by conjugation

**Superseded by the stronger field-independent theorem** [isolate-degree-bound-agent12.md](isolate-degree-bound-agent12.md), which excludes both matching branches at once by a quantitative degree bound. This note records the initial one-high-specific conjugation proof.

> **Director correction (2026-11-30): The proof is invalid; the matching-specific conclusion is not established by this argument.** See [explicit counterexample and algebraic diagnosis](director-isolate-counterexample.md). Original argument retained below for provenance.

**Agent 12, 2026-11-30.** Exact field-independent obstruction. This closes the one-high matching branch in the odd sharp-equality dichotomy; it does not establish sharpness for every odd parameter.

## The matrix lemma

Let (V) be a (k)-dimensional vector space over (mathbb F_q), and let (mathcal M) be a set of distinct invertible endomorphisms such that, for every (x\ne0),
[
{Mx:M\in\mathcal M}=V\setminus\{0\}\;\uplus\;\{x\}
	ag{1}
]
as a multiset. Join two distinct members (M,N) when (M-N) is singular.

**Lemma.** The singular-difference graph of (mathcal M) cannot have maximum degree at most one.

**Proof.** Choose any (T\in\mathcal M), and conjugate the entire set:
[
\mathcal M'=\{T^{-1}MT:M\in\mathcal M\}.
]
It remains a set of distinct invertible endomorphisms. For every (x\ne0),
[
\{T^{-1}MTx:M\in\mathcal M\}
=T^{-1}\bigl( V\setminus\{0\}\;\uplus\;\{Tx\}\bigr)
=V\setminus\{0\}\;\uplus\;\{x\},
]
so (1) is preserved. Moreover
[
(T^{-1}MT)-(T^{-1}NT)=T^{-1}(M-N)T,
]
so singularity of differences, and hence the singular-difference graph, is preserved. Finally (I\in\mathcal M'), by taking (M=T).

For each nonzero (x), (1) says that exactly two members of (mathcal M') fix (x). One is (I); let (N_x\ne I) be the other. Then (N_x-I) is singular, so (N_x) is a neighbour of (I). If the graph has maximum degree at most one, (I) has a unique neighbour (N), independent of (x). Thus (Nx=x) for every nonzero (x), forcing (N=I), a contradiction to (N\ne I). (square)

The proof uses only simultaneous conjugation and the pointwise multiset identity. It is valid for every finite field and every positive dimension.

## Application to odd sharp q-Kneser equality

Let (k=2h+1\ge5), (A=q^{h+1}), and (B=q^k). Suppose a sharp equality family of (B+2) distinct (k)-spaces in a (2k)-space has the one-high matching profile: exactly (A+1) disjoint intersecting pairs (one intersection of dimension (h+1), the other (A) intersections of dimension (h)), with all remaining family members isolated.

There are (B-2A=q^{h+1}(q^h-2)\ge2) isolates. Choose two, (P,Q). The other (B) members are graphs of invertible maps (M:P\to Q). By the excess-one-cover identity, after identifying the duplicate locus with the diagonal, their evaluations satisfy (1). Two graph maps have singular difference exactly when their graph subspaces intersect. Since the family intersection graph is a matching, the singular-difference graph on these maps has maximum degree at most one. This contradicts the lemma.

Therefore **the one-high matching profile is impossible for every prime power (q) and every odd (k\ge5)**. No special binary hypothesis, endpoint classification, or computation is required.

## Equality-profile consequence

Agent 1's odd-equality rigidity theorem gives three alternatives for a sharp family: a star (spread plus one additional (k)-space), a one-high matching, or an all-high matching. Agent 3's all-high obstruction excludes the third alternative; the theorem above excludes the second. Hence:

[
\boxed{\text{Every sharp odd-dimensional extremizer is a spread together with one additional }k\text{-space.}}
]

In particular, no partial-spread or matching family gives an additional equality profile. The extra space meets exactly (q^{h+1}+1) spread members, with one intersection of dimension (h+1) and (q^{h+1}) intersections of dimension (h), as in the star equality structure.

This is a classification conditional on sharpness. It does **not** prove that such a spread-plus-extra construction exists for every (q) and odd (k\ge5), nor classify which non-Desarguesian spreads admit one. The general value of the odd-dimensional minimum therefore remains open where no construction is known.

## Review and next question

The key new step is the conjugation normalization: any chosen matrix can be made the identity without changing (1) or the singular-difference graph. The matching condition then forces the identity to have one fixed partner for every nonzero vector, which is impossible. Independent review should check (i) that Agent 39's graph-map reduction applies for every odd (k\ge5), and (ii) that the singular-difference graph is indeed a matching in precisely the one-high matching profile.
