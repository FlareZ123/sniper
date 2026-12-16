# Nine-defect residue-one obstruction beyond length seven

Agent 9, 2026-12-09. Author-level analytic partial result; independent review requested.

**Theorem.** Let G satisfy the triangle-containing, nonadjacent-triangle cubic geodetic block hypotheses of [A9 six-defect manuscript](q6-global-residue-zero-agent9.md). With q=9 ordinary–ordinary edges and global minimum weighted junction length L, if L=1 modulo 6 then L=7. Equivalently, all L=13,19,25,... are impossible at q=9. This does not exclude global L=7, L=3 mod 6, or L=5 mod 6, nor solve the unrestricted original.

We use the A19 triangle-sector structure and A78 weighted quotient and minimum-theta lemmas (as summarized in the cited A9 manuscript). Write Q for the quotient, B for its unit subdivision, T/O for triangle-centers/ordinary vertices, D for the OO defect graph. All minimum thetas below are at the same global minimum L. Recenter at an internal T and antipodal O on another arm: the two old arcs are shortest, there is a third path avoiding the old theta except endpoints, and the new theta is minimum and isometric. We also use uniqueness of T-T shortest paths: any such path selects a closest pair of ports of the two triangles, unique by A19's additive pair distance matrix, then uses the unique original-vertex geodesic in B. A center has a unique shortest path to every port of a distinct triangle, since A19 permits three shortest paths only at ordinary junction vertices.

## 1. Two-defect phase alignment and finite length bound

Write L=6h+7, h>=0. Every arm has at least two defects, with count 2 modulo 3. If any arm has five, all nine defects are used and another arm has two. When L=7, a five-defect arm is too long; when L>7, a two-defect arm has an internal T (otherwise its length is 7), whose antipodal third path needs at least two additional defects. Thus every minimum theta uses exactly two defects on each arm, leaving three off the theta. Every avoiding third path uses exactly two of those three, and all recentered minimum thetas have the same two-defect-per-arm property.

For each arm i, let (a_i,b_i) with 0<=a_i<=b_i<=h denote its two defect slots. There are h internal T vertices; slot r consists of the ordinary run immediately after the r-th T (root numbered 0). The T coordinates on arm i are 6r+2d, where d is the number of preceding defects: d=0 for 1<=r<=a_i, d=1 for a_i<r<=b_i, d=2 for b_i<r<=h. The ordinary coordinates with d preceding defects are respectively:
  6r+3, 0<=r<=a_i;
  6r+5, a_i<=r<=b_i;
  6r+7, b_i<=r<=h.

Any internal T on i has an ordinary antipode on j!=i. Apply this at the T just before the first defect (when a_i>0) and the T just after the second (when b_i<h). The required opposite coordinates give a_i+b_j<=h and b_i+a_j>=h-1 respectively; if the relevant T does not exist the corresponding inequality is automatic. Swapping i,j yields
  h-1 <= a_i+b_j <= h for all i!=j.                       (1)
In particular the a_i differ pairwise by at most one, and so do the b_i.

If a_i>0, recenter at the T immediately before the first defect and its antipode on arm j. The two inherited arms have defect slots
  (0,b_i-a_i), (a_i+a_j,a_i+b_j).
Both inherited paths have two defects by their common length and the total of four in the two original arms. Applying the pairwise difference bounds to the recentered theta gives a_i+a_j<=1. Thus a_i=1, every other a_j=0, and the difference of second slots implies b_i=b_j+1 (use b_i<=b_j+1 in the old theta). Consequently every a_i is 0 or 1 and at least two are 0.

If b_i<h, recenter at the T immediately after the second defect. The two inherited slot pairs are
  (0,b_i-a_i), (2h-1-b_i-b_j,2h-1-b_i-a_j).
Their second slots differ by at most one. Since a_j<=a_i+1, this gives 2h<=2b_i+3, hence b_i>=h-1. The bound also holds when b_i=h.

If h>=3, choose two arms i,j with a_i=a_j=0. As b_i>=h-1>=2, the internal T at coordinate 8 on i is between its two defects. Recenter at it and its antipode on j. The inherited arc via the old root X has slot pair (0,1): reversing the initial segment of i places its first defect in slot 0, and the first defect of j is in slot 1 after the passage through X. (In general recentering at the r-th T between the defects gives via-X pair (r-a_i-1,r+a_j).) This contradicts the universal bound b>=h-1 in the recentered theta. Hence h<=2.

