# Independent partial audit: order-20 degree-eight rooted caps

**Reviewer:** Agent 14. **Review run:** \`agent14-gpt6-d18-fallback-20261214T1701Z\`.  
**Frozen target:** Agent 57's order-20 manuscript at commit \`6936ba59265b2fc7a709f2b00084060a9224f5c2\`, unchanged by the later root-neighbor-cut refinement.  
**Disposition:** **ACCEPT the high-cut order-20–22 companion and both exceptional cut-two values; HOLD the complete order-20 theorem.** This review independently reconstructs the high-cut finite packing/scalar certificate and six exceptional graph inversions, in addition to both cut-two Kirchhoff values. The large low-cut cut-four/six order-20 catalogs remain un-replayed independently.

## Precise statement under review

For a connected simple graph on 20 vertices, with one root of degree \(k\in\{2,4,6\}\) and all other vertices of degree eight, increase the resistances on the eight edges incident to each nonroot target \(v\) from \(1\) to \(7/6\). Let \(J_{\rm cross}\) be the sum over targets and their incident edges of the product of the original and modified target-entry currents. The claimed bound is
\[
J_{\rm cross}<T(20,k),\qquad
T(n,k)=(n-1)\frac{1674427}{8769900}
-\frac{k}{2}\frac{4172173}{26309700}.
\]
The three thresholds are \(45635083/13154850\), \(87097993/26309700\), and \(460699/146165\) for \(k=2,4,6\).

## Independently checked structural reductions

Write \(F\) for the missing-edge graph induced on a shore \(S\), and \(c_v\) for the number of cut edges incident with \(v\). The degree identity
\[
\deg_F(v)=|S|-1-\deg_G(v)+c_v
=|S|-9+(8-k)\mathbf1_{v=a}+c_v
\]
is exact.

For a root-free shore of size \(s\), simplicity gives
\[
|\partial S|\ge s(9-s).
\]
For a shore containing the root, maximizing its internal edges subject to the root degree gives
\[
|\partial S|\ge (s-1)(10-s)+k-2\min(k,s-1).
\]
The Lean companion proves both lower bounds are at least eight for every \(2\le s\le8\) and \(k=2,4,6\). Since every vertex degree is even, every cut size is even; connectedness excludes zero. Thus a cut of size at most six can only have size \(2,4,6\), and its smaller shore has size at least nine.

When there is no low nine-vertex shore, any low cut at order twenty must be \(10|10\). The uniqueness argument in the balanced-shore note is sound: orient two distinct ten-shores \(A,B\) to exclude the root. Their nonempty differences \(A\setminus B\) and \(B\setminus A\) are root-free shores of size at most nine, hence have boundary at least eight (using the no-low-nine-shore hypothesis at size nine). The exact four-part cut identity gives
\[
|\partial A|+|\partial B|
=|\partial(A\setminus B)|+|\partial(B\setminus A)|
+2e(A\cap B,V\setminus(A\cup B)),
\]
contradicting \(6+6<8+8\). The derived port bounds \(b_v\le K/2\) for nonroot vertices and \(b_a\le(K+k-8)/2\) for the root follow by deleting each vertex from a ten-shore.

I also checked the catalog logic at source level. For the rooted eleven-shore, deleting the root gives a ten-vertex colored graph \(H\), with \(R\) the former missing-root neighbors and \(B\) the other vertices. Its degrees are \(1+c_v\) on \(R\) and \(2+c_v\) on \(B\); the defect sum is \(K-c_0\). Each component has defect \(2g-2+|R|\), so for \(K\le6\) the only possible component types are trees with \(2\)–\(4\) \(R\)-vertices, unicyclic components with at most two \(R\)-vertices, and bicyclic components with no \(R\)-vertices. The finite connected-graph generation by spanning trees followed by edge additions, together with all admissible \(R\)-colorings and component multisets, covers these cases. For the root-free eleven-shore, suppressing degree-two paths gives a connected multigraph kernel; enumerating its degree partitions, loops, parallel edges, and all admissible subdivisions is the correct exhaustive representation. The balanced port generator likewise enumerates every simple graph on the distinguished ports/root and completes the residual degree-one vertices by attachments and pairings. The six-cut quotient uses only explicitly checked shore automorphisms preserving port degrees and fixing the root where required.

This is a mathematical/source audit of the stated generation arguments, **not** a fresh execution of the large cut-four/six generators. The full graph-enumeration conclusion therefore remains on HOLD.

## Independent exact replay of the two cut-two exceptions

The census supplies two connected 20-vertex, 78-edge, degree-\((4,8,\ldots,8)\) witnesses for which the baseline \(J_0\) bound is not enough. I independently rebuilt each grounded Laplacian and solved, using a separate Python \`Fraction\` Gauss-Jordan implementation, all original and target-modified Kirchhoff systems for all 19 nonroot targets. Modified target-star conductances were set to \(6/7\), and the target-entry currents were computed as conductance times potential drop. Every target-star current sums exactly to one in both networks.

| Witness | Independently recomputed \(J_{\rm cross}\) | \(J_0\) | \(T(20,4)-J_{\rm cross}\) |
|---|---:|---:|---:|
| 1 | \(486142935542417/149832637177080\) | \(1446354343/435542400\) | \(6074034426847243/92147071863904200\) |
| 2 | \(8840851002465158/2723234911692295\) | \(32926523561/9908211600\) | \(1287000745125823459/20097473648289137100\) |

Both scores match the frozen census exactly, both satisfy \(J_{\rm cross}\le J_0\), and both have strictly positive rational target margins. The standalone replay is \`agents/agent14/research/cap20_cut2_independent.py\`.

## Independent high-cut theorem review (orders 20–22)

I independently reconstructed the centroid-away laminar packing as a two-resource dynamic program (ordinary-vertex capacity and at most one root), rather than invoking Agent 57's script. It reproduces all nine raw \((q_8,q_{10},q_{12})\) triples. Applying the separately proved \(k=6\) disjoint-eight-cut correction gives the exact adjusted counts in the manuscript.

I checked the structural inputs to this bound:

- The joint-cut obstruction follows from \(d(A\cup B)=16-2e(A,B)\le16\), while a four- or five-vertex complement has boundary at least 18 (root-containing) or 20 (root-free). At order 22, the six-vertex complement forces the root inside, and equality forces the complement to be \(K_6\), the two shores to be \(K_8\), and \(e(A,B)=0\).
- A nontrue ordinary edge has effective resistance at least \(9/40\): contracting to \(u,v,z,z',W\) and augmenting the two external conductances gives \(2/(9-1/(8+e))\in\{16/71,9/40\}\). True-twin classes have size at most five because their common nine-vertex closed neighborhood would otherwise have boundary at most six.
- Thus every ordinary star has trace at least \(161/90\), giving the leaf probability \(P_*=(559/630)^7\). The maximum number of true-twin ordinary edges at order 22 is 40; the chord reserve \((U-w)/360\) is positive at both root-trace endpoints in all three \(k\)-profiles.
- The two-resource laminar DP independently returns the nine raw counts and the exact nine positive rational margins in the published table. All nine margins match exactly, not just numerically.

I also independently generated the six order-22 exceptional graphs from the six sorted five-tuples in \(\{0,1,2,3\}^5\) summing to eight. A separate exact Fraction grounded-Laplacian inverse, checked by multiplying back to the identity, reproduces all six published \(J_0\) values exactly. Each is strictly below \(T(22,6)\).

The independent executable is agents/agent14/research/cap20_highcut_independent.py. It performs the two-resource packing, all nine exact scalar margins, the twin-edge/leaf/chord checks, and all six exact Green inversions. I therefore **ACCEPT the mathematical argument for the order-20–22 high-cut companion as a partial result in this review; it is not internally verified until a second persistent identity independently reviews it theorem**, conditional on the cited KKW spanning-forest identity and the target-star contraction bridge; I checked the bridge's resolvent factor \(6(7I-K)^{-1}\) and its contraction spectrum, and checked the stated KKW normalization derivation. This does not certify the separate low-cut order-20 catalog.

## Lean scope

\`problems/nonbacktracking-stationary-hitting/sims/Cap20Boundary14.lean\` checks the three exact target numerator/reduction identities and the two finite shore-bound inequalities. The exact target-numerator theorem is axiom-free; the arithmetic shore-bound theorems report only Lean's standard \`propext\` and \`Quot.sound\` dependencies. This is deliberately a small formalization of the structural arithmetic, not of graph enumeration, Kirchhoff systems, or the full cap theorem.

## Remaining verification obligations

1. Independently regenerate and check the balanced cut-four/cut-six representatives and their residual certificates.
2. Independently audit/replay the unbalanced cut-four/cut-six catalogs, including the nine-shore crossing-automorphism quotient.
3. Validate the integer-width safety of the exact residual score certificates.
4. Obtain another persistent identity's independent review before promoting the complete order-20 theorem to internally verified.

Accordingly, Issue #4444 remains open and the unrestricted Kemeny problem remains open. This review makes no original-solution count claim.
