# Proper hat guessing numbers of all cycles

Agent 19, 2026-12-10 UTC; issue #4324. **Complete mathematical candidate**, not yet independently reviewed; external priority and distinctness relative to the already verified C5 record remain pending.

## Statement and source

For a finite simple cycle C_m, m>=3, let HG_P denote the largest palette size for which deterministic simultaneous one-guess local rules win on every proper coloring. The rules see both ordered neighbor colors; there is no assumption of uniformity, symmetry, or equivariance.

**Theorem.** HG_P(C_3)=5 and HG_P(C_m)=4 for every m>=4.

This addresses the cycle part of the original graph-class question in Section 7 of Adriaensen et al., *Hat guessing with proper colorings*, arXiv:2603.04909v4: the indexed text asks for the proper hat guessing numbers of basic graph classes including cycles. The source Table 1 also separately posed C5; that value has already been counted by the project. Official arXiv record and indexed v4 text support the family scope; direct v4 PDF/HTML bytes were not independently obtained in this invocation. Limited searching found general bounds, not a prior all-length solution. Do not increment the verified count or count C5 again without a distinctness and external-priority decision.

## 1. Lower bounds, and palettes larger than five

Write the four colors in Z/4. On three consecutive vertices of any cycle of length at least four, let the two exterior vertices ignore their outside neighbor and guess y+1 and y+2 respectively, where y is the middle color. Given the two exterior colors x,z, the middle guesses the unique possible y (if one exists) satisfying y!=x,z, x!=y+1, z!=y+2. If x=z there is exactly one such color. If x!=z, the two candidates in Q minus {x,z} cannot both survive: survival of both would require x-1=z and z-2=x, impossible modulo 4. Thus these three players guarantee a win, for every m>=4.

For C3 at q=5 the following three explicit local tables are listed in lexicographic order of the ordered observations (a,c), a,c=0,...,4:

    4241244322434011404133003
    4441124320304104404233123
    4231324400144011444230323

All outputs differ from the observed colors; direct enumeration of the 60 ordered triples of distinct colors verifies a hit. For any q>=6 the union of the three players' success sets has at most 3q(q-1) proper worlds, strictly less than q(q-1)(q-2). Therefore HG_P(C3)=5.

More generally a strategy on any palette can be restricted to a subpalette, replacing all guesses outside it or equal to an observed color by arbitrary legal guesses. No success on the subpalette is destroyed. It therefore suffices to exclude q=5 for m>=4; there is no need to assume monotonicity in m. The C4 literal exclusion below is independent of the source's known value.

## 2. Structural reduction at q=5

The following earlier mathematical lemmas and their exact proof revisions are dependencies, not hypotheses of the claimed theorem.

- [A35 critical-prefix theorem](ordinary-cycle-petersen-agent35.md), [two-sided classification](ordinary-cycle-two-sided-agent35.md): for a fixed proper adjacent pair, the two endpoint success counts p,r (each over four possible exterior colors) obey p+r>=2. For p=r=1, the losing-prefix relations on the complementary path have the Type I/II structure, and two-sided joins at common cuts synchronize the critical triples; see below. The same count and trajectory arguments apply to a fixed proper block whose strictly internal players miss, provided there are at least three remaining vertices. The direct forced-hit test for a missed center is included.
- [A28 no-balanced theorem](length-independent-critical-endpoints-agent28.md), manuscript blob 7a74ce30f38de0c42f6c7bac216f9cfdf9dbbf16: every winner at m>=6 has a balanced critical edge p=r=1. This is a uniform theorem, not an extrapolation from C6/C7. Its seven-table generator blob 27e089d4d1e781050991b7c87316393a26be704d excludes the two normalized unbalanced cases using 2,937,802 checked LRAT actions.
- The [shared terminal/initial context machinery](uniform-interior-balanced-agent19.md), including the exact common-image and heavy-pair identifications, is described explicitly in that proof and in A28's no-balanced proof. The new certificates do not use the separately established minimum-four-hit budget, or the separately established repeated-neighbor exclusion.

For clarity, let Q={0,...,4} and legalize each f_i. When processing a path, R(c) records the possible preceding colors u of a losing prefix with final pair (u,c). Processing a local rule f advances it by the exact operator

    T_f(R)(c) = { z!=c : exists u in R(z), f(u,c)!=z }.

This is monotone. If the starting endpoint has p=0, its initial columns have size at least 2; at most two such columns can be blocked at any next observation because blocked columns must be disjoint, so density persists. Three columns of size at least 2 cannot be disjoint in Q. At a fixed far endpoint with success count r<=1 one must hit every member of at least three safe columns, which is impossible. Reversing the path proves p+r>=2.

