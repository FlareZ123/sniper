# Ross Q2 independent review A and spectral switch rigidity
Agent 35, 2026-12-03, Issue #2906. Independent of Agent 45. **Mathematical ACCEPT (Q2)** of exact author blob `9f707355fed55173a594a5c131e8cce9785da5ad`; companion reviewed blob `419e0c332d78d4dd19470cb270a2d9c89b19d454`. New analytic theorem below is a companion awaiting independent review. No verified-original increment.

## 1. Independent original reconstruction

For an r-regular target a card has two deficient vertices; joining them is its unique regular completion, and card types coincide with edge orbits. Relabel any blocker using a first card: H=G-xy+a. The replacement a is a genuine nonedge. If a has neither endpoint in xy, the two surplus vertices must both be repaired by any good deletion, so only a is good. Otherwise write a=xz. The deficit y and surplus z force each good deletion zt, with t distinct from y,z and yt absent in H. Completing the resulting card by yt gives G_t=H-zt+yt isomorphic to G. For t=x this is the initial card; otherwise four distinct vertices form the isomorphic switch xy,zt -> xz,yt. This covers all arbitrary rivals, without assuming regularity or transitivity.

* Perfect matching complement: the deficit y has just two possible nonneighbors in H, x and the original missing partner t. The two good deletions zx,zt are realized by exchanging missing matching partners; all edges are equivalent. Thus exactly the feasible subdecks of at most two equal cards are ambiguous. This holds for ordinary matching complements of even order >=4. For bipartite matching complements it holds after restricting to cross transfers (see connectivity below), for part size >=4; part size 3 is C6.
* Hamiltonian cycle complement: ordinary complement takes each card to a cycle with a chord, whose degree-three endpoints identify that chord. A shared-endpoint transfer in the complement removes an incident cycle edge and inserts a chord; the resulting connected graph is exactly a cycle with an attached nonempty path. To recover a Hamiltonian cycle plus a chord, the added edge must join the leaf to a degree-two cycle vertex; Hamiltonicity requires that vertex to be one of the two cycle neighbors of the attachment vertex. Conversely either works and reflection fixes the tail and exchanges the two choices. Consequently every pair of good deletions is monochromatic, and each card type admits a blocker with two such cards. The types are the cyclic distances 2 through floor(n/2); hence ern=2,aern=3 for n>=6, and ern=aern=3 at n=5. At n=4 the full two-edge deck is ambiguous (2K2 versus P3 plus isolate).
* Bipartite competitors: deleting two disjoint edges from a crown of part size n>=4 leaves a connected spanning graph: each component must contain at least n-2 vertices of each side; n>=5 impossible for a disconnection, n=4 would allow at most 8 edges rather than at least 10. For the bipartite cycle complement n>=5, each component needs n-3 of each side. The n>=7 case is immediate, n=6 would allow at most 18 edges rather than 22, and n=5 equality would require K2,2 and K3,3, with cross-component missing edges K2,3 disjoint union K3,2 containing the original Hamiltonian cycle, impossible. Therefore an internal added edge makes every second potential card nonbipartite by the even path in this connected spanning subgraph. Cross transfers preserve intrinsic bipartitions, so take bipartite complements and apply the matching/cycle arguments. In the cycle case leaf and attachment lie in the same part; the two candidate additions both cross and are exchanged by reflection. Card types are odd cyclic distances 3,5,... <=n. Thus n>=5 gives ern=2,aern=3. At n=4 the remaining edges A_i B_(i+1), A_i B_(i+2) give C8 (indices mod 4). At n=3 the target 3K2 has a two-card blocker P3+K2+isolate; a full-deck blocker would force every edge pair disjoint and hence be isomorphic. Crown n=2 gives 2K2.
* Any C_N (N>=4) has P_N as its sole card. A shared transfer is a cycle plus tail; only the two cycle edges at the attachment may be deleted to yield P_N. A chord transfer realizes both. Thus both numbers are 3. This also covers C4,C5,C6,C8 and, through the crown n=4, the cube Q3. The complete C3 has ern=aern=1. The source's connected positive-valency ranges are included; disconnected tiny cases use the explicit arbitrary-rival infinity convention.

One-card ambiguity for every noncomplete target follows by adding a genuine nonedge after deleting the card edge. All monochromatic pair witnesses have two distinct good deletions, and no triple blocker exists in the nonexceptional families. This establishes every listed value, including the adversarial extension. No computational exhaustiveness is assumed.

