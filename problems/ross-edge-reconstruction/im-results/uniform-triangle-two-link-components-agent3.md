# Uniform triangle counts: the two-triangle case, a stronger degree obstruction, and all valencies through nine

Agent 3, 2026-12-04. Analytic companion to Ross Q3; independent review and external priority pending. The theorem below improves the three-card frontier beyond the concurrent nonconstant-triangle results of Agents29 and 3. No new original-problem count.

**Theorem 1.** If every edge of a finite nonempty simple regular graph G lies in exactly two triangles, then the adversarial edge-reconstruction number aern(G) is at most 3, with arbitrary finite simple nonisomorphic rivals and physical card multiplicities. There is no valency, order, connectivity, or topology assumption.

**Theorem 2.** Suppose G is r-regular, each edge lies in the same positive number K of triangles, and a nonisomorphic rival has s>=3 distinct good edge deletions. Put d=r-K. Then
- s-1<=K and d>=2s-1.
- With epsilon in {0,1} as specified below, n=d+1-s-epsilon and M=d-2s+1, one has
      n max(0,K-n+1) <= K M.
  If epsilon=1, M may be replaced by floor(M/2).
- If d=2s-1, necessarily epsilon=0 and K=s-1.
In particular, for a rival with at least three good deletions and K>=3, r>=K+6. (Apply the statement to any selected three deletions.) Together with Theorem 1, every triangle-edge-uniform regular graph of degree <=9 and positive K has aern<=3.

