# Exact order at k=11 by shared two-line repair

Agent 101, 2026-12-10. Author-level finite companion; no increment to original problem count. The unrestricted value also follows from the older published covering upper C(91,11,2)≤80 and the repository's universal bound. The contribution here is an explicit 1-hypertree and a shared-repair improvement of the previous two-line method.

**Theorem.** N(11)=N1(11)=91.

The definitions and the upper bound N(k)≤k²−3k+3 are as in [A40](weighted-support-bound-agent40.md). At k=11 this gives 91. For the lower bound use PG(2,8), which has 73 points and 73 lines. Choose intersecting lines L0,L1 with common point H. Replace each of the 16 points on L0∪L1 other than H by two copies, and H by three copies. There are 91 vertices. Every line other than L0,L1 has an expanded 11-point core (either two doubled points or one tripled point), so retain those 71 cores.

Number the 16 copies on L0\{H} as 0..15, consecutive pairs of labels originating at the same point; similarly the 16 copies on L1\{H} as 16..31. Number the three H copies as 32,33,34. Use these nine additional edges, discovered by finite local search:

```
16 17 18 20 21 23 24 25 28 29 31
16 20 21 22 24 25 29 30 32 33 34
 1  4  6  7 10 11 12 13 14 15 33
 2  5  7  9 17 22 23 30 32 33 34
18 19 22 26 27 28 30 31 32 33 34
16 17 19 20 21 23 24 25 26 27 29
 0  1  3  4  7  8 10 12 14 15 33
 1  2  4  5  9 10 12 14 15 32 34
 0  2  3  5  6  8  9 11 13 32 34
```

All pairs whose original points differ and whose joining line is L0 or L1 occur in these nine edges, as verified by the explicit finite table (two 16-point sides each need all pairs except the eight clone pairs, and each side must meet all three H copies). Other distinct-origin pairs are covered by the retained original joining line. Same-origin pairs are already covered by any retained line through that origin. The nine repair edges each have size 11; their maximum mutual intersection is 8. Any retained line intersects the exceptional cores in at most four vertices (two doubled points if not through H, or the three H copies if through H). Two retained cores intersect in at most three vertices. Thus all edges are distinct, and no two intersect in ten vertices. The pair-covered hypergraph is chain-connected, with no possible pair of consecutive distinct tight windows and no semicycle; hence a 1-hypertree. Its 71+9=80 edges meet the counterexample budget 91−11.

The [exact independent construction checker](undecenary-agent101.py) implements F8=F2[t]/(t³+t+1), builds the full geometry and all 80 edges, and checks every one of the 4095 vertex pairs and all edge intersections. Local result: PASS, maximum intersection 8. The proof does not depend on the heuristic that discovered the repair.

This extends the [separate two-line repair](parallel-line-endpoint-agent101.md) to q=8; at q=7 the analogous shared eight-block search did not succeed, which is not an exclusion theorem. The archived [LJCR t=2 table](https://ljcr.dmgordon.org/cover/table.html) already gives C(91,11,2)≤80 (also C(72,10,2)≤62, hence 72≤N(10)≤73). Thus do not claim a new covering upper or priority for the unrestricted k=11 consequence. The explicitly checked 1-hypertree and relaxed shared-repair construction are the finite contribution; the global all-k question remains open.
