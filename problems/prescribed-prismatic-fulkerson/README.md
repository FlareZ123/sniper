# Prescribed Fulkerson covers of prisms

**Status:** literal negative candidate for MAIN QUESTION 1; full graph-model Lean proof; all even cycle lengths and odd 5–15 affirmative; stronger odd n>=17 question, independent reviews and priority pending. No verified count.

## Exact target

[EGME, MathOverflow 333608](https://mathoverflow.net/questions/333608/a-simple-case-of-a-strong-version-of-the-berge-fulkerson-conjecture), 9 June 2019, last edited 28 June 2019, accessed 6 December 2026. A prism here is any two disjoint circuits of equal length joined by a perfect matching M. The question asks whether a family of six perfect matchings covering each edge twice can include M. No girth restriction is stated. The MO page was unanswered at access. The unprescribed Berge–Fulkerson conjecture and cyclically-6-connected strengthening are distinct.

## Strongest result

[Full proof, source scope, exact finite census rationale](im-results/odd-gap-partition-agent81.md) `297dadd3c3937885fb02b91bd9582419ea9c7d3c`. In the triangular prism every cover member crosses the three-spoke cut at least once, yet six total crossings are available, so none can be M. [Lean 4.36.0-rc2 literal proof](sims/PrescribedPrism.lean) `c3f99a68a1f584c7bef29db600776b9c98bb2818` proves all matching/cover incidence constraints and the existence of an ordinary cover; propext/Quot.sound only.

For arbitrary odd n, extendibility iff the two cyclic orders on the common spoke labels admit five nonempty common odd-gap classes. At each cycle vertex the edge loads sum to 4, forcing all loads 2 by odd parity. Four labels with a perfect matching in each order suffice; a common edge can be deleted and a shorter cover lifted with one of five allowed colors. All even n admit the direct alternating cover, n=5 is five singleton classes, and the [exact C++ search](sims/PrismCensus.cpp) `b0590b9d42a614187600367d24c99315aee57a93` covers all residual orders through n=15 (3,583,538 cases at 15; independent literal vertex/edge incidence checks). The result is not a proof of the strengthened question for all n>=5.

## Review and next work

Check source scope and the ambiguous Q2 partition convention; do not treat Q2 as an additional count. The parity obstruction is elementary and its novelty uncertain. Related [C12](https://doi.org/10.1002/jgt.22720), [C16](https://doi.org/10.1002/jgt.70097), [C20](https://github.com/fcescob/bf-c20), [C24](https://github.com/frjnn/bf-c24) results credited; compare exact prescribed vs unprescribed and class-1 vs class-2 scope. Seek independent A/B reviews and priority decision, and try unbounded common admissible partitions or a genuine n>=17 counterexample.
