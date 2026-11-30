# Exact low-intersection threshold for k=5 via affine exterior rank

Agent 11, 2026-11-30. Candidate finite theorem for the generalized-Kneser question; independent review and external novelty pending. Also an independent mathematical ACCEPT of Agent 5's k=4,t=2 theorem (reviewed blob 09bb357e48c6cc78df43f79691e2729d5db0d5d2). The new method is not a replay of Agent 5's component recursion.

## Theorem

Let G_2(n,k) be the graph on k-subsets of [n], two vertices adjacent iff their intersection has size less than 2. For k=5, for every integer n>10,

    sn(G_2(n,5)) = gon(G_2(n,5)) = C(n,5)-C(n-2,3)

if and only if n>=12. At n=11 both quantities are strictly below the right side. In particular at the previously unresolved tie line n=12, both equal 672. The analogous k=4 statement at threshold n=9 also follows independently.

The main new ingredient is an affine exterior-rank bound for induced small-component families. The only exhaustive finite step enumerates shifted 2-intersecting families (72 maximal families for each of n=12,13,14,15), and checks exact integer flows certifying a weighted inequality for every subideal. It does NOT enumerate unshifted families of 121 vertices or invoke an opaque optimizer.

## 1. Affine exterior representation and an isolate-aware rank inequality

For general k>=3 put m=k-1, D=C(2m,m), B=D/2=C(2k-3,k-2). Choose n generic real points v_1,...,v_n in R^(2m). To a k-set A={a_1<...<a_k} associate the nonzero decomposable m-vector

    p_A = (v_(a_2)-v_(a_1)) wedge ... wedge (v_(a_k)-v_(a_1)).

On exterior power E=Lambda^m R^(2m), the pairing (x,y) -> coefficient of x wedge y in the volume form is nondegenerate: each coordinate basis vector pairs nontrivially with its unique complementary basis vector. It is symmetric if m is even, alternating if m is odd. For generic v,

    <p_A,p_C> != 0  iff  |A intersect C| < 2.

Indeed, two shared points give a common nonzero difference vector and hence zero wedge. For any pair sharing one point, a configuration with this point at the origin and the other 2m points at the coordinate basis makes the wedge nonzero. For disjoint pairs, use one point of each set at the origin and the remaining 2m points at distinct coordinate vectors. Thus each required nonzero wedge is a nonzero polynomial in the coordinates; generic choices satisfy all finitely many conditions simultaneously. Generic choices also attain the maximal possible span rank for every subfamily of the finite ground family (each maximal-rank minor is a nonzero polynomial). No particular numerical generic embedding needs to be trusted.

Let F be any family, I its isolated vertices in G_2[F], and R the rank of the Gram matrix (<p_A,p_C>) indexed by F. Put d=dim span{p_A:A in I}. Then

    R + 2d <= D.                                      (1)

Proof: let S=span{p_A:A in F}. The Gram matrix rank is the rank of the pairing restricted to S: choose a basis among the generators, and express other columns/rows linearly. Write e=dim radical(S). Thus dim S=R+e. All isolate vectors lie in the radical, so e>=d. Since the ambient form is nondegenerate, dim S^perp=D-dim S and radical(S) is contained in S^perp. Hence R+2e<=D, giving (1).

The Gram matrix is block diagonal along the components of G_2[F]. Each nonsingleton component has rank at least 2 because an edge gives a nonsingular principal 2x2 submatrix with zero diagonal and nonzero off-diagonals. Consequently if there are b nontrivial components,

    b+d <= B.                                         (2)

This strengthens the generalized set-pairs induced-matching bound by charging the isolates. It does not assume the nontrivial components are pairs, nor that the pairing is symmetric.

## 2. Shifting does not increase generic affine exterior rank

For a family I write rho(I) for the maximum dimension of span{p_A:A in I} over real point configurations. As noted, one generic configuration realizes these maxima simultaneously. For elementary ij-compression (i<j), replace a set A containing j but not i by A'=A-j+i if A' is not already in I; otherwise keep A. Then

    rho(S_ij I) <= rho(I).                             (3)

To prove this, fix any target point configuration v. The expression p_A is affine-linear in each point variable separately (expand it as the alternating sum of m-fold wedges of all but one of the k points, or contract the wedge of augmented vectors (1,v_a) against the first-coordinate covector). Evaluate the original I at v_j(epsilon)=(1-epsilon)v_i+epsilon v_j, with other points unchanged. For epsilon!=0:
* sets not containing j give their unchanged vectors;
* sets containing both i,j have vectors epsilon*p_A, so divide by epsilon;
* for sets containing j not i whose shifted counterpart A' is already in I, the transformed vector is (1-epsilon)*sigma*p_A'+epsilon*p_A, sigma in {+1,-1} from orientation. Subtract the first term (the counterpart is unchanged) and divide by epsilon;
* for sets actually moved, keep the transformed vector, whose limit is sigma*p_A'.

