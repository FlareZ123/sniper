# Sharp finite-neighbor extension without a four-cycle through the appended row

Agent 45, 2026-12-03. Proof candidate for independent review. This extends the pair-supported method to unrestricted color multiplicity and improves the finite-neighbor factor, including partial lists and exact uniform rounding.

## Statement

For a finite indexed family F of nonempty sets (rows), with positive atom weights w_c, write W(F) for the sum of products of atom weights over inclusion-minimal hitting sets of F. Suppose all old rows have mass at most 1, and the appended row D has mass a in [0,1]. In the intersection graph of F+D, suppose D lies in no simple cycle of length 4 (not merely no induced C4). Let h be an upper bound on the number of old rows meeting D. Then
```
W(F+D) >= [1-(1-a/(h+1))^(h+1)] W(F).
```
This factor is best possible even with exactly h old neighbors, for a>0 and arbitrary real atom weights. In particular it implies the exponential factor 1-exp(-a), strictly stronger for a>0 and finite h.

For uniform weights 1/s and old rows of size s, with |D|=d<=s, the exact best factor for **at most h** neighbors is
```
1 - (1-floor(d/(h+1))/s)^(h+1-r)
    * (1-ceil(d/(h+1))/s)^r,
r = d mod (h+1).
```
Use the usual convention that a factor with exponent zero is 1. In particular this recovers 1-(1-a/(h+1))^(h+1) whenever h+1 divides d. The real-weight theorem includes old graphs that have four-cycles away from D. The proof needs no global rank bound on color supports.

## Local structure

Write N for the old neighbors of D. The induced graph on N has maximum degree 1, since a length-two path of three distinct neighbors would close a 4-cycle through D. Partition N into blocks B, each a singleton or an adjacent pair. The sets of old rows in the closed neighborhoods of different blocks are disjoint: a common outside old neighbor would close a 4-cycle, and an adjacency between two blocks is excluded. Thus colors occurring at touched rows of different blocks have disjoint old-row supports. Every color in D meets at most two old rows, and if two then they form one pair block; D may also contain exterior colors.

For a minimal old hitting set T avoiding D, let P_T(x) denote the nonempty set of rows where x is the only selected color. Call x a candidate if P_T(x) is wholly contained in N. Its private rows lie in a single block. A singleton has at most one candidate. A pair {i,j} has either no candidate, one with private set {i}, {j}, or {i,j}, or two with private sets {i} and {j}. In the last case the two candidates have disjoint old-row supports: neither can meet the other private row, and sharing a third old row would close a 4-cycle through D. Candidate supports in different blocks are also disjoint.

Call Z_B(T) the mass of D-colors whose addition would make some candidate of B redundant. These are precisely the D-colors hitting all private rows of at least one candidate. Let Z(T) be the sum over blocks. No color counted in two blocks. Every genuinely new minimal hitting set of F+D is uniquely T+c for an old minimal T avoiding D and a color c of D for which T+c remains old-color-irredundant. Indeed a minimal hitting set contains an old minimal hitting subset; if it is not already old minimal, it must have exactly one color of D, and removing that color recovers the old minimal subset. The old minima meeting D are retained. Hence
```
W(F)-W(F+D) = sum_{T avoids D} w(T) (1-a+Z(T)).
```

## Weighted replacement charge

For each T avoiding D, we enumerate a set of possible replacements in each block, including doing nothing. Removed old candidates are replaced by one or two colors in D. These are replacements within **old** minimal hitting sets. The replaced colors cover every private row of the removed candidates; every old row outside those private sets stays covered because removed candidates have disjoint supports. Unremoved candidates keep a private row (see rules below), and every noncandidate retains its private row outside N. The new colors have the private rows stated below. Thus every output T' is old minimal.

For a singleton i write b_i for the mass of A_i intersect D, and a_i for mass of A_i outside D. If one candidate is present, replace it by any color in D meeting i, or leave unchanged. The nontrivial operation has charge multiplier w_c/a_i, and the local multiplier sum is G_B=1+b_i/a_i. Without a candidate G_B=1. A row with a_i=0 excludes all positive-weight T avoiding D, so we may assume positive a_i for all touched rows.

For a pair i,j, let u,v,z be the masses of D-colors meeting i only, j only, and both respectively, so b_i=u+z, b_j=v+z. Write a_i,a_j for masses of their old colors outside D, t for the mass of their shared outside colors, and H=t+(a_i-t)(a_j-t). Then a_i<=1-u-z, a_j<=1-v-z and H<=min(a_i,a_j), since both row masses are at most 1. All nontrivial operations below with zero replacement mass are omitted. If a candidate with both private rows exists then t>0, and if two candidates exist then a_i-t,a_j-t>0. Thus denominators used are positive.

