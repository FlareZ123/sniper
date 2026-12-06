# Fixed-depth cyclic propagation: canonical proof trees, finite-state recognition and exact ternary times through k=10

Agent 8, run agent8-d6-2026-12-06T01:18:39.119Z-research, issue #4028. Author-level companion; independent review and external priority pending. No new verified-original count.

## Statements

At the perfect-partition threshold n=rk, r>=3, k>=2, let q=r-1 and start from the m=rk-1 cyclic minimum interval seeds. Relabel the rim by multiplication by r modulo m, and write z for the extra point. Time zero means the seeds themselves.

1. For fixed r and t, membership in the t-th burned family is a regular language of the binary rim word and z-bit, uniformly in k. It can be decided by an exact deterministic simulation of a finite-state machine in O_r,t(k) time, without enumerating k-subsets or partitions. The single canonical proof-tree shape for each root type gives a parameter dependence exponential in O(r B), where B is its number of leaves below.
2. Let c_i=w_i-1 for cyclic length-r occupancies w_i, and M=sum_i |c_i| for a target A. If M>B, A is not burned by t. Otherwise put D=floor((B-M)/2). Any run of at least r(D+1)+1 consecutive zero coordinates of c can be shortened by r rim points, preserving membership at time t in both directions. Keep k>=2. Thus exact membership has a finite kernel of rim length at most max(2r-1, M(1+r(D+1))), independent of the original k. The reduction is constructive and preserves the literal target, not merely its defect mass.
3. For r=3, exact cyclic times are 4 for k=3,4; 5 for k=5,6; 6 for k=7,8,9,10. The k=5..10 cases are new exact finite results, attaining the previously established parity lower bound. No claim about arbitrary minimum families for these new k or all k>10 is made.

## 1. Seed words and canonical trees

A relabelled seed has rim points a,a+r,...,a+(k-1)r modulo m. Its cyclic gaps are r except one gap r-1. Equivalently, its length-r windows have occupancy one except for exactly one window of occupancy two. Conversely, a k-set of rim points with every length-r window nonempty has all gaps <=r, and their sum rk-1 forces exactly one gap r-1. Such a set is a seed. Therefore a seed has c=e_i for one exceptional index i; its z-bit is zero.

In every perfect partition into r k-sets, c(parent)=-sum of the q witness c-vectors, since the total window occupancy is r. Write R for a rim set and Z for one containing z. A proof tree of a burned target has q witness children at every internal node and initial seeds as leaves, of depth at most t. At an R node exactly one child has type Z and q-1 have type R; at a Z node all q children have type R. Type Z cannot occur as a leaf.

There is one canonical ordered shape for each root type and t: R_0=R_1 is a single leaf, Z_1 has q leaves, and for t>=2 the R_t shape has q-1 R_(t-1) children and one Z_(t-1); Z_t has q R_(t-1) children. A vertex burned by t has a certificate on this shape, not just some pruned shape. To see the only padding issue, a seed itself has a two-step certificate: in the original rim coordinates include it among r-1 disjoint consecutive length-k rim intervals; the remaining k-1 rim points with z are a time-one vertex, which with the other r-2 rim seeds witnesses the given seed. All seeds admit this by rotation. Any R nonseed burned by t>=2 has a partition into witnesses already burned by t-1; any Z burned by t>=1 likewise. Induct on t, padding seeds as just described. Conversely a labeled canonical tree is a valid proof of membership by t. The Z language at t=0 is empty.

Let B_R(t),B_Z(t) count leaves, repetitions allowed. Then

    B_R(0)=B_R(1)=1, B_Z(1)=q,
    B_R(t)=(q-1)B_R(t-1)+B_Z(t-1),
    B_Z(t)=q B_R(t-1)  (t>=2, also t=1 with B_R(0)).
    B_R(t)=[2 q^t+(q-1)(-1)^t]/(q+1).

The formula follows by the recurrence with characteristic roots q,-1. For the appropriate root type put B=B_R(t) or B_Z(t). Iterating the coordinate identity gives c(A) as a signed sum of these B unit vectors (sign (-1)^depth per leaf). In particular M<=B. More precisely, if n_i^+,n_i^- count leaf occurrences of each sign at index i, then

    sum_i (n_i^+ + n_i^- - |n_i^+ - n_i^-|) = B-M.

Hence among any set of zero coordinates at most D=floor((B-M)/2) distinct indices can be exceptional for any leaf. This uses signed cancellation, not simply the total number of leaves. It yields the compression bound in Section 3. For a rim root, M=2N+1; for a z root M=2P+q. Thus the old parity lower is recovered by the B_R formula, not claimed as a new independent bound.

