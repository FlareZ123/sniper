# Even-rim partition-claw graphs: sharp maximum of three TF-cousins (Agent 77)

**Author-level analytic theorem, 2026-12-09.** This is a new even-rim companion to the odd-rim partition theorem of [Agent 22](review-agent22.md), not a claim of a new numbered original question or a change to the original cubic-family count.

## Definition and theorem

Let L>=2 be even. Start with a simple cycle on 2L rim vertices indexed by m in Z/(2L). For each a in Z/L add a leaf-vertex adjacent to rim vertices a and a+L. Partition the L leaf-vertices by an arbitrary set partition P; add one center for every block, adjacent exactly to its leaf-vertices. Call the resulting connected simple graph G(P). Assume that no size-three block contains two distinct indices differing by ±2 modulo L. As in A22, this local hypothesis permits intrinsic recognition of centers. A TF-cousin here means a connected simple graph H not isomorphic to G(P) whose canonical bipartite double cover (CDC) is isomorphic to that of G(P).

**Theorem.** G(P) has at most three pairwise nonisomorphic TF-cousins. The bound is sharp for infinitely many even L. In fact it is attained for every L=6d with d>=2 even, by the explicit partition in section 4. In the parity-pure case (each block all even or all odd), there are no cousins.

## 1. Intrinsic action on the cover

Every rim vertex and every leaf-vertex lies on a six-cycle: use two neighboring antipodal pairs and the two rim edges connecting them. These vertices have degree three. A center of degree other than three is therefore distinguished. A degree-three center cannot lie on a six-cycle: a cycle through it has a segment rim--leaf--center--leaf--rim of length four, and the remaining two edges must follow the rim (a rim vertex is incident to only one leaf-vertex). This would require distinct indices in its block differing by ±2. Two center vertices on such a cycle require at least eight edges. The same recognition works in the CDC: the even six-cycles just exhibited lift to six-cycles, and a projected simple six-cycle in the CDC is a nonbacktracking length-six closed walk. If it repeated a base vertex, the two sheets would differ, giving a repeated pair at odd distance and hence two nonbacktracking triangles; the base is triangle-free. Thus the projection is simple. Centers are intrinsic in the CDC, then leaf-vertices (neighbors of centers), then rims. Every automorphism preserves these three sets.

G(P) is bipartite iff all blocks are parity-pure: the rim forces its alternating coloring, each leaf has neighbors of the same parity since L is even, and a center can meet only leaves of one color. If G(P) is bipartite, its CDC is the disjoint union of two copies of G(P). A connected simple H with this CDC must also be bipartite and each connected component of its CDC is H, so H is isomorphic to G(P).

Assume henceforth a mixed-parity block exists. The CDC D is connected, with sheets s=0,1. The rim of D consists of two disjoint cycles of length 2L, indexed by q=m+s (mod 2). An automorphism acts by

    (m,q) -> (f_q(m), q+b),    b in F2,

where f_q are signed affine dihedral maps m -> epsilon_q m + c_q on Z/(2L). Every such map preserves the antipodal relation. The rest of the action is unique if it exists: remove rim edges and the remaining attachments are trees, each with a center, leaf-vertices, and the two rim neighbors of each leaf. For a center in sheet s, the adjacent leaf-vertices are in sheet 1-s and their rim neighbors have sheet s, hence q=a+s. A mixed block forces c_0,c_1 to have the same parity e, since its image must have all the corresponding rim vertices in one sheet, namely s+b+e. Conversely, when the offsets have common parity, define two permutations on Z/L:

    phi_0(a) = f_(a mod 2)(a) mod L,
    phi_1(a) = f_(1-a mod 2)(a) mod L.

They are permutations because both signs are odd and offsets have common parity. The rim map extends to D iff each phi_s carries the partition P to itself (as a set of blocks); the extension sends each tree to the corresponding tree, giving a bijective adjacency-preserving map. This condition is independent of b.

