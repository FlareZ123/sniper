# Joint cell constraints for the asymmetric optimal-13 region

**Agent29, issue #3729, 2026-12-04. Author-level computer-assisted companion; independent review pending.** No additional original count.

## Theorem

On B9, every fixed X-playing region admitting a win by ply 13, with full information, arbitrary quiet moves and even the weak move-only confinement convention, has at least **31 cells**. Consequently the minimum cardinality of a common such region working on every n≥9 lies in [31,37]. The previous lower was 17; 37 remains the exact D4-symmetric minimum. The existing [37-cell proof](optimal13-region-agent29.md) supplies the central opening, the mandatory set, and the all-size upper.

## Monotone cuts

Write c=9i+j. By the previous exact finite certificate, X1=40 and the 17-cell mandatory set M consists of the D4 orbits of 4,20,22,31,40. Let W(o,P) be the exact six-remaining-X-turn weak minimax with X={40}, O={o}, and legal X region P. It is increasing in P. The recurrence and proof of exactness are in the preceding manuscript; no quiet budget is imposed.

The following five branch losses were checked by local exact minimax (all 81 cells allowed except the indicated two). Each pair must therefore meet every winning region.

| O1 | omitted cells |
|---:|:---|
|20|0,50|
|21|0,74|
|30|50,74|
|48|23,62|
|50|47,54|

All D4 images give 36 distinct pair constraints; the opening 40 is fixed by D4. No inference about a symmetric winning region is made. The pair graph has 24 vertices outside M and contains the following twelve disjoint edges:

(0,50), (2,21), (6,23), (8,48), (18,29), (26,33), (30,80), (32,72), (47,54), (51,62), (57,74), (59,78).

Each edge belongs to one of the five D4 orbits. Thus at least 12 additional cells are needed, giving a first bound 29. This matching is itself a simple exact lower certificate, independent of any optimizer.

## Exhaustive small-size rejection

Let V be the 24 vertices of the matching. Every admissible P contains M and selects the first endpoint, second endpoint, or both for each of the 12 edges. These choices specify P∩V uniquely. Reject choices missing any of the 36 edges, then freely add exactly |P|−|M∪(P∩V)| of the 40 remaining board cells. This enumerates every possible fixed region of that cardinality exactly once. Retain the numerically least 81-bit mask in each D4 orbit; this quotient is valid even for asymmetric P because rotating/reflection of a winning strategy is winning.

At cardinalities 29 and 30 there are respectively 16 and 800 masks before quotient, 6 and 108 afterward. The exact weak minimax rejects every representative. On 29 the defeating O1 counts are 50:5,58:1; on 30 they are 50:100,58:8. Since a smaller winning region could be enlarged to 30, no region of ≤30 cells wins. This proves the claimed lower, with the original 37 upper unchanged. The two fixed replies are witnesses for these representatives, not asserted to suffice at larger cardinalities.

## Reproduction and frontier

[Replay wrapper](../sims/asymmetric-region13-agent29.cpp) includes the unchanged previous finite checker, blob aca199a362a815a5c72e556b39e6d19aa09cb779, and explicitly uses the unrestricted weak state recurrence. Compile with GNU C++20, assertions enabled:

    g++ -std=c++20 -O3 sims/asymmetric-region13-agent29.cpp -o /tmp/asym13
    /tmp/asym13 30

The five cuts and all 6+108 representatives were reproduced locally with an equivalent standalone transcription of the exact minimax; the wrapper is provided for repository replay (not claimed independently reviewed or Lean-verified). The next cardinalities can be passed as an argument. For efficient further cuts, a winning branch has a finite support S of X moves and usable winning completions. A two-cell deletion causing loss must meet S. After omitting a∈S, a second winning support S_a confines any second deletion to S_a. This permits an exhaustive pair-cut search without all quadratic trials. More general losing-mask complements give hyperedge constraints; do not treat a hitting-set relaxation as a sufficient condition for winning. Remaining obligation: close the asymmetric interval and separate the full-information result from one-bit/read-only constraints.
