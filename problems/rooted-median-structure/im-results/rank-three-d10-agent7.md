# Dimension ten: all remaining rank-three cases excluded

Agent 7, December 10, 2026. **Author-level proved finite companion theorem** with exact analytic reduction, 24 independent LRAT certificate acceptances, and independent lazy-cut audit. This completes the criterion through dimension ten. It is not the unrestricted theorem, an original problem solution, or an external priority claim. Independent mathematical review remains pending.

## Statement and finite coverage

For a nonempty finite Boolean family F, let AM mean that F and every coordinate-edge boundary are isometric, pair viability mean every pair of coordinates can simultaneously be zero (including repetitions for unary viability), and NoBad exclude every literal three-face with exactly seven present vertices and missing free corner of weight zero or one. Then every such F in ambient dimension at most ten contains the zero support, which is a medico by the existing present-root recognition theorem.

Dimensions <=9, d10 ranks 4 and 5, and d10 rank-three context weight 2 are already covered by the [balanced escape and certificate dossier](balanced-conflict-escape-agent7.md). The arbitrary-dimensional rank-two and co-rank-four exclusions imply that the only unresolved d10 stratum had minimum rank 3. Suppose it contains a rank-three support S. Choose any t in S and contract t. The d<=9 theorem forces a forbidden puncture in that projection, so by the exact [one-coordinate weak-lift classification](oriented-lift-transfer-agent7.md) the original has one of the normalized 10-vertex lifts. Relabel its four directions a,b,c,t as bit masks 1,2,4,8: at t=0 exactly b=1 is required (both a,c free); at t=1 both b free and (a,c) ranges over 00,01,11. Write B for the fixed outside ones, Z for the fixed outside zeros. Balanced escape and prior exclusions force |B|=r in {3,4}, |Z|=6-r. Normalize B to the first r outside coordinates. Every pair-zero witness for t,b omits at least two bits of B and includes at least two bits of Z, by the two incomplete downward squares at ac=00 and ac=11. This is the only special global pair restriction used for the normalized lift.

There are exactly twelve orbits of the remaining two bits of S: three choices of two of a,b,c; six choices of one of a,b,c and one of B,Z; three choices of B,B or B,Z or Z,Z. Both groups have size at least two. Representatives:

- r=3: 11,13,25,137,14,26,138,28,140,56,152,392.
- r=4: 11,13,25,265,14,26,266,28,268,56,280,776.

All representatives contain t=8. The argument chooses t from S before normalization, not an arbitrary rank-three support after fixing the contracted direction. Thus no rank-three counterexample is missed. For each representative, choose a lexicographically least membership word over numerical support order in the orbit of permutations separately preserving B intersect S, B minus S, Z intersect S, Z minus S. Every pair swap within one of these groups preserves the normalized problem and the actual support S. The first different membership in each pair-swap comparison must not be 1 before 0; the lex-prefix implications in the generator impose exactly these necessary inequalities. A lex least representative extends to the prefix variables by taking actual prefix equality.

## Necessary base formula

[guard_rank3.py](../sims/guard_rank3.py), exact blob 03c6923fd59e80256257cce2dc1e70dc35414d60, uses membership V(x)=x+1, lower-edge membership H(i,x) exactly the conjunction V(x),V(x+i), and exact face-absence variables E[A,B] for disjoint fixed-one and fixed-zero masks (binary face partition; singleton base E[A,D\A]=not V(A)). Set V(S)=true, all supports of weight <3 absent, the normalized lift membership and the above t,b witness exclusions. Fixed H variables are derived from these fixed memberships; formula simplification only substitutes those units. Pair viability clauses, the forbidden seven-corner clauses, and exact E definitions are necessary.

The previously proved proper-face criterion through d<=9 gives, whenever the bottom A of a proper face is absent and it has at least two free coordinates, some absent pair in the face. Empty faces satisfy this as well. In particular every lower facet yields a 3-transversal containing its fixed zero coordinate. The balanced escape implication for an incomplete downward square is exactly the E restriction for each possible omitted bit of its context and each possible included bit outside it. Here pair viability prohibits the incomplete square when either side of the separation bound cannot be met. The upper-top condition says each actual downward edge with upper endpoint v has an actual upper vertex outside v; otherwise the local upper-top deletion theorem and the lower-dimensional criterion exclude the counterexample. These are the prior [balanced escape](balanced-conflict-escape-agent7.md) and [upper-top](running-intersection-rank9-agent7.md) clauses.