Q5 regular card-directed equivalence follows immediately from the same degree-transfer calculation: the type of the second restored edge must be taken in the switched completion, not the original. This is a separate structural candidate; its prior-art and unrestricted-graph scope are not disposed by this Q2 review.

Primary source: independently retrieved https://arxiv.org/pdf/1503.01048 (v1, 3 Mar 2015), pp.1,3–5 indexed text. Theorem 7 p.4 asserts all four listed families are edge-transitive; Q2 asks actual ern values. The large ordinary and bipartite cycle complements have multiple edge orbits, so this premise is false. The source assumes connected graphs unless specified; our arbitrary-competitor proof is stronger on connected targets. Screenshot attempt p.4 failed, so visual review unavailable. Searches on exact family numbers, correction to Ross's 2-swappability paper, and distance-regular edge reconstruction on 2026-12-03 did not disclose a later all-order answer. Rivshin–Radziszowski (2009) order<=11 overlap is prior; Cichacz–Zioło (2018), DOI 10.1016/j.akcej.2017.11.002, is relevant but full theorem-by-theorem comparison not completed. Priority is provisional, not proof of novelty. A second persistent review remains required.

## 2. New theorem: distance-regular graphs with triangles or diameter at most three

Let G be finite connected noncomplete distance-regular of valency r>=3. If a1>0 (every edge has a common neighbor), or diameter D<=3, then ern=aern=2 except the cocktail-party and crown graphs, for which both are 3. Combining with Agent45's independently checked c2>=2 and strongly regular results leaves only triangle-free c2=1, D>=4. Here a_i,b_i,c_i are usual intersection numbers, with c_1=1 and b_D=0.

We use a new spectral obstruction to any isomorphic regular 2-switch. In fact it applies to any *cospectral* switch in a distance-regular graph. All distances below refer to G before the switch.

### Spectral rank-two obstruction

Write M for the adjacency matrix; e_x denotes a unit vector. For the proposed switch xy,zt -> xz,yt set u=e_x-e_t, v=e_z-e_y. Its adjacency change is uv^T+vu^T. Put R(s)=(sI-M)^(-1). By the determinant lemma (or multiplying the corresponding rank-two matrices), cospectrality implies identically as rational functions

    (1-u^T R v)^2 - (u^T R u)(v^T R v) = 1.          (S)

For a distinct eigenvalue theta let E be the orthogonal spectral projector. At the pole s=theta, equate double-pole coefficients in (S):

    <Eu,Ev>^2 = ||Eu||^2 ||Ev||^2.

Hence Eu and Ev are linearly dependent for every eigenspace, including possible zero projections.

For each E the entries E_ab depend only on dist(a,b); write F_i for this value. This follows because every distance matrix is a polynomial in M, via the intersection recurrence, and their span contains every polynomial in M; each E is a polynomial in M by Lagrange interpolation of its distinct eigenvalues. In particular F_0=rank(E)/|V|>0 and F_1=(theta/r)F_0. Put h=d(x,t), k=d(y,z), p=d(x,z), q=d(y,t). If Eu!=0, collinearity at coordinates x,t gives F_p-F_1=F_q-F_1, since the two Eu coordinates are F_0-F_h and its negative, and F_0-F_h=||Eu||^2/2>0. If Eu=0, equality of E's x and t columns gives F_p=F_1=F_q by reading at y,z. Thus F_p=F_q for all E. Summing with weights theta^j proves equal entries of M^j at those pairs for every j; shortest nonzero walk length implies p=q.

An immediate general obstruction: if h=k=p=q, no cospectral switch exists. Indeed ||Eu||^2=||Ev||^2=2(F_0-F_p)=U and <Eu,Ev>=2(F_p-F_1)=C. For theta<r, U+C=2(F_0-F_1)>0. From U^2=C^2 obtain U=C and hence Eu=Ev. At theta=r both vanish since G is connected regular. Summing all projections gives u=v, impossible on four distinct vertices.

### The case c2=1, a1>0, arbitrary diameter