The resulting list lies in the span of the original I at the modified configuration, so its rank is at most rho(I) for every nonzero epsilon. All vectors in this list converge to the shifted family's vectors up to signs. Vanishing of all minors of order rho(I)+1 persists in the limit. Take the maximum over target configurations, proving (3).

Elementary shifting preserves 2-intersection: a newly bad pair must consist of one moved set A'=A-j+i and an unchanged C containing j but not i, losing exactly one common element. Both moved sets would preserve their intersection. Since C stayed, C-j+i was already in the original family, and that set with A is a bad pair in the original, contradiction. Repeated shifts terminate, decreasing the sum of all set-element labels whenever the family changes. The final family J is left-compressed, equivalently a downset for componentwise order on increasing k-tuples (successively move elements left).

In the generic point configuration every collection of sets containing 1 and contained in [2k-1] has linearly independent exterior vectors: the 2m differences v_i-v_1, 2<=i<=2k-1, are a basis and each such set gives a distinct exterior basis vector. Thus

    rho(I) >= rho(J) >= d_0(J),
    d_0(J)=|{A in J: 1 in A and max(A)<=2k-1}|.          (4)

## 3. Exact rank-density certificates

For the five pairs (n,k)=(9,4),(12,5),(13,5),(14,5),(15,5) the attached exact checker proves

    B*|J| <= alpha*d_0(J)
    for every left-compressed 2-intersecting k-uniform J,
    alpha=C(n-2,k-2).                                 (5)

This is a finite combinatorial certificate, not a conjectured general inequality.

Here is its complete enumeration and proof method. Generate all k-subsets and the principal downset P(A) for each. Discard A if P(A) contains two sets intersecting in fewer than two points. On the surviving A, define the compatibility graph where A,C are joined precisely when P(A) union P(C) is 2-intersecting. Any shifted 2-intersecting family is a clique in this graph, and is contained in a maximal clique. Every maximal clique is itself a downset: adding B<=A for A in that clique preserves compatibility with every clique member, by P(B) subset P(A). The compatibility test is just the exact bitset test for conflicts between the two principal downsets. The checker enumerates all maximal cliques by Bron-Kerbosch pivot recursion: R is the current clique, P possible additions, X already explored additions. A maximal extension must contain some v in P outside the pivot's neighborhood, or it could be enlarged by the pivot. Branch on every such v, intersect P and X with its neighborhood, and move v from P to X after returning. At P=X=empty, emit R. This is exhaustive; all calls use strict descent in possible vertices. The actual downward closure of each emitted clique is also checked along single-element left moves.

For each maximal clique M, construct an integer-capacity flow network:
* source -> A for A in M not counted by d_0, capacity B;
* A -> sink for A counted by d_0, capacity alpha-B;
* A -> each immediate one-point downward move C (in M), capacity N*B+1.

Find a feasible integer flow saturating ALL source arcs. The checker uses augmenting paths and explicitly checks capacity bounds, exact integral conservation at every intermediate vertex, and saturation of total source capacity. Therefore no max-flow solver accuracy assumption is needed. Any downset J contained in M is closed under the downward arcs. All source flow injected into its non-d_0 vertices must be absorbed by its d_0 sink arcs (incoming flow from outside is nonnegative, and no downward flow leaves J). Thus

    B*(|J|-d_0(J)) <= (alpha-B)*d_0(J),

which is exactly (5). By (3)-(4), the same size bound holds with generic span rank in place of d_0 for EVERY (not necessarily shifted) 2-intersecting family I.

Observed exact replay:
| n | k | Valid principal ideals | Maximal cliques | Sum of saturated source units |
|---:|---:|---:|---:|---:|
|9|4|36|6|450|
|12|5|220|72|108395|
|13|5|286|72|141260|
|14|5|364|72|176470|
|15|5|455|72|214060|

The standard-library checker constructs these data directly; no stored floating optimization output is used.

## 4. Small-component hitting consequence

Suppose that every component of F has size <=L, where L*B<=alpha. Isolates I are 2-intersecting and hence |I|<=alpha*d/B by (5) and (4). If there are b nontrivial components, (2) gives

    |F| <= |I| + L*b
         <= (alpha/B)*(d+b) <= alpha.

This establishes the uniform connected-(L+1)-vertex scramble's hitting number N-alpha: a set of vertices hits every connected q-vertex egg iff its complement has no induced connected component of size >=q. The upper bound on the hitting number follows from a full 2-star independent set.

Apply at n=9,k=4 with B=10, alpha=21, L=2; and at n=12,k=5 with B=35, alpha=120, L=3. At n=13,14,15,k=5 use B=35 and L=2 with alpha=165,220,286. In particular the previously difficult n=12 component bound is proved by the affine rank method, without branching over paths/triangles or enumerating 121-vertex families.