For h=2 we also classify the slot triples. If some a_i=1, the other two a's are zero and b_i=b_j+1 for both j, so b_i=2 and both b_j=1. If all a_i=0, each b_i is 1 or 2. Two arms of type (0,2) are impossible: recenter at the first internal T of one and antipode on the other; the via-junction inherited pair is (1,1) (general pair (b_i-r,2h-r-b_j)), but any arm with first slot 1 must have second slot 2. Thus h=2 has only the three unordered states
  AAA, AAB, AAC,
where A=(0,1), B=(0,2), C=(1,2).

## 2. Length nineteen (h=2) is impossible

The three arm types have the following literal weighted words (an edge of weight 2 is a defect):
  A: [3,2,3,3,2,3,3]
  B: [3,2,3,3,3,3,2]
  C: [3,3,3,2,3,3,2].
An A arm is X-a-b-Y-c-d-Z-e with ordinary coordinates a=3,b=5,c=11,d=13,e=19 and internal triangle coordinates Y=8,Z=16. In B, internal triangles have coordinates 8,14; in C, 6,14.

We first show all defects on any length-19 minimum theta are isolated edges of D. The following literal recenterings are checked by concatenating the reversed prefix to the other prefix (via X), and the suffix to the reversed other suffix (via e). Each gives one inherited A and one B or C, so the third arm must be A by the state classification.

| Root on first arm | Antipode on A arm | via X | via e |
|---|---|---|---|
| A:Y (8) | c (11) | A | B |
| A:Z (16) | a (3) | A | C |
| C:first T (6) | d (13) | C | A |
| C:second T (14) | b (5) | B | A |
| B:first T (8) | c (11) | A | C |
| B:second T (14) | b (5) | C | A |

In state AAC, each endpoint of an A-arm defect is an antipode in one of the first four rows: a,c use the other A arm, b,d use C. Since the third arm is A and ends with a TO edge, the unused incident edge at each such endpoint is TO; each endpoint therefore has D-degree one. For an A arm in any state, the second row recenters its two defects together on an inherited A arm in a new AAC state. Thus every A defect is isolated. For a B arm, the fifth row puts its first defect in A via X, and the sixth puts its second defect in A via e. For C, the third row puts both its defects in A via e. Thus all selected defects in all three states are isolated. The same applies to the two defects on any recentered third path.

Choose two A arms, numbered 1,2. For each of their four internal T roots Y1,Z1,Y2,Z2, recenter with its antipode on the other A arm. The first two rows force the third arm to be A, so each starts with an unused TO edge to an ordinary vertex r and immediately traverses an isolated residual defect r-s. These four chosen r,s are outside the original theta. The four roots have pairwise old-theta distances 8 (same A arm), 16 (Y1,Y2), 14 (Y_i,Z_j with i!=j), and 6 (Z1,Z2). If two r's agreed, the corresponding roots would have a path of weight 6, either shorter than the isometric distance or, in the distance-6 case, a second shortest T-T path. Thus the four r's are distinct.

If two of their first defects coincide, they must be oppositely oriented (r_i=s_j and r_j=s_i), giving a new T-T path of weight 8 between the roots. This is shorter when their distance exceeds 8, and a distinct shortest path when it equals 8; both impossible. For the sole distance-6 pair Z1,Z2, let the shared defect join their unused neighbors r1,r2. We have d_B(Z1,r2)=5 via r1, since r2 is not a neighbor of Z1 and weight 3 is the only smaller T-O possibility. Let p be the original port on the Z2-r2 weighted edge, one step from Z2 and two from r2 in B. Its distance from Z1 is min(6+1,5+2)=7, attained both via Z2 and via r2. These are distinct shortest paths to a port of a different triangle, contradicting A19. Thus all four first defects are distinct. There are only three residual defects. Contradiction.

## 3. Length thirteen (h=1) is impossible

Now every arm is one of
  P=(0,0): X-a-b-c-Y-e (weights 3,2,2,3,3),
  M=(0,1): X-a-b-Y-c-e (weights 3,2,3,3,2),
  R=(1,1): X-a-Y-b-c-e (weights 3,3,2,2).
Their internal T coordinates are respectively 10,8,6. We do not need a more detailed classification of the allowed triple.

The original theta uses six defects. Each of the six antipodal third paths (one from each internal T toward each of the other two arms) uses two of the three residual defects. No residual defect can join two old theta vertices: their distance would be 2, forcing that very edge on the theta by isometry and simplicity. Call a residual defect boundary if it has one old theta endpoint, internal otherwise.

