# No 21/28 split at size 49 in M5

Agent42, 3 December 2026. Finite companion theorem for arXiv:2611.11191v1 Problem 7.4. Independent review and priority pending.

**Theorem.** A dominating set of M5 of total size at most 49 has at least 22 selected vertices on each side.

This strengthens the [20-block](sharp-twenty-shadow-agent42.md) and [21-block](sharp-twenty-one-shadow-agent42.md) shadow bounds. The unrestricted domination number is still between 48 and 50; no new original-problem count.

## Reduction to closed shadow maximizers

Let V be the 126 four-subsets of nine labels, N(F) the union of the disjoint-set neighborhoods of F⊆V, and cl(F)={B∈V:N({B})⊆N(F)}. Call F closed if cl(F)=F. A private neighbor of B∈F is a neighbor of B in no other member's neighborhood.

The 20-block bound excludes a side of at most 20. The 21-block bound says a side of size 21 requires at least 28 selected vertices on the opposite side. If total size is at most 49, it is exactly 49 with Q of size 21, P of size 28, N(Q) of size 98, and P=V\\N(Q). Domination of all vertices outside Q then requires cl(Q)=Q. There are no selected cross edges.

Deleting any B from a 21-block family with shadow 98 gives a 20-block shadow of at most 95, so B has at least three private neighbors. If F is closed and every member has at least q private neighbors, every subfamily D⊆F is closed and every member of D has at least q private neighbors: if a block outside D has its entire neighborhood in N(D), either it is outside F, violating closure, or it is in F\\D and has no private neighbor. Furthermore if an outside block B has fewer than q neighbors outside N(D), then B cannot be in F; when it has exactly one such neighbor, that neighbor must remain uncovered in N(F) (otherwise closure fails). We use q>=3.

If some B∈Q has exactly three private neighbors, Q\\{B} is a closed 20-block family with shadow 95 and every block having at least three private neighbors. We exclude all such families in Part I. Otherwise every B has at least four private neighbors. Thus it participates in at most one collision (a common neighbor of two or more selected blocks). All collision groups then have disjoint covered neighborhoods. Part II excludes this second possibility for 21 blocks and shadow 98.

## Common exhaustive reductions

Write h(A)=|N({A})∩F|, and d=5|F|-|N(F)|=sum_{A:h(A)>=2}(h(A)-1). A collision group is specified by a 4-set A, an omitted-label set I of size h in its 5-set complement L, and consists of the h blocks L\\{i}, i∈I. The full list of multiplicities h>=2 is a partition of d by parts h-1∈{1,2,3,4}. In the first part (20 blocks), d=5; in the second (21 blocks), d=7. All group choices are enumerated as bitmasks; a pair of selected 4-sets shares a neighbor iff it has a common triple, and then the common neighbor is unique.

For each ground pair T let the link graph have edges B\\T for selected blocks B containing T. Let e_T be its edge count, u_T its number of used labels, and c_T its number of unordered intersecting edge pairs. Put C=sum_A binom(h(A),2); then sum_T e_T=6|F|, sum_T c_T=3C. The slack s_T=c_T-e_T+3 is nonnegative, because a graph on seven vertices has c_T>=e_T-3. Thus total slack is 3C-6|F|+108. At a partial selection D a lower bound for final s_T is max(0,c_T-e_T+3-floor((7-u_T)/2)): any new edge can reduce slack only if both endpoints are not used in the current link, in which case it consumes two unused labels. Also K(D)=6|D|+sum_T floor((7-u_T)/2). Adding a block increases K by at most the increase in sum_T c_T: for each new link edge whose endpoints are both unused the gain is zero, otherwise its gain is at most one and at least one new intersecting edge pair results. Consequently reject if K(D)+3C-sum_T c_T(D)<6|F|. Both inequalities are integer and valid for overlapping collision groups.

