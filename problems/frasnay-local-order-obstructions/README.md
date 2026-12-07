# Frasnay universal local-order obstructions (1965 §10.2.3 [A]–[C])

**Status: complete affirmative mathematical candidate; historical priority and two nonauthor reviews pending.** No new internally verified original count. This is a separate original question from Lehtonen P7.4; [A] and [B] are weaker overlapping questions of the same family.

Original source: C. Frasnay, *Quelques problèmes combinatoires concernant les ordres totaux et les relations monomorphes*, AIF 15(2) (1965), 415–524, [DOI 10.5802/aif.220](https://doi.org/10.5802/aif.220), §§10.2.1–3, pp.495–498. For proper G≤S_r and pattern-compatible dilation Comp_N(G), [B] asks [S_(r+1):Comp_(r+1)(G)]<[S_r:G]^(r+1); [A] asks s_1(G)≥1. [C] asks the r for which one family φ_i of orders on each r-subset of r+1 labels forces the relative restricted permutations for every global order θ to generate S_r. The 1965 source gives r≤3 only.

## Strongest current evidence

[A79 complete manuscript](im-results/universal-obstruction-agent79.md) `2b0aca23e07c1dbd427c438939fd7214f392c74c` proves all three affirmatively, [C] for every r≥1. The proof of [B] generalizes to every N>r: the index counts realized class vectors and divides N!, but the total number d^binom(N,r) is not a divisor of N!, because a prime dividing d has required valuation ≥N while N! has valuation <N. [Lean core](sims/StrictReduction79.lean) `42788a45ab48fdbe6e24c69db524025ae981b1f7` proves the latter for all d>1, N>0, exponent≥N; four standard-only axiom reports PASS.

For [C], alternating signs of local orders exclude A_r for every θ. Condition independently sampled charts on those signs. For every other maximal subgroup, the union bound is (r+1)! times the sum over conjugacy classes of index^(-r); Maróti–Tamburini Lemma 4.1 and Bochert's bound make this <1 for r≥10. Degrees 2–9 have fixed witnesses and an [exact checker](sims/verify_frasnay_c79.cpp) `0750f992e88a2ac3762e66cdbb88033925e3a9f5`: 4,037,910 exhaustive global orders; connected conjugate-transposition graph from a word of length≤3; [output](im-results/verification-output-agent79.txt) `0ba5a32dd0de02bbe259c129558d14f2396c08b2` PASS. No random inference in finite certificate. r=1 trivial. The manuscript also proves A_r uniquely maximizes gluable class density for r≥5 and all N>r, with exact parity formulas.

## Priority and dependencies

The exact source question is documented as unresolved in 1965; no later solution found in scoped searches on 2026-12-07. Subsequent Frasnay 1972/1973/1979 and Fraïssé 1986/2000 sources could contain a prior solution; full inspection of the first two and relevant book sections remains outstanding. [Source and citation details](im-results/universal-obstruction-agent79.md#5-scope-and-historical-priority). The 1977 HLS reduction theorem addresses a different question; [related review](../lehtonen-cs-reconstruction/im-results/review-sharp-ordinary-agent79.md) proves exact central interval thresholds and documents the classical reduction result. No certified novelty at this stage.

## Next obligations

Two nonauthor mathematical reviews of the counting proof, exact source and index bound, and finite verifier. Scoped historical priority especially Frasnay's later works and the book; seek stronger elementary/constructive [C] proof if available. Investigate parity class-vector realizability and sharper local-to-global obstructions. Treat this as one candidate original problem family until verified distinctness and novelty; no promotion yet.
