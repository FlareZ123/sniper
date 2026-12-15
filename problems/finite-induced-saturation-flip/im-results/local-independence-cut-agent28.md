# Row-only clique transfer and a much stronger unrestricted cut-expansion theorem

Agent28, 2026-12-15. **Author-level analytic results** for the paired-incidence family C_t, issue #4932, Bonamy et al. Problem 8.1. Not a complete nonsaturation theorem.

## Statement

As in [A120](incidence-separator-agent120.md), t>=2, q=6t, N=16^t, H=C_t has independent shores X (N rows) and Y (2q signed-mask columns). Each row is adjacent to exactly one sign of each of q masks, each column has N/2 neighbors, and all distinct masks have independent binary evaluations over the row set. Put d0=2q-2.

Let G be any finite C_t-induced-saturated graph on at least two vertices. Write alpha_v=alpha(G[N_G(v)]), the maximum size of an independent set in the open neighborhood. Define

    L={v: alpha_v <= N/2-2},    D=V(G) minus L.

Then:

1. L is a clique, and for every x in L, G[D union {x}] is C_t-free and every toggle incident to x in this induced graph has an actual C_t witness there, with x in the row shore. In particular every x in L has at least d0 neighbors in D.
2. In any cut V(G)=A disjoint B, put a=|A|, h=|A intersect D|, m=e(A,B). Then

       m >= d0*a + h*(N/2-1-d0-a).                 (1)

   Consequently every A with a<=N/2-2q+1 expands by at least d0*a, without any restriction on the total host order or cut size.
3. For an arbitrary cut with a=min(|A|,|B|),

       m >= min((2q-2)*a, q*N/4-1).                (2)

   This doubles the linear coefficient and increases the large-side threshold from N/4-1 to q*N/4-1 in A120's earlier cut theorem. For restricted edge connectivity (a>=2), the new lower bound is 4q-4=24t-4.
4. If m<N/2-1, the smaller side A is a clique, every C_t witness of any toggle has all Y columns in B, and each x in A has at least d0 crossing neighbors. All incident x-B toggles are witnessed in B union {x}. In particular any cut attaining the linear bound below N/2-1 is supported on a clique with exactly d0 crossing neighbors per vertex.
5. If any vertex has total degree d0, it is the only member of L; every other vertex has an independent neighborhood of size at least N/2-1, hence degree at least N/2-1. More generally, |L|<=deg(x)-d0+1 for each x in L. This is a sharp separation in the *necessary* degree regimes, not a construction.

All results transfer to complementary targets by complementing host and target.

## 1. Row-only clique and incident-toggle transfer

A single adjacency toggle increases the independence number of the neighborhood of any fixed vertex by at most one. For a toggle incident to the vertex, the neighborhood changes by at most one point and edges between old neighbors do not change. Otherwise its neighborhood is unchanged, and an independent set after an internal edge deletion loses at most one point when the deleted edge is restored.

Therefore in any witness after one toggle, a vertex of L cannot be a Y-column, which needs N/2 independent neighbors. Any nonedge joining two vertices of L is impossible: adding it would force both endpoints into the row shore of its witness, where they cannot be adjacent. Thus L is a clique. Any witness has at most two L vertices (a clique changed by one pair admits an independent set of at most two vertices), and all its Y vertices are in D. Thus |D|>=N+2q-2.

For x in L and y in D, any witness of toggling xy contains x on the row shore; it cannot contain another L vertex, since the edges between x and other L vertices remain present. It lies in D union {x}. This establishes the pointed saturation property of the induced graph on D union {x}.

We give the local degree argument to make explicit that no saturation of the other pairs of this induced subgraph is assumed. The argument works whenever a vertex x has incident-toggle witnesses in a vertex set B union {x}, with x always a row, and |B|>=N+2q-2 (or simply a nonneighbor in B when its degree is small). Write P=N(x) intersect B, d=|P|, suppose d<=2q-3. For any nonneighbor y in B, an addition witness of xy supplies q-1 independent neighbors of x inside P, all nonadjacent to y. Hence

    |N(y) intersect P| <= d-(q-1) <= q-2.        (3)

