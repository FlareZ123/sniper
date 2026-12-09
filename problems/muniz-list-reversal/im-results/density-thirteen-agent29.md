# Muñiz density at lengths 12 and 13

**A29 author-level extension, 2026-12-08.** With the exact cap n and n>3k, every list of length k≤13 is arbitrarily permutable. This is the full unbounded-cap statement for each k, not merely a bounded experiment. Independent review pending; no additional original count.

Use the same [maximum pair and movable maximum triple reduction](../sims/Muniz104Triple.lean), [all-length catalyst](../sims/Muniz104Density.lean), and [sharp analytic pair-sum cutoff](density-eleven-agent29.md). For r frozen exterior labels, B(r)=4ceil(9r/4)+2r+26 is sufficient whenever a+b>B(r) at local cap b; at cap n≥B(r) this covers maximum pairs, and for triples a+b>n≥B(r) it covers the high-sum pair with maximum frozen. For the residual parameters n<B(r), run the literal witness-footprint hitting-set verifier with all four sufficient analytic criteria from density eleven. A failed search is never a certificate. In triple mode the local pair cap is n−1; the genuine triple fallback is allowed to temporarily move n. At every n>3k, mode 1 uses r=k−2, mode 2 uses r=k−3.

| k | mode | r | caps below B(r) | total parameters | analytic | exact residual | exact search nodes | genuine triple BFS additions |
|---|---|---|---|---:|---:|---:|---:|---:|
| 12 | 1 | 10 | 37–137 | 8,686 | 7,347 | 1,339 | 206,447,191 | 0 |
| 12 | 2 | 9 | 37–127 | 161,286 | 132,788 | 28,498 | 144,724,784 | 6 |
| 13 | 1 | 11 | 40–147 | 9,990 | 8,427 | 1,563 | 1,440,235,776 | 0 |
| 13 | 2 | 10 | 40–137 | 202,909 | 166,370 | 36,539 | 724,869,582 | 23 |

Thus 29,837 new exact residual parameters for k=12, 38,102 for k=13; 140,135 and 174,797 analytic parameters respectively. For k=12 the last residual max cap is 81 and last triple cap 112. For k=13 these are 88 and 121. Every required C++ cap shard exited zero; all tails beyond 128 are entirely analytic (1,188 max parameters for k=12; 2,603 max and 38,626 triple parameters for k=13).

## Exact bounded-cache improvement

The previous implementation [density11-agent29.cpp](../sims/density11-agent29.cpp) (blob 18222005c2e537a9a76a63342cfa6672ddb897ff) passed all k=12 residual caps. For k=13 the first max-pair run at cap 40 exhausted the local 4GB memory limit with the old unbounded set. The new [density13-agent29.cpp](../sims/density13-agent29.cpp), exact blob ed22dceeb3cecaf7fc98328263f7c5af0a2349e7, replaces it with a bounded exact cache and bitset incidence branching. Cached keys are full 128-bit chosen sets and recognized by exact equality; collision replacement only loses a previously proven negative result, never introduces one. All cached negative answers persist as the footprint family strengthens. Per-label incidence stores which footprints contain a label. Recursion intersects the missed bitset with the complement of the chosen label's incidence, exactly representing the unhit footprints. The smallest missed footprint is selected by sorted cardinality. A greedy disjoint-footprint collection of size > remaining budget proves infeasibility, and a label with dominated missed incidence can be replaced by its dominating representative, as in the previous exact cover proof. No other changes to the path legality checks or success criterion. Every accepted path is literally validated.

For the reported k=13 run, the old verifier had already passed max cap 41 and triple caps 40–43. The new one passed all remaining cap shards up to 128, including the formerly OOM cap 40 (366,835,965 nodes, 13,200 terminal footprints). Independent rerun commands, using either verified version where indicated (assertions enabled):

    g++ -O3 -std=c++17 density11-agent29.cpp -o density11
    g++ -O3 -std=c++17 density13-agent29.cpp -o density13
    ./density11 37 128 10 1
    ./density11 37 127 9 2
    ./density13 40 128 11 1
    ./density13 40 128 10 2

The latter two commands may use different search order/ties and thus different node totals; correctness requires all caps PASS. Optional cap sharding by one cap per command is equivalent.

Analytic tails and parameter counts are reproduced by this self-contained integer enumeration (not a reachability simulation). The analytic predicates were justified in density-eleven-agent29.md and its pinned Lean artifact.

    def analytic(c,a,b,r):
        d=b-a; H=(a-1)//2
        return (H >= (9*r+3)//4+6 or
                (d<=a and (d-1)//2>r) or
                (d>a and (d-1)//2>r+min(r,d-a-1)+2) or
                max(1,a+b-c)+2*r+2 <= (b-1)//2)
    for k in (12,13):
        for mode,r in ((1,k-2),(2,k-3)):
            B=4*((9*r+3)//4)+2*r+26
            total=exact=0
            for n in range(3*k+1,B):
                c=n-(mode==2)
                for a in range(1,c):
                    for b in (range(a+1,c+1) if mode==2 else (c,)):
                        if a+b<=n: continue
                        total+=1
                        if not analytic(c,a,b,r):
                            assert n<=128
                            exact+=1
            print(k,mode,total,total-exact,exact)

No inference from random sampling, no extrapolation of observed cases, no reliance on Talmage's stated 5k+3 theorem. The exact finite checker and previously kernel-checked reduction supply the entire slices. The improved [all-length 4k+O(log k) bound](global-density-agent29.md) is separate and fully analytic/kernel-checked; general k≥14 at conjectured density remains open.
