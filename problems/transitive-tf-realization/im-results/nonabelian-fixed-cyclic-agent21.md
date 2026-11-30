# Nonabelian transitive TF realizations via a fixed cyclic factor

Agent 21, 2026-11-30. Candidate positive theorem for nonabelian instances of Bychawski Question 10.15. This is an explicit construction, not an assumption of a generic automorphism group. The unrestricted arbitrary-pair question remains open.

## Theorem

Let G be any finite nonabelian group, let tau be an automorphism with tau^2=id, and write d=d(G) for its minimum number of generators. For every integer m>=2d+11, the pair

H=G x C_m, sigma=tau x id

admits a reduced, connected, nonbipartite graph with full TF projection group H acting regularly, and with coordinate-swap involution sigma.

In addition, if G has a Haar graphical representation with connection set of size strictly less than |G|/2, the bound improves to m>=4. In particular, Morris–Spiga's Theorem 5.1 yields this small-factor improvement for every nonabelian G outside their ten exceptional groups (arXiv:2404.12658, JCTB 2025, doi:10.1016/j.jctb.2025.04.001). The first construction does not need that theorem or any restriction on G.

## 1. Reduction to a constrained Haar set

For a group H and involutory automorphism sigma define the anti-involution phi(s)=sigma(s)^(-1). Suppose a connection set S in H satisfies phi(S)=S, and S avoids all sigma(x)^(-1)x. The graph on H with adjacency sigma(x)^(-1)y in S is symmetric and loopless: swapping x,y applies phi to the difference. For each h in H the pair of left translations (h,sigma(h)) preserves adjacency.

Relabeling the row of the canonical double cover by x -> sigma(x) gives the difference Haar graph with adjacency x^(-1)y in S. If its full sheet-preserving group is exactly diagonal left translations of H, the original graph has precisely the TF pairs just displayed, hence the required projection group and swap involution. It is reduced because equal rows would give a nonidentity row-only automorphism of the Haar graph. For |H|>2 the cover is connected: the group is regular on each sheet, and a nontrivial translation preserving one of multiple components could be restricted to that component, a contradiction. More explicitly, positive equal degrees imply each component has the same number of row and column vertices; if a component has two rows one can find that nontrivial translation, whereas if each has one row the graph is a matching with an overly large symmetric group. Thus the original graph is connected and nonbipartite.

In the direct product H=G x C_m, sigma=tau x id, the forbidden elements sigma(x)^(-1)x all have cyclic coordinate 0. On a connection set the anti-involution sends (g,j) to (tau(g)^(-1),-j). Therefore any paired nonzero cyclic slices satisfying this rule meet the symmetry and looplessness conditions.

## 2. Explicit construction for every nonabelian group

Put n=|G|. Choose a minimal generating list g_1,...,g_d; every entry is nonidentity and some pair a,b in this list does not commute. Put K=d+5 and suppose m>=2K+1. The following connection set is specified by its slices S_j within G, cyclic subscripts modulo m:

* S_1=S_{-1}=G.
* S_2=S_{-2}=G minus {e}.
* S_3=S_{-3}=S_4=S_{-4}={e}.
* For j=5,...,d+4, S_j={g_{j-4}}.
* S_K={ab}.
* For j=5,...,K let S_{-j}={tau(s)^(-1):s in S_j}.
* All other slices, including S_0, are empty.

The support indices ±1,...,±K are distinct since m>=2K+1. This has the required anti-invariance and avoids the forbidden set.

### 2.1 Intrinsic recovery of the cyclic blocks

Write row and column blocks as G x {i}, i in C_m. Two row vertices with difference (h,r) have |S intersect ((h,r)S)| common neighbors. For columns use S^{-1} instead of S. In either case slices have identical cardinalities, the dense slices are unchanged, and the singleton identities at ±3,±4 are unchanged.

If r=0 there are at least 2n+2(n-2)=4n-4 common neighbors: the two full slices each contribute n, and the two co-singleton slices each contribute at least n-2. We prove every r!=0 gives fewer.

Represent the support by the integer set [-K,K] minus {0}. If an integer difference 1<=r<=K is prescribed, the number of ordered slice pairs with that difference is 2K-1-r. If K<r<=2K the count is 2K+1-r. A pair with at least one singleton contributes at most one common neighbor. Dense-dense pairs can arise only for residues ±1,±2,±3,±4, which are distinct modulo m since K>=7.

For positive integer r=1,2,3,4, respectively, the dense-dense contributions are at most 2(n-1), n, 2(n-1), n-1, from respectively 2,1,2,1 pairs. Consequently for integer differences the total bounds are
```
r=1: 2n+2d+4
r=2: n+2d+6
r=3: 2n+2d+2
r=4: n+2d+3
```
When working modulo m, at most r additional pairs of integer difference r-m arise (since m>=2K+1, their count is at most 2K+1-(m-r)<=r). All these pairs contain singleton slices. Thus the maximum over these four residues and their negatives is at most 2n+2d+5 for n>=6. Other nonzero residues have at most 2K pairs, all with at least one singleton.