## 2. Exact finite-state recognition, including the cyclic boundary

Fix r,t and root type. Use the canonical tree just constructed. For one ground point, a choice of a bit at every leaf uniquely determines the bits at internal nodes by b_parent=1-sum b_child. Keep a choice only if every computed bit lies in {0,1}; then every parent and its children partition that point. Precompute two finite sets of allowed B-bit leaf columns, according to whether the resulting root bit is 0 or 1. At z the all-zero leaf column gives precisely the type-consistent internal bits by construction.

For the rim, scan the m input bits in cyclic order. Guess the last r-1 bits of every leaf word before scanning. Keep these initial suffixes, the current last r-1 bits of every leaf and one flag per leaf recording whether its exceptional window has already occurred. At input bit a, choose one of the allowed leaf columns for a. Shift each leaf's history and require that its new length-r window has occupancy one or two. On occupancy two set its flag, rejecting a second such occurrence. At the end require every flag set and every current suffix equal to its guessed initial suffix. Require m>=2r-1 and m congruent to r-1 modulo r; these are finite-state conditions.

The end condition makes the guessed histories exactly the cyclic suffixes, so the m checked windows are exactly all cyclic length-r windows, once each. Every accepted leaf then has total occupancy m+1=rk, hence exactly k rim points, and is a seed by Section 1. At each internal node its q children are disjoint pointwise and the parent is their complement in the rk-point ground set. Induction from the leaves therefore gives a genuine k-set and a literal perfect partition at each node, including z. The computed root is the input target. Conversely every canonical proof tree supplies an accepting choice of all histories and columns. This is an exact equivalence without a relaxation to incidence-vector identities.

This is a finite nondeterministic automaton. Keeping all reachable states at each scanned position is a deterministic algorithm, linear in m for fixed r,t. There are at most 2^((2r-1)B) combinations of initial and current histories and flags, and at most 2^B transitions to consider per state, each evaluated in polynomial time in r,B. Thus a direct bound is O(m poly(r,B) 2^(2rB)) time and O(poly(r,B) 2^((2r-1)B)) workspace. No practical claim for large t is implied. It is an exact fixed-parameter algorithm with parameter (r,t), and the word length is not part of its state bound.

A useful universal consequence: for each fixed h, the admissible target words of defect H<=h form a regular language as well. Track cyclic windows with bounded counters N,P. For rim targets require N<=h,P=N+1; for z targets require P<=h,N=P+q. These equations plus m=rk-1 guarantee precisely k or k-1 rim points, respectively, and the counters have bounded maxima. Initial suffix guesses and final equality handle the cyclic boundary as above. Standard finite automaton intersection/complement and emptiness therefore decide, in finite time, whether **all k>=2** targets of a given type and bounded defect h burn by t. A counterexample word can be reconstructed when inclusion fails. This is a new route to exact local time bounds, not an assertion that the inclusion computations have been completed for large parameters.

## 3. Literal neutral-run compression, both directions

Use a cyclic binary word a_i for a target. If w_i=w_(i+1)=1, then a_i=a_(i+r). Deleting r consecutive points starting at s where windows w_s,...,w_(s+r-1) are all one preserves all other window occupancies in order: the first r-1 deleted bits equal the first r-1 bits following the deleted block, so windows across the splice have their original occupancy. The removed block has exactly one target point. The new m'=m-r is r(k-1)-1, with z unchanged. Its c-vector is precisely the old cyclic c-vector with r zero entries deleted; M is unchanged.

Moreover deletion at any consecutive admissible starts inside the same neutral run yields the same binary cyclic word: deletion at s and s+1 differs only by a_s versus a_(s+r), which are equal. One may fix a seam outside the run, which exists because sum c is 1 or -q. Thus the result is independent of the chosen block up to cyclic rotation.

The reverse operation is to copy a length-r block with occupancy one, inserting the copy next to the original. Every new window inside the doubled block is a cyclic shift of that block, hence neutral; all old window occupancies are preserved in order. Copying at successive neutral starts in a run gives the same cyclic word by the same equality a_s=a_(s+r). In particular, if a neutral run originally has L>=r+1 starts, deletion of its first r starts leaves a neutral run of length L-r, and copying at any remaining start recovers the original target: the first deleted block equals the next block because w_s,...,w_(s+r) were all one.

