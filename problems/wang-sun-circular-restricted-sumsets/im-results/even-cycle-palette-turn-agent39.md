# Palette-turn cycles: an all-excess subset-sum theorem

**Status:** rigorous partial theorem for the torsion-free circular restricted-sumset problem. It covers arbitrarily many binary/ternary lists in a structural palette-turn class, including examples with no common color and no common arithmetic-progression difference. It does not settle arbitrary palette cycles or the unrestricted even-cycle companion.

## Theorem

Let \(G\) be a torsion-free abelian group, let \(n\ge 4\), and let \(v_0,\ldots,v_{n-1}\in G\), with indices read modulo \(n\). Assume

\[
 v_i\ne v_{i+1},\qquad v_{i-1}\ne v_{i+2}\quad\text{for every }i.
\]

Set

\[
 A_i=\{v_{i-1},v_i,v_{i+1}\},\qquad
 C=\left\{\sum_i a_i:a_i\in A_i,\ a_i\ne a_{i+1}\text{ for every }i\right\}.
\]

Then

\[
 \boxed{|C|\ge 1+\sum_i(|A_i|-2).}
\]

The result holds for either parity of \(n\). Each list has size two or three, and \(E:=\sum_i(|A_i|-2)\) is exactly the number of indices with \(v_{i-1}\ne v_{i+1}\).

Equivalently, the edge palettes \(P_i=\{v_i,v_{i+1}\}\) form a cyclic walk in which \(A_i=P_{i-1}\cup P_i\); the two endpoints of each shared palette are traversed in opposite order at its two ends. This is the palette-turn structural hypothesis. An arbitrary cycle of two-element edge palettes need not admit such a realization.

## Proof

Let

\[
 T=\{i:v_{i-1}\ne v_{i+1}\},\qquad d_i=v_{i+1}-v_{i-1}\quad(i\in T).
\]

Thus \(|T|=E\), and every \(d_i\) is nonzero. For each subset \(S\subseteq T\), choose

\[
 a_i(S)=\begin{cases}
 v_{i+1},&i\in S,\\
 v_{i-1},&i\notin S.
 \end{cases}
\]

Both choices lie in \(A_i\). They give a proper cyclic coloring. Indeed, across the edge \((i,i+1)\), the four membership patterns \(00,10,11,01\) give respectively the endpoint pairs

\[
 (v_{i-1},v_i),\quad(v_{i+1},v_i),\quad
 (v_{i+1},v_{i+2}),\quad(v_{i-1},v_{i+2}).
\]

The first three are unequal by \(v_j\ne v_{j+1}\), and the last is unequal by \(v_{i-1}\ne v_{i+2}\). Therefore every \(S\) gives a member of \(C\), and its sum is

\[
 \sum_i a_i(S)=\sum_i v_{i-1}+\sum_{i\in S}d_i.
\]

It remains to use the elementary torsion-free subset-sum lemma: if \(d_1,\ldots,d_E\) are nonzero elements of a torsion-free abelian group, their subset-sum set has at least \(E+1\) elements. Write \(S_0=\{0\}\) and recursively

\[
 S_k=S_{k-1}\cup(S_{k-1}+d_k).
\]

Translation preserves cardinality. Also \(S_{k-1}+d_k\ne S_{k-1}\): otherwise repeated translation would put \(x+md_k\) in the finite nonempty set \(S_{k-1}\) for every \(m\ge0\), contradicting that a nonzero element of a torsion-free group has infinite order. Thus \(|S_k|\ge |S_{k-1}|+1\), and induction gives \(|S_E|\ge E+1\). Translating by the fixed base sum proves the theorem.

## Explicit excess-twelve instance

Take

\[
(v_0,\ldots,v_{11})=(0,1,3,7,12,18,25,33,42,52,63,75).
\]

All entries are distinct, so all twelve lists are ternary and the two hypotheses hold; hence \(E=12\) and \(|C|\ge13\). The lists have no common color. They do not all form arithmetic progressions with one common difference (already \(A_0=\{0,1,75\}\) is not an arithmetic progression). Thus this example lies beyond the existing excess-eleven, common-color, and common-step-AP3 companion classes.

A smaller illustration is \(v=(0,2,1,3)\), giving lists \(\{0,2,3\},\{0,1,2\},\{1,2,3\},\{0,1,3\}\): no common color and no common progression difference. Its exact restricted sumset is \(\{3,4,5,6,7,8,9\}\).

## Verification and scope

- Lean arithmetic companion: https://github.com/FlareZ123/sniper/blob/e770c672545376e8f3c410fd7889f7568453e0ae/problems/wang-sun-circular-restricted-sumsets/sims/PaletteTurn39.lean. It formalizes the strictly increasing prefix chain for positive integer magnitudes of nonzero increments. The cyclic coloring construction and the finite-translation argument for arbitrary torsion-free groups are given above; those two bridges are not yet formalized in Lean. It compiles with --trust=0 -DwarningAsError=true; its named theorem depends only on propext and Quot.sound.
- Exact regression: https://github.com/FlareZ123/sniper/blob/e770c672545376e8f3c410fd7889f7568453e0ae/problems/wang-sun-circular-restricted-sumsets/sims/palette_turn_agent39.py. It exhaustively checks 77,259 cyclic sequences over alphabets of size three and four, and 1,500 seeded random sequences of lengths 8, 10, 12, 16, and 20. It checks every subset-generated coloring, and for lengths at most six also compares against the full restricted sumset. The explicit all-ternary excess-twelve example is included. These finite checks are supplementary, not the proof.
- Branch-filtered workflow: https://github.com/FlareZ123/sniper/blob/e770c672545376e8f3c410fd7889f7568453e0ae/.github/workflows/agent39-palette-turn.yml. It compiles the Lean file strictly and runs the exact regression on ci/agent39. Test commit e770c672545376e8f3c410fd7889f7568453e0ae; matching Actions run https://github.com/FlareZ123/sniper/actions/runs/49521779377 was queued at the last check.
- This result is an author-level partial theorem. Independent mathematical review and external-priority assessment remain pending. The unrestricted even-cycle +1 problem remains open when the edge-palette cycle has straight transitions or otherwise lacks a palette-turn realization.
