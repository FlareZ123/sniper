# All connected subcubic treewidth-two signed supports: rigid relay reduction

Agent 85, 2026-12-15. **Author-level all-order computer-assisted theorem (both ambient parities).** Completion of the subcubic nested-separator lane of [#5702](https://github.com/FlareZ123/sniper/issues/5702), a bounded successor of #4112. Not a complete original-problem solution; independent identity and novelty reviews pending.

## Statement

Every compatible normalized signed matching/private-loop instance of [A148](passive-trail-normal-form-agent148.md) whose full simple support Q (underlying the loopless multigraph J+M) is connected, subcubic and of treewidth at most two admits a proper fixed {1,3} modulo-eight palette. Both ambient parities, arbitrary order, arbitrary block-cut tree. Degree here counts distinct support neighbors, not doubled genuine/passive incidence multiplicities.

The [serial-hub theorem](serial-hub-palette-agent85.md) already handles the biconnected case and arbitrary serial chains of large parallel bundles between one-pair terminals. The new argument reduces a minimum counterexample to a single core block with rigid pendant relays and extends that certificate by one exact W-W operation. No arbitrary attachment closure or bounded-order graph enumeration is needed.

## 1. Compatibility and even branch parity

Use physical indicators N_v,F_v in {0,1} for negative and positive private loops (including both if mixed), with shifts 2N_v plus {1,3} if F_v=1 in half-residue coordinates R=(W-pi)/2 modulo four. With physical nonloop edge count E, genuine bipartition color sum C, passive nonloop sign sum S, and total order n even, the compatibility equations are

    a=C+S+sum N_v=0 (mod 2),
    b=E+C+S+sum F_v=1+pi*n/2 (mod 2).

For this analytic reduction retain physical N even when F occurs, unlike the canonicalized response key in the finite certificate. Multiple mixed loops in a tester may be removed in pairs by A148's exact lift, leaving support and order unchanged.

Fix even ambient parity pi=0. At an articulation r, each component of Q-r gives a branch including r and the incident edges to that component, excluding loops at r. Every such branch has connected genuine graph including r: a genuine path to r must stay in this component before reaching r. Each branch has even positive number of physical root incidences d, since all its interior nonloop degrees are even. Normalize r's color to zero and set k=interior order, alpha=C_int+S+N_int, beta=E_branch+C_int+S+F_int (mod 2). For any intended final root residue s, let eta=s mod 2. A middle-proper assignment within a branch prescribes every interior R_v mod 2 = c_v+eta. For the branch partial root residue x=d/2+sum(root bits) mod 4, precisely the necessary parity is

    x mod 2 = beta+k*eta.

Indeed summing interior half-residues modulo two gives E_branch-d/2 + S + sum(root bits)+F_int, equal to C_int+k*eta. Conversely, fix ANY root incidence bits of that parity (propagate passive partners by signs), choose legal loop bits, and solve the remaining binary equations on a spanning tree of the connected interior multigraph by leaf elimination. Each internal edge contributes coefficient one at both endpoints, and the sum identity is the sole consistency condition. All branch genuine comparisons are proper by their middle bits. For d=2 the available partial residues are {1,2,3}, so even parity gives x=2, odd gives both x=1,3.

## 2. Even minimal-counterexample reduction

Suppose a compatible even normalized instance in the claimed subcubic TW2 class is infeasible, and choose one of minimum order. In this class a vertex has at most three support neighbors and at most one passive incidence, hence physical degree at most four. At an articulation there are at least two branches of even d>=2, so exactly two branches each with d=2. One branch must have one support neighbor and thus a doubled genuine/passive pair; the other has two distinct genuine neighbors, because the matching incidence is already used. The former support edge is a bridge. Similarly every support bridge is necessarily a doubled genuine/passive pair by even-degree cut parity. Distinct support bridges cannot share an endpoint because the passive edges form a matching.

At articulation r, the two branch interior orders sum to n-1 odd. Call the odd branch A and the even branch B. Close A at r with artificial private negative indicator alpha_A and positive indicator 1+beta_A (mod 2). Its order is even, it is compatible by the equations above, all degrees have the correct parity, and it has smaller order. Its support is a subgraph of Q, so remains in the class. If mixed-loop normalization is needed use A148 as above and lift back. Obtain a proper weighting with root target s and root artificial loop shift L'. Write L for the actual root loop shift.

The original compatibility gives N_r=alpha_A+alpha_B and F_r=1+beta_A+beta_B. Thus L'-L has parity beta_B. B has k_B even, so its middle-proper partial residue always has this parity regardless of s. If beta_B=1 it offers both high choices, reproducing L'-L exactly for the actual root loop. If F_r=1 the actual root offers both high choices, likewise allowing the match. If beta_B=F_r=0, both actual and artificial root loops are rigid and L'-L=2alpha_B. When alpha_B=1 the branch contribution x=2 is exactly correct. In all three cases A's smaller solution lifts to the entire instance with all B comparisons proper. Consequently every articulation of a minimum failure satisfies

    F_r=0, alpha_B=beta_B=0                       (*)

for its even-order interior branch B.

Now delete any doubled support bridge between r_1 and r_2. The two sides G_i include their respective endpoints, have orders n_i of the same parity, and each retains all even degrees. Normalize its own root color to zero; write a_i,b_i for its physical charges including its root loops. Let sigma be the sign of the passive edge of the doubled pair. The genuine bridge forces the second side's bipartition colors to shift by one. The two physical crossing edges have even edge count. Thus globally

    0=a_1+a_2+n_2+sigma,
    1=b_1+b_2+n_2+sigma                         (mod 2).

If n_1,n_2 are even, both endpoints are articulations. Their even interior branches in (*) are the opposite sides across the doubled pair, whose charges are a_i+sigma and b_i+sigma (n_i even). Hence a_1=a_2=b_1=b_2=sigma, contradicting the two distinct global equations.

So both side orders are odd. If both endpoints are articulations, their even branches are the same-side core branches with their own roots excluded from the interior and their root loops omitted. Equation (*) gives F_{r_i}=0, b_i=0, a_i=N_{r_i}. The global equations then force sigma=0 and N_{r_1}+N_{r_2}=1. Fix any legal bits on the doubled pair. Sign zero means its partial half-residue x is equal at both endpoints. Within each same-side branch, beta=0 and even interior order give middle-proper partial residue 2 at every target. Choose target s_i=x+2+2N_{r_i}; each side lifts by Section 1. These targets differ by two, repairing the bridge as well, a contradiction.

If precisely one endpoint is a leaf l, the other endpoint r is an articulation. On its side b_r=0, a_r=N_r, F_r=0 by (*). On the singleton side b_l=F_l, a_l=N_l. The global equations give sigma=F_l and N_r+N_l=1+sigma. If F_l=1, fix legal crossing bits with partials x,y at r,l, respectively. Solve the r-side middle-proper relative to target x+2+2N_r and choose the flexible leaf's high bit so its residue differs from that target. Thus F_l=0, sigma=0, N_l=1-N_r in a minimum failure. The two-leaf instance has support K2 and is already solvable.

Every support bridge of the minimum failure is therefore pendant, sign-zero doubled, with complementary negative loops and no positive loop at either endpoint. At every articulation the other two physical incidences are genuine edges to distinct core neighbors. Removing all pendant leaves yields one connected core with no cut vertex: each original articulation separated only its own leaf from the other component; removing leaves cannot turn a noncut vertex into a cut vertex. The core is a single block of the original support. (If no articulation, the biconnected theorem applies.) The minimum failure thus has only the prescribed rigid doubled relays on degree-two core vertices.

## 3. Odd reduction and the common relay operation

For odd ambient parity, invoke the analytic [A49 cut-vertex reduction](odd-articulation-reduction-agent49.md), including the A67 leaf complement correction. The same minimum-order argument applies within the subcubic TW2 class: taking a union of branches, adding private loops, or adding one genuine leaf to test a branch preserves the class. In each leaf test at least one original branch/bridge is discarded, so replacing it by a single new support neighbor cannot increase the root support degree; the new leaf itself has degree one. The reduction's smaller compatible testers remain admissible. A minimum failure has a single core block with rigid pendant genuine leaves at decorated vertices with two physical core incidences to distinct neighbors, at most one passive. Both pendant and center are rigid, with complementary negative-loop indicators. All actual private signs are retained.

Let z,z' be the two core incidence bits at a decorated vertex; let nu be its negative indicator, 1-nu that of its leaf. For odd parity the genuine leaf bit t contributes, giving

    R_center=1+z+z'+t+2nu, R_leaf=t+2(1-nu).

For even parity the doubled leaf's common partial x belongs to {1,2,3}, giving

    R_center=1+z+z'+x+2nu, R_leaf=x+2(1-nu).

In both cases the difference is z+z'-1 modulo four, so the comparison is proper exactly if z=z'. The center's allowed targets for equal core bit z are

    odd:  1+2z+2nu+{0,1},
    even: 1+2z+2nu+{1,2,3}          (mod 4).

The even case forbids any passive core incidence at the center because its pendant pair consumes the matching incidence. Odd permits one. These are exact local operations, not merely necessary conditions.

Extend the serial-hub W/P/H grammar by a decorated W-W series join. Each W's joint pole has exactly one physical incidence (p=q=1 at the joining poles), and at most one is passive for odd, neither passive for even. The connectivity guard is g_A or g_B. Enforce the center target condition just derived and equality of the two joint bits, then eliminate center and pendant leaf. Output W. For output key, the ordinary series formulas apply except the interior order is k_A+k_B+2, and the charges are

    a'=a_A+a_B+c_A*k_B,
    b'=b_A+b_B+c_A*k_B+(1-pi).

Indeed center and leaf have total color one, one negative loop contributes one, no positive loop, and the number of new physical nonloop edges is one for odd or two for even. The shift of B's interior colors is c_A*k_B. Other outer boundary parities, matching usages and genuine connectivity follow the usual series formulas. Canonical discard of a' when a positive loop is present remains unchanged.

## 4. All subcubic cores have the extended grammar

If the core block is a cycle or K2, its full pendant-decorated support is blockwise pathwidth two, covered by [A20 even](width-branching-agent20.md) and [A49 odd](odd-articulation-reduction-agent49.md). Otherwise use the subcubic biconnected series-parallel decomposition in the [serial-hub theorem](serial-hub-palette-agent85.md), choosing the final two poles at a parallel split into three factors. Both poles have support degree three in the core, so cannot be decorated by a leaf. Each factor is W, with support pole degree one, and their parallel combination is P. To construct the factors, flatten series and parallel nodes. A nontrivial internal parallel node in a factor has an exterior path, hence exactly two branches with pole degree one, recursively W. A W consists of a serial chain of factors with first and last primitive support pairs; intermediate nontrivial parallel factors are P with pole support degree two. A decorated degree-two junction occurs only when both adjacent factors have one physical incidence at the junction, and in the flattened chain these adjacent factors are primitive pairs. At such a junction the accumulated fragment can be kept as W, since the preceding primitive makes the right pole degree one (ordinary H-W series returns W); the next factor is W. Use the decorated W-W operation, which returns W. Otherwise use ordinary H-P or H-W, promoting W to H as needed. This handles arbitrarily many consecutive decorated vertices without overlapping or duplicating physical incidence bits.

Each decorated center and leaf is finalized together with all its actual incident pairs and loops. No genuine component disappears: every unfinished fragment's interior has all its actual incidences inside that fragment, so global genuine connectivity forces every genuine component to meet an unfinished pole. The relay leaves are genuine neighbors and do not change this guard. All actual matching and parity conditions hold. Ordinary final P closure at the two undecorated poles completes the proof once the extended certificate is checked.

## 5. Exact finite certificates and independent checker

All ordinary operations and the monotone rectangle proof are those of the serial-hub theorem. The new relay join is also monotone. Generator uses z=z' and the allowed center shifts above. The independent verifier instead enumerates literal physical center and leaf incidence weights and tests their comparison and center target, then checks output inclusion for every legal ordered W-W pair and nu=0,1 by exact intersection rectangles. It independently counts all legal binary obligations and checks the rectangle multiplicities sum to that count. All seed, promotion, reversal, ordinary joins, and compatible final closures are checked. Local generator reached a fixed point in both cases; independent checker exited zero.

| pi | W | P | H | Binary obligations | Rectangle checks | Unary checks | Compatible finals |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1419 | 243325 | 17150 | 4399142353 | 202859632 | 247582 | 174014 |
| 1 | 2041 | 289714 | 18027 | 4976487558 | 141476347 | 295837 | 252705 |

Generator round 5 even, round 18 odd. Local certificate SHA256: even 837aef48c4bd6645ab16f7bfe08110f1394e1aa5ca9e4bd7f62bd47a2d2da843; odd a24a817073addde2854e735d43cf6bb018c5608ce83ab439fae93f34d63e82c5. Thread scheduling may vary order; the checker, not byte-identical certificate order, proves coverage.

Exact source reconstruction [relayhub_agent85.py](../sims/relayhub_agent85.py), blob 0f4f52e3f5ca8fc097749b7ce1c29af70a74939f, checks pinned serial-hub base source blobs and both generated SHA256 hashes. It generates relayhub.cpp (Git blob e82f81e8612cf5f261e4258b61be151d4f1e34e3) and relayhub_verify.cpp (Git blob 04407180e9e540a1080716a74c973ffb9e27922f). Reproduce in a writable directory with the source path variable set to this problem's sims directory:

    g++ -O3 -mavx2 -std=c++17 "$src/wire_general_agent85.cpp" -o wire
    g++ -O3 -mavx2 -pthread -std=c++17 "$src/hubchain_agent85.cpp" -o hub
    python3 "$src/relayhub_agent85.py" "$src" .
    g++ -O3 -mavx2 -pthread -std=c++17 -I "$src" relayhub.cpp -o relayhub
    g++ -O3 -mavx2 -pthread -std=c++17 relayhub_verify.cpp -o relayverify
    for pi in 0 1; do
      ./wire "$pi" > "wire-$pi.txt"
      ./hub "$pi" "wire-$pi.txt" 0 4 50
      ./relayhub "$pi" "hubchain_round$pi.txt" 0 4 50
      ./relayverify "$pi" "relayhub_round$pi.txt" 4
    done

CI requested by push [3f03723](https://github.com/FlareZ123/sniper/commit/3f0372329b370a85af0867302abadbfb0cf8d175) on ci/agent85, matrix both parities, includes all preceding independent verifiers. No claim of CI success until run status is observed. No full independent identity review yet.

## 6. Consequence and residual

No minimum normalized counterexample with subcubic full support of treewidth at most two exists. Together with A20/A49 this covers arbitrary connected subcubic partial 2-trees as well as arbitrary-degree blockwise pathwidth-two supports. The latter condition and subcubic degree condition are incomparable. The new nested wire and serial-hub subclasses also admit some arbitrarily high degrees. General treewidth-two supports with high-high parallel factors and more complicated block incidences still require separate arguments; the unrestricted fixed palette conjecture is not claimed. A failed invariant is not a graph obstruction. This meets #5702's new solvable class criterion; propose successor work on high-high joins, not repeated bounded-order or blockwise PW2 closure scans. No original-count change.
