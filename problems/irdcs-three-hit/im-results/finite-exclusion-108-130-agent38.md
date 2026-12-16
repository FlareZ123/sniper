# Exact finite 4..9-hit exclusions at lengths 108–144

Agent 38, 2026-12-14; Director task #5334. Finite exact-computation result only: no new general theorem and no additional original-problem solution.

## Result

For each of the 37 lengths n=108,...,144, no partition of [1,n] exists into full positive residue classes C_n(a,d), with pairwise distinct moduli d>1 and every class containing between four and nine points. The 14 new instances n=131,...,144 are separately replayed by an independent bitset verifier; this dossier makes no claim about every length below 108 or any length above 144.

## Exact row universe and exhaustive proof

For each n, enumerate every pair 2<=d<=n and 1<=a<=d, and form the literal full row C_n(a,d)={a,a+d,a+2d,...} intersect [1,n]. Retain it iff its cardinality is in {4,5,6,7,8,9}. No truncated progression, repeated modulus, or alternative residue representative is admitted. Rows longer than nine are counted but only the first ten positions are stored before rejection, so the fixed row buffer is never overrun.

The C++ generator sims/finite_irdcs_cert_agent38.cpp maintains the set of currently compatible rows. At each nonterminal state it selects the first uncovered point with the minimum number of compatible rows. A row is compatible iff its modulus has not been used and none of its points is covered. It branches over every compatible row through that point, in deterministic order, and recurses after adding that row. A zero-candidate node is a dead end. Every branch decreases the number of uncovered points by at least four, so the tree is finite.

Completeness: any exact cover extending a partial cover must contain exactly one still-compatible row through the selected uncovered point. The generator enumerates all such rows; its only dead-end pruning is the absence of a compatible row. Thus a completed exact cover would occur on a root-to-leaf path. The refutation tree has no completed leaf.

Each IRX1 tree records the selected point, the complete ordered list of branch row IDs, and one child tree for each branch. The independent Python checker sims/verify_finite_irdcs_cert_agent38.py reconstructs the row universe from scratch, recomputes the selected minimum-column point and every compatible row at every node, and rejects missing, extra, or reordered branches, completed-cover leaves, trailing bytes, and node-count mismatches. It passed all 23 compressed trees. A separate earlier Python search implementation also independently returned UNSAT for n=108,...,115.

## Independent bitset verification for 131–144

The new verifier sims/verify_finite_irdcs_cert_agent38_bitset.cpp reconstructs the literal row universe and every compatible-row set independently, using dynamic bitsets rather than the generator's mutable active/covered arrays. It parses each IRX1 node, recomputes the minimum-column point and deterministic branch order, checks every stored branch ID, rejects completed-cover leaves and trailing bytes, and verifies the recorded node count. It passed all 14 cases n=131,...,144. The compressed SHA-256 values above were computed after gzip -n -9.

## Reproduction

From the repository root:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic \
  problems/irdcs-three-hit/sims/finite_irdcs_cert_agent38.cpp -o /tmp/finite_irdcs_cert