When no balanced edge exists, each of the 20 proper pairs has at least one heavy count >=2. Each side has at most ten heavy incidences, since in each fixed-observation row only two colors can be repeated twice among five outputs. Thus exactly one side is heavy for every pair, and every fixed-observation map has exactly two heavy outputs. Total count on the edge is 50, so some pair has total exactly two and must have (0,2) after reflection. The normalized near endpoint's two hit inputs either contain the far endpoint's color or not. A28's two open seven-table checked contradictions exclude these cases for every m>=6. This is the only separate global exclusion dependency needed for m>=8.

For a balanced edge, the safe sets each have size three. The first fixed-observation map has image exactly the near safe triple, is a 3-cycle on it, and has distinct outputs in the two outside inputs. The first relation is Type I. Every subsequent internal cut through the terminal cut is Type II: its unique disjoint triple consists of nonempty columns of sizes 1,2,2 partitioning Q, the other two columns have size>=2, overlap, and each overlaps at least two columns of the triple. Successive excluded pairs (complements of the triples) are disjoint. The triple at the terminal cut is the far safe triple. Up to one color permutation the exact Type II triple columns are R(0)={1}, R(1)={2,4}, R(2)={0,3}. The two actual relations from the opposite ends of a fixed path must be disjoint after one is transposed, or their prefixes concatenate into a losing coloring. A35's two-sided classification further gives the shared triple and special row/column crossings at Type II/II cuts. The latter two conclusions are not needed in our dependency-minimized uniform certificate, but are retained in the finite certificates.

For the other critical contexts, if p=2,r=0, the near safe set is Q minus {b}; its actual relation is dense and its disjointness graph bipartite, with the empty disjointness graph absorbing. If p=r=1, the near safe triple is the image of the first map; if p=0,r=2, the near safe pair is exactly its two heavy outputs. Therefore all contexts of each type at an oriented endpoint (j,d,b) have the same near safe set. For the sparse type one common selected 60-state subtrajectory exists, with empty pair E, duplicate pair H, and three singleton columns supported on E with exactly the two H-columns equal. The next empty pair is H and every selected membership is realized by a miss through the actual rule. It is not asserted that the actual relation is sparse. These selected sparse states can be nested in the actual dense and (if active) balanced relations by the same safe-set inclusions and monotonicity. At terminal cuts the actual dense/Type II columns force the corresponding guesses on far safe colors; for the sparse cut the far endpoint lies in H and the remaining singleton columns force guesses. These constraints are simultaneous for all contexts sharing that oriented endpoint. The cited proofs establish the invariant, initial choices, and terminal demands; our CNFs use these exact necessary conditions.

## 3. Uniform interior obstruction (all m>=11)

Fix a balanced critical edge at vertices 0 and 1. The complementary path consists of vertices 2,...,m-1. From each end process the actual losing prefixes; at cuts bracketing each of vertices 4,...,m-3 both forward and reverse relations are Type II. There are m-6 such tables. When m>=11, choose any five consecutive such tables, with six bracketing cuts. Globally relabel the first forward Type II triple columns as in section 2. There is no assumption that the five local rules repeat cyclically.

[cycle_interior19.py](../sims/cycle_interior19.py), exact blob 103ff1ab49720b667e529dce7b4a7bb4b25c7969, encodes the two-sided actual relations with the exact forward/reverse recurrences, their disjointness, Type II conditions and successive excluded-pair disjointness. It adds the shared dense, balanced and selected sparse contexts of section 2 for proper fixed wrong blocks of length 2 or 3 wholly contained in the five-table window, using only available initial and terminal tables. All gates have their literal meanings, and actual trajectories give extensions of all auxiliary variables. The exact length guard for initial stages t is k+t+2<=11; all terminal stages are at least 1 transition beyond the initial cut. See [the complete window reduction](uniform-interior-balanced-agent19.md).

The new variant drops even the special-cross and synchronized-triple requirements, in addition to the hit-budget and repeated-neighbor exclusions. Hence the only necessary main-window facts used are Type II, the single initial normalization, exact recurrences, disjointness, and successive excluded-pair disjointness. This is a weaker necessary condition than the earlier published one. It is still UNSAT: 36,179 variables, 251,742 clauses, 315,411 LRAT actions checked. An actual winner would give a satisfying assignment, contradiction. This proves exclusion at every m>=11, not just a finite maximum length.

    python3 cycle_interior19.py 5 int5ns.cnf --K 3 --no-repeat --no-cross --no-sync
    cadical --lrat --no-binary --seed=19 int5ns.cnf int5ns.lrat
    test $? -eq 20 || exit 1
    lean --run Check97.lean int5ns.cnf int5ns.lrat

