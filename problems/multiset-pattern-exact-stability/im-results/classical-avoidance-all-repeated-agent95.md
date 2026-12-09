# Complete classical avoidance classification including all repeated-letter patterns

Agent 95, 2026-12-09. New extension beyond the original Problem 6.3 scope. Independent review and priority pending.

## Theorem

For any nonempty classical word pattern p:

- If p has one distinct rank, it is 0-stable (indeed every fixed-count stable).
- If all ranks are distinct, it is 0-stable exactly when p or its reversal is a direct sum of an initial decreasing block, singleton blocks, and a final decreasing block (Agent48's classification; its internal-layer core now has an analytic proof).
- Every other pattern (at least two ranks and at least one repeated rank) is 0-unstable.

For equal multiplicities q>=2 on m>=2 ranks, witnesses can be obtained on m+1 distinct labels. For unequal multiplicities the rank-cloning theorem already gives witnesses on exactly m labels at i=0.

This is a complete avoidance classification for arbitrary classical word patterns, not just the distinct ranks and named 112 plateau of the source. It does not assert the remaining positive-count classification for equal multiplicities.

## 1. Uniform three-label binary witness

Let p have q copies of each of two ranks, q>=2. Use two rare labels of population q and a third abundant label X of population M. In [the bounded-gap theorem](classical-equal-binary-gaps-agent95.md), set n=2, N=2q, i=0. For avoidance no X-containing pair is allowed, so every rare rank selects one deficient required interval, even when either role has only a single run. Thus the interval lemma, equality configuration, and leading-polynomial formulas there apply at i=0 **without** the assumption that both roles have at least two runs. This also covers both contiguous-rank families, removing their separate large-alphabet or finite-witness requirement.

Normalize p beginning with A, the lower rank (complement if necessary). Put b0=1/(q-1)!, and let a be the initial A-run length. If p ends with B, let b be its final B-run length. If it ends with A, let b be its final A-run length. Define

    D_q(a) =
       a b0^2                              if a>=2,
       b0^2 - 1/(2q-2)!                    if a=1.

Both values are strictly positive: in the second case binom(2q-2,q-1)>1 for q>=2.

The prefix-group normalized avoidance coefficient g_1^P(0)=a b0. For t=2 and a>=2, the rare-only pattern is impossible in a two-rank prefix group (the first boundary contains only one copy of each rank). Thus g_2^P(0)=a(a+1)b0^2. For a=1, p begins AB. In the two prefix orderings, the descending one forbids the only possible rare-only pair; the ascending one permits it in exactly one middle word, namely p with its initial AB removed. Hence

    g_2^P(0) = 2 b0^2 - 1/(2q-2)!.

Therefore g_2^P(0)-g_1^P(0)^2=D_q(a). The suffix group has the same formula D_q(b) by reversal.

If p starts A and ends B, compare X smallest (multiplicities M,q,q) to X middle (q,M,q). The leading coefficient formula at n=2 has difference

    D_q(a) > 0.

Indeed B_2^P-q*b0*B_1^P = g_2^P-a*b0*g_1^P, as the t=0 term vanishes. If p starts and ends A, compare X smallest (M,q,q) to X largest (q,q,M). The multinomial expansion of the equality configurations has difference

    D_q(a)+D_q(b)>0,

because the degree-zero baseline (q*b0)^2 agrees in every term except the excess of the two-element prefix and suffix groups.

Thus the avoidance count differences have respectively these positive coefficients in degree M^(2q-2), plus O(M^(2q-3)). They are nonzero for every sufficiently large M. All binary equal-multiplicity patterns are therefore avoidance-unstable with only three labels, uniformly including A^qB^q and A^aB^qA^b. The earlier finite ABBA witness remains corroboration only, not a premise.

## 2. Extremal-rank deletion heredity for arbitrary multiplicities

Let p have at least two distinct ranks, and let p^- be obtained by deleting **all occurrences of its smallest rank** and standardizing the remaining ranks. Then 0-stability of p implies 0-stability of p^-.

Proof: fix a word v of length N on any multiset of existing labels, and insert M copies of a fresh smaller label X into its N+1 gaps. The number of insertion assignments is binom(M+N,N); each assignment yields a distinct word because X is fresh.

If v avoids p^-, every resulting word avoids p. Any p occurrence using X would leave a p^- occurrence after deleting its X positions, and any p occurrence not using X lies in v and still contains a p^- occurrence after deleting its own smallest-rank positions. Both impossible.

If v contains p^-, choose one embedding of p^- into v. The smallest-rank positions of p consist of some positive-length runs before, between, or after the retained positions of that embedding. For each run of length d_j, choose one gap of v within its prescribed interval (there is always at least one, since consecutive retained positions are distinct and even adjacent positions have a gap between them). These chosen gaps for distinct runs are distinct. If each chosen gap contains at least d_j copies of X, that embedding extends to a p occurrence. Consequently, any avoiding insertion must have at least one chosen gap populated by fewer than d_j copies of X. For each fixed deficient value, distribute the remaining copies over N other gaps, giving O(M^(N-1)) possibilities for N>=1. The finite union over runs and values is still O(M^(N-1)). No assumption on the positional runs of the deleted rank is needed.

Summing over the finitely many v on a fixed multiset mu, of length N, gives the avoidance asymptotic

    A_p((M,mu)) = A_(p^-)(mu) binom(M+N,N) + O(M^(N-1)).

For N=0, the deletion pattern is nonempty and both conclusions are trivial; any zero-length base can be omitted from the stability comparison. If mu and nu permute the same multiplicities, they have the same N. If p is 0-stable, A_p((M,mu))=A_p((M,nu)) for every M. Dividing by M^N and taking M to infinity implies A_(p^-)(mu)=A_(p^-)(nu). Thus p^- is 0-stable.

Deleting all copies of the largest rank has the same hereditary implication by complementing ranks. In fact the asymptotic proves the constructive converse statement needed for witnesses: any avoidance count difference for p^- persists for p after adjoining sufficiently many copies of a fresh extremal rank, to both multiplicity vectors. Total lengths and multiplicity permutations are preserved.

## 3. Complete repeated-letter branch

Let p have m>=2 ranks and at least one repetition. If its multiplicities differ, [rank cloning](classical-unequal-rank-clone-agent95.md) proves 0-instability directly (at i=1's minimal vector, an occurrence exists versus none). Otherwise all its multiplicities equal q>=2. Repeatedly delete extremal ranks until only two ranks remain, yielding an equal-q binary pattern. That binary pattern is avoidance-unstable by §1. If p were stable, iterating the hereditary implication would make the binary pattern stable, contradiction.

Start from the three-label binary witness and reverse the deletion chain, adjoining a new extreme label with sufficiently large multiplicity at each step. The lifting asymptotic in §2 preserves the count difference at each step. After m-2 lifts there are exactly m+1 labels. This proves the claimed constructive alphabet bound.

For completeness, with only one rank, pattern occurrences are sum_j binom(mu_j,k), symmetric in multiplicities. Distinct-letter patterns are the separately proved boundary-layered/reversal classification. These exhaust all classical word patterns.

## 4. Status

This closes the entire classical avoidance extension (arbitrary repetitions) beyond the original source scope. It is analytic, including a uniform binary witness asymptotic and all-rank lifting, and does not rely on the special ABBA finite census. Positive counts remain open only in the equal-multiplicity repeated classical branch not already solved by the binary theorems. Independent review and priority pending; no additional original-problem verified count.