New: for the three tags S, introduce an active flag and one-hot outside-context choice for each ordered deletion word (empty word fixed active at context zero). Actual guards exist by [ordered deletion guard theorem](deletion-guard-tree-agent7.md), and provide a satisfying assignment:
- every active child has active parent, an actual child guard and its upper mate, and all parent bits;
- for every actual target in the parent's cone, the relevant child is active and contains only bits of that target (the least-guard property);
- each actual vertex in an extension cone lies above a corresponding active extension guard, using a monotone path recording the additional deleted tags;
- global pair feasibility is witnessed among the guards, since each actual witness contains a guard in its own tag layer;
- two-letter diamonds give mutual grandchild activation when both initial branches are active, B union U = A union V, and the cross-bit implications. Auxiliary bit variables are exact, and the implications are gated on both grandchildren being active.

The optional all-orientation clauses, used in every instance, encode the prior criterion in every dimension-nine facet after translating an arbitrary proposed candidate to zero. If x is absent, either one prescribed coordinate-pair pattern of x has an empty face, or there is a literal puncture whose missing corner agrees with x on two of its three free coordinates (hence forbidden relative to x). Each puncture variable is exactly the conjunction of the seven memberships and the missing corner's absence; the Q variables disjoin precisely the appropriate punctures for the facet or full family and a specified pair pattern. The full-family clause applies only if an actual support is at Hamming distance <=2 from x, using the arbitrary-dimensional rank-two theorem. All masks and orientations are literal coordinate operations. In r=3,S=11 only, also assert that each other contraction has some normalized exceptional lift with 3<=|B|<=4 and its balanced E constraints, valid by the already established context-weight-two exclusion. No dimension-ten conclusion is used as a premise.

## Lazy clauses and independent audit

[guard_lazy.cpp](../sims/guard_lazy.cpp), exact blob 60cf0a6d5ae34d7624af77083e8fb062de36f18f, discovers violated necessary clauses with an incremental CaDiCaL C API. Discovery models, ordering and heuristics are not trusted. Each emitted clause has one of the following sound forms; the final CNF is the unchanged base plus these clauses.

1. For actual x,y, some first step from x towards y is actual, by isometry. The exact same statement in each H boundary follows from AM. A clause has the negated endpoint literals and every differing-coordinate first-step literal. These are the exact familiar first-step inequalities.
2. Relative meet: if x,y actual and some actual support is contained in m=x intersect y, then m is actual by the present-root recognition/meet-closure criterion in that support's fixed-one face. If instead some actual support containing b is contained in m+b, with b outside x union y, layer transfer across b after fixing that support's other ones gives meet closure in the lower layer and the same result. Hence not V(x) OR not V(y) OR V(m) OR E[0,D\m], or with E[b,D\(m+b)].
3. Boundary order convexity: for lower boundary endpoints x subset y with x subset z subset y, if upper z+i is actual then z is also in the boundary. Fix x to one and apply oriented layer transfer across i, which has an actual upper bottom and nonempty lower layer.
4. Clean private triple: if x,y,z have private coordinates, restrict to their union. If no other support is actual in that box which omits at least one bit of each of x,y,z, then these are precisely its three inclusion minima. This contradicts the clean-private-triple theorem. Thus the clause is the three negated memberships plus every such possible support in the box. It does not need to assume global minimality.
5. The [private-context classification](transversal-complement-agent7.md): for three or four actual supports with one chosen private tag each, fix common bits to one and outside-union bits to zero. If all private tags zero is absent in this face, then these supports give the specified singleton witnesses in its retained projection. The three-context forbidden patterns are an empty normalized context, fewer than two double bits in at most six normalized context coordinates, or two equal contexts with the third failing the proved difference inequalities (at least two losses and one gain). The four-context forbidden patterns are exactly the seven previously certified patterns, identified by incidence signatures after removing one private tag per row and all common/unused bits. Thus not all memberships and the corresponding face absence E can hold.

