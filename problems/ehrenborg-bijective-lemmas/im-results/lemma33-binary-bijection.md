# Candidate binary-word bijection for EKS Lemma 3.3

**Target:** Ehrenborg–Kitaev–Steingrímsson, *Number of cycles in the graph of 312-avoiding permutations*, JCTA 129 (2015), §3, Lemma 3.3; requested in §8, Question 8.5.

The lemma states
\[
\sum_{P\in\operatorname{CComp}(d)}
  \prod_{a\in P}\bigl(C_{a-1}+\mathbf 1_{a=1}\bigr)
=\binom{2d}{d},
\]
where a cyclic composition partitions the labelled d-cycle into consecutive path blocks, and C_n is Catalan.

## Encoding

For each block of size a, choose one of:
- a rooted plane tree with a vertices (C_(a-1) choices), encoded by its primitive Dyck word \(1P0\) of semilength a, where P is a Dyck word of semilength a-1;
- when a=1, the extra singleton decoration, encoded by the two-bit word \(01\).

A cyclic composition with these decorations partitions the d-cycle into blocks. Replace each block of size a by its binary code of length 2a and place its consecutive bit-pairs on the a vertices of that block. Read the resulting 2d-bit cyclic word from the labelled vertex 1.

Every block code has equally many 1s and 0s, so the resulting word has length 2d and exactly d ones.

## Unique inverse

Let w be any binary word of length 2d with d ones. Define its height walk by H_0=0 and H_j-H_(j-1)=+1 for a 1-bit and -1 for a 0-bit. Since w is balanced, H_(2d)=0; extend H periodically. Because each step changes parity, H_j has parity j. Thus all global minima occur at indices of one parity.

**Case 1: a global minimum m occurs at even indices.**

Cut the d-cycle at every pair boundary 2i with H_(2i)=m. Between consecutive cuts, the substring starts with 1 (a 0 would immediately go below m), ends with 0, and stays strictly above m internally: an internal even return to m would be another cut, and an odd index cannot have height m by parity. Hence each block is a primitive Dyck word \(1P0\), uniquely encoding a rooted plane tree. No special singleton blocks occur.

**Case 2: the global minimum m occurs at odd indices.**

Every occurrence of m is the midpoint of a pair \(01\): the step into m is 0 and the next step must be 1, or the walk would go below its global minimum. Cut at every even pair boundary with height m+1. These cuts exist immediately before and after each such \(01\) pair.

Between consecutive cuts, if the first pair is \(01\), the block is exactly the special singleton. Otherwise its first bit is 1. It cannot hit m at an internal odd position, since that would be another global-minimum \(01\) pair and its start would be a cut; it cannot hit m+1 at an internal even position, since that too would be a cut. Thus the block is a primitive Dyck word \(1P0\), uniquely encoding a rooted plane tree.

In either case, the cut set and all block codes are uniquely determined by w. The two constructions are inverse. Therefore the decorated cyclic compositions are in bijection with binary words of length 2d and weight d, proving the identity.

## Relation to Lemma 3.4

The objects with no special \(01\) singleton are exactly the case in which the global minimum occurs at even indices. The fixed-k count is the number of cyclically ordered plane forests with k components and a distinguished vertex. The independent cycle-lemma count in [the Lemma 3.4 proof](lemma34-cyclic-forest.md) gives \(\binom{2d-k-1}{d-1}\).

## Reproducibility and status

[sims/lemma33_bijection_regression25.py](../sims/lemma33_bijection_regression25.py) exhaustively checks the encoder and the unique inverse for every balanced binary word through d=8; the image has exactly \(\binom{2d}{d}\) words with no collisions.

This is a candidate complete bijective proof of Lemma 3.3, together with the cycle-lemma proof of Lemma 3.4. It has not yet received independent review, and current literature/priority status for Question 8.5 is not established. Do not promote it to an internally verified solution until independent reviewers check the cyclic-composition convention, the global-minimum decoder, and the cycle-lemma argument.
