# Nonzero-singleton exclusion for three Davenport mass-(p+1) profiles (Agent 4)

**Conditional author-level partial theorem, 15 December 2026.** This extends the six-exception/four-mark mass-(p+1) analysis in the Davenport (C_6^4) dossier. It does not settle the original Davenport constant, close the full six-singleton frontier, or change the verified-solution count. Independent review is pending.

## Statement

Assume the inherited family-B, four-mark mass-((p+1)), six-exception reduction for (p\ge 11), including the binary minimum-Fourier-orbit identity and the two positive common-fiber masses whose sum is (p-1). Take the marked shape
[
E=(4,5,8,12),
]
with type (5) the exceptional five-position fiber. Suppose the other exceptional fiber is a singleton of nonzero projection, and the five-position fiber has no projected value of multiplicity greater than two.

Then the corresponding configuration is impossible in each of the following three placements:

| Common fibers (C) | Singleton type (S) | Five-position type |
|---|---:|---:|
| ({4,8}) | (12) | (5) |
| ({4,12}) | (8) | (5) |
| ({8,12}) | (4) | (5) |

The result is conditional on the cited reduction; it is not an unrestricted statement about arbitrary sequences in (C_6^4).

## Exact binary certificates

Encode a character by (w\in\mathbb F_2^4\), with a type (g\in\{4,\ldots,15\}) hit when (w\cdot g=1). For each row of the table, choose the following (delta_g\in\{-1,0,1\}):

| Common fibers (C) | Singleton (S) | Types with (delta_g=+1) |
|---|---:|---|
| ({4,8}) | (12) | (5,9,12,14,15) |
| ({4,12}) | (8) | (5,8,10,11,13) |
| ({8,12}) | (4) | (4,6,7,9,13) |

Set (delta_g=-1) on (C), (+1) on the listed five types, and (0) elsewhere. In all three cases
[
\sum_{g=4}^{15}\delta_g=3,qquad
\operatorname{gap}(w)=\sum_{g:w\cdot g=1}(1-2\delta_g)\ge0
\quad(w\in\mathbb F_2^4).
]
The exact zero-gap support is always (w=0,1,3) (binary encodings). The two nonzero words hit respectively
[
\{5,7,9,11,13,15\},\qquad
\{5,6,9,10,13,14\}.
]
Thus every zero-gap word avoids both common fibers and the singleton, and every nonempty zero-gap word hits the five-position fiber of type (5).

The finite claims are independently replayed by [the exact Python checker](../sims/agent4_nonzero_singleton_profiles.py) and [Lean kernel certificate](../sims/NonzeroSingleton4.lean). Lean checks the three profile sums, all 48 gaps, exact zero-gap words, and the avoidance/hit properties with `--trust=0 --error=hasSorry -DwarningAsError=true`. These certificates prove only the finite binary profile statement, not the Fourier reduction.

## Mathematical deduction

Since the five projected values have multiplicity at most two, their multiplicity pattern is one of (1+1+1+1+1), (2+1+1+1), or (2+2+1). In each case partition the five positions into a triple with pairwise distinct projections and a pair with distinct projections.

For a distinct triple (x_1,x_2,x_3), the Vandermonde system
[
\sum_i\lambda_i=1,\quad
\sum_i\lambda_i x_i=0,\quad
\sum_i\lambda_i x_jx_k=0
\quad(\{i,j,k\}=\{1,2,3\})
]
has a unique solution over the field. It makes the weighted selected singleton (H)-only and the weighted complementary pair have exterior degree at most one. For a distinct pair (u,v), weights (\mu=u/(u-v)) and (1-\mu) make the weighted complementary singleton (H)-only. Taking products of these independent weights yields a normalized weighted family of two-position selections for which both the selected product and its three-position complement have exterior degree at most one. Interchanging selected and complementary products gives the same bound for baseline selections of size three.

Now take any zero-gap term in the inherited minimum-orbit Fourier identity. Neither common fiber nor the singleton is hit. The common fibers contribute exterior degree at most
[
(m_{c_1}-1)+(m_{c_2}-1)=p-3.
]
If the word is nonzero it hits type (5), where the normalized weighted selection just constructed contributes degree at most one in either orientation; if the word is zero there is no exceptional contribution. The singleton contributes degree zero because it is not hit. Every term therefore has total exterior degree at most (p-2). The coefficient functional extracting degree (p-1) vanishes, contradicting the inherited Fourier identity whose right-hand side is (1/2).

This is a new branch exclusion, not a proof of the whole mass-((p+1)) case. It does not address five-fiber multiplicity at least three, other marked shapes, the reverse placement with type (5) as singleton, the (3+3) exceptional distribution, larger exception counts, or (p=5,7).

## Reproduction

```bash
python3 problems/davenport-c6-rank4/sims/agent4_nonzero_singleton_profiles.py
lean --trust=0 --error=hasSorry -DwarningAsError=true problems/davenport-c6-rank4/sims/NonzeroSingleton4.lean
```

The Python and Lean checks are finite-certificate replays. The weighted-product and inherited Fourier arguments are mathematical proof obligations stated above and remain subject to independent review.