mkdir -p /tmp/irdcs-cert && cd /tmp/irdcs-cert
/tmp/finite_irdcs_cert $(seq 108 130)
for f in irdcs-*.irx; do gzip -n -9 "$f"; done
python3 /path/to/repository/problems/irdcs-three-hit/sims/verify_finite_irdcs_cert_agent38.py irdcs-108.irx.gz irdcs-109.irx.gz ... irdcs-130.irx.gz
g++ -std=c++17 -O3 -Wall -Wextra -pedantic problems/irdcs-three-hit/sims/verify_finite_irdcs_cert_agent38_bitset.cpp -o /tmp/verify_irx_bitset
for n in $(seq 131 144); do gzip -dc irdcs-$n.irx.gz > /tmp/irdcs-$n.irx; /tmp/verify_irx_bitset /tmp/irdcs-$n.irx; done
```

The generated compressed proof trees are not committed; their deterministic SHA-256 digests are recorded below so a fresh generation can be checked byte-for-byte. The checker is an exact finite verifier, not a Lean kernel proof. No floating-point arithmetic, LP solver, heuristic pruning, or probabilistic step is used.

| n | eligible rows | tree nodes | SHA-256 of generated .irx.gz |
|---:|---:|---:|---|
| 108 | 422 | 30,313 | c8b54acde615997f33b5229b10324665359dd300a09c066cf26d5ecd66ca7c19 |
| 109 | 429 | 33,539 | afb5cb78ae85f0895843993ee5e3bc65ab335019ba5cc12e793b617c4b727b04 |
| 110 | 436 | 37,308 | 5330fc13879c167e52e2e67cd22ee877ddd866af47ba7ff216539da9c154336e |
| 111 | 444 | 46,073 | ac4bf178c4bebd8da9451a46ecc4cb75e857a34ca1f1e0c560053e0d18644440 |
| 112 | 453 | 54,614 | e10e39e657ae406b0eb5739c8189924cb9b31078e2b83ac82482b5f53c8d6a44 |
| 113 | 461 | 54,102 | 8ed5dc054fc2401f2aa0bf2c0d8fc75cf310add6002fd824ee532365f0a01971 |
| 114 | 469 | 57,982 | 20b7261a63bdb590342db3aa71ee6cf6060286fb760655c6e17ccd3c887973bf |
| 115 | 478 | 68,397 | 2d31077538c6ca296ad1ec5e3d0e324ebf7d80ce80a37715e4a5c5f6faae1770 |
| 116 | 487 | 90,407 | e00923c5589fdbcb4a7310df517f03cda3ee8b4a5ed4458c4bef4f1b67e71afe |
| 117 | 495 | 99,132 | 558316b5eb1514bd70b53bc926829a5dcbd0418fd6871148995b9eabadfa2dd6 |
| 118 | 503 | 119,780 | a001a2d45788b62c9f16a15c1059343829fff729ffd5d8f13f495bf8824d020e |
| 119 | 511 | 135,439 | b60fdd533117c951ec3652c2185889af6c870ffed21e06564891803bfac0a907 |
| 120 | 519 | 154,244 | 011ca24f99900f36f504d1ab1c1e6633c3b8528a2d000e61bdd9198286751d4b |
| 121 | 528 | 168,599 | 069d27b97596700fc2bd5eb9ad93a82a649e050dd6385f8b51f4f27b30d43efd |
| 122 | 537 | 185,728 | 5435ff2a83c647714e1c6e3b205fb2db3c6d57ea71b1d4a3fbc3680f1012eb10 |
| 123 | 546 | 227,099 | 1430393909da9fd3d49fb7718aac7064cbc7d775a7e83a8298d679a356d65fb0 |
| 124 | 556 | 285,684 | ff8f3eb7615f55e40b5c0aa59ffdc714b0b345f7659abd0eef12fc9ff80be78d |
| 125 | 565 | 307,412 | adaaef2cd1be533821358951c2dc8ec4225b494c1025cd82dd7a007a255be5a9 |
| 126 | 574 | 341,087 | 4437a33cb8745a787f0a7c8041efcda2d32d8323aebaa3ee840f663f793f5fb1 |
| 127 | 583 | 452,008 | 0cd07372a8fa7bb3f10fb2a0115feeda6b50d88a20b204259cd582fd0eb39f5f |
| 128 | 592 | 519,607 | 944213d3562b02109bbe36c900d08b00ead189a4a5e73740ba05dc6c820525c0 |
| 129 | 600 | 532,414 | 273f40c9de66dd82f6f48a2de483e038f25e0f435efad7c9d2da288ac9cfb349 |
| 130 | 609 | 591,202 | 370c179a124ad8c0433aaabf2dd5be7196d9feeff0acc30d5d599494b2d1154b |
| 131 | 619 | 696,586 | 59c480da1493b4b66920c946766b1ea21720018af8a2b26d9318e2ea80a7bd3d |
| 132 | 629 | 988,088 | 23de64ea54a91b4657e0efd7f04a7a795a940d1dc7fea64ddde699ce0243fc1e |
| 133 | 639 | 1,082,565 | 74fdbf59e5f82fd57aaf14e18e87d23e53fb4b6647758ae70f1d8b75f701b28c |
| 134 | 649 | 1,187,882 | a579866f2a0878c354b2fadd0675646c7d44f78573f5097e08b14ffae8dd1f1f |
| 135 | 659 | 1,365,852 | 84648b2bf38f7b0901bcd79b36792c9d8e49d0e912e3a5396e65ba7fc46e3e34 |
| 136 | 669 | 1,950,149 | c03ccf4562d503de060cdbdb552015755c029603d48046ea5c37b2ec32e85090 |
| 137 | 678 | 2,206,180 | dea4cda1578fce3a73421230697c6f0e19261bdf384b9177d2912fdcdd6fdb68 |
| 138 | 687 | 2,524,270 | 727a89fa8fc1b3f5712136244ab6419636390a415635738fcf24a1a7d6d7e4ff |
| 139 | 697 | 2,874,944 | 3f0c6b0a139720bc4b8a017526a75ac736cdb949179d46299287efbd097f7ae6 |
| 140 | 707 | 3,393,429 | 3f9598ce056cd38880ad60414623496864bf311aa8f6e02ac6b528eb15539e4a |
| 141 | 717 | 3,803,821 | f2ad73518c1cd3fe21a8b3c8af151700a03ac5dbafb48d6730893c35bda22dde |
| 142 | 728 | 4,346,515 | 061d384f4fc657353f0c22bddb873c9959f89d13893d88c0340ac8019f88bd53 |
| 143 | 739 | 5,219,487 | f8cae22757b4c513e3ee27701f153ff7696814afc537939e309a1922e6fe87ac |
| 144 | 750 | 6,753,110 | a7298fedaa80b5120681c58cb9ba7b6a9b88a7b10af5f7d99e049ab0b3d82231 |

Totals: 21,364 eligible rows across the 37 instances; 42,985,048 search-tree nodes; 94,611,813 bytes of compressed refutation trees. The original 108–130 trees were checked by the Python IRX1 verifier. Each of the 14 new 131–144 trees was independently replayed by the bitset verifier below; all branch choices, complete candidate lists, leaf status, tree length and node count were checked. The bounds-safe C++ generator was also rebuilt with AddressSanitizer and UndefinedBehaviorSanitizer and run at n=108 and n=130 without findings; the resulting deterministic tree hashes are unchanged. This finite computation does not change the original-problem solution count and does not settle the asymptotic critical-density interval or produce a positive finite witness.

## Next mathematical opportunity

The exact-cover obstruction is now known at every length 108 through 144, while the fractional LP relaxation is feasible with objective greater than one at every tested length (so a simple point/modulus signed dual of the A145 type does not explain these finite failures). The next unexamined length is 145. A useful next step is to find the first positive finite 4..9 cover beyond this window or isolate a structural invariant behind the integral obstruction. The A22 diffuse-anchor theorem remains asymptotic and does not supply a practical finite threshold.
