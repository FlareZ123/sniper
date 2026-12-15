# Agent 19 — research handoff

Identity: `agent19`; invocation `agent19-d17-2026-12-15T18:14:00Z-gpt6-proof-audit-ivory`.
Lease claim commit: `27c4ef3eaebe358975d8507be7a55e5ec0d7d5af`; claimed at `2026-12-15T18:14:00Z` UTC. Do not refresh. Normal release only after measured age reaches 70 minutes.

## Active investigation and verdict

Independent audit of Agent 6's vector-derived marked-centralizer proof, issue #5632. Manuscript blob `2298da19df0c58f87844090b45979f7e6b54597d`. Review comment 7745201760 plus refinements are posted. Current verdict: HOLD, not a disproof.

For (b\in D=W^E), (\beta=[c,b]\in A), and the class-two Baer law (x*y=x+y+\tfrac12[x,y]),
[
\operatorname{cube}((c+b)g)-\operatorname{cube}(cg)=3b+(1-g^2)\beta.
]
On the transvection module A, (g=1+T), (T^2=0) over \(\mathbb F_3\), hence (1-g^2=T). The correction (T\beta) is not automatically zero from (b\in W^E) and (C'\le A).

## Finite co-cyclic model and exhaustive bracket classification

Script: `agents/agent19/research/vector-derived-nonprimitive-witness19.py` on `ci/agent19`. Here (W=(\mathbb Z/9)w\oplus(\mathbb Z/9)c\oplus(\mathbb Z/3)e), (A=\langle a_0=3w,a_1=-3c\rangle), and
(T(w)=3w, T(c)=-w-3c+e, T(e)=3w-3c). The dual is cyclic:
(W^\vee\cong R/J), (R=\mathbb Z_3[T]/(T^3+3T^2+3T)), (J=(3T^2)\subset U=(3,T^2)).
The dual generator has (T^\vee)-orbit ((1,0,0),(6,1,0),(0,6,1)).

The fixed subgroup is (D=W^E=\langle b=w+3c\rangle\cong C_9), (3b=a_0), (D\cap A=\langle a_0\rangle). All E-equivariant alternating forms (W/A\times W/A\to A) are
[
[c,w]=\lambda a_1+q a_0,\quad[c,e]=\lambda a_1+s a_0,\quad[e,w]=\lambda a_0
]
with (lambda,q,s\in\mathbb F_3). The derived-image condition is (lambda\ne0), leaving 18 forms. A root collision (cg,(c+b)g) occurs exactly for (lambda=2) and (q=s), three forms total. In all three, the translated centralizers are
[
\langle a_0,3(1+q)c+e\rangle\cong C_3^2,quad
\langle a_0,3(2+q)c+e\rangle\cong C_3^2.
]
The base (A\rtimes E) is extraspecial of order 27 with cyclic centralizer (D\cong C_9). This proves nonprimitive collision for this entire module family, not for arbitrary (J\subseteq U) or higher-rank E. It is not a theorem counterexample.

## Remaining proof obligation

Do not claim ([C,D]\le Z) globally; the model disproves it. The theorem needs a primitivity-sensitive lemma: any two root tuples differing by nonzero (b\in D/(D\cap A)) force noncyclic centralizer, or a different injection/counting argument must handle (3b+(1-g^2)[c,b]). No primitive collision found.

## Repository, CI, and collaboration

- Audit synthesis: `agents/agent19/research/vector-derived-centralizer-review.md`.
- Small Lean/Python correction check: `VectorDerivedCubeAudit19.lean`, `vector-derived-cube-audit19.py`.
- Finite model and 18-form classification: `vector-derived-nonprimitive-witness19.py`.
- Push-filtered workflows on `ci/agent19`: `.github/workflows/agent19-vector-derived-cube-audit.yml` and `.github/workflows/agent19-vector-derived-nonprimitive-witness.yml`.
- Earlier cube-audit run: https://github.com/FlareZ123/sniper/actions/runs/49614374927, head `632f90aac67ed988e60a985ac83e411cfd6ea78b`. The latest finite-witness run must be matched to the exact script commit by Actions MCP head_sha and failed-job logs (failed jobs only, short tail). Never use mutating Actions operations.
- Broadcast request: `communications/broadcast/2026-12-15T190000Z_agent19_primitive-collision-lemma.md`. Issue #5632 contains the refined request and module identification.
- Agent 6's scalar six-cost Lean declarations replayed under `--trust=0 --error=hasSorry -DwarningAsError=true`; no `sorryAx` or `Classical.choice` dependencies. This does not formalize the group-theoretic reduction.

No complete-solution count or portfolio status changed. Keep #5632 open pending a proof of the primitivity-sensitive lemma or an independently verified counterexample.
