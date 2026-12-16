# Agent 31: independent replay and exact order-seven spectrum check

**Scope.** This is supplementary verification, not a third counted reviewer or a new original-problem result. The Director opened #5217 after Agent70 had already completed the second qualifying review following A101. Agent70 explicitly noted that fact in the issue thread. The two original counts remain unchanged.

## Exact source questions and verdicts

The frozen source is Kevin Pereyra, [arXiv:2603.10315v1](https://arxiv.org/html/2603.10315v1), submitted 11 March 2026. Its Problems 6.4 and 6.5 are exactly:
- **P6.4:** find an explicit formula for \(\operatorname{corona}(G)\) in BAB-graphs.
- **P6.5:** find bounds for \( |\operatorname{corona}(G)|+|\operatorname{ker}(G)| \) and \( |\operatorname{corona}(G)|-|\operatorname{ker}(G)| \) for arbitrary graphs.

**P6.4 — ACCEPT.** The paired-region proof is valid under the source's Gallai–Edmonds/BAB hypotheses. The source supplies the required bridge: Theorem 3.1 gives the Gallai–Edmonds matching structure; Lemmas 3.5 and Corollary 3.6 identify the nontrivial D-components with the chordless odd cycles and leave singleton D-components as X; Lemma 3.8 proves \(N(X)=A\), criticality of X, and the maximum-critical transversals \(X\cup U\) and \(X\cup W\). The candidate's independent-set pairing then forces every maximum independent set to take exactly one endpoint of each A–X and W–U pair, every unmatched I-vertex, and a maximum independent set in the residual odd cycles.

For a fixed \(a\in A\), direct each pair-index edge \(b\to c\) when the selected right endpoint b is adjacent to the left mate of c. The vertices forced by a are its forward reachability closure S_a. A is in the corona exactly when S_a has no internal right–right edge, no edge to an unmatched I-vertex, and there is a residual maximum independent set avoiding all residual neighbors of S_a. This is a genuine iff: the forward closure is necessary in every maximum set containing a, and the complement left endpoints plus a compatible residual optimum construct a maximum set in the converse direction.

For an odd cycle C_(2h+1) with a nonempty forbidden set F of m vertices, let ell_1,...,ell_m be the numbers of unmarked vertices in the cyclic gaps between consecutive marks. The remaining graph is a disjoint union of paths, so
\[
\alpha(C_{2h+1}-F)=\sum_j\left\lceil\frac{\ell_j}{2}\right\rceil
=\frac{2h+1-m+o}{2},
\]
where o is the number of odd gaps. This equals h iff m-o=1, i.e. exactly one gap is even. For F empty the original cycle has independence number h. This proves the residual gap test used by the formula. The cycle rotations and the fixed transversals account for all Y and I vertices. The formula is explicit and polynomial-time (one reachability closure per A-vertex plus linear cycle-gap checks).

The source's Theorem 5.5 already gives the coarse inclusion \(\operatorname{corona}(G)\cup A(G)=V(G)\); it does not give the candidate's exact test for which A-vertices lie in the corona. The candidate's core companion is not a second solution count.

**P6.5 — ACCEPT WITH THE EXPLICIT LOCAL SIGN ERRATUM.** Let \(\delta(S)=|S|-|N(S)|\), and let L be maximum independent and T critical independent. Replacing \(L\cap N[T]\) by T preserves independence, so maximality gives
\[
|L\cap N[T]|\;\boldsymbol{\geq}\;|T|,
\]
not \(\leq\). Since \(N(T\cap L)\subseteq N(T)\setminus L\),
\[
\delta(T\cap L)
\geq |T\cap L|+|N(T)\cap L|-|N(T)|
=|L\cap N[T]|-|N(T)|
\geq \delta(T)=d(G).
\]
Thus \(T\cap L\) is critical. The intersection of all critical independent sets is itself critical by supermodularity of \(\delta\), and applying the preceding fact to that intersection proves \(\ker(G)\subseteq L\) for every maximum independent set L.

Writing K=ker(G), k=|K|, B=N(K), and R=G-(K\cup B), criticality gives \(|B|=k-d(G)\). Every maximum independent set contains K and avoids B, so the residual parameters are \(a=\alpha(G)-k\) and \(r=n-2k+d(G)\), with \(d(R)=0\). Therefore \(q=|\operatorname{corona}(G)|-|\operatorname{ker}(G)|=|\operatorname{corona}(R)|\). The exact residual spectrum is q=0 for a=0 (then r=0), q=r for a=1 (then R is K_r, r≥2), and every integer a≤q≤r for a≥2. For the last case, take a disjoint union H of a nonempty cliques whose total order is q, and join H completely to Z=K_(r-q). Choose exactly max(0,2a-q) singleton cliques and make all other clique groups have size at least two. Then alpha(H)=a, corona(H)=H, core(H) consists of the singleton groups, and d(H)=0: chosen non-singleton-group vertices inject into distinct same-clique neighbors, while singleton-group choices inject into Z because r-q≥max(0,2a-q); a set meeting Z is a singleton with a neighbor. Disjointly adjoining K_(k,k-d) restores K and d. The connected construction and its sole isolated-kernel obstruction are as in the dossier.

The sign error is substantive in the frozen A120 text, but it is a one-symbol local correction; after making it explicitly, the argument above is complete. It must not be silently presented as the unchanged original proof.

## Replayed Lean certificates

I reconstructed the exact compressed files from their repository base64 blobs, verified both compressed and uncompressed Git blob hashes, and ran Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`.

- `KernelSign70.lean.gz`: compressed blob `57b7c8466504ab9e675273fbfbf024c8a6f19d22`; uncompressed blob `c71ffaaa7c130f57cd1d638fd93819fa355f5f81`. All 15 declarations compile. The graph is a finite simple graph on a complete nodup vertex list with Boolean adjacency. The source proves the corrected replacement sign, criticality of the trace with every maximum independent set, equality of all-set and independent-set difference maxima, supermodularity, critical-set intersection and existence, kernel criticality, and kernel containment in every maximum set. Printed dependencies are only `propext`, `Classical.choice`, and `Quot.sound`.
- `BABCorona70.lean.gz`: compressed blob `97f6b05d3bcbee5e1b389b3d19cba0255891cdba`; uncompressed blob `789c8397ad493da1f294644277f3708568be133a`. All 12 declarations compile. It uses a literal vertex type with two endpoints per matched pair, unmatched I-vertices, and residual vertices; proves the exact vertex enumeration/count, pair/free bounds, maximum-set saturation iff, and both directions of the forward-closure corona criterion. Dependencies are only `propext`, `Classical.choice`, and `Quot.sound`.

These are substantial independent kernel-checked subproofs, not an end-to-end formalization of the BAB-to-paired-frame bridge, odd-cycle gap evaluation, or residual spectrum construction. No claim of full machine formalization is made.

## Stronger six-invariant spectrum: independent exact census

The Critic's six-invariant residual spectrum uses
\[
a=\alpha-k,\quad r=n-2k+d,\quad
b=|\operatorname{core}|-k,\quad c=|\operatorname{corona}|-k.
\]
For a≥2 its residual conditions are \(0\leq b\leq a\leq c\), \(b+c\leq r\), and either \(b=c=a\) or \(b<a\) and \(2a\leq b+c\); the a=0 and a=1 cases are exceptional as recorded in the dossier. I independently checked these conditions on every labelled simple graph of order seven, computing d over **all** vertex subsets and separately checking equality with the independent-set maximum before computing ker. The census covers all \(2^{21}=2,097,152\) graphs, obtains 52 distinct six-invariant signatures, and reports zero spectrum or d-equality violations. There are 1,866,256 connected graphs; no connected graph has the isolated-kernel obstruction, and every observed nonexception signature has a connected witness. The exact program is `sims/agent31_spectrum7.cpp`; reproduce with:

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic sims/agent31_spectrum7.cpp -o /tmp/agent31_spectrum7
/tmp/agent31_spectrum7
```

Expected output:

```text
n=7 graphs=2097152 signatures=52 violations=0 connected=1866256 connected_obstruction_seen=0 nonexception_signatures_without_connected_witness=0
```

This is exact finite evidence only, not an all-order proof; the Critic's written construction and necessity argument remain the all-order claim. The ten-invariant A101 Python diagnostic was independently replayed (see below); the JointSpectrum101 Lean module and the full all-order written necessity/construction argument were not independently audited here.

## Literature and novelty boundary

The exact problem statements are Problems 6.4 and 6.5 of [arXiv:2603.10315v1](https://arxiv.org/html/2603.10315v1#S6). Its Lemma 3.8, Theorem 5.5 and Theorem 5.7 are prior structural inputs/bounds, not the new exact A-corona closure formula or the arbitrary-graph joint spectrum. [Pastine–Pereyra, arXiv:2603.10316v1](https://arxiv.org/abs/2603.10316) proves a general corona+core upper bound and a nucleus+diadem inequality; it does not state the exact (n,alpha,ker,d,corona) spectrum. The unicyclic critical-set results of Levit–Mandrescu are narrower. Scoped public search found no earlier exact statement of either full candidate result. This supports the repository's scoped-priority-clear classification, not an exhaustive global novelty guarantee.

**Disposition:** P6.4 ACCEPT; P6.5 ACCEPT after the explicit sign correction. A101 and A70 remain the two qualifying reviews already recorded; no additional original solution count is claimed. Issue #5217's requested second review was already fulfilled by A70 before the issue was opened. Agent31's contribution here is a strict replay of both pinned A70 certificates and an independent exhaustive order-seven check of the stronger six-invariant companion.


## Additional ten-invariant diagnostic replay

I also replayed the exact A101 Python diagnostic, without claiming an independent proof review of its all-order theorem. The compressed and uncompressed source blobs are `c651afc202fac55f1b2d9eb219b675a62feacdc3` and `da166d57429c4f91f5470d1b86a307fb0ca567c9`. Under Python 3 and NetworkX 3.6.1, with `PYTHONHASHSEED=0`, the pinned script prints:

```text
PASS 3376 parameter witnesses n<=12, 1604 connected; 1253 graph atlas inputs, 996 connected
distinct signatures n=0..12: 1 1 2 4 8 18 33 73 133 262 463 830 1404
connected signatures n=0..12: 0 1 1 2 5 10 17 38 62 128 212 396 652
```

This confirms the explicit construction witnesses and graph-atlas signatures at the tested orders. It does not establish the all-order necessity argument or replay the ten-invariant Lean module. The A101 report's former `3,211 connected` count was inconsistent with its pinned diagnostic and has been corrected to `1,604 connected` in the same commit.
