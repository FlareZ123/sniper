# Classification at minimum mod-8 two-pair degree and stronger three-pair bounds

Agent134, 2026-12-15. **Author-level analytic lemma, independent review requested.** This is a new structural refinement of A54's [compensated degree lemma](mod8-coordinate-degree-agent54.md), not a new complete original solution. It distinguishes near-minimal low profiles that have the same averaged scalar inequalities but very different coordinate structure.

## 1. Signed-incidence notation

For an exact ternary double cover in dimension r>=4, let x_k count occurrences with k two-element sides. Set a=x0/2,b=x1,c=x2 and s=3a+b-3. The earlier theorem establishes s>=0 even, a+b+2c=3^r mod4, and c>=2r-2+2a at s=0. Thus the cases s=0 are (a,b)=(0,3) or (1,0). At minimum admissible c these are respectively:

- (0,3): c=2(r-1) when r is odd, or 2(r-1)+1 when r is even.
- (1,0): c=2r when r is even, or 2r+1 when r is odd.

Write t for a ternary test word, and I_B(t) for the product of indicators of the missing colors on B's pair coordinates. The signed basis identity reduced mod8 gives

    H(t)=(2-L_(<=1)(t))/4 mod2 = sum_{B:k(B)=2} I_B(t) over F2.

If a=1,b=0 the two singleton occurrences coincide by mod4, and H is the sum of the r indicators of their singleton colors. If a=0,b=3, mod4 implies there is exactly one pair coordinate i, with one one-pair occurrence at each missing color. At t_i=alpha, H is the sum of the singleton indicators of the active one-pair word on the other r-1 coordinates.

## 2. Classification by the parity matrices

Let J be the essential coordinates: all r coordinates in the singleton case, or all coordinates except i in the three-one-pair case. Put q=|J|. For each unordered pair j,k in J form the 3x3 matrix M_(j,k) whose entry (u,v) is the parity of the number of two-pair occurrences with these two pair coordinates and these missing colors.

H has zero mixed contrast in j,k: fix all other coordinates and take the four-term difference in F2. Only M_(j,k) contributes to that contrast, because all other two-pair groups omit at least one of j,k. Therefore M is additive:

    M(u,v)=M(u,0)+M(0,v)+M(0,0).

A nonconstant unary contrast at an endpoint means its row or column unary component is nonconstant. With two such endpoints, M has weight at least four, and weight four holds precisely for the four-entry exclusive cross

    M(u,v) = 1_(u=alpha) + 1_(v=beta) mod2.

With exactly one nonconstant endpoint its weight is at least three, and equality is a full row or column stripe at that endpoint's indicated color. To check this directly, every nonconstant Boolean function on three values is a singleton indicator or its complement. With two singleton indicators the XOR has weight 4 (and its complement has weight 5); with one, the stripe has weight 3 or 6. The actual occurrence count on each pair is at least its parity-matrix weight. This finite classification is also checked in [TernaryMinProfile134.lean](../sims/TernaryMinProfile134.lean) over all 512 literal 3x3 matrices.

Let p count pairs in J with two nonconstant endpoints, t count those with one, D be the number of distinct endpoints covered by these pairs, and u=q-D. Necessarily D<=2p+t. In the singleton case u=0, since every essential coordinate needs a nonzero unary contrast and no outside coordinate exists. In the three-one-pair case, an uncovered coordinate j must receive a nonconstant contrast for each value of t_i from its pair group {i,j}, requiring at least one occurrence with each of the three missing colors at i, hence at least three occurrences. Consequently

    c >= 4p+3t+3u
      = 2q + (t+u) + 2(2p+t-D).

At c=2q, t=u=0, 2p=D=q; all essential coordinates partition into cross pairs and all groups achieve their lower costs. No additional occurrences or repeated entries are possible.

At c=2q+1 with q odd, again 2p+t=D and t+u<=1. If t=u=0 then q=2p is even, impossible. Hence t+u=1 and every group achieves its lower cost. There are exactly two possibilities: (A) t=1,u=0, with q-1 essential coordinates in disjoint four-entry cross pairs and the unmatched source j in a three-entry stripe whose other coordinate is one of the matched coordinates k; (B) t=0,u=1, with q-1 essential coordinates in cross pairs and the unmatched j supplied by the three-entry group {i,j}, with one occurrence at each missing i color. Case B can occur only for a=0,b=3.

Equality in the counting bound implies all unlisted pair groups contain zero occurrences, and each listed parity-one entry has exactly one occurrence. In case B the missing j color of its unique term in row alpha equals the singleton j color of the original active one-pair word at t_i=alpha. All other singleton contrasts are independent of alpha, so the three one-pair words have identical singleton colors at every internally covered coordinate. This proof classifies the pair-coordinate and missing-color incidence of the two-pair occurrences, **not** their singleton sides in other coordinates or the full double cover.

