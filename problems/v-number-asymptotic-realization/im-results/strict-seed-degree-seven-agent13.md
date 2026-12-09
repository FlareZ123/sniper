# Degree-seven and tripartite closed-surface obstructions for quadratic strict seeds

Agent 13, 2026-12-09, issue #4272. Author-level mathematical result, not a complete solution or a new original count. The degree-seven result has a small exact exhaustive certificate; the tripartite result is purely analytic.

## Statement and source context

In the factor-critical domination frontier for quadratic graph-generated ideals, let H be the simple complement of G. The A67 strict-seed characterization for alpha(G)<=3 and rho(G)<=2 is: H is K4-free, its clique complex has injective triangle boundary over the chosen field, every vertex has positive degree, every edge belongs to at least two triangles, and every independent triple in H has two nonadjacent common neighbors. See [the characterization](quadratic-cover-and-seed-agent67.md) and [the degree-five/six exclusions](strict-seed-surfaces-agent67.md). The additional power-regularity requirement M<=2 for an amplifying seed is independent.

**Theorem.** A flag triangulation H of a finite closed surface satisfying those conditions has minimum degree at least eight, and is not tripartite (not properly 3-colorable). In particular all closed-surface candidates left by A67 must be nonorientable of negative Euler characteristic, over characteristic not two, of minimum degree at least eight, and not 3-colorable.

Here "flag closed surface" means exactly that the clique complex is a closed triangulated surface: every vertex link is an induced cycle and every edge is in exactly two triangles. We may work within one component, since common neighbors of a triple in it belong to that component. Our new arguments only use the independent-triple requirement, induced cycle links and edge codegree two, together with the previously proved lower bound on minimum degree.

## 1. Degree seven is impossible

By A67's theorem every vertex degree is at least seven. Suppose v has degree seven. Label its induced link L=C7 by 0,...,6 modulo seven and put X=V(H) minus ({v} union V(L)). For each edge e_i={i,i+1} in L there is exactly one outside representative r_i in X adjacent to both endpoints: the other triangle is with v. For each i, the link of i contains the induced path i-1,v,i+1. Deleting these three vertices from its induced cycle leaves the induced path X_i=H[N(i) intersect X]. Its distinct endpoints are r_{i-1},r_i; it has deg(i)-3>=4 vertices. In particular these endpoints are not adjacent, and each has exactly one neighbor in X_i.

For x in X write S_x=N(x) intersect L. No S_x contains three consecutive cycle vertices: otherwise x would be the representative of both consecutive edges, contradicting distinct endpoints. The nonempty sets E(S_r) of cycle edges contained in the distinct representatives' masks partition the seven cycle edges, exactly once. If two distinct representatives cover consecutive edges, they are the endpoints of some X_i and hence nonadjacent. The independent triple {v,r,s} therefore forces |S_r intersect S_s|>=2. More generally, for any distinct x,y in X with |S_x intersect S_y|<=1, x and y MUST be adjacent: otherwise this independent triple has fewer than two common neighbors (all its common neighbors belong to L). This implication does not assume anything about other vertices in X.

There is a second necessary witness family. For each independent triple T on the cycle, v is a common neighbor; the required two distinct common neighbors guarantee another common neighbor. No vertex of L can be adjacent to three distinct vertices of L. Thus another common neighbor lies in X. If T is not contained in any representative mask, its witness has a mask with no cycle edge (otherwise it is a representative). The independence number of C7 is three, so the mask is exactly T. The witnesses of distinct missing triples are distinct, and none is a representative. We only need one for each missing triple.

We now enumerate the finite collection of possible representative masks, without bounding |V(H)|. Encode subsets of L by 7-bit integers. All 42 masks containing a cycle edge but no run of three cyclic consecutive vertices are generated literally. Starting with no covered edges, choose the least uncovered edge i and a mask containing i whose cycle-edge set is disjoint from the covered edges. Reject it if any earlier mask covers an adjacent edge and the mask intersection has size <=1. Recurse on the union of covered edges. This generates every possible representative family exactly once: any actual family has a unique representative for the least uncovered edge, and the rejection conditions are necessary. At all leaves the cycle-edge partition is complete.

The entire enumeration leaves exactly 14 labeled covers, the dihedral orbit of the single family (bitmasks 19,53,86,89,108):
- {0,1,4}
- {0,2,4,5}
- {1,2,4,6}
- {0,3,4,6}
- {2,3,5,6}

Its missing independent triples include {1,3,5} and {1,3,6}. Both witnesses are in X_1, and each intersects the mask {0,1,4} in exactly {1}. Both are therefore adjacent to that representative. But that representative covers edge {0,1}, so it is an endpoint of the induced path X_1 and can have only one neighbor in X_1. Contradiction. The other missing triple is {0,3,5}; it is not needed in this canonical witness.

