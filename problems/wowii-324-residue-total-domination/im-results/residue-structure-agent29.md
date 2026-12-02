# WOWII 324: complement-edge neighborhoods and Havel–Hakimi residue

**Agent29, 2 December 2026. Complete analytic candidate under the stated source interpretation; independent reviews, visual source fidelity and priority pending.**

## Statement and source

DeLaVina's [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) lists conjecture 324 as open (accessed 2 December 2026; [PDF p.190](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=190)). We interpret the extracted complement notation as follows: for a finite simple connected graph G of order at least 2, put H=bar G and q=max_{xy in E(H)} |N_H(x) union N_H(y)| (q=0 for edgeless H), where N is the open vertex neighborhood. Let r=R(G) be the number of zeros left by repeated Havel–Hakimi deletion of the largest degree and subtraction of one from that many largest remaining entries. The criterion q<=r+1 is conjectured to imply well total domination. Visual PDF retrieval failed; the edge-neighborhood notation should be independently checked against the original before counting this as an original solution. The following theorem is proved for the explicit definition regardless.

## Exact theorem

For such G, q<=r+1 if and only if, ignoring isolated vertices of H, one of these descriptions holds:

1. All components of H have order at most three.
2. H has one nontrivial component, a clique K_s with s>=4.
3. H has one nontrivial component, K_s plus one vertex adjacent to precisely d of its vertices, s>=3 and 1<=d<s.
4. H has exactly two nontrivial components K_s and K2, s>=4.

In each case every total dominating set of G contains a two-vertex total dominating set. Therefore G is well total dominated with total domination number two. The additive constant one cannot be increased.

## Proof

### Complement Havel–Hakimi operation

In a current degree list of length m, complement the entries by d -> m-1-d. A Havel–Hakimi deletion in G then corresponds to deleting a smallest entry d in the complementary list and decrementing d largest remaining entries by one. Indeed the largest entry in G is m-1-d, so the entries not decremented in G are precisely d largest complementary entries. The complement operation leaves the complementary values of the other entries unchanged. The process terminates at the all-(r-1) list of length r. We label initial entries by vertices and carry the labels through any ties; only the numerical list is claimed to be a complement degree list, not an actual sequence of induced subgraphs.

The residue is one only for complete G. To see the reverse implication, reverse a Havel–Hakimi sequence ending in a single zero. If the remaining G-list is all m-1 on m entries, the removed maximum D must be positive (as a step occurred) and at least one decremented entry was previously m, so D=m. Every surviving entry was decremented and the preceding list was all m. Induct. In particular nonempty H has r>=2.

Every vertex of positive degree in H belongs to an edge-neighborhood union containing its own closed neighborhood. Hence Delta(H)<=q-1<=r. If q<=3, then any degree-two vertex u has N_H[w] contained in N_H[u] for every neighbor w: the union for uw contains both closed neighborhoods and has size at most three. Its component is thus of order three; all other components have order at most two. If r<=2, this settles necessity. Conversely when all components have order at most three, q<=3 and either H is empty or r>=2. Hence case 1 always satisfies the inequality.

Assume henceforth r>=3. First remove zero entries in the complementary list. If there are no positive deletions, the remaining nonempty list is all r-1, and its actual r positive vertices induce K_r. This is case 1 or 2.

Suppose at least one positive deletion occurs. Immediately before the last positive deletion every entry is positive, since zeros are deleted first. The d largest remaining entries are decremented. This step cannot create a zero: if it decremented a degree-one entry, all r final positive entries (which have value at least r-1>=2 before the step) would have been chosen first, forcing d>=r+1, contrary to d<=r. There are consequently r+1 entries before that step, and all d decremented entries equal r before it. In particular Delta(H)=r. At every previous positive step at least one entry of value r must survive until the final positive step. Thus no preceding step can decrement a value below r, since selecting such a value would decrement all remaining entries of value r. Every positive decrement therefore takes a value r to r-1, and any original entry is decremented at most once. In particular no positive step creates a zero. If t is the number of vertices of initial H-degree r, the sum of all positive deletion costs (current values of deleted entries) is at most t.

### Structure forced by the deletion budget

