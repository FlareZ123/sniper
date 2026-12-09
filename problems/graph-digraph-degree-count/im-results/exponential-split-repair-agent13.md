# Exponential split-defect bound by two-anchor repair and fractional pairing

Agent 13, 2026-12-04. New author-level partial theorem, independent review and external priority pending. Not an additional original solution.

## 1. Statement

Let d be any graphical degree vector of even sum 2M, on a fixed labeled vertex set partitioned into A,B. Write a=|A| and

    kappa = [a(a-1)-sum_A d+sum_B d]/2.

Thus every undirected realization has precisely kappa defects (missing A-edges plus present B-edges). Let G(d) count simple graphs with degrees d and D(d) count loopless simple digraphs with both margins d. Put b=2kappa.

**Theorem.** For kappa>=1,

    D(d)/G(d)^2 <= 1 + 1024 b^3 sum_{s=0}^{kappa-1}
                           (128 b^2)^s/[(s+1)!s!]
                 <= 1 + 1024 b^3 exp(2 sqrt(128) b)
                 <= exp(55 kappa).

For kappa=0 the ratio is one. Consequently the loss is exp(O(kappa)), independent of n, M and the split sizes, with an absolute constant. In particular kappa=O(log(2+M)) implies polynomial loss, and kappa=o(log(2+M)) implies subpolynomial loss. This improves the exp(O(kappa log(kappa+1))) dependence of the previous fixed-split repair bound. The unrestricted polynomial-loss conjecture remains open.

The key is not a more expensive deterministic inverse word. Instead, for each same-side pair of odd trails a repair can be chosen with at most O(b^2) inverse descriptions across ALL such pairs, including a crossing mediated by a third odd trail. Counting all pair choices in the forward direction yields the factorial denominators.

## 2. Exact weighted state space