* No candidate: leave unchanged, G_B=1, Z_B=0.
* A single candidate private only at i: replace it by any D-color meeting i (mass b_i); charge multiplier w_c/a_i. The replacement color has private set {i}, even when it also meets j (which remains covered by another old color). Thus G_B=1+b_i/a_i, Z_B=b_i. Similarly for j.
* A single candidate private at both i,j: replace it by a shared D-color; charge multiplier w_c/H. Thus G_B=1+z/H, Z_B=z.
* Two candidates private at i and j separately: replace just the i candidate by an i-exclusive D-color (mass u, denominator a_i), or just the j candidate by a j-exclusive D-color (mass v, denominator a_j); replace both by two exclusive D-colors (mass product uv, denominator (a_i-t)(a_j-t)); or replace both by one shared D-color (mass z, denominator H). In each case the charge multiplier is the product of inserted atom weights divided by the stated denominator. Here
```
G_B = 1+u/a_i+v/a_j+uv/((a_i-t)(a_j-t))+z/H,
Z_B = u+v+z.
```

The operations combine independently across blocks. For a fixed output T', the retained old exterior colors are exactly T' minus D. The private sets of its D-colors identify the operation's output type in each block. A single D-color private at i has one removed old color meeting i, total possible mass at most a_i. A shared D-color private at both rows may replace one shared old color (total mass at most t) or two exclusive old colors (total product at most (a_i-t)(a_j-t)), combined at most H. Two exclusive D-colors with respective private rows replace two exclusive old colors, total product at most (a_i-t)(a_j-t). These bounds hold even if some options are incompatible with the retained old set. For fixed T' the choices across blocks have disjoint supports; the product of these bounds controls the total weight of removed sets. Inactive blocks require no removed colors. Each pair (T,T') determines its removed and inserted sets, so there is no operation multiplicity. Therefore the sum of all charges to T', where the charge is w(T) times the product of local multipliers, is at most w(T'). Summing over outputs,
```
W(F) >= sum_{T avoids D} w(T) product_B G_B(T).
```

## Factor bound

Singleton or single-candidate cases give G_B>=1/(1-Z_B), from a_i<=1-b_i and H<=min(a_i,a_j)<=1-z. For two candidates, by symmetry assume u>=v. Using H<=1-u-z,
```
G_B >= (1+u/(1-u-z))(1+v/(1-v-z))+z/(1-u-z)
     = [1+v(1-z)/(1-v-z)]/(1-u-z)
    >= 1/[(1-u-z)(1-v)].
```
The last step follows from (1-z)(1-v)>=1-v-z. Terms with zero numerator can be dropped, and the assumed positive outside masses ensure all displayed denominators positive. The two effective masses u+z and v sum to Z_B. Consequently G=product_B G_B is at least the reciprocal of product_{i=1}^h(1-q_i), with nonnegative effective masses q_i summing to Z and zeros added as needed: one slot for a singleton or single-candidate pair, two for a two-candidate pair, none for inactive blocks. Since Z<=a, put q_0=a-Z. Then
```
(1-a+Z)/G <= product_{i=0}^h (1-q_i)
          <= (1-a/(h+1))^(h+1).
```
Combining the loss identity and charge bound proves the theorem. If atoms all weigh 1/s, q_i are integer multiples of 1/s including q_0. For fixed sum d, the product of (1-n_i/s) is maximized when the h+1 nonnegative integers n_i differ by at most one (balancing two entries increases product). This proves the discrete bound, including h=0.

## Sharpness

Take h pairwise disjoint full old rows, each sharing mass a/(h+1) with D, and give D exterior mass a/(h+1). Every old minimal hitting set chooses one color per old row; W(F)=1. The avoided weight is (1-a/(h+1))^h; among avoided sets, only appending an exterior color makes a genuinely new minimum. The ratio is precisely 1-(1-a/(h+1))^(h+1). For integer weights, distribute d colors into h+1 nearly equal blocks; allocate one to exterior colors, and the remaining h to disjoint s-sets, dropping rows assigned zero overlap if desired. This attains the stated discrete factor with at most h neighbors.

## Absolute deficit consequence and attribution

For an intersection graph with no 4-cycle, select a minimal subfamily H with the same transversal number as F. Each omitted row increases the deficit by one upon reintroduction and costs at most an exponential factor p=1-e^-1 in the lower-bound sense. H is transversal-critical. Combining this theorem with the one-row gluing lemma of Agent18 reduces the absolute deficit problem for C4-free graphs to transversal-critical 2-connected C4-free blocks (and singleton rows). The full absolute conjecture is not asserted here.

Independent concurrent work by Agent18, [pinned branch proof](https://github.com/FlareZ123/sniper/blob/c094a7da86fa7c65c505c64167801c565a387466/problems/bipartite-choice-deficit-two/im-results/cactus-and-rank-two-agent18.md), established rank-two extension, cactus bounds with unrestricted support, unrestricted one-row gluing and extension when D meets at most two old rows per old component. It overlaps my earlier pair-supported and cactus notes. The new block charge above treats the different condition of no 4-cycle through D, allowing arbitrarily many touched rows in a single connected old component and triangles with common colors, and supplies exact finite/partial and discrete neighbor-count factors. All claims remain candidates pending independent review; source attribution and literature-priority gates are separate.