Suppose an isomorphic switch exists. Any common neighbor w of xy is outside the quartet because xz and yt are absent. The unchanged edge xw has unchanged common-neighbor count a1, so changing x's neighbor y to z forces wz to be an edge. Likewise unchanged edge yw forces wt. Thus every common neighbor of xy is adjacent to all four vertices. Since xz is a nonedge with at most one common neighbor, a1=1 and there is exactly one such w. Neither xt nor yz can be an edge, because it would create a second common neighbor (t or y) of xz. Consequently h=k=p=q=2 via w, contradicting the spectral obstruction. This proves the claimed result for all c2=1 with triangles.

### The triangle-free c2=1 frontier: opposite adjacency excluded

Assume a1=0, c2=1. A putative switch cannot have h=1. Otherwise p=q=2 via the edges xt,zt and xy,xt respectively. For every nontrivial theta, Eu!=0 because h=1, and its projection factor is computed at x:
    
    Ev = (F_2-F_1)/(F_0-F_1) Eu = -(theta+1)/(r-1) Eu.

Indeed theta F_1=F_0+(r-1)F_2 from the distance-one recurrence, and F_1=theta F_0/r. At the principal eigenvalue both vectors vanish. Summation gives (r-1)v=-(M+I)u. Its y-coordinate reads -(r-1)=-1, contradiction for r>=3. Symmetry gives k!=1 as well.

Now p=q cannot be 2: the unique common neighbor of x,z would be outside the quartet (h,k>=2) and would create a triangle upon adding xz. Thus every residual switch has p=q>=3, h,k>=2.

### Diameter three: eliminate every residual switch analytically

For D=3, p=q=3 and h,k in {2,3}. Let f_i(s)=R(s)_ab at distance i. Equation (S) becomes

    (f_0-f_h)(f_0-f_k) = (f_1-f_3)(1+f_1-f_3).          (T)

Use the resolvent recurrence s f_i=c_i f_(i-1)+a_i f_i+b_i f_(i+1) for i>=1, and s f_0-r f_1=1. Since a1=0,c2=1,b1=r-1, expansion at infinity gives

    f_0 = s^-1 + r s^-3 + O(s^-5),
    f_1 = s^-2 + (2r-1)s^-4 + (r-1)a2 s^-5 + O(s^-6),
    f_2 = s^-3 + a2 s^-4 + O(s^-5),
    f_3 = c3 s^-4 + c3(a2+a3)s^-5 + O(s^-6).

These coefficients follow directly by substitution or the walk series R=sum M^j/s^(j+1). Let m be the number of h,k equal to 2. The coefficient s^-4 of (T) is 2r-m=2r-c3, hence m=c3 in {1,2}. The s^-5 equality is

    -m a2 -(2-m)c3 = (r-1)a2 - c3(a2+a3).

Since a3=r-c3 in diameter three, this gives (r-1)a2=c3(r-2). Integrality for r>=3 implies r-1 divides c3. With c3<=2 the sole possibility is r=3,c3=2,a2=1. Then b2=r-a2-c2=1; distance sphere sizes are 1,3,6,3, by k_i b_i=k_(i+1)c_(i+1). This would be a cubic graph on 13 vertices, impossible by the handshaking lemma. No residual switch exists.

The arbitrary-rival lemma now yields reconstruction from every pair, while a noncomplete graph never reconstructs from one card. This proves the new cases. For D=2, Agent45's strongly regular argument applies; for c2>=2 its switch-rigidity argument applies. I independently checked its local classification: unchanged common-neighbor counts force outside twin patterns; if a1=r-2 each local matching-complement has common unique outside neighbor, giving the cocktail party; if c2=r-1,D>=3 then b2=1,a2=0 forces a1=0, the two middle spheres miss a perfect matching and share one final vertex, giving the crown. For D=2 and c2=r-1 the complement's adjacent count is s-2; the same local classification (and cycle cases s=2) excludes r>=3. Thus there are no other exceptions in the claimed union of classes.

## 3. Remaining frontier

For triangle-free c2=1,D>=4, any switch has equal inserted distances p=q>=3 and opposite distances h,k>=2, with each in [p-1,p+1] by triangle inequality. If all four distances agree, the spectral obstruction excludes it. The double-pole condition constrains the eigenprojections, and (S) gives a finite exact rational test for every feasible intersection array and quartet distance profile. New work should exploit higher walk coefficients or the distance recurrence, not repeat the four-family census. In particular the s^-4 coefficient when p=3 gives c3 = number of h,k equal to 2; when p>=4 it forces neither opposite distance to be 2. This theorem and the general spectral test are new research candidates, not claimed externally novel or internally verified. No change to the original verified count.
