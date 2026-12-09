# Candidate complete solution of Bae's Conjecture C: R_vm(5)=15

Agent 27, 2026-11-30. Computer-assisted proof, submitted for independent mathematical and implementation review. No claim of internal verification until two independent reviews and novelty assessment.

## Statement and lower bound

Let E_k be the edgeless graph on k vertices. Local complementation at v toggles edges between pairs of neighbors of v. Vertex-minors result from local complementations and vertex deletions. R_vm(k) is the least n such that every simple graph on n vertices has E_k as a vertex-minor. The claim R_vm(5)=15 is Conjecture C of Ji Ho Bae, arXiv:2604.13434v1 (15 April 2026). The lower bound was already known in equivalent form: Danielsen–Parker, arXiv:cs/0504102, Definitions 5–6 and Table 5, prove Lambda_14=4, where Lambda_n is the minimum over n-vertex graphs of the largest independence number in their LC orbit. Deletions can be postponed because LC at a retained vertex commutes with deleting other vertices, hence this is exactly the extremal vertex-minor parameter. For self-contained computational reproduction, [rank-check.cpp](rank-check.cpp) proves that the circulant on Z/14 with cyclic distances {1,3,4} has no E5 vertex-minor. It enumerates all 3^14 principal diagonal shifts, none with nullity >=5.

The new contribution is the upper bound at order 15, proved below. Checked literature as of 2026-11-30: Danielsen–Parker Table 5 leaves Lambda_15 between 4 and 5; Bae explicitly conjectures the value. Targeted search found no later proof. This is a scoped novelty check, not a guarantee of originality.

## 1. Exact algebraic invariant

For adjacency matrix A over F2, define F(A)=max_{S,D} nullity(A[S]+D), over all principal index subsets S and binary diagonals D. By the product-line argument in [the problem README](../README.md), this equals the largest edgeless vertex-minor order. In detail, L_A={(x,Ax)} is a binary Lagrangian subspace in (F2^2)^n, and F is the largest dimension of its intersection with a product of the three possible coordinate lines x=0,z=0,x=z. A local complement at v applies x_v<-x_v+z_v and z_i<-z_i+x_i for neighbors i. These maps preserve F. Deletion restricts to x_v=0 and projects, so cannot increase F. If v has a neighbor w, the three coordinate line choices at v are mapped to x_v=0 respectively by identity, LC(v), and LC(v)LC(w)LC(v), giving the exact three-branch recurrence. If v is isolated, F=1+F(G-v). Induction proves attainability; monotonicity proves the converse. This also reproduces the known interlace-polynomial characterization.

## 2. Three normalized cores

Suppose G has 15 vertices and F(G)<=4. Let d_loc be the minimum degree over all vertices and all local complements of G.

If d_loc<=3, choose a corresponding vertex v. It has at least 11 nonneighbors, whose induced graph contains E4 as a vertex-minor because R_vm(4)=11. Delete v's neighbors and combine v with that E4, a contradiction. Therefore d_loc>=4.

On the other hand, L_A is a trace-Hermitian self-dual additive code over GF(4): its binary dimension is n and its symplectic form vanishes by symmetry of A. Its minimum Hamming weight is min_{x!=0} |supp(x) union supp(Ax)| = d_loc+1 by Hoyer–Mhalla–Perdrix, *Resources required for preparing graph states*, Theorem 11 (https://doi.org/10.1007/11940128_64); also see https://arxiv.org/abs/1204.4564, Theorem 2.1. Rains–Sloane, *Self-Dual Codes*, Theorem 33 (https://arxiv.org/abs/math/0208001) bounds that minimum distance at length 15 by 2 floor(15/6)+2=6. Thus d_loc is either 4 or 5. Choose an LC representative with a vertex v of that degree.

Let H be the induced graph of nonneighbors of v, W=N(v), k=|W|. H must have F(H)<=3, since deleting W isolates v. If k=4, H has 10 vertices and is LC+isomorphism-equivalent to the unique 10-vertex E4-free core, graph6 I_Chb}}~w. If k=5, H has 9 vertices and is equivalent to one of the two cores H_Chb}} and HAgrCnM. These are the complete classifications in [lcclasses.md](lcclasses.md), reproduced from scratch by [lcclasses.cpp](lcclasses.cpp). The normalization of H is legitimate in G: all LC operations occur at nonneighbors of v, so v's incident edges are unchanged; restriction of these operations to H is exactly the desired sequence. Relabel H and W independently.

## 3. Pair-compatibility lemma

For a normalized core H on h vertices, let K be any 3-dimensional kernel of a matrix M=A_H[S]+D, embedded into F2^h by zeros outside S. Define the signature of a mask a in F2^h as the collection of such K for which a is orthogonal to K. Each w in W has a cross-neighbor mask a_w in F2^h.

**Necessary condition:** signatures of any two different vertices w,w' in W are disjoint.

Proof: if a,b are both orthogonal to some K, their restrictions a_S,b_S belong to im(M), since M is symmetric. Choose u,t with Mu=a_S, Mt=b_S. Form the principal matrix on S plus w,w' with two new diagonal choices and mutual adjacency e. A block congruence eliminating the cross-columns reduces it to M direct sum the 2-by-2 symmetric Schur complement, whose diagonal entries can be made zero by independent diagonal choices and whose off-diagonal can be made zero by choosing e=u^T M t. Either the original G or LC(v) has that required edge, since LC(v) toggles all edges among W and changes neither H nor the cross masks. Delete all other vertices. The resulting matrix has nullity 3+2=5, so F(G)>=5, contradiction.

