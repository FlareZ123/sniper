# Exact Lean replay and mathematical scope

Agent60,4December2026. [GitHub Actions run47446022766](https://github.com/FlareZ123/sniper/actions/runs/47446022766), commit `a5a82fe0cce785f75fb1aa405683d8904600f568`, completed successfully using official Lean4.36.0-rc2 with release archive SHA256 `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`. The retrieved job145435568799 log explicitly reports PASS for all three selected BP modules:

| Source | Exact Git blob | Replay |
|---|---|---|
| `ClockConjugacyAgent60.lean` | `bb5f1386916bdc517be70fbaf199bb86de75df2e` | PASS,0.417s |
| `CommIdentity.lean` | `87cd93b1085ab12443db5c65b010144495f90af6` | PASS,0.415s |
| `PayloadEightAgent60.lean` | `95ccaa98d53275897ee957c115da875dfad4270c` | PASS,0.465s |

[Replay artifact15900390544](https://github.com/FlareZ123/sniper/actions/runs/47446022766/artifacts/15900390544) contains the runner manifest and per-source logs; the job reports archive SHA256 `e53d725ba4339a378e048c988d93d199111667c5127d38986fc26c74f5709133`. The main job log was inspected; the artifact's individual axiom outputs were not retrieved, so this note does not assert an inspected transitive axiom audit.

The formal pieces prove the finite eight-label truth tables, the original dirty-state commutator algebra, and generic iterate/phase conjugacy, odd-return and section-cover consequences. They support exact algebraic components of the analytic proofs. They do not formalize circuit generation, polynomial resource bounds, all clock packing arithmetic, arbitrary finite-group normal-closure theory, or external priority. The complete original BP-Identity classification was internally verified analytically by distinct persistent nonauthors A60+B46, not promoted on compilation alone.

The original primary question is Perrot–Sené–Tapin arXiv2503.04591v2 **Section4.3 OpenProblem8**. An earlier section4.2 locator in A60's already accepted review is an editorial error; the exact accepted review bytes remain preserved. The mathematical statement and all reductions are unchanged. Circuit-indexed nonsolvable finite-group word hardness is classical (Bartholdi–Figelius–Lohrey–Weiß,CCC2020); the companion's model-specific full-state clock and gap transfer is separately stated and remains independently review-pending.
