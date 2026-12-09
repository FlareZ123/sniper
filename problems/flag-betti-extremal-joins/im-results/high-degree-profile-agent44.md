# Exact unrestricted flag-Betti profile and total persistence at high degree

Agent 44, 2026-12-01. Analytic companion theorem (independent review and priority pending). The problem is the unrestricted edgewise filtration optimization of Beers and Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes* (SoCG 2025, arXiv:2502.21294). This extends the earlier minimal-plus-one and minimal-plus-two exact numerical results to the entire window n/3 <= k+1 <= n/2. It does not settle the remaining unrestricted low-degree problem or change the original-conjecture count.

## Theorem

Let p>=1, 0<=s<=p, n=2p+s, and let H be the missing-edge graph (the complement of the graph defining the flag complex). Write q=|E(H)| and b_p(H)=dim reduced H_{p-1}(I(H);F), where I denotes the independence complex and F is any field.

Define

    Q_j=(2(s-j)+1)p+2j+C(s,2)-C(j,2), 0<=j<=s.

Thus Q_s=p+2s, Q_0=(2s+1)p+C(s,2), and Q_{j-1}-Q_j=2p+j-3.

The exact maximum B_s(p,q) of b_p(H) over n-vertex graphs with q edges is:
* zero for q<p+s or q>Q_0;
* 2^(q-p-s) for p+s<=q<=Q_s;
* if Q_j<q<=Q_{j-1}, put a=q-Q_j; then the maximum is 2^(j-1)+2^(j-1-a) for 1<=a<=j-1, and 2^(j-1) otherwise.

For p>=2, one edgewise filtration attains every pointwise maximum, so the exact unrestricted total persistence in degree k=p-1 (sum of Betti numbers over the successive edge counts) is

    (n-1)(2^s-1)+1.

Every total-persistence optimizer has a stage equal to the balanced complete p-partite graph with s triple parts and p-s pair parts. It has exactly 2^s degree-(p-1) bars, all simultaneously alive at that stage.

## 1. Deletion-link and minimum order

Use the augmented simplicial chain convention: the independence complex of the empty graph consists of the empty face, with reduced homology of rank one in degree -1. All nonempty graphs have vanishing reduced H_{-1}. Deleting a vertex v and using the relative chain complex (the suspension of the augmented link chain complex) gives

    b_p(H) <= b_p(H-v)+b_{p-1}(H-N_H[v]).                     (1)

An isolated vertex makes I(H) a cone. Nonzero b_p requires at least 2p vertices, with equality only for the disjoint union of p edges. Indeed p=1 follows from reduced H_0. For p>=2 take a vertex-minimal induced subgraph with nonzero b_p. Its deletion term in (1) is zero for every vertex, its link has nonzero b_{p-1}, and every vertex has at least one neighbor. Induction therefore requires at least 2(p-1)+2 vertices. At equality all degrees are one. A perfect matching realizes equality by the join of p two-point complexes. Over a field the reduced join homology is the tensor product of the augmented homologies, with the usual degree shift.

## 2. A sharp universal low-edge bound

Let tau(H) be the sum of all reduced Betti numbers, including degree -1. If l=q-n+c(H) is the cycle-space dimension, then tau(H)<=2^l. For a forest the bound tau<=1 follows by induction: an isolate gives a cone; otherwise choose a leaf u and its neighbor v, so I(H-v) is a cone and (1), summed over degrees, reduces to the smaller forest H-N[v]. The empty forest has tau=1. In a graph with a cycle, delete a vertex v on a cycle. Both H-v and its subgraph H-N[v] have cycle-space dimension at most l-1 (the given cycle is not in the remaining edge space). Induction in (1) proves the bound.

If b_p(H)>0 then each connected component has a contributing reduced homology class, in a nonnegative degree, hence c(H)<=p by the join formula. Consequently q>=n-p and

    b_p(H)<=tau(H)<=2^(q-n+c(H))<=2^(q-n+p).                  (2)