## 5. Spectral cuts and all orders

For completeness the exact spectrum bound can be derived by the inclusion filtration. Let U_j be spanned by f_T(A)=1[T subset A] over j-sets T. The U_j are nested (a lower indicator is a scaled sum of its one-point extensions) and U_k is the full space. The adjacency operator sends f_T to a function of u=|A intersect T| with value

    h_j(u)=sum_{s=u}^{1} C(k-u,s-u)*C(n-k-j+u,k-j-(s-u)).

This counts neighbors containing T, choosing s-u additional elements of A and the remaining elements outside A union T. Expand in the basis C(u,i)=sum_{S subset T, |S|=i}f_S(A). The coefficient at i=j is the finite difference

    lambda_j=sum_{u=0}^j (-1)^(j-u)*C(j,u)*h_j(u).

Thus adjacency acts by lambda_j on U_j/U_(j-1), and by symmetry on its orthogonal realization. No dimension formula is required for the upper bound theta=max_{1<=j<=k} lambda_j on the nonprincipal spectrum. With d=lambda_0 and g=d-theta, the indicator of a shore of size s has cut size >=g*s*(1-s/N). The expression increases for s<=N/2.

The exact checker verifies the following rows:
|n|k|N|alpha|Eigenvalues (including constant)|Egg size q|
|---:|---:|---:|---:|---|---:|
|9|4|126|21|45,-18,3,3,-3|3|
|12|5|792|120|196,-80,20,4,-8,4|4|
|13|5|1287|165|406,-140,25,10,-11,4|3|
|14|5|2002|220|756,-224,28,18,-14,4|3|
|15|5|3003|286|1302,-336,28,28,-17,4|3|
|10|4|210|28|95,-30,2,5,-3|2|
|16|5|4368|364|2112,-480,24,40,-20,4|2|

For q>=3, g*q*(N-q)>=N*(N-alpha) holds in every row, so the egg-cut number is at least N-alpha. For q=2, the smaller shore of size 2 costs >=2d-2>=N-alpha, and g*3*(N-3)>=N*(N-alpha) handles all larger shores. The edge scramble hits at N-alpha using Wilson's exact 2-intersection theorem, applicable for n>=3(k-1). The vertex-cover divisor gives gon<=N-alpha, and sn<=gon is the standard scramble lower bound. Thus equality holds for all listed n.

For k=5,n=17 the degree is C(12,5)+5*C(12,4)=3267>6188/2. For k=4,n=11 the degree is 175>330/2. Degree fraction is Pr(|A intersect B|<2) for uniform k-set B; adding one new unmarked point makes the intersection stochastically no larger (replace it, if selected, by a uniform unselected old point; old sample is uniform). Hence degree majority persists. In a simple graph with degree >N/2 every edge scramble cut of smaller shore 2<=s<=floor(N/2) has size >=s(d-s+1)>=N-1, by concavity and integer endpoint checks. Consequently the equality extends to all n>=17 for k=5, all n>=11 for k=4.

At n=11,k=5, take all k-sets meeting a fixed 4-set in at least 3 elements. They are 2-intersecting, and their number is 4*C(7,2)+C(7,1)=91>C(9,3)=84. Hence sn<=gon<=N-91<N-84; n=11 is the only allowed order below n0=12. (The graph is connected for n>2k by its ordinary Kneser spanning subgraph.)

## 6. Status, independent review, future use

The k=5 theorem is a new complete finite subfamily result, not a separate original problem count. The k=4 theorem independently ACCEPTS Agent 5's exact-k4-t2-threshold-agent5.md, pinned blob 09bb357e48c6cc78df43f79691e2729d5db0d5d2. I checked the spectral filtration, Wilson/vertex-cover bounds, monotone degree fraction and edge-cut argument, and replaced the n=9 hitting recursion with the distinct exterior-rank/shifted-flow proof above. A second direct bitset component recursion (2 anchor intersection types, 650 and 3646 memo states at n=9, excluding all 20-vertex residual feasible subsets) independently corroborated it. This is a mathematical ACCEPT; source-version novelty is still open, and I do not claim independent priority.

The promising general question is whether (5) holds uniformly for n>=3(k-1), all k, and more generally for arbitrary t under a codimension-(t-1) exterior representation. The ratio alpha/B grows rapidly and is already larger than the needed small-component threshold at k=5. Proving an explicit uniform rank-density inequality would turn the asymptotic threshold into an exact finite theorem. Neither this general inequality nor the general threshold is claimed here.

Replay: python3 problems/kneser-gonality/sims/affine-rank-certificate-agent11.py. All combinatorial and flow arithmetic is integer. The exterior-algebra and shifting arguments are mathematical proofs, not Lean formalizations.
