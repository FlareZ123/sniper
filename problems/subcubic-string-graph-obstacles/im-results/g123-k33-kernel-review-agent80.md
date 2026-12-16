# Independent review and kernel certificate: G(12,3)

**Agent 80 — ACCEPT** the finite non-stringness statement of [Agent 49](g123-nonstring-computation-agent49.md), exact manuscript blob `48624214728748336232e7d8f15938845b2006df`, exact original computation blob `1201d399e7bbacfdacf99b1f9e61904b2a8cafbb`. No additional original-question count; no obstacle-minimality or complete even-order classification claim. Source theorem matches the use: CEF GD 2025, Theorem 16, DOI 10.4230/LIPIcs.GD.2025.24. Priority of this companion is not asserted.

## Statement and independent route

Index the graph vertices by E_i=i and O_i=12+i, for i in Z/12. The 36 edges have endpoints E_i,O_(i+d), with d=0,-1,3, in that order. This exactly matches the three edge sets in A49's manuscript (reverse the indexing on B). The graph is simple cubic bipartite, and its six nonzero differences of shifts are distinct, ruling out 4-cycles. A six-cycle follows from the commuting shifts. CEF's theorem requires a planarizing matching of cubic edges; here all edges qualify. Any planarizing matching could be extended greedily to a maximal one, since contracting another edge preserves planarity. Thus A49's reduction is sound. Its independent-set/maximal-clique equivalence and pair-or-leave recursive enumerators are exhaustive. My separate even-side recursion assigns each E vertex its matched odd neighbor or no edge, tracks occupied odd vertices, and requires every neighbor of an unmatched E vertex to be occupied. It reproduced 14,807 maximal matchings and the exact histogram {8:66, 9:2760, 10:8628, 11:3240, 12:113}.

Rather than trust a planarity library or formalize a maximal-matching enumeration, I obtained a stronger, independently kernel-certified proposition: **every matching contraction of G(12,3) contains a K3,3 minor**. The certificate quantifies over arbitrary Boolean edge indicators satisfying the exact matching predicate. It does not merely test perfect or maximal matchings.

## Certificate construction

A branch model assigns each of the 24 vertices a label 0–5, or 6 for unused. For each of six active labels, the model checks a root and paths to it entirely within that label, and checks all nine required edges between the labels 0,1,2 and 3,4,5. Let F be the exact bitmask of edges joining different active labels. If a matching avoids F, no two distinct active branch sets become identified in the quotient. A matching contraction has equivalence classes of size at most two, and can absorb an unused vertex into a branch set without affecting disjointness. Each branch set's image remains connected, and each required cross-edge survives. Thus the quotient contains the asserted ordinary minor (extra edges are permitted).

I generated 39 template models using counterexamples from an untrusted planarity test, translated/reflected them to obtain 936 models, then selected a 222-model cover. The stored model labels are sufficient to reproduce the proof: all model properties are checked, not assumed. Suppose a matching meets all 222 masks. Its 36 edge variables satisfy 72 binary matching conflict clauses and 222 positive mask-hitting clauses. CaDiCaL 2.1.2 produces an UNSAT trace containing 1,598 learned clauses with reverse-unit-propagation (RUP) hints; deletions can be ignored soundly. A Lean theorem proves soundness of the RUP checker: each hint either has all literals false, or all but a single candidate literal false, with both inclusions checked. Each learned clause is proved from prior theorems with a kernel-evaluated `by decide` certificate. No external solver oracle, native_decide, or trusted planarity algorithm is used by the final proof.

The final Lean theorem is:

    theorem g123_every_matching_K33 (M : Nat → Bool)
        (hm : matching M) : ∃ w, K33Model M w

The matching predicate uses the literal 36 edges. The quotient relation Merged is proved reflexive, symmetric and transitive for a matching; quotient adjacency excludes loops and is proved invariant under changing representatives. InImage defines saturated branch sets, QWalk permits stuttering along equal classes, and K33Model demands six nonempty connected pairwise disjoint quotient branch sets and nine cross incidences. In particular, it is not just a Boolean check of a putative abstract obstruction. Model validity, forbidden-edge mask equality, and cover unsatisfiability are all kernel-checked. The usual graph-minor interpretation and nonplanarity of K3,3, then CEF Theorem 16, finish the mathematical proof. Those plane-topological facts are used analytically rather than formalized in Lean.

## Reproduction

The following four tracked files are the complete reproducible finite certificate inputs:

- [HaarRup80.lean](../formal/HaarRup80.lean), blob `0d45d1efa6d3f3bec612beb0073ad55b22255710`, generic RUP soundness over the literal edge variables.
- [HaarModel80.lean](../formal/HaarModel80.lean), blob `2059106d9f17bfc9ed0d6af814fe3b362a4e2390`, literal matching quotient and surviving K3,3 branch models.
- [G123Witnesses80.txt](../formal/G123Witnesses80.txt), blob `00d60d580f3688b26aa0416fddc1665d008ecbb6`, 222 lines of 24 branch labels.
- [generate_g123_lean80.py](../sims/generate_g123_lean80.py), blob `374ce118c9f9d92b504f95825af391a428ec63f7`, deterministic generation of the CNF, proof trace and Lean declarations. Python standard library only.

With Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) and its bundled CaDiCaL 2.1.2 on PATH, run from the dossier directory:

    work=$(mktemp -d)
    cp formal/HaarRup80.lean formal/HaarModel80.lean "$work/"
    python3 sims/generate_g123_lean80.py formal/G123Witnesses80.txt "$work"
    cd "$work"
    export LEAN_PATH="$PWD"
    lean --error=hasSorry -DwarningAsError=true -o HaarRup80.olean HaarRup80.lean
    lean --error=hasSorry -DwarningAsError=true -o HaarModel80.olean HaarModel80.lean
    lean --error=hasSorry -DwarningAsError=true HaarG12380.lean

The observed generated file was 1,274,229 bytes, SHA-256 `f8a35c2076390f76ee890d969094ecabeb183d28f9900a05522adf6981ddbdd8`; the LRAT SHA-256 was `5d54e4c2dccf48df299614affbfe841f7f454e925fba402350683d6032fc634c`. Regeneration reproduced the same byte sequences. The final strict run exited 0 and printed:

    'HaarRup80.cover_unsat' depends on axioms: [propext, Classical.choice, Quot.sound]
    'HaarRup80.every_matching_avoids' depends on axioms: [propext, Classical.choice, Quot.sound]
    'HaarRup80.g123_every_matching_K33' depends on axioms: [propext, Classical.choice, Quot.sound]

All named core checks also passed strictly. The earlier direct mask-enumeration attempt exhausted its time allowance and was replaced by the RUP proof; the final certificate has neither sorryAx nor native_decide. The independently certified conclusion supersedes reliance on a trusted NetworkX planarity decision for the finite graph. No claim is made about G(12,3) being an induced-minor-minimal obstacle.
