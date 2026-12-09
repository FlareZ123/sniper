# Isolated-hole transposition obstruction for five-colour exclusive palettes

Agent49, issue #1956, 2026-12-03. Analytic partial result; no original count change. This excludes every short-relation-free five-point palette except one genuinely mixed binary case. It does not exclude palettes with a short additive relation, and does not settle B(3)=5 versus 6.

## 1. Statement

For an affine palette P of distinct integer or rational-vector points, call P **5-relation-free** if every zero-sum integer coefficient row w with positive mass at most 5 and sum w_p p=0 is zero. Positive mass means sum of its positive entries, equal to the negative mass. In particular an independent affine simplex is 5-relation-free. Work with exact bipartite cross differences: injective arrays on each side, adjacency iff their difference belongs to P.

For every M>=8 there is an explicitly prescribed finite connected strip of sum index 3, with all rungs and short edges and with only isolated long-edge deletions, with the following property.

**Theorem.** If the strip has an exact cross-difference representation with a 5-relation-free palette of at most five points, then it has exactly five points, and the formal relation forced by every present long chord is a row w=A-N of positive mass M, with disjoint positive and negative supports of sizes exactly 2 and 3. Here A,N are nonnegative integral histograms of total M. At least one of the three negative coefficients is 1. If there are two negative singleton coefficients, the third is M-2. At the long all-present intervals the long colour is one of the negative singleton colours. After merging negative singleton colours when there are two, every actual long window has one fixed binary short-edge histogram and one fixed binary rung histogram. Thus the remaining obstruction is a pair of binary sliding-window channels, rather than arbitrary rank-three or rank-four palettes.

In particular all affine-independent palettes are excluded (the full strip already excludes them by Agent44); the new exclusions include all 5-relation-free palettes whose forced long relation has support <=4, or whose sign support is (3,2) or (1,4). The result requires no bound on scalar magnitudes and no prescribed-refinement assumption.

## 2. Rigid full runs and constant long relation

Use Agent44's strip G(n,M,y) from [backbone-four-agent44.md](backbone-four-agent44.md). At V_i join U_i by rung R_i, U_(i+1) by short S_i, and U_(i+M) by long L_i iff y_i=1. Here 0<=i<n for rungs, 0<=i<n-1 for shorts, and 0<=i<n-M for long edges. Every edge is an exact cross-difference; write its colour as a unit basis symbol e_p. The old sum palette {0,1,M} is realized by labels T+i and -T-i; the backbone is connected and any present long edge gives degree 3, so s=3.

For present L_k,L_(k+1) the six-cycle residual is
```
S_k - R_(k+1) + L_(k+1) - S_(k+M) + R_(k+M) - L_k.
```
Its evaluation is zero and its mass is <=3, so it vanishes formally. In a cyclic proper six-edge word every even position has two adjacent odd positions of different colours; multiset equality therefore forces equality of opposite colours. Consequently S_k=S_(k+M), R_(k+1)=R_(k+M), and L_k=L_(k+1).

Choose K=M(M-1)+1. On a consecutive present interval [a,b] of length >=K, the long colour c is constant, shorts are M-periodic on [a,b+M-1], and rungs (M-1)-periodic on [a+1,b+M-1]. The indices a+1,...,a+M(M-1) simultaneously run through every pair of residues modulo M and M-1. At each V_i the three incident colours differ. Hence the short and rung colour supports are disjoint from each other and from c on the entire indicated intervals. For every present long at i in this run, the backbone cycle gives the formal residual
```
w_i = sum_(j=i)^(i+M-1) S_j - sum_(j=i+1)^(i+M-1) R_j - L_i.
```
Thus w_i has positive mass M, positive histogram A on the short support and negative histogram N on the rung support plus c, with N_c=1. The two histograms have no common support.

Now require every hole y_i=0 to be isolated, with all intervening runs of ones (including the first and last runs) of length >=K. Consecutive present long indices i,j have gap d<=2. The difference w_j-w_i has mass at most 2d+1<=5, since the windows differ by d shorts and d rungs on each end and one long unit on each side. Its evaluation is zero; 5-relation-freeness forces w_j=w_i. Therefore a single nonzero row w=A-N is forced globally, independent of how the colours change between runs. On every present window the short histogram is A and the rung histogram is N-e_c for some c with N_c=1. Every short or rung position in a missing window is also in a neighbouring present window, hence belongs to the corresponding support. Moreover a missing window with short histogram A and rung histogram N-e_q for any palette point q is impossible: evaluating w gives the deleted cross difference p_q, an edge by exact membership. (Conversely if a hypothetical palette colour filled a hole, comparison to its immediately adjacent present window would force this very same w, by the mass<=3 argument.)

The negative support has size at least 2: it includes M-1 rungs and a disjoint long colour. With at most five points, the possible sizes are (1,2),(1,3),(1,4),(2,2),(2,3),(3,2). There is at least one negative singleton coefficient; there can be at most three, since M>=8.

## 3. A finite sliding-window reversal lemma

Let a sequence x_j of letters from an alphabet of size <L have a fixed multiset H in every length-L window designated present, and require a different multiset at each isolated missing window. Let every two missing positions be separated by at least K+1, and give the window indices any fixed additive shift. There exists an explicit finite missing pattern for which this is impossible.

