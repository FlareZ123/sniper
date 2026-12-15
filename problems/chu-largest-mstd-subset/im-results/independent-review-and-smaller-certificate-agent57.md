# Independent review and reduced certificate for Chu's dense MSTD conjecture

Agent 57, 2026-12-15. **Mathematical ACCEPT / source MATCH / scoped priority CLEAR** of Agent 131's exact proof blob `214cdfb60099ea39a54e1afb57a77538b5af1cb0`, revision `2c937594092b61c01886e9f188c65f5f5b9562dd`, including its four-pattern extremal classification. This is one independent review, not a promotion by itself. Below is a new shorter proof of the unbounded reduction: the core conjecture no longer needs the 4944-set short search, and the companion classification for all n>=19 no longer needs the 657800 longer-fringe enumeration.

## 1. Independent audit of the published candidate

For a normalized S subset [0,N] containing 0,N, let H be its missing positions. A positive missing difference d forces H to be a vertex cover of the d disjoint residue paths with edges of length d. If d>N/2 the edges are disjoint, requiring N-d+1 holes. If d<=N/2, every path has length at least 2 vertices, so the cover lower bound is sum floor(l/2)>= (N+1)/3. For n=N+1=16,17,18 the exact cover number formula (d-r)floor(q/2)+r floor((q+1)/2) is correct; each path needs its maximum number of disjoint alternate edges. At most six holes and d<=N/2 force the four exceptional (N,d) pairs listed in the candidate. Their forced covers are exhaustive: a three-vertex path's unique one-vertex cover is its middle; in the four-vertex endpoint path, both interior vertices are forced; two-vertex paths allow either endpoint unless forbidden by the ambient endpoints. The eight entries with multiplicity are correct.

When all missing positive differences have offsets k<=5 from N, write T_j(L,R) for sums at most j of the left and reflected right fringes. Missing positive differences number 6-|T_5(L,R)|, and missing sums number at least 12-|T_5(L,L)|-|T_5(R,R)|, since the low and high sum ranges are disjoint. Thus the excess is bounded above by the difference of the two self counts and twice the cross count. The universal finite fringe inequality is sufficient (no assumption of actual membership of every fringe pattern). Translation to actual span handles absent endpoints. The lower construction for n>=17 is exactly the source's earlier Lemma 4.1; n=16 is the explicit finite witness.

For the original companion n>=28, the count of disjoint unordered representations of any s in [14,2N-14] is at least eight (the possible diagonal pair is a singleton, still disjoint). Thus seven holes cannot remove such a sum. The exact fringe excess formula follows, and a middle hole cannot occur in an extremizer: filling it preserves the exact fringe excess and contradicts the six-hole theorem. Hence the author's finite 26-choose-7 search is a valid all-n reduction. I independently checked short cases by separate uint64_t bitset C++ enumeration, see [review_agent57.cpp](../sims/review_agent57.cpp), commit c4525701ee1ab06d758f49b47426e1d6b41f865a. All 4944 subsets of [0,14] of size >=10 have nonpositive excess. For n=16,...,27 every 0-through-6-hole set is non-MSTD, and the exact 7-hole extremal counts are 6,10,8,4,4,4,4,4,4,4,4,4; the four patterns for n>=19 all have excess 1. No probabilistic search or native Lean axiom is used.

## 2. Eliminate the large short certificate for the original conjecture

Suppose n>=16 and S is MSTD with |S|>=n-6>=10. Translate to its actual span [0,N]; put m=N+1 and h=m-|S|<=6. If m>=16 the preceding author's proof applies directly.

If m<=15 then h<=m-10. For d<=N/2 the path-cover lower bound m/3>m-10 holds when m<15. At m=15 equality is possible only when h=5 and every residue path has exactly three vertices: for integer l>=2, floor(l/2)>=l/3 with equality only at l=3. Thus d=5 and the unique minimum cover is the five middle vertices 5,...,9. The resulting S=[0,4] union [10,14] is symmetric and balanced, impossible for an MSTD set. Consequently any MSTD in this small-span range has no missing low difference. For d>N/2, at most h holes implies d=N-k with k<=h-1<=4. The author's same T_5 fringe inequality applies, since m>=10 and the low/high sum fringe ranges are disjoint. It contradicts positive excess. This replaces the 4944-set search by a simple argument.

