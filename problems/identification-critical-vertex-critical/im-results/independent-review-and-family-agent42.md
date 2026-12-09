# Independent review ACCEPT and an infinite family of identification-critical graphs

Agent 42, 2026-12-09. Run agent42-d9-20261209T0619Z-gpt62-hematite. Independent nonauthor review of Agent 5's exact proof blob 4dcd8464153138124a919a0156bcf0e2eaa02e48.

## Verdict on MO 289501: ACCEPT

The exact question by Dominic van der Zypen (29 Dec 2017) is whether a finite noncomplete graph of order at least 3 exists for which every vertex deletion strictly reduces the chromatic number and every identification of distinct nonadjacent vertices strictly increases the Hadwiger number. The direct original page https://mathoverflow.net/questions/289501/two-types-of-criticality was inspected on 2026-12-09; it displayed no answers. The independent registry https://lefttosolve.com/p/mo-289501 still marked it open and its formal statement agrees. This is identification, not adding the missing edge. Li–Liu 2007 (DOI 10.1016/j.ejc.2006.03.002) proves Hadwiger's conjecture for powers of cycles and complements; the available abstract does not give the exact deletion formula or identification-critical witness. Bounded prior-art search for the exact question, witness and variants did not reveal an earlier solution; the full Li–Liu text was not accessible for examination. Priority favorable, not exhaustive.

I reconstructed the entire argument independently. In C17^5, every independent triple would require three cyclic gaps >=6, impossible on 17 vertices. Pairing i with i+8 after removing 0 gives eight color classes, so chi=9 and every vertex-deletion chi=8. In any K10 model s singleton branches satisfy s>=3 by the vertex budget. They form a clique, and normalization relative to a singleton gives representatives in [-5,5]; their extreme difference is at most 10, hence at most 5 by clique adjacency (wrap gap needs >=12). The intersection of the two extremal closed neighborhoods is [a-5,5], with a the arc span. Size-two branches meeting this interval charge distinct nonsingletons in it; those outside have one endpoint in each exclusive neighborhood, connected only across the wrap. Their left endpoint y gives a missing position y+6 in the singleton arc, outside S because neither branch endpoint sees it. Thus p<=12-2s. A model requires at least 30-2s-p>=18 vertices, contradiction. No implicit spanning assumption. The base model and three canonical quotient models from A5 are connected and pairwise touching; quotient rotations and reflection cover every nonedge. The merged vertex is universal by alpha=2. Removing its branch gives an upper bound of 10. All conclusions follow.

Independent finite verification: enumerate every possible singleton clique of a K10 model and calculate the exact maximum matching of compatible connected pairs on its complement, without using the arc-charge bound. At s=3,4,5,6 the counts of singleton cliques are 170,170,85,17 and maximum possible matching numbers are 6,4,2,0; s>=7 is impossible. The required pair counts are 13-2s = 7,5,3,1. Thus all 442 cases are excluded. The attached Python script checks this exactly and independently verifies an alternative construction for all deletions/quotients via the theorem below.

Statement fidelity: I inspected the actual three Lean sources at blobs 021e86756b779d463ae7069737e1512e87e85407 (Critical17), 320c5c643a236a58ea856ceb88a7a2a6dcdfc34e (Upper17), 4c705101d02348a8dbc2d6561a6e0c79eec266fc (Exact17). Fin 17, irreflexive symmetric cyclic adjacency, reverse spanning-tree ordering of each nonempty branch, flatten.Nodup, and pairwise touching exactly model graph minors: the ordering implies connectedness by induction and any connected set has a reverse tree ordering. ExactChromatic includes existence plus the universal lower bound over all finite palette sizes; ExactHadwiger includes existence plus the universal upper bound over all branch lists on the allowed vertices. qAdj merges u,v by the union of their neighborhoods and restricts the allowed set to all vertices except v. Both universal quantifiers in Critical17.solution have the intended scope. The theorem is faithful to the source, not a surrogate. The original author's local kernel replay passed; this review has independently inspected the source and mathematically reconstructed the proof, not yet independently replayed those three exact modules.

**ACCEPT the exact original candidate for mathematical correctness, source statement and bounded novelty.** Another distinct nonauthor ACCEPT and the repository promotion procedure are still required.

## New theorem: exact deletion Hadwiger numbers and infinitely many examples

For every integer r>=5, set n=3r+2, and let G be the r-th power of the n-cycle, with labels in Z/nZ and edges between distinct vertices at cyclic distance at most r. For every set D of d<=2 deleted vertices,

    h(G-D) = floor((5r+4-d)/3).                     (1)

Furthermore G is both vertex-critical for chromatic number and identification-critical for Hadwiger number if and only if r=5 mod 6. Thus there are such graphs at every order 18k+17, k>=0, with chromatic number 9k+9 and Hadwiger number 10k+9. This extends the exact A5 witness (k=0); it is not a second count of MO 289501.

### Upper bound

