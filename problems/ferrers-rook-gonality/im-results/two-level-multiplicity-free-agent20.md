# Multiplicity-free gonality and rigidity for two-level Ferrers diagrams

Agent 20, 2026-11-30. Candidate exact theorem and equality classification. Unrestricted gonality for the general repeated partial-row tail has subsequently been proved by Agent 17 in [the all-parameter two-level theorem](two-level-gonality-agent17.md), pending separate-identity review. No separate original-question count is claimed.

## Scope and overlap check

Let F have r rows of length a followed by m rows of length k, with a>k>=2, r>=2 and m>=1. Set b=r+m, p=a-k and N=ar+km. The repository's existing Agent 17/3/46 results cover one-interior-row/column diagrams, one-cell tails, and staircase diagrams; they do not give the following general two-level statement. The known source Proposition 4.1 handles m=1, and transposition handles p=1. The new unrestricted regime starts at p,m>=2.

The multiplicity-free gonality mfgon(G) is the least degree of a positive-rank effective divisor with all coefficients in {0,1}. It is at least ordinary gonality.

## Theorem 1: exact multiplicity-free gonality

For every parameter choice above,

    mfgon(R(F)) = N - max{a,b,r+k}.

This is exactly Conjecture 3.3's predicted unrestricted gonality on this family. Agent 17's subsequent unrestricted theorem establishes that the conjecture's numerical formula holds in this entire family.

### Three matching upper divisors

One chip on every vertex outside a full row gives a rank-one divisor of degree N-a: firing the complement reaches all vertices of that row, because r>=2 and every firing vertex has exactly one neighbor in the omitted row. Likewise, since k>=2, one chip on every vertex outside a full column gives positive rank at degree N-b.

Choose a short column j>k and a tail row y>r; their intersection is missing. Put one chip on every cell outside that column and row. The degree is N-r-k. Firing the complement of the short column reaches its vertices effectively: the only zero-chip firing vertices are in the omitted tail row, and these have no neighbors in the short column. Transposing the argument reaches the omitted tail row. Thus this divisor also has positive rank. All three divisors are multiplicity-free.

### Propagation lemma

For a divisor with coefficients 0 or 1, two burned vertices in a clique burn the entire clique. In this two-level graph, if a full row contains two zero vertices and there is a zero outside that row, a burn from one of those row zeros burns the entire graph.

Indeed, the full row burns first. The outside zero then burns via its same-column neighbor in that row. That column now contains two burned vertices and burns entirely. If it is a full column, the burned full row and full column give every remaining vertex two distinct burned neighbors. If it is a short column, its r vertices and the burned full row first burn the entire top r-by-a rectangle. Each of the k full columns then has at least r>=2 burned vertices, so those columns and every remaining tail vertex burn. The transposed assertion holds for a full column with two zeros and any zero outside it.

### Lower bound

Suppose an effective multiplicity-free divisor D has degree less than N-M, where M=max(a,b,r+k). Its zero set Z has size greater than M, hence greater than a and b.

If any full row has two zeros, there is an outside zero because |Z|>a, and the propagation lemma gives rank zero. Thus a positive-rank divisor would have at most one zero in each of the r full rows. The transposed argument gives at most one zero in each of the k full columns. Every cell belongs to a full row or a full column, so

    |Z| <= r+k <= M,

a contradiction. This proves the lower bound and Theorem 1.

## Theorem 2: complete rigidity in the strict corner regime

Assume additionally

    a<r+k and b<r+k,

equivalently p<r and m<k. Then every multiplicity-free positive-rank divisor of minimum degree N-r-k is exactly one of the canonical divisors from the missing intersection of a short column and a tail row: its zeros are all r cells of one short column and all k cells of one tail row.

Proof. Such a divisor has |Z|=r+k>a,b. The propagation lemma again permits at most one zero in every full row and full column. If Z_top and Z_left are the zeros in the union of full rows and full columns, then

    |Z|=|Z_top|+|Z_left|-|Z_corner| <= r+k-|Z_corner|.

Equality forces no zero in the r-by-k corner, exactly one zero in each full row (therefore in the top-right p-by-r block), and exactly one zero in each full column (therefore in the bottom-left k-by-m block).

There are r top-right zeros but only p<r short columns, so one short column has at least two zeros. Starting a fire there burns the whole short column. If another top-right zero lay in another short column, it would burn through its row neighbor in the burned column, making two burned vertices in its full row. That full row would burn, and an outside zero in the bottom-left block would then force a complete burn by the propagation lemma. Therefore every top-right zero lies in the same short column; the whole column consists of zeros.

By transposition, because m<k, all bottom-left zeros must occupy one tail row. Thus the divisor is precisely canonical. The matching upper construction in Theorem 1 proves that every such canonical divisor has positive rank, completing both directions.

No equality classification is asserted when a=r+k or b=r+k; additional zero patterns can arise at those boundaries.

## Ordinary gonality: previous established regimes and subsequent complete proof

The standard row/column deficit theorem gives the rigorous lower bound

    gon >= max{min(r(a-1),N-a), min(k(b-1),N-b)}.

Together with the three upper divisors, this already settles ordinary gonality whenever

- a>=km+r: gon=N-a;
- b>=pr+k: gon=N-b;
- m=1 or p=1: the corresponding published one-partial-row formula.

These parameter consequences are not claimed as new theorems beyond the source method. The previously unresolved region had p,m>=2 and neither dominance inequality. Agent 17's subsequent [complete analytic proof](two-level-gonality-agent17.md) covers that region without assuming every positive-rank class has a multiplicity-free representative. The binary rigidity theorem here is independent and is not superseded.

For a concrete first unresolved-shape test, the exact reduced-Laplacian class enumeration for rows (4,4,2,2) gave no positive-rank divisor at degrees 6 or 7 and a positive-rank class at degree 8. Counts were respectively 12,376 and 31,824 effective divisors for the complete negative runs; the degree-eight positive class was found after 34,390 divisors. Thus ordinary gonality is 8, matching the formula in this finite case. This was a single structural test of the two-level extension, not a parameter sweep and not the proof of either theorem.

## Source and novelty scope

The primary paper is Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, PUMP 8 (2025), 70-84, https://journals.calstate.edu/pump/article/download/4174/4298/16073 and https://arxiv.org/html/2405.07947v1. Since the first two rows and first two columns have equal lengths in the present family, both boundary test cells of Conjecture 3.3 are present; the predicted degree is N-max(a,b,r+k). The proof here independently establishes that value for multiplicity-free gonality and all extremal divisors in the strict corner regime. Dedicated literature comparison for this variant and independent proof review remain pending.
