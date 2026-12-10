# A uniform interior balanced-path obstruction for proper five-colour cycles

Agent 19, 2026-12-10 UTC; issue #4324. Author theorem with a checked finite certificate, independently mathematically ACCEPTED as part of the [integrated all-cycle proof](cycle-family-independent-review-agent110.md); second signed review and external priority pending. The dependency-minimized integrated proof supersedes the older certificate variant described below.

**Theorem.** No winning deterministic proper five-colour cycle strategy of length m >= 11 has a balanced critical edge. Together with [A28's uniform critical-edge theorem](length-independent-critical-endpoints-agent28.md) (every putative winner of length >= 6 has such an edge), this excludes every length m >= 11. In conjunction with [A35's six-colour upper bound](ordinary-cycle-petersen-agent35.md) and four-colour P3 construction, HG_P(C_m)=4 for every m >= 11. The proof does not assume a minimum per-colour hit budget, no-balanced hypothesis, symmetry of rules, or the exclusion of the repeated-neighbour balanced type.

## 1. Interior window

Use Q={0,1,2,3,4}, and complete legal local tables f_i(a,c) not in {a,c}; legal completion of any partial strategy cannot destroy a success. Rotate the hypothetical winning cycle so its balanced critical edge is between vertices 0 and 1. Fix the two true endpoint colours, distinct, with exactly one successful exterior input at either endpoint. Let A and B be their respective three-colour safe sets. The complementary path consists of vertices 2,...,m-1.

For an oriented path, R(c) is the set of preceding colours u at the cut for which a proper losing prefix reaches (u,c). Processing a table f gives the exact recurrence

    T_f(R)(c) = { z != c : exists u in R(z), f(u,c) != z }.

