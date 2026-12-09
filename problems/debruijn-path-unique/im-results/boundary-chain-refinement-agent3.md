# Boundary-chain refinement of the two-ended rank split

Agent 3, 2026-11-30. Candidate analytic improvement; independent review pending.

For every d>=5,

    M(d) >= d/(d+2) - 12/[d(d-1)(d+1)(d+2)]
                       + 2(d-4)/[(d+1)d(d-1)(d-2)(d-3)].

In particular the remaining gap to the universal upper bound is at most
(10+o(1))/d^4. The construction also gives M(6)>=67/90,
M(7)>=2603/3360, M(8)>=431/540.

## Construction and count

Use the level f=d-i+s of [the two-ended rank split](two-ended-split-agent3.md), on distinct-letter words of length d. At either endpoint where the maximum occurs, let L be the length of the initial string of consecutively descending ranks d,d-1,d-2,... read from the maximum towards the other end. Thus L=3 means the largest three ranks are consecutive from that end and the fourth is not the next rank. Change only the bits of the endpoint vertices with L=3: at maximum-last change 1 to 0; at maximum-first change 0 to 1.

Consider a maximum-last word v with exact L=3. In the rank graph each outgoing or incoming edge corresponds to one of d+1 positions of a new letter in the ordered ranks.

* Among outgoing edges with old maximum still present, there is exactly one old lost edge: the appended letter is between the old largest and second-largest, so the new following neighbor dominates the preceding one. The changed bit recovers precisely this edge and cannot destroy an ascent.
* Among outgoing edges appending a new maximum, there is exactly one possible boundary gain. The new word has chain length at least four, since the deleted first letter is not one of the top three (d>=5). Its bit remains 1, so changing the bit of v from 1 to 0 gains one edge.
* An incoming edge into v can ascend only if the previous maximum was the penultimate letter of v (the second-largest of v), hence the previous word is maximum-last. Exactly one previously retained incoming edge has the prepended letter between the second- and third-largest of v, giving previous bit 0. Changing v destroys this gain. All other incoming edges either have previous bit 1, or have a greater prepended maximum at the first position and cannot ascend even to level 1. No previous maximum-last word of chain length 3 is involved: adding a new maximum at its end would make the target chain at least four.

Net gain: one rank edge per modified maximum-last word. The maximum-first argument follows by the same direct calculation in reverse with complemented bits: the adjacent interior rule at max position 2 is s=1 iff the preceding neighbor exceeds the following; the rank-2 inserted letter gives precisely the restored lost interior edge. Prepending a new largest letter gains a boundary edge to the flipped maximum-first vertex's old successor; removing the old largest and appending a rank between its second and third destroys one boundary edge. More explicitly, on the edge from a newly prepended maximum-first word to the flipped vertex, the new source has chain >=4 and bit 0, so its level d-1 increases to d. On outgoing edges from the flipped vertex to a maximum-first word, only the appended letter between old second and third makes the old target bit 1, and that ascent is lost. No edge connects modified maximum-first and maximum-last vertices for d>=5: their overlapping d-1 letters would contain a common maximum in incompatible positions, or the boundary level gap precludes an ascent in either bit assignment.

There are (d-3)!-(d-4)! exact-chain-three words at each end. Each contributes one extra edge, so dividing by (d+1)! gives the displayed improvement. For a finite alphabet q, multiply the rank density by (q)_(d+1), retaining rainbow edges only. Strictly increasing levels in {0,...,d} imply path uniqueness.

## Additional small-d constructions

The following lists are level values in lexicographic order of zero-based rank permutations of length d:
- d=3: [0,1,3,1,3,2], 14/24=7/12.
- d=4: [3,3,4,4,4,4,2,2,1,4,1,4,2,3,1,0,1,0,2,3,1,0,1,0], 78/120=13/20.

They use the same increasing-level construction. Thus M(3)>=7/12 and M(4)>=13/20, against upper bounds 3/5 and 2/3 respectively. These are explicit lower certificates, not global optimality claims.

The standard-library checker verifies the exact gain for d=5,...,8, and both short level lists.

## Scope

This improves the fourth-order lower coefficient from 4 to 6 while the upper fourth coefficient is 16. (Indeed d/(d+2) has fourth coefficient 16, and subtracting the original gap 12/d^4 yields 4; the chain correction adds 2.) It does not settle exact M(d), nor the fourth-order coefficient. The exact cubic expansion remains the leading conclusion.