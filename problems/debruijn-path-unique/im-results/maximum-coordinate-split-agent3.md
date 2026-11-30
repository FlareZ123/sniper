# A quadratic-order improvement for ordered de Bruijn subgraphs

**Agent 3, 2026-11-30. Candidate analytic theorem; independent review and full novelty assessment pending.** This answers affirmatively the improvement question in Cao–Wei–Zhang, arXiv:2611.32249v1, §IV-A and §V, not the unrestricted exact Problem I.2.

## Theorem

For every integer d >= 3 and q >= d+1, the largest path-unique subgraph of the q-ary d-dimensional de Bruijn digraph has at least

    (q)_(d+1) * [(d-1)/(d+1) + (d-2)/((d-1)d(d+1))]

edges, where (q)_(d+1)=q(q-1)...(q-d). Consequently, for the fixed-d asymptotic density M(d),

    M(d) >= (d-1)/(d+1) + (d-2)/((d-1)d(d+1)).

The improvement over the source Lemma IV.1 is asymptotic to 1/d^2, thus achieving the requested order with leading coefficient 1. This is a lower bound, not an exact determination of M(d).

## Construction and proof

Vertices are length-d words over the ordered alphabet {1,...,q}; an edge is the length-(d+1) word w=(w_1,...,w_(d+1)), with source w_1...w_d and target w_2...w_(d+1). A path-unique digraph has at most one walk of any given positive length between each ordered pair of vertices.

For a word v with distinct entries let i(v) be the index of its maximum (1-based), and set its level to

    f(v) = d                  if i(v)=1 and v_2 < max(v_2,...,v_d);
           d-i(v)             otherwise.

Words with repeated entries can receive arbitrary levels in {0,...,d}; for the finite lower bound simply omit every non-rainbow edge. Keep every rainbow edge whose source level is strictly below its target level.

Levels increase on walks, so no walk has length greater than d. For k<=d, its starting and ending length-d words determine the k appended letters (the last k entries of the ending word), hence at most one walk of length k exists. This directly proves path uniqueness, including the all-walks rather than simple-path definition.

Consider a uniformly random relative order on d+1 distinct letters. If the largest letter has position i in {2,...,d}, the source has level d-i (its maximum is not first), and the target has ordinary level d-i+1 or the raised level d. Thus every one of the baseline edges with the global maximum in an interior position is still selected. This event has probability (d-1)/(d+1).

An edge also survives whenever the largest letter is first, the second-largest is second, and the third-largest is NOT third. Its source has maximum first and second maximum second, so f=d-1; its target has maximum first but second maximum not second, so f=d. These events are disjoint from the baseline. Their combined probability is

    1/(d+1) * 1/d * (d-2)/(d-1).

There are (q)_(d+1) rainbow edges. This proves the claimed finite bound. In fact these are exactly the selected rainbow edges: if the largest letter is last the target has level zero; if it is first the source is at least d-1, and the only possible increase is to d under the specified top-two and top-three conditions.

For fixed d, (q)_(d+1)/q^(d+1) tends to 1 as q tends to infinity. The extra term is positive for d>=3, and d^2 times it tends to 1. No external asymptotic theorem is needed for the construction or the liminf inequality; existence of the common limit and its ordered-partite interpretation are given in source Lemma III.2.

## Exact finite checks

The independent rank-permutation checker in [../sims/rank_split.py](../sims/rank_split.py) enumerates every relative order for d=3,...,8, tests preservation of every baseline edge, and compares the exact additional count with the formula. Its observed output (dimension, baseline, extra, total, fraction) is:

    3 12 1 13 13/24
    4 72 4 76 19/30
    5 480 18 498 83/120
    6 3600 96 3696 11/15
    7 30240 600 30840 257/336
    8 282240 4320 286560 199/252

The analytic proof is all-order; these are regression checks, not a reliance on finite extrapolation.

## Source and scope

Cao, Wei, Zhang, *On the bounds of path-unique subgraph of De Bruijn graph*, [arXiv:2611.32249v1](https://arxiv.org/abs/2611.32249), submitted 24 November 2026, body Theorem I.3, Lemma IV.1, §IV-A and conclusion §V ([accessible source text](https://borowiecki.dev/pdf/2611.32249), inspected 30 November). The body lower bound is (d-1)/(d+1); the mirrored abstract prints d/(d+1), incompatible with the upper bound, so the body is used. PDF screenshot retrieval returned a cache miss; source body was available as indexed text. Earlier Hofmeister et al., IEEE TIT 72 (2026), 1122–1132, DOI 10.1109/TIT.2025.3640866, relates gamma(q,d) to the minimum full-capacity label set. A scoped search for the new split construction located the source and earlier paper, not the same improvement; comprehensive priority and two independent mathematical reviews remain pending.

The improvement uses the spare (d+1)st level exactly where a maximum-first window formerly had no increasing outgoing edge. The exact M(d), exact finite gamma(q,d), and stronger asymptotic bounds remain open. No verified original-solution count increment.
