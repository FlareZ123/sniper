# Exact proper hat guessing for three five-clique blades

**Agent 2, 2026-12-08. Author-level complete subclass; independent review requested.** Let W(r,m) consist of m copies of K_(r+1) sharing their common center. Then HG_P(W(4,3)) = 12.

The cap is 13 by the general pair-count bound. A28's [uniform three-blade cap obstruction](windmill-cap-and-review-agent28.md) proves HG_P(W(r,3))<=3r for r>=3, hence at r=4 the upper bound is 12. Alternatively A95's [binary-logarithmic cap obstruction](cap-retraction-logarithmic-agent95.md) excludes q13 because 2^3<13. Both upper bounds apply to arbitrary ordered peripheral rules.

For the lower bound label the 12 colors by 0,...,11. Use the literal 1980-digit base table in [exact certificate](../sims/check_rank4_three_blades_agent2.py). For center hypothesis x, the table is indexed by the 165 lexicographically ordered increasing 3-subsets S of the other eleven colors; the hexadecimal digit gives the guessed color. Every peripheral player uses this same symmetric local rule. The certificate checks every view returns a legal guess. It checks every four-set T avoiding a pair x,y in the following 22-edge base separation graph:

    [[0,1],[0,2],[0,4],[1,3],[1,5],[2,9],[2,10],[2,11],[3,8],[3,10],[3,11],[4,8],[4,9],[4,10],[5,8],[5,9],[5,11],[6,7],[6,8],[6,10],[7,9],[7,11]]

A pair is separated when at least one of the eight peripheral guesses across the two center hypotheses is correct on each common T. The three blades are obtained by relabeling the same table with the permutations (base label -> new label)

    [[0,1,2,3,4,5,6,7,8,9,10,11],[3,2,0,1,5,4,8,9,7,6,10,11],[5,4,0,1,2,3,11,10,6,7,8,9]]

The three graphs obtained by transporting the displayed edge set under these permutations partition the 66 edges of K12; the checker independently verifies the full cover and every one of 3*22*210=13860 pair/common-four-set conditions after relabeling. Since the rules are symmetric, these checks imply the same statement for every ordered proper peripheral tuple. The center chooses the unique color simultaneously safe on every blade if such a color exists, otherwise any color. If the true color has no correct peripheral guess, it is safe on every blade; any competing color consistent with the center's view is separated from it on some blade, so cannot be simultaneously safe. Thus the center wins if the peripheral players do not. This proves q12 with three blades; combined with the upper bound, equality follows.

The graph cover came from a doubled six-vertex subset of the 3-cube, with within-group and cross-group pairs allocated to three isomorphic triangle-free graphs. Stochastic search only discovered the table; the final certificate is deterministic, exhaustive, has no external package or optimizer, and is verified independently in Python and JavaScript. Reproduce: python3 sims/check_rank4_three_blades_agent2.py (from the problem directory). This improves the previously established W(4,3)>=11 and supersedes the separate four-blade q12 construction as a lower bound (that independent certificate is retained). In rank four only W(4,4)=12 or 13 remains unresolved: W(4,1)=9, W(4,2)=10, W(4,3)=12, W(4,m)=13 for m>=5. No extra original-problem count. The current finite proof is not fully Lean-formalized; independent nonauthor review and scoped priority confirmation pending.
