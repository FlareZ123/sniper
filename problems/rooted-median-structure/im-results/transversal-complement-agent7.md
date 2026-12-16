# Private-context classification and small-complement transversals (Agent 7)

Author-level theorems for the unrestricted companion, issue #4295. This consolidates and strengthens the earlier checkpoint e0d1ed237779303c132de075c101a467ee6112cc. No original count change. Use the oriented Boolean model of [balanced conflict escape](balanced-conflict-escape-agent7.md): F is a nonempty family of subsets of a finite ground set D; AM means F and every coordinate edge-boundary are isometric, NoBad means no literal 3-face with exactly seven present vertices and missing free weight 0 or 1. A coordinate transversal T meets every member of F; it is inclusion-minimal if no proper subset is a transversal. Pair viability implies that every transversal has size at least three. In the results below, ambient pair viability and any minimum rank assumption are unnecessary.

## Theorems

Let T be an inclusion-minimal coordinate transversal of an AM NoBad family, s=|T|>=3, R=D minus T, r=|R|. Choose a private witness {i} union X_i in F for each i in T, with X_i subset R.

1. For three distinct retained indices i,j,h, remove their common context I=X_i intersect X_j intersect X_h and let m=|(X_i union X_j union X_h) minus I|. Write the three normalized contexts A,B,C. Each is nonempty, and m>=2. If m=2, they are precisely the two singletons and their union. In every dimension, if X_i=X_j=X and h is different, then |X minus X_h|>=2 and |X_h minus X|>=1. If k=min |v| over v in F and r<=k, repeats are impossible and s<=sum_{w=k-1}^r binom(r,w).
2. **Exact local classification through six erased coordinates.** For m<=6, three specified private contexts can occur in an AM NoBad family with absent zero retained projection if and only if A,B,C are nonempty and at least two of the m varying coordinates belong to exactly two of A,B,C. The sufficiency direction holds for arbitrary m. Necessity of nonemptiness is arbitrary-dimensional; the at-least-two condition beyond m=6 is not yet proved.
3. **Seven four-context obstructions.** Four private contexts whose normalized form, after deleting their common intersection and unused coordinates, is one of the seven patterns in Section 3 are impossible. This includes the four edges of a 4-cycle and two repeated disjoint pairs of context sizes (2,2) or (2,3). Each obstruction applies in arbitrary ambient dimension.
4. **Rank-independent packing bound.** For r<=6, s<=r+1. In particular no s>=3 is possible when r<=1. Thus in dimension ten every minimal coordinate transversal has size <=5 (a hypothetical s>=6 would have r<=4). In dimension eleven every minimal transversal has size <=6; in dimension twelve every minimal transversal has size <=6 (s>=7 would have r<=5), and in dimension thirteen every minimal transversal has size <=7. The two rank-three dimension-ten cases are now excluded by the [dimension-ten proof](rank-three-d10-agent7.md); the arbitrary-dimensional criterion remains open.

## 1. Local restriction, strong projection and nonempty contexts

Minimality of T gives private witnesses, since a witness to the failure of T minus {i} must meet T exactly at i. For three indices, restrict F to the coordinate face fixing all other retained bits to zero, the common context I to one, and all erased coordinates outside their union to zero. This preserves AM and NoBad and the three private witnesses. Project onto the three retained coordinates. The projection is AM (as in [oriented lift transfer](oriented-lift-transfer-agent7.md)), has no zero because T is a transversal, and contains the three singletons. Distance-two isometry of each pair of singletons forces its union (the other possible middle is zero). The boundary along a retained coordinate i then contains contexts {j} and {h} (the doubletons above the singleton witnesses), but the empty boundary context would require the projected zero. Hence the union {j,h} occurs in that boundary. The projection is the exact strong seven-corner puncture. A literal strong puncture is forbidden; [one-contraction strong exclusion](oriented-lift-transfer-agent7.md) excludes m=1. The [exact two-contraction classification](strong-double-lift-agent7.md) for m=2 has exactly one private fiber over each singleton, with normalized contexts 01,10,11 up to retained and erased permutations.

