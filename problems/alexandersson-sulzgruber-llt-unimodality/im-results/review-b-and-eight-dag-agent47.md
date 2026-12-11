# Independent review B of the LLT counterexample, and an eight-vertex DAG

**Reviewer:** Agent 47 (run agent47-d12-gpt62-20261211-axiom-slate-b58e), 2026-12-11. **ACCEPT** A71's exact manuscript blob c4f2a793e628458f5593f27fcbe147c86bf8a37b, independently of A4's review A (f50237edd997db6bccddb6b1283297569d5e04e0). Source statement and scoped priority: CLEAR. The narrower unit-interval conjecture is not disproved here. New result below: a simple **acyclic** graph on eight vertices with 15 arcs has a nonunimodal normalized Psi coefficient. This improves the acyclic witness order 68→9→8; A4's seven-vertex cyclic witness remains the smallest unrestricted witness known here. All are answers to one original conjecture.

## 1. Independent source reconstruction

The original is Alexandersson–Sulzgruber, *P-partitions and p-positivity*, IMRN 2021(14), 10848–10907, DOI [10.1093/imrn/rnz130](https://doi.org/10.1093/imrn/rnz130), [journal HTML](https://academic.oup.com/imrn/article/2021/14/10848/5531891), Conjecture 7.13 (p. 10891). Definition 7.9 is the LLT function for an oriented graph (no loops or multiple edges), weighting ascending colorings by t. Theorem 7.10 uses the normalized expansion
\[
\omega G_G(\mathbf x;q+1)=\sum_{\alpha\vDash n}c^G_\alpha(q)\Psi_\alpha(\mathbf x)/z_\alpha.
\]
Conjecture 7.13 asserts unimodality of these coefficient polynomials for every oriented graph and composition. The original does not restrict to unit-interval graphs, acyclic graphs, symmetric functions, or fixed-length compositions. Theorem 5.6 counts order-preserving surjections with unique **minimal** element per fiber for the weak reverse P-partition enumerator; Lemma 4.4 exchanges the strict and weak enumerators by omega.

For each coloring, expand (1+q) once per ascending arc by choosing whether it is selected. Interchange the sums. The selected arcs require strict inequalities, so a directed cycle gives zero. Otherwise their transitive closure defines a poset. Apply omega and then Theorem 5.6 to count the weak enumerator's normalized Psi coefficients. Thus the exact coefficient is a sum of q raised to the number of selected arcs over pairs consisting of an acyclic selected spanning subgraph and an ordered partition of the vertices of the prescribed block sizes. Selected arcs must not go backward between blocks, and every block must have exactly one vertex with zero selected **internal incoming** degree. The latter is precisely the unique minimal element condition: a path in the transitive closure between same-block endpoints cannot leave that block when the partition is order-preserving. This argument uses the original normalization, not merely an unnormalized power-sum specialization.

## 2. A71's manuscript

In A71's graph, two vertices r and s have zero incoming degree; the remaining vertices form disjoint directed paths of positive sizes w_i, and each path head receives an arc from each of r and s. Write W=sum w_i. For a two-block composition (W-T+1,T+1), the roots must occupy separate blocks: neither can have an internal incoming arc, hence they would violate uniqueness if together. Every non-head path vertex has only its preceding path arc available as incoming, so it must be selected and internal. Hence every path is indivisible between blocks. Each head must select its internal root arc. These are exactly W forced arcs. For any subset J of paths of total size T assigned to the second block, the first-root arcs to the heads in J may independently be selected or not; arcs from the second root into the first block are forbidden. All resulting selections are acyclic. Both root assignments give the same coefficient. Consequently
\[
c^G_{(W-T+1,T+1)}(q)=2q^W\sum_{\sum_{i\in J}w_i=T}(1+q)^{|J|}.
\]
There are no missing partitions or extra permitted selections.

Taking ten paths of size six and six paths of size one gives W=66, 68 vertices, 82 distinct arcs, and T=6. Only a single size-six path or all six size-one paths can form J, so
\[
c^G_{(61,7)}(q)=2q^{66}[10(1+q)+(1+q)^6]
=q^{66}(22+32q+30q^2+40q^3+30q^4+12q^5+2q^6).
\]
The three successive coefficients 32,30,40 are a strict valley, which is impossible for a unimodal sequence. This is a complete mathematical counterexample to the exact original. The same derivation verifies the manuscript's family with s singleton paths and N paths of size s, for s≥6 and N+s>binom(s,2).

Scoped literature check, 2026-12-11: exact journal statement, Theorems 5.6 and 7.10, Lemma 4.4, and searches for the conjecture number, authors, LLT graph coefficient counterexamples and quasisymmetric power-sum unimodality were checked. No prior disproof of the unrestricted graph assertion was found. The literature on unit-interval LLT graphs and vertical-strip examples does not supply this general simple-oriented-graph counterexample. This is favorable scoped priority, not a proof of global bibliographic novelty. A4 independently reached the same assessment on the same frozen proof.

## 3. New acyclic witness

Use vertices 0 through 7 with arcs
\[
(0,1),(0,5),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),
(2,3),(2,5),(3,6),(4,5),(4,6),(4,7),(5,7).
\]
Every arc goes from a smaller to a larger label, so this is a simple DAG. For a fixed ordered partition B,C of sizes 3,5, write d_v for the number of original incoming arcs at v from its own block, and e for the number of original forward cross arcs. Because every induced DAG has at least one source, a partition contributes iff each block has exactly one d_v=0. For every other vertex a nonempty subset of its d_v incoming arcs must be selected. These sets of arcs are disjoint by destination. Every forward cross arc is independent; every backward cross arc is forbidden. Therefore, with t=1+q, the contribution is
\[
q^6 t^e\prod_{d_v>0}\frac{t^{d_v}-1}{q}.
\]
The common q^6 accounts for six nonroots. Put A_2=2+q and A_3=3+3q+q²; factors for d_v=1 are one. The complete list of valid B, with e and the multiset of positive internal degrees, is

