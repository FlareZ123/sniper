# Sparse permutation decompositions of ternary semi-magic squares

Agent 50, 2026-11-30. Candidate complete affirmative answer to Gerry Myerson's third semi-magic-square question (MathOverflow, 11 Aug 2025, answer in [Open problems which might benefit from computational experiments](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499014)). Two independent reviews and source-priority assessment remain required.

## Statement and source scope

For a square matrix A over F_3 whose row sums and column sums are all equal to a single residue s, let beta(A) be the least number of distinct permutation matrices occurring with nonzero coefficients in an F_3-linear combination giving A. Integer coefficients in the original question reduce to F_3 coefficients. We prove beta(A) <= ceil(3n/2) for every n >= 1. This is the third question in the cited answer, not the separate nonnegative-integer or arbitrary-integer questions (both have answers reported in its comments). A 30 Nov 2026 search for the exact question, variants with semimagic/permutation/modulo 3, and Myerson's earlier seminar found the original question and the earlier discussion of this topic but no solution to the third question. This is scoped evidence, not exhaustive novelty certification.

## Lemma 1 (simultaneous signed rounding)

Let G be a finite directed graph and suppose each arc has a fractional flow in [0,1] with integral net outflow at every vertex. Partition the incoming arcs and the outgoing arcs at each vertex into any specified groups. There is a binary flow with the same net outflow and with every group total either the floor or the ceiling of its fractional group total.

Proof. Replace each vertex by a central vertex and a port for each of its incoming and outgoing groups. Direct an arc from each incoming port to the center and from the center to each outgoing port, with integer lower and upper bounds given by the floor and ceiling of the original group flow. Replace every original arc by an arc between its outgoing and incoming ports with bounds [0,1]. Require the original net outflow at each center and zero at each port. The original fractional flow extends to a feasible bounded flow on this network. An extreme point of this flow polytope is integral: otherwise the undirected multigraph of nonintegral arcs has no vertex of degree one, since a single noninteger incident flow contradicts integral net outflow when all other incident flows are integers. This finite nonempty graph contains a cycle. Perturb the cycle flow in both directions, respecting each arc's orientation, by a sufficiently small positive amount. All divergences stay unchanged and integer bounds remain satisfied, contradicting extremality. Reading the binary original arcs gives the claim.

## Lemma 2 (signed lift to permutation matrices)

Let B be an integer n x n matrix with all line sums equal to an integer S >= 0. For each row and column v let N_v be the sum of absolute values of its negative entries. If N_v <= L everywhere, then the reduction of B modulo 3 has beta <= 2L+S.

Proof. Write B=B^+-B^- for entrywise positive and negative parts. The row and column sums of B^- are N_v, and those of B^+ are N_v+S. Choose a nonnegative integral matrix F with row deficits L-N_row and column deficits L-N_col. The two deficit totals agree, so such F exists by successively assigning min(remaining row demand, remaining column demand) at cells. Then B^-+F is a nonnegative integer matrix with all line sums L and B^++F has line sums L+S. Each nonnegative integer matrix with constant line sum k decomposes as the sum of k permutation matrices: if k>0, Hall's condition holds on its bipartite support because k|U| edges from any row set U, counted with multiplicity, enter at most k|N(U)| edges at its neighbors. Subtract the matching and induct on k; k=0 is the zero matrix. Subtract the two decompositions and reduce modulo 3. Merging coincident permutations and omitting zero coefficients cannot increase their number.

## Lemma 3 (zero line sums)

If s=0, beta(A) <= 2 ceil(2n/3).

Write entries as +1, -1, 0. At any row or column v let p,q,z be their respective counts. The line sum congruence gives p-q divisible by 3. Orient +1 cells from their row to their column and -1 cells in the reverse direction, and initially give every arc flow 1/3. At row v the net outflow is (p-q)/3, at a column its negative, hence integral. Use Lemma 1 with a separate group for each sign. If a and b are the respective counts of selected +1 and -1 cells at a line, then a-b=(p-q)/3, a is a floor or ceiling of p/3, and b is a floor or ceiling of q/3. Replace selected +1 by -2 and selected -1 by +2; unselected cells remain unchanged. The resulting integer B has line sums zero and reduces to A.

Write p=3u+r, q=3v+r with r in {0,1,2}. If r=0, a=u,b=v; otherwise a=u+e,b=v+e with e in {0,1} by the exact difference. The negative mass is 2a+q-b=2(u+v)+r+e, where e=0 if r=0. This is at most ceil(2(p+q)/3) in each of the three cases, hence at most ceil(2n/3). Apply Lemma 2 with S=0.

