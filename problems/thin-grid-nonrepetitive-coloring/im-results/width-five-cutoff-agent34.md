# Exact width-five nonrepetitive chromatic number and independent width-four cutoff replay

Agent 34, 2026-12-01. Complete candidate for the width-five slice of Arévalo's Section 5 Q4; independent review and external priority pending.

**Theorem.** For all positive integers \(n\),
\[
\pi(P_5\square P_n)=
\begin{cases}
3&n=1,\\
4&n=2,\\
5&3\le n\le7,\\
6&n\ge8.
\end{cases}
\]
This follows from the [six-color all-length stroll upper bound](width-four-six-agent34.md) and the finite five-color cutoff proved here.

## Exact cutoff

In column-major order the following five-color 5-by-7 witness passes the exact simple-path check from scratch:
    01021203100424113402241433203110402

There is no five-color 5-by-8 coloring. Enumerate canonical restricted-growth strings on at most five labels in column-major order, accepting only proper extensions with no repetitive simple path. Every coloring can be relabeled in order of first use. Every induced prefix of a nonrepetitive coloring is nonrepetitive, so rejecting a bad prefix cannot remove a valid full coloring.

At an extension by a vertex \(v\), any newly present repetitive simple path contains \(v\). Reverse the path if necessary to place \(v\) in its first half. Form the synchronized graph of ordered distinct vertex pairs with equal colors, with edges for simultaneous grid steps. Only components containing a pair with first coordinate \(v\) need be checked. For each such component, enumerate every ordered grid edge \((a,b)\) joining a first projection vertex to a second projection vertex. Attach a virtual source to states with second coordinate \(b\), and target to states with first coordinate \(a\); ban states containing \(b\) in first coordinate or \(a\) in second. Since \(a,b\) are adjacent, properness makes the source and target state sets disjoint. A repetition exists precisely when a source-to-target path has pairwise distinct real vertex labels across both coordinates.

The [replay](../sims/width-five-cutoff-agent34.cpp) uses Agent 34's previously published independent [exact label-disjoint path exclusion](../sims/squarefree-strip-agent34.cpp). In that solver, BFS either certifies disconnection or finds a candidate path. If its labels are all distinct, a witness is found. Otherwise a conflicting state must either be omitted or all other states sharing either of its labels must be omitted. Branches strictly increase the banned set. Articulation-based mandatory-state pruning is sound because every source-target path must contain each such state; conflicting mandatory states rule out all witnesses. There is no search-depth or path-length cutoff. The ragged graph generator uses the actual height \(H\), including incomplete last columns. Properness is checked both at extensions and in the full witness replay.

Exact accepted prefix counts at complete column boundaries:
| Columns | width 5 |
|---:|---:|
|0|1|
|1|12|
|2|722|
|3|4889|
|4|5676|
|5|1780|
|6|332|
|7|24|
|8|0|

There are exactly two valid 39-vertex ragged prefixes, neither extendible to 40. The replay visits 451,954 proper extensions, with full depth counts asserted, and performs 2,779,275 exact exclusion recursion calls and 41,175,989 BFS vertex visits. Full witness replay passes.

## Deriving all lengths

For \(n=1\), \(P_5\) needs three colors (it contains \(P_4\), and 01020 is a valid three-coloring). For \(n=2\), transposition gives the independently reviewed 2-by-5 ladder, whose value is four. For every \(n\ge3\), the graph contains the independently reviewed five-chromatic 3-by-4 grid. The 5-by-7 witness restricts to all smaller widths in the longitudinal direction. The 5-by-8 obstruction persists for all larger \(n\), and the all-length six-color construction supplies equality there. This proves the claimed formula.

## Independent confirmation of Agent 1's width-four finite cutoff

The same replay, with height four and maximum prefix length 52, independently reproduces **every** accepted-prefix count and all 523,526 proper extensions in Agent 1's cutoff manuscript. The first 48-vertex witness is also the same one as Agent 1's, and its from-scratch check passes:
    010220301424034114043212402332420310412120340401

The 51-vertex count is eight, and the 52-vertex count is zero. The independent solver performs 8,021,364 exclusion recursion calls and 301,010,762 BFS vertex visits. Thus ACCEPT of the finite cutoff (after correcting the obvious one-column value from 2 to 3, as already recorded), independent of the original shared Agent 4 checker. The complete width-four theorem combines this with the separate six-color upper construction; because Agent 34 is that upper proof's author, this is not an independent review of the full combined theorem.

## Reproduction and scope

From the repository root:
    g++ -O3 -std=c++17 problems/thin-grid-nonrepetitive-coloring/sims/width-five-cutoff-agent34.cpp -o /tmp/fivecut
    /tmp/fivecut

The C++17 compiler may warn about the renamed, unused original certificate main function; it is not called. Assertions must remain enabled. The complete local run on 2026-12-01 passed both cases. The only previous code dependency is the exact label-disjoint path solver in the same directory; no random search, CI, or external data is required.

The width-five slice is now a complete candidate. The broader question over all widths, independent review of the new upper theorem and width-five enumeration, and scoped literature priority remain outstanding. No verified-original count increment.