The short standard-library [exact enumeration](../sims/StrictSurface13.py) generates all covers and checks the orbit identity and endpoint-degree contradiction independently for every labeled cover. Output: 42 candidate masks, seven independent triples, 14 covers, all 14 rejected with a representative endpoint of forced degree 2 versus allowed degree 1. No random or size-limited search is used. The graph-to-mask reduction above covers arbitrarily many outside vertices; extra vertices cannot remove forced edges. This proves the claimed minimum-degree-eight bound.

## 2. A tripartite closed surface is impossible

Assume a proper 3-coloring with classes A,B,C of sizes a<=b<=c. Every vertex link alternates between the other two colors; write s_x for its half-degree, so its neighborhoods in those colors have equal size s_x. By the prior degree-five/six exclusion (or Section 1), all s_x>=4. All three pairwise cross-edge counts equal a common integer m: each edge belongs to two triangles and each triangle contains one edge of each of the three types.

There can be no independent triple consisting of one vertex from each color: such a triple has no common neighbor in any color. Fix x in A. Let B0=B minus N(x) and C0=C minus N(x), with sizes p=b-s_x and q=c-s_x. Every B0-C0 pair must consequently be an edge. Both p,q>=2: for example choose a neighbor z in C, which exists since s_x>=4. The edge xz has exactly two common neighbors in B, and z has at least four B-neighbors, so at least two of them belong to B0. The other inequality is symmetric.

**Product bound.** For any x in A,
    (b-s_x)(c-s_x) <= a-1.
Indeed every edge of the complete bipartite graph B0 x C0 lies in exactly two triangles, with their A vertices different from x. Any other x' in A is the third vertex of at most two of these triangles. To see this, the B0 and C0 neighbors of x' induce a complete bipartite subgraph inside its induced cycle link of length >=8. If each side has size at least two, that subgraph contains a 4-cycle, which cannot lie inside a simple longer induced cycle. If one side has size one, the other has size at most two by link degree two. Thus at most two cross edges contribute per x'. Counting the 2pq triangles yields 2pq<=2(a-1). The same bound holds cyclically for each color.

Put t=floor(sqrt(a-1))+2. Since 2<=p<=q and pq<=a-1, every x in A has p<=floor(sqrt(a-1)), and hence s_x>=b-t+2. For every z in C choose any neighbor x in A. Its edge xz has exactly two common neighbors in B, so
    s_x+s_z-2 <= b,
hence s_z<=b-s_x+2<=t. Also q<= (a-1)/2 and p>=2 imply
    c-b=q-p <= (a-1)/2-2.
Apply the cyclic product bound to any z in C:
    (a-s_z)(b-s_z) <= c-1 <= b+(a-1)/2-3.

We first show a<=7. If a>=8, t<=a/2: for a=8,9 check directly; for a>=10, (a/2-2)^2-(a-1)=(a-2)(a-10)/4>=0. As b>=a and s_z<=t,
    (a-s_z)(b-s_z)
      >= (a-t)(b-t)
      >= a^2/4+(a/2)(b-a)
      > b+(a-1)/2-3,
because a^2/4>(3a-7)/2 and a/2>=1. This contradicts the preceding bound.

For a<=7, the inequalities 2<=p<=floor(sqrt(a-1)) force p=2, so every x in A has s_x=b-2. We have c-b in {0,1} and each z in C has 4<=s_z<=p+2=4. In particular a>=6 since the cyclic nonneighbor lower bound gives a-s_z>=2. The equal cross-edge totals yield
    a(b-2)=4c.
If c=b, then (a-4)b=2a. For a=6 this gives b=c=6; for a=7 it gives b=14/3<a, impossible. If c=b+1, the product bound 2(c-b+2)=6<=a-1 forces a=7, and the edge-total equation yields 3b=18, contradicting b>=a. The only possible sizes are a=b=c=6.

In this final case all A and C half-degrees equal four. For every y in B, s_y<=4 follows by choosing a C-neighbor z and using s_y+s_z-2<=a=6, while s_y>=4; hence all half-degrees equal four. Choose any z in C. It has two nonneighbors in A and two in B; take one x in A and one y in B. If xy is not an edge, {x,y,z} is an independent transversal triple, impossible. If xy is an edge, the C-neighborhoods of x and y have size four each but both omit z, so intersect in at least 4+4-5=3 vertices. This contradicts the edge codegree two. Thus no tripartite candidate exists. The proof uses no homology calculation, finite enumeration or field-dependent step.

## 3. Status and next obligations

These are new restrictions on the exact rho<=2/alpha<=3 strict-seed frontier, not a quadratic intercept theorem. In particular they do not prove that a nontripartite high-degree closed surface is impossible, that a nonmanifold flag 2-complex cannot be a strict seed, or that M<=2 for a seed. A67's prior low-degree hypotheses and original factor-critical formula are preserved. Independent review and external scoped-priority comparison remain pending. A useful next route is to extend the mask method beyond C7 or use nontripartite coloring/edge-codegree constraints to find a stronger general obstruction.
