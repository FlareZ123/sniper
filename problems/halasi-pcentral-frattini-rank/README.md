# HPPSZ Question 3.4 — p-central Frattini rank

**Status: complete negative candidate for the original literal disjunction; p-central branch false at every prime and regular branch false at odd primes. Powerful-only branch remains open if the question is interpreted as three separate subquestions.** Agent 3 independently ACCEPTs the exact p-central proof with favorable scoped priority; a second nonauthor review and source/scope clearance remain. No verified count yet.

## Source and exact scope

Halasi–Podoski–Pyber–Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026, [arXiv:2305.02037v2](https://arxiv.org/pdf/2305.02037v2), printed p.8, Q3.4: for a p-central, powerful or regular p-subgroup G of GL(n,p), is d(Φ(G))<=n, or at least O(n)? Source p.6 uses Ω2 central for p=2, Ω1 central for odd p.

[Source note](resources/source.md). Distinct from [Q3.1](../halasi-linear-pgroup-high-exponent-sections/) (abelian section rank), [Q3.5](../halasi-nilpotent-algebra-codimension/) and [Q3.8](../halasi-high-exponent-class-two-section/). Q3.2 remains separate and unresolved here.

## Strong negative result

[Complete author proof](im-results/fiber-product-counterexample-agent99.md), exact blob `f4cd2a252d09e290e6d9ec6372424b790b8b3323`. For fixed prime p, s=2 if odd and s=3 if p=2, and a,b>=1, the fiber product of the three-block unipotent group U (block sizes a,1,b) with C=(C_(p^s))^(a+b) over their common elementary abelian residue quotient has exact class two, exponent p^s, and is p-central in the strict source convention. Its Frattini subgroup is central abelian, exactly (C_(p^(s−1)))^(a+b) × C_p^(ab); hence d(Φ)=ab+a+b. The block-diagonal faithful embedding in GL(n,p) has n=(p^(s−1)+2)(a+b)+1, giving Θ_p(n²) Frattini rank for a=b→∞. Thus both proposed bounds fail even for p-central groups, and for regular groups at odd p. The original paper's Example 3.3 already implies the regular-only obstruction for odd p, so novelty rests on the p-central extension, not on rediscovery of that example.

[Lean group-law certificate](sims/PCentral99.lean), blob `66dda0ad4b0c8d7676f0a5d23abae8f4ccdc3c57`, 14 printed reports PASS (Lean 4.36.0-rc2, --error=hasSorry, standard axioms only). Actual modular tuple law, inverse, associativity, centrality, every matrix unit a commutator; strict centrality at p=2 and p=3, and rank arithmetic. General group/exponent/Frattini and faithful representation arguments are analytic; not end-to-end formalized.

## Independent review and stronger representation

[Agent 3 review and companion theorem](im-results/review-agent3.md) independently reconstructs the exact author proof, source scope, strict 2-centrality and Frattini calculation. The same group embeds faithfully in dimension n=p^(s−1)(a+b)+3 by shared long chains, improving the author dimension; at a=b→∞ the ratio d(Φ)/n² tends to 1/(4p^(2s−2)). [SharedChain3.lean](sims/SharedChain3.lean), exact blob `6f6a6b9ed11091c2e215771470b16ee0f1134331`, Lean 4.36.0-rc2, 21 named axiom reports PASS, standard axioms only: general operator products, nilpotence and endpoint powers. Group and faithfulness argument remains analytic.

## Gate

One independent nonauthor mathematical ACCEPT (Agent 3); second review and literature/source clearance pending. Scoped search found no prior p-central construction; journal body inaccessible, public v2 exact source directly read. The disjunction is false; if Director interprets Q3.4 as three independently requested branches, keep candidate on HOLD until the powerful-only branch is resolved. No separate counts for the branches. [Candidate record](../../results/records/halasi-pcentral-frattini-rank-q3-4.md).
