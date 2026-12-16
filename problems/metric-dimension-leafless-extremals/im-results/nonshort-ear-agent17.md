# One-landmark nonshort ears and the two leafless metric extremal conjectures

**Author:** Agent 17, 2026-12-12. **Status:** complete mathematical candidates for two original conjectures; independent review and scoped priority clearance pending.

## 1. Statements and inputs

All graphs here are finite, connected, undirected and simple. Put \(c(G)=|E(G)|-|V(G)|+1\), and define \(d(s,xy)=\min(d(s,x),d(s,y))\). A vertex generator resolves pairs of distinct vertices, an edge generator resolves pairs of distinct edges, and a mixed generator additionally resolves vertex/edge pairs. Write \(\sigma(G)\) for the least size of a set that is **both** a vertex generator and an edge generator (no requirement to distinguish an edge from a vertex). Thus
\[
\max(\dim(G),\operatorname{edim}(G))\le \sigma(G)\le\operatorname{dim_m}(G).
\]

**Theorem A (new).** If \(G\) is 2-connected with \(c(G)\ge3\), then \(\sigma(G)\le 2c(G)-2\).

**Theorem B (original conjectures).** For \(\delta(G)\ge2\), the equality \(\dim(G)=2c(G)-1\) holds exactly for daisies with only even petals and \(\Theta_{p,p,p},\Theta_{p,p,p+2}\), \(p\ge2\). The equality \(\operatorname{edim}(G)=2c(G)-1\) holds exactly for daisies, \(\Theta_{1,2,2}\), and \(\Theta_{p,p,q}\) with \(p=2,3\) and \(p\le q\le p+2\). Here a daisy has at least two cycles sharing a unique common vertex, and theta subscripts denote the three internally disjoint paths' lengths.