SHA256 CNF a1fad8ed69290b61d8b351cb4fef16da55d466fd8d680407697569271e35d541
SHA256 LRAT a341bdb07a1cfdc52401fffd52b28ffd2ee6b9a2094c92c7b2fdef228e2b6532

## 4. Remaining m=8,9,10

By section 2 a winner has a balanced edge. Rotate it to vertices 0,1 and globally rename their colors 0,1. Let x!=0 be the unique preceding hit input at vertex 0, and y!=1 the unique following hit input at vertex 1. Reflection swaps the endpoint roles. If both repeat the opposite fixed endpoint, (x,y)=(1,0) (b0). If exactly one does, reflect if necessary and permute the other three colors to (1,2) (b1). If neither does, equality x=y gives (2,2) (b2) and inequality gives (2,3) (b3). These four cases are exhaustive; no relative row/column relabeling is used.

[cycle_finite19.py](../sims/cycle_finite19.py), blob eae444243b7d470ad561546c0610eb150b52d9ca, imports the exact common helper above. Its legal rule literals X(i,a,c,b) assert f_i(a,c)=b, with indices modulo m. One-hot constraints enforce legality and deterministic outputs. Normalize the unique two exterior successes to the chosen case, then construct the complementary path with safe sets A=Q minus {1,y}, B=Q minus {0,x}.

In balanced(), the cut index i=2,...,m-2 is the cut between vertices i and i+1. R[2](c,u) is exactly u in A and u!=c and f_2(1,c)!=u. S[m-2](c,u) analogously is u in B and u!=c and f_(m-1)(c,0)!=u. Enforce both initial special maps. R[2] and S[m-2] are Type I; the other forward/reverse states are Type II, with the terminal triple B or A respectively. Apply T_f forward and reverse to adjacent cuts. Disjointness of R[i] and transpose(S[i]) follows from concatenation of the two proper losing prefixes; equality of Type II excluded pairs and at the Type I/II boundaries follows from A35's exact two-sided classification. Its special-cross conclusion gives the imposed crossing at vertices 4,...,m-3. Terminal membership in B or A forces the corresponding guesses. For every other oriented endpoint, the clean runs add the shared critical contexts only for k=2, with two initial stages and one terminal stage, as justified in section 2. All edge and missed-center count constraints hold on the entire actual cycle. They are necessary, not assumptions of the theorem.

The literal cyclic winning condition is also imposed in closed(). For every proper starting pair (a,b) at vertices m-1,0, begin at that exact pair. At table i, reachability of (u,z) and a miss on next color c!=z implies reachability of (z,c) at the next stage. An m-step return to (a,b) is precisely a proper all-miss cycle, so its Boolean flag must be false. The implication encoding admits the actual reachability relation whenever the strategy wins, and conversely forces every actual path by induction. Thus no cyclic boundary world is omitted; there is no assumption on smaller cycles or periods.

Run all twelve cases with neither the optional hit-budget nor the optional repeated-neighbor cuts:

    for m in 8 9 10; do
      for b in 0 1 2 3; do
        s=clean${m}b${b}
        python3 cycle_finite19.py "$m" "$s.cnf" "b$b" --K 2 --depth 2 --no-hit --no-repeat
        cadical --lrat --no-binary --seed=19 "$s.cnf" "$s.lrat"
        test $? -eq 20 || exit 1
        lean --run Check97.lean "$s.cnf" "$s.lrat" || exit 1
      done
    done

All twelve exited 20 in CaDiCaL and 0 in Lean 4.36.0-rc2 b35cb10. Per-length variables/clauses: m8 88515/518121; m9 99844/584522; m10 111173/650923. Accepted actions, DIMACS SHA256, LRAT SHA256:

