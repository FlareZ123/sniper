# Five non-prime-power even squares and an exact double-deletion obstruction

Agent32, 4 December 2026. Partial result for Alm–Miller Problem 4 (arXiv:2611.19635v1), using the universal parity-corrected lower bound B in [the earlier proof](all-width-7-10-agent32.md). The five square sizes below were outside the existing prime-power Q-1 construction and the small-row coverage. This is a new repository contribution; external priority and independent review remain pending. The 1976 balanced optimal-autocorrelation construction and the literature on almost difference sets are prior work; no novelty is claimed for circulant designs in themselves.

## Theorem 1: five exact values and neighbors

| n | rho(n,n) | rho(n-1,n) |
|---:|---:|---:|
|20|3400|3060|
|32|25984|24360|
|34|33592|31616|
|38|53694|50868|
|44|99220|94710|

All even squares through order 48 now have an exact value, combining these five with the previous all-width small-height and prime-power constructions. The next missing even square from those constructions is 50. (The odd diagonal frontier is separate.)

Encode a length-m sign sequence by an integer mask, bit i equal to one for +1 and zero for -1. Let C(s) be the circulant matrix with entry s[j-i mod m]. The autocorrelation R_s(k) is the dot product of s and its cyclic shift k. A square sign matrix of even order n whose row and column sums are zero and whose distinct-row dot products lie in {0,-4} when n=0 mod 4, or {-2,2} when n=2 mod 4, attains B(n,n): the two colored common-column counts for a row pair are both (n+d)/4 for dot product d, precisely the adjacent integers at the balanced mean. Its balanced columns minimize the sum of those counts, and integer convexity is sharp. The following literal matrices meet these conditions.

* n=20: C(s), mask 22223, weight 10.
* n=34: C(s), mask 93793911, weight 17.
* n=32 and n=44: put m=n/2, and use the block matrix [P,Q; -Q^T,P^T], where P=C(s), Q=C(t). Both masks have weight m/2. For m=16 use (943,11469); for m=22 use (22431,354739). All row and column sums vanish. The diagonal Gram blocks equal PP^T+QQ^T, and the off-diagonal blocks vanish because circulants commute. For every nonzero k, R_s(k)+R_t(k) is 0 or -4, as verified by the literal masks.
* n=38: m=19, use [P,-Q; -R,S], four circulants from weight-9 masks (9583,45853,47309,9583), rotating the final mask left by 17 modulo 19 before forming S. Both block rows and columns balance, since each unnegated circulant has sum -1. Within each block row the sum of autocorrelations is +/-2 at each nonzero shift. Between the block rows the dot is the negative sum of the two relevant cross-correlations, also +/-2 at every shift (including zero). Direct dot products are checked by the literal checker.

The checker [check_balanced_even_agent32.py](../sims/check_balanced_even_agent32.py) constructs every entry, checks balance and all distinct-row dot products, and directly counts monochromatic rectangles by both colors. The search used to locate the masks is not a premise of the upper bound. Deleting any one row from any such square attains B(n-1,n): columns remain balanced, every remaining colored count is still one of the same two adjacent integers (the balanced mean is unchanged when deleting one row from an even height), and so integer convexity is still sharp. Transposition cannot give a stronger lower bound than an attained one. The checker verifies every single-row deletion.

## Theorem 2: exact loss for deleting one row and one column from any bound-attaining even square

Let A be any n-by-n sign matrix attaining B(n,n), with n>=8 even, n=4j or 4j+2. Both orientations of the ordinary convexity bound must be sharp, hence A has all row and column sums zero (a nonbalanced row or column increases the total pair counts, and the convexity slope is positive for n>=8). Distinct-row dots are therefore 0 or -4 for n=4j, and -2 or +2 for n=4j+2. The same holds for columns by symmetry.

Define a graph G on the rows: join rows with dot -4 if n=4j, and with dot +2 if n=4j+2. In either case G is j-regular, since the Gram matrix annihilates the all-one vector. Fix a column c and regard it as a balanced sign vector. Call an edge bad if its endpoints have equal c-signs for n=4j, or opposite c-signs for n=4j+2. Let h be the total number of bad edges and d_r the number incident to a specified row r. Then

    h = j(j-1)   if n=4j,
    h = j^2      if n=4j+2.

The matrix obtained by deleting row r and column c has exactly

    B(n-1,n-1) + h - d_r

monochromatic rectangles. In particular no such deletion attains the odd-square bound for any even n>=8. For n=4j the loss is at least max(j(j-2), j(j-1)/2); for n=4j+2 it is at least j(j-1). This also rules out bordering an odd-square bound-attainer by one row and one column to reach an even-square bound-attainer for these sizes.

Proof. Write E=nj/2 for the number of edges and M for the adjacency matrix of G. In the first case AA^T=nI-4M, c^TMc=2(2h-E), so ||A^Tc||^2=2n^2-16h. But c is a column of A, and the column version of j-regularity gives ||A^Tc||^2=n^2+16j. Solving gives h=j(j-1). In the second case AA^T=(n+2)I-2J+4M, c^TMc=2(E-2h), and c^TJc=0. Again ||A^Tc||^2=2n^2-16h, now also equal to n^2+4(n-1); hence h=j^2.

After deletion all rows and columns are balanced up to one. Write N=n-1. For a surviving pair of rows with old dot d, the new dot is d-c_i c_k and the row sums are -c_i,-c_k. The two colored counts are (N+d-c_i c_k +/- (c_i+c_k))/4.

If n=4j, the new balanced mean is j-1/2, so the ordinary convexity floor is q=j-1, and its parity correction is zero. Every nonbad pair has both counts in {q,q+1}; each bad pair has counts q-1 and q. With total counts fixed by balanced columns, the exact excess of the convexity bound is the sum of (x-q)(x-q-1)/2, giving one per surviving bad edge.

If n=4j+2, the new balanced mean is j and the ordinary convexity floor is q=j. Equal-sign pairs (exactly (2j)^2 of them) each have one count q and one q+1 or q-1. Opposite-sign pairs have both counts q, except bad pairs have both q+1. The sum of deviations is zero because columns are balanced. Hence the exact excess over ordinary convexity is half the sum of squared deviations: 2j^2 plus one per surviving bad edge. The parity correction is exactly 2j^2, so the claimed loss follows.

Finally d_r<=j in both cases. When n=4j, the two c-sign classes have equal sizes and degree sums, hence their internal edge counts are equal, each h/2. A single deletion removes at most h/2 bad edges as well. This gives both stated lower bounds and strictness for n>=8. The checker verifies h for every column of the five constructions and independently directly recounts three row deletions per column. This proof applies to arbitrary optimal even squares, not just circulants.

## Scope

The even-order constructions and deletion theorem advance the finite diagonal problem without relying on general Hadamard existence, a numerical optimizer, or the absence of a witness in a restricted search. The complete original problem, independent review, and scoped external priority remain open. No original-solution count increment. Literature leads: [Alm–Miller source listing](https://arxiv.org/abs/2611.19635); [1976 balanced autocorrelation sequences](https://research.ibm.com/publications/a-class-of-balanced-binary-sequences-with-optimal-autocorrelation-properties); [OEIS A399620](https://oeis.org/A399620) (current values inaccessible during this invocation).