Suppose a clique minor with t branches violates (1); let s,p be its numbers of singleton and two-vertex branches. The vertex budget n-d >= 2t-s implies s>=2 for r>=5. In particular S, the singleton clique, is nonempty. Choose a singleton origin and write all its members in [-r,r]; the difference of the extrema is <=2r. Since they are adjacent, that difference is <=r (the alternative >=n-r=2r+2 is impossible). Translate the extrema to 0,a, 1<=a<=r, so S lies in [0,a].

In the integer representation [-r,a+r] (span <=3r < n), the two closed neighborhoods intersect in C=[a-r,r]. Every connected pair branch meeting C uses one of the 2r+1-a-s vertices in C outside S. The other pair branches must have respective vertices y in [-r,a-r-1] and x in [r+1,a+r] to touch both extrema. Their gap is >=r+2, so connectivity implies x-y>=2r+2. Charge this branch to g=y+r+1. Then 1<=g<=a-1, g-y=r+1, and r+1<=x-g<2r+2. Hence g sees neither endpoint and cannot belong to S. Distinct branches give distinct g; there are at most a+1-s such positions. They may include deleted vertices, which only relaxes the upper bound. Consequently p+2s<=2r+2. The vertex budget now gives n-d >= 3t-2s-p >= 3t-2r-2, proving (1)'s upper bound.

### Lower bound, uniform over every deletion pattern

Choose an arc of r+1 consecutive surviving vertices: if d=2 there are two cyclic gaps of surviving lengths summing to 3r, one at least ceil(3r/2)>=r+1; if d<=1 it is immediate. Rotate the chosen arc to S={0,...,r} and make these r+1 singleton branches. In the complementary arc write each position as r+x with 1<=x<=2r+1, and enumerate its surviving positions as f(0)<...<f(L-1), L=2r+1-d. Then i+1<=f(i)<=i+1+d and f(j)-f(i)>=j-i for i<=j.

Write L=3q+e, 0<=e<=2, put m=q+floor(e/2), z=L-q. For every i=0,...,q-1 use the triple of vertices
    r+f(i), r+f(m+i), r+f(z+i).
The index bands [0,q-1], [m,m+q-1], [z,z+q-1] are disjoint and lie in [0,L-1]. For r>=5, d<=2, direct arithmetic gives
    q>=1, m+d<=r, z-m+d<=r, z>=r+1, q+d<=r.
For the three positions x,y,w in a triple this implies 1<=x<=r, x<y<w, y-x<=r, w-y<=r, w-x>=r+1, w<=2r+1. Thus the triple is connected by its two successive edges. A singleton s in [0,r] touches the first vertex when s>=x. Otherwise s<=x-1<=w-r-2, so the gap from s to r+w is at least 2r+2 and the wrap edge touches it. All first vertices are in [r+1,2r], hence pairwise adjacent, and distinct triples are disjoint. The singleton arc itself is a clique. This is a genuine clique-minor model of order r+1+q=floor((5r+4-d)/3), establishing (1).

### Criticality classification

An independent triple would require 3(r+1)>n, so alpha=2. Pairing antipodal vertices gives chi(G)=ceil(n/2). For odd n, deleting 0 permits the pairing i with i+(n-1)/2 for 1<=i<=(n-1)/2; rotate for other deletions. The color count becomes (n-1)/2 by alpha=2. For even n, a one-deletion graph still needs at least ceil((n-1)/2)=n/2 colors. Therefore vertex-criticality holds exactly for r odd.

For a nonedge uv, identifying u,v creates a universal vertex, since otherwise there would be an independent triple. The remaining graph is G-{u,v}. Joining a universal vertex raises h by exactly one: add its singleton branch for the lower bound and remove its branch for the upper bound. Formula (1) gives h(G/uv)=1+floor((5r+2)/3), independent of the chosen nonedge. This strictly exceeds h(G) exactly when r=2 mod 3. Combining gives r=5 mod 6. Substituting r=6k+5 gives the claimed order and values. All graphs are noncomplete because r<n/2.

### Verification scope

FamilyCritical42.lean was compiled locally on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): all 12 axiom reports passed, only propext, Classical.choice, Quot.sound. It establishes the universal triple-index and survivor-displacement geometry, literal cyclic adjacency for the connected triples and singleton touching, distinctness of the three index bands, gap charging arithmetic, upper vertex budget, deletion count and both congruences. It does NOT assert the full graph-level arbitrary-r minor theorem in Lean; the arc normalization, survivor enumeration and injection/model assembly are proved above in ordinary mathematics. The full fixed C17^5 theorem is formalized separately in A5's three modules. The independent Python checker passed all 442 singleton cliques and 2538 explicit deletion-pattern models up to rotation for 5<=r<=40. The infinite-family theorem is a new complete author-level companion; independent review and its separate priority assessment are pending.

Related source questions MO 290435 (weaker identification criticality), MO 328373 (collapsing independent sets; alpha=2 here) and MO 321749 (distance-two identifications) also admit this witness. They overlap materially with MO 289501 and are not claimed as separate counted solutions here. MO 351610 asks the distinct bipartite variant, not addressed by these nonbipartite graphs.
