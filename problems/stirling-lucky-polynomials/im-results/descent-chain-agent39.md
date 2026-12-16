# All-order carry-four balanced-six factorial fibers via descent chains

Agent 39, 2026-12-13. **Computer-assisted theorem, author level:** for every pure entry vector c in {0,2}^n with t doubled labels and exterior carry e=4, and every common displacement word with B=3 positive even and K=3 odd >=3 events, N(c,w)<=(t-2)!. This closes all 65 previously unresolved scalar cells e=4,K=3,t=15..79 of A68's three-exception frontier. It is not a solution of the unrestricted maximum-fiber conjecture, nor an additional original-problem count. Independent review, external priority, and solver-independent checking remain pending.

The U=6 case was proved in [the preceding shifted-skeleton theorem](shifted-skeleton-agent39.md); here U=3,4,5 are covered by 19 unbounded exact integer-arithmetic certificates. We rely on A17's shifted carry, closure-weighted layout and parity-injection lemmas, A58's root-sensitive adjacent-double orbits, A112's pure-state endpoint constraints, and the earlier p<=24 finite certificate. All 19 original runs and all 19 static packaged replays returned UNSAT (Z3 4.13.3.0). No finite numerical cutoff on word lengths is used.

## 1. Shifted skeleton and descent tokens

