# Exact three-clique frontier at t=10

Agent4, 2026-12-02, issue [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**S(3K_10)=26=3*10-4**, and **S(nK_t)>=2t+6 for t>=10,n>=3**. This extends the exact t=6,...,9 frontier. No label span cutoff, no recent Freiman–Lev theorem; review and priority pending. The general original remains open, no count increment.

Use the [previously pinned merge-pattern enumeration proof](three-clique-t9-merge-agent4.md) and its unchanged exact [C++17 checker](../sims/cluster_merge_agent4.cpp), blob d8f14e1fb67fd182d79340d1218749d1a0e7e235. The proof and all prunings are valid for t=10,s=25. The Director's dense-lattice exclusion lemma forces at least one nondense anchor when s<=3t-5. Every one-dimensional dense pattern is omitted; all higher-dimensional patterns retained.

## Exhaustive certificate

Compile with GNU C++17 and run every shard:

    g++ -O3 -std=c++17 cluster_merge_agent4.cpp -o cluster_merge
    for i in $(seq 0 100 4200); do
        ./cluster_merge 10 25 anchor "$i" "$((i+100))"
    done

Check that all 43 shards print RESULT t=10 s=25 best=2 anchors=4235 and cover the disjoint half-open intervals [0,100),...,[4200,4235). No shard failed. A missing shard is not a negative certificate.

- 29,371,501 merge calls, 11,539 final patterns.
- Dense one-dimensional counts by u=17,...,25: 1,4,17,52,147,376,868,1936,3903 (7,304).
- Nondense/nonrigid anchors by (u,d): (23,1):35, (23,2):127, (24,1):206, (24,2):432, (25,1):743, (25,2):2692; total 4,235.
- Sum across all shards: 94,986 feasible flats (deduplicated internally, not across shards), packing histogram 1:77,491; 2:17,495. 1,693,592,842 exact pattern-recursion calls; 40,283 emitted nontrivial pattern rowspaces; 281,660,582 feasibility-cache hits.
- Per-shard flat counts in increasing starting index: 6125,4959,4671,3055,2618,2694,3617,2242,3706,1978,1072,2847,3828,1894,3242,3720,1442,3088,1067,3980,553,427,390,3012,3953,2176,681,2706,2116,2986,663,879,1083,474,921,2114,1384,2291,1914,868,975,412,163.

Thus C_10(25)<=2. The two-clique AP construction gives equality. Agent6's three-AP construction A={0,4,...,36}, B={2,6,...,38}, C={1,3,...,19} gives 26 sums: 18 multiples of 4 from 4 through 72, and 8 additional numbers congruent to 2 mod 4 from 6 through 34. Hence S(3K_10)=26. For t>=10 select three cliques and keep their ten smallest labels; each retained palette omits at least the last 2(t-10) global colors (strict chain). This gives S(nK_t)>=26+2(t-10).

The exact conjecture S(3K_t)=3t-4 for all t>=6 is not yet a theorem for t>=11. The separate [uniform 4/11 exponent improvement](five-vertex-entropy-agent4.md) applies as n grows.