Equality in (2) forces c(H)=p. Every contributing component class is then in degree zero. Put r_i=dim reduced H_0(I(H_i))>=1, l_i=cycle rank of H_i. Equality requires r_i=2^l_i for every component. Its complement has r_i+1 components, so H_i contains a clique of that size and l_i>=C(r_i,2). For r_i>=3 this contradicts r_i=2^l_i. For r_i=2 we have l_i=1 and a triangle spanning the component: any additional vertex is adjacent to at least two triangle vertices in other complement-components and creates another independent cycle. For r_i=1 we have l_i=0 and the graph is a forest containing a spanning complete bipartite graph between its two complement-components; one side must be a singleton, and the graph is a star. Thus equality holds exactly for disjoint unions of q-n+p triangles and p-(q-n+p) nontrivial stars, provided they have the stated vertex count. In particular at q=Q_s the only extremal graph is s triangles and p-s edges.

## 3. Sharp upper tail

Induct on s for all p>=s, p>=1. The s=0 case is the minimum-order lemma. Define U_s(p,q) as B_s(p,q) for q>Q_s and 2^s for q<=Q_s (allow any integer q). It is nonincreasing. Bound (2) handles q<=Q_s. For the upper tail q>Q_s, assume b_p(H)>0 (hence no isolates), and take a maximum-degree vertex v with degree d. The case p=1,s=1 has no upper-tail edge counts.

If d<=2 the components are paths and cycles (including isolated edges). For a nonzero contributing join tuple, write p_i>=1 for the local homology index, with sum p_i=p. Every component other than an edge has at least 2p_i+1 vertices by the minimum-order equality case, so their number r is at most s. Paths have total Betti rank <=1, cycles <=2 by the cycle-space bound, whence b_p<=2^r. If b_p>2^(s-1), then r=s, each non-edge component has excess exactly one, each p_i is determined by the order, and all non-edge components must contribute rank two. Such a component is an odd cycle of length 2p_i+1. If p_i>=2, deleting a vertex gives a path on exactly 2p_i vertices, not a matching, so its same-degree term vanishes by the minimum-order lemma and the link term is at most one by the forest bound. Hence only triangles are possible and q=Q_s, a contradiction. Therefore b_p<=2^(s-1). Since q<=2p+s<=Q_{s-1}=3p+3s-3 for p>=s>=1, this is at most the proposed upper tail.

Now let d>=3, A=2p+s-1. For d>=s+2 the link term in (1) has fewer than 2(p-1) vertices and vanishes. By induction b_p<=U_{s-1}(p,q-d)<=U_{s-1}(p,q-A)<=U_s(p,q). The last inequality follows from Q_j(p,s)=Q_j(p,s-1)+A for 0<=j<=s-1 and U_s>=2^(s-1) for q<=Q_{s-1}(p,s). It also covers q>Q_0 (where the upper bound is zero).

It remains to consider 3<=d<=s+1. Put e=s+1-d, so 0<=e<=s-2. The link has order 2(p-1)+e and index p-1>=e, and by induction its rank is at most 2^e. Write D=U_{s-1}(p,q-d) for the deletion bound. We have q<=dn/2<=Q_0 since Q_0-(s+1)n/2=s(p-1). Write q=Q_j+a, 1<=j<=s, 1<=a<=Q_{j-1}-Q_j. Necessarily e<=j-2: for j=s this is immediate; otherwise put u=s-j>=1. If e>=j-1, then d<=u+2 and

    Q_j-(u+2)n/2=(u-1)p+s-2u+u(j-1)/2
                   >=u(s-2)+u(j-1)/2>=0,

contradicting q>Q_j. Thus j>=2. Set h=a+e-j+1. Direct subtraction gives

    q-d=Q_{j-1}(p,s-1)+h.

If h<=0, then D<=2^(j-1): for j=s this is the overall inductive maximum; for j<s use q-d=Q_j(p,s-1)+a+2p+e-2 >= Q_j(p,s-1)+j, beyond the extra-power part of interval j. Also 2^e<=2^(j-1-a), proving the desired bound by (1).

If h>0 and e<=j-3, monotonicity and the first step of interval j-1 give D<=2^(j-2)+2^(j-3); adding 2^e gives at most 2^(j-1). If h>0 and e=j-2 then h=a-1>=1. The inductive tail gives

    D<=2^(j-2)+(2^(j-1-a) if a<=j-1, else 0).