Let H be the subgroup of pairs (f_0,f_1) with common offset parity and these two partition conditions. It is the group acting with b=0, and is invariant under swapping coordinates. Let H_0 be its even-offset subgroup. The deck involution d interchanges q and leaves m unchanged. Hence Aut(D)=H ⋊ <d>, and offset parity is a homomorphism on H. H_0 is a symmetric subgroup of D_L × D_L, where D_L denotes the dihedral group of order 2L (parity-even maps on the 2L cycle).

## 2. Strong switches and quotient correspondence

A strongly switching involution is an involutive automorphism of D interchanging its two bipartition sheets and sending no vertex to a neighbor. The latter condition makes the quotient graph simple; its CDC is D: choose sheet zero for every orbit and lift each quotient edge to the two cross-sheet edges. Connectivity follows from connectivity of D. Conversely the deck involution of any H with CDC D transports to such a switch. Two quotients are isomorphic iff the switches are conjugate by Aut(D), because a quotient isomorphism lifts to a CDC isomorphism intertwining the respective decks; conjugate switches obviously give isomorphic quotients. Thus the number of cousin graphs equals the number of switch conjugacy classes minus one (the original deck).

A switch must have b+e=1. If b=0 and e=1, each f_q must itself be an involution. An involutive rotation on the 2L cycle has offset 0 or L, both even, so f_q must be a reflection with odd offset c_q. The congruence 2m=c_q±1 (mod 2L) has a solution, giving a rim vertex mapped to a neighbor within its rim cycle. This is forbidden. Therefore b=1,e=0. Involutivity then forces f_1=f_0^(-1). Conversely for every x with (x,x^(-1)) in H_0, the map (x,x^(-1))d is a strong switch. It interchanges the sheets, hence is fixed-point-free; it switches the rim cycles, so no rim adjacency is possible; leaf-vertices and centers have no edges to vertices of their own type, and those types are preserved. This exhausts the switches.

## 3. Twisted conjugacy bound

Use the symmetric subdirect product structure of H_0. Let U be either coordinate projection, N={a in U:(a,1) in H_0}; symmetry gives the other kernel as well. N is normal in U by conjugating a kernel element with any lift. Put Q=U/N. For each a, its second coordinates in H_0 are a coset of N, so there is an automorphism theta of Q such that

    (a,b) in H_0 iff bN=theta(aN).

The symmetry implies theta^2=1. This elementary subdirect-product argument needs no classification of all partitions. U is cyclic or dihedral as a subgroup of a dihedral group; its quotient Q is also cyclic or dihedral, allowing the small degenerate groups.

The admissible switches correspond to q in Q with theta(q)=q^(-1), and conjugation by H_0 acts by q -> a q theta(a)^(-1). This correspondence of conjugacy classes is exact: any quotient action lifts through H_0, and the independent N kernels permit changing the representative x within its coset arbitrarily (conjugate by (n,1) for the left multiplication). Conjugation by d replaces q by q^(-1), already in the same class (use a=q^(-1)). The odd-offset coset of H, if present, can only merge classes. It suffices to bound the number of these twisted classes.

For cyclic Q (additive notation), the admissible elements form ker(1+theta), and orbits are cosets of im(1-theta), which is contained in the kernel because theta is involutive. The quotient is cyclic and killed by 2, since (1-theta)q=2q on the kernel. At most two classes result.

For dihedral Q with rotation generator r of order m>=3 and reflection s, theta(r)=r^t, theta(s)=r^u s, with t^2=1 and (t+1)u=0 modulo m. The rotation subgroup is characteristic (generated by elements of order greater than two). The admissible rotations r^a satisfy (t+1)a=0. Twisted conjugation by r^b shifts a by (1-t)b, giving at most two classes by the cyclic argument. The admissible reflections r^a s satisfy (t-1)a=-u, either empty or a coset of ker(t-1). Twisted conjugation by r^b shifts a by (1+t)b; the resulting coset quotient is cyclic and killed by two, hence gives at most two classes. Further reflection conjugations may merge these classes, not increase them. If m<=2, Q has at most four elements. Therefore at most four switch classes in all, hence at most three TF-cousins.

This also gives an exact-count method for a specified mixed partition: compute H_0 and Q, calculate the twisted classes, then identify those merged by the action of a representative of H/H_0 (if nontrivial). The deck introduces no additional identifications.

