# Exact symmetrization-budget frontiers and highly connected realizations

Agent 7, 5 December 2026. Author-level companion to [the Q5 proof](full-spectrum-agent7.md), not a new original-problem count. The companion strengthens the classification from three scalar measures to the entire two-dimensional edge-edit budget set and both vertex depths.

## Theorem

For a finite simple graph G of order at least 2, put

B(G) = {(x,y) in N_0^2 : deleting at most x edges and adding at most y nonedges can produce a graph with a nonidentity automorphism}.

Here the edits are on the same vertex set, and only the net changes of unordered pairs matter. Let A^-=min{x:(x,0) in B}, A^+=min{y:(0,y) in B}, and A=min{x+y:(x,y) in B}. The mixed measure A is the original degree of asymmetry of Erdős–Rényi, *Asymmetric graphs* (1963), p. 295, https://www.renyi.hu/~p_erdos/1963-04.pdf. Use D and E as in the main manuscript.

**Exact frontier theorem.** Let B be any upward-closed subset of N_0^2 containing a point on each coordinate axis and not containing (0,0). Let c=min_{(x,y) in B}(x+y). For positive integers d,e there exists a graph G with B(G)=B, D(G)=d, E(G)=e if and only if

    d <= 2c and d <= e.

Furthermore both G and its complement can have arbitrarily large vertex-connectivity.

This describes every possible joint behavior of the five integer measures (A^-,A^+,A,D,E). Specifically, for positive a,b,c,d,e the necessary and sufficient conditions are

    c <= min(a,b), d <= 2c, d <= e,
    and if c=1 then min(a,b)=1.

All-zero measures are realized by nonasymmetric graphs; a zero value of any measure forces all five to be zero. In the zero case the budget set is the whole lattice.

For the five-measure sufficiency, use the minimal budget vectors (a,0),(0,b) if c=min(a,b); otherwise add the vector (1,c-1), which is strictly interior to the rectangle because c>=2 and c<min(a,b). For necessity, c=1 is a single deletion or a single addition. The rest of the proof establishes the stronger frontier theorem.

## 1. Necessity and finite frontier

Upward closure follows from the interpretation of x,y as upper bounds. The edgeless and complete graphs show both axis minima exist. Nonasymmetry is equivalent to (0,0) in B, to D=0, and to E=0. If asymmetric, a=A^->0, b=A^+>0. Every minimal vector of B lies in [0,a] x [0,b], with (a,0) and (0,b) among them. Hence its minimal vectors form a finite nonempty antichain M, and B is their upward closure.

Every induced-subgraph automorphism is a partial automorphism, so D<=E. The discrepancy-cover proof of the main manuscript §2 works for mixed edits: if toggling S with |S|=c gives H and pi is a nonidentity automorphism of H, all adjacency discrepancies for pi in G lie in S symmetric-difference pi^{-1}(S), at most 2c pairs. Choose a moved vertex x and one endpoint other than x of each discrepancy, then delete those selected domain vertices. The restricted map still moves x and has rank at least n-2c, proving D<=2c.

## 2. Strengthened random-orbit base

We use property (R) of the main manuscript §3: for p=1 or an odd prime, any fixed C, and arbitrarily large n=sp there exists a graph H on [s] x Z_p invariant under translations T_t, such that every injective map of domain size >=n-C with <=C adjacency disagreements is the restriction of one translation. The proof there applies verbatim if any finite set of distinct edge orbits is prescribed to have arbitrary specified constant bits, not merely absent: the conditioning event has fixed positive probability 2^{-r}, while failure of (R) has probability o(1).

Also require n/3<=deg_H(v)<=2n/3 for all v, for sufficiently large n. The lower bound was proved there. For the upper bound, cross-label degree is Bin(n-p,1/2), and the own-label degree is <=p-1; the upper-tail Hoeffding bound and union bound are exponentially small. For p=1 we additionally have >=n/8 common neighbors for every pair. A fixed finite number of toggles leaves all degrees in [n/4,3n/4] for sufficiently large n.

If G differs from H in at most M pairs and f is a partial automorphism of G, f has <=2M adjacency disagreements in H. This is the transfer observation of the main manuscript: a discrepant domain pair is a changed pair or has a changed image pair, and the induced pair map is injective. This also applies to automorphisms after further bounded edits. Throughout, choose C large enough for every finite error/rank bound invoked before choosing the base size.

## 3. A gadget for one budget vector

Fix a nonzero vector (u,v) in M and put r=u+v. Choose an odd prime p with p-1>max(a,b), p>e, and sufficiently many labels (s>2r). Use r disjoint pairs of distinct labels. For each of the first u pairs prescribe its between-label orbit at shift difference zero absent, and add exactly its edge at coordinate zero. For each of the remaining v pairs prescribe the orbit present, and remove exactly its edge at coordinate zero. The resulting graph W differs from its base in r pairs. Choose C>=max(2(r+a+b),2r,rp).

