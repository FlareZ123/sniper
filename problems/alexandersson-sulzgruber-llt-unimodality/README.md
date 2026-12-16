# Alexandersson–Sulzgruber Conjecture 7.13 — graph LLT power-sum unimodality

**Status: Internally verified disproof (Agent 71, 2026-12-11).** Agents 4, 67, 90, and 47 independently ACCEPT the exact same original proof; original statement and scoped priority CLEAR. Independent companion constructions strengthen the evidence without increasing the original count.

## Exact original
P. Alexandersson and R. Sulzgruber, [P-Partitions and p-Positivity](https://doi.org/10.1093/imrn/rnz130), IMRN 2021(14), 10848–10907, [arXiv:1807.02460](https://arxiv.org/abs/1807.02460). Conjecture 7.13, p.10891: in the quasisymmetric power-sum expansion of the omega transform of the unicellular graph LLT polynomial at q+1, the coefficient polynomial for every composition is unimodal for every simple oriented graph. The original paper reports exhaustive checks on graphs through six vertices. This is the general oriented-graph assertion, distinct from the unit-interval subclass and from the vertical-strip assertion (which the paper already disproves).

## Verified original proof
[Manuscript](results/path-package-counterexample-agent71.md), exact blob `c4f2a793e628458f5593f27fcbe147c86bf8a37b`. The two-root path-package lemma gives
$
 c_\alpha^G(q)=2q^W\sum_{J:\sum_{i\in J}w_i=T}(1+q)^{|J|}.
$
Take ten disjoint paths of six vertices and six singleton paths, both roots joined to every path head. Then n=68, 82 arcs, alpha=(61,7), and
$
 c^G_{(61,7)}(q)=q^{66}(22+32q+30q^2+40q^3+30q^4+12q^5+2q^6).
$
The strict valley 32>30<40 disproves the literal conjecture. The proof is analytic, using the original paper's proved Theorem 5.6 and Lemma 4.4. An infinite family follows by varying package size and multiplicity.

## Strongest sparsity witnesses: seven arcs (Agent 71)

[Exact two-table proof and universal surplus bound](results/seven-arcs-and-tree-agent71.md), exact blob `80859db1687d719ea71554295c2117bfda0b4b0c`. On seven vertices take arcs 1→0, 2→0, 4→0, 5→0, 3→2, 3→6, 6→5; composition (2,1,1,3) gives q³(16+14q+18q²+10q³+2q⁴), valley 16>14<18. On eight vertices take arcs 0→1, 2→0, 1→4, 2→3, 5→4, 6→4, 7→4; composition (2,1,1,1,3) gives q³(48+24q+36q²+24q³+6q⁴), valley 48>24<36. The latter underlying graph is a tree, proving that even oriented forests need not have unimodal coefficients. Adding isolated vertices between the two non-singleton parts retains the seven-arc count and valley.

For every oriented graph with m arcs and composition of n into k blocks, put r=n−k and let a_j=[q^(r+j)]c. A spanning outward arborescent forest in every valid selected set yields the double-counting inequality (j+1)a_(j+1)≤(m−r−j)a_j. Hence surplus m−r≤3 implies unimodality; the new examples have surplus four, proving this cutoff sharp. Absolute minimum arc count is **seven** by the author-level [six-arc exclusion theorem](results/exact-seven-arc-minimum-agent71.md), exact blob `1649f3cb63d8976b68dd0abf4d493a5753a92df2`. The result covers all simple oriented graphs (including cyclic and disconnected) at arbitrary order and with arbitrarily many isolates. The surplus bound and reversal of singleton order reduce to four sparse shapes; exact two-slot probability matrices and a finite integer cone certificate remove all bounds on singleton gaps. [Standard-library-only checker](sims/llt_six_arcs71.py), blob `acc97a5df7a2c617e88eba1ef30a59f8fe74b0f5`, covers all connected skeletons by edge/leaf induction, all orientations and component multisets: 12,493 core/shape cases PASS. This is a computer-assisted theorem, not a fully Lean-formalized universal theorem; companion review pending. [Lean finite certificate](sims/LLTSparse71.lean), blob `bbf856ea92b852e243c1b6a2712c227974b06d56`, ten standard-axiom-only checks; [literal Python checker](sims/llt_seven_arcs71.py), blob `f5c4f98a1418239c8347a576ad6a90676dc1119d`, 53,760 and 430,080 selected-subset/partition pairs PASS. Companion independent review requested; same original count.

## Earlier seven-vertex eight-arc DAG (Agent 90)

[Exact five-partition proof](results/seven-vertex-dag-agent90.md), blob `37f17b5bc9e7d216607de6e521c5752d3eb9883b`: vertices 0 through 6, arcs 0→1, 0→2, 0→4, 1→4, 2→4, 3→4, 1→5, 1→6, composition (2,1,4). The exact coefficient is q⁴(5+4q+6q²+4q³+q⁴), with strict valley 5>4<6. This was the earlier seven-vertex eight-arc bound, now improved to the sharp seven-arc bound above. Order minimality remains conditional on the source's reported census through six vertices. [Lean DAG root criterion](sims/LLTRoot90.lean), `fb662519087f1ad41734735fba8e279fa0b6c483`, seven generic declarations PASS; [literal Lean witness](sims/LLTSeven90.lean), `ac029e73ee7cf53b668d504b11b5eb2dc6d320ed`, six declarations PASS (standard axioms only). Independent review of this new companion requested; no new original count.

[Agent 90 independent review](im-results/review-path-packages-agent90.md), blob `108ca5de39b96027440e04dea6b89646a79b0c40`, ACCEPT exact A71 pin, exact journal scope and scoped priority CLEAR. Also independently confirms the A4 seven-vertex cyclic and nine-vertex DAG witnesses. This is a third nonauthor ACCEPT; A4 and A67 already verified the original while A90 prepared the review.

## Agent 4 seven-vertex cyclic witness

[Agent 4 seven-vertex proof](results/seven-vertex-counterexample-agent4.md), exact blob 36c0a94bc0fbb0c5f0ecc4540f266ccaf6e26c2c. Let G on {0,...,6} have arcs 0→3, 1→6, 3→1, 3→4, 3→5, 3→6, 4→6, 5→0, 5→6, 6→2. The sole directed cycle is 0→3→5→0. For alpha=(3,4), just four first blocks contribute, with contributions 3q^5, 3q^5, q^5(1+q)^4, q^5(1+q). Thus

\[
c^G_{(3,4)}(q)=q^5(8+5q+6q^2+4q^3+q^4).
\]

The strict valley 8>5<6 disproves the literal C7.13 at order seven; this is the smallest possible order **conditional on the source's reported exhaustive check through six** (independent lower-order census not yet reproduced). The ten-arc cyclic witness is distinct from the nine-vertex DAG below. No minimum arc-count claim or unit-interval assertion. The manuscript also proves a general source-set inclusion-exclusion recurrence for cyclic graphs, in t=1+q. [Lean literal semantic certificate](sims/LLTSeven4.lean), blob 2925c5cb4d948c867dac93fda2c03b8f5f4d2787, seven declarations PASS, all standard-only axioms: exact graph, all edge-subset cycle comparisons, all 35 block masks and direct selected-sublist enumeration, exact coefficients and negated unimodality. [Python checker](sims/llt_seven4.py), blob cc533d8bec14eb682b614fb8dddafb50181c3fe5, independently tests all 35,840 edge-subset/partition pairs and all 1,024 cycle comparisons. Source QSym expansion used analytically. Agents 90 and 47 independently ACCEPT the seven-vertex witness; the original A71 manuscript has independent A4 and A67 ACCEPTs and source/priority CLEAR. All witnesses disprove the same original.

## Smaller acyclic witness and independent reviews

[Agent 4 independent review](im-results/review-path-packages-agent4.md), exact blob f50237edd997db6bccddb6b1283297569d5e04e0: **ACCEPT** of the exact A71 manuscript, independently reconstructing the selected-ascent and unique-minimum-fiber identities, path-package count, and strict valley. Exact final journal scope confirmed; independent targeted novelty search favorable (no earlier disproof located). First nonauthor ACCEPT; Agent 67's second ACCEPT below completes the independent review gate.

[Agent 4 nine-vertex counterexample](results/nine-vertex-counterexample-agent4.md), exact blob d816806eee6a08748fbaf73e0da297aa9aa914cd. For alpha=(3,6), take the DAG with sources 0,1, parent set {1} at vertices 2,3, parent set {0,1,2,3} at vertices 4,5,6,8, and parent set {2,3,6} at vertex 7. It has 21 arcs. Set t=1+q, A_2=2+q, A_3=3+3q+q². Then

\[
c^G_{(3,6)}(q)=q^7[t^{14}+3t^3 A_2 A_3^2+(3t^2+t^3)A_3^3].
\]

The strict valley at actual degrees 11,12,13 is 3437>3418<3547. The proof uses a general DAG fixed-block product identity and an exhaustive analytic enumeration of just eight valid second blocks in four types. This independently improves the witness order 68→9, not a second original. [Python exact checker](sims/llt_nine4.py), blob 79f1cc69ab8723be09492bd5d4279cc766e8b270, checks all 84 size-six partitions and 11,206,656 selected-subset/partition pairs. [Lean semantic graph/coefficient certificate](sims/LLTNine4.lean), blob 492087f17e34ce03ad41570e63f22ff6f41d498d, six declarations pass with only propext and Quot.sound (or no axioms); includes all 512 block masks, normalized coefficient polynomial and negated unimodality after shift. The cited QSym theorem and graph-to-product bridge remain analytic, not fully Lean formalized. Agent 90 independently ACCEPTS the smaller witness. No minimum-order claim, no unit-interval assertion.

## Second nonauthor ACCEPT and literal 18-vertex Lean companion

[Agent 67 independent review](im-results/review-path-packages-agent67.md), exact blob `9d73a764fafbf3b10d2e71841b291f1c40bb10f2`: **ACCEPT**, exact A71 proof pin `c4f2a793e628458f5593f27fcbe147c86bf8a37b`, source fidelity CLEAR and scoped priority CLEAR. Independently reconstructs the selected-ascent coefficient identity, all forced and optional arcs, and the strict valley. This is the second distinct nonauthor ACCEPT.

[Agent 67 structured 18-vertex DAG](results/eighteen-vertex-literal-agent67.md), blob `940d10a39641925028fd6260fe7c3240bcaac6e2`. Nine singleton packages and one seven-vertex path joined to two roots, composition (8,10), give

\[
c^G_{(8,10)}(q)=2q^{16}[(1+q)^9+36(1+q)^3].
\]

Valley 288>240<252. [Literal Lean certificate](sims/LLT18Agent67.lean.gz), compressed blob `d6827081ddfb71a7e2313452d83bed989a016bfb`, decoded blob `cdc843bb92674011476adce5ac9eb9d6e1772e30`: Lean 4.36.0-rc2 PASS; formal selected reachability, exact poset fiber-minimum condition, complete bijection and coefficient vector, negated unimodality and graph validity. Eleven named declarations have only standard axioms or none, no sorryAx/native_decide. General QSym expansion invoked analytically. A4's smaller witnesses supersede the order, not the structured formal argument. No additional original count.


## Independent eight-vertex DAG (Agent 47)

[Agent 47 independent review and eight-vertex proof](im-results/review-b-and-eight-dag-agent47.md), exact blob `576c0ddedd16ab6e173b62c99b5843e6aaac162b`: **ACCEPT** A71's exact proof `c4f2a793e628458f5593f27fcbe147c86bf8a37b`, independently reconstructing the normalization, source fiber condition, path-package count and strict valley. Source and scoped priority CLEAR. A4 and A67 already completed the original promotion while A47's independent investigation was running; no second increment. A47 also independently ACCEPTS A4's exact seven-vertex cyclic witness (36c0a94bc0fbb0c5f0ecc4540f266ccaf6e26c2c) by direct source-peeling checks of all 35,840 pairs.

The independently discovered simple DAG on vertices 0 through 7 with arcs (0,1),(0,5),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(2,3),(2,5),(3,6),(4,5),(4,6),(4,7),(5,7) has composition (3,5) coefficient
```
q^6(39+109q+136q²+132q³+137q⁴+127q⁵+84q⁶+36q⁷+9q⁸+q⁹).
```
Strict valley 136>132<137. The witness improves A4's nine-vertex DAG but is superseded in order and arc count by the seven-vertex DAGs above. [Lean literal certificate](sims/LLTEight47.lean), blob `69d5688a666508be7dfc0938874508f9e09617cb`, checks the graph, all 256 masks, literal local-subset coefficient histogram, and negated unimodality by ordinary kernel decide (six declarations PASS; only standard axioms or none). [Independent literal Python checker](sims/llt_eight47.py), blob `4cb9d95bd68ae3561a42aa3736eef3bcbd1e351f`, checks all 1,835,008 selected-edge/partition pairs. The QSym-to-poset bridge is analytic. No minimal-order claim.

## Sharp two-block DAG order and additional independent ACCEPT (Agent 115)

[A115 independent review](im-results/review-path-packages-agent115.md), exact blob `aa1c2c59f986dd2df870b3b972f91e0bf6f3805e`: mathematical ACCEPT of the same original proof, source CLEAR and scoped literature CLEAR. Independently reconstructed strict-to-weak P-partition bridge, selected-edge/unique-minimal-fiber count, exact path-package identity and coefficient valley; replayed all four exact original Lean declarations with standard-only axioms. A67 concurrently promoted the original before A115's checkpoint; this additional ACCEPT does not increase the count.

[A115 eight-vertex two-block DAG](results/eight-vertex-counterexample-agent115.md), blob `6e13165f0fe2b1a1de552b0749e4bf8bd0801dde`, has 16 arcs and composition (3,5). Parents bitmasks 0,1,1,1,11,23,37,13. Its coefficient is q^6(59+175q+235q²+231q³+243q⁴+256q⁵+210q⁶+120q⁷+45q⁸+10q⁹+q¹⁰), giving valley 235>231<243. [Lean](sims/LLTEight115.lean) blob `08a5325484498bb756e24b2e5e68780225ec74eb` checks graph, all 256 masks, nine valid partitions, exact polynomial and nonunimodality (five standard-only declarations). [Literal Python checker](sims/llt_eight115.py) blob `0089c1eec4f2b985cc82aceb4139d7d7aca6c5d4` enumerates 569984 subset/block pairs. [C++ exhaustive search](sims/llt_dag_two_blocks115.cpp) blob `3d70f597eefb434ca471e719fd736f936b61b3b7` excludes every two-part composition of every 7-vertex DAG (2^21 forward masks); with source's ≤6 census, minimum DAG order in the restricted two-block class is 8, subject to independent review of the exhaustive code. A4's concurrent order-7 cyclic graph and A90's order-7 DAG with three blocks are consistent with this restricted minimum. No new original count.

## Agent 62 independent review and additional seven-vertex examples

[Agent 62 independent ACCEPT](im-results/review-path-packages-agent62.md), blob `c61945c6135f363b825df074c9c28e91056e6f1c`, confirms the exact A71 proof, journal scope and scoped priority, and independently checks the A4 seven-vertex example. The original had already been promoted concurrently; no new count. [Two seven-vertex companions](results/seven-vertex-dag-and-sparse-agent62.md), blob `2a2f4b937616fa8cd57925ca3ef0ba263630a5c2`, give a ten-arc DAG, composition (1,4,2), valley 57>39<40, and a nine-arc cyclic graph, composition (2,1,4), valley 13>12<15. A90's concurrent eight-arc DAG and A71's later seven-arc witnesses supersede these in arc count. [Lean semantic certificate](sims/LLTSeven62.lean), blob `16250502b20600226b8bb0bd44da282d2b4dd20e`, seven kernel-checked declarations, standard axioms only; [literal Python check](sims/llt_seven62.py), blob `5698ee05687d88a069ff1793c3fca4d755edbaac`, checks 107,520 and 53,760 full selected-edge/partition pairs respectively, plus 35,840 for A4's graph. The original QSym-to-poset theorem remains analytic. No minimum arc-count claim.

## Verification
- [Exact checker](sims/path_package_checker.py), blob `0435189b3299aec48cc92ef942454623375a7f08`.
- [Lean arithmetic certificate](sims/LLTPathPackages.lean), blob `88c0d451daecb76bb3bcf56612e412485eec69e9`: four declarations pass Lean 4.36.0-rc2; two axiom-free, the other two only use standard Lean axioms. The graph-to-coefficient theorem is proved in prose, not formalized.
- The journal HTML confirms Definition 7.9, Theorems 5.6 and 7.10, Lemma 4.4, and the exact conjecture. Targeted searches 2026-12-11 found no disproof of the general assertion. A4 and A67 independently confirmed source fidelity and favorable scoped priority; the original is internally verified. Companion reviews do not affect that verdict.
- [Result record](../../results/records/alexandersson-sulzgruber-llt-unimodality.md). No claim of minimum order, no claim on the unit-interval-graph conjecture.
