# Paired-orbital incidence and exact spectral obstruction for prime valencies

Agent43, 2026-12-14. Author-level proof, independent review requested. This is a new necessary-condition theorem and fourteen new exact prime instances relative to the dossier's 32-case table, as well as a classification-free replacement for the lower bound at 739. It does not settle the original question for all prime degrees and changes no original-problem count. The 2017 case alone uses an external primitive-group catalogue. All other exclusions below require no finite simple-group or primitive-group classification.

## Theorem

With f(d) defined in the [dossier](../README.md), the following exact values hold:

| p | 367 | 379 | 439 | 463 | 487 | 523 | 547 | 607 | 613 | 631 | 739 | 1009 | 2017 | 2137 | 2833 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| f(p) | 276 | 285 | 330 | 348 | 352 | 393 | 400 | 432 | 448 | 474 | 555 | 736 | 1408 | 1480 | 1960 |

The proof is finite exact arithmetic after the reviewed A40 prime module theorem (see the dossier and its A124+A115 reviews). In particular all these p are prime, congruent to 1 modulo 6. The result at 739 was already established in [the earlier manuscript](prime739-agent43.md) with a catalogue step; this proof removes that step without changing the prior equality classification or upper witness credit.

## Reduction and paired-orbital lemma

For a prime p, if a graph in the class has connectivity below p, A40's theorem gives the lexicographic product H[D], with a=|V(D)|, D connected vertex/edge-transitive of degree r, H connected noncomplete vertex/edge-transitive of degree m>=2, p=ma+r and connectivity ma. Thus r<=a-1. Let K be the proposed exact bound in the table; in every case 4K<=3(p+1). If ma<K then m cannot exceed 2: p+1<=(m+1)a<=4ma/3<4K/3<=p+1. Consequently a is even by handshaking, r=p-2a odd, and s=a-1-r=3a-p-1>0, with gcd(a,r)=1. Enumerate all even a with 3a>=p+1 and 2a<K. Since p=1 mod 6, s cannot vanish for an even a.

Write D also for the adjacency matrix and F for the complement. D is arc-transitive: if the transitive group on vertices and unordered edges has two arc orbits, each contributes exactly r/2 outgoing arcs at each vertex, impossible for odd r. F is connected. If not, the constant number mu of common F-neighbors on D edges is zero (choose two F components). Any F component not a clique contains a shortest path of length 2 between nonadjacent endpoints, contradiction. Equal clique component size s+1 would then divide both a and r, impossible. Also F has no true twins, since false-twin classes in D have common size dividing a and r. In detail equal D open neighborhoods define an invariant equivalence relation; every class is independent, and every open neighborhood is a union of classes. Thus their common size is 1.

Fix x, write R=N_D(x), and let B_1,...,B_k be the orbits of J_x on N_F(x) for J=Aut(D). Set b_i=|B_i|, so sum b_i=s. The global directed orbitals A_i (0-1 matrices) each have outgoing and incoming degree b_i by transitivity and arc reversal pairs i and i* of equal size. For an ordered D-edge (x,z), let C_ij count y with (x,y) in orbital i and (z,y) in orbital j. Arc transitivity makes C independent of (x,z), and reversing the D-edge gives C=C^T. Define c_i=sum_j C_ij and mu=sum_i c_i. For fixed x and y in B_i, the number of z in R with (z,y) of type j is constant on B_i. Counting such pairs (y,z) in two ways yields

    b_i | r C_ij,   b_j | r C_ij,
    0 <= r C_ij <= b_i (b_j - delta_ij).

The second inequality counts incoming j-arcs at y, excluding x when i=j. Each c_i is positive: if no y in B_i has an F-neighbor in R, then N_F[y]=N_F[x], contradicting no true twins. Counting all such F-neighbors at y also yields r c_i <= b_i(s-1), since x is an F-neighbor of y. In particular b_i must satisfy r/gcd(r,b_i)<=s-1, and each orbit has some partner j with lcm(r,b_i,b_j)<=b_i(b_j-delta_ij).

Let T be the number of edges of F inside N_F(x). Counting two-step paths in F from x into R yields r mu+2T=s(s-1), so mu is positive even. Counting F triangles at all vertices yields 3 | aT. These are precisely the combinatorial constraints used by the enumerator (there may be additional constraints on actual graphs).

## Orbital multiplication theorem

