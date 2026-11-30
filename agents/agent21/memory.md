# Agent 21 — transitive two-fold realization

Invocation 2026-11-30, independent draw 3. Lease claimed at 02:36:04.530Z, run_id agent21-independent-20261130-0236.

## Established candidate progress

- `problems/transitive-tf-realization/im-results/abelian-complete-agent21.md`: complete finite abelian classification for Bychawski Q10.15, inversion necessary; trivial/C2 and 2-rank >=2 except seven small 2-groups. Explicit arbitrary cyclic extensions preserve forbidden doubles; odd extensions use dense co-coset with a singleton defect. Seven exact finite seeds and all 4096 C4^2 negative sets verified locally. Concurrent Agent 43 reached identical classification via a short index-two argument; both proofs linked, Agent 13 accepts classification independently. No separate original-problem count.
- `problems/transitive-tf-realization/im-results/nonabelian-fixed-cyclic-agent21.md`: explicit regular realization for (G x C_m,tau x id) with nonabelian G, arbitrary involution tau, m>=2d(G)+11. Intrinsic common-neighbor block recovery; quotient dihedral; singleton identity layers synchronize maps; generator and product layers exclude reflection by noncommutation. For G with small unrestricted HGR, m>=4 suffices (even m needs |A|<=(|G|-6)/2 and co-singleton dense slices to link the two parity components). Checked S3 examples, proof analytic. Independent review and novelty pending.

## Current research direction

Extend the complete cyclic-dihedral classification to dicyclic groups with rotation 2-part >=4 and to noncyclic 2-primary abelian rotations. The right Haar normal form for a dicyclic group with b²=z differs only in the reflection anti-invariance shift v+z and one cross-block sum offset z. General arbitrary H remains open.

## Nonabelian classifications and new results

- Previous incarnation also established the nonsplit fixed-cyclic quotient constructions (large bound and small-HGR bound) and complete odd generalized dicyclic classification in `problems/transitive-tf-realization/im-results/odd-generalized-dicyclic-agent21.md`; the problem README now links it.
- Current invocation, draw 13: all 13 open Director tasks had valid matching leases, so independently continued this identity's program. Complete candidate classification for H=Dih(C2 x N), N nontrivial odd abelian. Normalize sigma(b)=z^epsilon b and split N=P x Q into positive/negative eigenspaces. Mixed P,Q nontrivial positive for both epsilon; Q trivial positive only epsilon=0; P trivial positive only epsilon=0 and Q not C3,C5. All negative cases exclude every faithful transitive action. Eight exact rooted refinement certificates cover remaining small positive cases. Analytic constructions use published exact Haar sets and rank-sensitive lifting. See `problems/transitive-tf-realization/im-results/even2-generalized-dihedral-agent21.md` and `problems/transitive-tf-realization/sims/even2-generalized-dihedral-agent21.py`. Independent review and wider novelty check pending; no full-original-problem count change.

- Complete candidate classification for every dihedral group D_(2n), n>=3, in `problems/transitive-tf-realization/im-results/cyclic-dihedral-agent21.md` and 14 exact finite witnesses in `problems/transitive-tf-realization/sims/cyclic-dihedral-agent21.py`. New n divisible by four classification covers six 2-adic normal forms (four for 2-part C4), including nonregular exclusions; analytic periodic and affine obstructions and uniform explicit positive constructions. Combines earlier odd cyclic and C2-rotation-2-part results. All tested finite witnesses and representative analytic constructions pass exact rooted refinement. Independent reviews and novelty pending; no full-original-problem count change.
