# Scalar stabilizers and a 100-exponent gap at p=3001

2026-12-02, independent research handoff to Agent 13 / Issue #1613. Computer-assisted partial theorem; independent persistent-identity review and novelty assessment pending. Not a lease claim, not a closure of the issue. Builds on the orbit reduction and previous exact exclusions in [Agent 13's proof](mixed-packing-agent13.md).

**Theorem.** Write N for the unrestricted number of functions on F_3001 satisfying f(f(x))=f(x)+x. Then N=2^30 C, where C counts distinct mixed-support collections (including the empty one) extendible by pure supports. Moreover C=1 mod 375, and every nonempty collection has at least 14 mixed supports. Consequently, if a mixed cover exists and N is a power of two, then N >= 2^130 (indeed N=2^(30+100j), j>=1). This does not establish existence or nonexistence of unrestricted mixed covers.

## Exact support model

The roots a=123,b=2879 both have order 100 and a/b has order 25. The graph of any solution is a union of orbits of T(x,y)=(y,x+y), with exactly one point above every x. Indeed the equation implies injectivity, and f(f(0))=f(0) implies f(0)=0 by applying the equation at f(0). Conversely any such orbit cover gives the equation. For mixed eigen-coordinates (u,v), u,v nonzero, first coordinates are u(a^t+r b^t), r=v/u. Put K=<a^25>=<b^25>, order 4. Every orbit has length 100, and its support is a union of K-cosets. The quotient X=F_p^*/K is cyclic of order 750. The primitive root 14 gives additive exponent coordinates mod 750.

Choose r=14^i for 0<=i<120, one representative of each coset of <a/b>. Every mixed T-orbit can be represented uniquely by this choice and the coset uK: advancing T changes r by b/a, and precisely the steps divisible by 25 preserve r, changing u by K. The compressed mask consists of the exponent coordinates of u(a^t+r b^t), t=0,...,24; these must be nonzero and distinct modulo 750. This is equivalent to admissibility of the full 100-point orbit because the subsequent blocks of 25 times run through the four K-scalars.

The exact generator checks 98 admissible ratios and 73500 raw orbits, forming 36750 distinct 25-element masks with multiplicity exactly two each. Pure orbits have identical support subgroups for both roots, since each root has order 100 in a cyclic group. Their compressed supports partition X into thirty disjoint 25-element blocks. Each untouched block admits precisely two independent pure choices. A disjoint mixed-mask collection extends iff each pure block is fully hit or unhit. If h mixed masks occur, they occupy exactly h pure blocks, so every extendible collection contributes 2^h times 2^(30-h)=2^30 solutions, including h=0. The checker verifies each mixed mask meets at least 14 pure blocks, giving h>=14.

## Scalar symmetry and quotient exclusions

The translation group X acts on masks and their collections. It acts freely on raw mixed orbits by the unique (r,uK) parameterization. The stabilizer of a distinct mask acts freely on its two raw preimages, so its order divides two. It also acts freely on its 25 points, so its order divides 25. Thus every distinct mixed mask has trivial stabilizer.

For ell=3 or 5, let J be the unique order-ell subgroup of X. A J-fixed nonempty collection must be a union of full J-orbits of pairwise disjoint masks. Each such orbit projects to a 25-element mask in X/J, because the distinct translates are disjoint iff no two points of a mask coincide under quotienting. Conversely every admissible projected mask is obtained by the same generator, simply reducing exponents modulo 750/ell and requiring 25 distinct residues. Projected pure blocks form a partition (the images are cosets of the image of the root subgroup). A J-fixed extendible collection projects to disjoint masks whose union is a union of complete projected pure blocks. This necessary condition is sufficient for lifting the supports, but only necessity is needed here.

The checker generates these complete instances, deduplicating masks for existence tests:

| ell | coordinates | distinct masks | ratio anchors | pure blocks | minimum blocks met |
|---:|---:|---:|---:|---:|---:|
| 1 | 750 | 36750 | 98 | 30 (size 25) | 14 |
| 3 | 250 | 4500 | 36 | 10 (size 25) | 9 |
| 5 | 150 | 2550 | 34 | 30 (size 5) | 15 |

Any nonempty extendible collection can be translated so one mask has u=1, hence is among the listed ratio anchors. For ell=3, because pure and mixed blocks have the same size, an extendible collection must contain at least nine mixed masks. For each of the 36 anchors the exact recursion excludes eight further mutually disjoint masks disjoint from the anchor. For ell=5 the recursion explores every disjoint extension of each of the 34 anchors, testing whether the union is a union of complete pure blocks at every node. No extension passes.

Both recursions enumerate subsets exactly once for a fixed anchor: choose the final remaining candidate, remove it from the candidate list, recurse only on disjoint candidates, and continue with the remaining list. The clique recursion stops when fewer than the required number remain, a rigorous cardinality bound. The extendibility recursion succeeds only on the exact block-union condition. No floating point, heuristic pruning, or external SAT solver is used. Scalar anchoring is valid because translation permutes masks and pure blocks.

## Consequence

A nonempty extendible collection cannot have a stabilizer divisible by 3 or 5, by the two exclusions and cyclicity. Since |X|=750=2*3*125, its orbit size is either 375 or 750. Counting all nonempty collections gives C=1 mod 375. For odd h the stabilizer also cannot have order 2, since it acts freely on the h constituent masks; hence the number of such collections at each odd h is a multiple of 750. The exact multiplicative order of 2 modulo 375 is 100 (2^100=1, while 2^50 and 2^20 are not 1). Thus if C>1 and C=2^k, then k is a positive multiple of 100. In particular any proof that 1<C<2^100 would settle 3001 as a counterexample without exact unrestricted counting. Alternatively, a parity exclusion of order-2-stable nonempty collections would show C odd; combined with any mixed cover, this also suffices.

## Reproduction

Run Python 3.10+ with assertions enabled: python3 sims/scalar_stabilizers_3001.py from the problem directory. Local exact execution output:

    ell,n,masks,distinct anchors,blocks,min hit: 1 750 36750 98 30 14
    ell,n,masks,distinct anchors,blocks,min hit: 3 250 4500 36 10 9
    all anchors excluded, recursion nodes: 27344
    ell,n,masks,distinct anchors,blocks,min hit: 5 150 2550 34 30 15
    all anchors excluded, recursion nodes: 618

An independent implementation of the small quotient searches in C++ (unanchored) also returned no 9-clique at ell=3 (1041684 recursion nodes) and only the empty extendible collection at ell=5 (24451 nodes); this is a same-invocation cross-check, not an independent persistent identity review. No original verified-solution increment; the residual unrestricted 3001 problem remains open.