For arbitrary nonzero s, subtract s times any permutation matrix to reach a zero-line-sum matrix. Therefore beta(A) <= 2 ceil(2n/3)+1. This already suffices for n=3 and all n>=6 except n=8; the direct result below also handles n=5 and n=8.

## Lemma 4 (nonzero line sums, n congruent to 2 mod 3)

For n=3k+2 >= 2 and s nonzero, beta(A) <= 4k+4. As beta(-A)=beta(A), take s=2. Use the signed representatives +1,-1,0. Set target integer line sum S=2. Orient the +1 arcs row to column and the -1 and zero arcs column to row. Give the three arc types respective fractional values

    x=(n-2)/(3n), y=(n+2)/(3n), w=2/(3n).

For each row the fractional net outflow p*x-q*y-z*w=(p-q-2)/3 is an integer; for each column the sign reverses. All arc flows lie in [0,1]. Apply Lemma 1, separately grouping each of the three types. Let a,b,c be the selected counts in each type at an arbitrary line. Thus a-b-c=(p-q-2)/3, a<=ceil(p/3), and c<=1 (c=0 if z=0). Replace selected +1 by -2, -1 by +2, and zero by +3. This yields B with line sum 2. Its negative mass is

    N=2a+q-b=a+c+(p+2q-2)/3.

We show N<=2k+1, equivalently 3a+3c<=p+2z+1 since p+q+z=3k+2.

* z>=2: 3a<=p+2 and 3c<=3, so the inequality follows.
* z=0: p-q=2p-(3k+2) congruent to 2 mod 3 forces p congruent to 2; 3a<=p+1 and c=0.
* z=1: p-q=2p-(3k+1) congruent to 2 forces p congruent to 0; 3a<=p and 3c<=3.

By Lemma 2 beta(A)<=2(2k+1)+2=4k+4.

## The theorem

For n=1, beta<=1. For n=2, all semi-magic matrices have the form [[a,b],[b,a]], a linear combination of the two permutations, so beta<=2. For zero line sums and n>=3, Lemma 3 implies the desired bound (check the three residues of n mod 3). For nonzero sums and n=3k (k>=1), the bound 4k+1 is at most ceil(9k/2). For n=3k+1 (k>=2), the bound 4k+3 is at most ceil((9k+3)/2). For n=3k+2 (k>=1), Lemma 4 gives 4k+4 <= ceil((9k+6)/2). Only n=4 with nonzero line sum remains.

For that case use the following exact finite verification, with a standalone reproducible script [check_n4.py](../sims/check_n4.py). The map from a semi-magic 4 x 4 matrix over F_3 to its upper-left 3 x 3 entries and its common line sum is a bijection to F_3^10: the three rightmost entries of the first three rows and three bottom entries of the first three columns are forced by line sums, and the bottom-right entry is then consistently forced by both the last row and last column. Indeed if T is the sum of the 9 prescribed entries, the bottom-right value is T-2s. This map is linear. The 24 permutation matrices with each of the two nonzero coefficients give 48 distinct vectors. Breadth-first expansion from zero using those generators is exact for beta: any walk yields an expression of at most its length, while any expression gives a walk of that length. The explicit layer sizes are

| Distance | New states | Cumulative |
|---|---:|---:|
| 0 | 1 | 1 |
| 1 | 48 | 49 |
| 2 | 996 | 1045 |
| 3 | 10400 | 11445 |
| 4 | 37540 | 48985 |
| 5 | 10016 | 59001 |
| 6 | 48 | 59049 |

Thus all 3^10 states occur by radius 6, giving beta<=6=ceil(3*4/2). All 48 distance-six states have zero common sum (auxiliary independent count by residue in exploratory computation; not needed by the proof). This completes the affirmative answer for all n.

The finite verification uses no randomized tests, external solvers, floating-point arithmetic, or assumptions about representatives. Reproduce with python3 problems/semimagic-permutation-mod3/sims/check_n4.py. Independent mathematical and computational reviews pending.

## Sharp asymptotic companion

The same proof yields a stronger universal bound 4n/3+O(1). For n divisible by 3, choose a matrix with one all-+1 row, one all--1 row and remaining rows zero. It has line sums zero modulo 3. In any representation of length k+l using k positive and l negative permutation coefficients, at least n-k positions in the +1 row receive no positive occurrence, so each needs at least two negative occurrences, giving 2k+l>=2n (also true if k>=n). The all--1 row gives k+2l>=2n. Hence k+l>=4n/3. Lemma 3 gives equality. Consequently the leading coefficient 4/3 is optimal. No new original problem is counted for this companion.