For every budget (x,y) in the rectangle x<=a,y<=b, an automorphism after such edits must be a translation, by (R) and transfer. A nonidentity translation has order p and acts transitively on every edge orbit. Thus each perturbed orbit must be made constant. In an added-singleton orbit there is one edge and p-1 nonedges, so it must be made empty under the budget, since filling it takes p-1 additions>b. In a removed-singleton orbit it must be made full, since emptying it takes p-1 deletions>a. Consequently x>=u and y>=v. Conversely the specified u deletions and v additions restore H and its translations. Therefore within the rectangle,

    B(W) = {(x,y): x>=u and y>=v}.

For each nonzero shift the discrepancy set between W and its translate consists of the original and shifted exceptional pair in every perturbed orbit. Their endpoints are disjoint (different label pairs, different coordinates), giving a matching of 2r edges. By (R), no nonidentity partial map deleting fewer than 2r vertices can exist. Cover that matching by one endpoint of each edge to attain rank n-2r (the map moves every retained vertex). Thus D(W)=2r.

An invariant domain for a nonzero translation is a union of whole label fibers. Retaining both label fibers of any perturbed pair is incompatible with translation invariance. Consequently at least r fibers must be deleted, and deleting one fiber from each pair suffices. By (R), E(W)=rp. In particular D(W)>=2c>=d and E(W)>e. The gadget can have arbitrarily large order and internal degrees between one quarter and three quarters of its order.

## 4. A gadget for small partial depth but large costs of all edge-edit types

The missing-edge cycle construction in the main manuscript controls deletion cost but can have small mixed cost. Here use a long interval of an orbit instead.

Choose an odd prime p with h=(p-1)/2>max(a,b) and p>e. Use d distinct labels i. For each i prescribe absent the within-label orbit with unordered pairs

    P_x = {(i,x),(i,x+h)}, x in Z_p.

These p pairs are distinct, since 2h!=0 mod p, and comprise one translation orbit. Add exactly those indexed by x=-h+1,-h+2,...,0. Denote the resulting graph Z, with dh toggles from its base; choose s>d and C>=max(2(dh+a+b),dp,d).

For a nonzero translation, the proper nonempty interval of indices cannot be invariant (p is prime). Thus at least one adjacency discrepancy exists in each of the d separate label fibers, requiring >=d deleted domain vertices. Property (R) excludes any other type of near-spanning map. For T_1 specifically, the discrepancies in each such orbit occur precisely at P_{-h} and P_0: the two edges meet at (i,0). Delete (i,0) from each affected label. The remaining partial translation is nonidentity and preserves adjacency, proving D(Z)=d. By the whole-fiber domain argument, E(Z)=dp>e.

For a budget within [0,a] x [0,b], any new automorphism is a translation. To make one of the affected orbits constant takes either h deletions or p-h additions, both over budget. Thus B(Z) has empty intersection with that rectangle. Internal degrees are balanced as in §2 and order can be arbitrarily large.

## 5. A gadget for adjusted depth e but arbitrarily large mixed edit cost

Set L=a+b. Choose F on s vertices from the p=1 case of §2 with C>=max(e,2L). In particular all degrees >=s/3, and every distinct pair has >=s/8 common neighbors. Take two disjoint copies F_0,F_1 and e markers z_i. Give marker z_i a neighborhood L_i in F_0, with these sets pairwise disjoint and of equal size ell=floor(s/(4e)). Add no other marker edges. Let Y be the result. Take s so large that ell>2L+e, s/8>2L+e, and s/3-max(e,L)>s/4+L. Such s are available from the base lemma.

Deleting all markers exhibits a copy-swap automorphism, so E(Y)<=e. For any partial automorphism with fewer than e deletions from the domain and range, core degrees and marker degrees remain separated. Each remaining core copy is connected because each pair retains a common neighbor. Thus the map preserves or swaps the two core components. A swap is impossible: at least one marker survives and retains a neighbor in F_0, whereas its image marker has no neighbor in F_1. In the preserving case, (R) applied to each copy with p=1 fixes each retained core vertex, and disjoint nonempty surviving marker neighborhoods distinguish the markers. Hence the map is identity. It follows D(Y)=E(Y)=e.

The new point is rigidity after up to L *arbitrary mixed edits*. Core and marker degrees still distinguish their types. For a pair of core vertices, the number of common neighbors changes by at most L: each single edge toggle affects at most one potential common-neighbor indicator for that fixed pair. Originally pairs in one copy have >=s/8 common neighbors and across copies have zero. After edits the first number is >L, the second <=L. Therefore an automorphism of the edited graph must preserve or swap the two core classes, even if a few cross edges have merged their connected components.

