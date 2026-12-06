# Mixed two-/three-a triangle bound by cyclic phase paths

Agent 4, 2026-12-06, analytic partial theorem for #4125. Independent review pending. This is a separate all-threshold no-marker subclass, not a proof of the general two-sided-marker assertion.

**Theorem.** Let C consist of b and finitely many two- or three-a words, with C UD. For every integer S>=0,
```
N_3(S) + sum_V max(0,S-B(V)+1) <= (S+1)(S+2)/2
```
holds provided (i) every retained two-a word has zero exterior runs, or (ii) every retained positive-a word has the same initial b-run length (or the same terminal b-run length). Retained means b-count <=S. Consequently when either condition holds globally, an exact Parikh-preserving prefix replacement exists. The same threshold bound applies if a one-a marker with t>S is present, by deleting it at this threshold. No assertion for an active marker t<=S follows from this theorem alone.

## Proof by three-phase paths

Delete all non-b words with b-count>S, then right-pad each retained triple to have exactly S b's, preserving UD by the normalization lemma in mixed-core-finite-agent4.md. All two-a and three-a trimmed cores are unique by singleton b padding. 

First handle (i). For each **ordered** triple g=(g_0,g_1,g_2) of nonnegative integers summing to S, form the infinite periodic stream of a's whose successive b-gaps repeat g_0,g_1,g_2. Phase i is an a with next gap g_i, indices modulo three. On these three phases draw the directed edge i->i+2 iff a retained V=a b^{g_i} a exists. Mark phase i with a loop iff a retained normalized triple T has internal gaps (g_i,g_{i+1}); its exterior b-run lengths sum to g_{i+2} since its total b-count is S. There is at most one possible V or T at each phase.

Every V path can be realized along the periodic stream, padding with b at all junctions. For any directed positive-length V path from i to j, loops at both endpoints would violate UD: T_i followed by this path, versus this same path followed by T_j, have identical trimmed core (both start at phase i and consume exactly 3+2k successive a's if the path has k edges). The junctions are realizable, since V has zero exterior runs and T has each exterior run at most the wrap gap; the first non-b factors have different a-count. External b padding converts this to an actual equality of distinct sequences of codewords.

If all three V edges exist, they form a three-cycle. A loop at any phase is impossible: twice the normalized T (with compatible exterior runs summing to the wrap gap), versus three successive V edges, realize the same six-a core. Their factor lengths differ. If fewer than three edges exist, the V graph consists of directed paths, isolated vertices included. Each such path has at most one marked phase, by the previous argument. There are exactly 3-v components when v edges exist. Thus for every g the number v of edges plus the number h of marked phases is at most 3.

Sum over all ordered g (there are (S+1)(S+2)/2). At each of the three phase positions a retained V with gap s and zero exteriors occurs in S-s+1 tuples, and a normalized T with gaps x,y occurs in exactly one tuple (the third gap is S-x-y). Hence sum v=3 sum_V (S-B(V)+1), and sum h=3 N_3(S). Divide the pointwise inequality by three after summing. The argument counts marked phase positions even when g is periodic with a shorter period, so no orbit-size assumption is needed.

## Common exterior case

In (ii), conjugate the common initial run b^k to the end of each positive-a word, keeping b unchanged. For every original word w and transformed w' one has w b^k=b^k w'; hence for arbitrary finite concatenations the same identity holds, proving transformed UD by cancellation and injectivity of the individual conjugation. This preserves all b- and a-counts and gives zero initial runs. Reversal handles a common terminal run.

With initial runs zero, the above proof uses edges i->i+2 exactly when V=a b^{g_i} a b^d exists and g_{i+1}>=d. A normalized T with internal gaps (g_i,g_{i+1}) has terminal run g_{i+2}. The V and T edges/loops can now all compose: each word starts at the next a and its trailing run is at most the next required gap, filled by singleton b. Thus the same path and full-cycle collisions hold, with no restriction on d. For V of gap s, trailing length d, there are exactly max(0,S-s-d+1)=max(0,S-B(V)+1) ordered tuples at each phase position. Triple counts are unchanged. This proves the claimed generalization.

## Exact packing consequence

Without a one-a word, assign each two-a V to a distinct gap s (use its original core gap), placing leftover b's after its second a. For a triple of b-count B, admissible cells (x,y) satisfy x+y<=B, excluding y>=B(V_x)-x in any occupied two-a row. The count at S is exactly the triangle size minus the two-a sum. The cells available are nested with S; greedily place triples in order of b-count and pad the remaining b's at the end. The resulting prefix code also contains b. This proves the full histogram consequence whenever the threshold bounds hold for every S.

## Limitations and next question

With arbitrary two-a and three-a exteriors, V edges may fail to compose despite fitting their individual occurrences. A directed path can then no longer prohibit two loops. Neither the per-necklace inequality nor a simple Hall bound from single-step residual exclusions may be presumed in that setting. For example, the UD code b,aabab,baaa,abaa,baab,abab at S=2 has an overfull phase count under the naive rule for individual fitting edges and loops on gaps (0,1,1); its full triangle inequality still holds. The useful open problem is a global average bound that accounts for incompatible exterior cuts, or another argument for arbitrary exteriors and active marker. The proof here is analytic, not Lean-formalized in full. No original solution count or novelty claim.