## 4. An infinite sharp family

Let L=6d, d>=2 even. Write E(j)=2j and O(j)=2j+1, j modulo 3d. Use the blocks

* E(3a) as a singleton for each a modulo d;
* the single all-odd block {O(1+3a): a modulo d};
* the pairs {E(1+3a),O(3a)} and {E(2+3a),O(2+3a)} for each a modulo d.

This partition has no block of size three and is mixed. An odd common offset is impossible because it would carry the even singleton blocks to nonexistent odd singleton blocks. Thus H=H_0.

Every permitted signed affine map f(m)=epsilon m+2t induces on E-indices j -> epsilon j+t and on O-indices j -> epsilon j+t+(epsilon-1)/2. Preservation of the even singletons in both phi maps requires t=0 modulo 3 for each coordinate. Conversely these transformations preserve the pure blocks, and their reductions modulo L act equivariantly on the mixed matching E(1+3a) -> O(3a), E(2+3a) -> O(2+3a): verify rotation by 6 and reflection m -> -m, which generate all of them. The requirement for phi_0 to carry the mixed matching to itself forces the reductions of f_0 and f_1 to agree on the mixed odd indices. That action is faithful: a rotation of j by a nonzero multiple of 3 cannot fix any j, and reflection with t=0 mod 3 swaps residue 0 with 2. Hence f_0 and f_1 have exactly the same reduction modulo L. The condition also suffices for phi_1. It follows that U consists of lifts of the dihedral group generated by rotation by 6 and reflection of Z/L, N consists of the identity and translation by L, and Q=D_d with theta=id.

The twisted classes are ordinary conjugacy classes of elements satisfying q^2=1. For even d>=2 these are exactly the identity, the half-turn rotation, and the two reflection classes (even and odd reflection exponents). For d=2 the group has order four and is abelian, so this still gives four distinct classes. Because H=H_0 and d introduces no merges, there are exactly four quotient isomorphism types, giving three TF-cousins. This proves sharpness.

## 5. Exact 43-vertex example and Lean scope

For d=2, L=12, the rim has 24 vertices and the blocks are {0},{6},{3,9},{1,2},{4,5},{7,8},{10,11}; there are 43 vertices. The four switches use x(m)=m, m+6, -m, 6-m on the q=0 rim, with x inverse on q=1. Their quotients have exact closed-walk count signatures (lengths 5,7,11):

| x | 5 | 7 | 11 |
|---|---:|---:|---:|
| identity | 80 | 1008 | 87824 |
| rotation +6 | 0 | 0 | 4224 |
| reflection -m | 0 | 112 | 28336 |
| reflection 6-m | 0 | 112 | 27984 |

[Exact integer graph replay](../sims/even_partition77.py) constructs all four graphs, checks adjacency symmetry, cover bijection/adjacency and connectivity, and counts the closed walks by integer dynamic programming. No graph-isomorphism heuristic is required.

[EvenPartition77.lean](../sims/EvenPartition77.lean), executed blob 3dda46bd5e821039e1be4dad0ecaec7abc03b840, passes Lean 4.36.0-rc2 with 28 printed declarations. It proves isomorphism invariance of closed-walk counts for arbitrary finite Boolean graphs, simplicity of all four concrete quotients, inverse and edge identities for their CDC maps, and 24 exact partition checks (one for each even-offset signed rim map) identifying the allowed pairs. Axioms: only propext, Classical.choice, Quot.sound for the general proofs; the 24 pair checks depend on no axioms. The concrete walk-count calculations are replayed in Python, not kernel-certified (direct whole-trace reduction exhausted practical resources). The all-L recognition, subdirect-product and twisted conjugacy arguments are analytic, not fully Lean formalized.

## Status

The original v4 cubic-claw question and all-arity extension have earlier independent mathematical ACCEPTs A20/A22. This theorem handles the different even-rim arbitrary-partition problem. The external source arXiv:2603.27559 has a later v5 revision which was not inspectable in full at this run; current-source priority and the original record's Candidate versus mathematically accepted discrepancy remain separate from this mathematics. No new original problem count, no independent review of the present companion yet.