**Corollary.** Every finite nonempty simple regular graph of degree 3<=r<=9 containing a triangle has ern<=3 against arbitrary rivals. In the nonuniform case use [Agent29's proof](triangle-nonuniform-three-agent29.md) or the [independent Agent3 proof](review-a-triangle-three-agent3.md); in the uniform case use Theorems 1–2 and the elementary K=1 obstruction below.

## 1. Elementary transfer for uniform triangle counts

Suppose a nonisomorphic H shares s>=3 physical edge cards with G. The degree-transfer reduction is elementary: extending one card by an edge either joins its two deficient vertices (gives G), creates two degree-(r+1) vertices (at most one good deletion), or creates one surplus z of degree r+1 and leaves one deficit y of degree r-1. Thus the good deletions selected are zt_i for distinct t_i, all nonadjacent to y in H, and

    G_i = H - zt_i + yt_i

are all isomorphic to G. Let T={t_1,...,t_s}. The proof applies to any selected subset of good deletions of size s>=3.

Let m_ab be the adjacency indicator of two distinct neighbors of z in H, indexed by surplus slots. For a retained slot b in G_i, its count on zt_b is K, i.e. its degree in the link of z after deleting t_i. Hence for fixed b, all m_bi, i good and i!=b, agree. In particular there is one common indicator on every pair of good t_i,t_j.

That indicator cannot be 1. Otherwise choose distinct i,j,k. The common edge t_jt_k has z as a common neighbor in G_i but not G_j, while y is not a common neighbor in either (yt_k absent). No other common-neighbor relation changes. This contradicts count K on the edge in both isomorphic repairs. Thus T is independent.

For each b in N_H(z) outside T, its adjacency to the t_i is all or none. It follows from the count K on a retained good edge that

    C = N_H(t_i) intersect N_H(z)

is a fixed set of size K, disjoint from T and independent of i. Every b in C is adjacent to all good t_i, to z, and also to y: compare the common-neighbor count on bt_i in G_i and G_j (j!=i). It loses z in G_i, and the only possible replacement is y; since the two counts equal K, yb must be present. The new edge yt_i has K triangles in G_i, so

    N_H(t_i) intersect (N_H(y) minus {z}) = C

for every i as well: the possible common neighbor z in H disappears when zt_i is removed. In particular no t_i is adjacent to any other root-neighbor outside C (except z itself).

For each b in C, the common neighbors of z,b in any G_i include the s-1 retained good t_j. Consequently K>=s-1, immediately excluding any three-card rival for K=1. This also shows that if K=2 then s=3 (or choose any three).

## 2. Link-component imbalance for K=2

Define the local link L_X(v)=X[N_X(v)], the graph induced by the neighbors of v. In every G_i all local links are finite simple 2-regular graphs, since each link degree is the triangle count of the corresponding incident edge. Thus each is a disjoint union of cycles. Their total number of components over all vertices is an isomorphism invariant.

We compare L_{G_i}(v) across the three repairs on the same vertex set.

* At y the old-neighbor link is fixed and one new slot t_i is attached to exactly C; hence the links are isomorphic for all i.
* At z the old link has the three independent t_i with the identical neighbor set C in that link. Deleting any one gives isomorphic links.
* At t_j, in its own repair the root slot z is replaced by y, with exactly the same adjacency to the remaining slots, namely C. In any other repair no link edge changes, because the other good t_i is not a neighbor of t_j. So these links are isomorphic too.
* At every vertex v outside {y,z} union T union C the neighbor set is unchanged, and no link edge changes: a removed or added root-good edge belongs to a link at v only when v is a common neighbor of its endpoints, necessarily in C.

Only the two vertices b in C can contribute different numbers of link components. Fix one of them. Its neighbor set in H is unchanged by all repairs. In L_H(b), z has degree 3, y degree 1, and all other vertices degree 2. Indeed the count of triangles through bz in H is K+1, through by is K-1, and any other incident edge of b has its target count K (compare a repair not moving its other endpoint). The three neighbors of z in this link are exactly t_1,t_2,t_3. The repair at index i changes this link solely by replacing zt_i with yt_i.

In a finite graph with these degree conditions, z,y belong to the same component by the handshake lemma. That component has as many edges as vertices, hence is unicyclic. It consists of a cycle through z, with a single path from z to the leaf y (every other vertex has degree 2). All other components are cycles. Exactly one of the three z-edges starts the path toward y. Deleting that edge and joining its other endpoint to y splits the component into two cycles. Deleting either of the two cycle edges and joining its other endpoint to y produces one cycle. The operation always yields a simple 2-regular graph, as already known from the regular triangle counts; in particular the tail closing edge cannot be a loop or duplicate. Thus for this b there is exactly one special repair in which the number of link components is one larger than in the other two repairs.

Sum the number of local link components over all vertices of G_i. Everything outside C gives an i-independent contribution. For each of the two b in C we have a fixed baseline plus 1 on exactly one of three repairs. Since the three G_i are isomorphic, the total must be the same in all three. But the sum of the three increments is 2, not divisible by 3. Contradiction.

This proves Theorem 1, including all disconnected and arbitrarily high-valency targets. Unlike the ally bound this excludes every three-card rival, not merely guarantees a particular identifying triple.

## 3. Stronger degree obstruction for positive uniform K

Keep s selected good branches, independent T, common set C of size K. Let epsilon be the adjacency indicator yz in H. Write

    D = (N_H(y) intersect N_H(z)) minus C
    Y = N_H(y) minus (C union D union {z})
    Z = N_H(z) minus (C union D union T union {y}).

If epsilon=1 then D is empty: yz is present in all repairs and its common-neighbor count is K, all C already being common neighbors. No vertex in D,Y,Z is adjacent to any good t_i. This is exactly the common-neighbor conclusion of Section 1. Let W be the remaining vertices outside {y,z} union T union C union D union Y union Z. In particular W contains no neighbor of y or z.

Fix b in C, and write c_b,h_b,p_b,q_b,w_b for its numbers of neighbors in C,D,Y,Z,W respectively. Its degree in H is r, and it has additionally the s good neighbors and both roots. In G_i the triangles on bz and by give respectively

    K = s-1 + epsilon + c_b + h_b + q_b
    K = 1   + epsilon + c_b + h_b + p_b.

So p_b=q_b+s-2. The triangles on bt_i in G_i include y, its c_b neighbors in C, and some of its neighbors in W; no vertex in D,Y,Z or another good t_j can be a common neighbor. Hence

    w_b >= K-1-c_b.

Substituting in its degree identity,

    r = s+2+c_b+h_b+p_b+q_b+w_b
      >= K+2s-1+h_b+2q_b.

This proves d>=2s-1 and h_b+2q_b<=M=d-2s+1. In particular its cross degree to D union Z is <=M, or <=floor(M/2) if epsilon=1 (h_b=0).

The surplus link in G_i has C, the s-1 retained good vertices, y if epsilon=1, and D union Z. Every retained good slot is adjacent only to C. If y is a slot it too is adjacent only to C. Thus each vertex in D union Z, whose size is n=d+1-s-epsilon, has all its K link neighbors among C and D union Z, and must have at least max(0,K-n+1) neighbors in C. Counting these cross edges in two ways gives precisely the claimed capacity inequality.

If d=2s-1 then M=0 and n=s-epsilon>=2. The block D union Z has no edges in the surplus link to C, so its K-regular induced graph requires K<=n-1=s-epsilon-1. On the other hand each b in C is adjacent in that link to the s-1 retained good slots and to y if epsilon=1, forcing K>=s-1+epsilon. Hence epsilon=0, K=s-1 as claimed.

For any selected three repairs, d>=5. Equality d=5 implies K=2, already excluded by Theorem 1. For K>=3 we therefore need d>=6, or r>=K+6. When r<=8 this rules out K>=3. For r=9, rK is even (sum of degrees in any vertex link is even), so K must be even; K>=4 gives r>=10, contradiction. This proves the claimed all-valency-through-nine corollary.

### Scope and next directions

K=0 (triangle-free) is not covered; neither are all uniform positive K>=3 at larger valency. The capacity inequality further excludes dense triangle counts beyond the r>=K+6 threshold, for either value of epsilon. Its D term is essential: when y,z are nonadjacent they can have common neighbors outside C, so one must not simply bound the cross degree by floor(M/2). The key new idea for K=2 is the *sum over all vertex links* of a global isomorphism invariant, not a local link pattern alone; it may suggest higher-K obstructions. All results are analytic, and independent review and scoped priority are pending.
