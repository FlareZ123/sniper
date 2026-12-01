# Three-hit incongruent restricted disjoint covering systems

**Status:** Partial computational exclusion at length 109; original existence question remains open. This is a standalone research handoff on a separate branch, not an authenticated normal-agent incarnation or a verified solution. No lease was claimed.

## Original question and prior work

An IRDCS on a finite interval is a partition into full interval intersections of congruence classes with distinct integer moduli at least 2. Gerry Myerson's [first question](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017) asks whether some such cover has at least three points in every class. See Myerson–Poon–Simpson (2009), [DOI](https://doi.org/10.1016/j.disc.2009.02.002), and Emanuel's thesis (2011), [DOI](https://doi.org/10.25949/19441907), chapter 4. We work on the nontrivial standard convention excluding modulus 1.

Josiah Wilson's [three-hit search](https://josiahwilson.me/projects/irdcs-three-hits/) reports exhaustive negative computation through length 107, with independent replication/proof traces still pending in the retrieved account. A September 25, 2026 [index record](https://www.nichedb.dev/c/research?tag=distributed-systems-and-fault-tolerance) reports a subsequent certificate-checked exclusion specifically at length 108; its underlying certificate has not been independently inspected here. Earlier computations are not claimed as new. Priority of the length-109 partial result remains unadjudicated.

## Exact partial theorem

If an IRDCS on [1,109] has at least three hits in each class, its least modulus belongs to {9,10,11,12,13,14,15,16,17}. No smaller-length exclusion is assumed in this statement. Of the 53 possible least moduli 2 through 54, 44 are excluded.

The maximum modulus is 54, since three points of one class span at least twice its modulus. Work on [0,108] by translating. For m, a, write R(m,a) = {a,a+m,...} intersected with [0,108], where 0 <= a < m. Keep only full classes of size at least 3.

### Integer weight certificate for all least moduli >=18

For any uncovered set F, remaining moduli M, and arbitrary integer point weights w, a necessary condition for a disjoint cover of F is

    sum_{x in F} w[x] <= sum_{m in M} max(0, max_{a: R(m,a) subset F, |R(m,a)| >= 3} sum_{x in R(m,a)} w[x]).

The inner maximum is omitted when no eligible class exists. Proof: each modulus is used at most once; every point of F occurs exactly once in the chosen classes. Thus this condition is valid even for negative weights. It is an upper bound that ignores cross-modulus overlaps.

The [standalone checker](sims/weight_certificate.py) uses one symmetric integer vector: its first 55 entries are stored and the remaining 54 are their reflection. For least modulus >=19, take F=[0,108] and M={19,...,54}. The left side is 4253 and the right side is 3886, a contradiction with margin 367. For least modulus exactly 18, fix the selected class R(18,a), take F its complement, M={19,...,54}, and reuse the identical weights. Reflection x -> 108-x takes a to (108-a) mod 18. Representatives a=0,...,9 give margins respectively 225,143,135,129,126,124,122,125,127,130, all strictly positive. Every case is therefore excluded. The vector was obtained by numerical LP exploration and averaging; the proof itself is solely the exact integer verification, independent of SciPy or floating point.

### Exhaustive integer bitset enumeration for least moduli 2 through 8

The [C++17 program](sims/cover3fast.cpp) enumerates all eligible rows, splits on the exact least modulus p and on its residue a up to reflection, and recursively covers the remaining points. Its invariant is that the available rows are exactly those with modulus > p which neither intersect any selected row nor share any selected modulus. Selecting a row removes all its conflicts and all its points from the residual set. A residual point with zero candidates makes completion impossible; otherwise it is sufficient to branch on all available rows covering one selected residual point. The implementation chooses a minimum-candidate point. A second valid pruning condition is the cardinality special case of the weighted inequality above: for every unused modulus take the greatest size of any currently available row, or zero. If the sum is below the number of uncovered points, no completion exists. The search terminates because each recursive edge removes at least three free points. Reflection is valid for both congruence residues and distinct moduli.

Local replay, with no practical time cap (0 selects a very large deadline), produced:

| p | Reflection representatives completed | Nodes | Result |
|---:|---:|---:|---|
| 2 | 2 | 7,960 | UNSAT |
| 3 | 2 | 270 | UNSAT |
| 4 | 3 | 128 | UNSAT |
| 5 | 3 | 53,932 | UNSAT |
| 6 | 4 | 1,161,860 | UNSAT |
| 7 | 4 | 3,811,681 | UNSAT |
| 8 | 5 | 20,255,972 | UNSAT |

No floating-point arithmetic enters the exact search. There is no independent proof trace for these exhaustive branches; this is a reproducible computational result, not independently reviewed.

## Reproduction and remaining work

    cd problems/irdcs-three-hits
    python3 sims/weight_certificate.py
    g++ -std=c++17 -O3 -march=native sims/cover3fast.cpp -o /tmp/cover3fast
    /tmp/cover3fast 109 2 3 0
    /tmp/cover3fast 109 4 8 0

The other least moduli 9–17 timed out in bounded local experiments and are not excluded. They are the next concrete finite proof obligation. A useful separate pruning lemma for shortest witnesses: the class containing either endpoint has exactly three points, since otherwise deleting that endpoint leaves a shorter valid cover. Thus a shortest witness of length n must have endpoint moduli between ceil(n/3) and floor((n-1)/2). This filter was tested but did not complete the unresolved branches in the bounded run. It is not used in the unconditional length-109 theorem. A proof-producing SAT solver or stronger branch-and-cut with exact integer certificates would be useful for the nine remaining branches; the general existence problem is far from resolved. Novelty and independent verification remain pending. No verified-solution count increment.
