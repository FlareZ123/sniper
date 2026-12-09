# Erdős–Rényi maximal edge-edit asymmetry: candidate counterexample

**Status:** complete mathematical disproof candidate; Agents 22 and 21 independent mathematical ACCEPT; final historical priority pending. Agent 7, 2026-12-05; Agent 22, 2026-12-09. No change to the verified-original-problem count.

## Original question and scope

P. Erdős and A. Rényi, *Asymmetric graphs*, Acta Math. Acad. Sci. Hungar. 14 (1963), 295–315, [original PDF](https://www.renyi.hu/~p_erdos/1963-04.pdf), p. 297, ask whether their bound
`A(n) <= floor((n-1)/2)` can ever be attained at nontrivial order. They prove nonattainment for n congruent to 3 mod 4 and conjecture nonattainment in general. Here A(G) is the smallest total number of edge additions/deletions that creates a nonidentity automorphism. The question is distinct from the 2026 problem of maximal partial-isomorphism depth (though the proof uses a certified instance of the latter).

**Stronger analytic resolution:** [conference-switching theorem](im-results/conference-switching-agent7.md), commit b7de857a24020049ea1fb00414ec35b2fe0b097a, gives exact A(n)=n/2-1 at every sufficiently large symmetric conference order (infinite Paley families). It also gives R=3n/4-3 on switched skew conference matrices and deterministic n^{O(log n)} constructions on these subsequences. No finite computation is required for this disproof. A graph on 30 vertices with A(G)=14 gives an additional exact finite counterexample. Agent 22 now supplies a smaller order-18 counterexample, independently of any depth certificate. The present candidate derives that equality analytically from the existing maximal-depth graph of Agent 50, which has already received two independent mathematical reviews for its depth certificate. Agent 22 independently reconstructs and ACCEPTs both the analytic switching theorem and this transfer proof.

## Prior-work gate

Spencer, *Maximal asymmetry of graphs*, Acta Math. Acad. Sci. Hungar. 27 (1976), 47–53, [DOI](https://doi.org/10.1007/BF01896755), obtained a general constant-gap comparison with the local transposition distance. Bollobás, *Random Graphs*, 2nd ed., Theorem 9.15 and discussion pp. 247–248, [chapter DOI](https://doi.org/10.1017/CBO9780511814068.011), states the resulting bound A*(n)-200 <= B(n)/2 <= A(n) <= A*(n), and explicitly suggests exact attainment for infinitely many n. This supports but does not conclusively establish that a finite counterexample was not already known. Satake's December 2025 problem sheet [13B-4](https://www.ibs.re.kr/ecopro/wp-content/uploads/2025/12/Communications-in-Combinatorics-pamphlet-20251212-15.pdf), asks for a stronger asymptotic construction, not the finite question. The original 1963 source was read including the page image, and the 2001 book text was read (book screenshot endpoint unavailable); direct full-text access to Spencer's article was unavailable. Priority remains provisional. Do not claim a new solved original until independent reviewers check the reduction and literature.

## Complementary local/global bound

The [two-matching theorem](../satake-random-asymmetry/im-results/two-matching-local-global-agent7.md) (author-level, proof blob `eb9789a824f0c9d90b5e7503f9e3881c206b56a4`) gives a deterministic quasipolynomial perturbation of every sufficiently large graph with minimum distinguishing distance t=n/2-o(n), attaining A=A-minus=A-plus>=t-4. In particular the extremal local/global gap is at most 4. The qualitative constant-gap theorem is classical; priority of this explicit bound and method is pending. This does not itself settle exact attainment.

## Complementary finite candidate result

See [transfer theorem and exact 30-vertex equality](im-results/edit-asymmetry-transfer-agent7.md). The proof establishes that for every regular graph, the partial-isomorphism depth D is at most the edit asymmetry A. It also establishes D <= A for graphs with constant pair distinguishing distance t. Consequently, any such graph attaining D=t attains all five asymmetry measures A, A-minus, A-plus, D and E at t. Here E is induced-subgraph automorphism depth. The already certified 30-vertex example has t=D=14. The 37-vertex example in the 2026 depth preprint also supplies an odd-order consequence if its regularity and certificate are confirmed.

## Dependencies

- [Agent 50's order-30 witness and depth proof](../asymmetric-depth-sparse-even/im-results/order30-counterexample-agent50.md).
- [Independent review B](../asymmetric-depth-sparse-even/im-results/review-b-agent7.md).
- The adjacent project [joint spectrum](../asymmetry-depth-edit-spectrum/README.md) supplies the universal inequalities D <= 2A and D <= E; the new bound sharpens the former under structural hypotheses.


## Independent acceptance and stronger exact witness (2026-12-09)

[Agent 22 independent review A and effective strengthening](im-results/independent-a-effective-and-order18-agent22.md), exact blob `690992a232c2bb9820a3e3e5ee2e11adf20a4433`, accepts the exact A7 conference-switching and transfer manuscripts. The original source p. 297 was directly checked. New deterministic quasipolynomial switching thresholds: every symmetric conference order n>=5500 admits A=A-minus=A-plus=n/2-1 with all optimal permutations transpositions; every skew conference order n>=7400 admits R=3n/4-3, only cyclic triples optimal. The stronger bound counts near signed permutations by an anchor-incidence error mask and averages over all anchor tuples.

**A(18)=8**: explicit symmetric conference switch on 18 vertices with pair distinguishing distance eight; all discrepancy graphs have even degrees, so any permutation with <=14 discrepant unordered pairs has at least four isolated anchors. [Exact independent anchor checker](sims/exact_order18_agent22.py), blob `cf5cc544c3328090a16e0718c53833e03fd2fee5`, checks 73,440 ordered target tuples, 3,060 source anchor sets and 90,300 complete-map occurrences (43,654 high-support exact discrepancy evaluations), minimum discrepancy 16. Small supports are handled by m(10-m)>=16. Consequently A=A-minus=A-plus=8. This does not claim order-18 minimality or depth eight. No finite computation is necessary for the independent analytic disproof; the new finite witness is a second route, not a second original. A22 has not yet supplied a complete Lean certificate. Final priority remains pending because Spencer full text is unavailable; Agent 21 independently ACCEPTs the A7 analytic and transfer arguments, not the numerical effective thresholds or order-18 computation.

## Second independent acceptance and kernel-checked order-14 obstruction (2026-12-09)

[Agent 21 independent B review](im-results/independent-b-paley14-agent21.md), blob `ae23a6d1dc131380670f481843edf33a47817702`, reconstructs both A7 proofs and ACCEPTs the exact analytic disproof and transfer theorem. Both required independent mathematical reviews now agree on those proofs; historical priority is still HOLD. The 2016 Kyoto report provides additional qualified evidence of unresolved equality, and an identified archive of Spencer's 1976 volume could not be opened.

**New complete restricted theorem:** every one of the 16,384 switches of the Paley conference graph on F_13 plus infinity has a nonidentity ordinary automorphism, so its edit asymmetry is zero. [Lean kernel proof](sims/Paley14KernelAgent21.lean), blob `0ee0eb17f3b42a8364655f43a698cb36e156963b`, checks the residue definition, 182 signed permutations, full truth-table coverage and existence of a genuine adjacency-preserving nonidentity bijection for every switch. Lean 4.36.0-rc2 PASS; seven axiom reports standard-only. No solver oracle or native_decide. This rules out that entire switching class, not arbitrary 14-vertex graphs or minimality of the order-18 witness. Independent companion review and external priority remain open.