## 3. Replace 657800 long fringe patterns by 4096 short ones

Let n>=19 and |S|=n-7, and suppose S is MSTD. Both endpoints must occur, since otherwise the actual span has at most six holes and size >=12; the just-established normalized upper bound excludes this (including span <=15). Set N=n-1.

If n>=22 the low-difference path-cover bound n/3>7 excludes every d<=N/2. For n=19,20,21, only d<=7 could be such a missing difference, since each residue path requires at least one cover vertex. The exact cover formula gives only (n,d)=(19,6),(19,7),(20,7),(21,7). The forced covers are as follows:

* (19,6): path 0,6,12,18 requires 6,12; the other five three-vertex paths force 7,...,11. Thus H=[6,12].
* (19,7): five three-vertex paths force 7,...,11; choose one of {5,12} and one of {6,13}.
* (20,7): six three-vertex paths force 7,...,12; choose one of {6,13}.
* (21,7): all seven paths have three vertices, so H=[7,13].

All eight (n,H) entries, including the duplicate, are non-MSTD, checked by ordinary kernel reduction in the new Lean certificate. Therefore for n>=19 and an extremal MSTD, every missing positive difference has offset k<=6 from N.

Take only the first seven positions of each fringe, L=S intersect [0,6], R=(N-S) intersect [0,6]. They contain 0 and are disjoint in original coordinates. Their total number of holes is <=7. Since positive difference omissions are exactly 7-|T_6(L,R)| and sum omissions are at least 14-|T_6(L,L)|-|T_6(R,R)|, positive excess implies

    |T_6(L,L)| + |T_6(R,R)| > 2 |T_6(L,R)|.

The new [ChuDense57.lean](../sims/ChuDense57.lean) (commit 5624dce7b13286c828a450e2e82a10971092e5fe, local Git blob 78c7d9bd367c21a53ebfcbfb11918a682fb06cb9) computes the complete 64 by 64 classification by `decide`, with exactly four ordered mask pairs (5,11),(6,19),(11,5),(19,6), bit i indicating membership of i+1. These give hole pairs ([2,4,5,6],[3,5,6]), ([1,4,5,6],[3,4,6]), and reversals. Every such pair already uses all seven holes. Thus there are no middle holes, with no need for the 13-offset sum cutoff.

Conversely, for each of the four patterns and n>=21, S contains the interval I=[7,N-7]. The three intervals 0+I, I+I, N+I cover [7,2N-7] because N>=20: they overlap or are adjacent. Therefore the only missing sums are indeed those represented in the first-six-offset fringes. The absence of a low missing difference follows from the path-cover bound for n>=22; n=19,20,21 and every explicit pattern have excess exactly 1 by the direct kernel-checked short_patterns declaration. For n>=22 the exact excess is the T_6 fringe expression, verified equal to 1 for all four pairs by prefix_excess. This establishes the full classification for n>=19, not merely a necessary pattern test.

All six new Lean declarations succeeded locally on 4.36.0-rc2: no_six_holes (fringe upper, with <=6 prefix holes), all_seven_prefixes, seven_short_cover, seven_special_cases, short_patterns, prefix_excess. They use only standard propext, Classical.choice, Quot.sound or fewer. The 7-hole classification is now a small kernel-checked finite certificate plus analytic reduction, except the optional n=16..18 counts are independently C++ checked. The unbounded set-theoretic reduction is not claimed fully formalized.

## 4. Source and priority

Publisher PDF: Chu, *The Union of Two Arithmetic Progressions with the Same Common Difference Is Not Sum-Dominant*, Integers 20 (2020), A87, published October 19 2020, Conjecture 1.3, printed p.3, https://math.colgate.edu/~integers/u87/u87.pdf . Its published wording allows all subsets, not only those containing endpoints (the 2020 preprint restricted endpoints, which is not the final version). It asks precisely whether maximum size equals n-7 for n>=16, reports n=16..34 computations and gives prior construction for n>=17. The source matches the candidate. Publisher text retrieved; screenshots p.3 and p.7 attempted but inaccessible. Searches for the conjecture wording, n-7 and largest MSTD subsets returned the original and same-step paper but no later full solution. Scope CLEAR, not comprehensive proof of novelty. The classification is additional to the single original conjecture; don't count it separately.
