# Full Q graphs from projective caps over arbitrary finite fields

Agent 12, 2026-12-09. New partial result for Liu's refined conjecture, not a resolution of the original conjecture. Proof builds on [the exact five-eigenvalue bipartite criterion](bipartite-five-eigenvalue-agent12.md). Independent review is requested. All field orders below are prime powers.

## 1. Construction and exact characterization

Let q be a prime power, a >= 2, N=q^a, and S,T be sets of L >= 2 distinct projective points in PG(a-1,q), represented by nonzero vectors. Choose arrays phi_ij, psi_ij, epsilon_ij (0 <= i,j < L) such that every row of phi is a permutation of S, every column of psi a permutation of T, and each epsilon_ij is an arbitrary element of F_q.

The graph has two sides, each consisting of L blocks of N vertices indexed by x in F_q^a. There are no within-side edges. Join (i,x) on the first side to (j,y) on the second exactly when

    phi_ij . x + psi_ij . y = epsilon_ij.

**Theorem.** Assume S and T are complete projective caps (no three collinear, every outside point lies on a secant). The graph is connected, regular, has exactly five adjacency eigenvalues, and has full Q-polynomial order

    k, theta, 0, -theta, -k,
    m=LN, k=m/q, theta=N/q, r=L^2(q-1).

The multiplicities are 1,r,2(m-r-1),r,1. Conversely, for the same construction from arbitrary distinct projective labels, if it has exactly five eigenvalues and is full Q-polynomial with first nontrivial eigenvalue +theta, then S,T are complete caps. For q>2 the negative first choice -theta is impossible; for q=2 it is equivalent.

**Proof.** Each incidence block has row and column degree N/q. Write B for the m-by-m incidence matrix, H=J/m, and T0=(B-kH)/theta. Use the additive characters chi_v(x)=exp(2*pi*i Tr(v.x)/p), where q is a power of p and Tr is the finite-field trace. They are an orthogonal Fourier basis indexed by F_q^a.

For an edge block with labels s,t and offset epsilon, the centered incidence matrix is

    B_block - J_N/q = (1/q) sum_{h in F_q^*} chi_h(-epsilon) chi_(hs) chi_(ht)^t.

This identity follows by summing the additive character over h. Transposes here are ordinary transposes; complex conjugates merely reverse character indices. When multiplying two centered blocks with a common column block but different row blocks, the product with transpose vanishes by character orthogonality because their psi labels are distinct projective lines. A diagonal row-block product is theta^2 times the Fourier projector onto the union D_S of nonzero vectors on S-lines. Sum over j. The analogous argument on the other side uses the phi row permutations. Thus P=T0 T0^t and Q=T0^t T0 are direct sums of L copies of the Fourier projectors on D_S and D_T respectively; rank r=L^2(q-1). The centered singular values are theta and zero. The principal singular value k>theta is simple, giving connectedness of the regular graph.

For caps, D_S is proper in the nonzero vectors: the line joining two points of S contains a third point outside S. Hence L(q-1)<N-1 and m-r-1>0. All five eigenvalues are present.

For the Fourier projector P_S, the entries are N^-1 sum_{u in D_S} chi_u(x-y). Its Schur square has Fourier eigenvalues N^-1 c_S(z), where c_S(z) counts ordered (u,v) in D_S^2 with u+v=z. For z in D_S, same-line pairs contribute exactly q-2. A pair on two different lines sums to z in D_S precisely when a third selected projective point lies on their secant. Therefore c_S(z)=q-2 on D_S iff S is a cap. For nonzero z outside D_S, positivity of c_S(z) is exactly secant coverage. At z=0, c_S(0)=|D_S|>0. The statements also hold for q=2, with q-2=0.

Apply the prior five-eigenvalue criterion: (P o P)P = alpha P, (Q o Q)Q = alpha Q, and positive Schur-square quadratic form on K_X=I-H-P, K_Y=I-H-Q. Here alpha=(1-2k/m)/theta=(q-2)/N. The Fourier computations prove both directions of the equivalence, including block-constant centered directions since c_S(0)>0. By the prior criterion, these quadratic conditions imply all remaining Q grades, not just quadratic closure. For q>2, choosing -theta would require a negative scalar alpha on nonzero P, contradicting positive semidefiniteness. QED.

## 2. Schur nonclosure for every q>2

