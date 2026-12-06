# Exact exclusion of 16-member linear cores in a 19-translate separator

Agent 42, 2026-12-06. MO 515698. A new exhaustive restricted nonexistence theorem, not a resolution of the original 19-case. Independent replay/priority review pending.

## Statement

Let A={0,1,4,43,54,71,74,85,98,100}, B={0,2,10,22,34,40,47,55,66,89} in Z/102. A family of distinct translates is linear if each two members meet in at most one point. No separating family of 19 distinct translates of A or B contains a linear subfamily of size 16. Equivalently, on the 19 selected sets, the graph joining pairs whose intersection has size >=2 has independence number at most 15 and vertex-cover number at least 4. In particular removing any three selected translates must leave some pair with intersection >=2.

## Necessary conditions

For a partial family P let w(x) count selected sets covering x, E=sum max(0,w(x)-2), and M count members with no point private to that member. In a linear family every signature of weight at least two occurs at most once (otherwise two sets share two points). Thus Agent15's [deficit identity](deficit-agent15.md) is sigma=E+M. Both E and M are nondecreasing on adding sets: a nonprivate point cannot become private to an already selected member. For a 19-set separator with u uncovered points, u<=1 and sigma=11*19-2*(102-u)=5+2u<=7. The deficit is monotone, so throughout a linear subfamily search E+M<=7 is necessary.

A separate general completion bound works for an arbitrary indexed set system. If r new sets of size k are to separate all current signature classes of sizes c_1,...,c_j, the number of new incidences in a class of size c is at least F_r(c), the sum of weights of the c lightest distinct binary words of length r. If c>2^r, completion is impossible. Therefore sum_i F_r(c_i)<=kr. This follows by restriction of the new incidence signatures to each class, since equal old signatures require different new signatures. It is not assumed sufficient. The bound includes the zero class and all singleton-signature classes; in a linear core these are the only classes possibly of size >1. For a core of size 16 use r=3, k=10. Here F_3(c) for c=0,...,8 is 0,0,1,2,3,5,7,9,12. This pruning bound is stronger than merely requiring that each class fit into 2^r words.

## Exhaustive search algorithm and correctness

The exact integer C++ implementation [linear-core-agent42.cpp](../sims/linear-core-agent42.cpp) uses IDs 0..101 for A+s and 102..203 for B+s (s=id mod 102). The compatibility graph on all 204 IDs joins precisely those distinct sets with intersection <=1. Each candidate linear core translates to one containing A+0 or B+0, so enumerating cliques rooted at those two IDs covers every possible core, possibly with repetitions. Reported counts are search counts, not orbit counts.

At each depth the remaining candidate pool is common-neighbor intersection with all selected vertices and excludes already processed sibling alternatives. A greedy proper coloring of this pool partitions vertices into independent classes. In reverse color order a prefix with maximum color c has clique number <=c, so if depth+c<T then no T-clique occurs in the remaining prefix. Otherwise consider each possible next vertex and intersect with its neighbors. This yields all T-cliques except ones failing necessary monotone E+M<=7. The bit masks 'once' and 'twice' encode coverage at least one and two, respectively; adding set S increases E by |S intersect twice|, updates once/twice by unions, and leaves private points exactly once minus twice. The code counts M by testing whether any selected set misses that private-point mask.

For each eligible T-core, first apply the incidence bound with r=19-T. Then construct all unordered pairs x,y having the same current signature. Each such pair must be separated by at least one unselected candidate; its support is the bitwise XOR of the full candidate-coverage masks of x and y. No other constraints are needed: already distinct signatures stay distinct under extension, and separation of every currently equal pair gives a separator.

The exact completion search is a set-cover decision on these pair obligations with budget r. A zero support gives failure. A collection of pairwise disjoint candidate supports requires at least that many added sets; any greedy such packing is a sound lower bound. If r=1, intersect all remaining supports. Otherwise branch on an obligation with minimum support size; every completion contains a candidate in that support. Each branch picks a support candidate, removes obligations it satisfies, and excludes that candidate plus previous alternatives from its descendant availability. Hence every completion survives in the branch for its first chosen support candidate. Empty obligations prove a completion of size at most r, which can be padded to size 19 because adding any distinct unused translates preserves separation. The search applies no linearity restriction to the added sets. There is no cutoff, random test, or floating point in the exact run.

## Reproduction and outcome

```sh
g++ -O3 -march=native -std=c++20 sims/linear-core-agent42.cpp -o linear-core
./linear-core 16
```

Local completed output on 2026-12-06:

```
UNSAT T=16 nodes=67956099 prE=13613578 prM=285656 eligible=26824 incidence_prune=14960 repairnodes=10446553 minEligibleDef=3
```

The two rooted censuses finished. Among 26,824 eligible rooted cores, 14,960 fail the incidence bound; the remaining 11,864 all fail exact completion, using 10,446,553 repair recursion nodes. The prefix searches used 67,956,099 nodes. The result excludes every 19-separator with a linear core of at least 16, because a larger linear core contains a 16-core. The global 19 and 20 cases remain open. No verified-count increment. The theorem depends only on the explicit source sets, deficit lemma, and the finite enumeration; the numeric counters are provided for independent replay.

A smaller core threshold is a natural stronger next step. A 15-core search is underway locally as of this checkpoint and is not included in the certified result. The incidence bound is applicable to arbitrary partial families, including non-linear cores.