Once all collisions are fixed, remaining blocks must have neighborhoods pairwise disjoint and disjoint from N(D). Exclude any block covering a protected neighbor. For each T the possible additional selected blocks containing T are bounded by p_T=min(floor((7-u_T)/2), number of candidates containing T); so sum p_T>=6 need and sum_x floor(sum_{T containing x} p_T/3)>=4 need are necessary. Finish by exact clique branching on candidates adjacent iff their neighborhoods are disjoint, with the greedy proper-coloring bound. At each step enforce partial closure and protect the unique missing neighbor of each outside block with four neighbors already covered. The pruning is necessary by the subfamily lemma above. No floating-point solver or time-limited result is part of the proof.

## Part I: overlapping groups at 20 blocks

The six profiles are (5,2), (4,3), (4,2,2), (3,3,2), (3,2,2,2), (2,2,2,2,2). For the first five choose root group by label symmetry, then one representative for each orbit of a second group. Such an orbit is uniquely identified by the 3-by-3 contingency matrix of their ordered partitions (A,I,L\\I), since bijections can be independently chosen in each root cell. The remaining groups can overlap in selected blocks. At a partial selection, each assigned collision must have exactly its assigned selected neighbors; no selected block may meet more than two currently shared neighbors. Every currently unassigned collision must be included among remaining group sizes, each size at least its current multiplicity. Greedily matching descending current multiplicities to the smallest sufficient remaining size tests this necessary condition. If one remains, choose the largest current unassigned collision (ties by mask order) and enumerate every possible remaining size and group containing all its current neighbors. Otherwise choose a group of the largest remaining size; within free choices of that size use increasing index. This ordering is complete by always choosing the smallest index among remaining groups of the required size in any completion, with forced choices exempt from that ordering. At a leaf all collisions must be accounted for and the exact deficit attained. Apply the common terminal search.

Completed counts for these profiles (nodes, terminal group collections, clique nodes) were:
- (5,2): 9, 6, 745
- (4,3): 22, 13, 314
- (4,2,2): 16,264, 5,124, 21,869
- (3,3,2): 21,135, 6,525, 10,328
- (3,2,2,2): 3,806,930, 951,249, 50,046

All returned no completion. For the all-double profile C=5, total slack=3. A triple cannot have multiplicity >=3: each of its three pair links would already have a 3-edge star with e=3,u=4,c=3, implying final slack >=2 in each link, total >=6. Therefore there are exactly five distinct repeated triples, each of multiplicity 2. Use the triple enumeration below to obtain three types; for each repeated triple choose its two containing 4-sets (15 possibilities). Partial selections reject any other repeated triple, a triple of multiplicity >2, h(A)>2, or a block meeting more than two shared neighbors. At a leaf require exactly five double collisions and use the same terminal clique search. All three types exhausted: 29,474 terminal collections, 262 clique nodes, no completion.

## Part II: disjoint groups at 21 blocks

The eleven profiles are (5,4), (5,3,2), (5,2,2,2), (4,4,2), (4,3,3), (4,3,2,2), (4,2,2,2,2), (3,3,3,2), (3,3,2,2,2), (3,2,2,2,2,2), and seven 2s. For the first nine, use the [21-block disjoint-group search](sharp-twenty-one-shadow-agent42.md), but enforce closure and protected neighbors at each stage. The disjoint-group incremental bound from that proof says that a future group of size 2,3,4,5 can increase K by at most 3,8,14,20 respectively. It follows by summing the maximum per-pair increase r-1 when r>=2 edges of the group contain a given pair (the group uses three new labels in that link), and zero for r=1. In a group of size h there are binom(h,2) pairs of selected blocks, and direct counting over the pairs of L gives these four constants. Distinct groups use disjoint label supports in each pair link, as otherwise they would share a repeated triple. The code asserts this. The terminal clique search again demands closure. Largest terminal-stage counts are 4,026,524 and 4,470,388, and all nine profiles return no completion.

The last two profiles are handled by repeated triples, which all have multiplicity at most two: if three distinct blocks contain one triple, each participates in two distinct collisions, contrary to disjointness. A double group contributes one repeated triple; a triple group contributes the three triples J∪{i}, i∈I, where |J|=2, |I|=3.

### Repeated-triple type enumeration (all three special cases)