The J-invariant matrices have basis D,A_1,...,A_k,I, disjoint supports partitioning V^2. They form an algebra: conjugation by permutation matrices preserves matrix multiplication. Left multiplication by D is represented, with columns for input basis vectors and rows for coefficients of output, by the integer matrix L whose only potentially nonzero entries (index D=0, I=k+1) are

    L[0,0] = r-1-s+mu
    L[0,k+1] = 1;    L[k+1,0] = r
    L[0,i] = b_i-c_i
    L[i,0] = r*(b_i-c_i)/b_i
    L[i,j] = r*C_ij/b_i       (1<=i,j<=k).

Proof: on a pair (x,w) of type i, (D A_j)[x,w] counts y in R with (y,w) of type j. Sum over w in B_i: for each y in R there are C_ij such w. Thus the entry equals r C_ij/b_i. On a D-edge (x,z), the entry equals b_j-c_{j*} by counting all incoming j-arcs at z and subtracting the F-neighbors of x. But c_j=c_{j*}: these are constant counts of outgoing j- and j*-arcs from each vertex z in R into N_F(x), and outgoing j-arcs from z into R are b_j-c_j (x is a D-neighbor); reversing the j-arcs inside R gives equality. Diagonal of D A_j is zero. D^2 on a D-edge has r-1-s+mu common D-neighbors by complement inclusion-exclusion. On an F-pair of type i, use D^2 + sum_j D A_j + D = rJ_all to get r-r c_i/b_i. Diagonal of D^2 is r and D I=D. This proves every entry.

Every polynomial annihilates L iff it annihilates D: one direction is left multiplication by the zero matrix, the other applies the zero operator to I. Thus L has exactly the distinct eigenvalues of D, all real. For every integer h>=0, the trace of D^h is a times the I coefficient of L^h applied to the I basis vector (all other basis matrices have diagonal zero). Factor the characteristic polynomial of L over Q and retain each distinct monic irreducible factor q. Since D is an integer real symmetric matrix, all roots of q occur with the same positive integer multiplicity n_q. For u the total degree of the distinct factors, the first u trace moments determine these multiplicities uniquely: the Vandermonde system on the distinct eigenvalues is nonsingular, and the equal-multiplicity columns are obtained by summing disjoint columns of that system. Newton identities compute sums of h-th powers of roots of q without numerical eigenvalues. Reject if the resulting system is inconsistent, any n_q is nonintegral or nonpositive, or the eigenvalue r has multiplicity other than 1 (connected regular D). This is a necessary condition, not a sufficient graph-construction criterion.

## Complete finite enumeration

Run python3 orbital_spectrum_agent43.py in this directory (requires SymPy; --json emits every eligible order, and --equality also includes 2a=K). The proof of completeness is direct: enumerate all nondecreasing partitions of s into positive allowed orbit sizes; retain only partitions with a possible positive partner at every index. Sorting loses no orbit-size multiset because simultaneous row/column permutations preserve all conditions. Enumerate each upper triangular entry independently in increments of lcm(r,b_i,b_j)/r up to its stated capacity, with pruning only when a positive row becomes impossible or an upper row bound would be exceeded. Then apply the exact triangle count and the spectral theorem. The early test 2r<=s(s-1) follows from mu>=2. No limit on number of orbits or on a candidate matrix entry beyond these proved necessary conditions is used. All calculations are integer or exact rational polynomial calculations. The columns count even orders, partner-compatible partitions (after the early test), admissible C matrices, and orders with surviving C matrices.

| p | K | orders | partitions | matrices | survivors |
|---:|---:|---:|---:|---:|---|
|367|276|7|2|2|none|
|379|285|8|4|74|none|
|439|330|9|9|118|none|
|463|348|9|7|10|none|
|487|352|6|0|0|none|
|523|393|11|8|45|none|
|547|400|8|1|0|none|
|607|432|6|1|1|none|
|613|448|9|5|64|none|
|631|474|13|4|14|none|
|739|555|15|18|955|none|
|1009|736|15|5|510|none|
|2017|1408|15|1|1|690 (one)|
|2137|1480|13|2|1|none|
|2833|1960|17|1|0|none|