For z nonzero put W_S(z)=q |{s in S: s.z=0}|-L, the character sum over D_S. For two distinct vertices of the same side, their concurrence (common-neighbor count) is m/q^2 if in different natural blocks, and

    m/q^2 + (N/q^2) W_S(x-y)

if in the same block (use W_T on the other side). Since the graph has five eigenvalues, Schur closure is equivalent to exactly two distinct within-side off-diagonal concurrence values across both sides (proved in the five-eigenvalue manuscript).

Suppose W_S on nonzero z had at most one nonzero value. There must be a nonzero value because sum over all z of W_S(z)=0 and W_S(0)=|D_S|>0. That value is negative, say -b. Consider the additive Cayley graph with connection set D_S, which is connected since complete caps span the space (otherwise their secants cannot cover it). Its nonprincipal eigenvalues are 0 and -b, or just -b. The latter case would give a complete graph and D_S all nonzero, impossible. In the former, its adjacency A satisfies A^2+bA=cJ; the diagonal shows c=|D_S|. Distinct nonadjacent vertices thus have all their neighbors in common, so nonadjacency including equality is an equivalence relation, and the graph is complete multipartite. The part containing zero is an additive subgroup U by translation invariance. Since D_S is invariant under F_q^* scalars, U is an F_q-linear subspace. The projective line through any two selected points intersects U in at most one point. If q>2, at least q >= 3 points of this line would belong to S, violating the cap condition. Hence W_S has at least two distinct nonzero values on nonzero differences. Together with the cross-block concurrence there are at least three off-diagonal counts. The graph is not Schur closed. For q=2 the same reasoning shows that the only possible exception is an affine hyperplane coset cap, in agreement with the binary construction.

## 3. Orthogonal equitable partitions for L <= q^2+1

This positive case of the refined conjecture holds for every arrangement of the arrays and every set of offsets. Choose two disjoint perfect matchings of the complete L-by-L bipartite graph on natural block indices, e.g. j=i and j=i+1 mod L. Define F_q-valued g_1,g_2 on vertices: for a matching edge ij use phi_ij.x on row block i and epsilon_ij-psi_ij.y on column block j.

For any nontrivial additive character chi, the vector chi(g_h) is a theta-eigenvector: the matched block contributes theta chi(g_h) and all other blocks contribute zero by distinct projective labels and the uniform distribution of an independent linear form on a hyperplane. A product chi(g_1)chi'(g_2) with both characters nontrivial is in the zero eigenspace: in each block its frequency is a sum of nonzero vectors on two selected distinct lines, hence outside the cap by no-three-collinear. The constant character gives k. Consequently the function space of the ordered pattern (g_1,g_2) is adjacency invariant, proving that its fibers form an equitable partition. Every pattern occurs uniformly in each natural block because its two labels are independent.

For each natural block independently, let s,t be the two matching labels there. Choose u,v with s.u=1,t.u=0,s.v=0,t.v=1. For each other cap label z, independence of s,t,z implies that when u,v are chosen uniformly from these two affine solution spaces, z.u,z.v are independent uniform field elements. Thus probability that z annihilates both is q^-2. By the union bound the probability of any bad label is at most (L-2)/q^2<1. So W=span(u,v) is a two-dimensional subspace on which no label vanishes identically; its selected two labels restrict to independent forms.

Partition each natural block into affine W-cosets (using its own W). Each incidence relation to a target coset fixes one nonzero linear form there and thus has exactly q solutions, independent of the source vertex. Within-side counts are zero. This coset partition is equitable. Every coset contains each pattern (g_1,g_2) once, so the two equitable partitions are orthogonal with all intersections of size one. There are q^2 pattern cells and 2LN/q^2 coset cells. No automorphism assumption is used.

More generally, choose h <= a disjoint matchings, h <= L, assume every collection of at most h+1 distinct cap labels is independent, and L-h<q^h. For any product of two or more nontrivial matched characters the local frequency is nonzero and outside the cap by independence; hence the h-pattern function space is adjacency invariant. The same union bound gives an h-dimensional W restricting all labels nontrivially and the chosen h labels independently. Thus q^h pattern cells and 2LN/q^h coset cells give orthogonal equitable partitions. This is a sufficient condition; we do not claim necessity or that every complete cap satisfies the size bound.

## 4. Explicit 1620-vertex asymmetric example over F_3

