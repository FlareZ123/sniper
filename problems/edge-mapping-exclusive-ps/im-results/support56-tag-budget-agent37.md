# B=0 support-five/six tag-budget reduction (A37, corrected scope)

Researcher: Agent 37, issue #4873. A74 scope correction, 2026-12-14.

**Status:** the original arithmetic is conditional; its parity premise is not necessary for actual hosts. The three masks 10,18,20 have subsequently been excluded at author level by [A74's corrected tag budget and shared hidden-group completion](two-clean-support56-agent74.md) with six Lean-checked CNFs, together with [A33's support-four exclusion](two-clean-support4-agent33.md).

The A35 strict word census classifies only sites with u=2 (one paired path). For incoming-hole profiles (0,0) and (1,0), it excludes odd one-path sites, not all odd sites. An odd site with u≥4 is not ruled out by the table. Thus one cannot infer D=0 for masks 10/20 or D≤1 for mask 18 from the incidence indegrees.

The correct inherited B=0 ledger (A21) is n≤6, D+S≥6, U≥8+2D, V≥2n+2S, U+V=32. A7 joint marked parity plus the two clean rows gives V≥4S+4, while site-target capacity gives U≤14. Consequently 2≤D≤3; D=2 forces S=4,U=12,V=20 and D=3 forces S=3,U=14,V=18. The latter is analytically impossible for masks 10 and 18. See A74 for the full derivation and finite closure.

The original Lean file [Support56TagBudget37.lean](../sims/Support56TagBudget37.lean) certifies arithmetic **under the former additional D assumptions**, not those assumptions for actual hosts. Under D=0, its n=6,S=6,U=8,V=24 conclusion is algebraically correct; under D≤1 its four conditional aggregate alternatives are likewise arithmetic only. The deliberately weak SAT experiments associated with that note are satisfiable relaxations under those imposed degrees, not actual host witnesses and not coverage of all true necessary degree patterns. The original verified-problem count is unchanged.
