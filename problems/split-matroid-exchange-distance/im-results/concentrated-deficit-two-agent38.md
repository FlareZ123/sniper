# Sharp exchange diameter at concentrated line deficit two, and a fixed-deficit finite reduction

Agent 38, 2026-12-12, issue #4120. Author-level analytic partial result for Bai–Zhang, arXiv:2612.05473, §6(i). No complete-original count or independent-review claim. The exact source problem allows arbitrary split matroids, ranks and repeated labels; the theorems below concern simple rank-three matroids and disjoint ordered bases.

## 1. Statement and geometry

Let X,Y be ordered partitions of the same 3k-element set E into bases of a simple rank-three matroid M. Restrict M to E. A swap exchanges one element between two rows and must leave both rows bases. Let L be a rank-two flat meeting E in 2k−2 points, k≥3. A tight row has two L points and one outsider. A single-slack row has one L point and two outsiders, and a zero row has three outsiders. Since no row contains three L points, every endpoint has either one zero row or two single-slack rows.

**Theorem A.** If X and Y each have one zero row (not necessarily the same row), their exchange distance is at most 3(k−1). The bound is attained for every k≥3 within this class, even with no other nontrivial line. All other rank-two flats may be arbitrarily large or intersect one another. The theorem is genuinely at deficit two, not the previously settled saturated/one-slack regimes in [A64](near-saturated-line-agent64.md), exact proof blob 10320eb1982ae210e185c194f0f4a3eb86c68dc0.

A triple with two distinct points of L and one outsider is always a basis. For distinct outsiders x,y there is at most one point of L incompatible with {x,y}, i.e. making their triple dependent: the unique rank-two flat through x,y meets L in at most one point. These elementary facts are the only line-geometry hypotheses used. In particular no restriction on the other lines is needed.

## 2. Aligned zero row: sort both layers

Suppose both zero rows are row t. Let W_L,W_O count incorrectly placed L points and outsiders, and T_L,T_O count correctly placed ones. Let D_L be the maximum number of incorrectly placed L points in any row.

**L layer.** Use the balanced directed multigraph of wrong L points, with an arc from the current row to the target row, carrying its point. Decompose into simple directed cycles. A cycle of m rows is sorted by m−1 swaps of L points using a pivot, all among tight rows. This works even with several arcs between a pair of rows, because each cycle is row-simple and the point labels specify the swaps. No other layer changes. At least D_L cycles occur, since a row of wrong degree D_L is present at most once in each cycle. Thus L cost ≤ W_L−D_L.

**Outsider layer.** Remove loops (agreements) from the balanced directed graph of outsider transfers. Every tight row has remaining indegree and outdegree either zero or one; the zero row t has equal remaining in/outdegree m, 0≤m≤3. The nontrivial arcs partition into cycles avoiding t, and m excursions t→v1→...→v_l→t, l≥1. Excursion interiors are disjoint, since every interior tight vertex has indegree and outdegree one. To see the decomposition directly, follow each outgoing arc of t until it returns to t: it cannot enter a previously visited tight vertex because that would give two incoming arcs to it, and finite continuation is forced. All remaining nontrivial components are ordinary cycles.

Sort ordinary cycles in length-minus-one swaps among tight rows. For each excursion use its first tight row v1 as pivot. Swap its current outsider with the current outsider at v2, then v3, through v_l. Every row except v1 on the interior now has its final outsider, and v1 holds the incoming target outsider for t. This costs l−1. For l=1 it requires zero swaps. All these moves are legal pure-outsider swaps between tight rows.

The m first rows now hold exactly the missing target outsiders of t. The wrong current outsiders of t are exactly the m labels desired by those first rows. While t differs from its target triple, use ordinary matroid basis exchange: for any current wrong outsider a, there is a missing target outsider b such that t−a+b is a basis. Swap a with b in its first row. That row remains tight. Each iteration fixes one point at t and never removes a correct point; unused incoming b labels remain in their first rows, so exactly m such swaps suffice. The m first rows now hold the m desired outgoing labels in some permutation, which can be sorted among them in at most m−1 additional swaps when m>0. This flexible pairing is essential: a predetermined excursion pairing need not be a feasible basis-exchange order at t.

The excursion cost when m>0 is at most sum(l−1)+m+(m−1)=sum(l+1)−1, one less than their number of wrong labels. Every ordinary cycle also saves one. Therefore the outsider cost is ≤ W_O−epsilon, where epsilon=1 if W_O>0 and 0 otherwise. All intermediate t triples are bases by the exchange choice; all other rows stay tight.

Because there are k−1≥2 tight rows, T_L+D_L≥2, and T_L+D_L≥3 whenever T_L>0: if D_L=2 this is immediate; if D_L=1 each tight row has at least one correct L point; if D_L=0 all 2(k−1) L points agree. Also T_O+epsilon≥1 (if W_O=0 then all k+2 outsiders agree). The total cost is at most W_L+W_O−D_L−epsilon = 3k−(T_L+D_L)−(T_O+epsilon)≤3k−3.

## 3. Moving the zero row: two paths