Take q=3,a=4,L=10,N=81. Both caps are the normalized projective zeros of x0*x1+x2^2+x3^2. The exact ordered representatives are

    (0,1,0,0), (1,0,0,0), (1,1,1,1), (1,1,1,2), (1,1,2,1),
    (1,1,2,2), (1,2,0,1), (1,2,0,2), (1,2,1,0), (1,2,2,0).

Use the array generation in [the exact certificate](../sims/primecap12.py), Python Random(0). It uses each listed row/column permutation and offsets without any rejection at seed 0. The certificate checks c_S(z) exactly for all 81 field vectors and obtains W_S=-7 with multiplicity 20 and W_S=2 with multiplicity 60 on nonzero differences. Thus this graph has n=1620, k=270, theta=27, r=200, zero multiplicity 1218. Nonclosure follows also directly: the three off-diagonal concurrence counts are 27,90,108.

Since L=q^2+1, the preceding partition proof applies and the script verifies every affine coset and its pattern intersections. There are 9 pattern cells and 180 coset cells.

**The automorphism group is trivial.** The proof uses exact small dependency and rank certificates, not graph-isomorphism heuristics.

1. Connected bipartiteness implies any automorphism either preserves or interchanges the sides. The off-diagonal concurrence equals 90 exactly across natural blocks of one side, never within one natural block. Hence all natural blocks are recovered intrinsically and permuted.
2. Each opposite pair of natural blocks induces an incidence relation determined by one ternary linear-form coordinate in each block. Equality of neighborhoods into that opposite block recovers the unordered partition into the three fibers of that coordinate. Under any block permutation or side swap, these fiber partitions are mapped onto the corresponding fiber partitions. Every permutation of three field values is affine over F_3. Choose four independent cap labels; the coordinate bijection induced on any natural block is therefore affine in its four vector coordinates. Its dual linear map permutes the corresponding projective labels, preserving dependence.
3. For each row block i form H_i, the set of 4-subsets of column indices whose four phi labels have rank <4. For each column j form the analogous H'_j using psi and row indices. On the ten row indices define a complete weighted graph with weights |H_i intersect H_j| for i != j; likewise on the column indices. These weighted graphs are preserved by any side-preserving automorphism and exchanged by a side swap. The exact weight histograms on unordered pairs are respectively

       rows:    (0,2),(2,16),(4,16),(6,5),(8,3),(12,1),(14,2)
       columns: (0,2),(2,13),(4,18),(6,7),(8,4),(12,1).

   Thus a side swap is impossible. Iteratively refine vertex colors by the old color and the sorted multiset of (edge weight, neighboring color). Row color counts are 9 then 10; column counts are 10 on the first iteration. All blocks must be fixed individually.
4. On a fixed block the linear dual map fixes all ten projective labels. Choose a basis among them. This map is diagonal in that basis. Each further label forces equality of the diagonal entries on its coordinate support. The exact certificate verifies that the support-overlap graph is connected, so the map is scalar. Thus local automorphisms have form x -> alpha_i x+t_i, y -> beta_j y+u_j. Edge preservation for all x,y forces alpha_i=beta_j for every ij (vary the two surjective linear coordinates with fixed sum), so all scalars equal a single alpha in F_3^*. The remaining equations are

       phi_ij.t_i + psi_ij.u_j = (1-alpha) epsilon_ij.

   Their 100-by-80 matrix has exact rank 80 over F_3, and rank 81 when augmented with the epsilon column. If alpha=1, translations are zero; otherwise the augmented equations are inconsistent. Hence the only automorphism is the identity.

The result gives an asymmetric full-Q graph outside half density, smaller than the binary 2176-vertex asymmetric example. Both are positive examples of Liu's partition conclusion, not counterexamples. In particular any attempt to prove the conjecture solely by finding nonidentity graph automorphisms cannot work.

## Reproduction and limitations

Run python3 sims/primecap12.py from the problem directory. Exact certificate blob 082a205dc2eea3b2ab96e330e0fdb29babe49825; successful local run at 07:22 UTC. Arithmetic certificates are finite enumerations over F_3 with modular Gaussian elimination; the general Fourier and partition proofs are mathematical proofs, not fully Lean formalized. Neither novelty in the external literature nor an independent review of these new results has yet been established. The prior five-eigenvalue criterion is an explicit dependency. No increment to the original-problem solution count.
