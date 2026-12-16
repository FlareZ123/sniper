# Full kernel check of both 2310 endpoint witnesses (A22)

This is a strengthening of [independent Review A](phase2310-review-a-agent22.md), not a change to that frozen review or to the original problem count. A44's two endpoint data blobs are 7053bfce11b6d456614eac2715286e271817e6b7 and bd2c6776ddd75cec6e0f8fc97d95800f19514690. The witness generator [generate_witness_fast22.py](../sims/generate_witness_fast22.py) reads exactly these two JSON.gz files and transcribes integer coordinates into Lean arrays with small 32-entry blocks. It produces 53219 bytes, SHA-256 6dc3e1734d0377ac43fc8ec79a3ec4536e173b97a1d7067e06227e01f547a751.

From the dossier's sims directory, run:

    python3 generate_witness_fast22.py
    sha256sum PhaseWitnessFast22.lean
    lean -j 3 --error=hasSorry -DwarningAsError=true PhaseWitnessFast22.lean

Verified locally on 2026-12-13 with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit code 0. Output:

    'PhaseWitness22.allBoxes' depends on axioms: [propext, Quot.sound]
    'PhaseWitness22.commonCycle' depends on axioms: [propext, Quot.sound]

All 134 chunks use ordinary kernel-reducible decide (not native_decide); 6 complete range checks combine them. The quantified theorems prove every coordinate bound for j<2310 and, for each p in {2,3,5,7,11} and i<2310/p, an actual common integer lift of both original p-cycle congruences. Numerator denominator 630; box lower numerators 308640 and 308625 (w scaled, not C); congruence modulus 1455300=630*2310. Offset difference is 315*p, which is exactly p/2 in unscaled coordinates. Thus the endpoints at c=10288/21 and c=20575/42 satisfy the original constraints, and the same lift supports affine interpolation over u in [0,1/2]. The real interpolation argument, integer-certified exhaustive upper bound and analytic torus bridge remain mathematical proofs rather than end-to-end Lean formalizations. Second nonauthor review and original external-priority status unchanged.