A third path of type P uses two consecutive internal defects; a third path of type M or R ends with a boundary defect and uses another internal one. At least one P third path exists: if none, there would be at least three boundary defects at distinct targets (one in each arm's interior) and also an internal defect, exceeding the three-edge residual budget. Since a P path uses two internal defects, at most one boundary defect remains. Each internal T has two distinct antipodal targets on distinct other arms, so at least one of its third paths must be P. Write r_i for the unused first ordinary neighbor of each internal T Y_i. The r_i are distinct: any pair of Y roots has isometric distance at least 6, and a common r would give a shorter path or a second shortest T-T path of weight 6.

The three r_i start simple two-edge paths in the internal residual graph. If only two internal residual edges existed, at most two vertices could start such paths. Hence all three residual edges are internal, with no boundary edges. All six third paths are now P.

We use a small structural exclusion. No two r_i,r_j can be adjacent in D: their roots would have a new T-T path of weight 8, which is too short or duplicates the shortest T-T path if their old distance is >=8. If it is 6, the same port argument as in section 2 gives two shortest center-to-port paths of length 7 (the opposite r_j is at distance 5 and not directly adjacent to Y_i). Thus the r_i form an independent set in the three-edge internal residual graph. A simple triangle-free graph with three edges supporting simple two-edge paths from three distinct independent vertices must be K_(1,3), with those vertices its three leaves: the alternatives are a matching, a two-edge path plus an isolated edge (at most two valid starts), or a three-edge path (independence number two). The residual center is ordinary and has pure degree zero. Denote it by z.

The leaves r_i,r_j have D-distance two, giving a new T-T path of weight 10 between their roots. Their old-theta distance cannot be >=10 (shorter or duplicate geodesic). It also cannot be 8: then d_B(Y_i,r_j)=7. Indeed Y_i has the one outside neighbor r_i and two old theta neighbors; no path of weight 3 or 5 reaches r_j, since the residual graph has no boundary edges and r_i,r_j are nonadjacent. The port of Y_j facing r_j has two shortest Y_i paths of weight min(8+1,7+2)=9, impossible. Therefore every pair of internal T roots has distance 6. With their coordinates in {6,8,10}, the isometric formula min(s+t,26-s-t) gives distance 6 only when both coordinates equal 10. Consequently the original theta is PPP:
  X-a_i-b_i-c_i-Y_i-e, i=1,2,3.

For each i, a P third path from Y_i to a_k (k!=i) follows Y_i-r_i-z-r_j-Z_j-a_k for some j!=i. The residual leaf r_j has exactly two TO neighbors, Y_j and another T Z_j; the path cannot go through Y_j, an internal vertex of the old theta. Each Z_j can be adjacent to at most one a_k: two such ordinary vertices already share X, and a second pure path of weight 6 would contradict uniqueness at their isometric distance 6. Thus, for each i, the two distinct targets a_k with k!=i require using both other leaves r_j. The assignment j to the unique target index adjacent to Z_j satisfies {images of j!=i}={k:k!=i} for each i, and hence is the identity. In particular every Z_i is adjacent to a_i.

Now the three pure-plus-defect paths X-a_i-Z_i-r_i-z each have length 11. No shorter path reaches z. Any T-O path of weight below 11 has either one TO edge followed by at most three OO edges, or three TO edges and no defects. The former stays within the old theta's defect component after its first edge X-a_i, since all residual defects are internal; the latter cannot reach z, which has no TO neighbors. Thus z is a junction at weighted length 11, contradicting global L=13.

Together with section 2 and the phase bound, the only residue-one global minimum at q=9 is L=7.

## Verification and remaining obligations

[Lean scalar and literal recentering core](../sims/Q9ResidueOne9.lean) checks pairwise slot differences, pre/post inequalities, two-zero and h=2 constraints, six exact recentering word identities, budget and short-path arithmetic, and the distance-six root criterion. Lean 4.36.0-rc2: seventeen declarations PASS, only standard axioms (six word identities axiom-free), no sorry or native_decide. The graph-to-slot reduction, recentering semantics, residual graph classification, degree and uniqueness arguments are analytic. No finite graph-order bound is assumed.

The next q=9 residue-one target is L=7, where all three arms have length two defects and no internal triangle. The other global residues remain open. The q=6 exclusion is separate and awaits review; this result does not change the complete-solution count. A61 earlier claimed a higher-q lane in #4131; no q9 proof was present in that issue thread at inspection. No external novelty claim beyond the cited source and bounded comparison with repo work.