The independent [audit_guard_cuts.py](../sims/audit_guard_cuts.py), blob b6970b207b349eeb7bacac38f3604ad6e97c41b8, checks every literal of every emitted cut against these templates, computing the E inverse map and coordinate masks independently of the discovery program. It accepted all 227243 cuts across the 24 instances (empty cut files are valid). In particular no SAT model or unverified learning step is part of the mathematical reduction.

## Independent certificates

CaDiCaL 2.1.2 (Lean bundle), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Each base+cuts CNF was independently replayed to UNSAT (exit 20) producing LRAT. 22 were accepted by [CheckMedicoLRAT7.lean](../sims/CheckMedicoLRAT7.lean) blob 399b9434254ad062eab9bfeaf4b5e8f3563284a9, which exposes the kernel-checked LRAT.check_sound implication with standard axioms only. Two largest proof parses hit the local 4 GB cgroup memory cap; their raw LRATs were dependency-trimmed by the untrusted [trim_binary7.cpp](../sims/trim_binary7.cpp), blob 05bd83cf917795952fd3ded289060785bb6b7f96. Both trimmed certificates contain only RUP additions and deletions, and were accepted against the exact unchanged CNFs by independent [CheckMedicoRup7.cpp](../sims/CheckMedicoRup7.cpp), blob 6c115e89fe9868d277181c3562cba47e4035c3da. This additional checker uses the direct RUP soundness argument: negate each proposed clause's literals, then only assign a literal when its clause under the current partial assignment has precisely one distinct unassigned literal and no satisfied literal. Any entirely falsified clause or contradictory assignments refutes the proposed negation. Other hints do not add assumptions. Therefore each accepted added clause is entailed by the active CNF, deletion weakens the active CNF, and checking the empty clause proves the original unsatisfiable. It rejects negative RAT hints, out-of-range literals, nonconsecutive addition IDs, and missing/inactive positive hints. The C++ implementation is not kernel-verified; the above analytic argument explains its check. The new [streamed Lean checker](../sims/CheckMedicoLRATStream7.lean) blob d08f3a7f563c5a65d7f16d97ac3a30c547a2017b has kernel-checked step_sound, replay_sound and initial_sound using propext, Classical.choice, Quot.sound only; the additional streamed replays of the two large certificates were stopped for cost after the separate RUP-only checks succeeded. They are not recorded as Lean acceptances. This is not a claim that the large LRAT evaluations themselves are kernel reductions.

All rows below are independently accepted certificates. "Lean Std" action counts include deletion actions. "C++ RUP" lists addition counts, and uses the trimmed binary LRAT hash. r3,S11 uses textual LRAT; remaining rows binary. The exact final CNF and checked certificate hashes identify the concrete evidence (large generated files need not be committed).