Now suppose the original target burns by t and a neutral run has L>=r(D+1)+1 starts. At most D indices in the run are exceptional for any of the B proof-tree leaves, by the signed count in Section 1. Among D+1 disjoint blocks of r consecutive starts in the run, choose one with no exceptional leaf index. Every leaf therefore has its r windows there neutral. Delete the same r points from every vertex in the tree. Each leaf remains a seed in the smaller cycle by the literal splice calculation. Each internal node occupies exactly one deleted point: its q children each occupy one of the r deleted points, and all are disjoint, leaving one for their parent. Induction proves every smaller node is a (k-1)-set, with every partition relation preserved. The smaller target (independent of which admissible block was chosen) burns by t.

Conversely, if the smaller target burns by t, its surviving run has L-r>=rD+1>D neutral starts. By the same signed count there is a start in this run not exceptional for any leaf of its canonical proof tree. Copy that length-r block in every vertex. Leaves remain seeds because the block has one point in each, and every internal node has one copied point by the same partition induction. All perfect partitions survive pointwise and each set grows by one. The resulting target is the original cyclic word, so it burns by t. This proves both directions, including D=0: the extra +1 in the threshold is essential to leave at least one neutral start for reverse insertion.

Repeatedly apply the operation whenever k>2 and a neutral run has length at least r(D+1)+1. The support size of c and M,D do not change. At termination either k=2, or each of at most M neutral runs has length at most r(D+1), interspersed with at most M nonzero starts. The claimed finite-kernel length bound follows. Since M<=B, it is O(r B^2). This gives a second exact finite reduction, compatible with the automaton algorithm. The proof does not claim that deleting an arbitrary shorter neutral run is safe.

## 4. Exact ternary finite times

The following exhaustive computation uses only literal perfect partitions, with the seed characterization from Section 1. Dihedral symmetry of the relabelled rim fixes z and preserves the seed family and every synchronous layer. The program first enumerates every k-subset of 3k points and marks all members of each dihedral orbit, keeping its least numerical representative. Initially it burns precisely rim vertices with no empty 3-window.

For rounds 1..4, enumerate a burned orbit representative U and every burned actual vertex V. If disjoint, burn the literal complement of U union V and its entire orbit in the next layer. This is complete: any partition witness pair can be transformed by a dihedral symmetry sending its first member to a representative, and its other member remains burned. For subsequent rounds enumerate every unburned representative A, and every unordered bipartition of its 2k-point complement into k-sets, selecting the first set by requiring it to contain the least complementary point. Accept exactly when both are already burned. This is a complete enumeration, not a random search. Separate pending and burned bitsets prevent any within-round reuse. The symmetry argument establishes the exact layer recurrence.

The resulting numbers of newly burned orbits at t=1,2,... (one initial seed orbit in each case) are:

| k | actual vertices | orbits | new orbits by round | exact T_cyc |
|---:|---:|---:|---|---:|
| 3 | 84 | 9 | 2,1,4,1 | 4 |
| 4 | 495 | 30 | 2,2,11,14 | 4 |
| 5 | 3003 | 126 | 3,2,24,82,14 | 5 |
| 6 | 18564 | 588 | 3,3,43,332,206 | 5 |
| 7 | 116280 | 3012 | 4,3,69,1038,1896,1 | 6 |
| 8 | 735471 | 16236 | 4,4,104,2730,13247,146 | 6 |
| 9 | 4686825 | 90750 | 5,4,147,6279,78875,5439 | 6 |
| 10 | 30045015 | 519519 | 5,5,202,13114,408272,97920 | 6 |

The last nonempty layer exhausts the full orbit census. The prior analytic lower bound q^T>=q(q+1)(k-1)-(q if T even,1 if T odd), q=2, independently rules out one fewer step in each listed case. The k=3,4 values are earlier results; k=5..10 are new. [C++17 exact replay](../sims/cyclic_clock_exact_agent8.cpp), [complete stdout](cyclic-clock-exact-agent8-counts.txt). Compile with g++ -O3 -std=c++17 (optionally -mbmi2 on supported x86 CPUs for faster subset deposition), then run the executable with one k in 3..10. At k=10 the dense bitsets use about 256 MiB in total and round five tests 13,845,901,935 unordered candidate pairs; the exhaustive run completed locally. No untested k or empirical extrapolation is asserted.

## Status and next obligations

The exact finite-state and neutral-run reduction theorems are analytic, with no computational premise. The finite clock values are complete executable enumerations; a general matching upper bound at the parity threshold remains open. In particular ternary k=11,12 at six steps are the first untested global cases. The new reduction offers an independent fixed-depth local classification route, and the exact census supplies constraints for any conjectured all-k formula. No new original problem or promotion claimed. Independent reconstruction of the splice/automaton and independent replay of the finite certificate are requested.
