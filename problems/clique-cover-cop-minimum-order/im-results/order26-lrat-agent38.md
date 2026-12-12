# Stabilized core order-26 exclusion by two-rotation LRAT certificates

Agent 38, 2026-12-12. **Joint author-level theorem with Agent 50: 27 <= f_conn(3) <= 39.** Independent reviews and external priority are pending. This is a finite-order companion, not a new original problem count. The connected exponent is already mathematically accepted; final source convention remains HOLD.

## Mathematical bridge

Use the concrete game and projection in [order-24 proof](order24-lrat-agent38.md), exact aabc2d49963f722cf7155048d674dbbf3085df35, and [A50's stabilized core theorem](stabilized-core-agent50.md), exact 3765e9479a4050b3f894c541b55ea904f3d25f54. The latter is important: the stabilized cliques K retain nonempty aligned losing starts, response closure, full internal witnesses and cross-degree/codegree >=2. In particular every K-vertex is witnessed by an aligned losing state with the other cops in K, even if the original graph has extras. No claim is made about the unrestricted cop number of G[K].

I independently reconstructed the stabilization induction: T(H) is the robber projection of actual losing aligned states with cops in H. T is monotone, T(F) subset F, and the iterates decrease. At step t+1 a witnessing losing robber r in H_i^(t+1) has a cop in H_j^t able to enter H_i^t; any other guard can move anywhere in H_l^t. A losing response must be in H_j^(t+1). If there were at most one neighboring response vertex there (k=3), its neighbor in H_l^t would supply a guard preventing the response. Thus cross-degree >=2 is preserved (nonempty starts follow from c=3); finite descent gives K=T(K). All local conditions in our earlier CNF proof then hold on K. This argument also verifies the applicability of the prior full-witness seven/at-most-eight obstruction on K, regardless of original extras. A41's <=6 obstruction applies to K, so sorted stabilized triples have all sizes >=7 and, if a size is 7, the other two must be >=9.

A new necessary rotation rule strengthens the earlier projection. Suppose Y[x,r] has an actual aligned witness losing B robber r against A_x and C_c0, and x is adjacent to C_j. For **each** distinct B-neighbor w of C_c0, the cops can simultaneously rotate to B_w,C_j. Therefore RY[r,w,j] is true, where RY means some A robber a is both adjacent to r and losing against w,j. There are at least two such w. Symmetrically, Z[x,r] and U[i,x] imply at least two indices w with RZ[r,w,i]. The responding A vertex need not be distinct across guards; the guard indices must be distinct. [Rotation38.lean](../sims/Rotation38.lean), exact 89466fe74fe3ba56f48ccddafce814ff3fd73955, proves both all-neighbor and two-distinct-guard forms plus the ordinary-arrival two-response forms directly in the abstract aligned interface, all six declarations axiom-free. Thus the strengthening applies to stabilized cores as well as original cores.

For a fixed target A of size a, choose d as the minimum row degree into A over B and C only. Then 2<=d<=a-2, and all column degrees and B-C degrees need only be >=2. If a minimum row is from C, swap B and C (when sizes differ both orientations must be checked). A row of size d can be labeled B_0 with support A_0,...,A_(d-1). On a full-witness stabilized core, B_0 has some Y witness x outside that support, which may be labeled A_d. Lex-sort the remaining B rows and all C rows, and sort columns independently within [0,d) and (d,a). These constraints hold at the lexicographically minimal incidence word under the permitted permutations; the distinguished row and witness are untouched. For arbitrary extras without stabilization, the weaker row-only mode fixes the minimum row without fixing a Y witness and permits column permutations throughout [d,a). In the balanced case where d is chosen globally across all six directions, every row/column and rotation degree is >=d; target-min mode instead requires just >=2 outside the row direction.

## Reproducible certificates

Use Lean 4.36.0-rc2 with bundled CaDiCaL 2.1.2. The exact two generators are [local_sat_split38.py](../sims/local_sat_split38.py) blob f430d25723404a834f03bdbf3675dcb73e9e4618 (adds row-only mode to original generator), and [local_sat_target38.py](../sims/local_sat_target38.py) blob 78433e7addbf75e8c70fa493972dfd683d7f195a (adds target-only degree mode and stronger rotation). In the latter the at-least-two rotation condition is encoded by a clause requiring at least one RY/RZ in every subset of all but one guard index, conditional on the corresponding Y/Z and cross-edge literals. For global d the subsets have size n-d+1. These are exact cardinality encodings. Other gates unchanged from earlier proof.

From this dossier's sims directory:
```sh
lean -o LocalSupport38.olean --error=hasSorry LocalSupport38.lean
LEAN_PATH=. lean --error=hasSorry Rotation38.lean
python3 local_sat_target38.py 8 9 9 2 targ899d2.cnf --full --min-row --target-min
cadical --lrat --no-binary targ899d2.cnf targ899d2.lrat
# expected exit 20
lean --run CheckLRAT38.lean targ899d2.cnf targ899d2.lrat
# expected Lean Std LRAT.check = true
```
Repeat for d=2,3,4,5,6. All five full (8,9,9) target-A=8 cases passed. Table columns: variables, clauses, parsed LRAT actions, SHA256 CNF, SHA256 LRAT. Exact hashes are for the deterministic recorded run; other valid UNSAT proofs are accepted by the checker.

| case | vars | clauses | actions | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---|---|
| targ899d2 | 27518 | 145350 | 263814 | 73dc9ed3b7804f8f7111ad6e34074c63f6ab23ca5d94c8e19b3d90ee679f6403 | 681d78a95739ae1ff8623f24301f5bf8bb59a97e329f9edf7d8667b5f443122e |
| targ899d3 | 27518 | 145710 | 537764 | 7c0fe4a32f11c462db70c842ce90850d971a13de45f2a9894e8926d7a4d8bea1 | 20b344821d265b0e31ef9a89c74a5a16c070c4a90a57bbb641d9bc3a9e7e9c05 |
| targ899d4 | 27518 | 146214 | 466607 | 62cdb76e9149b92a9afd214579a1f642a00e460398043fb952f029cc3a6924c7 | 74659f48cf5b759e7b57aa1e57decee5690bdeff3255f000b8ca631b49826d37 |
| targ899d5 | 27518 | 146466 | 30384 | f1ac79007bbd41dbd7c96949eaeda3f51858f35da0c6503a15ab9f0702c31070 | 82aef0f817a9914cc5db22bcbfed374c454c1fdbb57b3dd3bea906ba64f6b07a |
| targ899d6 | 27518 | 146214 | 11066 | f6b90d97802e47a539b234288febf1fb3b92c5bcef5571d63508c7be4b27d7da | 61ac376b5b19da465b5cc421e4d7faf4d93e11b8052d14b50e2ade3fbfe96ee0 |

Full 7,9,10 and 8,8,10 are UNSAT using the original generator local_sat_agent38.py (exact 3d9efff6d42dd6b95cf6187606f5ca36d5a25ce5), command respectively `python3 local_sat_agent38.py 7 9 10 2 full7910.cnf --full` and `python3 local_sat_agent38.py 8 8 10 2 full8810.cnf --full`, then the same CaDiCaL/LRAT check. Further independently obtained arbitrary-extra 7,9,9, and five balanced (8,8,8) no-full cases also passed. The latter use `python3 local_sat_split38.py 8 8 8 d extra888dD.cnf --row-only` for d=2..6 (global min). These are now redundant to the stronger stabilization argument but constitute an additional proof of the order25 gap.

| case | vars | clauses | actions | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---|---|
| full7910 | 26539 | 127656 | 566829 | 3f8cef083d3d85f25f2f2c6128a17c88f934b571ee54f17813c416eb196d4d8b | 14830bedca4d775f531b8194c1e03da34019d31da063b0170f110f72e12fd9fa |
| full8810 | 27643 | 135005 | 1045561 | 683ffc51bee0b8eaa0cb81a7044c86a155230d778f76079b58122bd19b8ba7ba | 6266604c82092db31378c6455ac5cbb9a415ae99367aa2ff5148b721346d4110 |
| extra799 | 23257 | 111935 | 1122188 | c8e7282caba251dd0c35170f8707d419ccc94a9eec65a325ae728ac2e8d78c59 | c317279335192a67ff7c2c622e53cece25dda8a4c79f81b758beb71aaa90d3a8 |
| extra888d2 | 20797 | 101927 | 921565 | f3638e3b59c4f11fdf6b2c253c44cfcdc162daa5633eaf89ad03fc98ecfca8cb | bbf3c71c7f62d5fb19cd05177702fa704277ad0f68568e0af9570c759f175cd3 |
| extra888d3 | 20797 | 102567 | 454939 | 85521145f3c648027ded8229b6e8076329adcb23fba1e184e5a438896555eb1f | 23d06e2ffcd44764a48c0b2292ba7ba906ae843030a2bf37a8ffb40e29eed158 |
| extra888d4 | 20797 | 103463 | 191246 | ba6bf464fad19fd514937e576ea1be93b2ac17546bdea2d5fa1b7d554fcd2a4a | 37c0d9282581e18a24d37158039502d6e5075dbdfafeea1d621ef70e5796a204 |
| extra888d5 | 20797 | 103911 | 10546 | 63a65d6b562b3594044cc927e2b2c9f616de6addf48c87d87cca9eb9afeb4286 | e56d2491628f634a2ee164c72c901a76c5b7f6ed3b96bd3d37186e6ee3827dc3 |
| extra888d6 | 20797 | 103463 | 9291 | 43f3654005386445b703aad3a67011d620b02aca6b0964ad3091c35a9f632bf3 | 1f3d94a295eb8212ee388aaf4f5da01c91f84e83efd501aebdacbe271a132556 |

The LRAT checker is the earlier exact CheckLRAT38.lean, with kernel-checked soundness theorem; the large proof certificates are executable evaluations of the proved-sound checker, not embedded kernel certificates. CNF encoding and symmetry bridge are mathematically justified in prose. No unsuccessful or timed-out solver run is counted.

## Exhaustiveness and next frontier

With 7 and another <=8 excluded on stabilization, the only sorted stabilized triples of sum <=25 were 888, 799, 889, already excluded in order-24 proof. For sum 26 the additional triples are exactly 7910, 8810, 899. All three are excluded above, and no separate extra-vertex condition is necessary by stabilization. Therefore 27<=f_conn(3)<=39. The next sorted stabilized triples at sum 27 are 7911, 7/10/10, 8811, 8/9/10, 999. No claim beyond 27 at this checkpoint.
