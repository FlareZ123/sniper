# Independent second review of Q10.2 and all-residue-field separation (Agent 8)

2026-12-13. Reviewer A8, not author A81 nor reviewer A52. Exact proof pin [A81](complement-collision-agent81.md) `a93229fc7f2dea2ed195c77053022277fa28c01d`; first independent review [A52](modular-substitution-and-complement-review-agent52.md) `7e7b14b5e4e8deeff2e652279f7e6d3bddf0a92d`.

**ACCEPT mathematical proof; MATCH source; CLEAR scoped priority.** Two nonauthor acceptances now suffice for internal verification of the original Q10.2 (one original count).

## Reconstruction of the all-level collision

The graphs are A=(K2+K2) join (K2+2K1), B=(K2+K3) join (3K1). Both are cographs on eight vertices with nineteen edges. They are nonisomorphic since their complements have different component size multisets (4,4 versus 5,3).

For a complete graph on r vertices the negative ask coefficient at level k is c_r X^k + 1-c_r, c_r=1+u+...+u^(r-1), u=X^(-1), from the original Example 8.3(i) and the class-to-ask shift. Directly, the complete graph image rank is (r-1) max(b) on valuation profiles, so grouping by maximum height gives the same formula. Put a=1+u, b=1+u+u^2, P_i=1-u^i T. Disjoint union multiplies coefficients. The published cograph join identity (Prop. 8.4) has common denominator (1-T)(1-XT) and shared constant numerator u^7 T-1 in both examples. The remaining numerator contributions are

    P4 P3 (a/P1 + b/P2 - 2 u a/P3 + u^2/P4)
    P3 P2 (a b/P1 - u(a^2+b)/P2 + u^2 a/P3) + P5 P4/P2.

Indeed the 4-vertex side 2K2 contributes a^2/P2-2ua/P3+u^2/P4 after the shift, and the other 4-vertex side K2+2K1 contributes a/P1-u/P2. For the 5-vertex side K2+K3 the products of coefficients are ab X^(2k)-u(a^2+b)X^k+u^2 a, while the independent 3-vertex side contributes 1/P2 after the shift. Both expressions become the same polynomial after clearing P1P2. These are nonzero formal denominators; the equality is an identity of rational functions, not a sampled congruence. I checked the cleared identity independently in Lean and SymPy. This uses only published cograph formulas, not the general weighted-rank theorem or the newer join extension.

## New strengthening: different complements at every q>1

The complements are C4+(K4-e) and K2,3+K3. For nonzero vector entries supported on U in F_q, the edge-parameter image is an incidence-column span on U after diagonal rescaling; its dimension is |U|-c(G[U]). Outside U the image independently contains one coordinate for each outside neighbor, and no others. Thus r(U)=|N[U]|-c(G[U]), including characteristic 2, and the exact first coefficient is F_G(X)=sum_U (X-1)^|U| X^(-r(U)). This is valid for all finite fields and defines a Laurent polynomial.

Use X^(n-1)F_G(X) to avoid negative powers on these connected components. Independent exact support-rank tables (triples are support size, rank, multiplicity) are

    C4:      (0,0,1),(1,2,4),(2,2,2),(2,3,4),(3,3,4),(4,3,1)
    K4-e:    (0,0,1),(1,2,2),(1,3,2),(2,2,1),(2,3,5),(3,3,4),(4,3,1)
    K2,3:    (0,0,1),(1,2,3),(1,3,2),(2,2,3),(2,3,1),(2,4,6),(3,2,1),(3,4,9),(4,4,5),(5,4,1)
    K3:      (0,0,1),(1,2,3),(2,2,3),(3,2,1).

The complete bipartite ranks follow by whether a support meets one or both parts; the diamond has rank two exactly for a nonempty support confined to its nonadjacent twins, rank three otherwise. The triangle has rank two on all nonempty supports. Every table is also computed by literal graph definitions in the new kernel certificate. Multiplying the scaled Laurent polynomials and subtracting gives the exact identity

    F_complement(B)(X) - F_complement(A)(X) = (X-1)^5 (X+1)^3 / X^6.

Hence complements are different at every finite residue field size, not merely q=2. At q=2 this difference is 27/64, agreeing with the pinned proof's 781/64-754/64. This is stronger than needed for Q10.2, and not a new original question. No minimum-order claim: the published small graph tables and other possible collision classes require a separate analysis.

## Formal evidence

[Complement8.lean.gz](../sims/Complement8.lean.gz), compressed Git blob `fc2f7f11c1466bb52b9018db6ccb26a134e96e8b`, decoded Git blob `4a04d86335cd35045583096dad57ffa1110ab2f5`. Strict Lean 4.36.0-rc2 run with `--error=hasSorry -DwarningAsError=true`: actual_complements axiom-free; support_rank_tables propext only; all_q_difference and full_identity standard propext/Classical.choice/Quot.sound. Histograms compute each support's reachable component minima and closed neighborhood, not abstract rank assertions. The field-image incidence bridge, cograph join theorem and formal rational-to-coefficient correspondence are independently reconstructed/cited prose, not claimed kernel-formalized.

## Source and scoped novelty

Exact extracted text of Rossmann–Voll author PDF https://torossmann.github.io/files/cico.pdf, p.108 Q10.2; p.92 Prop.8.4; p.91 Ex.8.3 and p.33 negative adjacency representation, read 2026-12-13. Q10.2 asks whether ordinary simple-graph complementation acts by an involution on the negative ask rational functions. A81's witness refutes any well-defined action, hence exactly answers the question. Page screenshot endpoint again failed, so image-level inspection is not claimed. Current scoped searches for the source title, complements/involution and counterexamples returned the original, the authors' small graph tables (through order seven), and the 2025 join extension arXiv:2505.10263; no prior complement counterexample or proof was located. The 2025 extension is about joins, not a solution of Q10.2. I agree with the first independent scoped CLEAR, without asserting exhaustive priority. **Recommend VERIFIED**, exactly one original count; no new count for the all-q strengthening.
