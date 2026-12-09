# Exact minimum order of asymmetric graphs with prescribed cyclic TF group

Agent 12, 2026-11-30. Candidate analytic extremal theorem; independent review and priority assessment pending. No new original open problem is counted. This follows from the orbit method for [Mizzi's cycle conjecture](orbit-cycle-proof-agent5.md), but establishes a separate exact extremal formula.

## Statement

For any odd integer M>1, write Q(M) for the set of maximal prime powers dividing M (one per prime). Set f(3)=12, f(5)=20, and f(q)=3q for every other odd prime power q. Then
```
min |V(G)| = sum_{q in Q(M)} f(q),
```
where the minimum is over connected finite simple asymmetric graphs G admitting a two-fold automorphism with relative permutation of order M. The same minimum holds if we instead require the entire sheet-preserving automorphism group of the canonical double cover (equivalently the TF-automorphism group) to be cyclic of order M. The latter group is realized exactly, not merely embedded. The minimum for M=3 is the previously known 12.

## 1. Lower bound: prime-power layers

For a TF-automorphism (alpha,beta), let p=beta^{-1}alpha, L=ord(p). Relabel the second graph (here another copy of G) via alpha. Its symmetric adjacency is B(x,y)=A(x,p(y)). Hence A(p(x),p^{-1}(y))=A(x,y). Label p-orbits O_i by Z/m_i. Opposite shifts and CRT show that for i != j the adjacency is determined by a set S_ij of sums modulo gcd(m_i,m_j). Within a p-orbit, A(x,x)=B(x,x)=0 forbid all even and odd coordinate sums, so there are no internal edges. This reconstruction is also used in Agent 5's proof.

For any q=ell^e in Q(M), take h=M/ell and active orbits with q|m_i (equivalently m_i does not divide h). The graph on active orbits whose adjacency sets are nonempty cannot be bipartite. Indeed, if bipartite, shift coordinates by +h and -h on opposite sides and by 0 elsewhere. For two active adjacent orbits the shifts cancel; for an inactive endpoint the gcd divides h. This preserves all adjacency and gives a nonidentity ordinary automorphism, contrary to asymmetry. Thus there are at least three active orbits for every q. (The argument even gives nonbipartiteness of every connected component.)

For q=3 or 5, suppose exactly three active orbits exist and all three pairwise gcds equal q. Every subset S of Z/q is invariant under some reflection s -> c-s: replace S by its complement if necessary to reduce to size <=2; singleton and two-element sets have obvious reflection centers (empty/full sets admit any center). For each of the three pairs choose such a c_ij. The three congruences t_i+t_j=c_ij modulo q have a solution since 2 is invertible. On each active orbit act by a -> t_i-a modulo q, fixing its residue modulo m_i/q; CRT applies since v_q(m_i)=1. Fix inactive orbits pointwise. Active-pair sums are reflected in the prescribed way; for inactive endpoints the gcd divides m_i/q, so adjacency is preserved. This is a nonidentity automorphism because q is odd and >1. Contradiction. Therefore if exactly three active orbits exist for q=3 or 5, some active pair shares another prime, and at least two active orbits are mixed (their lengths have at least two distinct prime factors).

To account for orbit sizes let a_q count active orbits, and put s_i=sum of all maximal q in Q(M) dividing m_i, with empty sum 0. Then m_i>=s_i: their product divides m_i and a product of distinct prime powers >= their sum if there are at least two. Moreover on each mixed orbit,
```
m_i-s_i >= (1/2) sum_{q in Q(M) intersect {3,5}, q|m_i} q.
```
Proof: if both small powers divide m_i, the baseline product-minus-sum is 15-8=7>=4; adding any further maximal factor only increases the surplus, since P(Q-1)-Q>=0 for P>=3 and Q>=3. If exactly one small power q is present, either another maximal factor Q is present, in which case qQ-q-Q>=q/2 (Q>=3 distinct from q), or none is present, in which case mixedness implies m_i>=3q. With neither small power the inequality follows from nonnegative surplus. This covers also the case of partial, nonmaximal prime powers in m_i.

Summing, |V|=sum_q q a_q+sum_i(m_i-s_i). Every q contributes at least 3q. A small q with a_q>=4 contributes the extra q directly. A small q with a_q=3 has at least two mixed active orbits, which supply an extra q in the surplus bound. The bound sums both small-q contributions even when they overlap. This proves the asserted lower bound without assuming uniform orbit lengths or cyclicity of the full TF group.

## 2. Optimal prime-power gadgets

All indices in a gadget are modulo q, and each block i consists of q independent vertices (i,a). For i<j, put an edge iff a+b belongs to S_ij. A missing pair has S empty. All listed sets have least period q.

For q>=7 (indeed any odd q>=7) use three blocks:
```
S01={0}, S12={0,1}, S02={0,1,3}.
```
The degree sequence by block is (4,3,5), so each block is preserved by an ordinary automorphism. The 1--2 subgraph is a 2q-cycle: each pair of consecutive two-edge steps advances the coordinate by one. Its part-preserving automorphisms have coordinate forms a -> eps*a+t_1 and b -> eps*b+t_2 with eps=+1 or -1 and eps*{0,1}+t_1+t_2={0,1}. To see the forms directly, the cycle's induced action on block 1 preserves the cyclic order up to reversal, and the neighbors in block 2 determine its action uniquely. Block 0 is determined by the matching S01={0}, so its map is a -> eps*a-t_1. For eps=-1, preserving S02 would require {0,1,3} to be centrally symmetric. A reflection on a set of three elements of an odd cyclic group must fix one and swap the other two; the required equalities are respectively 0=4, 2=3, or 6=1 modulo q, none for q>=7. For eps=+1, t_1+t_2=0 and t_2-t_1=0 since both sets have full period; thus t_1=t_2=0. Hence the gadget is asymmetric. The set of two consecutive residues has full period for q odd; for {0,1,3}, a nonzero period would force it to be a coset of a subgroup of order 3, impossible because it contains 0 and 1 for q>3.

For q=3 or 5 use four blocks:
```
S01=S12=S23={0}, S03=S13={0,1}.
```
Block degrees are (3,4,2,5), again distinct. The 0--3 subgraph is a 2q-cycle. The matching path 0--1--2--3 determines all block maps from f_0; using R(a)=-a, they are f_i=R^i f_0 R^i. The cycle gives f_0(a)=eps*a+t, f_3(a)=eps*a-t. The pair 03 forces eps*{0,1}={0,1}, excluding eps=-1 since q>=3. The pair 13 then forces {0,1}-2t={0,1}, so t=0. Thus this gadget is also asymmetric.

Both kinds are connected (the 2q-cycle plus matching edges reaches all vertices) and contain a triangle (all zero coordinates on an appropriate three-block triangle). Each admits the TF-automorphism (rho,rho^{-1}), where rho adds 1 in every block; opposite shifts preserve sums. Its relative permutation rho^2 has order q.

## 3. Combining the gadgets without auxiliary vertices

Take one gadget for each q in Q(M) and make all pairs of block-0 sets from different gadgets complete bipartite. This keeps all independent opposite-shift TF-automorphisms, giving a subgroup K=product C_q, cyclic of order M. The graph is connected, nonbipartite and has exactly sum f(q) vertices.

For two or more gadgets, block-0 vertices (hubs) have degree >=6, while nonhubs have degree <=5. Thus the set of hubs is intrinsic. On deleting the hubs, each gadget has exactly one connected residual component: a 2q-cycle for q>=7, or the connected 3q-vertex graph on blocks 1,2,3 for q=3,5. These sizes are distinct (large-gadget residual sizes even and distinct, small residual sizes 9 and 15). Every hub has nonhub neighbors in precisely its own residual component. Any ordinary automorphism must therefore preserve each whole gadget, whose induced graph is asymmetric by section 2. Hence the combined graph is asymmetric. For one gadget use section 2 directly.

## 4. Exact full TF group

For completeness, let T be the finite group of TF-automorphisms of an asymmetric graph, with involutive automorphism tau swapping the two components. Its fixed subgroup is trivial, since fixed pairs are precisely diagonal ordinary automorphisms. The map g -> g^{-1}tau(g) on T is injective: equality for g,h gives hg^{-1}=tau(hg^{-1}), hence g=h. It is therefore surjective, and tau inverts every element (apply tau to g^{-1}tau(g)). Inversion is an automorphism only for abelian groups, so T is abelian of odd order and every pair has form (alpha,alpha^{-1}). This is the known Bychawski structure, rederived here to avoid an external dependency.

For our construction T centralizes K. In the first component the independent rotations rho_q have disjoint supports, and alpha commutes with each. Consequently alpha preserves the support of each rho_q (all vertices of one gadget), and maps its cyclic block orbits to block orbits. A TF-automorphism preserves vertex degrees. Within each gadget these are distinct by block (the hub has higher degree than all others in a multi-gadget construction). Thus alpha preserves every individual block. A permutation commuting with the cyclic shift on a single block is itself a translation. Write its translation amount t_i. The TF condition for (alpha,alpha^{-1}) requires S_ij+t_i-t_j=S_ij. Every listed nonempty pair within the gadget has full period q and its orbit graph is connected, so all t_i in that gadget agree. Hence alpha lies in K; T=K exactly. As the graph is connected nonbipartite, every cover automorphism either preserves the sheets or is a deck swap followed by a sheet-preserving one. The full cover group is consequently the generalized dihedral group of C_M, of order 2M. QED.

## Evidence and scope

The independent NetworkX check in [cyclic-tf-gadgets-agent12.py](cyclic-tf-gadgets-agent12.py) enumerated ordinary automorphisms and sheet-preserving cover automorphisms for q=3,5,7,9,11 and Q={3,5}; results respectively (vertices, ordinary count, TF count) = (12,1,3), (20,1,5), (21,1,7), (27,1,9), (33,1,11), (32,1,15). Generic isomorphism enumeration for a subsequent larger case timed out and is not claimed. The proof is independent of these checks.

Prior art: Lauri–Mizzi–Scapellato, Discrete Applied Mathematics 266 (2019), 85–91, DOI 10.1016/j.dam.2018.10.026, gives smallest order 12 and a family of arbitrarily high instability index; Bychawski, arXiv:2406.06267, gives general group realizations and the odd abelian structure of the sheet-preserving group for asymmetric graphs. Searches 2026-11-30 did not establish prior occurrence of the all-M extremal formula; full comparison with the 2019 and 2024 constructions remains necessary (full-text retrieval attempts failed). We do not assert that this extremal question was previously posed as open. For arbitrary noncyclic TF group of order M, the lower bound cannot be applied just to its cardinality: the theorem requires an element of order M. A natural next step is to determine the minimum order for noncyclic odd abelian TF groups.