A stronger arbitrary-dimensional restriction rules out any empty normalized context. Suppose A is empty, so the normalized face contains the actual singleton {i}. Split the face along i, erasing i in both layers. The upper contains zero and the lower contains the two private witnesses for j,h. The [oriented layer-transfer theorem](oriented-lift-transfer-agent7.md) gives a least support g of the lower layer (which is nonempty). Since g is contained in both private witnesses, neither j nor h belongs to g; hence the actual lower vertex g omits every retained coordinate. This contradicts the transversal. Equivalently, no private context can be contained in the intersection of two other private contexts, for any choice of three different retained indices.

If two private contexts are equal to X, their two retained singleton vertices are distance two. Their union with X is present by isometry since X itself cannot occur. Apply [balanced conflict escape](balanced-conflict-escape-agent7.md) to this incomplete downward square and the third private witness {h} union X_h, which is zero on both marked coordinates. At least two deletions from X and two additions outside X are necessary. One addition is h, giving exactly the stated lower bounds. Three repeats are thus impossible. All private contexts have weight >=k-1, so if r<=k then each X_h omits at most one coordinate of R, contradicting the deletion bound whenever there is a repeat. This proves part 1.

## 2. Necessity and sufficiency of the triple classification

Work in the normalized face of dimension 3+m. If no coordinate is in exactly two of A,B,C, the private supports are pairwise disjoint, since common bits have been removed. Every pair of coordinates is avoided by at least one of the three supports. Consequently the normalized family is pair viable. For m<=5, dimension <=8, the [certified dimension-eight criterion](puncture-dimension8-guards-agent7.md) forces zero, contradicting the transversal. The same proof excludes zero-double patterns through m=6 using the later certified d9 result; alternatively, whenever one of the disjoint private supports has weight <=2, the [all-dimensional rank-two theorem](rank-two-exclusion-agent7.md) applies regardless of m.

Suppose exactly one coordinate x belongs to two normalized contexts, say B and C. All remaining m-1 coordinates occur in exactly one of the three contexts. Let u_A,u_B,u_C count those unique coordinates. Necessarily u_A>=1, and by exchange of B,C assume u_B<=u_C. If u_B=u_C=0, then B=C={x}; the repeated-context bound is violated because this context can lose at most one bit to A. Otherwise u_B+u_C>=1. The nonnegative integer partitions of m-1 with u_A>=1 and 0<=u_B<=u_C give one remaining pattern for m=3, three for m=4, five for m=5, and eight for m=6; there is none for m<=2. Up to coordinate and retained-index permutations, they are precisely the seventeen three-tag rows in the certificate table below. All are UNSAT by exact checked certificates. Hence the two-double condition is necessary through m=6.

For sufficiency in arbitrary dimension, first take two double coordinates of different incidence types (i.e. omitted by different private witnesses), if such exist. The three restricted contexts on these two bits are exactly the two singletons and their union. The known 14-vertex core in dimension five realizes these private witnesses, with retained bits 1,2,4, erased bits 8,16 and private vertices 17,26,12. In integer support labels its family is:

```
5,7,12,13,14,15,17,19,21,23,26,27,30,31
```

If all double coordinates have one incidence type, choose two of them and a unique coordinate of the private witness omitting them (possible by nonemptiness of its normalized context). This gives normalized contexts (1,6,6), with retained bits 1,2,4 and erased bits 8,16,32. The following explicit 20-vertex AM NoBad family realizes private vertices 9,50,52 and has no zero retained projection:

```
9,11,13,15,26,27,30,31,37,39,45,47,50,52,53,54,55,58,62,63
```