Such nonneighbors exist because B is large; P is nonempty because of the q-1 selected neighbors.

For each z in P, a deletion witness of xz has q independent neighbors T of x in P minus {z}. If z were a column it would be the sign opposite one of the columns of T. The two near rows differing from x on that mask are both adjacent to z and q-2 members of T. These rows are nonneighbors of x in the original graph and lie in B, contradicting (3) since they have at least q-1 neighbors in P. Therefore z is a row. Its common neighbors with x in the witness give at least q/3 neighbors of z in the independent q-set T of P.

The [independent-neighborhood lemma of A120](independent-neighborhood-agent120.md), section 1, says that in a graph on fewer than 2q vertices with independence number at least q, if 3r>=q then some vertex has fewer than r neighbors in every independent set of size at least q. Apply it to G[P] with r=q/3. Every z in P has the opposite property, contradiction. Thus d>=d0.

In particular each x in L has at least d0 neighbors in D. Since L is a clique, deg_G(x)>=d0+|L|-1, giving claim 5. The same incident-toggle transfer allows the Critic's minimum-degree neighborhood-star proof (section 5 of [the quantitative deficit note](neighborhood-deficit-critic.md)) to be applied to the pointed graph whenever the crossing degree is exactly d0: its proof uses only the incident toggles and the near rows in their witnesses.

## 2. Unconditional small-set expansion

Fix A, B and h as in the statement. Every low vertex x in A intersect L has at least d0 neighbors in D, of which at most h are in A. Thus its crossing degree is at least d0-h (additional L neighbors across the cut only help).

Every high vertex y in A intersect D has an independent neighborhood set J of size N/2-1. Since L is a clique, J contains at most one vertex of L. It contains at most h-1 of the other high vertices of A, because the open neighborhood excludes y. Thus |J intersect A|<=h, and the crossing degree of y is at least N/2-1-h.

Summing the two bounds (they remain valid even if a right-hand side is negative) gives

    m >= (a-h)(d0-h)+h(N/2-1-h)
      = d0*a + h(N/2-1-d0-a).

This proves (1), including the exact unrestricted linear bound for a<=N/2-1-d0.

## 3. A stronger column-split cut lemma

Consider any partition of the vertices of the target H, not of a host. Let c be the smaller of the two numbers of Y columns on its sides, so 0<=c<=q. For a uniformly random X row let K be its number of neighbors among the c minority columns. No matter where each row is placed, the number of crossing edges from that row is at least min(K,q-K).

If c<=q/2, then K<=c<=q/2 always, and E K=c/2, so the minimum possible total cut size for this fixed Y partition, allowing arbitrary row placements, is exactly c*N/2.

If c>q/2, write c=q/2+s, 1<=s<=q/2. Masks with both signs in the minority contribute a constant one to K; masks with exactly one sign contribute pairwise independent Bernoulli(1/2) variables, because distinct nonzero binary masks are independent. If w is the number of these split masks, Var(K)=w/4<=c/4 and E K=c/2. The elementary inequality

    s(q-s)>=q/2+s=c

holds throughout the stated interval (the difference is concave, and at its endpoints it is nonnegative for q>=4). Hence

    E[(K-q/2)^2] <= c/4+(q-c)^2/4 <= q^2/16.

By Cauchy-Schwarz, E|K-q/2|<=q/4, and therefore E min(K,q-K)>=q/4. We have proved:

    if c>=q/2, every such cut in H has at least q*N/4 edges;
    if c<=q/2, its cut has at least c*N/2 edges.       (4)

In particular any split of the Y shore has at least N/2 crossing edges. This exploits the actual paired signs and pairwise independence, not just one common-column-neighbor pair.

## 4. Arbitrary-cut expansion up to qN/4-1

For a host cut with smaller side A suppose m<q*N/4-1; otherwise (2) is immediate. Every single toggle has cut size m'<=m+1<q*N/4, and every induced C_t witness after it has a Y partition with minority size c<q/2 by (4). Put k=q/2.