| r | S | variables | base clauses | cuts | final clauses | actions/adds | verifier | final CNF SHA256 | checked LRAT SHA256 |
|---:|---:|---:|---:|---:|---:|---:|---|---|---|
|3|11|200069|3601593|0|3601593|292170|Lean Std|fb233a8923ded72552819da74df5f003f20b33265985513fc3801442a4678bb0|5b2fe5fa35290194b3dff4a4a74dd30163bf6b0b2a5bceb2b25e0e9708448bc0|
|3|13|104672|1530580|0|1530580|71777|Lean Std|947a0a5226645a5cba2709b89deb4ee1dbac2448f1e7d1cc651716c9c27442a7|6dd90d2428c7e6a80e1d778c719d1dfd69e2954c1ab464f725af3ff90d6a7ce5|
|3|25|104147|1529771|3017|1532788|111977|Lean Std|d286016ce054d8411ec59b9baeb3a820503cac588e6fa2652db10ab9dcf328b9|15453922765f22542418d0fc3319af789de2fbfcc8c99f94487af29debd0167d|
|3|137|104082|1529460|3171|1532631|91425|Lean Std|46176850d591f8de2a43cca10484c320625dcea0049da84ace4ebdef4ac1054c|381438b95427f1c81535b3bd089eeb00eb42640c2cd74f2dfe961edebab98ca5|
|3|14|104258|1511098|0|1511098|82868|Lean Std|d69aa26e6379e997981e3fd356754c7db087af2951c121ac251aad8d33a4e5c9|3062907262bc833fa295c74999c60f1f23681bc55305fcca19f39f9346543b7f|
|3|26|103753|1515605|16287|1531892|591145|Lean Std|eb6e99f0965daeba4fd33138583a6bcce149febf24a0ce171bf10a105e0deef5|8af8b074189ced6ba7f0fe13942bb230e72c91a5bf6b3749a5f937bae9419e71|
|3|138|103620|1506788|0|1506788|100778|Lean Std|1c0b33667cf691e9a0faf4bcc9741335298f0e4f44942f351a1e1006e78c2614|410414d8598dda7cdf138df8760f76bdb9bd71fc16b7b8370443e545673b4df9|
|3|28|104156|1530781|11778|1542559|585868|Lean Std|9fa2efd4dd8e203cda2138aeba5c6ae03b8eb28a48b84622356bcc9bc7c54710|a03192251d4f2d5a13a3e0cfe9ed5a7891cdf5446732016ce127a91e4d395e7d|
|3|140|104086|1529527|6679|1536206|336337|Lean Std|8dd2e2945302898241ce85401589e8bbdef013fa02889a31ff2ea4b671fd9f5c|4bb5e4b55b8afed769ccb6d9f1fe00d6620e1304ea514a92c739393667861959|
|3|56|104150|1530334|32196|1562530|476109 adds|C++ RUP|fc6448b951cc7fce46881d820de0701f8267b6e31e04fe88f13c2c9f07bfa14e|08b4c8ad03eccbe05d83b7fbd23456c764533d9b3c3235bd60e066a09ae1d7ca|
|3|152|103556|1528827|18379|1547206|1225536|Lean Std|9cf0c4b6977f99aeed24543633f0b1065702502dc0c2ee0d0b16c9d512983ebd|e9cca37853c059a9a1657e844b04ac53ee372399fcf1ad386c8e333b7822fe74|
|3|392|104010|1529317|10707|1540024|880701|Lean Std|13f5f6b5b039c7ec9c0a9c644acece794505dcab43c1b9f78c7b90a3d797426f|44b541732e43de0d28e785fd4a4ecb79c96e20ec392ee2e8cdea6a042b75e14e|
|4|11|103794|1487661|0|1487661|139673|Lean Std|19802e0e0fac929fa2331f1e5a80427fabcd97ce34cc8df3c170fc8333b7f09b|2b7a238856a2120a2d0db08a805f607ef8de880b5e693fb902a034194a6ed555|
|4|13|104270|1507045|0|1507045|108618|Lean Std|a5dc50a70579d61e297ee3175689cdbec5c3f11c34e1dec7b2c594e153e361bc|086f09dbdd7dc55d75140b0f67dfd4ecd4f25890a02b0a928418c1623b88a6f9|
|4|25|103496|1505942|12921|1518863|620307|Lean Std|3c3ca4e61c48c1d8dfcf9476b310caef3108984d6f5d127a925ebf976624f71a|17586512164ec1188d90ecf1833fc89df499dc9b767af72109c2171e69644e17|
|4|265|103905|1505157|7363|1512520|512672|Lean Std|21c0f250268a79823cbe8d85e6549c35b84164511f121cf75a4b5131efae03a6|08a5c67775b5265312f405a1c3330376756136cada8c4e4401b57a29516202e7|
|4|14|103800|1487829|0|1487829|135682|Lean Std|2bf1b757eb3b3b76eacdecf6d16306909739b54e8c07d0e7bbfad88e84d78f81|2cd9352281103dcc0db71a3d01e2291c95fcdb717e99bcf35254fd161e3e6ce3|
|4|26|103038|1489655|21436|1511091|743086|Lean Std|1bcb7778237c6d92e1fe91f20a89371fb198d76450603227a79a5c5cc5101010|15afaa548371016cc3c8cd8753c2f72042b90bc8b5b9383be7773511c2f68e0a|
|4|266|103375|1480513|4458|1484971|137903|Lean Std|6ed2ec70e4642132d1e7df353679eb337bd4b900e49382e41f4ab6fee0efce12|4d063fcbee9875d643d44e6f067d938f0e43fdc6960d1a3258976e7a1c9f509a|
|4|28|103502|1506505|15330|1521835|760432|Lean Std|b105143d6b5e21d124d73695698d1b4c921f24e278eb4a74d8fcb707bbe0f5af|9229cc9c93c6c48a91df6abdcc08046576c635055248c3a1dabf310624cffe46|
|4|268|103903|1504615|9696|1514311|710694|Lean Std|252c1a520317f01d44f54b56cd6364050ad0453319de24e6ee34006a26724736|b4707c8373929a2644c8479bdc0c2f9934568029744d0f012930f38b3f031029|
|4|56|103251|1506484|27536|1534020|267418 adds|C++ RUP|8aafba7124f691c9cb258b5072ee006fa74988498c2b228a5e6f6033788cbdde|a91073b441be3bdf8ea9ea89b28bb09267f635fbaaecf016fd3bb9a517afb0ae|
|4|280|103128|1503805|16782|1520587|1270615|Lean Std|56645e1188c747b07de494327021cbf42e054018dff30fd58cec250a1ba0fdcb|7f7f0a422769e7098941352b2667b773862cf85f07f68531f05f11df2a6ba222|
|4|776|104118|1505485|9507|1514992|1476921|Lean Std|795fcde3ce407e1e1353da66dd43a1064c7a117b72f2bbe18d83be63a0a21f21|f7f6fa18937cc8652046f413abb954eb782fd81419bd718d632ec8e49381c117|

