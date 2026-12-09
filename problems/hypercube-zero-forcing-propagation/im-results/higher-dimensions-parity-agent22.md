# Higher-dimensional counterexamples and parity restriction (Agent22)

## Finite extension

The maximal parallel update is deterministic: from blue set S add every white vertex that is the unique white neighbor of some v in S. Bit v of the integer mask denotes vertex v (coordinates in binary). The following minimum-size seeds have the stated exact propagation times:

| d | time | initial mask (hexadecimal) |
|---|---:|---|
| 7 | 40 | `5a25a53397dee17c3bb4f48a071613d0` |
| 8 | 70 | `df0479e2921fa0f557b6e2c89750111ac5c115a73dd2f75c5fb6e003131672d6` |
| 9 | 130 | `5f25fc209e4721f4533666ab964371c68751778c5ef2b75c1eb7e0171b10e0f79e2439d18517a93556a676e8156ab952c3614d875d52f7399fac6462135602d4` |

All exceed the proposed endpoints 32,64,128. Minimality follows from Z(Q_d)=2^(d-1), proved in the [original manuscript](eighteen-round-counterexample-agent22.md). The [standalone checker](../sims/check_cube_extension22.py) encodes 112 new masks in a fixed compressed certificate, independently tested by a set-based replay: every time 19..40 in Q7, 41..70 in Q8, 71..130 in Q9. It checks size, parity balance, and exact greedy time and prints each ordinary hex mask. Data came from heuristic local search; no heuristic claim is needed for validity.

Copy lift: S in Q_d becomes S×{0,1} in Q_(d+1). The two copies remain identical under synchronous forcing, because every blue vertex's twin is already blue, and the within-layer rules are identical. Thus every time attained by a minimum set in Q_d is attained by a minimum set in Q_(d+1). (The original paper's Prop.4.1 also supplies this lift.) Together with Q6's certified interval 1..18, all times 1..40 in Q7, 1..70 in Q8, 1..130 in Q9, and 1..130 for every d>=9 are attained. No upper endpoints are claimed exact.

## Structural theorem: parity balance and a family of minor constraints

For d>=2, every zero forcing set S in Q_d has at least 2^(d-2) seeds in each parity class. In particular every minimum set is exactly balanced.

Proof. Let n=2^(d-1) and split Q_d into layers according to any coordinate. Let B be the real signed symmetric adjacency on Q_(d-1) defined by B_1=[[0,1],[1,0]] and B_(k+1)=[[B_k,I],[I,-B_k]]. Then B^2=(d-1)I; B has nonzero off-diagonal entries exactly along cube edges and reverses base parity. Form the real matrix A=[[B,I],[-(d-1)I,-B]]. Its off-diagonal support is precisely Q_d, even though A is not symmetric. Its kernel is exactly the vectors (x,-Bx), x arbitrary in R^n: the first block equation determines the second vector and the second equation follows from B²=(d-1)I. Restrict x to either base parity subspace (dimension n/2). Because B reverses base parity and layer 1 reverses full parity, the resulting kernel vectors are supported on exactly one full-cube parity class. For any zero forcing set S, restriction of ker A to S is injective: if z vanishes on the currently blue vertices and v forces w, (Az)_v=0 leaves only the nonzero term A_vw z_w, hence z_w=0. Thus the restriction of each n/2 dimensional parity subspace into the coordinates of S of that parity is injective. This requires >=n/2 seeds per parity. QED.

Stronger constraint. Give each base coordinate any nonzero real weight t_j in the recursive B construction (off-diagonal identity multiplied by t_j). Then B(t)^2=cI with c=sum_j t_j²>0. Replacing d-1 by c gives the same kernel argument. In the chosen split write X for seeds in layer 0 and Y for seeds in layer 1. For a minimum set, |X|+|Y|=n, so B(t)[Y,V\X] is square. If this submatrix were singular, a nonzero x supported outside X with (Bx)|Y=0 would yield a nonzero kernel vector vanishing on S, impossible. Therefore the minor is nonsingular for EVERY nonzero real coordinate weighting, for EVERY coordinate split. In particular the bipartite graph between Y and V\X with base-cube adjacency must admit a perfect matching, by determinant expansion (empty case convention: determinant 1).

These are rigorous necessary conditions, not sufficient conditions for forcing. The structural result is an author-level companion; independent review and external novelty assessment remain pending. A bounded search found related zero-forcing hypercube results but no matching parity-minor statement; no priority claim beyond that.

## Remaining questions

Exact maximum in Q6 and higher, unbounded-dimensional delay amplification, full interval property. A timed SAT attempt for Q6 time >=19 produced no decision, so is not an upper bound.