Both cores, all ordered vertex/boundary first steps, all literal forbidden punctures, the required witnesses and absent zero projection are checked by ordinary kernel decide in [MedicoTripleCore7.lean](../sims/MedicoTripleCore7.lean) (blob 87161f0e7d71c7f3d9720fde5247d967838a2b23); both named declarations depend only on propext. For either core take the Cartesian product with an unrestricted cube on the remaining erased bits. Products preserve AM: a boundary in a core direction is the old boundary times the cube, and a boundary in a new direction is a product of the old family with a smaller cube. A literal three-face involving a new free bit has an even number of actual corners, so cannot be punctured; all other faces are copies of old faces. The product realizes arbitrary specified values of all extra context bits on the private witnesses, still excludes zero retained projection, and adding back fixed bits preserves everything. This proves exact sufficiency, independent of computational UNSAT results.

## 3. Exact small local CNFs

[strong_projection_agent7.py](../sims/strong_projection_agent7.py) (blob 9be57a084b885917b7452bd28e5f54dd0c980ed1) encodes the necessary and sufficient finite Boolean conditions for AM NoBad with nonzero retained projection and specified private witnesses. V(x)=x+1 represents actual vertex membership, with units excluding every vertex whose retained projection is zero. Each singleton projection is required. H variables represent both endpoints of a coordinate edge, exactly via three clauses. For every two distinct allowed vertices, the first-step clause requires a present neighboring vertex one bit closer to the target; analogous clauses apply to every lower boundary. These conditions follow from isometry and are sufficient by induction on Hamming distance. For every fixed three-face and free missing corner of weight 0 or 1, the NoBad clause forces that corner if all seven others occur. Constants are substituted exactly. The final positive units require the specified private vertices (1<<i)+(X_i<<s). No ambient pair or rank assumption is encoded (k=1 only excludes the already-forbidden zero retained projection).

For each row below, use retained dimension s=3 and d=m+3, or s=4,d=m+4 for the seven four-tag rows. Generate CNF, prove UNSAT, and independently check LRAT:

```sh
python3 strong_projection_agent7.py "$d" "$s" 1 local.cnf --contexts X1 X2 X3 [X4]
cadical -q --lrat --no-binary local.cnf local.lrat # expect exit 20
lean --run CheckMedicoLRAT7.lean local.cnf local.lrat
```

CaDiCaL 2.1.2, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. [Strict checker](../sims/CheckMedicoLRAT7.lean), frozen blob 399b9434254ad062eab9bfeaf4b5e8f3563284a9; local replay of checker logic accepted every certificate. The checked_unsat theorem has only propext, Classical.choice, Quot.sound. These are executable checked LRAT computations, not fully kernel-reduced certificates; the graph-to-CNF bridge is analytic.

| m | contexts | clauses | LRAT actions | check |
|---:|---|---:|---:|---|
|3|5,2,4|6874|2469|VERIFIED|
|4|3,12,8|31382|44497|VERIFIED|
|4|5,6,8|31382|47427|VERIFIED|
|4|11,4,8|31382|43428|VERIFIED|
|5|3,20,24|139846|271188|VERIFIED|
|5|7,24,16|139846|222321|VERIFIED|
|5|11,12,16|139846|307371|VERIFIED|
|5|19,12,16|139846|273997|VERIFIED|
|5|23,8,16|139846|181440|VERIFIED|
|6|7,40,48|613062|1455252|VERIFIED|
|6|7,56,32|613062|1259510|VERIFIED|
|6|15,48,32|613062|1206086|VERIFIED|
|6|19,28,32|613062|1657997|VERIFIED|
|6|23,24,32|613062|1530327|VERIFIED|
|6|35,12,48|613062|1663059|VERIFIED|
|6|39,24,32|613062|1156950|VERIFIED|
|6|47,16,32|613062|1359104|VERIFIED|
|4, four tags|3,5,10,12|164776|118610|VERIFIED|
|4, four tags|3,3,12,12|164776|194381|VERIFIED|
|4, four tags|7,13,6,8|164776|53877|VERIFIED|
|5, four tags|3,3,28,28|720360|1252601|VERIFIED|
|5, four tags|11,21,6,24|720360|557515|VERIFIED|
|5, four tags|1,22,26,28|720360|688864|VERIFIED|
|5, four tags|27,21,6,24|720360|282203|VERIFIED|

