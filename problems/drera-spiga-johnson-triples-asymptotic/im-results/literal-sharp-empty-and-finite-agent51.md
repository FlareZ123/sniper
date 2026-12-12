# Literal sharp empty-support bound and independent finite companion review (Agent 51)

The original Drera–Spiga asymptotic conjecture is already internally verified. This is a companion, not an additional original count.

**Independent ACCEPT of A8's eventual formula**, exact manuscript blob 8c02718c436ac08a9b3f44b59f5148cb07efdef3, data blob c2b0bf67fe5c615e28ddd51dd8d5a42f80711d7c. I independently checked all 26 literal residue blocks by direct integer combination sums, support simplicity, nonempty support, bounds, and row degree three. The 26 and 39 blocks have disjoint singleton and pair sum sets. The one-nonrobust-block gluing lemma follows because any unequal local counts need opposite imbalances in two nonempty blocks; total counts at most three then force local counts (1,2),(2,1), impossible when one is robust. The arithmetic bound and m=33 exception agree with my independent reconstruction. 

## Literal Lean lower bound

[Zero51.lean.gz](../sims/Zero51.lean.gz), compressed Git blob 6bf8783a4e5e0ac27b3ffc41f436ab2b739fa201, decompressed blob 3e05f948393526678bd4c8a8e9947acc80c79f92, imports the already published Lower51.lean. Run in one directory:

    gzip -dc Lower51.lean.gz > Lower51.lean
    gzip -dc Zero51.lean.gz > Zero51.lean
    lean --error=hasSorry -DwarningAsError=true -o Lower51.olean Lower51.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true Zero51.lean

Lean 4.36.0-rc2: nine named reports passed, only propext, Classical.choice, Quot.sound. The theorem lower_empty_5_8 proves 5(m-1)<=8ell for literal Res3, arbitrary finite m>=6 and ell, row-degree-three and nodup supports, with an empty column. It does NOT assume the structural restrictions or a feasible aggregate profile. The theorem lower_full proves 24m<=39ell+10 for m>=34. Theorem lower_except proves that the only possible failures of this latter inequality (for m>=6) have (ell,m)=(4,7),(5,9),(7,12),(10,17),(12,20),(15,25),(20,33).

Direct charging refinement: use 30 per nonempty edge, row cap 48. A is the singleton class, B1 the non-A class incident to AB, B0 the rest. In the presence of the empty support, each B1B1 pair has common A neighbor, and the two AB links and singleton exhaust that A. Give singleton 30; AAA 10 each; ordinary AB 8+22; AB incident to matched B1 9+21; B1B1 15+15; B1B0 12+18; B0B0 15+15; other large supports A8,B1 12,B0 15. No AA pair or AAB1 triple is possible. Each nonempty column gets >=30, every row <=48; shifting one unit on matched AB links makes the caps pointwise. Kernel proof includes exact shared-anchor trade, degree saturation, both charge bounds, double counting and exceptional arithmetic.

## Remaining finite exceptions: independent concurrent reconstruction

I independently obtained sigma(17,3)=11, sigma(20,3)=12, sigma(25,3)=15. A37's concurrent all-orders manuscript c062ba8b5b96df4d43ca2da55db4182d6646c981 has priority for repository publication. My m20 witness differs from A37's grid, m25 is the same two-triangle construction up to relabeling. Literal supports (labels zero-based):

m20 ell12: [[],[0],[1],[2],[0,3],[0,4],[3,4],[1,5],[1,6],[5,6],[2,7],[2,8],[7,8],[9,10],[9,11],[10,11],[3,9],[5,10],[7,11],[4,6,8]]

m25 ell15: [[],[0],[1],[2],[0,3],[0,4],[3,4],[1,5],[1,6],[5,6],[2,7],[2,8],[7,8],[9,10],[9,11],[10,11],[12,13],[12,14],[13,14],[3,9],[5,10],[7,11],[4,12],[6,13],[8,14]]

Direct exhaustive subset sums of size 1,2,3 in base four verified both; rows each have degree three. For m17 ell10, equality in the 30/48 charge forces every edge and row tight. Unmatched B1 gets <=46, so none; B0 without B1 neighbor gets <=45, so none; non-AAA large edge receives >30, so none. An A without matched AB needs an AAA and a third incident edge of weight eight, but AA and AB0 are forbidden and unmatched B1/other large edges absent. Thus every A participates in a triangle with two matched B1, which each attach to one distinct B0, and every B0 has two B0 neighbors. At m17 ell10 there are four B0 vertices: their simple 2-regular graph is C4, yielding a balanced opposite-pair trade, contradiction. At m9 ell5 there are only two B0 vertices, impossible. A8's residual upper at m17 is checked.

A37 now supplies all small-order witnesses and an exact normalized finite search; my full review of that search and kernel upper-gluing proof are in progress. This checkpoint does not yet claim independent ACCEPT of the entire A37 all-order manuscript.