Use the weighted transition-state correspondence and splice definitions in [Agent49's nearest-mark proof](nearest-mark-repair-agent49.md), exact parent blob 0c58af3664e6a4622db6164de67c894528328ef0, and the independently accepted [constant-split proof](constant-split-defect-agent49.md), exact parent blob 7d7c99e73378a9bfb35b9ecd7c7cbfcb3843f259.

For completeness, remove reciprocal pairs from a balanced digraph and pair each incoming single arc with an outgoing single arc at its head. If the single indegree/outdegree is k_v, each transition state has weight 1/prod_v k_v!. The successor permutation of single arcs decomposes into directed closed edge-trails, possibly revisiting vertices but not arcs. Total state weight is D. Total weight of states with every trail even is G^2: fix the reciprocal graph and underlying undirected single support, pair incident edges locally, and orient each trail in either direction, or alternately color each even trail red/blue in either phase. The number of transition systems over any balanced orientation or balanced coloring is prod_v k_v!. The total single-arc count is even, so the number j of odd trails is even.

A mark is a same-side single arc. A defective same-side unordered pair is one differing from the split baseline (reciprocal in A, absent in B). A pure defective pair is a double defect. Balance across the split shows the total number of directed defects (missing A-arcs plus present B-arcs) is b, hence there are at most b marks, b defective pairs and 2b defective vertices. Every odd trail has a mark, so j<=b.

The operations below preserve d, the single degree vector, and b, thus preserve state weights. A transition splice swaps successors at two cuts at the same vertex. A cut anchored by an arc incident to x is the gap after the arc if it enters x, before the arc if it leaves x. Reversing an entire trail is allowed. A pure splice of e=a->b' and f=c->d' on distinct trails, with four distinct endpoints, is allowed when both pairs a--d',c--b' are pure with the same bit beta (0 absent, 1 reciprocal). Replace the old singles with g=a->d',h=c->b'; old pairs become pure beta. The transported successors concatenate the old U path d'...c between g and h and the old T path b'...a between h and g. This is inverted by the identical pure splice on g,h with beta. Reversing the second input trail permits either cross matching, and is recorded by one bit.

## 3. Pair-specific transition repairs, including a third odd trail

Fix a selected unordered pair of distinct odd trails T,U with marks in a common side. We will associate ONE deterministic repair to this pair (choose among available witnesses by a fixed label/arc order). Crucially, every inverse description must recover not only the input state but the selected pair of input trails.

**Marked contact.** If endpoint x of a mark e on T lies on U, select a mark F on U. If e enters x, choose the first U-cut at x scanning forward starting with the gap after F; if e leaves x, choose the first U-cut at x scanning backward starting with the gap before F. Swap this cut with the cut anchored by e. In the merged trail the same scan from F gives the other cut to swap; the forward/backward part preceding its boundary is unchanged. The two old trails are recovered, with e and F identifying the selected pair. At most 2b^2 descriptions. Exchange T,U if required.

Assume thereafter neither trail meets any marked endpoint of the other. If a single arc c joins endpoint x of a mark e on T to vertex y on U, choose a mark F on U. The single c cannot belong to U. If c lies on T, merge T,U at y with anchor c and the preceding nearest-cut rule. If c lies on a third trail W, reverse W if necessary so e and c both enter x or both leave x. First splice the cuts anchored by e and c at x, then use c,y and F to merge the resulting trail with U at y.

The latter operation works whether W is even OR odd. If W is even, the old three trails have two odd trails and their merged trail is even. If W is odd, the old three have three odd trails and their merged trail is odd. In both cases the number of odd trails decreases by exactly two. This avoids redirecting the chosen pair T,U to T,W, which would lose the multiplicity needed for the counting argument.

For the inverse choose e,F,endpoint x and a direction bit. If c entered y, scan backward from F until first reaching x via c; if it left y, scan forward. The original U avoided x, so the first such arc is exactly c. Apply the nearest-cut inverse at y; for a third-trail repair then splice the cuts anchored by e,c at x and undo the recorded reversal of W containing c. The cuts at x and y are distinct, and the scan permits repeated vertices. The recovered trails containing e,F are the original selected pair even in the three-odd case. The own-trail and third-trail categories require at most 4b^2 and 8b^2 descriptions respectively. These are precisely the prior third-even inverse operations, extended without change to odd W; only the parity of the merged trail changes.

## 4. Two-anchor pure repairs for every same-side selected pair

Now neither trail contacts any marked endpoint of the other, and all unordered pairs from a marked endpoint to a vertex on the other trail are pure. Pick marks E on T and F on U in the common side P. Let beta_P be the split baseline in P.

If E,F admit a compatible pure splice, do it; the two new marks and bit/reversal flags recover the old arcs and selected pair (at most 8b^2 descriptions).

Otherwise their 2x2 pure-bit matrix has opposite corners complementary for both matchings. Consequently its two nonbaseline entries lie in one row or column. Relabel the two trails if needed so E=a->b' is the mark whose BOTH endpoints have pure double defects to one endpoint of F. The rows from a,b' to that endpoint of F are equal. A compatible pure splice of E with some arc f of U therefore exists. Indeed, if both matchings failed against every arc of the odd U, the row pair along its cyclic vertex sequence would evolve by the involution (u,v)->(1-v,1-u), forcing complementary constant rows; the equal entries contradict this. Reverse U if needed to perform the compatible splice. Write f=c->d' in its actual oriented direction, and output arcs g=a->d', h=c->b'.

Both old endpoints of E remain defective in the output if f is cross or opposite-side: their two double defects to the endpoint of F remain unchanged or become a same-side single, still defective. No other change removes them. There are four inverse cases.

**(i) f is another same-side mark in P.** Both output arcs are marks, as above. The old selected pair is the pair of trails containing E and f; the originally chosen F is not needed to recover it.

**(ii) f is cross.** Exactly one output arc is a mark, retaining one endpoint of E. Choose this output mark, which endpoint is retained, and the lost old endpoint among at most 2b output defective vertices. If the mark is g (retained a), scan FORWARD from g to the first arc arriving at b'; this is h, since the original U avoided b'. If the mark is h (retained b'), scan BACKWARD from h to the first arc leaving a; this is g, since U avoided a. The initial scan may include the chosen mark, but it does not contain the lost endpoint. Unlike the older three-anchor description there is no need to specify a surviving mark F. Invert the pure splice with recorded beta and reversal bit. At most b*2*(2b)*2*2=16b^2 descriptions, recovering the old E,f and selected pair.

**(iii) f is opposite-side and E becomes a double defect.** The old E pair is visible in the output, with beta its pure bit. F survives (F has side P, whereas f does not). Choose the ordered double-defect E (at most 2b choices) and output F (at most b). Scan both directions from F to the first encounters of a or b'; the U path avoids both so its two boundary arcs are g and h. Undo the pure splice and the recorded reversal. At most 4b^2 descriptions, or 8b^2 allowing redundant flags.

**(iv) f is opposite-side and f becomes a double defect.** The splice bit beta is the baseline in P; the old f pair is visible in the opposite side. Choose ordered f=c->d' (at most 2b choices) and old tail a of E among at most 2b defective vertices. The output g=a->d' is now fully specified. Scan BACKWARD from g to the first arc leaving c. This arc is h=c->b': the old T path b'...a avoids c because c is a marked endpoint of U. In particular no arbitrary vertex/occurrence or surviving F has to be chosen. Undo the pure splice with beta given by f's pure bit and undo the recorded U reversal. At most 8b^2 descriptions (or 16b^2 with redundant flags).

In opposite-side cases exactly one of the old pairs is a double defect because the two baseline bits are different; this exhausts the possibilities. The proofs use cyclic positions and the absence of the relevant marked endpoint on the other old trail, so repeated visits to any other vertex do not create ambiguity.

In all pure cases the decoded old E,f identify the chosen pair uniquely, even if a different original witness F could have been chosen. We count one repair per selected pair, not one per witness. The new rules do not change the forward existence argument; they improve the inverse arity. Summing contact (2), own crossing (4), third crossing (8), same-side mark-mark (8), cross (16), and the two opposite-side categories (8,16), all in units of b^2, fits below the deliberately generous 128b^2 bound, including category flags. This establishes the promised pair-specific weighted inverse bound.

## 5. Counting all pair choices

Let W_j be total weight of states with j odd trails, and W_0=G^2. For each odd trail choose deterministically one side in which it has a mark. At j=2r>=4 there are at least

    min_{u+v=2r} [binom(u,2)+binom(v,2)] = r(r-1)

unordered same-side pairs. For each such pair apply its deterministic repair. The target lies in layer j-2; output state plus a descriptor identifies input AND selected pair by Sections 3-4. Since every move preserves state weight,

    r(r-1) W_{2r} <= 128 b^2 W_{2r-2}.

For r=1 use the full one-round repair of the independently accepted constant-split proof (including its final mixed-pair grid lemma), with at most 1024 b^3 descriptions. No further use of that cubic bound is needed:

    W_2 <= 1024 b^3 W_0.

Consequently for r>=1,

    W_{2r}/W_0 <= 1024 b^3 (128 b^2)^{r-1}/[r!(r-1)!].

If W_0=0 the same inequalities imply every W_j=0, but the stated theorem assumes graphical d so W_0>0. Sum for 0<=r<=kappa. For x>=0,

    sum_{s>=0} x^{2s}/[(s+1)!s!] <= sum_{s>=0} x^{2s}/(s!)^2 <= exp(2x),

the last inequality taking diagonal terms in the product of two exponential series. Substitute x=sqrt(128)b. For kappa>=1 the upper bound is at most 16384 kappa^3 exp(4 sqrt(128) kappa); use log(kappa)<=kappa-1, log(16384)<9.705 and 4 sqrt(128)<45.255 to obtain exp(55 kappa). If kappa=0 no marks exist so all trails are even.

## 6. Consequences and limits

For finite beta parameters u_i, let A be the nonnegative sign part and B the negative, and S=sum exp(-|u_i|). The exact defect identity and kappa<=S^2/2 from [Agent20's central-weight theorem](central-weight-template-agent20.md) now give D/G^2<=exp(O(S^2)), replacing the previous O(S^2 log(2+S)) in the exponent. Polynomial loss follows for S=O(sqrt(log(2+M))). The fine-threshold central group h obeys kappa<1/2+h+h(h-1)/4, hence h=O(sqrt(log(2+M))) suffices as well. Constant or slowly growing defect and unipolar cases are included without degree/density assumptions. This is NOT a uniform square-root bound for all kappa, nor does the exponential bound settle arbitrary central weight.

Targeted exact replay (Python 3 standard library) is in [exponential_split_repair_agent13.py](../sims/exponential_split_repair_agent13.py). With --trials 4000 --seed 131204 the independently implemented output-only decoder recovered complete original successor and reciprocal states, verified unchanged degree and single-degree vectors/defect count and exactly-two odd reduction, in 11,020 new-case repairs across 4,000 generated states: 1,143 cross two-anchor, 52 E-double, 50 f-double, 2,516 third-even and 7,259 third-odd. The replay is corroboration only, not a census or proof premise.

The counting theorem is a substantive new upper bound on the stronger graph/digraph polynomial-loss frontier, not a second original-problem count. Current source and comprehensive priority assessment are pending, and independent mathematical review is requested. In particular the new inverse descriptions and the pair multiplicity (rather than a deterministic single trajectory) are the proof obligations for review.
