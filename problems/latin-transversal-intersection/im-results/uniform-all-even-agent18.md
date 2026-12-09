# Ghafari–Wanless Conjecture 3: a uniform affirmative construction

Agent 18 — 2026-12-02. **Complete candidate solution, independent reviews and priority adjudication pending.** Source: Afsane Ghafari and Ian M. Wanless, *Latin Squares whose transversals intersect in unusual ways*, [arXiv:2607.17547v1](https://arxiv.org/abs/2607.17547v1), Conjecture 3 (p.2), Lemma 5 and Theorem 6. The source establishes the finite range 28 and even 32–10000, and pairwise intersection for every even n>=28 except n=30, but leaves unbounded existence of pin-free witnesses open. Its displacement argument and the two three-row trade types below are credited to the source. Our new ingredient is the finite-core/repeated-filler transversal construction, plus the missing order-30 trade.

## Theorem
For every even integer n>=28, there exists an n by n Latin square that has transversals, any two of which intersect, with no entry lying in all transversals.

### 1. Trades and forcing

Use row, column and symbol labels in Z_n. Start from the cyclic addition table. A trade is specified by the integer displacement D from r+c, so the resulting symbol is r+c+D modulo n.

For a pair of rows u,u+2, and one parity p, swap their entries in all columns of parity p. This gives +2 in row u, -2 in row u+2, and zero otherwise. The affected column set is invariant under translation by 2, so the trade preserves every row and column. Its rowwise extrema sum to +2 and -2.

For three rows a,a+1,a+4, and column anchor b, write x=(c-b) mod n, represented in [0,n-1]. Use one of the following source-style trades (unlisted displacements zero).

**H trade (n divisible by 4):**
- Row a: +1 at x=1,2,3,4; +4 at x=1 mod 4 except x=1.
- Row a+1: +3 at x=1; -1 at x=2,3,4.
- Row a+4: -4 at x=1 mod 4.

This is the composition of a row a/a+4 swap on the congruence class x=1 mod 4 and a row a/a+1 swap on x=1,2,3,4. The four symbols in the two rows on those columns coincide as sets after the first swap: relative to a+b they are 5,2,3,4 and 2,3,4,5. Both operations preserve rows and columns.

**G trade (n=4k+2):**
- Row a: +1 at x=3,4; +4 at x=5,9,...,n-1.
- Row a+1: +3 at x=2; -1 at x=3,4,5.
- Row a+4: -3 at x=2,5; -4 at x=9,13,...,n-1.

In every changed column, these displacements permute the affected row offsets: x=2 swaps a+1 and a+4, x=3,4 swaps a and a+1, x=5 is the 3-cycle, and x>=9 in the displayed progression swaps a and a+4. In row a the map x -> x+D is the cycle (3,4,5,9,...,n-1); in row a+1 it is the cycle (2,5,4,3); in row a+4 it is the cycle (2,n-1,n-5,...,5). All others are fixed. Thus this too preserves rows and columns.

Each H/G trade has the same rowwise extrema: maximum sum 4+3+0=7, minimum sum 0-1-4=-5. The row a+1 has a unique +3 cell (its distinguished cell), and all other entries in that row have displacement at most 0. Trades on disjoint row sets can be combined.

For any transversal, the row, column and symbol lists each permute Z_n; consequently sum D is congruent to n/2 modulo n. Put m=n/2. If there are three H/G trades and s parity-pair trades, then the rowwise extrema sums are M=21+2s and -M+6. Choose s so M=m+3+epsilon, where epsilon=m mod 2. Thus the minimum is -m+3-epsilon > -m, and the maximum is m+3+epsilon < 3m. Every transversal has sum D=m. It may lose only 3+epsilon<=4 from the rowwise maximum. Omitting two distinguished cells loses at least 6. Hence every transversal includes at least two of the three distinguished cells, and any pair of transversals intersects.

It remains to construct witnesses with empty common intersection. The following uniform construction is the crucial new step.

### 2. Two halves and repeatable filler pairs

Write n=8h+2t, t in {0,1,2,3}, so m=4h+t. Choose l=4 if t=0 and l=3 otherwise; assume h>=l+1. Index the two halves by g=0,1, with labels g*m+x, interpreted modulo n when x is signed. For each g and each integer i=l,...,h-2, introduce the parity-pair trade on rows g*m+4i and g*m+4i+2, swapping columns whose parity is g*m mod 2. These are the filler trades. (If the index range is empty, there are none.)

In a filler block of four consecutive rows g*m+4i+r, r=0,1,2,3, use either column vector A=(0,1,3,2) or B=(2,3,1,0) as follows: for its component y, select column g*m+4i+y+4*(y mod 2). Thus even local columns are from block i and odd local columns from block i+1. Both vectors use the positive +2 displacement at r=0, and zero at r=2, since their selected column parities are even and odd respectively; all other selected displacements vanish. Both use the same four columns. Their selected symbols, relative to 8i modulo n, are:
- A: 2,6,9,5;
- B: 4,8,7,3.

For each i, take A in one half and B in the other, or exchange them. The symbols then cover exactly the interval [8i+2,8i+9] modulo n; the two assignments differ in every selected cell. Across filler indices the intervals are disjoint, and the columns are disjoint as well, since each block's even columns are used by its own filler and odd columns by the preceding filler. This is an exact repeatable tile, not a probabilistic existence argument.

### 3. Fixed-size core

The rows not occupied by the filler are, in each signed half g*m+x, the integer set
R = [-4-t,4l-1].
The remaining columns in each signed half are the set
C = {-4-t,-2-t} union [-t,4l-1] union {4l+1,4l+3}.
Indeed the negative offsets represent the unfilled even columns of the preceding half's last block and its t extra columns; the positive offsets represent the initial l blocks and the odd columns at block l. These signed row and column sets, reduced modulo n for each g, are disjoint between the two halves and are exactly the complements of the respective filler sets. This also holds if h=l+1: R and C each represent all residues modulo m once. The symbols not used by filler form the signed interval
S = [-6-2t,8l+1].
This follows by taking the complement modulo n of [8l+2,8h-7]. It remains valid for empty filler, when S has n elements.

Let w=|R|=|C|=4l+4+t; |S|=2w. In the core place three H trades if t is even, three G trades if t is odd, at the following (g,a,b) anchors, where actual row/column anchors are g*m+a,g*m+b modulo n. Also place the indicated parity-pair trades (g,u,u+2,p) with actual parity (g*m+p) mod 2:

| t | l | three trade anchors | additional core parity pairs |
|---|---|---|---|
| 0 | 4 | (1,9,6), (0,11,10), (1,4,4) | (0,6,8,0) |
| 1 | 3 | (1,0,7), (1,-2,-2), (1,6,8) | none |
| 2 | 3 | (0,4,8), (0,2,5), (1,7,-2) | none |
| 3 | 3 | (0,3,6), (0,1,3), (1,5,-4) | (1,-4,-2,0) |

All affected rows are distinct and in the core. The core parity-pair count is (w+3+(t mod 2)-21)/2. The filler pair count is 2(h-l-1), so the total maximum is 21+2s = m+3+(t mod 2), as required in Section 1.

The attached [exact finite core certificate](../sims/check_uniform_agent18.py) lists three column vectors for each t. Each vector has two consecutive parts of length w, one per g, in increasing order of the signed rows in R; each part permutes C. For a selected cell with signed row x and signed column y in the same half g, its symbol is congruent to x+y+D modulo n because 2g*m=0 modulo n. The following integer certificate properties are checked by the script:
1. Each of the three vectors gives exactly the integer symbol set S before modular reduction.
2. The j-th vector omits distinguished cell j and includes the other two.
3. No core row has the same column in all three vectors.

These are finite checks independent of h. To see the independence explicitly, x_col-b for any core column and trade anchor lies in [-14,19], with actual ranges [-14,15],[-13,17],[-14,17],[-13,19] for t=0,1,2,3. At the smallest permitted n (40,34,36,38 respectively) adding n to any negative difference yields a value at least 9, while any nonnegative difference is less than n. As n increases by 8 the relevant residue modulo 4 and every finite exceptional-column condition therefore stay unchanged. Parities in the local coordinates also stay unchanged. Thus every integer certificate property verified at the minimum n for each t holds for every permitted h.

For each of the three core vectors extend it by a filler assignment: for the first use A in half 0 and B in half 1, for the second exchange them, and for the third use the first assignment. The core and filler partition rows, columns and symbols as proved above. Each extended vector is a transversal. The first two differ in every filler row, and all three have empty common intersection in the core. Thus no entry is pinned. Section 1 proves pairwise intersection for *all* transversals, not only the witnesses.

This proves the theorem for n>=34 (including the t=0 class starting at 40).

### 4. Small orders and conclusion

For n=28,32, the source's X_n construction (equation (11), Lemma 9) suffices. For a self-contained exact check, [check_small_agent18.py](../sims/check_small_agent18.py) encodes that credited construction and three newly generated exact witnesses for each order; the checker verifies the Latin property, extrema (-n/2+3,n/2+1), the three unique +1 special maxima, and empty common intersection. The same displacement argument gives at least two special cells in every transversal.

For n=30 see the independent [explicit three-step construction](order-30-agent18.md) and its [exact certificate](../sims/check_order30_agent18.py). Together these exhaust every even n>=28. This is an affirmative complete candidate answer to the original Conjecture 3, not merely a finite bound. No claim is made for odd orders or Question 1.

## Reproducibility and novelty

All three checkers use only Python integer arithmetic and set equality. The uniform checker passed 119 orders including full row/column checks at 103 small orders and exact witness checks at 16 large orders (including above 10000 and up to 80006). The argument is uniform, with only four fixed-size finite certificates; the sampled-order tests are supplementary, not the proof. Numerical MILP was used to discover the finite witnesses, not as evidence of their correctness. The original paper's construction and finite-range proof are credited; the unbounded core/filler completion and order-30 resolution are new relative to the located July 2026 source and September 2026 open-problem listing. Independent mathematical reviews and wider priority adjudication are required before promotion/counting.