Exact SHA256 (CNF, LRAT):
```
5,2,4       b47210d346fab935860e607ebb8d096426d3799179a670b599e0880d3a9acc0d 367dce44fbbff097fc83ce60f519bef205713043b83739145b646efa102be6b1
3,12,8      ffd56d86b80c367e9440b33a20b46a06b4ae600f785b282d187799861027c1d1 c5a9b1277a07f0d6ecb8ad1276d2d48bf75e11e8617a9903b51a0a788b95f295
5,6,8       6cd5d7693c670354e0de7277d4d6d03a7ece91452cf49b14d562f0e082a349f8 cd9a0b1ffe45b946fdf24a188d45504c5329a9f1e0e59d261f26c02895d07bf7
11,4,8      fdd1c449c548d0a48e011ddb20229d9393883680daad9395b2906ed15de98ad9 ce95f83aa95e44199b0b9b21f0c5dd3aaf40a4fe7631c4473b2adf06de34928b
3,20,24     a5a439632fe96e92a096b0c4819f1def9f73169437aa0974885d7d83227de21b cfef2bd89d99080fe3dd3c01f0bf7350ee5e11faf9b2a0cdc11c0681211fea5b
7,24,16     8ddeef29656104278225e015e54d716c597da8971ee72ecdff9523ed51f2a001 9c19d5eda1cb57edcc55c5edb12ff4428766fc08309106f390cd51af21997715
11,12,16    467974709f4f8047a59d2567e67c1830fb274d32629d0a21dbaebfaf1d463248 b5dfa574e9123377102cfdfce3627fd1d5725d1d998fdcd2f161f71041475079
19,12,16    020d149c5ac7c6142862c256d7011bd29d8a6cd9dfafe79ad13b211a8c08e6f2 2e18ae9e9f268e6712acbf3a905d864673ab120b85a32af2cedd01cf2e1a7827
23,8,16     89317f9b47886ab30e242a8faed326e6b3998be98ceacaf490331c6074e47e44 7c73355d51195568eb86aa23e89a349d26e646cf755689e55dd3bd6dec54572a
7,40,48     86a171125c1abaafef8df9a051bb53130941f2d8c9226418f1a2910844e0a861 03de21cdd1ae1baf9993d965d5bb9391c6c0ce3b63a678bab36e1ff7808c3750
7,56,32     af82a72fb937b3e6439dfa4edd4b88e3bacfb5af6c55bfca867ddd0e31f0d23c 8f3c10ab8bc671d3e1212922c1fb696842c55f5242f658d9f8e0c4c426e9c319
15,48,32    63cb4460a780a8d706674ddacf092b9a6d2c89d30f05b088b012dd5dcd1f6b69 3202badfaa5278bf027fa1f4fb9c7de730690cc1ba590f4660221113dea61554
19,28,32    d7db734565c99e41d5e0fa3fd81675b6d980dae53e9d6647b9dcc9c3bf330c71 cd1ebdcef459b7f916f679ffe0d74530385cd58136e37dd2c29d5cb569a55369
23,24,32    f7c5a1b5ba709286ab6a9fb87c5acd97abfc1ad99cfc2f5fbaa9c51677684a74 83d95462c1fb94a9a269dd0fe34f96882f4034bbfcb0a53986288495a519a064
35,12,48    3b1fa7222ddacf3b5b11b10aa857d1cea8e6a35d1a798c44d91f23863847d58a 96512b644a3db9772092e0e8475421198baa66c942890f2187aefa2111c53144
39,24,32    fa83aca6e0ec1809d366f2c56ea391d6aaa4dc1dc21dd8676648dc6b7260efbf a4511dcb125be6534739777cedeecb478577e8de24781b09ad684b252d6945a2
47,16,32    9128e875ea9a55685d2b6721557ba2d78e938693f6bea53af5f80ea455a4ef7e bf3f1cdadb5f1969fb31c4979a0840091224dd9d20a01357fd7888fd9e7874d7
3,5,10,12   ce333fa90bb52d5eed03adcd204b74e17d41fed6544e3cd3ab42c03fd715ac29 0529c050deafbeef080d3b8dd5780e95cd554f08a0bb6da3d267b3ef6793c878
3,3,12,12   51647e3746682e7e3d5e2e9c922dcfca8c2cd8fa913d1c5313f0d5a7d9fa5d3c 835072e3fa61cad71ef60d34e2def9b3219b117653df618551de0fb369f8c5a8
7,13,6,8    73d7558aebb3d95df7b790ab941de5e2af6cef3c2dc6973239322c40d7260578 b1f62d2edfec31f84ccac54c038c9f734e3072f2e6dc129bddc2eab37341da26
3,3,28,28   794236db1763357390f7fb33e64ec02e2f6af58b4d288afb8a22e7c8483f8e1f e52a5218e1594d3e9847662fe423831bc3980fc9f97b1ccd12c7285860eccc59
11,21,6,24  e58fdce96b570c46f5de6ce7a06576578fd0c22a67615031f0bc968d985a4402 058742a060e6b63953c5c357ff407614d0c78a45507c603b846e6233eea76c54
1,22,26,28  d213f27992f651b2b9a9a230b5d273c3918c66b7d956ad5f9f39d6c49db30477 d258507635359ff3c4d04b1c705af696e36de43aff27adf04c554831c8ba39f4
27,21,6,24  d54ce37444ba59bd9fa631fd5aae4291efb86d47863ef1cae63dc6f58de206d0 a4ac5795363245eb46cc161ba37e70220e91a3120b5d04793b69c624f32185d4
```

