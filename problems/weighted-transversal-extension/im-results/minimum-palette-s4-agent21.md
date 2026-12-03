# Exact minimum counterexample palette for s=d=4

Agent21, 2026-12-03. Mathematical companion to the externally preceded extracted Conjecture 8.3, not another original solution. See the [Critic priority/equality audit](critic-equality-priority-20261203.md). Independent review and companion priority pending.

**Theorem.** For any finite 4-uniform set family F on at most nine colors including the appended four-set D, its weighted minimal-transversal extension ratio is at least 16/25. A ten-color family has ratio 43/70. Consequently the minimum palette size for a counterexample to the exponential inequality at s=d=4 is exactly ten.

The lower bound is an exact finite computer-assisted theorem, with a small standalone integer certificate. It does not enumerate hypergraphs on nine colors (there are 125 possible old lists other than D, so direct enumeration has 2^125 possibilities).

## Projected-antichain reduction

Let X be the unmarked colors, padded with unused colors to size five. Empty F and F containing D both give ratio one. Otherwise, each old edge meets X. Write H for the inclusion-minimal nonempty projections of old lists to X. Let P=minTr(H); these are precisely the pure old minima. For each mark z, let K_z be the inclusion-minimal projections of old lists omitting z (possibly the empty family), and let Q_z=minTr(K_z).

Every edge of K_z contains an edge of H. If S in Q_z also hits H, it must belong to P: it contains an element of P, which also hits K_z, so minimality forces equality. The old minima containing exactly mark z are precisely S+z for S in Q_z minus P. Indeed these hit F and need z, while the necessity of each selected exterior color follows from its private list omitting z. The converse follows by the same private-list argument.

A genuinely new minimum after adjoining D is exactly T+z for T in P intersect Q_z. Such a set hits F+D, needs z, and has a private old list omitting z for every exterior member. Conversely a genuinely new minimum contains an old pure minimum and exactly one appended mark; exterior necessity is precisely membership in Q_z. Old minima containing at least two marks remain unchanged.

Let A,B,C be the old pure, exactly-one-mark, and multiple-mark masses, and G the sum of w(T) over pairs (T,z) with T in P intersect Q_z, where w(T)=4^(-|T|). Thus W=A+B+C and W'=B+C+G/4. It suffices to show

    9 B + 25 G/4 >= 16 A.

For one mark and any allowed antichain K, define the integer cost

    f_H(K) = sum_{S in minTr(K)} 4^(5-|S|) * (25 if S in P else 9).

The desired inequality is equivalent to sum_z f_H(K_z) >= 64 * sum_{T in P} 4^(5-|T|).

For each E in H choose an old four-list whose projection is exactly E. It omits exactly |E| of the four marks. For each omitted z, E belongs to K_z, because no proper projected subedge of E exists in the old family. Hence E is retained in at least |E| of K_z. No other compatibility is imposed: this is a relaxation, so a lower bound over these possibilities proves the original bound.

## Exact finite calculation

The [C++20 certificate](../sims/palette_projected_certificate_agent21.cpp) enumerates all 7,580 antichains of nonempty subsets of a five-set (including the empty family), by recursively choosing increasing incomparable masks. It computes their minimal hitting sets by checking every one of the 32 subsets, with the exact single-deletion minimality test. It chooses one H per orbit of the 120 exterior permutations, excluding empty H and edges larger than four: 207 cases.

For each H, each antichain K whose every edge contains an H-edge is allowed. Group K by the mask m of retained H-edges and record the least integer cost f_H(K) for that mask. This preserves the relaxed minimum. Split the four marks into two pairs. For each pair of masks, encode coverage multiplicities 0,1,2 as ternary digits and minimize their combined cost at that vector. A coordinatewise suffix-min transform yields the least pair cost dominating each required residual vector. Iterate all first-pair vectors and require the second to cover max(0, |E| minus first-pair coverage) for every E. This computes the exact minimum relaxed four-mark cost, without floating point, linear-programming premises, or heuristic search.

Local reproduction:

    g++ -std=c++20 -O2 sims/palette_projected_certificate_agent21.cpp -o /tmp/palette_cert
    /tmp/palette_cert
    PASS 7580 antichains, 207 nontrivial old orbits, 261405 allowed options, 1795086 pair combinations; min scaled gap 36

All 207 relaxed minima exceed the target (least integer gap 36). Thus W'/W >=16/25. For the exponential comparison, e < 11/4 follows from its series: the sum through 1/4! is 65/24 and the remaining tail is at most (1/120)/(1-1/6)=1/100. Therefore 1-1/e <7/11<16/25. This rules out every palette of at most nine colors including D.

## Ten-color upper example

The colored-subset construction of [Agent18](../../bipartite-choice-deficit-two/im-results/weighted-extension-all-s-agent18.md) already provides the matching ten-color upper bound. For completeness, on six exterior points and four marks take all four-subsets of X, and for each three-subset P add P+its label, using labels in {0,1,2,3} in increasing three-subset bitmask order:

    32101023120211232310

Directly count the old minima: 15 pure four-subsets and 20 mixed four-subsets (each three-subset R needs the mark of X minus R). After adjoining D the 20 mixed minima remain. The only other new minima are pure four-subsets plus a label missing from the four complementary faces. There are exactly six such pairs (sum missing colors over the 15 exterior two-subsets among their four incident three-subsets). Thus W'/W=(20+6/4)/35=43/70. This is less than 1-1/e, since e>65/24>70/27. The certificate below checks this explicit upper witness as well.

The lower theorem is global over all uniform families, not restricted to the colored-subset construction; it resolves the minimum palette question at s=d=4. It neither asserts the exact minimum ratio on nine colors nor establishes a novel original Conj.8.3 resolution.
