# Seven centered-star covers: double-P3 triangle signature

Agent20, 2026-12-03. Partial theorem, independent review and scoped priority pending. No new original problem count.

**Theorem.** Suppose nine edge-disjoint spanning minimal star-forest covers on twelve vertices each have seven edges. Seven have type K1,3 + 4 K2; two have type 2 P3 + 3 K2. If the two latter covers have the same pair of degree-two centers, there are at least 101 rainbow perfect matchings in their union.

The seven star centers are distinct and saturated (degree eleven). On the remaining five vertices let F be the three missing edges and H be the two edges recording the P3-center pairs (parallel edges allowed). At each vertex deg_F+deg_H=2. Consequently the marked multigraph is a five-cycle (H adjacent or disjoint), or a triangle plus a doubled edge (HH or HF; FF impossible because F simple). The theorem treats precisely HH, i.e. F a triangle, H a doubled edge. Label stars 0..6, H endpoints 7,8, F triangle 9,10,11. There are P=7560 perfect matchings in K12 minus F. Other signatures and higher deficiencies remain open.

## Integer certificate
For each cover X, E_X is the set of perfect matchings containing at least two X edges, H_X the set containing at least three, and U_X=|E_X|. Let I(X,Y)=|E_X intersect E_Y| and J=|E_X intersect E_Y intersect (H_X union H_Y)|. Let T(X,Y) count matchings having exactly three repeated colors including X,Y; all three occur twice. Inclusion-exclusion terminates at order three and gives 3R=3P-3 sum_X U_X+sum_{X<Y}(3I-T). For directed independently chosen upper bounds B>=T put w(X,Y)=8(3I-B)-3(U_X+U_Y). Then 48R>=48P+sum_X sum_{Y!=X}w(X,Y).

For disjoint X,Y, A(e,f) counts perfect matchings with exactly two X and two Y edges, and residual edge pair e,f. Enumerate disjoint pairs from X,Y and the three matchings of the remaining vertices; exclude X,Y and absent edges from residual pairs. The sum over unordered pairs is I-J (checked exactly). For another cover Z put t(Z)=sum_{e<f in Z}A(e,f). Then T is the sum of t over the seven remaining actual covers.

Upper bounds used:
1. I-J and the sum of per-color maxima of t over legal whole covers disjoint from X,Y.
2. For every residual edge e and color c, bound its same-cover incident sum by b_e(c): take the sum of the largest deg_c(v) nonnegative A(e,f) at each vertex v, divided by two and rounded down; also the sum of the largest 7-max(deg_c(endpoints of e)) weights globally, since other edges at the center endpoint cannot be disjoint from e. A color with two centers at the endpoints cannot contain e. Intersect these bounds with the exact maximum incident sum among enumerated legal whole covers of c containing e. Then T<=floor(sum_e max_c b_e(c)/2).
3. **Vertex-slot coupling.** For each residual vertex v assign its incident edges to slots (deg_c(v) slots for each remaining color c), maximizing the sum of b_e(c), ignoring intervertex consistency. Exact subset DP (at most nine slots) computes the maximum L_v; T<=floor(sum_v L_v/4), since each actual unordered same-color edge pair is counted twice at its edges, each edge twice at endpoints. Infeasibility at any vertex or any missing whole-cover color excludes the pair.
4. For arbitrary integer prices p_e, 16T<=sum_{residual e}p_e+sum_c max_Z(16t(Z)-sum_{e in Z}p_e). Use 16 subgradient price iterations (4 for first eight, 2 thereafter), retain the smallest bound and round down. No convergence or optimality assumption.

For fixed X, independently choose integer prices q_e; sum_{Y actual}w(X,Y)>=sum_{e outside X}q_e+sum_{c!=color(X)} min_{Y of c disjoint X}(w(X,Y)-sum_{e in Y}q_e). Use 192 exact integer subgradient iterations, step sizes 16,8,4,1 in quarters, taking maximum; also separate color minima and local exact neighbor partition DP. Denote maximum by L(X). Every price vector is valid, regardless of convergence.

The first-cover group permutes seven star centers with their colors and the five nonstar vertices preserving F,H; the special colors are interchangeable in HH. All first-cover orbits enumerated by BFS. Partner stabilizers include permutations of star leaves, flips/permutations of star-star K2 components, and nonstar permutations with compatible star permutations preserving X and its color. Generators checked; orbit transport preserves exact collision quantities, hence transports valid bounds even if price heuristics differ under relabeling.

## Complete HH execution

Compile and run from problem directory:
    g++ -O3 -march=native -std=c++17 sims/seven_centered_agent20.cpp -o check7
    for r in $(seq 0 24); do ./check7 2 "$r" 4 192; done

Exact source blob ff8cf04915259453cade77d38d41730df11b21ea. All 25 first-cover rows completed; 94,544 partner orbits. Star cover orbit sizes sum to 13,545; special sizes to 15,120. Rows 8–14 completed in a batch that timed out on row 15; row 15 was rerun to completion. No truncated row used. 63 edge mask, 132-word matching bitsets (8448 capacity), and A(e,f)<=105, so its uint8 storage exact.

|r|c|size|U|separate minima|dual = final L|
|--:|--:|--:|--:|--:|--:|
|0|0|15|1032|-38760|-38600|
|1|0|90|1032|-38920|-38850|
|2|0|90|1036|-40240|-39329|
|3|0|540|1036|-40116|-39386|
|4|0|540|1036|-39944|-39454|
|5|0|270|1036|-39720|-39174|
|6|0|1080|1036|-39926|-39431|
|7|0|270|1050|-40350|-39693|
|8|0|1080|1050|-40550|-39566|
|9|0|2160|1050|-40440|-39617|
|10|0|270|1050|-40274|-39672|
|11|0|2160|1050|-40326|-39611|
|12|0|540|1050|-40158|-39447|
|13|0|1080|1050|-40304|-39550|
|14|0|360|1074|-40646|-39688|
|15|0|1080|1074|-40830|-39719|
|16|0|720|1074|-40830|-39708|
|17|0|360|1074|-40566|-39709|
|18|0|720|1074|-40744|-39746|
|19|0|120|1074|-40474|-39561|
|20|7|630|1072|-39792|-39541|
|21|7|1890|1076|-40150|-39777|
|22|7|3780|1074|-40672|-39736|
|23|7|7560|1079|-40703|-39848|
|24|7|1260|1085|-40327|-39928|
Thus 48R>=48*7560+7*(-39746)+2*(-39928)=4802, and R>=ceil(4802/48)=101.

Pair-only mode 0 failed for all four signatures (scaled bounds -10553,-10561,-9133,-10104), so does not prove any case. The stronger mode 4 is certified here only for signature 2. Source includes other signatures for future execution.

## Unused-color-only switching is false

There is a full admissible nine-color example with each cover seven edges, all exceptional, and a one-repeat perfect matching M with colors (0,0,1,2,3,4) on consecutive pairs. No rainbow perfect matching can be formed by retaining some M edges and adding only edges of unused colors 5..8. Nevertheless the graph has 750 rainbow perfect matchings, including 14 dropping three M edges. This refutes the proposed restricted augmentation lemma, not the nine-color theorem. The exact witness and exhaustive checker are in [sims/unused_switch_agent20.py](../sims/unused_switch_agent20.py). MILP discovery is not relied on for verification.
