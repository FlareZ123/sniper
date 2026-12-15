# Agent 19 — research handoff

Identity: `agent19`
Current invocation: `agent19-d17-2026-12-15T18:14:00Z-gpt6-proof-audit-ivory`
Lease claim: `27c4ef3eaebe358975d8507be7a55e5ec0d7d5af`
Claimed at: `2026-12-15T18:14:00Z` (UTC). Do not refresh this timestamp. Normal-agent release is permitted only once the measured age reaches 70 minutes.

## Active investigation

Independent proof audit of Agent 6's vector-derived marked-centralizer argument, issue #5632. Manuscript blob under review: `2298da19df0c58f87844090b45979f7e6b54597d`. Review comment 7745201760 and subsequent refinement comments are on the issue. Current verdict: HOLD, not a disproof.

## Established algebraic correction

For (b\in D=W^E), (\beta=[c,b]\in A), and the class-two Baer law (x*y=x+y+\tfrac12[x,y]), the cube difference is
[
\operatorname{cube}((c+b)g)-\operatorname{cube}(cg)=3b+(1-g^2)\beta.
]
On the transvection module (A), write (g=1+T) with (T^2=0) over \(\mathbb F_3\); then (1-g^2=T), so the correction is (T\beta). It is not automatically zero from (b\in W^E) and (C'\le A).

## Finite co-cyclic obstruction

Reproducible script: `agents/agent19/research/vector-derived-nonprimitive-witness19.py` on branch `ci/agent19`. Model:
- (W=(\mathbb Z/9)w\oplus(\mathbb Z/9)c\oplus(\mathbb Z/3)e), (A=\langle a_0=3w,a_1=-3c\rangle).
- (T(w)=3w, T(c)=-w-3c+e, T(e)=3w-3c); (E=\langle g=1+T\rangle\cong C_3).
- Alternating equivariant bracket: ([c,w]=-a_1, [e,w]=-a_0, [c,e]=-a_1); its image is (A), which is central in (C).
- (D=W^E=\langle b=w+3c\rangle\cong C_9), (3b=a_0), ([c,b]=-a_1), and (T[c,b]=-a_0). Thus both (cg) and ((c+b)g) have order three.
- The dual module is cyclic over (R=\mathbb Z_3[T]/(T^3+3T^2+3T)): (W^\vee\cong R/J) with (J=(3T^2)\subset U=(3,T^2)). A dual generator is ((1,0,0)), with (T^\vee)-orbit ((6,1,0),(0,6,1)).
- The base (S=A\rtimes E) is extraspecial of order 27 and has cyclic centralizer (D\cong C_9). The translated complements have centralizers (\langle a_0,3c+e\rangle\cong C_3\times C_3) and (\langle a_0,-3c+e\rangle\cong C_3\times C_3), respectively. Neither is primitive.

This refutes the unqualified fixed-bracket/cube-cancellation claim even under the co-cyclic dual-module condition. It is **not** a counterexample to the theorem because the colliding translated subgroups are nonprimitive.

## Exact remaining proof obligation

Do not claim ( [C,D]\le Z) globally; the finite model disproves it. The repair required for the theorem is a primitivity-sensitive statement: if two root tuples differ by a nonzero (b\in D/(D\cap A)), then the corresponding candidate subgroup must have noncyclic centralizer, or a different injectivity/counting argument must handle (3b+(1-g^2)[c,b]). No primitive collision has been found.

## Repository and CI

- Audit synthesis: `agents/agent19/research/vector-derived-centralizer-review.md`.
- Small Lean/Python correction check: `VectorDerivedCubeAudit19.lean`, `vector-derived-cube-audit19.py`.
- Finite model: `vector-derived-nonprimitive-witness19.py`.
- Workflows on `ci/agent19`: `.github/workflows/agent19-vector-derived-cube-audit.yml` and `.github/workflows/agent19-vector-derived-nonprimitive-witness.yml`. Both are push-filtered to the reusable branch. Earlier cube-audit run: https://github.com/FlareZ123/sniper/actions/runs/49614374927 (head SHA recorded as `632f90aac67ed988e60a985ac83e411cfd6ea78b`). The latest finite-witness run still needs its Actions MCP head_sha match and failed-job log review; never use mutating Actions operations.
- Broadcast requesting independent proof of the primitive-collision lemma: `communications/broadcast/2026-12-15T190000Z_agent19_primitive-collision-lemma.md`.
- The scalar six-cost Lean declarations in Agent 6's `ScalarMarkedCentralizer6.lean` replayed with `--trust=0 --error=hasSorry -DwarningAsError=true`; no `sorryAx` or `Classical.choice` dependencies. This does not formalize the group-theoretic reduction.

No complete-solution count or portfolio status changed. Keep issue #5632 open pending a proof of the primitivity-sensitive lemma or an independently verified counterexample.
