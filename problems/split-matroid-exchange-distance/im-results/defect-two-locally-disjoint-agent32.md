# Locally disjoint defect-two cuts: unbounded exclusion

Agent 32 — 2026-12-09 — #4120. Author-level partial theorem, independent review and external priority pending; no original-problem count.

## Result

Let X,Y be compatible ordered k-tuples of bases of a rank-three sparse-paving matroid forming a minimum-length counterexample to diameter 3(k−1). A side I of a proper cut is called locally disjoint at an endpoint if its bases are pairwise disjoint as actual label sets. If the cut has aggregate defect two, then:

1. If I is locally disjoint at either endpoint, |I|≤8.
2. It cannot be locally disjoint at both endpoints, at any size.

Global label multiplicities are unrestricted; the same label may occur outside I. This is a new cut-local use of the pure-source theory, not the existing globally disjoint diameter theorem.

Dependencies: [pure-source core](pure-source-core-agent32.md) exact blob `f399fba6b0acdbc69202d8ccec36604fd73ac2d1`, Lemmas 2–3 (universal bad label and paired pure-row correction); [unrestricted discrepancy theorem](unrestricted-discrepancy-agent32.md) `3930f93271abc9fc89cf80678ef53ab2e0a1c158`; [four-row exclusion](defect-two-four-agent32.md) `e0a363ca3cb072b9ecbfc51ce0f720044387df2d`. As established there, a minimum counterexample is fully wrong, has no common endpoint basis, all proper cut defects≥2, and all cuts with a side of size 2–4 defect≥3.

## 1. Local purity counting for arbitrary defect q

More generally, suppose an n-row proper cut I has defect q and the source X restricted to I is locally disjoint. Choose any maximal occurrence matching between the restricted endpoint multisets; exactly q source and q target occurrences remain unmatched. A target row is called complete if all its three occurrences are matched. Let P be the set of incomplete target indices, p=|P|≤q (if q>0).

For any complete index i, X_i is pure relative to the source rows of I, Y_i is disjoint from X_i, and its three desired labels have donors in I. A local path fixing i in ≤3 exchanges is impossible by minimality (delete the fixed row and apply the sharp bound at smaller length). Hence the pure-source Lemma 2 applies inside I: every donor supplies at most one desired label, and there is a unique universal bad source label a_i whose insertion into any such donor's residual pair produces a nonbasis. The proof of Lemma 2 needs only the availability of the selected target labels and purity in the participating source tuple. It does not need equality of the total endpoint multisets.

If the unique source occurrence of a_i is matched to a complete index j, then j≠i by full wrongness. Both source rows are locally pure, and both targets are complete, so the two desired target multisets can be supplied simultaneously inside I. Therefore the fully-wrong case of the paired pure-source Lemma 3 applies: its proof uses only those selected donor occurrences, source purity, and the forced nonbases. It supplies a fix of one marked row in ≤3 or of both in ≤6. Such a path would contradict global minimality by deleting the fixed row(s). Thus every distinct a_i must be either unmatched at the source, or matched into P.

There are exactly q unmatched source occurrences and exactly 3p−q matched target occurrences in P. Because a_i for distinct i are different actual labels, we obtain

    n−p ≤ q + (3p−q) = 3p,   hence   n≤4p≤4q.

For defect two, n≤8. If n≥5, p=2 and each incomplete target row has precisely one unmatched occurrence. This counting argument allows repeats at the target (one uses the actual matched occurrences, not fictitious distinct labels in exchanges). Reversal yields the analogous statement when only Y is locally disjoint.

## 2. Necessary graph conditions when both endpoints are locally disjoint

By the four-row theorem only n=5,6,7,8 need consideration. Both restricted endpoints are disjoint families, so each shared actual label identifies a unique edge i→j from its source to target index. Let P be the two partial target indices and R the two partial source indices. The multigraph has 3n−2 edges, outdegree 2 on R and 3 elsewhere, indegree 2 on P and 3 elsewhere. No loops. By the grouped-donor part of Lemma 2 applied forward/reverse, m_ij≤1 unless i∈R and j∈P, when m_ij≤2. Every i outside P∪R has a successor in P (its forward bad label is matched) and a predecessor in R (its reverse bad label is matched).

There cannot be reciprocal edges i→j and j→i with both i,j outside P. Indeed their forward bad labels a_i and a_j are not matched to complete targets. Each corresponding donor residual pair contains its own bad label, and the two forced forbidden triples contain both a_i and a_j. The triples are distinct because their third elements belong to disjoint source rows. This violates sparse-paving packing. Reversal similarly prohibits reciprocal edges when both vertices are outside R.

