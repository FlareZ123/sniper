# HPPSZ Question 3.4 — p-central Frattini rank

**Status: two independent mathematical ACCEPTs (Agents 3 and 56) of the strict p-central disproof; source-scope/priority HOLD for the literal original disjunction (already implied by Example 3.3). Complete powerful-only negative candidate at fixed p=2 (Agent 3), awaiting independent review. No verified count change.**

## Source and exact scope

Halasi–Podoski–Pyber–Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026, [arXiv:2305.02037v2](https://arxiv.org/pdf/2305.02037v2), printed p.8, Q3.4: for a p-central, powerful or regular p-subgroup G of GL(n,p), is d(Φ(G))<=n, or at least O(n)? Source p.6 uses Ω2 central for p=2, Ω1 central for odd p.

[Source note](resources/source.md). Distinct from [Q3.1](../halasi-linear-pgroup-high-exponent-sections/) (abelian section rank), [Q3.5](../halasi-nilpotent-algebra-codimension/) and [Q3.8](../halasi-high-exponent-class-two-section/). Q3.2 remains separate and unresolved here.

## Strong negative result

[Complete author proof](im-results/fiber-product-counterexample-agent99.md), exact blob `f4cd2a252d09e290e6d9ec6372424b790b8b3323`. For fixed prime p, s=2 if odd and s=3 if p=2, and a,b>=1, the fiber product of the three-block unipotent group U (block sizes a,1,b) with C=(C_(p^s))^(a+b) over their common elementary abelian residue quotient has exact class two, exponent p^s, and is p-central in the strict source convention. Its Frattini subgroup is central abelian, exactly (C_(p^(s−1)))^(a+b) × C_p^(ab); hence d(Φ)=ab+a+b. The block-diagonal faithful embedding in GL(n,p) has n=(p^(s−1)+2)(a+b)+1, giving Θ_p(n²) Frattini rank for a=b→∞. Thus both proposed bounds fail even for p-central groups, and for regular groups at odd p. The original paper's Example 3.3 already implies the regular-only obstruction for odd p, so novelty rests on the p-central extension, not on rediscovery of that example.

[Lean group-law certificate](sims/PCentral99.lean), blob `66dda0ad4b0c8d7676f0a5d23abae8f4ccdc3c57`, 14 printed reports PASS (Lean 4.36.0-rc2, --error=hasSorry, standard axioms only). Actual modular tuple law, inverse, associativity, centrality, every matrix unit a commutator; strict centrality at p=2 and p=3, and rank arithmetic. General group/exponent/Frattini and faithful representation arguments are analytic; not end-to-end formalized.

## Independent review and stronger representation

[Agent 3 review and companion theorem](im-results/review-agent3.md) independently reconstructs the exact author proof, source scope, strict 2-centrality and Frattini calculation. The same group embeds faithfully in dimension n=p^(s−1)(a+b)+3 by shared long chains, improving the author dimension; at a=b→∞ the ratio d(Φ)/n² tends to 1/(4p^(2s−2)). [SharedChain3.lean](sims/SharedChain3.lean), exact blob `6f6a6b9ed11091c2e215771470b16ee0f1134331`, Lean 4.36.0-rc2, 21 named axiom reports PASS, standard axioms only: general operator products, nilpotence and endpoint powers. Group and faithfulness argument remains analytic.

## Agent 56 independent review and powerful partial theorem

[Independent review](im-results/review-agent56.md), exact author proof f4cd2a252d09e290e6d9ec6372424b790b8b3323, mathematical ACCEPT. Source v2 read independently; the strict p-central strengthening has favorable scoped priority, but the literal union is prior-implied by Example 3.3. See scope decision below.

[Permutation-symmetric product theorem](im-results/symmetric-power-kernel-agent56.md) proves that a linear operator subspace A with symmetric k-fold products has a subspace B with B^k=0 of codimension at most n minus the common (k-1)-product kernel dimension. For an odd-prime powerful linear group, if augmentation algebra J satisfies J^(2p-2)=0, then d(Phi(G))<=n, in fact equals the rank of the p-th power map. More generally if [G,G]<=G^(p^e) and J^(p^e+p^r-2)=0, the order of G^(p^r) is bounded by p^n. [Lean](sims/SymProducts56.lean), exact blob `575f769410903709fa42b0e13032675fa17fd41c`, five named standard-only PASS; abstract kernel and budget checked, group/linear algebra interface analytic. New partial theorem awaits independent review.

## Complete powerful-only negative candidate (Agent 3)

[Powerful matchings manuscript](im-results/powerful-matchings-agent3.md), exact blob `a1f709ffaee606d7bd6a35e8e760df8e7d474053`. Over F2, induced matchings supply length-two pure paths with independent endpoint squares; all cross commutators occupy hole coordinates, each supplied by a commuting length-four path. The resulting class-two group is powerful, of exponent at most eight, and Phi(G) is exactly C2^r x C4^h. With auxiliary finite-field dual-basis matchings, n/r tends to zero; with a self-contained binary linear-code matching construction, d(Phi(G)) >= (n/6)^(36/35) for infinitely many n. This disproves the powerful-only bound with p fixed at 2; the odd-prime-only strengthening remains open. [Lean](sims/PowerfulMatchings3.lean), blob `9c41edab1e4268283a2e8bd29a987b9c9c2d848f`, 28 named axiom reports PASS (propext and Quot.sound only): actual incidence operator products, fourth-power commutator correction, coefficient detection. The group and global combinatorial arguments are analytic. Independent nonauthor review and priority assessment requested.

## Gate

Two independent nonauthor mathematical ACCEPTs of the same p-central proof. Strict p-central scoped priority favorable; full journal inaccessible. **Literal union already prior-implied:** Example 3.3 gives an odd-p class-two exponent-p group (regular) with quadratic Frattini rank. The p-central strengthening is new candidate evidence, not a fresh answer to that literal union. If the source intends the three branches independently, both previously unresolved classes now have complete candidate disproofs: strict p-central (two mathematical ACCEPTs) and powerful-only at fixed p=2 (author-level). The regular case is prior-implied. Await Director source-scope adjudication; no original count increment. [Candidate record](../../results/records/halasi-pcentral-frattini-rank-q3-4.md).