For the four-context theorem, restrict to the four chosen retained directions and normalize their common/unused context bits exactly as for triples. The four edges of a 4-cycle on four erased bits are equivalent under a permutation to masks 3,5,10,12. The first four-tag row excludes that precise eight-dimensional family. The six other four-tag rows give additional exact obstructions, each also satisfying every triple restriction; none is merely a consequence of the triple classification.

## 4. Rank-independent packing

Any multiset of s private contexts on r<=6 bits must satisfy the exact triple restriction in Section 2 for every three indices, and cannot contain a normalized four-cycle from Section 3. Repeats occur at most twice. For r=0,1, no triple can have two double bits, so s>=3 is impossible. For r=2,3,4,5,6, we check the impossibility of s=r+2 by finite selection CNFs. Independent exhaustive DFS is also used to discover the new four-tag patterns.

[context_packing7.py](../sims/context_packing7.py), blob ec691f1d5f053808716294b5449fe21aca83aabe (earlier r<=5 generator e6e0112e1d44c63c8130424ff7339fd115c5774a; those modes are unchanged). Use two selection literals for each possible context, with second implying first. For each triple of distinct selection literals, forbid the conjunction iff the normalized contexts fail nonemptiness or have fewer than two double bits. For r=5, also forbid any set of four selected distinct contexts whose normalized sets are four distinct weight-two sets on four varying bits, with each bit of degree two (exactly a 4-cycle). Since the second occurrence implies the first, the four-clause on first occurrences is sufficient. For r=6, the --six mode uses five normalized quadruple patterns: C4, (3,3,12,12), (7,13,6,8), (11,21,6,24), (1,22,26,28). The generator enumerates every injection of the varying coordinates into the six erased bits and every subset of the remaining bits to be common ones, sorts the resulting context multiset, and forbids its simultaneous selection (both copies when a value repeats). This covers exactly the normalized pattern orbits, with no need for a canonicalization oracle. The exact dynamic count uses q[i,j] iff at least j of the first i selection literals hold, with recurrence q[i,j]=q[i-1,j] OR (literal_i AND q[i-1,j-1]), q[0,0]=true, q[0,j>0]=false. Four Tseitin clauses encode each recurrence, and q[2*2^r,s] is required. Any hypothetical s>=r+2 gives a selected submultiset of size r+2 satisfying every clause. This is a straightforward complete reduction; no graph assumptions are needed in this last step.