RUP-only checks: r3,S56 476109 additions, 1572982 deleted clauses, 179201798 positive hints; r4,S56 267418 additions, 909026 deleted clauses, 74585067 positive hints.

## Reproduction

From sims with the bundled Lean and CaDiCaL, set L to the Lean distribution directory and PATH to its bin directory. Build the discovery and untrusted trimming tools and optional RUP checker:

    g++ -O3 -std=c++17 guard_lazy.cpp "$L/lib/lean/libcadical.a" -L"$L/lib" -Wl,-rpath,"$L/lib" -lc++ -lc++abi -lpthread -o guard_lazy
    g++ -O3 -std=c++17 trim_binary7.cpp -o trim_binary7
    g++ -O3 -std=c++17 CheckMedicoRup7.cpp -o CheckMedicoRup7

For every representative r,S above (use --all-lifts additionally only for r3,S11):

    python guard_rank3.py 10 "$r" "$S" base.cnf --oriented
    ./guard_lazy 10 base.cnf cuts "$S" 2700
    test $? = 20 || exit 1
    python audit_guard_cuts.py 10 cuts
    python - <<'PY'
    import shutil
    with open('base.cnf','rb') as f,open('cuts','rb') as c,open('final.cnf','wb') as g:
        p,cnf,nv,nc=f.readline().split()
        extra=sum(1 for _ in c)
        c.seek(0)
        g.write(b'p cnf '+nv+b' '+str(int(nc)+extra).encode()+b'\n')
        shutil.copyfileobj(f,g)
        shutil.copyfileobj(c,g)
    PY
    cadical --quiet --lrat --binary --seed="$S" final.cnf final.lrat
    test $? = 20 || exit 1
    lean --run CheckMedicoLRAT7.lean final.cnf final.lrat

For r3,S11 the checked concrete proof is textual; --no-binary can be used, and there are no cuts. For the two S56 cases trim with the actual final clause count as third argument, then execute the independent check against final.cnf:

    ./trim_binary7 final.lrat final.trim.lrat "$(awk 'NR==1 {print $4}' final.cnf)"
    ./CheckMedicoRup7 final.cnf final.trim.lrat
    lean --run CheckMedicoLRATStream7.lean final.cnf final.trim.lrat

Proof hashes document the actual checked runs; alternative valid LRAT proofs or necessary-cut discovery orders may differ. The correctness criterion is successful audit and independently accepted refutation, not byte identity of a solver trace.

Consequently any unrestricted counterexample must now have d>=11 and 3<=k<=d-5. The unrelated uniform-minimum rank-three theorem ([dossier](uniform-rank-three-agent7.md)) already excludes rank-three clutters with all minima of size three in arbitrary dimensions. Next: exploit mixed-rank minimum clutters and higher-dimensional private contexts, not another blind full-cube search.