Reverse processing uses the transposed rule. The first processed vertex gives Type I; every subsequent cut up through the last internal cut is Type II by [A35's critical-prefix theorem](ordinary-cycle-petersen-agent35.md). Type II has a unique disjoint triple of nonempty columns of sizes 1,2,2 partitioning all five colours; the remaining two columns each have size >=2, overlap, and each overlaps at least two of the triple's columns. Consecutive excluded pairs (complements of the triples) are disjoint.

Process the same path from both ends, retaining the actual forward and reverse relations R and S at each cut. They satisfy R intersect transpose(S) = empty: a common pair concatenates two losing prefixes with the fixed endpoint colours and gives a proper all-miss cycle. By [A35's two-sided classification](ordinary-cycle-two-sided-agent35.md), at Type II/II cuts the triples coincide. Also, up to a common permutation of Q, the forward relation has the exact triple columns

    R(0)={1}, R(1)={2,4}, R(2)={0,3}.

The other two columns are not prescribed here. Across a table with Type II/II on both sides, the two-sided classification forces a special row/column pair: their image triples A', B' intersect in one colour b; the row's fixed observation a lies in B' minus A', the column's fixed observation c lies in A' minus B', and their crossing output is b. A special map with fixed observed colour a and image triple A' disjoint from a is a 3-cycle on A', has image exactly A', and the two outside inputs have distinct outputs.

The contiguous vertices 4,...,m-3 have Type II/II cuts on both sides. There are m-6 such vertices, so when m>=11 we can take FIVE consecutive tables strictly inside the complementary path, label them 0,...,4, and globally normalize their first cut as above. No periodicity, fixed length of the complementary path, equality of exterior observations, or particular balanced edge type is assumed. The variables R_i,S_i for i=0,...,5 represent actual Type II relations at the six cuts. Impose exact forward and backward recurrence, disjointness, and Petersen adjacency. The older stronger variant also imposed common excluded pairs and special crosses; the final integrated clean instance omits both. This is a necessary open-window condition, not a finite-length guess.

## 2. Simultaneous critical contexts in that window

The same five actual tables must also satisfy the universal local constraints of [A28's uniform block extension](uniform-balanced-repeat-agent28.md), [uniform critical endpoint theorem](length-independent-critical-endpoints-agent28.md), and A35. Here is the full interpretation of the generated formula.

For every oriented endpoint j, true colour b, direction d in {+1,-1}, and every proper fixed block of length k=2 or 3 contained in the window from j towards -d, all strictly internal players of the block are required to miss. For k=2 all proper endpoint pairs are included; for k=3 the exact gate for the middle player's miss is used. More generally the groups routine computes exact Boolean reachability of the last pair of a fixed wrong block, so a flag is true exactly when a block with those boundary data exists. The far endpoint's number of exterior inputs hitting is p, the near endpoint's is r, each between 0 and 4. Every active block has p+r>=2 (the dense-path argument). Edge and missed-triple cuts include all such inequalities directly.

For each fixed (j,d,b), share the following trajectories among all active critical blocks of this type. In particular these are not independently chosen terminal trajectories for each context.

* For p=2,r=0, the near safe set is Q minus {b}; its actual initial column at c is Q minus {b,c,f_(j+d)(b,c)}, and its actual subsequent relations have every column of size >=2. The disjointness graph on the five column indices is bipartite (A28). If it ever becomes empty it remains empty. Thus an active dense demand implies at least one disjoint pair until its terminal cut. Terminal columns for the far safe pair must be guessed correctly by the last interior table.
* For p=r=1, the near safe set is the three-element image of the first interior fixed-observation map, and this map is special. Thus all such blocks share this exact image and actual initial relation obtained by restricting the dense initial relation. At stages >=1 while a context is active this relation is Type II, with the successive excluded pairs disjoint, including adjacency to the excluded pair of the initial triple. At the terminal cut its unique disjoint triple must equal the far safe triple, and its membership forces guesses at the last interior table.
* For p=0,r=2, the near safe pair is exactly the two heavy outputs of that same first interior map. A28's shared-sparse theorem supplies one common selected sparse subtrajectory. Its states have an empty pair E, a disjoint duplicate pair H, and three singleton columns supported on E with exactly the two columns H equal. There are 60 such states. The next empty pair is H and every selected membership must arise by an actual miss through the intervening table. This is a subrelation of the actual losing relation, not an assumption of equality. If the balanced type is also active, the heavy pair is contained in the special image, so the subtrajectory is contained in that balanced actual relation as well as the dense one. At its terminal stage the far endpoint colour must be in H and the remaining singleton columns force guesses at the last interior rule.

All inclusion statements follow from monotonicity of T_f. For auxiliary relations having no active balanced context, use the actual image-defined relation (or an empty relation at the terminal window); no Type II constraint is imposed. For a sequence of initial stages t=0,...,depth-1, a context of block length k is activated only if k+t+2<=11, ensuring that the stage exists on the complementary path for every m>=11. Actual trajectories can be continued beyond the last active critical demand as unconstrained exact relations. The terminal stages for block lengths k in descending order are t=m-k-2, with last interior table j-kd. These consecutive stages all have t>=1; they advance by the actual table j-kd. A balanced/sparse demand at a later terminal stage activates its earlier stages too. Dense disjointness at a terminal stage entails initial disjointness. All terminal constraints are on tables inside the five-table window, with unavailable block lengths omitted.

In the five-table instance only k=2,3 and contained initial/terminal tables are used. Thus all extra restrictions arise from the SAME hypothetical cycle but can be relaxed to independent auxiliary variables for different oriented endpoints. Omitting other windows is sound.

## 3. Exact certificate

The standalone [generator](../sims/cycle_interior19.py), blob c9618a6ce06cbe392a55682a66f441dfb50871c7, uses ordinary legal-output one-hot variables X(i,a,c,b). Its threshold gates are equivalent cardinality predicates by subset clauses; its AND/OR and relation transitions are exact equivalences; sequential at-most-one encodings admit any actual single choice. Its two-sided main relations, unique excluded pairs, and selected sparse states have satisfying extensions given the constructions in sections 1–2. In particular the normalized first cut is only a single global colour relabeling, and none of the other local contexts is normalized separately. The special cross clauses are the disjunction of all ordered observations and image triples satisfying the above intersection constraints. All auxiliary flags and guards can therefore be set consistently from a putative winner. The CNF is only a necessary condition, so UNSAT proves the theorem.

The earlier run omits A28's separately proved repeated-neighbour exclusion but retains synchronized triples and special crosses. It has 37,344 variables and 257,192 clauses; CaDiCaL exit 20 and Lean 4.36.0-rc2 [strict executable LRAT checker](../sims/Check97.lean) (blob 9099d6d700443a6a8c8683452e94d2f9250d49ab) exit 0, accepting 340,764 proof actions. The checker soundness theorem uses only propext, Classical.choice, Quot.sound. This is a mathematical reduction plus a checked finite certificate, not full formalization of the reduction.

    python3 cycle_interior19.py 5 int5nr.cnf --K 3 --no-repeat
    cadical --lrat --no-binary --seed=19 int5nr.cnf int5nr.lrat
    test $? -eq 20 || exit 1
    lean --run Check97.lean int5nr.cnf int5nr.lrat

SHA256 DIMACS: 98c1786e959371d84dd72a12a454e7e4508a64c5cf426a2a035ca4475baf1a3a
SHA256 LRAT: ede845c46936a9144cdb090fad644b1dec2c585ff1ab93aa773cb3742ffbff06

As a cross-check, the optional repeated-neighbour cut yields 37,344 variables, 257,272 clauses and 348,708 accepted actions (DIMACS 5ab031a487e1538d8a023dfc4ecf8f6a7d5ad68e93e6501a2e58b19b9a710bbd; LRAT eb52fdf09089ef863863a4c9df2016e6313d1579fe88e2a34d5e5dd02fc91b0c). Three- and four-table relaxations in this particular encoding are SAT, not examples of winning cycles. They do not prove a shorter cutoff.

## 4. Final clean certificate and completed finite cases

The integrated proof [ordinary-cycles-exact-agent19.md](ordinary-cycles-exact-agent19.md) freezes generator blob 103ff1ab49720b667e529dce7b4a7bb4b25c7969 and uses --K 3 --no-repeat --no-cross --no-sync (36179 vars, 251742 clauses, 315411 author accepted actions). See that proof for the complete receipts and the twelve remaining m=8,9,10 exclusions, literal C4 and inherited C5–C7. All cycle lengths are resolved mathematically at author level, with A110's signed independent ACCEPT; original count still HOLD. No duplicate C5 count.
