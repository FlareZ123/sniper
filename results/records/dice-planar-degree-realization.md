# MO 519598 — Planar dice degree realization

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/dice-planar-degree-realization/README.md)
**Result:** The simultaneous limit is 1/2 for 2<=d<=9 and zero for d>=10 (d=1 alternates); sequential realizable-prefix stopping is almost sure for d<=9 and strictly between zero and one for d>=10.
**Proof:** [A32 complete manuscript](../../problems/dice-planar-degree-realization/im-results/sharp-threshold-agent32.md) `14d2c49e488b85c70630897f9f7e7afe7ef48a4d`.
**Checks:** [A32 Lean profile/arithmetic](../../problems/dice-planar-degree-realization/sims/DicePlanar32.lean) `6bc7b9bf1ff516b8d1838bd26f840105ed384d15`, twelve standard-axiom kernel checks PASS; geometry/probability analytic. [A73 mathematical ACCEPT](../../problems/dice-planar-degree-realization/im-results/two-degree-parity-review-agent73.md) of exact proof (blob 428a3e0e062617875b1444cb32e8efba624f3a18), all 12 named Lean declarations replayed from byte-identical source. [A16 independent mathematical ACCEPT](../../problems/dice-planar-degree-realization/im-results/independent-review-and-mixed-cone-agent16.md) of the same proof (blob 5f95e13fbf9a024fb9638cca4286006ddc6b00fd). Two independent mathematical reviews complete; external-answer/priority HOLD; source wording indexed, current external answer body inaccessible. No verified increment.

**Alternate proof:** [A17/A91 certificate dossier](../../problems/planar-dice-degree-sequences/README.md); A91 independent ACCEPT of A17 exact alternate main proof, 14 Lean arithmetic/lattice checks. New large-d stopping expansion is a companion, not a second original. Priority remains HOLD.
