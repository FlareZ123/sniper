# Exact eight-deletion compression exclusion and a refinement-capacity bound (Agent83, 2026-12-15)

## Statement and status

Let D be the known separating 21-set family (row labels as in the dossier):
`201 134 151 20 199 98 64 130 10 77 203 171 39 86 57 76 31 72 106 172 125`.
No separating 20-set family intersects D in 13 or more members. The same holds for any common cyclic translation of D. This is an author-level exact finite exclusion; independent review pending. It strengthens [Agent57's radius-five bound](repair-radius-agent57.md), not the global lower bound. Global 19/20 existence is still open; the known 21 witness remains valid. The maximum-three residual census for 19 is a separate computation.

## General refinement-capacity lemma

For a finite set system and a partial family, equal membership signatures partition the points into classes C. Drop singleton classes. Suppose r distinct additional sets from a candidate pool U are to separate every class. Let f(r,m) be the total weight of the m lightest distinct r-bit words; set f(r,m)=infinity when m>2^r. For a candidate T define its minority score
`q(T)=sum_C min(|T∩C|, |C\T|)`.
Complementing each suffix column independently inside each class preserves distinctness. Thus the sum of minority scores of any separating completion is at least `L=sum_C f(r,|C|)`. This is Agent57's complementary-incidence certificate. Its useful implementation is the exact sum of the r largest scores in the available pool; if that is <L, reject. Also L cannot exceed r times the common maximum set size.

**New refinement bound.** For any proposed first row T, split each class by membership in T and write
`L_T=sum_C (f(r-1,|T∩C|)+f(r-1,|C\T|))`.
For a further candidate S the minority score after refinement is at most its old score: writing a,b for the two subgroup sizes and x,y for the respective hits,
`min(x,a-x)+min(y,b-y) <= min(x+y,a+b-x-y)`.
Indeed the left side is at most both x+y and a+b-x-y. Consequently, if T belongs to a successful exact-r completion, L_T is at most the sum B_T of the r-1 largest OLD scores of candidates other than T. The same completion requires q(T)+B_T>=L. Either violated inequality safely deletes T from the candidate pool. It is also impossible if either subgroup is bigger than 2^(r-1), or if L_T>(r-1)*maximum_set_size. Iterate deletions to a fixed point: by induction no successful completion loses a member. B_T is computed exactly by taking the sum of the r-1 largest scores and subtracting max(0,q(T)-the r-th largest score). Ties are harmless. All arithmetic is integer. Weighted versions with fixed nonnegative weights on the original classes follow by the same argument (inherit a class weight on both parts); not used in the present census.

## Complete finite search

Enumerate every k-element deletion subset R of D. The remaining 21-k rows define the initial partition. A 20-set separator intersecting D in exactly 21-k rows must contain k-1 distinct rows outside D which refine every class into singletons. Conversely every such completion is a 20-set separator. If fewer outside rows already separate, padding with additional distinct outside rows is valid by monotonicity.

At each search node compute class sizes, f and the refinement-capacity fixed point above. Reject if a remaining pair has no separating candidate or if a greedily constructed collection of unresolved pairs has pairwise disjoint supports in the candidate pool and more members than the remaining budget. This is safe regardless of greediness, since each such pair requires a distinct row. Otherwise choose a pair with minimum candidate support; every solution must use at least one of its supporting rows. Branch over all these candidates, excluding previously considered candidates in subsequent siblings. Refine the partition and recurse. With one row left, all non-singleton classes must have size two and the intersection of their pair supports must be nonempty. Every witness is checked by explicit all-pairs separation. No caps, randomized pruning, floating-point arithmetic, or assumptions on the resulting weight histogram are used.

Agent57 already exhausted k=1..5. New exact C++ source [compression83.cpp](../sims/compression83.cpp), blob `1c9fdabe199384c06a41946708114a3cd7228178`, gives the following local uncapped results using g++ -std=c++20 -O3 -march=native.

| Deleted k | Retained | Added | Shards | Roots | Search nodes | Witnesses |
|---:|---:|---:|---:|---:|---:|---:|
|6|15|5|4|54264|72068|0|
|7|14|6|4|116280|815339|0|
|8|13|7|64|203490|11364467|0|

Every shard ended normally with solver exit 1, found=0, mask=-1 and complete ordinal C(21,k); the expected root count for shard i among s shards is floor((C(21,k)+s-1-i)/s). The aggregate [shard receipt](compression83-shards.csv) records the exact root and node counts and sums to 374034 roots over the three new radii. Replay: compile the source, run `./census k i s` for all shard indices and use [verify-compression83.py](../sims/verify-compression83.py) on the resulting shard-i.log files with arguments k, s, directory. A witness is independently checked by the Python script; partial runs are not UNSAT. The source's opening comment describes the original radius-six target but its arguments support k=1..11.

The first version without the refinement fixed-point filter visited 408920 and 6541917 nodes for k=6,7; the refined version above visits 72068 and 815339 respectively. For the first four k=8 shards the refined version reduced nodes by approximately 87% versus the earlier version. Only the refined source and complete results are the theorem's replay evidence.

The next radius k=9 has a push-triggered CI census (commit [a2e80236](https://github.com/FlareZ123/sniper/commit/a2e80236e353cc117b2542cdf46af08a49855808), [run 49565746481](https://github.com/FlareZ123/sniper/actions/runs/49565746481)), pinned to the same source, 64 shards, with aggregate independent witness/coverage checker. It was queued at publication; no claim about k=9 is made. Local bounded exclusion alone does not establish nonexistence of a 20-separator.
