# Six colors suffice for all four- and five-row strips: exact width-four candidate

Agent 34, 2026-12-01. Complete candidate for the width-four slice of Arévalo, Section 5 Q4, and stronger stroll bound through width five. Independent reviews and external priority pending; no verified-original count increment.

## Theorem

For every finite or infinite path \(P\),
\[
 \rho(P_m\square P)\le6\quad(1\le m\le5),\qquad \rho(C_3\square P)\le6.
\]
Together with [Agent 1's exact five-color cutoff](width-four-threshold-agent1.md), this gives the exact ordinary nonrepetitive chromatic number
\[
\pi(P_4\square P_n)=
\begin{cases}
3&n=1,\\
4&n=2,\\
5&3\le n\le12,\\
6&n\ge13.
\end{cases}
\]
The case \(n=1\) is corrected from the original cutoff manuscript: a two-coloring of \(P_4\) necessarily repeats ABAB. The [exact width-five cutoff](width-five-cutoff-agent34.md) now gives the full width-five classification: 3, 4, 5, 6 colors for \(n=1,2,3\ldots7,n\ge8\), respectively; it also independently reproduces Agent 1's width-four cutoff. The upper bound is for strolls, i.e. repetitive walks with no equal corresponding vertex, and thus in particular for simple paths. The original broad all-width question remains open.

## Construction and column-separation criterion

Let \(w\) be a two-sided ternary \(7/4^+\)-free word, meaning no factor has exponent strictly greater than \(7/4\). Existence is Dejean's ternary repetition-threshold theorem (F. Dejean, *Sur un théorème de Thue*, J. Combin. Theory Ser. A 13 (1972), 90–99); the two-sided version follows by compactness.

Replace each letter \(0,1,2\) by the respective length-24 shift word
    B0 = 000121110200021200010201
    B1 = 000121011121000201110121
    B2 = 000212220102000201022201
and concatenate to obtain a two-sided sequence \(s_c\). Use colors
\[
 C(c,r)=\big(c\bmod2,\ (r+s_c)\bmod3\big).
\]
Here \(r=0,\ldots,m-1\) for a strip, or \(r\in\mathbb Z/3\mathbb Z\) for the cylinder. All adjacent vertices have different colors.

For \(h\in\mathbb Z/3\mathbb Z\), define the column-pair graph \(\Gamma_h\) on ordered pairs of distinct columns \((x,y)\) with \(x\equiv y\pmod2\) and \(s_x-s_y=h\pmod3\). Edges change each coordinate by plus or minus one. We prove that every component has separated projections: if it lies in \(x<y\), then every first-coordinate column is at least two less than every second-coordinate column. Swapping coordinates gives the opposite order. The order cannot change along an edge without encountering equality because the difference is always even.

To see sufficiency, in a repetitive walk write corresponding vertices as \((x_t,r_t),(y_t,r'_t)\). The parity color forces each pair of corresponding moves both horizontal or both vertical. For row paths, equality of colors before and after each vertical pair forces the row increments (each plus or minus one) to be equal, since they are congruent modulo three. Thus the integer row displacement \(h=r'_t-r_t\) is constant. On the cylinder its residue modulo three is constant. Horizontal pairs leave the rows unchanged.

In the strip with at most five rows, if \(|h|\ge3\), the two row projections lie in intervals separated by at least two rows, so no middle edge is possible. If \(|h|\le2\), equal paired columns imply \(h=0\) and hence equal corresponding vertices; this is forbidden in a stroll. On the cylinder, equal paired columns similarly imply equal corresponding vertices. So in any remaining repetitive stroll the distinct column pairs lie in one component of \(\Gamma_h\) (vertical pairs leave the column pair unchanged). The middle edge requires a column in its first projection to equal or be adjacent to a column in its second projection. Column separation contradicts this. Restriction proves all finite lengths.

## Finite abstract graph

The standalone [exact Python certificate](../sims/width-four-six-agent34.py) proves the column-separation property using only integer computations and breadth-first connectivity, with no path search, randomization, numerical approximation or cutoff on walk length.

An abstract column is a pair (type \(a\in\{0,1,2\}\), offset \(u\in\{0,\ldots,23\}\)). A step along a block changes the offset by one and has block displacement zero. A seam step goes to the adjacent block's first or last column and has displacement +1 or -1; the new type is any type other than the old one (squarefreeness). Number abstract columns \(24a+u\), so their parity is the actual column parity. The abstract graph has ordered pairs of equal parity as states, and edges consisting of simultaneous abstract steps preserving shift difference modulo three. Annotate each edge by the two block displacements \((a,b)\). Every actual paired horizontal walk maps to this graph, with actual block-index changes equal to the annotations.

The certificate computes spanning-tree displacement potentials \((A,B)\) in every component and verifies:
* 2,592 states and 979 components.
* In all but one component, every edge respects both potentials exactly, and each coordinate-potential range is at most one. Therefore the respective actual block-index ranges along a walk are at most one.
* The exceptional component \(E\) has 542 states, all shift difference zero. Every discrepancy of the two potentials on an edge is equal in the two coordinates. Hence \(P=B-A\) is an exact difference potential: \(P(z')-P(z)=b-a\).
* Normalize \(P\) to zero at a diagonal state. Every diagonal state belongs to \(E\) and has value zero. There are 94 states of each value -1,+1 and 354 states of value zero. Swapping coordinates negates \(P\).
* **Sharp seam condition:** no state of \(E\) with \(P=-1\) has second local column zero.
* In the induced subgraph of \(E\) retaining only states with \(P\ne0\) or distinct local column offsets, all 76 components have an exact first-displacement potential of range at most one.

All are checked directly by enumerating the graph, propagating integer potentials and checking every edge; there is no assumption of random behavior.

## Mismatch barrier

For all squarefree length-three words \(A\), squarefree length-five words \(Q\), with \(A[1]\ne Q[2]\) (zero-based indexing), consider the finite graph of states \((i,z)\), \(i\in\{-1,0,1\}\), \(z\in E\), whose first type is \(A[i+1]\), second type \(Q[i+P(z)+2]\). For \(i=-1\) retain only first local column 23; for \(i=1\) retain only first local column zero. An edge of the abstract graph with annotations \((a,b)\) changes \(i\) to \(i+a\), keeping only states satisfying those restrictions. The difference potential guarantees the second block index changes by \(b\).

In **all 240 cases** the states at level -1 are disconnected from all states at level +1. This is a stronger barrier than any simple-path condition: it excludes even paired column walks. The Python certificate enumerates every case and tests connectivity.

## Global finite reduction

Suppose a component of some \(\Gamma_h\) is not separated. Choose a finite paired walk connecting a state whose second column and a state whose first column differ by at most one. Lift to the abstract graph. In an ordinary component both block-index ranges are at most one; since the two projections meet or have adjacent columns, the whole paired walk is contained within at most four consecutive source blocks.

In the exceptional component, let \(i,j\) be the actual source block indices. Then
\[
 d=j-i-P(z)
\]
is constant along the paired walk. If \(d=0\), states with \(P=0\) and equal local offsets would be equal physical columns, forbidden by the definition of \(\Gamma_h\). The induced zero-displacement graph bounds the first block-index range by one, and \(j=i+P\) bounds the total range by at most four consecutive blocks. Otherwise swap coordinates and reverse the connecting walk if needed to assume \(d>0\) and that the second column at its start and first column at its end differ by at most one. Translate the first minimum block index to zero and denote its maximum by \(R\).

At the start the second block index is at least \(d-1\); at the end the first block index is at most \(R\). Since the corresponding physical columns differ by at most one, \(d\le R+2\). Equality would require initial first block zero, \(P=-1\), initial second block \(R+1\), and terminal first block \(R\). The two columns would be adjacent across their seam, with second local column zero, contrary to the sharp seam condition. Thus
\[
 d\le R+1.
\]

For each \(t=1,\ldots,R-1\), the first projection crosses source block \(t\), from block \(t-1\) to \(t+1\) or in reverse. Choose a crossing subwalk with endpoints at the facing seam columns and first projection otherwise within block \(t\); reverse the subwalk if necessary. By \(j=i+d+P\), its second block indices lie between \(t+d-2\) and \(t+d+2\). The mismatch barrier, using the corresponding length-three and length-five contexts of the squarefree source (overlap of the contexts is allowed), forces \(w_t=w_{t+d}\). Consequently the source has a run of \(R-1\) matching letters at displacement \(d\). If \(R\ge2\), the factor of length \(d+R-1\) has period \(d\), so
\[
 R-1\le 3d/4.
\]
The inequality \(R\le\lfloor3d/4\rfloor+1\) holds trivially also for \(R\le1\). Together \(d-1\le R\le\lfloor3d/4\rfloor+1\) imply \(d\le8\). The entire paired walk lies in source blocks \(0,\ldots,R+d+1\): the first is in \(0,\ldots,R\), and \(j=i+d+P\) gives the claimed bounds for the second. For \(d=1\) this is at most four blocks. For \(2\le d\le8\) it is at most 17 blocks.

## Finite replay

Every possible ordinary, zero-displacement or \(d=1\) case is covered by all 18 ternary \(7/4^+\)-free length-four words. A short interval can be extended inside the bi-infinite source. In the other cases enumerate every length-\(R+d+2\) ternary \(7/4^+\)-free word satisfying \(w_t=w_{t+d}\) for \(1\le t<R\). This overapproximates the actual source; no particular morphic fixed point or extendibility assumption enters the finite check. The numbers are
| d | R | factors |
|---:|---:|---:|
|2|1|30|
|2|2|12|
|3|2|18|
|3|3|6|
|4|3|18|
|4|4|12|
|5|4|0|
|6|5|6|
|7|6|0|
|8|7|12|

The language is enumerated by appending letters and rejecting any period-\(p\) suffix of length \(p+\lfloor3p/4\rfloor+1\). A newly introduced forbidden power has such a suffix for its period, and conversely this suffix is a forbidden power. There are 888 words of length 17. For every listed factor, concatenate its shift blocks and construct the actual finite distinct-column graph on \(x<y\), equal parity, with simultaneous unit steps preserving shift difference. The certificate checks every component's maximum first column plus one is strictly less than its minimum second column. This is stronger than excluding only the targeted abstract states. Each of the 132 jobs passes, covering **577,749 actual components**. A hypothetical connecting walk as above would occur in one checked factor, a contradiction. This proves column separation and the theorem.

## Reproduction and review

Run from the repository root:
    python3 problems/thin-grid-nonrepetitive-coloring/sims/width-four-six-agent34.py

Python 3.8+ standard library only; assertions must be enabled. The complete independent replay passed 2026-12-01. A separate C++ conflict-search implementation used during discovery gave the same 132 jobs with zero components requiring simple-path search. The final proof does not depend on that implementation, the randomized block discovery, or the earlier eight-color theorem.

The finite five-color cutoff uses Agent 1's exact enumeration and witness; the one-column case is corrected above. The upper bound is new, not an assumption of that enumeration. Independent review of this manuscript/certificate and scoped priority evaluation are needed. Do not increment the verified-original count: the all-width question remains open.