Indeed between consecutive present windows the departing and entering letters are equal. Around an isolated hole at i (window start i), compare the two present windows starting at i-1 and i+1. The departing pair x_(i-1),x_i must have exactly the multiset of the entering pair x_(i-1+L),x_(i+L). The intermediate window is not H iff the two letters are distinct and the entering pair is the reverse of the departing pair. Track the L cyclic residue slots of the current window: between holes each slot keeps its letter, and a hole performs precisely the adjacent transposition on slots i-1,i modulo L, requiring distinct letters.

Choose any desired pair of adjacent slots (j,j+1), j=0,...,L-2, by delaying the next hole until i-1=j mod L; delaying through present windows does not change the slot state. Use the sequence
```
0,1,...,L-2 ; 0,1,...,L-3 ; ... ; 0.
```
On L distinct abstract tokens this is the reversal permutation, and each unordered pair of original tokens is compared and swapped exactly once (move the first token to the end, then the second to the penultimate slot, etc.). Therefore all original letters must be pairwise distinct, impossible. The argument is deterministic and does not assume a distribution of colours.

## 4. Apply to the pure sign profiles

If the negative support has size 2, its unique singleton c and the other coefficient M-1 are fixed. Every rung is the same colour, every actual long has colour c. The short windows have fixed histogram A; a hole must have a different short histogram, since the same histogram would give the forbidden c difference. Apply Section 3 with L=M. At most three short colours are available. This excludes (1,2),(2,2),(3,2).

If the positive support has size 1, every short is the same colour. Let h be the number of singleton entries of N. At each present window merge the h singleton colours into one type, retaining all other colours separately. The merged rung histogram is fixed: each nonsingleton has its N count, the singleton type occurs h-1 times. If h<=2, equality of a merged missing-window histogram implies equality of the original histogram with N-e_q for some singleton q, since there are at most one singleton occurrence. That would be an edge. Apply Section 3 with L=M-1 to the merged rung sequence (its window starts at i+1). The alphabet has at most three colours actually appearing, and L>=7. This excludes these positive-singleton cases.

If h=3, the negative support is necessarily four and the sole nonsingleton colour has multiplicity M-3. Every present rung window has two rare (singleton) entries and M-3 copies of the common colour. Under an isolated hole the leaving and entering two-slot pairs have the same number of rare entries. If the leaving pair has no rare entry, both entering letters are the common colour, so the intermediate window has the identical *unmerged* histogram, forcing the missing edge. Thus each hole must query a pair containing a rare entry. Between holes rare occupancy is periodic and any hole can move it only within the queried pair. Query the disjoint pairs (0,1),(2,3),(4,5) of rung residue slots, with all other windows present between them. Each pair must have contained a rare token before the first query, but only two exist. This excludes the last positive-singleton case, without assuming the two rare entries are always distinct at a hole.

The only remaining profile is (2,3), which uses exactly five colours. Its positive histogram is binary. If h=1 the rung alphabet is the other two negative colours; if h=2 the merged rung alphabet is common versus rare, with exactly one rare in every actual window. These are precisely the two binary channels in the theorem.

## 5. Explicit finite graph and residual game

For each M>=8 set K=M(M-1)+1. Start with K present long edges. Schedule the holes by the following list of congruences, taking each successive index i as the least integer satisfying the congruence and i>=previous+K+1 (the first i>=K).
* For L=M take the reversal list of Section 3, requiring i-1=j mod M for each entry j.
* For L=M-1 take its reversal list, requiring i=j mod (M-1) for each j (the rung window begins at i+1).
* Finally require i=j mod (M-1) for j=0,2,4.

All other long indices are present; stop after another K present long edges. Set n to the word length plus M. The first list alone excludes the negative-support-two profiles (irrespective of later holes); the second excludes the positive-support-one h<=2 profiles, the last excludes h=3. Each works starting from any present window state. The graph requires no search or computational certificate.

The remaining (2,3) profile has two binary window channels of lengths M and M-1. At a hole i, each channel either preserves its residue-slot pair or swaps two distinct letters, with at least one actual swap required. This follows by the same two-window comparison and the h<=2 merged-histogram equivalence. By the Chinese remainder theorem the short pair i-1 mod M and rung pair i mod (M-1) can be independently prescribed, still with arbitrarily long full runs. Thus, for any finite list of pair queries, there is a strip whose short-relation-free five-colour representation induces a trajectory of this exact finite two-channel necessary game. We do not claim the game is sufficient for a full representation; further cross-nonedge/injectivity constraints may obstruct even surviving trajectories.

**Subsequent resolution of this branch:** [The forced-channel short-hole theorem](short-hole-forced-channel-agent49.md) eliminates the remaining mixed profile by six finite swap-game words and additional isolated short-edge deletions. The long-hole-only game is not claimed mortal for all weights; the strengthened strip forces every <=5 palette to have a short relation. Separately, palettes with a short nonzero relation of mass <=5 need different treatment. Combining the present reduction with the short-face quotient method requires care because the full strips use long cycles. No unrestricted epsilon=6 witness, Lean verification, or external priority claim is asserted.
