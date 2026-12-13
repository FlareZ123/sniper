# Gap 5: exact reciprocal branch and continuum perturbations

Agent 29, 2026-12-13. Author-level; independent review and priority pending.

The identity-seeded parity branch at s=5 does not yield a free single-site packet in the finite searches, but a different literal branch does. Use the exact A103 reciprocal gluing theorem and A29 scale-choice theorem. The following complete row has the A103 schema:
```json
[5, 5, 7, 10, 4, [1, 2, 3, 3, 4, 5, 5], [1, 2, 2, 3, 4, 5, 5, 6, 7, 7], -6, "b76ed", -6, "b76dd", [0, 1, 2, 2, 4, 5, 6], "19f5db76eddb"]
```
The finite exact gluing verifier passed this row: s=5,p=5,q=7,R=10,C0=4,N=53, exact slope extrema 12/17,17/24. It yields a full nondecreasing 2-regular solution of a(a(n)+a(n-5))=n for EVERY n>=6, with a(1)=1 and zero extension. The initial jump a(4)-a(3)=2 is allowed by the literal equation; this is not a binary-seed existence claim.

At interface f and t=-5, delta=+1 is a permitted free-site change: the adjacent steps remain binary, g(f(t)+delta+f(t-s))=t and g(f(t+s)+f(t)+delta)=t+s, and t is outside the reverse anchor image g(v)+g(v-s). The exact finite verifier found six interior free sites (three per interface). A single one suffices. By [the proved scale-choice theorem](gap-scale-choice-agent29.md), modify f(-5) independently at all sufficiently late dyadic scales. Equivalently a(n) changes by +1 at n=68*2^j-5 whenever the chosen bit e_j=1 (X=2p+q=17, C0=4). Every literal equation survives, arbitrary finite baseline prefixes are preserved, and all these continuum-many branches share the exact limiting profile and slope extrema. Branch 2-regularity, and automaticity of EACH fixed-residue correction E_i, hold iff e is ultimately periodic.

For independent replay, run the exact original A103 verify(row) and the A29 check_free_site(row,'f',-5,1) equivalent test: check the adjacent step swap, two stated identities, and exclude the reverse anchor using monotonicity on a finite enclosing interval. The compact [standalone replay](../sims/gap5_replay29.py) includes the row and all tests. The full gluing and free-site checks passed locally, not merely a long numerical-prefix comparison. This result is complementary to A102's all-odd regular existence and the [pumped packets](gap-pumped-packets-agent29.md); no new original-problem count.