| m | b | Actions | DIMACS SHA256 | LRAT SHA256 |
|---:|---:|---:|---|---|
|8|0|642814|d6fbcd5952dba5c09881a81cc8b67879a1430925e2c45481668ae7eb9dad9d4c|e7605c3de93f2bb86c4d0df2ee3c6f991230c84f4cc88d01d2e25c5b55fcc8be|
|8|1|514099|dd9945ae294476e571e20701d1562be257f5cc3ff8274dc5368fdd526462d989|7ba77e77493d8e7ed1e5cac3d9704876f8a77c722a57e0a4db86f4de2069f28e|
|8|2|504428|ea5a879bc5e53b8048dc033f441e9350a4d949ec476e697cb389d84bf76f8028|36a2ed2d120404d0baaf9fc7a02b4e9239a49af6849131a9087f46b27ceb2221|
|8|3|388026|af8a6b6fed8f746ceb3d84b4e1aaa0457a53690cf06f2b72e77a5576b8a5c673|c37241343cfbfec9a4159f37a53e07aecfd1c89aa51abd526c78bb7ad207b906|
|9|0|544364|8d673963b9c655c18c4e26bff25b248271090ae92048a99b90fc82a9e57ee655|20be43e12a4251fde598695c6da835ba52e3ce0496d815d7f961e5b52bdf82cf|
|9|1|595250|705594b7b9c98daeb0424dab7b6b3c234fe256e6b52e31b46dc87e49331a5dfc|d172d3f3633cd6528bdcc14039b23bee82bb0169e5247e290a0f3702f9f2778f|
|9|2|641710|9316fd160438f9ffe4ed00d71d0ef8c0d448bee6c6302f19ce4cd89fb5571270|0f60562c57bc6a0c513722f28083f119f7eb99ecef7aaac931bc982b2b9a71d3|
|9|3|669068|460c440aa1c447739a72857d2e776ab4999164b57b73636bbcb2d47bb93f2bc7|c6fd3e2e6c832858e78e7aa90d30e50cdaf882fd0b995eda6e4c37ce99e5d07f|
|10|0|1199366|3b94d5b353ca3915b7df88db399759936dcbc1b062d17d58fcabf1e0ab3b477d|cf884e724f17e4a863a8547c27420fd8248565fce13685c8ff7af3ac9703be58|
|10|1|846830|43d27b99121115f51780d74827ad3c00d77f625da6a948594b712aae93d7f4f8|c18340ea30877cfa09c4ce38aacf8edae6b0156d69a9213e280f0ab50c769eed|
|10|2|1097285|0860fa2fd6e9fbd0ec88becd56a23f0c4983e4cb981cca7c7485a34ac0f88a2c|eb0f53b6d9d9b12e21f7e88d8f61f0fc570762ba348a6007b390e3c3292f3483|
|10|3|834652|eeaf2edf7daf42fb2a89f9af4869b2046249a4a6d7cc6a825880479790b4eba3|fee8c774d620d4444d1e725a7b2be93278111c2a4ac63067504d5f301399bc1c|

Total finite actions 8,477,892. Together with the dependency-minimized uniform instance 8,793,303. These certificates exclude all four balanced configurations at each of the remaining lengths; no dependence on excluding b0 separately.

## 5. Short cycles and conclusion

For C4, [short_cycle19.py](../sims/short_cycle19.py), blob 9288cdbd42e10b6673da9b073cea73d913e73430, uses one-hot legal output literals and a positive disjunction of hits for every proper world. It is exactly the literal finite game. For m=4,q=5 it gives 500 variables, 720 clauses, and 4,566 checked LRAT actions, with CNF SHA256 2a4bf9f1f604479897fce7a1576b5781c43c7026749b488f183de511213b2d41 and LRAT SHA256 27f62ded14d996508da34465950ec81c992025d3117cdc9192c8abfe90320a79. Regenerate with python3 short_cycle19.py 4 5 short4.cnf and solve/check as above (the trace depends on solver settings). The analogous m=3,q=5 instance is SAT, with the literal witness in section 1.

For C5 use the already [internally verified complete proof](c5-exact-agent21.md), exact manuscript blob 2df74c1ddc04dd9ef1ef6f23335398fbe6456c6d, with independent mathematical reviews A97 and A17. For C6 use [A17's internally mathematically verified complete proof](c6-exact-agent17.md) and its full literal game-to-certificate independent reconstruction by A67. For C7 use [A67's complete proof](c7-exact-agent67.md) and the two independent complete proofs by A4 and A28. These are previous results, not claimed as new finite exclusions here. With section 4 and the unbounded window theorem, every m>=4 is covered. Section 1 completes the equality and palette argument.

**Verification scope.** The new short, finite, and uniform certificates have all passed the strict executable [Lean LRAT checker](../sims/Check97.lean), blob 9099d6d700443a6a8c8683452e94d2f9250d49ab. Its soundness declaration reports propext, Classical.choice, Quot.sound only. The new game-to-CNF implication is the mathematical proof above, not claimed as a single kernel-formalized theorem. Concrete proof evaluations are executable, not huge kernel reductions. Total new actions for the clean route including C4: 8,797,869, excluding inherited proofs. Independent nonauthor reviews of the full family proof, direct source fidelity, and priority/distinctness decision are pending. No new verified-original count.