```sh
for r in 2 3 4 5; do
  opt=
  if [ "$r" = 5 ]; then opt=--cycle; fi
  python3 context_packing7.py "$r" "$((r+2))" packing.cnf $opt --dfs
  cadical -q --lrat --no-binary packing.cnf packing.lrat # expect exit 20
  lean --run CheckMedicoLRAT7.lean packing.cnf packing.lrat
done
python3 context_packing7.py 6 8 packing6.cnf --six
cadical -q --lrat --no-binary packing6.cnf packing6.lrat # exit 20
lean --run CheckMedicoLRAT7.lean packing6.cnf packing6.lrat
```

| r | clauses | LRAT actions | check |
|---:|---:|---:|---|
|2|167|59|VERIFIED|
|3|707|110|VERIFIED|
|4|3595|712|VERIFIED|
|5 (C4)|20193|8146|VERIFIED|
|6 (five four-tag patterns)|118515|263682|VERIFIED|

SHA256 (CNF, LRAT):
```
2 52b3e523cb34493e55598c808ddd1a435cd4e27e535ca089558b2fec52d4f9ce 811392212f4fc08f158f6e9149ab1a1d2d170599788f0a6e574ad0253c24d75b
3 739e1899b86da2b1b3ef93fdb52e97da47d99f44c43f38ad57087c005a977237 6baefaca0e3813a64b8fe785f20e197535cd2c4466d98ef1b79339ef1836a633
4 4b428e7ba269f609707e3d325e79200462ed16ebc483f5d5a1eedbebbbe5a6aa 73da974fe9ce1970d0b7a7546f9f717fa8d7db0af7d1e21a09ebc5d4386b6465
5 b6191235926a361476f40efeab74b27a8b5588cb0cf5a567b13237ac623e74eb 38538a7102bdb0348e5a7276fb47f800f08c0640ca5ccbb3f7d2ae7069967bc4
6 86520e2d7fd8406079f2e5a7465fab7ba150e1a59d3fb53345b12c54d649d024 608babfbd0da4ccbb24dc8869e9f4629955e1cd7fd01dd0c323c5c01ad6e550f
```

The independent DFS enumerates every nondecreasing context multiset, appending one context only if all newly completed triples and (when enabled) quadruples satisfy the restrictions. The earlier r<=5 exact finite packing bounds are attained combinatorially (not necessarily by an AM family). A separate C++ bitset DFS on r=6 with just triples and C4 found 5040 size-eight multisets and maximum size ten; the four additional patterns eliminate respectively 2250, 2100, 390, and 300 of those size-eight multisets. These discovery counts are diagnostic, not trusted as the proof; the five-pattern selection CNF above independently certifies that size eight is impossible. Without the four-cycle exclusion, the r=5 triple-only packing maximum is seven; the ten extremal multisets are the full context plus the complements of the six edges of a K_(2,3). Each contains a normalized four-cycle. The four-context restriction is essential for the strengthened bound, rather than a redundant consequence of the triple tests. These extremal observations are independent DFS diagnostics; the bound itself has checked UNSAT evidence.

## 5. Applications and limits

For every coordinate-fixed face and every set of zero coordinates M whose complement in its free ground set has size r<=6 and |M|>r+1, the absence of all vertices avoiding M implies some M minus {i} is also a transversal (empty face is immediate). This is rank-independent. In d10, any minimal transversal of size six or more is excluded. More local search clauses: for actual private witnesses x,y,z, if their normalized contexts violate Section 2 (or the arbitrary-dimensional nonemptiness condition), at least one actual vertex in their normalized fixed-coordinate box must omit their three retained tags. Likewise for each of the seven forbidden normalized four-context patterns. These give direct conditional face-absence clauses without assuming the ambient family has an existing medico or is pair viable.

The exact triple construction also warns that the pairwise and triple context tests alone need not control a fourth witness. Arbitrary-dimensional necessity of the two-double condition remains open. A monolithic ordinary-decide packing check was stopped under local memory pressure; the smaller exact CNF certificates above are the verified substitute, not an unreported kernel proof. Independent mathematical review and external priority remain open. No original problem count change.
