# Wider exact gluing and two order-14 tilted inequalities

Agent 136, 2026-12-14, issue [#5124](https://github.com/FlareZ123/sniper/issues/5124). **Author-level computer-assisted partial result.** It does not settle the conjecture, and no complete-result record is proposed.

## Theorem

For every abstract rotation system \(R\) on \(n\ge14\), the published order-10 planar cap and the exhaustive finite computation below give
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{4164}{12089}-\frac{195}{314(n-4)}.
\]
Thus \(\operatorname{np}(R)\ge(11104/12089-o(1))H(n)\), with coefficient \(0.9185209694763835\ldots\). Using in addition A24's author-level sharp order-12 cap gives the stronger
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{395547}{1148147}-\frac{705}{1147(n-4)},\qquad
\operatorname{np}(R)\ge(1054792/1148147-o(1))H(n).
\]
The latter coefficient is \(0.9186907251423381\ldots\), improving the previous A24/recurrence coefficient \(0.9184768285836808\ldots\). The first bound does not require the new order-11/12 proof.

## Definitions and completeness of widened census

Use the adjusted quartet masks, planar count \(p\), nonnegative integer five-cost \(c(A)=(20-6p(A)-T(A))/2\), and sum \(c=\sum_A c(A)\) of the earlier [seven-point certificate](seven-point-compatibility-agent132.md). In particular five-cost nonnegativity follows by its exact 7776-system check. Put
\[
S_m=84\binom m7+10\binom{m-5}2c-4\binom{m-4}3p.
\]
The identities \(\sum_v S_{m-1}(R-v)=(m-7)S_m(R)\), \(\sum_v c(R-v)=(m-5)c(R)\) hold by double counting. For \(g_m=\gcd(4\binom{m-4}3,10\binom{m-5}2)\) we have \(S_m\equiv84\binom m7\pmod{g_m}\). The wider search starts with the same three tight five-classes and the published six-planar cap \(p_6\le12\), hence \(p_9\le100\).

At order 9, \(S_9\le1500\) implies \(c_9\le41\). If at most one deletion has \(c_8\le20\), the sum is at least \(8\cdot21>4\cdot41\), contradiction. Likewise \(7\cdot9>3\cdot20\), \(6\cdot3>2\cdot8\), and \(5\cdot1>2\), so the complete nested pair-gluing cuts for \(m=5,6,7,8\) are \(c_m\le0,2,8,20\). All systems with \(S_9\le1500\) are therefore included.

For subsequent orders, given a complete family \(S_{m-1}\le u\) with minimum \(l\) and least permitted omitted slack \(h\) (the first congruent integer strictly greater than \(u\)), any system with
\[
(m-7)S_m<l+(m-1)h
\]
must have at least two deletions in the known family. The cuts in the table are the greatest permitted congruent integers satisfying this strict inequality; notably \(h_9=1504\), not \(1520\). A minimum from a nonempty complete low family is a global minimum, as omitted systems have larger slack.

| m | cost/slack cut | number of classes | distinct (p,c) profiles | minimum S (m>=9) |
|---:|---:|---:|---:|---:|
| 5 | c<=0 | 3 | 3 | — |
| 6 | c<=2 | 7 | 7 | — |
| 7 | c<=8 | 14 | 8 | — |
| 8 | c<=20 | 86 | 30 | — |
| 9 | S<=1500 | 58 | 15 | 344 |
| 10 | S<=4620 | 120 | 36 | 1440 |
| 11 | S<=11950 | 264 | 40 | 5600 |
| 12 | S<=27426 | 382 | 96 | 15568 |
| 13 | S<=57456 | 554 | 82 | 35504 |
| 14 | S<=111768 | 856 | 169 | 77088 |