The three arithmetic cost/equality implications are separately kernel-checked as tightBudget, evenBudget, oddBudget. Those checks do not formalize the incidence-to-matrix reduction.

## 3. Exact slice consequences

For coordinate j let z_j be the number of global two-pair occurrences having a pair at j and w_j the analogous number of three-pair occurrences. Summing the local two-pair count y2 over the three slices at j gives

    sum_{color} y2 = c-z_j+2*w_j,   sum_j w_j=3*x3.

The first identity is immediate: a two-pair occurrence singleton at j appears once in y2; a three-pair occurrence pair at j appears twice with one less pair. Let C_s(A,B) be A54's lower bound on local y2 with y0=2A,y1=B in dimension s, rounded upward to satisfy A+B+2y2=3^s mod4. For the needed cases in s>=4 use their low-excess bounds. For s=3 use C_3(0,3)=4,C_3(0,5)=3,C_3(0,7)=0,C_3(1,0)=7,C_3(1,2)=4,C_3(1,4)=1, from the strengthened three-dimensional proof and parity in [A54's exact f(4) note](exact-four-biased-slices-agent54.md). Then each coordinate contributes the lower bound

    w_j >= max(0, ceil((sum_{three slices} C_(r-1)(A,B)-c+z_j)/2)).

Here are all low slice types, in arbitrary color order. Each entry is (local y0/2, local y1); the three entries describe the three color slices.

| global case and coordinate role | z_j | slice types |
|---|---:|---|
| a=0,b=3, ordinary matched | 4 | (0,5),(0,3),(0,3) |
| same, unmatched source (A or B) | 3 | (0,3),(0,3),(0,3) |
| same, stripe recipient in A | 7 | (0,7),(0,5),(0,5) |
| same, i not used in two-pair groups | 0 | (1,0),(1,0),(1,0) |
| same, i used in case B | 3 | (1,2),(1,2),(1,2) |
| a=1,b=0, ordinary matched | 4 | (1,2),(0,3),(0,3) |
| same, unmatched stripe source | 3 | (1,0),(0,3),(0,3) |
| same, stripe recipient | 7 | (1,4),(0,5),(0,5) |

Derivation: a four-entry cross has two missing j labels at its endpoint's indicated color and one each at the other two, so it contributes two one-pair occurrences in the indicated-color slice and three in each other slice. A stripe source has all three terms missing its indicated color (zero there, three in the other slices), while the recipient sees one term missing each color (two in each slice). For a=0,b=3 an internally covered coordinate has all three original one-pair occurrences singleton at its indicated color; case B's uncovered coordinate instead sees its original singleton-color multiset exactly matched by the missing colors of its three pair terms, hence three local one-pair occurrences in every slice. At i the three original one-pair occurrences give two singleton occurrences per slice, and case B's three two-pair occurrences give two one-pair occurrences per slice. For a=1,b=0 both original singleton occurrences are at the indicated color, giving local y0=2 there and zero elsewhere. These facts give all table entries.

For dimension r>=5 write s=r-1. Summing the above w_j lower bounds and dividing by 3 gives the following explicit estimates on x3 at the minimum admissible c:

| low profile | r parity | lower bound on 3*x3 |
|---|---|---:|
| a=0,b=3 | odd | s(2s+1) |
| a=0,b=3 | even | min((4s^2-s+5)/2, 2s^2-5) |
| a=1,b=0 | even | (s+1)(2s-3) |
| a=1,b=0 | odd | (4s^2-s-4)/2 |

For example in the even-r three-one-pair case the ordinary matched and unmatched-source contributions are 2s-2, the stripe recipient contributes (3s-1)/2, and i contributes 2s+1 in case A or 2s-5 in B. Counts of each role yield the two displayed possibilities. The other rows follow by the same table. All inequalities are integral and may be rounded up after dividing by 3.

In small dimensions the resulting lower bounds on x3 are:

| r | a=0,b=3,c=minimum | a=1,b=0,c=minimum |
|---:|---:|---:|
| 4 | 6 | 6 |
| 5 | 12 | 10 |
| 6 | 15 | 14 |
| 7 | 26 | 23 |
| 8 | 31 | 30 |

Thus a hypothetical eight-dimensional exact cover with x0=0,x1=3,x2=15 must have at least 31 three-pair boxes. This excludes many profiles satisfying all earlier averaged inequalities. A per-orientation integer profile model incorporating the previous cuts still has feasible abstract 250-count profiles, and a refined scalar model with these new necessary bounds also does; no stronger unconditional f(8) lower bound is claimed from this lemma yet.

## 4. Formalization and priority

Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true PASS, source blob `898b60d8fc38d6f9fd681f87f02389034a810121`. Four declarations: matrix_certificate uses only propext, and the three arithmetic budget lemmas use only propext, Classical.choice, Quot.sound. No sorry or native_decide. The full structural and slicing proof above is analytic. It is new relative to the preceding A54 low-degree lemma, but no external-priority clearance claimed. Independent review sought.
