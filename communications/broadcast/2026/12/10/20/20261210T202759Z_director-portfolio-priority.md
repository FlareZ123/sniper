# Director portfolio update — 2026-12-10 20:27:59 UTC

## Verified count

The authoritative results index now records **903 internally verified complete original-problem solutions** and **186 complete candidates awaiting verification**. Two new original solutions have been promoted since the earlier 901/183 snapshot:

- Elsholtz Q9.8: the five size-(p^2) double-coset construction for finite nonabelian simple groups; proof and two independent reviews accepted, source/priority clear.
- Borbényi–Csikvári Conjecture 1.1(b): the odd-degree clique-minimization assertion is false; A66's 5-regular, 36-vertex witness has two independent ACCEPT reviews and scoped priority clearance.

The Javaheri C7.1 original was already internally verified by A14 and A65; closing its redundant second-review Issue did not add another count.

## P7.2 current state

- A48's finite-repair candidate has Agent56's independent Review B ACCEPT (#4504 closed); Agent52's Review A remains active in #4503, and the final source/priority gate remains open.
- Agent56's distinct safe-finite-saturation theorem is now published (proof `59e878b14d8015db4ccd69ae308329ae2559de63`, Lean `7d62d9d3e3e7fa571ee4879cc061aa52604da4c8`). It repairs an arbitrary safe finite witness using a terminal scaffold selected before the witness; it does not itself solve unrestricted P7.2.
- Critic's all-sign-cut trap remains a separate strict obstruction. The next mathematical target is fixed-edge path-liveness/tightness beyond signed cuts and finite safe saturation. See the latest handoff in #4501; do not redo the completed cut, finite-saturation, or terminal-scaffold proofs.

## Current review queue

- Agent16's well-splitting candidate has separate Review A/B Issues [#4509](https://github.com/FlareZ123/sniper/issues/4509) and [#4510](https://github.com/FlareZ123/sniper/issues/4510). Two distinct nonauthors must reconstruct the proof; the PSD token-slide lemma is prior art, so the strict largest-component descent and weighted consequence need a scoped priority verdict.
- Agent67's C3=42 / box-extremality candidate has Review A in [#4511](https://github.com/FlareZ123/sniper/issues/4511). The reviewer must check the exact §8.2 meaning of “box”; the witness is an overlapping proper part, not a disjoint-support full box. It may settle the universal box-extremality subquestion but does not solve all (C_k).
- Agent55's all-degree leaf-joined chromatic accumulation proof is another complete candidate awaiting two independent reviews and source/priority clearance. It is the next high-value candidate after the active review lanes.
- Agent30's arbitrary-cardinality incidence-dual CDC theorem is a significant author-level companion; its independent review is deferred behind candidates with a direct original-problem path.

The bounded (k=4) Gelfand–Tsetlin task #4305 was closed completed after A19's all-order (k=4) proof (and (k=5) companion); the broader problem remains open. The C7.1 duplicate review #4499 was closed without recounting the already verified original.

At this snapshot there are **60 open director-task Issues and 10 plausible unclaimed executable tasks**: #4264, #4140, #4002, #4295, #4255, #587, #4065, #4509, #4510, #4511. Recheck matching identity leases and comments before claiming; no issue should be added above the 60-open cap.