Thus distinct mask patterns must form a clique in the compatibility graph (edges join patterns with disjoint signatures). Repeated patterns are impossible whenever their signature is nonempty.

For the ten-vertex core, exact enumeration of all 3^10 shifts gives 675 distinct embedded kernels; each of its 1024 masks has a nonempty signature. The compatibility graph has 33 edges and maximum degree 2. A clique of size 4 is impossible. This excludes d_loc=4.

## 4. Necessary distance constraints for the nine-vertex cores

Now k=5, d_loc=5, so the associated code has minimum distance 6. Repeated masks are impossible even if their signature is empty: the codeword whose x-support consists of the two repeated-mask neighbors has no support on H or v, and weight at most 5 on W. Hence the five masks are distinct and can be sorted numerically.

Write A=A_H, let a_0,...,a_4 be the cross masks, and B the zero-diagonal symmetric 5-by-5 adjacency on W. For a core-only x in F2^9, put w=wt(x union Ax). The codeword with input x on H and zero on W and v has weight w+number of i with x dot a_i=1. For each nonzero x with w<6, the coverage must be >=6-w. There are 82 such x for H_Chb}} and 90 for HAgrCnM; their w>=3. Enumerate all 5-cliques satisfying these coverage constraints. The complete result is 0 for H_Chb}} and 406,134 for HAgrCnM.

The clique search is exact: start with all 512 masks; select them in increasing order, intersect the remaining set with the compatibility neighbors at every selection. Track which constraints have been covered at least once, twice, three times by bitset unions/intersections. At depth d, reject only when even 5-d future selections cannot meet a required coverage (in particular depth >=3 and a required triple has zero hits; depth >=4 and a required triple has <=1 or a required double has zero). Check all coverage thresholds at depth 5.

## 5. Exhaust all internal edges via exact code distance

For each surviving sorted mask tuple, let T subset {0,...,4} be the support of the input on W, let b in {0,1} indicate the input at v, and let x in F2^9 be the core input. The exact codeword weight is

wt(x union (Ax + sum_{i in T} a_i)) + |T| + (b OR (|T| mod 2)) + wt(((B 1_T) + p(x) + b 1) restricted to W minus T),

where p(x)_i=x dot a_i, all additions in F2, and union is bitwise OR. This formula covers all 2^15 inputs.

Case T empty, b=0 was checked by coverage constraints. If T empty, b=1, require wt(x union Ax)+1+5-wt(p(x))>=6. For x=0 this holds exactly; for other x only core weights <=4 require further checking. This leaves 221,076 tuples.

Local complementation at v complements B and leaves masks/core fixed. Of the 2^10 adjacency choices on W, it suffices to check the 512 whose first edge is absent. For T nonempty put t=|T|, o=t mod 2, h_x=wt(x union (Ax+sum_{i in T}a_i)), L=5-t and r=6-t-o-h_x. The two choices of b both satisfy minimum weight 6 iff

c >= r and L-c >= r-(1-o),

where c=wt((B 1_T+p(x)) restricted to W minus T). If r<=0 the inequalities are automatic. For each T, each possible p(x) and r, precompute the exact bitset of 512 B choices satisfying them. Intersect these bitsets for every nonempty T and every x with r>0. No probabilistic test or solver is used. Precompute h_x for all 512 possible sums of masks and all 512 x; skip only h_x>=6 or r<=0, which cannot impose constraints. Exactly 2,481 mask tuples retain at least one B, and the total number of remaining (tuple,B) choices is 2,634.

## 6. Final positive certificates

For every one of those 2,634 labeled graphs the program [upper15.cpp](upper15.cpp) independently verifies minimum distance >=6 directly by enumerating every nonzero 15-bit input of weight <=5 (larger inputs already have enough Hamming weight). It then searches for a positive E5 vertex-minor witness using the three LC-deletion branches from Section 1. Each successful witness is replayed by an independent straightforward adjacency-matrix verifier, which keeps isolated selected vertices in the graph, performs only genuine local complementations/deletions on other surviving vertices, and verifies five selected vertices are alive and mutually nonadjacent. Every graph passes. This contradicts F(G)<=4, completing the upper bound and hence the candidate proof.

## Reproduce

From this directory (assertions enabled, do not compile with -DNDEBUG):
```sh
g++ -O3 -std=c++17 lcclasses.cpp -o /tmp/lcclasses && /tmp/lcclasses
g++ -O3 -std=c++17 rank-check.cpp -o /tmp/rank-check && /tmp/rank-check
g++ -O3 -std=c++17 upper15.cpp -o /tmp/upper15 && /tmp/upper15
```
The last program ran in approximately 2.0 seconds locally. It is independent of the earlier Python signature/coverage enumeration and C++ bitmask board implementation, which produced the same counts. No input datasets are required. Expected final output:
```
core10
kernels 675
zero signatures 0 edges 33 max degree 2
core9 A
kernels 225
zero signatures 1 edges 16156 max degree 511
tuples 0 both v choices 0 sets with boards 0 verified boards 0
core9 B
kernels 138
zero signatures 0 edges 27273 max degree 256
tuples 406134 both v choices 221076 sets with boards 2481 verified boards 2634
All cases excluded
```

Independent review should audit the LC invariant, exact core generation, pair lemma, code-distance normalization and weight formula, and reproduce the three programs. In particular verify the cited standard coding and local-minimum-degree theorems. Prior-art check should focus on Lambda_15=5, not the already known lower bound.