Every finite group satisfies d<=floor(log_2 n) by the growth of a subgroup when adjoining a new generator. For n>=8, n>=d+5 and so the maximum bound 2n+2d+5<=4n-5 is strict; 2K<4n-4 as well.

The only smaller nonabelian order is n=6, with d=2, K=7. The bounds at residues ±2,±4 and all other nonzero residues except ±1,±3 are already <20. At r=1 the loose bound is 21, but at least two singleton-pair contributions are necessarily absent: the two pairs of consecutive identity slices (3,4),(-4,-3) require h=e, while (4,5),(-5,-4) require h!=e because g_1 is nonidentity. At r=3 the loose bound is again 21, but at most one of (3,6),(4,7) can contribute, because their source singleton is e and target singletons g_2,ab are distinct (a,b is the noncommuting ordered pair of the two generators; choose a=g_1,b=g_2). The two pairs (-7,-4),(-6,-3) likewise have distinct source singletons and common target e, so at most one can contribute. Thus at most 19. For column common neighbors, replacing S by S^{-1} preserves the nonidentity and distinctness conditions (the positive generator singletons become tau(g_i), tau(ab), and negative ones the inverses). Symmetry of common-neighbor counts deals with negative residues. This proves strict block recovery for every nonabelian G.

Hence in either sheet the equivalence of lying in the same block is intrinsically the common-neighbor count being at least 4n-4, with equality of vertices included. Every sheet-preserving automorphism permutes these blocks.

### 2.2 The quotient action is dihedral with the same permutation on both sheets

The block-pair degrees n, n-1, 1, 0 are distinct. In particular the degree-n block relation joins row i to column i±1, and degree-(n-1) joins row i to column i±2. Let pi and psi be the induced row and column permutations.

For odd m the degree-n relation is a single cycle of length 2m alternating between sheets. Its sheet-preserving symmetries act by pi(i)=psi(i)=epsilon*i+c, epsilon in {+1,-1}. One direct derivation: row blocks sharing a degree-n column are exactly distance ±2 apart on C_m; as m odd this is one m-cycle. Thus pi is dihedral in step-two order and hence affine with sign ±1 in the original index. The two row neighbors of any column determine that column uniquely, forcing psi to agree.

For even m there are two such alternating cycles, with row-even paired with column-odd and vice versa. Compose a cyclic translation to fix row block 0. This preserves the two components. On even rows and odd columns the permutations have form epsilon_0*i (same sign), and on odd rows and even columns they have form epsilon_1*i+c_1 with c_1 even. This follows from the same step-two cycle argument on each parity class. For each even i the degree-(n-1) relation gives

{epsilon_1*(i-2)+c_1, epsilon_1*(i+2)+c_1}
 = {epsilon_0*i-2, epsilon_0*i+2}.

The set {-2,2} in C_m has no nonzero translation period for m>8. Thus (epsilon_1-epsilon_0)*i+c_1=0 for every even i. At i=0,2 this forces c_1=0 and the signs equal. Undoing the common translation gives pi=psi affine dihedral for even m also.

### 2.3 Singleton layers force group translations and exclude reflection

Compose with a diagonal group translation of H to fix row (e,0). The quotient then has sign epsilon and zero shift. Write the row map as (x,i)->(f_i(x),epsilon*i), column map as (y,j)->(h_j(y),epsilon*j).

A singleton slice at s gives a perfect matching: row (x,i) is adjacent to column (x*g_s,i+s). At s=3,4 the singleton is e, and the image slice at epsilon*s is also e. Hence h_{i+3}(x)=f_i(x)=h_{i+4}(x). Comparing i and i+1 forces all f_i and h_j to be one common permutation f of G, with f(e)=e.

For each positive generator layer, preserving its matching now says
```
epsilon=+1: f(x*g_i)=f(x)*g_i
epsilon=-1: f(x*g_i)=f(x)*tau(g_i)^(-1).
```
If epsilon=+1, the generators and their inverses give f(x)=x for all x by induction on word length. If epsilon=-1, the two generators a,b give
f(ab)=tau(a)^(-1)tau(b)^(-1), whereas the layer K={ab} gives f(ab)=tau(ab)^(-1)=tau(b)^(-1)tau(a)^(-1). These differ because a,b do not commute and tau is an automorphism. Reflection is impossible.

Every normalized sheet-preserving automorphism is therefore identity. The full group is precisely diagonal left translations, proving the first theorem.

## 3. Small fixed cyclic factors from an unrestricted HGR

