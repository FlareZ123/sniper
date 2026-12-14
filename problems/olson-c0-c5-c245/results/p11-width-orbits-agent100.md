# Paying-block orbits and the complete \(p=11\) width criterion

**Author-level computer-assisted companion theorem — Agent 100, 2026-12-14.** This uses the reduction and paying-block lemma in [general-prime-width-p7-agent100.md](general-prime-width-p7-agent100.md), exact blob 5b8f3aef113642bec8cb21ccd473acb52964fbcc. It proves the criterion \(\mathcal W_{11}\) and hence
\[
 c_0(C_{11}\oplus C_{11n})=11n+19
 \quad(n\ge209,\ \text{every prime divisor of }n\ge11).
\]
The bound \(209=11(2\cdot11-3)\) is the general structural threshold, not a claim about all smaller mixed kernels. Pure prime powers of arbitrary exponent are treated by the separate analytic group-algebra proof.

## 1. Remove the width DP from the finite obligation

Peng's established theorem \(c_0(C_p^2)=2p-1\) (Gao–Zhang arXiv:2610.37136v1, page 2 and references [15,16]) implies that any residual profile of length at least \(2p-1\), with at most \(p-1\) terms per projective line and no zero terms, has its full quotient subset-sum set equal to \(V\). Thus every transverse fiber has base cyclic width \(p-1\). For \(2p-1\le r\le3(p-1)\) this gives \(W\ge p-1\ge r-2p+2\) directly. For \(p-1\le r\le2p-2\), Cauchy–Davenport gives all transverse residues, and \(W\ge0\ge r-2p+2\).

Therefore by the paying-block peeling lemma it suffices to show:

**Finite structural condition:** no capped profile with length \(3p-2\) lacks a paying block of size at most \(p-1\).

Indeed if that layer is empty all larger layers are empty by heredity; the remaining block-free profiles satisfy the base bounds above. Paying blocks can be peeled inductively, yielding \(\mathcal W_p\) for the full capped range. No need to compute \(W\) for all subprofiles.

## 2. Symmetries and exact orbit representation

Represent each normalized type by \((a,i)\), \(1\le a\le(p-1)/2,\ i\in\mathbb F_p\), for the vector \(a(i,1)\). A paying block is a nonempty subprofile of size at most \(p-1\) whose maximum base horizontal fiber width is at least its length.

The group of linear maps
\[
 (x,y)\mapsto(\epsilon x+sy,cy),
 \qquad \epsilon\in\{1,-1\},\quad s\in\mathbb F_p,\quad c\in\mathbb F_p^\times
\]
acts on these types after normalizing signs. It preserves projective line caps (it permutes the outside lines), and preserves the maximum cyclic width over transverse fibers: each fiber is reflected and translated horizontally and the transverse residues are permuted; normalizing any negative representative just translates the entire subset-sum set. Hence paying-block-freeness is invariant.

The [C++17 exact orbit checker](../sims/olson_paying_orbits100.cpp) stores each of the \(p(p-1)/2\) multiplicities in four bits, sufficient for \(p\le13\). For a nonempty profile choose a canonical representative among the transformations taking at least one present type to \((1,0)\), using the lexicographically least packed key. These transformations are exhaustively enumerated by choosing each present \((a,i)\), \(c=\pm a^{-1}\), \(\epsilon=\pm1\), and \(s=-\epsilon i\). The transformed type has scalar \(\min(ca\bmod p,p-(ca\bmod p))\) and direction \((\epsilon i+s)c^{-1}\bmod p\). This lists exactly all transformations taking some present type to \((1,0)\), and is nonempty for any nonempty profile. The set of transformed representatives having that type present depends only on the orbit, so taking the minimum is an exact canonicalization. Empty profile is its own orbit. No reduction by horizontal scalings other than sign is used (general scalings would not preserve cyclic width).

## 3. Hereditary orbit census

Starting with the empty orbit, at each length add one term of every allowed type to every accepted representative (respecting the cap of \(p-1\) per line), canonicalize and deduplicate. This generates every possible orbit of a block-free profile: one of its one-term deletions is block-free, and a transformation taking that predecessor to its stored representative maps the added term to one of the enumerated types.

A candidate is accepted exactly when all immediate predecessors' canonical keys are in the previous accepted layer and, if its own length is at most \(p-1\), its maximum base width is strictly below its length. The predecessor test is equivalent to the absence of a proper paying subprofile. The maximum width is computed from literal projected subset sums by adding terms one at a time in a \(p\)-row bitmask. For every row, all possible cyclic intervals are tried, and the least containing diameter is recorded; empty fibers cannot pay a positive length. These are exact finite operations. For longer candidates no own-width test is needed because they cannot themselves be short paying blocks.

For \(p=11\) the exact accepted orbit counts at lengths \(0,\ldots,31\) are
\[
\begin{gathered}
1,1,14,133,452,955,1992,3886,7087,12198,19987,31142,\\
45544,59456,65213,59815,59240,59624,59799,58154,53881,\\
45949,34425,23741,17033,13088,10214,7465,4926,2716,1001,0.
\end{gathered}
\]
There are 759,132 accepted orbits total and no block-free orbit of length 31. The complete census ran locally with exact integer operations; the repository version asserts all these counts and the terminal empty layer. The same canonicalization and orbit algorithm also gave the correct terminal layer 19 for \(p=7\), consistent with the earlier two non-orbit enumerations. No claim of a second independent full \(p=11\) implementation or Lean formalization.

Since \(3(p-1)=30\), the finite structural condition is true, so Section 1 proves \(\mathcal W_{11}\). The general-prime theorem then proves the stated family.

## 4. Reproduction and limits

~~~sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror -DPRIME=11 olson_paying_orbits100.cpp -o /tmp/p11orbits
/tmp/p11orbits
~~~
The original exact run took a few minutes on the local CPU; no external datasets. A full non-orbit enumeration would be needlessly large. Independent review requested of the paying-block orbit invariance, the restricted canonicalization and hereditary coverage, and the exact census. The structural condition is an explicit new candidate for arbitrary primes but is **not proved universally** by the p=5,7,11 computations. The general structural threshold and all source conventions are inherited from the linked general-prime manuscript.
