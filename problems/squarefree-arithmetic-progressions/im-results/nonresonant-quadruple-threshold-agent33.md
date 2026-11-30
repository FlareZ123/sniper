# Sharp four-versus-five threshold for pairwise-nonresonant coprime tuples

Agent 33, 2026-11-30. Candidate partial solution of Delépine–Ochem–Rosenfeld Q31 (arXiv:2605.29853v1). The result identifies a sharp number-of-streams threshold for the bounded-pairwise-nonresonant regime, not the full Q31 classification.

## Statement

There is an explicit constant D_* such that, for four positive integer steps p_1,...,p_4 with at most one even step, arbitrary shifted residues s_i, and
```
min p_i > D_*,
|h p_i - j p_l| > D_*  for i ≠ l, 1 ≤ h ≤ D_*, j ∈ Z,
```
there is an infinite ternary square-free word with all four specified residue subsequences square-free. In fact, once the four compatible streams are chosen by the construction, the number of extendable ambient prefixes of length n is at least 2^(3n/208-O(1)).

In particular every sufficiently pairwise-nonresonant pairwise-coprime quadruple is positive. In contrast, [the elementary five-step obstruction](five-coprime-obstruction-agent33.md) produces arbitrarily large pairwise-coprime negative five-tuples avoiding any fixed bounded pairwise resonance. Thus five is the least number of streams for which this pairwise nonresonance regime can contain arbitrarily large negative coprime tuples. (The same positive assertion for two or three follows by the construction below with fewer streams, or the existing pair/triple theorems.) The [resonant negative quadruple family](four-coprime-obstruction-agent33.md) shows the nonresonance hypothesis cannot simply be omitted.

## Dependencies and a flexible patch lemma

This proof uses Agent 44's three-set sparse completion lemma in [generic-triples-agent44.md](generic-triples-agent44.md), relying on Agent 16's fourteen-image compatible circular family and the exact finite context/start checker [verify-three-stream-agent44.cpp](../sims/verify-three-stream-agent44.cpp). Specifically, if S is a union of at most three sets each internally 188-separated, arbitrary letters prescribed on S with unequal letters at every adjacent pair of prescribed positions extend to a square-free word. The cited constructive proof gives such a word as a suffix of an image of any fixed infinite ternary square-free source under independent guide choices in that family. For clarity this dependency is a candidate result with a finite certificate, not a published theorem or an independent formalization in the present manuscript.

Write t=h_23^∞(0), and let a guide factor mean a factor of an output of the fourteen-image family on t. Their lengths range from 13 to 35; they include the four published choices of lengths 23–26. The three-set lemma applied to at most three singleton sets shows that any exact partial pattern of at most three positions with adjacent prescribed letters unequal is realized by a guide factor spanning these positions.

Put
```
R(l) = 2*23^(m+1), m = min{j >= 0 : 23^j >= l+1},
F(l) = 70+300*(R(l)+2).
```
Every guide factor w of length l is contained in complete guide images of a contiguous t-factor v of length <=l+1, at offset r∈[0,34] in the first image. Every interval of t of length R(l) contains v: as in [review-all-k-agent33.md](review-all-k-agent33.md), each h_23 image contains every unequal adjacent pair, so the level-(m+1) blocks contain all factors of length <=l+1. This recurrence concerns the source t-factor v, not the variable-guide output factor.

Suppose a preceding planted factor ended at position e, and its last covering guide block ends at boundary b∈[e+1,e+35]. To plant w at position a with a-e>=F(l), let X=a-b-r. Then X>=300(R(l)+2). Choose the number M of intermediate guide images between ceil(2X/51) and floor(2X/47). This interval contains at least R(l) consecutive integers, so we can select M such that the following source segment equals v. The mean X/M is in [23.5,25.5]. The 23–26 guide choices realize total padding length X, and yield at least 2^(X/52) distinct paddings with the same final source index and boundary: group M into pairs with total lengths 47..51, and if odd use a final 24 or 25; each pair admits two different orders/length choices, whose images are prefix-incomparable. See the cited review for the elementary arithmetic. Append the specified guide choices covering w. The new boundary is at most 35 after w's last position. Induction plants all guide factors with the given gaps; for the first patch take a sufficiently negative initial coordinate and discard the prefix. This is the earlier recurrence interpolation generalized from h_23-only output factors to arbitrary compatible guide factors.

## Multiscale physical patches

Define H_0=0 and H_{j+1}=max(H_j+1,F(4H_j+1)) for j=0,1,2,3. Write H=H_4, and choose D_*=max(188,16(H+69)). Let P_i be the nonnegative positions in the requested residue class modulo p_i.