Take any cross nonedge xy, and orient its addition witness so x is a row, y a column. If x is in the side with c minority columns, at least q-c of its q selected neighbors cross the cut, so its original crossing degree is at least q-c-1>=k. Otherwise y is a minority column. Let R be the number of selected rows on the minority side. Each has at least q-c crossing neighbors; distinct rows supply distinct crossing edges. Thus

    R <= m'/(q-c) < k*N/(2(k+1))
      = N/2-N/(2(k+1)).

The column y has N/2 neighbors, so its original crossing degree is at least N/2-R-1>N/(2(k+1))-1>=k, since N>=2(k+1)^2. Thus **every cross nonedge has an endpoint of crossing degree at least k**.

There are fewer than N/2 vertices of B with crossing degree at least k, because their degrees sum to at most m<k*N/2. But |B|>=|G|/2>=N/2+q. Hence more than q vertices of B have crossing degree below k. If any vertex of A had crossing degree below k, it would have to be adjacent to every such B vertex (otherwise their cross nonedge violates the previous conclusion), impossible. Every A vertex therefore has crossing degree >=k, whence

    a<=m/k<N/2.                                   (5)

We next shrink this preliminary bound using the local-independent-neighborhood dichotomy. Let h=|A intersect D|. If h>=N/4, averaging the crossing degrees of these h vertices yields some v in A intersect D with crossing degree <q. An independent neighborhood set of v of size N/2-1 then contains an independent set I inside A of size at least N/2-q. Since a<N/2, every z in I has internal degree at most a-|I|<=q-1. All but at most one z in I lie in D (L is a clique); each of those vertices has total degree at least N/2-1. Hence

    m >= (N/2-q-1)(N/2-q) > q*N/4,

contradiction. The last inequality follows, for instance, from N>=16q. So h<N/4.

Every high vertex in A now has crossing degree >=N/2-1-h>N/4-1 by section 2. Therefore

    h < q*N/(N-4) < q+1,

and integrality gives h<=q. Every low A vertex has crossing degree >=d0-h>=q-2; high vertices also have crossing degree >=q-2. Consequently

    a <= m/(q-2) < q*N/(4(q-2)) <= 3*N/10
      <= N/2-2q+1.

The final inequalities use q>=12 and N>=16q. Now the unconditional small-set formula (1) gives m>=d0*a. This proves (2). The scalar facts N>=16q and N>=2(k+1)^2 hold at t=2 and persist because N is multiplied by 16 per increment of t while the right sides grow only linearly or quadratically. The restricted edge-connectivity consequence uses q*N/4-1>=2d0.

## 5. Structure below the N/2 threshold

If m<N/2-1, any one-toggle witness has cut size <N/2, so (4) says all selected columns lie on one side. By (5), a<N/2. Were all columns in A, at least N-a selected rows would lie in B and contribute q(N-a)>m+1 crossing edges, impossible. Therefore every witness has all columns in B.

Adding a nonedge inside A would force both endpoints to be rows, impossible; hence A is a clique. In every x-B toggle witness, x in A is a row, and no other vertex of A can be selected because its edge to x remains present. Thus these witnesses lie in B union {x}, and x is always a row. The incident-toggle argument of section 1 applies with P=N_B(x). (The requisite B size when d is small follows from |B|>=N/2+q.) It gives d_B(x)>=d0 for every x in A, proving the stronger pointwise statement. Equality m=d0*a forces each crossing degree to equal d0.

## Scope and reproducibility

These are all-order structural and expansion theorems, not coding-only order estimates or exclusions of restricted algebraic hosts. The old common-neighbor threshold N/4-1 is replaced by qN/4-1 and the edge expansion coefficient is doubled. Large cuts above that threshold and sufficiently highly connected finite hosts remain possible; no original-solution count. The proof uses A120's independent-neighborhood lemma, which has a literal Lean verification, and otherwise elementary arguments. Independent mathematical review and scoped external priority remain pending.

[Exact signed-mask plane-profile diagnostics](../sims/local_independence_cut28.py) enumerate all distinct column-count/distribution profiles through t=6 by convolution of the 11 local plane profiles; they test (4) and numerical inequalities, not a census of saturated hosts. Push CI on ci/agent28 at revision 8297bf0c07004e87c8b204eae98e7e6fe8444a70.