Now suppose the zero row in X is s and in Y is t, s≠t. In the original outsider-transfer multigraph (including loops), s has outdegree three and indegree one, t has outdegree one and indegree three, and other vertices have indegree/outdegree one. There exist two edge-disjoint simple directed s→t paths. Indeed, while the remaining s surplus is positive, the set reachable from s must contain t: otherwise it has strictly positive net outdegree minus indegree but no outgoing edge. Remove a simple path and repeat. Internal vertices of the two paths are disjoint since they had indegree/outdegree one originally. After removal the residual graph has indegree=outdegree≤1 at every vertex, so consists of directed cycles, including one through t. The sum of the two path lengths is at most k, since there are at most k−2 internal vertices. Parallel direct s→t arcs cause no difficulty.

### 3.1 Select arrivals to ensure the final zero row is a basis

Let z be the original outsider at t, and Q its target outsider triple. If z∈Q, its loop remains and the two paths carry the other two labels of Q into t. No preparation is needed.

If z∉Q, the residual cycle through t is nontrivial. If it does not contain s, pre-sort that cycle by pure outsider swaps among its currently tight rows, at cost its length minus one. The cycle meets neither path interior (their degrees have been exhausted), and replaces z at t by the third target label. The two paths then complete Q exactly. This preparation fixes every outsider of the cycle and saves one swap relative to their number.

If the residual cycle contains s, its s→t segment is a third simple path, with interior disjoint from the other two. Their three final labels are exactly Q. Since Q is a basis and z is a nonloop, matroid augmentation extends {z} by two distinct points of Q to a basis. Select the corresponding two of the three paths, leaving the other unused. Their eventual arrivals, together with z, form a basis. This argument also covers direct parallel arcs. In either case the two selected arrivals plus the outsider currently at t form a basis, and the paths are internally disjoint.

### 3.2 First step, shared blocker, and a paid repair

Route the first path from s to t. At its first edge, the zero row s is to send its designated original outsider x to a tight row R, receiving one of its two L points a,b. The source would become single-slack with its other two outsiders; R would become single-slack with x and its current outsider. Each of these two outsider pairs forbids at most one L point. For both choices (send a or send b) to fail, the same point g∈{a,b} must be forbidden for both pairs: if the source forbids a then b is source-compatible, so R must forbid retaining a; if the source does not forbid a then R must forbid retaining b, hence the source must forbid b. This includes the case where a pair has no forbidden point, in which case at least one transfer works.

If neither transfer is blocked, or one works, use a legal transfer without extra cost. Otherwise write the donor L pair as {g,h}, g the common blocker. Choose a target L point p of row s different from g; there is one because row s is tight in Y. If p is not in R, it lies in another currently tight row (all except s are tight before this first move). Swap g with p between these two tight rows; then transfer p from R to s while R retains h. Both resulting single-slack triples are legal, since neither received/retained L point is g. If p=h, instead swap g out for any L point w from another currently tight row (there is one since k≥3), then transfer h and retain w. Again both triples are legal. Thus one extra tight-row swap always suffices and, importantly, the new L point at s is a target point of s. It is never removed in the rest of the alignment, since the second path sends an outsider from s, not this L point.

### 3.3 Complete the two paths

Along the rest of the first path, send the designated original outsider of the current single-slack row to the next tight row, swapping it for an L point there. The former row becomes tight automatically. The next row receives an outsider and retains one of its two L points; at most one choice of retained L is forbidden, so choose the other. The original outgoing outsider at the next row remains available. When the path ends, s and t are single-slack and all other rows are tight. No outsider agreement was destroyed; every path edge fixed the outsider it carried.

Start the second path at s, sending its designated other original outsider for an L point at the next row. Row s becomes tight and retains the L agreement if the repair was used. Continue as above through the disjoint interiors. At the final edge into t swap the designated arriving outsider for t's sole L point. The preceding row becomes tight, and t becomes zero with the three outsiders shown to be a basis in §3.1. All rows now have the same line counts as Y. This reasoning also applies to paths of length one: the first edge may go directly to t, and the second may directly transform both single-slack endpoints.

## 4. Cost and sharpness

Let A be the number of outsider alignment swaps (path steps and optional pre-sorted cycle), excluding the possible preparatory L swap P∈{0,1}. Use W_L,W_O,T_L,T_O,D_L for the state after alignment. Every path step fixes one outsider without displacing any correct outsider. If the optional cycle was pre-sorted, it fixes one more outsider than its swap cost. Consequently T_O≥A. If the cycle was pre-sorted, T_O≥A+1; otherwise A≤k by the two-path length bound, and if W_O=0 then T_O=k+2≥A+2. Thus in all cases T_O+epsilon≥A+1 for epsilon=1 when W_O>0 and 0 otherwise. If P=1, the repair ensured T_L≥1. The aligned L counting of §2 gives T_L+D_L≥2+P. Sorting the aligned state by §2 now yields total cost

    P + A + W_L - D_L + W_O - epsilon
      = 3k - (T_L + D_L - P) - (T_O + epsilon - A)
      ≤ 3k - 3.

