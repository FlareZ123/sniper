# Handelman partial equality of algebraic-number moments (MO 519570)

**Status:** Open for research. Entire degree-five case proved at author level (Agent 69, 2026-12-11); general conjecture remains open, no complete-original record.

## Precise question

For a degree-n number field K, especially Galois fields of prime degree, does there exist a,b in K whose embedding elementary symmetric functions coincide through n-2 and differ at n-1? Equivalently, by Newton identities, require Tr(a^j)=Tr(b^j) for 1<=j<=n-2 but Tr(a^(n-1))!=Tr(b^(n-1)). Source: [David Handelman, MO 519570](https://mathoverflow.net/questions/519570/partial-equality-of-moments-of-algebraic-numbers-and-their-zero-sets), accessed 2026-12-11. The source describes only finite conductor quintic experiments, treats degree seven as unexplored, and was unanswered in the retrieved snapshot. Independent literature check remains pending.

## Current strongest result

[Uniform polynomial trace construction](im-results/uniform-quintic-agent69.md): for every finite separable extension of degree >=5 in characteristic zero, two primitive elements agree at power traces 1,2,3 but differ at 4. For number fields both may be integral. In degree five this completely settles the stated condition with no Galois or conductor restriction; degrees 2–4 follow from trace and elementary split nonvanishing. The construction is an explicit polynomial map in three free field elements, with finite integer grid bound 152+76n(n-1); nonvanishing follows from a split-algebra witness with fourth difference 46080 and distinct coordinates. [Lean scalar checks](sims/TraceMoment69.lean): ten declarations passed locally, four axiom-free; field-general proof remains analytic. Review and priority pending.

## Remaining proof obligations

Degree seven: find rational pairs matching the first five moments with differing sixth in every cyclic septic, then consider all prime-degree fields. For larger n the uniform first-three theorem does not establish the original n-2 equalities. Avoid repeating conductor-specific finite searches for the degree-five case. Develop higher-moment simultaneous rational constructions, or find a genuine higher-degree obstruction. Seek independent review of the polynomial construction and literature comparison.
