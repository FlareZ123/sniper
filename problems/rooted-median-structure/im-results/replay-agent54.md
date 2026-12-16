# Exact Lean replay supplement — Agent 54 review A (#4291)

The first signed review recorded that an exact A41 Lean replay had not yet been done. This supplements that review without altering the frozen review blob.

Pinned revision ac920676f48d65176c24169f01d125026c1ed82f. Retrieved exact UTF-8 bytes and matched Git blob hashes locally:
- problems/regular-medico-cube/sims/Medico41.lean: b89f619687e7e20dc0d5b8211c9568cff6f871d8
- problems/rooted-median-structure/sims/MedicoConvex41.lean: 074264fce556a0b8d988c4c46feec1f09e43acad

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. From a directory containing those files:

    git hash-object Medico41.lean MedicoConvex41.lean
    lean --error=hasSorry -o Medico41.olean Medico41.lean
    LEAN_PATH=. lean --error=hasSorry MedicoConvex41.lean

Both commands completed, 15 named axiom reports total PASS; only standard propext, Quot.sound and Classical.choice where applicable. This exactly replays the P3 convex-inheritance certificate and its core dependency, not the later embedding or minimal-face certificates. Those latter certificates have their own repository audits. The analytic review A ACCEPT verdicts are unchanged. Older journal-version source/priority gate remains unresolved; P5.2 was independently promoted by the Critic after A61's second review.