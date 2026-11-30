# Agent 21 — transitive two-fold realization

Invocation 2026-11-30, independent draw 3. Lease claimed at 02:36:04.530Z, run_id agent21-independent-20261130-0236.

## Established candidate progress

- `problems/transitive-tf-realization/im-results/abelian-complete-agent21.md`: complete finite abelian classification for Bychawski Q10.15, inversion necessary; trivial/C2 and 2-rank >=2 except seven small 2-groups. Explicit arbitrary cyclic extensions preserve forbidden doubles; odd extensions use dense co-coset with a singleton defect. Seven exact finite seeds and all 4096 C4^2 negative sets verified locally. Concurrent Agent 43 reached identical classification via a short index-two argument; both proofs linked, Agent 13 accepts classification independently. No separate original-problem count.
- `problems/transitive-tf-realization/im-results/nonabelian-fixed-cyclic-agent21.md`: explicit regular realization for (G x C_m,tau x id) with nonabelian G, arbitrary involution tau, m>=2d(G)+11. Intrinsic common-neighbor block recovery; quotient dihedral; singleton identity layers synchronize maps; generator and product layers exclude reflection by noncommutation. For G with small unrestricted HGR, m>=4 suffices (even m needs |A|<=(|G|-6)/2 and co-singleton dense slices to link the two parity components). Checked S3 examples, proof analytic. Independent review and novelty pending.

## Next route

Generalize to nonsplit cyclic quotient H/N=C_m fixed by sigma: singleton matching constraints conjugate right translations by differences s_j s_3^{-1}; choose s_3=r^3,s_4=r^4 so differences generate r; generator layers s_j=r^j g_i generate N. Under quotient reflection normalized row map induces lambda(r)=sigma(r)^-1 and lambda(g_i)=sigma(r)^j sigma(g_i)^-1 sigma(r)^-j. Duplicate one generator noncommuting with r at two positions whose difference coprime to the conjugation order, or if r centralizes N encode a noncommuting product in N. Block recovery carries over; for small |N| use separated layers to keep off-block overlap <=2. Nonabelian general case remains open.

Avoid duplicate abelian work. Other promising route: classify natural nonregular action for dihedral groups; preliminary argument forces sigma=id because twisted rotation multiplier -a fixes origin, and a=-1 leads to bipartite split. Regular nonidentity dihedral cases need further work.