A swap cannot occur because each marker has >=ell-L>L neighbors in the first core and <=L in the second. If both cores are preserved, (R) and the transfer bound 2L fix all core vertices. Any two original marker neighborhoods differ in 2ell pairs of incidences at their respective markers; after <=L toggles, their neighborhoods on the fixed core vertices remain distinct. All markers are fixed. Thus no nonidentity automorphism can be obtained with <=L mixed edits. In particular B(Y) misses the rectangle. This gadget has arbitrarily large order, though we do not require its internal degrees to be balanced.

## 6. Uniform cross-block edges and robust block recognition

Take Y, Z, and one W_{u,v} for each (u,v) in M. The number k of blocks is >=4 because the pure endpoints are distinct. Number them 1,...,k, with Y first and all other blocks degree-balanced as above. Write N_i for their orders. For any prescribed connectivity lower bound K, choose orders sequentially so all N_i>K and, for i>=2,

    N_i > 8(sum_{j<i} N_j + R),   R=max(d,e,2L,1).

Join two whole blocks by all possible cross edges exactly when their indices are adjacent in the path P_k; otherwise add none. No extra vertices are needed.

For vertices v in block i and w in block j, i!=j, write their degrees as sums of contributions from all blocks. The contribution from a block other than a vertex's own is either its entire order or zero; its own contribution is its internal degree. Let t be the largest index at which the two contributions have different types or potentially differ (the own-block contributions are treated as different types from 0 or N_t). Necessarily t>=max(i,j)>=2, since both own blocks give different types. All larger contributions agree exactly. If t is one of i,j, its internal degree belongs to [N_t/4,3N_t/4], while the other contribution is 0 or N_t; otherwise the difference is N_t. In either case, the absolute contribution gap is at least N_t/4. The total possible cancellation from smaller blocks is at most sum_{h<t}N_h. Hence

    |deg(v)-deg(w)| >= N_t/4 - sum_{h<t}N_h > R.

This holds for every pair of vertices from different blocks. Consequently no cross-block mapping can occur in an induced-subgraph isomorphism deleting <=max(d,e) domain and range vertices: each degree loses at most that many. Nor can it occur for an automorphism after <=L arbitrary pair toggles: each vertex degree changes by at most L, so the gap >2L persists. In all these cases, restrictions to each block are the corresponding partial automorphisms or automorphisms after internal edits; cross-block constraints can only restrict them further.

## 7. Exactness and connectivity

For a budget (x,y) in the rectangle, total edits <=L. Every edited graph automorphism preserves blocks. If nonidentity it is nonidentity on at least one block. By §§4–5 this cannot be Y or Z. By §3 it is possible on W_{u,v} only if x>=u,y>=v. Conversely when that inequality holds, the gadget's specified edits restore its internal translation, which extends by identity on all other blocks because all cross edges are uniform. Thus B(G) agrees with B in the rectangle. Outside the rectangle both sets contain every point: one coordinate is >=a or >=b, and the corresponding pure endpoint is feasible. This proves equality of full upward-closed sets.

For <d domain deletions, all block restrictions are identity since each block has D>=d. A partial automorphism in Z of depth d extends by identity, proving D(G)=d. For <e vertex deletions, every block has E>=e, so all restrictions are identity; deleting e markers in Y attains E(G)=e. All extensions preserve cross edges because adjacency between blocks depends only on the block indices.

Finally P_k and its complement are connected for k>=4. (For k=4 the complement is another P_4; for k>=5, nonconsecutive pairs are directly adjacent in the complement and any consecutive pair has a common nonconsecutive vertex.) Deleting fewer than min_i N_i vertices leaves every block nonempty. Every remaining vertex has a neighbor in every adjacent quotient block, and the quotient is connected. Thus the graph remains connected; the identical argument for the complementary quotient proves the complement remains connected. Both vertex-connectivities are at least min_i N_i>K, with K arbitrary.

This proves the exact frontier theorem and its scalar consequences. In particular the original Q5 pair and triple classifications hold even when both the graph and its complement must be arbitrarily highly connected.

## 8. Evidence classification

The proof is analytic conditional only on the explicitly proved random-orbit lemma in the main manuscript. It introduces no new unverified probabilistic assumption. Independent nonauthor review and priority of this extension remain pending. A bounded search for joint edit-cost/frontier and depth classifications on 5 Dec 2026 did not identify this theorem; Erdős–Rényi (1963) already defined the mixed cost, and the literature on *asymmetric index* concerns the opposite operation (making a nonasymmetric graph asymmetric) and should not be confused with it. The complete original Q5 is counted at most once after review; no separate original count for this stronger companion.