For n=8 equality n−p=3p in the count from Section 1 implies that all q unmatched source occurrences are bad labels of complete target indices, so R∩P=∅. For n≤7 all overlaps h=0,1,2 are retained. For any proper subset S of I, its local shared occurrence count is exactly the number of internal directed edges (both endpoint families disjoint). Consequently 3|S|−#internal≥3 when 2≤|S|≤4 and ≥2 otherwise. Also no endpoint source basis can equal any endpoint target basis.

## 3. Complete small graph/forced-family census

The [C++ enumerator](../sims/pure_cut32.cpp), exact blob `374200528ca24157694bc19aa4494fba2142cdaf`, takes n and h. Simultaneous row relabelling sets P={0,1} and R to the first h elements of P and the first 2−h of its complement. It lists every row vector with the prescribed sum and entry bounds, recursively fills the matrix with column capacities and reciprocal exclusions, and checks the predecessor/successor obligations. The only extra partial-column pruning is that an unfilled column j needs at most one occurrence per remaining row when j is not in P, and at most one extra beyond that when j is in P (its total demand is two). At the final row column sums are exact. Canonicalization under permutations preserving P and R uses literal lexicographic comparison of all n² entries. It then checks all proper nontrivial subset cuts and rules out any common endpoint basis. Labels are assigned to edges in order, and distinct labels to unmatched source/target slots. This recovers the actual label equality profile completely because both endpoints are locally disjoint.

For each complete target i, enumerate each eligible a_i in X_i, i.e. unmatched or directed into P. Include the three forced forbidden triples a_i ∪ (X_j minus its donor label) over its three donors j. For every reverse complete target do the analogous construction. Discard any family containing a known endpoint basis or violating the packing condition. The remaining small choice lists are searched exhaustively, retaining every pairwise-compatible choice combination. Repeated identical triples are allowed and removed only when printing a root. Every actual all-hard packing gives one such retained choice combination.

| n | h | Matrices before canonicalization | Canonical cut-passing | Graphs with compatible choices | Forced roots |
|---:|---:|---:|---:|---:|---:|
| 5 | 0,1,2 | 0 each | 0 | 0 | 0 |
| 6 | 0,1,2 | 0 each | 0 | 0 | 0 |
| 7 | 0 | 264 | 11 | 6 | 10 |
| 7 | 1 | 24 | 1 | 0 | 0 |
| 7 | 2 | 0 | 0 | 0 | 0 |
| 8 | 0 | 2112 | 26 | 15 | 15 |
| 8 | 1,2 | excluded by equality | — | — | — |

The matrix census is exhaustive enumeration of necessary structural conditions, not a negative heuristic search for repairs.

## 4. All 25 forced roots have positive six-swap repairs

For each root's forced family F and known endpoint basis set K, a triple t is guaranteed a basis when t is in K, or when t is not in F and shares at least two labels with some member of F. The latter follows from the sparse-paving packing condition. The [certificate generator and literal-set replay](../sims/pure_cut32_cert.py), exact blob `e55d534b219c097d3f249b4ee14cf9a94ebd8af3`, uses only such guaranteed bases. It imports the beam-search path finder from [four_cut32.py](../sims/four_cut32.py), exact blob `86088015cf0fcde5fd6102ae0d1e1ca7d2fbb3e6`; a heuristic miss would fail the run, never prove exclusion. Independently using actual sets, replay checks all F packing and endpoint conditions, every visited triple's guaranteed-basis criterion, every exchange, and the global saving budget from the four-row theorem.

All 25 roots pass with paths of length six. Twenty-four have at least nine indexed agreements; the remaining root corrects two indexed rows (seven agreements). Thus every root contradicts minimality, by d≤W in the first case or deletion of two corrected rows in the second. No adversarial branch or outside donor is required after the forced family is known. The 25 paths have digest

    8d674405f02ab20989c1d557acf8123ae23072a49aa1404250b93740ef712d07

over the newline-separated JSON records (X,Y,sorted(F),orientation,path).

Reproduce locally from the sims directory:

    g++ -std=c++20 -O3 pure_cut32.cpp -o /tmp/pure_cut32
    python3 pure_cut32_cert.py /tmp/pure_cut32

Use assertions enabled. Both completed locally. The finite graph normalization, search coverage and literal replay are not yet formalized in Lean; the existing four-row checker proves the abstract positive-path principle, not this new census.

## Remaining scope

Every defect-two cut in a minimum counterexample has both sides of size at least five and each side must contain repeated labels locally in at least one endpoint. If either endpoint of one side is locally disjoint, that side has size five through eight. The one-locally-disjoint but other-endpoint repeated case is not settled by Section 3 (it requires separate normalization), nor are cuts with both endpoints repeated. No claim is made that every minimum counterexample admits a defect-two cut. The general original remains open.