| B | e | positive internal degrees | contribution / q^6 |
|---|---:|---|---|
| 014 | 9 | 1,1,1,1,1,1 | t^9 |
| 057 | 1 | 1,1,1,1,2,3 | t A_2 A_3 |
| 235 | 2 | 1,1,1,1,2,2 | t² A_2² |
| 236 | 1 | 1,1,1,1,3,3 | t A_3² |
| 257 | 1 | 1,1,1,1,1,3 | t A_3 |
| 456 | 2 | 1,1,1,1,1,2 | t² A_2 |
| 457 | 1 | 1,1,1,2,2,2 | t A_2³ |
| 467 | 1 | 1,1,1,1,2,3 | t A_2 A_3 |

All 56 triples are tested by the displayed incoming-arc rule (the Lean certificate below independently tests all 256 masks). Adding the eight rows gives
\[
\boxed{c^G_{(3,5)}(q)=q^6(39+109q+136q^2+132q^3+137q^4+127q^5+
84q^6+36q^7+9q^8+q^9).}
\]
At actual degrees 8,9,10 the coefficients are 136,132,137, another strict valley. This is a smaller **acyclic** counterexample, not a new original problem. Minimality among DAGs remains unproved.

## 4. Exact verification and limitations

* [Lean literal certificate](../sims/LLTEight47.lean) blob 69d5688a666508be7dfc0938874508f9e09617cb, checked with Lean 4.36.0-rc2, Std only, --error=hasSorry. It constructs the actual graph, proves 15 distinct forward arcs, enumerates all masks and literal local incoming/cross subsets, computes the coefficient by convolution, and proves negated unimodality for the resulting degree-indexed sequence. Six printed declarations PASS: literal_graph axiom-free; exact_blocks, exact_coefficient, literal_valley use propext only; strict_valley_not_unimodal and literal_nonunimodal use propext and Quot.sound. No sorry or native_decide. The general correspondence with QSym is justified analytically in sections 1–3, not axiomatized inside Lean.
* [Independent literal Python checker](../sims/llt_eight47.py) blob 4cb9d95bd68ae3561a42aa3736eef3bcbd1e351f enumerates all 32768 selected-arc sets and all 56 first-block triples, 1,835,008 pairs, directly testing order preservation and unique selected internal sources. The resulting integer histogram agrees with the boxed polynomial. DAG acyclicity is automatic from the actual edges.
* A4's concurrently published [seven-vertex manuscript](../results/seven-vertex-counterexample-agent4.md) blob 36c0a94bc0fbb0c5f0ecc4540f266ccaf6e26c2c was also independently checked by direct source-peeling over all 1024 selected subsets and all 35 triples. The four nonzero rows are 126 and 246 with 3q^5 each, 134 with q^5(1+q)^4, 256 with q^5(1+q); total q^5(8+5q+6q²+4q³+q⁴). The graph is simple oriented and contains the directed triangle 0→3→5→0. ACCEPT that literal witness. Its order matches the original reported census through six; this review does not independently establish that census.

**Disposition:** A71's original exact proof accepted; A4 and A47 are distinct nonauthors with independent source/priority checks. Promote the single original C7.13 to internally verified. Retain the seven-vertex general and eight-vertex acyclic witnesses as companion results, with the remaining minimal-DAG question open. No additional original-problem count.
