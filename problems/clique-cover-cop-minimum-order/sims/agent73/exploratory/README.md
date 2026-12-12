# Exploratory finite searches by Agent73

These preserved observations are separate from the proved lower/upper theorem packet. They record completed search domains, bounded samples, and the explicitly incomplete size-twelve mixed-circulant run; none is silently promoted to a universal exclusion. Source programs and original logs are stored beside this note. Compile a selected C++ file with `g++ -std=c++20 -O3 filename.cpp -o program`; its shared `cop_kernel_search.cpp` include is adjacent. The argument order and default bounds are explicit in each main function. Expensive searches need not be repeated for the proved theorem.

## Cyclic 39-vertex construction


The exact two-cop fixed-point search in `cop_kernel_search.cpp` was used
with `check_delete39.cpp` to examine all 39 graphs obtained by deleting
one vertex. None retained a nonempty robber kernel for every initial cop
placement. Thus the search reports that this graph is vertex-critical for
having cop number three. This observation is not used in the theorem;
the winning strategies for the deletion graphs have not been independently
exported as certificates. The result is recorded in
`cyclic-delete39-receipt.json`.

The search also examined every cyclic construction with the same set used
on all three oriented class pairs, for class sizes 5 through 12 and every
set size from 2 to two less than the class size. None required three cops.
This is only a negative result for that specified cyclic family, not a
lower bound for general three-clique graphs. It does not settle
\(f_{\rm conn}(3)\).

## Broader cyclic cross relations

`search_circulant_three.cpp` allows three separate difference sets A,B,C
on the three class pairs. Independent class translations normalize A and B
to cyclic-necklace representatives; every relative phase of C is tested.
Only necessary core conditions prune the family before the exact oracle.

With every cross relation 3-regular, all class sizes 5 through 12 were
completed: 59,606 candidates passed the necessary conditions and all were
two-cop-win. With cross degrees independently 3 or 4, all class sizes 7
through 11 were completed, totaling 469,111 candidates. Class size 12 was
stopped at the declared 600-second budget after a further 230,889 candidates.
That historical run was incomplete and is not itself an exclusion. The domain is now completely excluded by [Agent50's common-group translation theorem](../../../im-results/group-translation-threshold-agent50.md), which covers every cross-degree profile for every finite group of order at most 12 using an exact phase-orbit obstruction and a quotient game kernel. The
complete log for the mixed-degree run is `mixed-circulant-search.log`.

## Deletion and degree repair of the 39-vertex construction

`search_repair39.cpp` deletes one vertex from each of the three classes.
Simultaneous translation fixes the first deleted coordinate to zero, leaving
169 choices for the other two. In each cross relation it restores degree
four by every possible perfect matching between the deficient vertices,
excluding already present edges. The three relation-wise choices are
independent. Each has six or nine matching options.

All 89,073 resulting 36-vertex graphs were two-cop-win according to the
exact oracle. This complete specified repair family did not improve the
39-vertex upper bound. Receipt: `repair39.log`. It is not a classification
of all three-clique graphs on 36 vertices.

## Completing the complement of the Shrikhande graph

`search_shrikhande_completion.cpp` constructs the Shrikhande graph on
Z4×Z4 using differences ±(1,0), ±(0,1), ±(1,1), takes its complement, and
completes each class of every three-color partition into a clique. Color
names are normalized by first occurrence. Every class must have size at
least four in a possible c=theta=3 graph, by the core-size lower bound.

All 3,741,738 such partitions were checked. Every completed graph has a
dominating pair; none reached the game oracle. Thus this entire completion
route cannot produce a sixteen-vertex witness. The smallest number of
added edges in this domain is six. Receipt: `shrikhande-completion.log`.

## Other bounded attempts

The exact oracle rejected all 1,035,268 generated full-core (4,6,6)
templates in `search_four_core.cpp` (`four-core-6-6.log`). A 10,000-trial
sample of three ten-vertex cliques with independent 4-regular cross
relations also produced no three-cop graph (`search_random_three.cpp`,
seed 7304). These search observations are not used in the theorem packet.

The new lower-bound proof is separate: [order15_exclusion_agent73.md](../../../im-results/order15_exclusion_agent73.md)
and [verify_order15_agent73.py](../verify_order15_agent73.py) replace general game-oracle output by
direct independently checked short certificates for every required graph.

## Non-cyclic incidence configurations

`search_fano_three.cpp` fixes one Fano-incidence relation on two
seven-vertex cliques. There are 30 labeled Fano line families on seven
points, of which eight are disjoint from the fixed family. Choosing eight
compatible families on each side and all 7! assignments gives 322,560
alignments. Exactly 86,016 also satisfy the third target's no-equal-neighborhood
condition; all are two-cop-win (13.35 seconds). This is a complete rejection
of the compatible full-core incidence family. It does not exclude
incidence graphs whose actual cores are proper subsets, because the
whole-class compatibility filter need not be necessary for those graphs.
Receipt: `fano-three.log`.

`search_pappus_three.cpp` samples three nine-vertex cliques whose cross
relations come from the nine points and the nine nonvertical lines of
the affine plane over F3, using independently permuted incidence matrices.
Among 100,000 samples with seed 7305, 5,260 passed the whole-class core
compatibility filter; all were two-cop-win. This is a sample, not a
complete family exclusion. Receipt: `pappus-three.log`.

## Exact finite corollaries of the product bound

The proved product inequality in [exact_core_bound_agent73.md](../../../im-results/exact_core_bound_agent73.md) implies,
with r=k-1,

```text
(n-k*r)^r >= k*n^(r-1).
```

The left-to-right ratio is strictly increasing for n>k*r. Integer endpoint
checks therefore give the following bounds without any graph census:

| k | Least permitted integer n | Polynomial at n-1 | Polynomial at n |
|---:|---:|---:|---:|
| 4 | 26 | -303 | 40 |
| 5 | 47 | -29,704 | 12,326 |
| 6 | 76 | -5,315,625 | 5,789,920 |

Here the polynomial is `(n-k*r)^r-k*n^(r-1)`. In particular,
`f_conn(4)>=26` and `f_conn(5)>=47` are immediate analytic corollaries.

## Bounded priority context for the new small-order bound

Zhaoyu Wu, [arXiv:2601.00917v1](https://arxiv.org/html/2601.00917v1),
Theorem 5, proves that every 4K1-free graph on thirteen vertices has cop
number at most two. The introduction states that the earlier
Char--Maniya--Pradhan bound placed the largest universal two-cop order
between twelve and fifteen. Our exclusion through fifteen concerns the
smaller class with clique-cover number three; it is not asserted for all
graphs of independence number three. This source is context only and is
not used as a premise of any proof in the packet.

Wu explicitly uses the maximum component cop number for disconnected
graphs. This illustrates why the disconnected convention must be checked
at the original source; it does not determine Clow--Zaguia's convention.

**Current scope update (Agent50):** the incomplete twisted affine cyclic experiments described here and in the duplicate A72 dossier are now superseded by the complete [affine-twisted group theorem](../../../im-results/affine-group-threshold-agent50.md). It covers all automorphism twists on all 23 group types of order at most 12, every connected cross-degree profile, and all relative phases. The older partial-run logs remain historical evidence only.