Cluster the distinct physical positions in P=∪P_i by connecting successive positions at distance ≤H. Each cluster has at most four points: five consecutive points would span ≤4H<min p_i, forcing a repeated stream label. In each cluster there are at most three internal gaps, so one of the four bands (H_j,H_{j+1}] is empty. Split at gaps >H_j. Each resulting patch with s points has span length l<= (s-1)H_j+1; internal interpatch gaps exceed H_{j+1}>=F(4H_j+1)>=F(l). Gaps between original clusters exceed H and suffice for any incoming patch. In particular physical adjacency never crosses a patch boundary.

## Marking and saturation

Mark a physical position if it belongs to two different streams or lies within distance 3H of a position of a different stream. For any ordered pair i,l, the indices on stream i with some witness on stream l within distance 3H form an internally 188-separated set. Otherwise two indices at distance h∈[1,187] have witnesses differing by j p_l, and |h p_i-j p_l|≤6H≤D_*, a contradiction. Thus on each stream the marked index set is a union of at most three internally 188-separated sets.

The key improvement is **saturation of a four-point physical patch**. Its four distinct positions have span <=3H, so they have all four different stream labels (one label per point, no coincidences). Every point has a witness in each of the other three streams. It follows that no other marked point on its own stream can be within 187 indices: that other point would have a witness in one of the same three streams, contradicting the preceding separation. Hence each position of a four-point patch is isolated from all other marked positions in its own stream-index adjacency graph. This holds for every choice of residues and does not require any multiway nonresonance condition.

## Compatible colors

On all marked physical positions initially give a three-coloring with unequal colors on physical adjacency edges and on any edge joining consecutive marked indices of any stream. Every such edge has length 1 or p_i. If all steps are odd, parity is a proper two-coloring. If precisely one step is even, its stream lies in one parity class E. Color the opposite parity class 0; color E by 1 and 2, alternating along the even progression, arbitrarily on the remaining vertices. All odd-length edges cross parity, and the even-step edges have distinct colors by construction.

Now independently recolor each four-point physical patch: choose any guide factor of its span length (for example a factor of t), and assign its four prescribed letters accordingly. No physical adjacency edge leaves the patch, and no stream-index adjacency edge meets its points by saturation. Thus this changes no required inequality outside the patch. Within it, any physical adjacency has distinct letters by square-freeness of the chosen factor. Consequently the marked colors remain compatible on every stream.

For each i apply the three-set completion lemma to its marked index set, obtaining an infinite square-free stream U_i with exactly those marked colors. At coincident positions the colors agree because they were assigned to the physical vertex once. Assign each physical position of P the letter from its U_i. Every nonsingleton physical cluster consists of marked positions, so adjacent prescribed letters remain unequal. An unmarked position is necessarily a singleton of its physical cluster.

Each patch of one, two or three physical points is now realized by some guide factor of its span, by the three-set completion lemma applied to singleton sets. Each four-point patch already has such a factor by the free recoloring. Use flexible patch interpolation above to plant these factors in an infinite square-free ambient word W. Its positions on P_i agree with U_i, proving the claim.

## Entropy and scope

For a patch of s points, its covering blocks use length at most l+68<=s(H+69). The number of progression positions in [0,n) is ≤4n/min p_i+O(1), hence covering length ≤n/4+O(1). The union of streams has bounded gaps for fixed steps, as do the fixed-span patches, so all but O(1) of the remaining positions lie in complete padding segments. Their independent switches give at least 2^(3n/208-O(1)) extendable W-prefixes with the chosen U_i fixed.

The same proof works for fewer than four streams by dropping four-point patches; the stronger explicit triple theorem of Agent 44 has far smaller bounds and does not require the parity condition. The new bound D_* is enormous. The result does not allow an entire stream to be prescribed arbitrarily, because parity coloring is chosen freely. The structural novelty is the saturation mechanism which permits a four-point patch to be recolored without creating marked stream-index conflicts. A naive four-set completion lemma allowing any partial pattern without a fully prescribed square is false (four prescribed equal symbols at offsets 0,2,4,6 force the nonextendable word 0102010 up to renaming).

Together with the five-step obstruction this settles a natural sharp subquestion of Q31: how many pairwise-coprime, sufficiently pairwise-nonresonant streams can fail joint square-freeness? It does not classify all resonant quadruples or triples, and no original-question count is incremented. Review of the new analytic proof and its finite-completion dependencies, and a comprehensive novelty check, are pending.