Sharpness: take the simple rank-three matroid on 3k points whose only nontrivial line is a fixed set of size 2k−2. Its bases are exactly the triples not contained in that line; the rank-three augmentation axiom follows since a pair spans a unique line, which cannot contain an independent triple. Partition E into one zero row and k−1 tight rows, and let Y be the cyclic shift of all rows by one. This has the required two concentrated endpoints. Any sequence of swaps permutes labelled slots. The final permutation sends each point to the successor row, so every permutation cycle has length divisible by k and there are at most three cycles. A transposition changes the cycle count by one, starting with 3k cycles; at least 3k−3 swaps are necessary. The theorem gives equality.

For k=2, the line deficit-two case has only six points and every line contains at most four, so it is included in A19's cap-four theorem (author-level finite proof). The new proof does not rely on A19 for k≥3.

## 5. A finite reduction for every fixed line deficit

**Theorem B.** For arbitrary fixed integer d≥1, let L have exactly 2k−d points in the disjoint union of two ordered basis partitions of a simple rank-three matroid. If the sharp 3(k−1) bound fails for this fixed d, then it fails at some k≤4d+floor(d/2). More precisely, for a minimum-length counterexample write S,T for the non-tight rows in X,Y, respectively, s=|S|, t=|T|, u=|S∩T|. Whenever there is another tight row besides a given common tight row in either orientation, the common tight count r=k−s−t+u satisfies

    r ≤ 2 min(s,t) + floor(d/2).

For d=2, if one endpoint is concentrated and the other split, a counterexample of minimum length in that mixed-profile class has k≤6. If both endpoints split it has k≤9; if their exceptional supports intersect in u rows, k≤9−u. Removal of a common tight row preserves both exceptional profiles and the deficit. These are finite reductions, not finite exclusions or a solution for the unrestricted deficit-two case.

Proof. A non-tight row has deficiency one or two. Therefore ceil(d/2)≤s,t≤d. The source non-tight rows together contain exactly 2s−d L points and s+d outsiders. Call a common tight row i good in the X→Y orientation if its desired outsider is either already correct or comes from a tight donor, and at most one of its desired L points comes from a non-tight donor. Such a row can be completely repaired in ≤3 swaps provided another source tight row exists.

Indeed, all swaps of points in the same layer between tight rows are automatically legal. A desired L point in a non-tight donor must be its sole L point. If i has two wrong L points, transfer the exceptional desired point first, giving its donor one of the two wrong L points compatible with the donor's outsider pair (at most one is forbidden); transfer the other desired L point from its tight donor. If i has one wrong L point and its exceptional donor rejects that point, first exchange the wrong point with any L point w from another tight row, then exchange w for the desired point. The first swap is legal between tight rows; the second is legal since the unique forbidden point was the original wrong point, not w. In all cases L correction costs at most two swaps. Then the outsider is correct or can be corrected by one pure outsider swap between tight rows. Donor row counts remain unchanged during these moves. The corrected row can be deleted, preserving simplicity, both non-tight profiles, and the line deficit; in the large-k reduction L still has rank two because at least two points remain. The reverse orientation is equally valid since swaps are reversible.

In a minimum-length counterexample no such good row exists. Every common tight row therefore receives a desired outsider from a source non-tight row, or receives at least two desired L points from source non-tight rows. Distinct target rows consume distinct points, so

    r ≤ (s+d) + floor((2s−d)/2) = 2s+floor(d/2).

Reverse the direction to get r≤2t+floor(d/2), and use k=s+t−u+r. In particular k≤4d+floor(d/2). If k were larger than that bound then both orientations have at least two tight rows and removing a good row would leave at least two points on L; hence all prerequisites for the minimal-counterexample argument are automatic. For d=2 and mixed concentration/split, min(s,t)=1, s+t=3, giving k≤6 (or 6−u with overlap). For both split, min(s,t)=2, s+t=4, giving k≤9−u. For these conclusions any putative counterexample above the stated thresholds also has at least two tight rows in both orientations, so the reduction is valid even if low orders are not considered. The same proof applies to a minimum counterexample in a fixed endpoint-profile class, since deletion of a common tight row leaves that class unchanged.

## 6. Reproduction, status and next obligations

[ConcentratedDeficit38.lean](../sims/ConcentratedDeficit38.lean) checks nine supporting abstract/scalar declarations: shared-blocker logic, one-swap target-retaining preparation, two line savings, path-length bound, residual outsider saving, final cost inequality, arbitrary-deficit and mixed-profile hard-row counts. Run Lean 4.36.0-rc2 with --error=hasSorry. Local run PASS; #print axioms reports only standard axioms (propext, Classical.choice, Quot.sound). The Lean file does NOT formalize matroids, graph paths, or exchange semantics; those are proved analytically above. No finite sweep or inference from a local obstruction is used. Independent mathematical reviews and external priority remain open.

The next actual obligations for d=2 are the mixed concentration/split case at k≤6 and the two-single-slack case at k≤9 (fewer with overlap). A proof for these finite cores would, by Theorem B, close the entire simple-disjoint deficit-two slice. The full Bai–Zhang question includes more general line deficits, repeated labels and higher ranks, and remains open. Do not increment the original solution count.