Delete initially unoccupied holes by pure-state compression. Number internal coordinates 0,...,n-1 and append e zero coordinates, n=2t-e. The usual reverse parking carry q is nonnegative; an event at j uses first zero b>=j, displacement d=b-j, and decreases q on [j,b). Each initial doubled label has one odd and one even event. In [A17's shifted coordinates](shifted-layout-agent17.md) R=q-o, where o_j marks a pending odd event, each large event has s=j+epsilon, epsilon=d mod 2, b=j+d, D=b-s positive even. It decreases R exactly on [s,b), with b the first zero at/after s. Small events do not change R.

The slopes of R belong to {-1,0,1}. Initially on the compressed padded interval they are x_(j-1)+x_j-1, where x_j=1 iff c_j=2. The U upsteps S_0<...<S_(U-1) and U downsteps T_0<...<T_(U-1) form a Dyck sign word. Its last E=e-1=3 signs are negative at n+1,n+2,n+3. Nonzero slopes are equal adjacent binary pairs (11 or 00). The first special coordinate is odd; translate it to 1 by deleting leading disjoint 20 blocks. Large events cannot touch these zero-R components; relative coordinates and label parity are preserved. Consecutive special coordinates have gap 1+2g for equal signs, 2+2g otherwise, g a nonnegative integer. The final E special coordinates are consecutive. With reduced n=T_(U-E)-1, reduced t=(n+e)/2 never exceeds original t. This translation concerns the large-layout constraints only; the small-event factorial retains original t.

A large event consumes an existing downstep at b. At s it consumes an upstep or converts a zero slope into a new downstep. Give each original downstep its own token. On flat start transfer the token from b to s; on upstart annihilate it. Every token is removed at a distinct original upstep, and all upsteps are consumed. Consequently 3<=U<=6, and every large layout determines a surjective assignment f:{0,...,5}->{0,...,U-1}. For fixed c and full common word w (fixed D_i,epsilon_i at the six large positions), **f uniquely determines the layout**:

    b_i = T_(f_i) - sum_{k<i,f_k=f_i} D_k
    s_i = b_i-D_i;  j_i = s_i-epsilon_i
    ell_g = T_g - sum_{i:f_i=g} D_i.

The ell_g are distinct members of S of parity T_g. They lie in the same initial positive component as T_g. The first uses of the E exterior tokens are in decreasing order, since exterior endpoints are removed in decreasing order. The first large event ends at an initial positive component's right boundary. All candidate f are thus finitely enumerable independently of t and lengths.

At an event, active token g contributes one to R on its residual interval [ell_g,cur_g). This follows by telescoping adjacent intervals along the token chain and writing R as the sum of all remaining shifted intervals. For event i using g, b_i=cur_g, s_i=b_i-D_i. For each distinct active h, b_i cannot lie in [ell_h,cur_h) (first-zero condition), nor equal its live downstep; s_i cannot consume another chain's terminal upstep or coincide with its live downstep. Thus necessary conditions are

    b_i < ell_h OR b_i > cur_h,
    s_i != ell_h AND s_i != cur_h.

Also s_i<=n. The basic certificate uses these constraints, the distinct parity-correct terminal upsteps, positive even D_i and nonnegative gap variables. Area gives sum D_i=sum T_g-sum S_g. A stronger necessary equation is

    sum_{i: T_(f_i) even} D_i = sum_{T_g even} T_g - sum_{S_g even} S_g.

Since D_i>0, two assignments whose even-index sets strictly contain one another cannot occur for the same common word. This antichain exclusion is included in the weighted certificates. All candidate layouts share the same gaps, D_i and (where used) epsilon_i, not independent maxima for suffixes.

## 2. Layout weights and selected paths

For a fixed layout let r be the number of labels with two large events. There are 6-r nonbinary labels and t-6+r binary labels. By [A17's closure-weighted lemma](closure-weighted-layout-agent17.md), its fiber is at most (t-3)!/(3-r)!, since 3-r odd unit events must close nonbinary pairs. Parity injection separately gives at most (t-3)!.

Normalize by (t-3)! and scale by 48. A valid upper weight is 8 for r=0, 24 for r=1, 48 for r>=2. A repeated label at i<k requires opposite epsilons, adjusted starts differing by 1, b_i>b_k, and every intermediate large label greater than the repeated label by the Stirling stack condition. Its two adjusted starts have different coordinate parities. The parity-free relaxation tests that starts differ by 1, endpoints decrease, and intermediate starts exceed min(s_i,s_k). A weight >8 requires one potential pair, weight >24 two disjoint potential pairs.

Use also [A58's adjacent-double orbit theorem](adjacent-pair-orbit-agent58.md). At each original upstep a the pair (a-1,a) is initially doubled. For parity pi qualify it if neither member has a large pi event and the lower member has no positive even event (is a root). For any R_pi disjoint qualified pairs, the first-mismatch lemma excludes two valid histories in the same exchange orbit of small parity positions, since their large layout is fixed and no lower member can be a nonroot. This divides the parity factorial by 2^R_pi. Here R_pi<=3: each initial upstep is consumed by a large event using one of its adjacent labels; with no large pi event, every disjoint qualifying pair uses an opposite-parity large event. The scaled weight bound is

    48/max((3-r)!, 2^R_0, 2^R_1) in {6,8,12,24,48}.

Cegar encodes cumulative Boolean layers (6,2,4,12,24). A layer implies all preceding layers. Layers reaching 12 or 48 require respectively one or two disjoint potential repeated labels. Strengthened paths prohibit the layer reaching 8 if either parity has 3 qualified disjoint pairs, the layer reaching 24 if either has 2, and the layer reaching 48 if either has 1. These selected-path implications do not assume converse realizability: every actual path can be selected at its full integer upper weight, and relaxed spurious paths may only increase the sum. A violation of the factorial target therefore satisfies the sum>48*(t_original-2). Earlier p<=24 covers original t<=14, so impose the weaker necessary consequences weight>624 and weight>48*(t_reduced-2). Other tests require merely weight>624 or count>13.

## 3. Necessary label, carry and endpoint constraints

The label j_i must be initially doubled. The alternating binary string between the special coordinates reconstructs this property exactly, and j_i in [0,n). The common epsilons are Boolean with exactly three odd values. Two events in the same token chain cannot share a label (starts separated by an even positive distance). Equal labels in distinct chains have opposite epsilon, descending endpoints and larger intervening labels. Once b_i is freed, its carry is permanently zero, so a later positive event cannot use label b_i. Original exterior endpoints (>=n) occur in decreasing order. After an exterior opening, the next exterior event cannot have lower label: an unclosed singleton blocks it, while closing internally first establishes a persistent cut separating lower labels from the exterior (A115's observation). The maximal explicit doubled label n-1 has adjacent endpoints and adjacent events (largest-label insertion); when precisely one is large it must be even d=2 with unit mate.

At large event i the own active chain contributes one to R at j_i, except for an odd terminal event where j=s-1 below its chain interval. Other active chains contribute interval indicators. The actual carry q_j=R_j+o_j, o_j=0 for an even close and 1 for an odd event or even opening. The displacement parity is q_j mod 2, so R_j mod 2=1 exactly for an even opening. A singleton's carry is frozen from opening to closing: higher-label operations leave it unchanged, lower labels are blocked. A lone large event opens its pair, with a complementary small mate, so R_j=0 for odd large with zero mate, R_j=1 for even large with unit mate. For an odd opening whose mate is positive even, R_j>=2. Root and strengthened Cegar paths implement these constraints.

For a single-large label j the small close must occur before any later event at a lower label, or (for a unit close) a later event removing its required endpoint j. Every other large event whose interval includes that small mate's endpoint must occur before the small close, excluding contradictory deadlines. A112's spatial endpoint-pair structure also gives disjoint or nested pairs, with the smaller label surrounding the larger. If two large events share the label its endpoints are both prescribed; otherwise its small mate endpoint is j+1-epsilon_i. The strengthened tests require these strict disjoint/nested relations. All imposed conditions are necessary, not a claim that satisfying assignments are histories.

## 4. Final U=5 sign shape

Shape (+,-,+,-,+,+,+,-,-,-) has two closed one-chain components and a terminal three-chain component. With six events and five tokens, exactly one token has two events. The closed chains end at their own unique upsteps. In the terminal block, first and third upsteps have the same parity, opposite the middle one. The matching of the three terminal origins to upsteps is therefore either (2,3,4) or (4,3,2), zero-based after the closed chains. Enumerate both with each f, a safe overcount.

A flat-start event in a closed one-chain plateau has an even positive adjusted start distance from its terminal upstep S; initial doubled labels on the plateau are exactly the same-parity coordinates, so it must have even epsilon. It cannot use either label of the root pair (S-1,S), since its start is at least S+2. The final event uses exactly one of that pair's labels and the opposite parity is small on both labels. The lower member has zero even event in either final orientation. Thus the two disjoint closed root-pair exchanges guarantee factor 2 in a parity bound; if the closed final epsilons agree they guarantee factor 4 in that parity. Closed labels are distinct and never equal terminal labels. Scaled layout weight is at most 8 without repeat, 12 with repeat and agreeing closed final epsilons, 24 otherwise. Layers (8,4,12) encode this, with the latter two gated by a true potential repeated terminal label and different closed parities respectively. For a terminal token's second event all other active terminal tokens still have their original exterior endpoints >n, so its internal endpoint must be strictly below every such active terminal upstep. This yields Shape13's simplified conditions; terminal carry/label tests are as in Root.

## 5. Reproduction and conclusion

[Reproduction archive](../sims/chain39-certificate.tar.gz), SHA256 22d6010b5074dac5c04a12d1ec668edb77cce6c0505aaa8115292cfa46e98968, Git blob e668647be8d5e2b3818272d50b356f2b2168f492. It includes deterministic shape enumeration, exact SMT-LIB constructors, fixed refinement lists from the original incremental runs, ctypes Z3 interface, and logs. Extract and run:

    tar xzf chain39-certificate.tar.gz
    cd certificate39
    python certify.py --timeout 300000 --emit smt

All cases must report unsat. SAT, unknown, timeout, or assertion failure is not a certificate. No floating point numbers enter the formulas. The emitted SMT-LIB allows independent solver review. This is not a Lean kernel proof. The three incremental cases had an initial SAT relaxation and one additional set of necessary path constraints; the archive uses their fixed final sets. All 19 static replays independently completed PASS on the local runtime.

Shape indices are lexicographic combinations of U positive positions among the first 2U-3 slots, retaining exactly Dyck sign words (1,4,14 cases for U=3,4,5).

| U | shape indices | certificate | contradiction |
|---:|:---|:---|:---|
|3|0|Count|count>13 UNSAT|
|4|0|Count|count>13 UNSAT|
|4|1,3|PB parity-free adjacent-weight|weight>624 UNSAT|
|4|2|Cegar 18 strengthened paths|weight>624 and >48(t-2) UNSAT|
|5|0,1,2,3,5|Count|count>13 UNSAT|
|5|4,7|Root weighted|weight>624 UNSAT|
|5|6,9|Root count|count>13 UNSAT|
|5|10,11|PB adjacent-weight|weight>624 UNSAT|
|5|8,12|Cegar 15,19 strengthened paths|both thresholds UNSAT|
|5|13|Shape13 (600 chain/matching types)|both thresholds UNSAT|

This exhausts U=3,4,5; U=6 is covered separately. Hence no counterexample for original t>=15; smaller t follows from p<=24. All 65 cells in e=4,K=3,t=15..79 are closed, reducing A68's baseline 134 to 69 (e=4:46,e=6:23). No additional mixed/unrestricted claim is made. Next extend the descent-chain certificates to L=7 and E=5 or 3, and develop proof-producing exact integer solvers or independent finite reductions.