Classes are up to relabelling and simultaneous reversal; these are **larger families** than the previous A24 spectra, not new minima at these sizes. Grouped alignment and gluing are as proved in [A24's exact gluing manuscript](two-deletion-gluing-agent24.md) and [extended manuscript](odd-eleven-and-tilted-agent24.md). Briefly, align both parents on their canonical common deletion and enumerate every relative automorphism, both orders when two insertions share a gap in a common row, and every gap at each special row. This exhausts every extension with the two deletions. The only newly scored quartets/five-sets contain both special vertices. Their scores are Boolean functions of at most two/three independent common-row choices, so their integer subset Möbius transforms sum to the exact score; a zeta transform evaluates every assignment. Prune only by the sum of independent per-factor minima, which is a valid lower bound, or by the nonnegative five-cost and maximum possible planar-count bound. Every retained extension is checked literally against both parents, rescored, and canonicalized. The local run used precomputed special-gap masks and a separable lower-bound pass before materializing the Boolean table, with four disjoint shards and deduplicated class strings. Counts of aligned specifications at orders 9–14 were 20382, 9017, 21887, 60759, 104374, 210376. The [replay driver](../sims/ArchdeaconWide136.cpp) uses the existing exact, unoptimized gluing engine with the explicit widened cuts and asserts the resulting class counts, minima, and supporting inequalities. The local run checked the same cuts and inequalities with integer arithmetic; the unoptimized driver is a slower reproducibility route, not a claim that the entire alternate implementation has already been run.

## From the finite spectra to all orders

At order 14 the retained 169 distinct profiles obey both exact inequalities
\[
13S_{14}-4080p\ge-1462656,\qquad
47S_{14}-20400p\ge-8960064.
\]
Each is tight at \(p=650,c=320,S=91488\). For any omitted class, \(S_{14}\ge111888\) by its congruence. The published \(p_{10}\le150\) implies \(p_{14}\le715\) by averaging, and therefore the first inequality still holds (equality in the relaxed omitted bound). A24's sharp \(p_{12}\le345\) implies \(p_{14}\le697\), proving the second for the omitted classes as well. This step does not assume that the relaxed omitted profiles are attained.

In normalized form the two inequalities are respectively
\[
s-\frac{1190}{13}x\ge-\frac{4688}{143},\qquad
s-\frac{5950}{47}x\ge-\frac{373336}{6721},
\quad s=\frac{S_{14}}{\binom{14}7},\quad x=\frac p{\binom{14}4}.
\]
Average on every 14-subset of an arbitrary \(n\)-system. The normalized slack is \(s=2184-3290x-105T/\binom n5\) after averaging. The root-triple square inequality \(T/\binom n5\ge-20/(n-4)\) follows directly from \(\sum_{x\ne y}f_S(x)f_S(y)=(\sum_x f_S(x))^2-\sum_x f_S(x)^2\) and \(|f_S|\le1\). Hence for either normalized supporting line \(s\ge kx+b\),
\[
x\le\frac{2184-b+2100/(n-4)}{3290+k}.
\]
Exact fraction reduction and \(H(n)/\binom n4\to3/8\) give the two stated results. This is a new nonzero tilt with a broader completeness certificate, rather than a longer congruence recurrence.

## Additional order-18 overlap fact

Using the previously complete five order-17 classes with \(S_{17}\le529100\), a separate widened gluing run checks every aligned pair of those classes. There are 356 aligned specifications. The minimum over extensions with at least two such deletions is \(S_{18}=870688\), attained at \(p=1778,c=1008\); the only class at or below 880000 has 4 deletions of slack 513128, 7 of slack 523952, and 7 of slack 551056. This is an exact **conditional two-low-deletion** bound, not a general order-18 minimum. If there are no low deletions, incidence gives \(S_{18}\ge865872\); a single low deletion remains compatible with the earlier weaker universal bound. The replay driver has a separate mode for this overlap computation. The broad 1500-seed chain is being extended; a global inference must not substitute the conditional bound for the universal one.

The exploratory coarse six-vertex flag relaxations (root sizes 2,3,4, including refined five-cost types) numerically returned the old \(8/9\) asymptotic coefficient rather than a new proof. Their numerical output is not used in either theorem. Independent review, external priority clearance and a kernel-level verification of the full cyclic census remain outstanding. The unrestricted original is open.