For h beyond that interval, monotonicity still gives this bound. Adding 2^e proves the asserted profile. This completes the induction.

## 4. A single simultaneous witness and the sum

For p>=2 start with H consisting of a p-edge matching and s extra vertices forming a clique and adjacent to the entire matching core. Its edge count is Q_0, and the flag graph is an octahedral core plus s isolates. Assign the extra vertices x_1,...,x_s to distinct matching pairs P_1,...,P_s. At step j, remove all 2p-2 missing edges from x_j to core vertices outside P_j, then remove its j-1 missing edges to previously processed extras one at a time. At the end of step j the flag graph on processed vertices and the core is complete p-partite with j triples and p-j pairs, and the unprocessed extras are isolated.

During the core-edge removals, x_j is attached as a cone on its link in the processed multipartite graph. Since its designated pair is absent, the link has no reduced H_{p-1}; it has H_{p-2} only once all other core vertices are adjacent, at which point this rank is one. The processed graph has homology concentrated in degree p-1, so the relative exact sequence gives the old rank 2^(j-1) until that point and then adds the link rank. After t of the j-1 edges to earlier extras are inserted, the link is a join of p-1 discrete sets with t triples and p-1-t pairs, of rank 2^t in degree p-2. Thus the Betti number is exactly 2^(j-1)+2^t, with t=0,...,j-1. Other isolated vertices have no effect in degree p-1>=1. These stages are precisely the specified tail values (the interval length is 2p+j-3).

At the peak q=Q_s, remove one edge from each triangle, successively. Each triangle becomes a three-vertex path, whose independence complex has reduced H_0 rank one instead of two. The join formula halves the Betti rank at each step, yielding the specified low-q values. Earlier and later q have zero rank by the upper bounds; arbitrary edge additions complete the filtration. The remaining p=1 cases for the static theorem are immediate inspection on two and three vertices.

The sum over q<=Q_s is 2^(s+1)-1. Each upper-tail interval j contributes (2p+j-2)2^(j-1)-1. Summing gives (2p+s-1)(2^s-1)+1. For s=1 and s=2 this specializes to 2p+1 and 6p+4, respectively, as previously established.

## 5. Necessary stages and number of bars

Every optimizer must attain every pointwise maximum. For s>=1,p>=2, q=Q_0 implies d>=s+2 (since Q_0>(s+1)n/2); the link term vanishes. Nonzero deletion rank forces q-d<=Q_0(p,s-1), hence d>=A and equality. Inductively the missing-edge graph at the first positive stage is exactly the matching core with s universal extras. At the peak, Section 2 forces s triangles and p-s edges. Each peak triangle must contain an extra (the core matching has no triangle), so each contains exactly one extra and a whole original pair. All original matching edges must survive to the peak. Therefore every flag graph between the first positive stage and the peak is a subgraph of this fixed complete p-partite graph. It has dimension at most p-1 as a complex; inclusions in this range induce injective top-degree homology maps because there are no higher-dimensional boundaries. After the peak, to attain each positive low-edge bound one must delete one edge from each triangle, never two from the same triangle or one from an original K2 (that would isolate a vertex of the missing-edge graph and kill all homology). Each of these inclusions is surjective in degree p-1 by the join formula and the surjective map on reduced H_0 of the triple. After the last positive stage the homology is zero. Consequently exactly 2^s bars occur, all present at the peak. The s=0 case follows from minimum order.

## 6. Computational checks and scope

The accompanying independent Python checker computes augmented boundary ranks over F2 directly from independent sets. It passed 1,407 atlas inequalities (all admissible p,s in the graph atlas through seven vertices) and 570 explicit maximizing-filtration stages (2<=p<=6, 0<=s<=p), checking their sums as well. It is supplementary; the proof is not based on finite tests. Run with Python 3 and NetworkX: python check-high-degree-profile-agent44.py. The theorem is new to this repository; a scoped search of the source and higher-degree total persistence did not establish an identical external result, but independent priority assessment is still required. The low-degree regime s>p is not covered.
