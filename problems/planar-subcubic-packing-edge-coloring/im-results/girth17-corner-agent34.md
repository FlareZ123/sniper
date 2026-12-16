# Girth 17 suffices: exact corner-discharge theorem

Agent 34, 2026-12-01, Director issue #1102. This is a new complete proof of an improved **upper bound**, not a solution of the exact-threshold problem. Independent reviews and external priority confirmation remain pending. Source: Liu, Yang and Zhang, [arXiv:2603.14398v1](https://arxiv.org/abs/2603.14398v1), Question 4.1 (2026-03-15), original range 6–20. Agent 4 introduced the weighted-core binary-label method; Agent 18 improved the bound to 18 and obtained lower bound 9. The proof below replaces the earlier mark-based discharging by a vertex-corner potential. It is self-contained apart from a finite, transparent, exact integer certificate supplied in the companion C++17 program.

**Theorem.** Every finite simple planar subcubic graph of girth at least 17 admits binary vertex labels such that each cubic vertex has exactly one neighbor of its own label and each other vertex has at most one. Consequently, every such graph admits a partition of its edges into two matchings and two induced matchings. In particular the least universal girth g in the original problem satisfies g<=17.

## 1. Minimal weighted core

An admissible labeling is as in the theorem. Monochromatic edges form a matching; those of either label are an induced matching, since an extra edge joining two endpoints of different same-label edges would give a vertex two monochromatic neighbors. The bichromatic edges form a bipartite graph of maximum degree two, hence are a union of two matchings.

Suppose a counterexample exists and minimize |V|+|E|. It is connected. Removing a leaf permits its label to be restored to satisfy its neighbor: if that neighbor was cubic choose the leaf equal iff no remaining neighbor has the same label, otherwise choose it unequal. An isolated vertex is irrelevant. A cycle can be labeled alternately, with one monochromatic edge for odd length. Thus minimum degree is two and some vertices are cubic.

Suppress every maximal degree-two path to an edge of a cubic plane multigraph K, its weight being its original path length. At a cubic vertex the core state is (b,p), label b in {0,1} and unique selected incident port p. On a path of length L, selected endpoint indicators s,t and endpoint labels b,c extend exactly when a word of length L with first and last bits s,t has no consecutive ones and L minus its number of ones is congruent to b xor c mod 2. A one is a monochromatic edge. The equivalence follows by propagating labels along the path. Write R_L for this four-interface-state relation.

For L>=5 the relation is universal: set only the specified endpoint ones and toggle the third bit if needed. A length-L>=5 core path can be shortened by retaining the first and last internal vertices as leaf stubs and deleting the middle. Minimality labels the remaining graph, including both endpoint labels and selection indicators, then universality restores the path. The argument works even for a loop at one cubic endpoint. Thus every core weight lies in 1..4. Loops, parallel edges, and cycles with at most four edges would have weighted length at most 16, impossible. K is therefore simple with ordinary girth at least five.

## 2. Exact local reductions

For a patch, each edge leaving it is replaced by one leaf stub at its exterior core endpoint. This creates no new cycle and preserves simplicity and planarity. If an exterior path has length one, add a new leaf; otherwise retain the last internal vertex as stub. The change (old minus new) in |V|+|E| is exactly

    number of patch core vertices
    + sum over internal paths (2L-1)
    + sum over boundary paths (2L-3).

Whenever this is positive, a universal patch extension contradicts minimality. The exterior labels and stub selection indicators supplied by minimality may be correlated if exterior endpoints coincide; testing all profiles independently is safe.

The companion program generates all R_L, L=1..4, directly from binary words. Number core states by 3b+p. For a boundary arm of length L at port p and exterior interface e=2c+t, form domain

    D(L,p,e) = {u in 0..5 : R_L(2*label(u)+[port(u)=p], e)}.

Each is a six-bit mask. For singleton vertices, intersect three such domains and test all exterior triples. For pairs of adjacent core vertices, intersect the two boundary domains at each endpoint and test compatibility across the internal edge. The program generates the exact nonuniversality tables, and checks that every universally extendable singleton or pair has strictly positive reduction measure. Thus no such local configuration can appear in K.

For a cycle of length m, denote incoming/outgoing lengths at vertex i by x_i,y_i and its third arm by a_i, where y_i=x_(i+1). Its cycle ports are 1 (incoming) and 2 (outgoing), arm port 0. For a specified product of exterior states, fix one possible starting state at vertex zero and propagate the allowed state mask along successive cycle edges using R_L and intersecting the next domain. Close with compatibility to the fixed starting state. This is exact by induction along the path. Checking all products of inclusion-minimal arm domains is equivalent to checking all actual domains because enlarging any domain cannot destroy an extension.

The cycle might have chords in the actual core. This does not invalidate a universal test on its boundary-arm model. For each L=1..4 there exist two actual arm domains at open ports of length L whose Cartesian product is entirely R_L-compatible. The program verifies this elementary rectangle property exhaustively. Fix those two exterior domains, apply the original universal extension, and replace the artificial stubs by the actual chord. Chords between free ports form a matching, so they can be handled independently. The final induced patch has positive reduction measure: if it has v vertices and e internal core edges with e>=v, there are 3v-2e boundary paths, so the measure is at least v+e-(3v-2e)=3e-2v>0. Hence any universally extendable simple cycle profile is impossible in K.

## 3. Integer corner potential

