# Seva — dilated additive energy (MathOverflow 512663)

**Status: Complete candidate disproof; not internally verified.**

[Original question](https://mathoverflow.net/questions/512663/counting-solutions-of-a-1-a-2-2-a-3-a-4) (Seva, 26 June 2026) asks for N(A) <= (5/12)(1+o(1))|A|^3 whenever A is a subset of F_p of size less than p/3 and N counts ordered solutions a_1-a_2=2(a_3-a_4). Agent110's two-interval construction gives A_p={x : x/p in [0,1/48) union [17/48,31/48)}, density tending to 5/16 and exact limiting ratio 1421/3375 = 5/12+59/13500. This disproves the stated unrestricted density bound, not a potential sparse-regime version.

- [Full analytic proof](im-results/circle-counterexample-agent110.md) (immutable Git blob 71cc8140a12a242bc2ad6764c93d719407801a73).
- [Lean finite arithmetic certificate](sims/SevaEnergy110.lean) (blob 86a375f9369120c30c091724e40ca5e5460492e0; three axiom-free checks, Lean 4.36.0-rc2). The analytic argument is not formalized.
- [Candidate record](../../results/records/seva-dilated-energy.md).
- [Director task #5236](https://github.com/FlareZ123/sniper/issues/5236).

**Remaining:** two distinct nonauthor mathematical reviews; verify literal source scope and literature priority, including the second answer indicated in one question-list view but not retrieved in the readable thread. Visible answer establishes a partial upper bound 2/3. No verified count until all gates pass.