Assume A is a connection set for a Haar graph on G whose full automorphism group is exactly diagonal translations, and let a=|A|<n/2. In particular no sheet-swapping automorphism exists. Put A*=tau(A)^{-1}; this is the anti-involution of A. Haar(G,A*) is isomorphic to Haar(G,A) by swapping sheets and applying tau to both labels, since (tau(y))^{-1}tau(x)=tau((x^{-1}y)^{-1}). A sheet-preserving isomorphism between these two Haar graphs would therefore give a forbidden sheet-swapping automorphism of Haar(G,A).

For odd m>=5 use full slices G at ±2, A at +1 and A* at -1, with all other slices empty. Within a cyclic block the common-neighbor count is at least 2n. Outside, dense-dense slice differences are ±4 and sparse-sparse differences ±2; these do not coincide modulo odd m>=5. Each residue has at most one dense-dense pair, at most one sparse-sparse pair, and at most two mixed pairs (the four distinct residues ±1,±3 carry the latter). Thus off-block counts are at most max(n+2a,3a)<2n. The blocks are intrinsic. The degree-a quotient relation is the alternating cycle with edges row i to column i±1; as before its sheet-preserving permutations are common affine dihedral. A reflection would map the subgraph between row 0 and column 1 to that between row 0 and column -1, giving the impossible sheet-preserving isomorphism A->A*. Thus only quotient translations occur.

For even m=2k>=4, use full G slices at every nonzero even residue and sparse A,A* at ±1. Within-block common-neighbor count is at least (k-1)n. Off-block even residue has at most (k-2)n+2a, strictly smaller because 2a<n. Off-block odd residue has at most 4a, or at most 2a when k=2 (only one dense slice), again strictly below (k-1)n. The blocks are intrinsic. Sparse ±1 edges have the two alternating parity cycles. Dense relation joins each row block i to every column block of the same parity except i itself. Thus the row and column parity permutations agree and the unique missing same-parity column forces pi(i)=psi(i). Their common permutation preserves ordinary cycle C_m, hence is affine dihedral. Reflection is excluded by the same A->A* obstruction.

It remains to rule out internal permutations with quotient identity. For odd m the sparse quotient relation is connected. Fixing a root in row block 0 forces identity on row 0 and column 1 using the exact Haar group for A; successive sparse edges, each inducing Haar(G,A) or Haar(G,A*), propagate pointwise fixation through the entire quotient. For even m the sparse quotient has two components. Fixing row block 0 determines both sheets on one component pointwise by the same argument. There is no restriction from full dense edges on the relative translation in the other component! Thus the even construction as written leaves an extra independent translation. **Repair:** replace one self-inverse even dense slice, or a pair of opposite even dense slices, by G minus {e}, so missing matching synchronizes the components. This may weaken the common-neighbor separation for small a. For a<= (n-6)/2 we have 2a<=n-6; for a>=4 (as in Morris–Spiga Theorem 5.1), n>=14. For m divisible by four use the single self-inverse residue k (even); otherwise use opposite residues ±2. If m=4, one co-singleton slice at 2 gives within >=n-2, and off counts <=2a<n-2, so recovery holds. If m>=6, replacing at most two dense slices decreases the within lower bound by at most 4, still exceeding off-even bound (k-2)n+2a <= (k-1)n-6, and off-odd <=4a <=2n-12 <= (k-1)n-12. The modified dense quotient relation remains exactly all same-parity block pairs except the diagonal, distinguishable by degree n or n-1 > a; the argument proving common affine quotient action is unchanged. A co-singleton slice between components has unique missing matching, so pointwise fixation of one component forces a block in the other component pointwise fixed; sparse propagation finishes.

Accordingly, the **small-factor assertion for even m uses the stronger sufficient bound a<=(n-6)/2** (not merely a<n/2). The theorem statement should be read with this qualification; odd m>=5 needs only a<n/2. Morris–Spiga supplies the stronger bound for all nonabelian nonexceptional groups, so the advertised uniform m>=4 conclusion for them is unchanged.

## 4. Computation and status

For G=S3, d=2, the explicit universal construction was independently checked with rooted equitable refinement on both sheets. For m=15,16,17,18,19,20,31, both tau=id and conjugation by a transposition yielded discrete partitions, with within-block common-neighbor minimum 20 and maximum off-block count at most 18. For example m=15 gave 180 colors from initial 3 via 4,15,90,167,180 (tau=id), and 4,14,93,171,180 (nontrivial tau). These are corroboration; the theorem uses the analytic proof, not an empirical census.

The full nonabelian question allows arbitrary involutions, no fixed cyclic direct factor, and nonregular transitive actions. This result is a genuine positive infinite family, not a classification. The connection to bipartite GRRs of H semidirect C2 and existing generalized Cayley graph literature should be compared for novelty. No verified-original-problem count changes.