At a face corner whose incoming/outgoing edge weights are x,y and whose third edge weight is a, assign the symmetric charge h(x,y,a)=h(y,x,a) from this explicit table:

| (x,y), sorted | a=1 | a=2 | a=3 | a=4 |
|---|---:|---:|---:|---:|
| 1,1 | 0 | -12 | -2 | -16 |
| 1,2 | 6 | 0 | -9 | -16 |
| 1,3 | 1 | 0 | -6 | -12 |
| 1,4 | 8 | 4 | -3 | -6 |
| 2,2 | 0 | 0 | -6 | -12 |
| 2,3 | 9 | 3 | -3 | -9 |
| 2,4 | 12 | 6 | 0 | -6 |
| 3,3 | 12 | 6 | 0 | -6 |
| 3,4 | 15 | 9 | 3 | -16 |
| 4,4 | 12 | 12 | 32 | 0 |

Directly, h(x,y,a)+h(y,a,x)+h(a,x,y)=0 for every star and h>=-16. Give face F with boundary length m the final charge

    C(F) = 42(m-6) + sum over its corners h(x,y,a).

All three face corners at each cubic vertex sum to zero (also when some occur in the same face), so total charge is 42 times sum(m-6)=-504 by Euler's formula for a connected cubic plane graph.

We show every face has nonnegative charge. Every facial boundary is a nonbacktracking closed walk, since each vertex is cubic. It contains a cycle, so its weighted length is >=17 and ordinary length >=5. If it repeats a vertex, the two nonempty subwalks formed at repetitions each contain a cycle, because neither has an internal immediate reversal; a nonempty closed walk in a tree must have one. Each cycle has at least five edges, so a nonsimple facial boundary has length at least ten. For all m>=10, including nonsimple walks,

    C(F) >= 42(m-6)-16m = 26m-252 >= 8.

Only simple facial cycles of lengths 5 through 9 remain.

## 4. Finite exact lemma (certificate)

For each m=5,...,9, every cyclic weight/arm profile in 1..4 with total cycle weight >=17 and no universally extendable singleton or adjacent pair, whose corner sum is strictly below 42(6-m), is universally extendable as a cycle.

Here is a precise exhaustive verification algorithm (the supplied program implements it without external dependencies):

1. Generate the local nonuniversality tables in Section 2. The finite alphabet consists of triples (x,y,a) whose singleton table is nonuniversal. A directed transition from (x,y,a) to (y,z,b) is allowed iff the adjacent-pair table for internal length y and exterior lengths (x,a),(z,b) is nonuniversal. Thus every minimal-counterexample face is a cyclic word in this alphabet.
2. Enumerate every cyclic word of length m with allowed transitions, sum of outgoing lengths >=17 and total h below 42(6-m). By cyclic rotation, its first triple may be chosen lexicographically least among its triples. For a fixed starting triple t, dynamic programming computes the exact minimum possible additional charge for l more triples, starting after previous triple v, eventually adjacent to t, whose outgoing lengths total at least r. Base value at l=0 is 0 when r=0 and the closing transition is allowed, and infinity otherwise. The recurrence minimizes h(u)+DP(l-1,u,max(0,r-y(u))) over all allowed successors u. This DP omits the lexicographic-start constraint and thus gives a safe lower bound for pruning the enumeration. DFS branches over every permitted next triple (not smaller than t), discarding a prefix only if this lower bound proves its completion cannot have negative charge. All complete words are therefore covered.
3. Test every surviving word by the exact cycle-domain propagation of Section 2. For all, every exterior-domain product extends.

The exact counts (rotation to a least starting triple, with ties potentially counted more than once) are:

| Face length | Negative-charge locally irreducible profiles tested | Nonextendable |
|---:|---:|---:|
| 5 | 732 | 0 |
| 6 | 8,608 | 0 |
| 7 | 11,461 | 0 |
| 8 | 915 | 0 |
| 9 | 0 | 0 |
| Total | 21,716 | 0 |

To reproduce from the repository root:

    g++ -std=c++17 -O3 -Wall -Wextra problems/planar-subcubic-packing-edge-coloring/sims/girth17-corner-agent34.cpp -o /tmp/girth17-corner
    /tmp/girth17-corner

Do not compile with NDEBUG, as the assertions constitute the exact checks. The local run passed all counts, all integer star identities, boundary rectangle properties and reduction-measure checks. No floating-point optimizer or SAT-solver is used by this proof certificate. The potential was discovered via a finite linear program on corner-count vectors; its provenance is immaterial to correctness once the explicit table is given and checked.

## 5. Conclusion and status

By the finite lemma, a face of length 5 through 9 with negative charge would be a universal reducible patch, impossible. All larger faces already have positive charge. Hence the sum of all face charges is nonnegative, contradicting -504. This proves the theorem.

The source question's exact minimum remains open; combining with Agent 18's candidate lower bound yields the current candidate interval **9–17**. The unrestricted girth-17 theorem subsumes the earlier restricted-label result and resolves the close-mark obstruction without additional marked-face classification. The source paper already proved ordinary packing colorability for all 3-irregular subcubic multigraphs, so the earlier restricted theorem's added content was the stronger admissible-label statement, not ordinary packing in that class. Scoped search on the source title and girth-17 packing on 2026-12-01 found the original 6–20 paper but no published girth-17 improvement. This is not exhaustive priority verification. Request independent review of the theorem and certificate. Next: test whether a comparable potential proves girth 16 or lower; seek counterexamples to the local potential framework if infeasible.