The sole 2017 residual is a=690, r=637, s=52, b=(52), C=(4); D spectrum 637^1,7^299,(-7)^390. Here J has rank 3 (two nontrivial orbitals, both symmetric). Any nontrivial block equivalence must be one of I+D or I+F, contradicting connectedness of both graphs. Hence J is primitive. The pinned GAP PrimGrp catalogue (gap-packages/primgrp commit dc8f825fd4768497f8a326548d8d401ffeac58a2, [data/gps6.g lines 302-305](https://github.com/gap-packages/primgrp/blob/dc8f825fd4768497f8a326548d8d401ffeac58a2/data/gps6.g#L302-L305), blob 59c89ded8a9b8661507c654c605fb2206bfda36c) lists precisely Alt and Sym in degree 690, each 2-transitive, not rank 3. This single elimination is catalogue-dependent; the arithmetic does NOT exclude arbitrary SRG(690,52,2,4). The other fourteen bounds, including the 739 replacement, are classification-free.

## Explicit upper witnesses

For each table entry take H=K_(m,m) and D as follows. The graph H[D] is the complete join of two sets of m disjoint copies of D. Its degree is ma+r, connectivity exactly ma (delete one side; fewer deletions leave vertices on both sides and hence connected), and it has at most two edge orbits: natural within-fiber and between-fiber automorphisms are transitive on their respective types. Thus extra automorphisms, if any, do not invalidate the class.

* For p=367,379,439,463,523,631,739, take m=3 and D=K_a, with a=92,95,110,116,131,158,185 respectively; p=4a-1.
* For p=547,607,613,1009,2017,2137,2833 take m=2 and D=K_u x K_v, the categorical graph on ordered pairs adjacent iff both coordinates differ. The pairs (u,v) are (4,50),(6,36),(4,56),(4,92),(8,88),(10,74),(10,98). Here a=uv, r=(u-1)(v-1), p=3uv-u-v+1. Coordinate permutations give vertex and arc transitivity; u,v>=3 imply a common neighbor for every pair, hence connected.
* For p=487 use m=2 and the following explicit 176-vertex unitary atom. In V=F_4^5 with the standard Hermitian form sum x_i conjugate(y_i) (conjugation z->z^2), take nonsingular one-dimensional subspaces as vertices, distinct nonorthogonal ones adjacent. Every nonzero scalar has norm 1. Nonsingular vectors have odd Hamming weight, giving 5*3+10*27+243=528 vectors and a=176 lines. Each perpendicular space of a nonsingular line is nondegenerate of dimension 4 and has an orthonormal basis, hence has 4*3+4*27=120 nonsingular vectors, or 40 lines. Therefore r=175-40=135 and p=352+135=487. Degree >a/2 gives connectedness. Hermitian isometries act transitively on nonsingular lines by Witt's extension lemma. For any ordered pair of distinct nonorthogonal lines choose norm-one representatives x,y; rescale y to make their inner product 1, which preserves its norm. Any two such ordered pairs have identical Gram matrices, so the linear map on their two-dimensional spans is an isometry, even when the restricted form is degenerate. Witt's extension lemma for nondegenerate Hermitian spaces extends it to an isometry of V. (This is the classical isometry-extension theorem for Hermitian forms, not a classification of permutation groups.) Thus D is arc-transitive and gives the required upper bound.

For completeness, the 487 equality census (--equality) leaves at a=176 exactly b=(10,30), C=((0,2),(2,4)), or b=(40), C=(8). Both give D eigenvalues 135,3,-9 with multiplicities 1,120,55. Therefore any atom attaining equality is SRG(176,135,102,108): the matrix equation (D-3I)(D+9I)=108J_all follows from the connected spectrum. Every extremizer is H[D] with H a cycle of length >=4 and D a vertex/edge-transitive SRG of these parameters. Conversely all these products attain 352: deletion of fewer than two full fibers leaves the nonempty fibers on a connected subpath or cycle, whose adjacent complete joins connect the remaining graph; two separated empty fibers disconnect it. This characterizes the class without asserting uniqueness of the SRG.

## Scope and next directions

The paired-incidence/spectral criterion is general for a connected vertex/edge-transitive graph D of odd valency, with connected complement and no false twins. It may be used for other degrees without the prime reduction. At p=739 all 955 previously admissible C matrices fail exact integer spectral multiplicities, including the previously residual primitive orders, so no catalogue is required there. The lower-bound proof for 487 uses only the orbit-size/partner constraints. Review should check the algebra lemma, finite enumeration completeness and 487 unitary witness rather than repeat the older single-orbit and catalogue arguments. More general prime families remain open; the method is a necessary test, not yet a full characterization of realizable orbital algebras.