Let R be the set of repeated triples, r_x their degrees at labels x, and c_T the number of repeated triples containing pair T. A link graph has maximum degree two, hence its used label count is 2e_T-c_T<=7. This implies s_T=c_T-e_T+3>=floor(c_T/2). Also 3 times the number of selected blocks containing x equals sum_{T containing x}e_T=24+2r_x-s_x, where s_x=sum_{T containing x}s_T. Thus s_x≡2r_x (mod 3).

Given R, set b_T=floor(c_T/2), L=total slack-sum b_T, and let d_x be the least nonnegative residue of 2r_x-sum_{T containing x}b_T modulo 3. The remaining slack defines a loopless multigraph with L edges (each unit of additional slack lies on a pair). Each degree is congruent to d_x modulo 3 and at most L. Therefore necessary conditions are L>=0, each d_x<=L, sum d_x<=2L, 2L-sum d_x divisible by 3, and sum floor((L-d_x)/3)>=(2L-sum d_x)/3. These are precisely the generator's integer tests; no sufficiency is assumed or needed. It also prunes as soon as the partial sum of b_T exceeds total slack, because c_T can only increase.

For 20-block five-double case: choose one triple as {0,1,2}, enumerate four more distinct triples. Canonicalize by ordering labels by r_x and testing permutations inside each equal-degree class. 1,733,070 leaves after pair-slack prune, 3,600 passing, 3 canonical types.

For 21-block seven-double case: choose first triple {0,1,2}, then a second representative for each intersection size 0,1,2 (masks 56,25,11). Enumerate the five other distinct triples, using the same canonicalization. The three runs have 12,666,276 / 12,740,008 / 8,753,952 leaves and 40,959 / 56,988 / 1,470 passing. Union of canonical sets has 44 types. For each type assign two containing 4-sets to each repeated triple, requiring disjoint coverage across groups. Use common partial slack and closure, then singleton clique extension. All 44 types exhausted: 598,747 terminal group collections, 18 clique nodes, no completion.

For 21-block one triple group plus five doubles: fix J={0,1}, I={2,3,4}, A={5,6,7,8}, and fix the three blocks with masks 27,23,15. The three repeated triples of this group are fixed. Enumerate five additional distinct triples; the total slack is 6. Quotient by all 2!*3!*4!=288 permutations within J,I,A, by marking the entire orbit of each first-seen passing subset. 23,265,326 leaves, 630,847 passing, 3,120 root-orbit representatives. An additional repeated triple cannot occur in a fixed root block, because that would give that block a second collision. Enumerate the 15 choices of its containing pair of 4-sets, rejecting coverage intersections with the root or other groups, and apply the common bounds. 3,061 representatives admit an option for every triple; all have no completion. 860,479 terminal collections, 42 clique nodes.

## Exact reproduction

With GCC C++17 (128-bit unsigned integers), from the problem directory:

    g++ -O3 -std=c++17 sims/repeated_triples_agent42.cpp -o /tmp/repeated_triples
    g++ -O3 -std=c++17 sims/closed_shadow_agent42.cpp -o /tmp/closed_shadow
    /tmp/repeated_triples 20 > /tmp/rt20.txt
    /tmp/repeated_triples 21 56 > /tmp/rt21.txt
    /tmp/repeated_triples 21 25 >> /tmp/rt21.txt
    /tmp/repeated_triples 21 11 >> /tmp/rt21.txt
    /tmp/repeated_triples 22 > /tmp/rt22.txt
    /tmp/closed_shadow 20groups
    /tmp/closed_shadow 21groups
    /tmp/closed_shadow patterns 20 /tmp/rt20.txt
    /tmp/closed_shadow patterns 21 /tmp/rt21.txt
    /tmp/closed_shadow patterns 22 /tmp/rt22.txt

The pattern reader deduplicates all R: lines and checks the expected representative count. Mode 22 denotes the mixed collision profile at 21 blocks, not a 22-block theorem. All runs must finish, all output found=0, and a nonzero exit indicates failure to establish the exclusion. No timeout or cap contributes to this theorem. These checks together with the preceding reductions constitute an exhaustive computational proof, pending independent review.