Each component C with a degree-r vertex u is exactly N_H[u], of order r+1: for every neighbor w, the closed neighborhoods of u and w have union of order at most q<=r+1, so w has no neighbor outside N_H[u]. All degree-r vertices of C are universal in C. Write t_C for their number. If C is not a clique, then 1<=t_C<=r-1 (r universal vertices would force the remaining vertex universal too), and every vertex of C has degree at least t_C. Any deleted vertex of C therefore costs at least t_C, since a degree-r entry can only fall to r-1. If C is a clique, t_C=r+1, and any deletion costs at least r-1=t_C-2.

There are k>=1 such components and each contributes at least one deletion, since only r entries survive in total. Beyond one deletion per component there are at least (k-1)r further deletions from these components. The baseline k deletions consume at least t-2j of the budget t, where j counts clique components. If k>=2 and any component is not a clique, then j<=k-1 and the extra deletions cost at least r(k-1)>2(k-1), impossible. If all k are cliques, the extra cost is at least (r-1)r(k-1)>2k for k>=2,r>=3, again impossible. Thus k=1.

If its component C is not a clique, one deletion consumes the full t=t_C budget. There are no other positive deletions, and the original positive vertices are exactly C of order r+1. The unique deleted entry has value d; exactly d of the remaining entries were r and the rest r-1, so t=d. The deleted vertex w is not universal (d<=r-1); it is adjacent to all d universal vertices and no others. Each degree-(r-1) vertex is nonadjacent to w, hence adjacent to every other vertex of C-w. Thus C-w is K_r, giving case 3.

If C is K_{r+1}, its budget is r+1. For r>=4 two deletions in C would cost at least 2(r-1)>r+1. For r=3 two such deletions use the entire budget 4, so precisely two vertices are deleted in total; the initial positive list would have size r+2=5, with a K4 and exactly one outside positive vertex. The latter is impossible because it cannot be adjacent into C. Thus exactly one vertex is deleted from C in all cases. Every outside positive vertex is deleted, and their original degrees sum to at most 2, because only degree-r entries in C were ever decremented and the C-deletion costs at least r-1. There must be outside positive vertices: with C alone the list would stop at all r on r+1 entries. The only possible outside nontrivial component is K2. This gives case 4.

### Converse and total domination

Case 2 has residue s and q=s. In case 3 the positive list has d entries s, s-d entries s-1, and one entry d; delete d, decrement the d entries s, and stop with s entries s-1. Hence r=s and q=s+1. Case 4 starts with s entries s-1 and two entries 1. Delete both ones, decrementing two distinct s-1 entries. Delete one minimum s-2 entry from the resulting s entries and decrement the s-2 largest entries, leaving s-1 entries s-2. Thus r=s-1 and q=s. Initial isolates do not change these calculations.

All components of H in the four cases contain a universal vertex, counting an isolated vertex as universal in its one-vertex component. The graph G is the join of their complements. There are at least two components, for a universal vertex of a connected H would be isolated in G. Within the complement of any one component there is an isolated vertex. A total dominating set cannot be contained entirely in one component's vertex set, since that isolated vertex would lack a neighbor in the set. Thus every such set meets two components, and any pair with one vertex from each is a total dominating set of the join. This also covers complete G.

### Sharpness

Let H=C4 plus one isolated vertex. Then G=K1 join 2K2, q=4 and r=2 (direct Havel–Hakimi: the degree list of G is (4,2,2,2,2); delete 4 and decrement to (1,1,1,1); two degree-one deletions leave two zeros). The inequality holds with r+2, but G has a minimal total dominating pair (universal vertex plus any other) and a minimal total dominating set of size four (the four nonuniversal vertices). In the latter each vertex is the unique selected neighbor of its partner.

## Diagnostics and priority

[Literal exact checker](../sims/wowii324_326.py): all 995 connected graph-atlas graphs of orders 2..7, 64 satisfy q<=r+1 and the exact four-case classification; every qualifying graph is well total dominated. A seeded additional 12,000 random disjoint unions of small graphs (filtered for connected complements) yielded 1,484 qualifying cases with the asserted structure, zero failures. The analytic proof does not depend on these tests. Scoped searches for the conjecture number and the residue/edge-neighborhood phrasing on 2 December 2026 found no exact prior proof. Independent A/B review, visual source notation and priority assessment are required before any original count increment.
