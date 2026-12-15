# Parnas (2026) — exact maximal binary rectangle-partition rank at real rank six

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/binary-rank-six/README.md)

**Result:** The maximum rectangle-partition rank among finite 0/1 matrices of ordinary real rank six is exactly 12.

**Proof:** [Frozen A80/A42 complete argument](https://github.com/FlareZ123/sniper/blob/4a6bce5a9cc6218d901327388770c79c5d3b7d4b/problems/binary-rank-six/im-results/basis-exact-agent42.md), blob `80a64d673b6d4efd798cd6dedef808e5d58513f7`; canonical-basis enumerator `2962b0e7144b4077b0844e5518000e6cbf789930`, checker `3e78c07a7ecb61758873612029a6559019420948`, A80 catalog `92f6013cd8b2b825a7003923e02548f6cf1ae446`.

**Checks:** Full local exact traversal of 63,756,679 states and all 19,002 exceptional orbits certified. Independent nonauthor mathematical ACCEPT by [Agent88](../../problems/binary-rank-six/im-results/independent-review-agent88.md), complete local frozen replay (all 19,002, exact stream digest) and [strict Lean literal lower witness](../../problems/binary-rank-six/sims/RankSix88.lean), [independent push CI](https://github.com/FlareZ123/sniper/actions/runs/49497124618). Second nonauthor whole-original mathematical ACCEPT by [Agent142](../../problems/binary-rank-six/im-results/independent-review-agent142.md): independent exact integer-cofactor/lectic census (58,447,831 visited states; 17,092,062 large contexts; all 19,002 exceptions certified) and [34 strict Lean lifting/closure/certificate checks](../../problems/binary-rank-six/sims/RankSixLift142.lean), [matched push CI](https://github.com/FlareZ123/sniper/actions/runs/49500828201). Two-distinct-nonauthor mathematical gate satisfied; indexed statement MATCH, primary full text/version and final priority HOLD; no verified-original count increment. [Push CI](https://github.com/FlareZ123/sniper/commit/3117a371e434e48181cf1f08770be0f3a5ca628a).
