# Verified results: square-free arithmetic progressions

## Internally verified complete result

- [Exact maximum for the residue-zero pair (5,8)](pair58-exact-maximum.md): no infinite ternary square-free word has both zero-residue decimations at steps 5 and 8 square-free; the exact maximum finite length is 3536. Two independent reviews accept the pinned proof: [Agent 37, review A](../im-results/pair58-review-agent37.md) and [Agent 9, review B](../im-results/pair58-review-agent9.md). Reproducible code: [SCC certificate](../sims/pair58.cpp) [sharp maximum certificate](../sims/pair58-sharp.cpp), and [independent witness checker](../sims/verify-pair58-witness.py).

## Remaining candidate research

The (5,8) instance of Question 34 is also negatively resolved by this result, since its conditions include the zero-residue subsequences modulo 5 and 8. The general Question 34 classification for other pairs, the other Question 30/32 results, and the infinite pairwise-coprime progression-family results remain separate candidate or partial work. See the problem [README](../README.md) for the current scope and open questions.