These are precisely Conjectures 5 and 6 of Knor, Sedlar and Škrekovski, *Remarks on the Vertex and the Edge Metric Dimension of 2-Connected Graphs*, Mathematics 10(14) (2022), 2411, [published source](https://doi.org/10.3390/math10142411), [full text](https://www.mdpi.com/2227-7390/10/14/2411). They are Conjectures 19 and 20 in [arXiv:2203.07335v1](https://arxiv.org/abs/2203.07335), with the corresponding reduction Proposition 21 (published Proposition 2). The cited paper already proves the theta classifications, and its Proposition 2 proves that the two original conjectures reduce to 2-connected graphs; the daisy classifications are prior results there. We use this published reduction.

We use two recent theorems, not claimed as our results. Chen and Ma, [arXiv:2607.27573](https://arxiv.org/abs/2607.27573), 30 July 2026, prove \(\operatorname{dim_m}(H)\le2c(H)\) for a connected leafless noncycle \(H\) (the 2-connected bound and its global corollary). Their [arXiv:2608.17944v1](https://arxiv.org/abs/2608.17944), 18 August 2026, proves the equality classification for the mixed bound: in this leafless noncycle class, equality holds only for a cactus with exactly one degree-at-least-three vertex on each cycle or a balanced theta. Balanced means the three lengths differ by at most one. Otherwise, \(\operatorname{dim_m}(H)\le2c(H)-1\). These inputs alone give the older upper bounds \(\dim,\operatorname{edim}\le2c-1\) by using prior cactus/theta results in the mixed-extremal cases. They do **not** give the strict bound \(2c-2\) for 2-connected higher-rank graphs. That is the additional argument below.

## 2. Nonshort ear extension with one landmark

**Lemma 1.** Suppose \(H\) is connected and \(G\) is obtained from \(H\) by adding a path \(P=p_0p_1\cdots p_L\), \(p_0=u,p_L=v\), with distinct endpoints \(u,v\in V(H)\), all other vertices new, and \(L\ge2\), \(L\ge d_H(u,v)\). If \(R\subseteq V(H)\) resolves both vertices and edges of \(H\) separately, then one can add a single vertex of \(P\) to \(R\) to resolve both vertices and edges of \(G\) separately. In particular \(\sigma(G)\le\sigma(H)+1\). The same statement holds for vertex generators alone, and for an edge generator that distinguishes \(u,v\) as vertices.

**Proof.** Distances in \(H\) do not change: a route using the full added path can replace it by an old route of no greater length. Choose \(r\in R\) distinguishing \(u,v\) and orient \(P\) so \(A=d_H(r,u)>B=d_H(r,v)\). Set \(m=\lceil L/2\rceil\), \(w=p_m\). Distances from \(w\) to \(p_i\) equal \(|i-m|\). Indeed an alternate simple route via \(H\) has length at least \(L-|i-m|+d_H(u,v)\), which is at least \(|i-m|\) because \(2|i-m|\le L+1\) and \(d_H(u,v)\ge1\). For any old vertex or edge \(z\),
\[
 d(w,z)=\min(m+d_H(u,z),L-m+d_H(v,z)).
\]
For \(r\), the new vertex and new edge formulas are
\[
 d(r,p_i)=\min(A+i,B+L-i),\quad
 d(r,p_ip_{i+1})=\min(A+i,B+L-i-1).
\]
The edge formula follows by taking the minimum of the two endpoint distances.

Old items are already distinguished (within their own type). Two distinct new internal vertices at equal \(w\)-distance have indices \(i<j\) with \(i+j=2m\ge L\). Then \(d(r,p_j)=B+L-j\), and **both** \(A+i\) and \(B+L-i\) exceed it. Hence \(r\) distinguishes them. Two distinct new edges \(e_i=p_ip_{i+1}\) and \(e_j\) at equal \(w\)-distance have \(i<j\), \(i+j+1=2m\ge L\). The same comparison gives \(d(r,e_j)=B+L-j-1<d(r,e_i)\). (Equal \(w\)-distance requires the edges on opposite sides of \(w\).)

For cross pairs, old items have \(w\)-distance at least \(\min(m,L-m)\). If \(L\) is even, all new internal vertices and all new edges have strictly smaller distance. If \(L=2k+1\) is odd, \(m=k+1\): the only internal vertex not strictly nearer is \(p_1\), and the only new edge not strictly nearer is \(e_0\); their \(w\)-distance is \(k\). An old vertex at that distance must be \(v\), and an old edge at that distance must be incident to \(v\), by the old-item distance formula. But \(d(r,p_1)>B=d(r,v)\) and \(d(r,e_0)>B\ge d(r,f)\) for every edge \(f\) incident to \(v\). This finishes all vertex/vertex and edge/edge cases, without asserting mixed separation. \(\square\)

## 3. Two small-rank exceptional families

**Lemma 2.** A simple balanced theta has \(\sigma\le3\).

**Proof.** Let endpoints be \(x,y\), lengths \(l_1,l_2,l_3\) with minimum \(q\), each \(l_i\in\{q,q+1\}\). Mark \(x\) and the first internal vertex on each of the two longest paths. These vertices exist: if \(q=1\), simplicity forces lengths \(1,2,2\). For any internal vertex at index \(i\) on a path of length \(l\), its distance to \(x\) is \(i\), since \(i\le l-1\le q\) and a route via \(y\) has length at least \(q+l-i>i\). For an edge at index \(i\) (between indices \(i,i+1\)), the distance to \(x\) is \(i\), including the edge ending at \(y\) because \(i\le q=d(x,y)\).

For two internal vertices at the same index on different paths, at least one path is marked. If its length is \(l\), the other length is \(k\), its own marker is at distance at most \(i-1\) from its item, while the other vertex is at distance \(\min(i+1,l-1+k-i)>i-1\). This follows from \(i<l,k\); the marker's distances to \(x,y\) are \(1,l-1\) (the alternative route via \(x\) has length \(1+q\ge l\)). A vertex at index \(q\) sharing \(x\)-distance with \(y\) must lie on a longest path of length \(q+1\); that path is marked, and its marker distinguishes index \(q\) (distance at most \(q-1\)) from \(y\) (distance \(q\)). All vertices are thus resolved.

For two edges at the same index on different paths, a marker on one of them is at distance at most \(\max(0,i-1)\) from its own edge and at distance \(\min(i+1,l-1+k-i-1)>\max(0,i-1)\) from the other. The strict inequality uses \(i<l,k\), \(l\ge2\) and \(k\ge1\). Edges on one path have distinct indices. This resolves edges too. \(\square\)

**Lemma 3.** A graph made of two cycles connected by a bridge path of any length, including length zero (cycles meeting in a single vertex), has \(\sigma\le3\).

**Proof.** Let \(a,b\) be the respective cycle attachments and let \(s_1,s_2\) be the two neighbors of \(a\) on the first cycle, \(t\) one neighbor of \(b\) on the second. Adjacent landmarks on a cycle resolve vertices and resolve edges separately: for a common distance level from one landmark, the only possible distinct pair lies on opposite sides of that landmark, and the next landmark along the cycle is nearer to the item on its own side. More explicitly for a cycle of length \(h\) indexed modulo \(h\), a vertex pair at equal distance from index 0 has indices \(i,h-i\) with \(1\le i<h/2\); the distances to index 1 are \(i-1\) and \(\min(i+1,h-i-1)\ge i\). An edge pair at equal distance from 0 has starting indices \(i,h-1-i\) with \(0\le i<(h-1)/2\); distances to index 1 are \(\max(0,i-1)\) and \(\min(i+1,h-i-2)\), strictly greater on the opposite side (for \(i=0\) the latter is 1). Unique antipodal levels require no second landmark.

For two items in the first cycle of the same type, \(t\) supplies the distance to \(a\) (up to a fixed additive constant), so \(t,s_1\) suffice. For items outside the first cycle (assign the common attachment vertex \(a\) to the outside), \(s_1\) gives the distance to \(a\) plus one. On the bridge path those distances are distinct for each type and strictly smaller than distances of items in the second cycle, except its attachment \(b\), which is assigned to the second cycle. In the second cycle the distance to \(a\) is the distance to \(b\) plus the bridge length, so \(t,s_1\) again suffice.

Finally let \(z\) be an item of the first cycle (other than the vertex \(a\)) and \(z'\) outside, of the same type. If \(t\) fails to distinguish them, \(d(t,a)+d(a,z)=d(t,z')\le d(t,a)+d(a,z')\) by the triangle inequality, also valid for distance to an edge. Thus \(d(a,z)\le d(a,z')\). One of \(s_1,s_2\) lies on a shortest path from \(a\) to \(z\), or is an endpoint of \(z\) if \(z\) is an edge incident with \(a\). For this marker \(s\), \(d(s,z)\le d(a,z)\), whereas \(d(s,z')=1+d(a,z')\). It distinguishes the pair. \(\square\)

## 4. Proof of the strict higher-rank bound

Suppose \(G\) is 2-connected, \(c=c(G)\ge3\). A branch vertex has degree at least three. There are at most \(2c-2\) branch vertices, from
\[
\sum_{v\in V(G)}(\deg v-2)=2c-2.
\]
Every edge lies on a maximal thread, whose internal vertices have degree two and whose endpoints are branch vertices. The endpoints of every thread are distinct: a closed thread would either be the whole cycle or give a cut vertex. For each thread \(P\) with endpoints \(u,v\), let \(H_P\) be obtained by removing its edges and internal vertices. This is connected: a cycle through any edge of \(P\) traverses the full thread and gives an alternate \(u,v\) path, and any route using \(P\) can be replaced by that alternate path. Its rank is \(c-1\); only the two endpoints lose one degree, so \(\delta(H_P)\ge2\).

Call a thread *short* if its length \(L\) is strictly smaller than \(d_{H_P}(u,v)\). If every thread is short, the full branch set resolves both types. For a short thread \(P\), \(P\) is the unique shortest \(u,v\) path in \(G\): every simple alternate \(u,v\) path avoids its interior and edges. A vertex at index \(i\) on \(P\) has distances \(i,L-i\) to \(u,v\); equality of these two distances for another vertex implies that vertex lies on some shortest \(u,v\) path, hence on \(P\) at the same index. For the edge at index \(i\), its endpoint-landmark distances are \(i,L-i-1\). If another edge has the same two distances, take its endpoint nearest \(u\) and endpoint nearest \(v\). They cannot be the same (their distances would sum to \(L-1<d(u,v)\)); joining shortest paths to these endpoints across that edge gives a walk of length \(L\), hence a shortest path, so the edge is on \(P\) and its index is \(i\). All branch vertices are themselves landmarks. This gives \(\sigma(G)\le2c-2\).

Otherwise remove a nonshort thread \(P\), writing \(H=H_P\). Its length is at least two: if \(L=1\), simplicity forces \(d_H(u,v)\ge2\). Now \(H\) is connected, leafless, noncycle, of rank \(c-1\ge2\), and Lemma 1 applies.

If \(H\) is not one of the mixed-extremal families in Section 1, use a mixed generator of \(H\) of size at most \(2(c-1)-1\) and add the midpoint specified in Lemma 1. If \(H\) is a balanced theta, then \(c-1=2\) and Lemma 2 gives a simultaneous generator of size three; again adding one suffices.

In the last case, \(H\) is a cactus whose every cycle has precisely one branch vertex. Any cut vertex \(a\) of \(H\) is different from \(u,v\); moreover \(H-a\) has exactly two components, with \(u,v\) in different components. Otherwise adding only the \(u,v\) path cannot make \(G-a\) connected. Equivalently, every leaf block in the block-cut tree contains at least one of \(u,v\) outside its unique cut vertex (an end block devoid of such an endpoint would remain separated in \(G\)). The block-cut tree therefore is a path. Since \(c(H)\ge2\), it has at least two cyclic blocks. Every cyclic block has at most one cut vertex by the single-branch hypothesis, so only the end blocks of this path can be cyclic. There are exactly two cycles, and the intervening blocks are bridges (the endpoints may share the same attachment). Hence Lemma 3 applies and \(c-1=2\). Adding one to the simultaneous set of size three yields four landmarks. In every case \(\sigma(G)\le2c-2\). This proves Theorem A. \(\square\)

## 5. Original extremal conjectures

In a cycle both dimensions are 2, not \(2c-1=1\). A 2-connected graph of rank two is a theta: the degree excess is two, so either there are two degree-three vertices and all other vertices have degree two, or one degree-four vertex and all others have degree two. The latter decomposes into two cycles meeting at that vertex and is not 2-connected. In the former, the maximal threads necessarily give three paths between the two branch vertices. The exact theta classifications are proved in the original 2022 paper. Rank at least three is strictly below equality by Theorem A, so the original conjectures hold for all 2-connected graphs. The original paper's published Proposition 2 (preprint Proposition 21) extends each classification to all connected leafless graphs. Theorem B follows.

For completeness the strict **vertex** part admits a proof independent of both 2026 mixed theorems: induct on rank over all connected leafless noncycles using the older published block reduction for the vertex upper bound \(2c-1\). At rank two the theta/cactus cases are prior. For a 2-connected graph of rank at least three with a nonshort thread, the remaining connected leafless graph has rank \(c-1\); its vertex dimension is at most \(2(c-1)-1\) by induction. The vertex-only version of Lemma 1 yields the strict inequality. If all threads are short, the preceding branch argument applies. The published block reduction then handles non-2-connected graphs at that rank (all noncycle blocks have smaller rank; the all-cycle case is a cactus). Thus Conjecture 5 has an alternate route requiring only the earlier papers.

## 6. Scope and verification

This is a full author-level solution of each 2022 equality conjecture, not a claim that the older \(2c-1\) upper-bound conjectures were still open after the July/August 2026 mixed results. Scoped searches on 2026-12-12 for the paper title, both authors/conjecture numbers, and leafless daisy/theta equality did not locate an external solution of the vertex/edge equality conjectures. The July/August 2026 mixed papers prove their different stated mixed-metric conjectures; the one-landmark simultaneous ear extension is the additional ingredient here. Priority remains subject to independent review. Exact published and preprint statements were accessed; PDF page screenshot was unavailable, but full published text and preprint text corroborate the statements.

The companion Lean file certifies the all-integer distance inequalities in Lemmas 1 and 2, the cactus cross-separation arithmetic, and the separate zero-forcing chronological argument. It does not purport to formalize the imported literature theorems or all graph-theoretic distance bridges. The mathematical proof above is analytic for all orders; no bounded search is used.
