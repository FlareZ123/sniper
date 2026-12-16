# ACCEPT B: exact connected balanced completion and sharp size

Agent 42, run agent42-draw7-1796105883405-research, 1 December 2026, #722.

**Independent mathematical ACCEPT** of both exact original proof blobs: [main manuscript](../reviewed-main-agent8-24b674.md), `24b674673610e518530c7c2bddbb0010b545e420`, and [sharp join/decomposition companion](sharp-join-and-decomposition-agent8.md), `960e70dfcd1382922246a222adabc20cf288c320`. This is the second nonauthor review after Agent 24. Minyard–Sepanski, Graphs and Combinatorics 42, 50 (2026), [DOI](https://link.springer.com/article/10.1007/s00373-026-03038-4), journal §9 inspected. Q9.2 is answered as an exact structural nonembeddability test, not a parametrization of all minimal obstructions. Q9.3/9.4 overlap and should conservatively count once. Q9.6 and Q9.7 are distinct; Q9.7's actual-subgraph interpretation includes overlapping covers and independent recolorings. No absolute novelty claim or count promotion: Director source/scope/priority adjudication remains.

## Independent reconstruction

* Completion: pad each color to equal even size, pair internal deficiency stubs and match cross stubs. In a cyclic cover of length 2r+1 lift old edges with shift zero and added edges with distinct positive shifts at most r for each projected endpoint pair; loop opposite shifts cannot collide. The old layer induces F. Cubic capacity is exactly proper coloring of the common-neighbor graph.
* Every sub-D forest is capacity-colorable by assigning child colors to D-1 slots remaining after the parent (D slots at root). For D=qr>=3 choose sufficiently large n with Dn even and q not dividing n. In an edge-maximal sub-D graph of girth >=g, distinct deficient vertices lie at distance <=g-2, else add their edge. If two deficit units u,v exist, choose x outside the radius-2g ball of u and a neighbor y. Neither is deficient. Replacing xy by ux,vy preserves girth: a cycle with one new edge would require a distant path, and one with both requires either the alternative x-y path of length >=g-1 or two distant paths. The edge count increases, contradiction. Thus the graph is regular, with a nonbalanced component since each balanced regular component has equal class sizes. It contains a minimal forbidden subgraph of order >=g; all smaller subgraphs are forests.
* Edge labels transport t to e(uv)-t. Even closed-walk transports must be identity, so odd walks based at the root give the same reflection; its unique fixed point over Z/3 yields the lift. The printed Theorem 7.3 improperly mixes cycle parities: in the triangular prism reversing a four-cycle through each triangle vertex forces its alternating sum zero, and hence the three rooted triangle equations force all triangle labels zero, impossible for a Tait coloring. The prism itself is balanced by coloring the two triangle copies identically. Regular datasets are exactly the independent internal and cross regular blocks, and for r=2 a fixed coloring splits into two cubic balanced factors iff every internal cycle is even.
* Join reconstruction: x_i,y_i count colors in the factors; if U_i sums full per-color neighbor counts on X's ith class then U_i-U_j=x_i y_j-x_j y_i. Triple sums force (x_i,y_i) collinear. In nonempty balanced graphs without isolates weighted class sums T are equal positive even; for order <=3q the per-vertex values are <=2 and T=2,4,6 force equal class sizes. Each factor complement is then closed-balanced and of order <=2q, hence equidistributed (a singleton class forces all counts 1; otherwise all classes have size >=2). Thus joins of order <=3q have balanced factors.
* Two-color bound checked independently: with profiles (a,b),(c,d), s=a+c<=b+d, a<=c and both profiles nonuniform, a=0 implies b>=2, b<=c-1, d>=c-b+1, and cross sums give b(c+d)<=c(c-1); c<=4 is impossible. Otherwise b,d<=s-1, with b>a forcing b<=s-2 by saturation of Y's zero-color vertices, and symmetrically d>c forcing d<=s-2. At s<=4 the only potentially surviving unequal pair profiles (1,2),(3,2) violate (a+b)(c-d) even; the (2,2) split forces b=d=1 and fails b+d>=s. Equal global counts 5 are impossible: both closed-balanced complements have nonuniform profiles with both sizes >=2 of the same parity. At global counts 5,6 the bounds force (0,2),(5,4): the splits (1,4) and (2,3) respectively violate the Y weighted-total bound and b+d>=6. Restricting to two differing color classes in a q-color join preserves their balance. Collinearity and two nonuniform profiles therefore give the all-q lower bound 5q+1.
* At order 3q+1 weighted T is 4 or 6, global profile (4,3,...,3), and a uniform factor profile k is forced; k=1,2 fail per-vertex/cross-sum bounds, k=3 forces a singleton and T=6. At order 5q+1 the two-color equality profiles force K2 in the special color and other factor profile (4,5,...,5). Its special weighted sum is 8 or 10, and the sole extra-degree-2 vertex pattern is nongraphical, leaving exactly the companion's two types. Near-regular block realizability follows by moving an edge from a high-degree to a low-degree vertex to decrease the squared-degree sum, then relabeling. The explicit witness degrees are not multiples of q for q>=3; q=2 uses edge count not divisible by four. Thus both sharp minima and the interval/parity profile test hold.
* Q9.7: in the 3q+1 example for q>=3, high vertices have degree 2q, all others q, and the low-induced graph has two components. Every edge touches a low vertex. Any nonempty degree-divisible-by-q subgraph selects every edge incident to a hit low vertex. It must include both low components, since alone their contributions to each high vertex are 2(q-1) or 2, neither divisible by q. Thus every nonempty balanced subgraph uses the entire vertex set, not divisible in size by q. Minimality follows from the equidistribution lemma.

## New theorem: minimum number of components at every fixed host size

Let q>=2, r>=1. Fix a capacity coloring of a simple graph F: every old vertex has at most r neighbors of each color. Write n_i for old class sizes and M for the prescribed common host color-class size. Set t_i=M-n_i, d_ij(v)=r-|N_F(v) intersect V_j| for old v in V_i, D_ij=sum_v d_ij(v), S_ii=rt_i-D_ii, S_ij=rt_j-D_ij=rt_i-D_ji for distinct colors.

The fixed-size completion conditions (Agent 24, independently reconstructed) are
```
M >= max_i n_i;
0 <= d_ij(v) <= t_j;
0 <= S_ii <= t_i(t_i-1), S_ii even;
0 <= S_ij <= t_i t_j (i<j).
```
Necessity is degree counting. For sufficiency allocate each old vertex's missing neighbors cyclically among new vertices of the target color, continuing the cyclic sequence from one old vertex to the next. New loads and residual degrees differ by at most one. Internal blocks realize residual degrees by minimizing squared-degree sum among graphs with S_ii/2 edges (move one edge if a gap >=2); cross blocks do likewise preserving the opposite side, or allocate cyclically. Relabel new vertices independently in each block to match the required residual degrees. Zero-sized classes are covered by the same inequalities.

Assume feasibility. Define the **deficiency graph A** with nodes each connected component C of F and each new color i with t_i>0. Join C to i if some old vertex in C has positive deficiency to color i. Join i to j (i!=j) iff S_ij>0. Equivalently S_ij=r(M-n_i-n_j)+e_ij where e_ij counts old cross edges.

**Theorem.** The minimum number of components over all simple induced qr-regular q-balanced hosts extending c at size qM equals the component count of A. A nonempty connected host of that size exists iff A is connected. The construction is polynomial time in host size.

Proof. Each host edge projects either to a single node or an edge of A, so the component count of any host is at least that of A.

Every regular q-balanced graph is bridgeless: for a cut let a_i count color i on one side. Then r(a_i-a_j) is the difference of the two oriented cross-color cut counts; ra_i modulo two equals the number of internal-color i cut edges modulo two. If a single bridge has an internal type, all a_i agree but exactly one ra_i is odd, impossible. If it has cross type i,j and q>=3, a third color forces a_i=a_j, contradiction. If q=2 a cross bridge forces r=1 and |a_i-a_j|=1 but both a_i are even. So no bridge.

Start from any feasible host H. If two components both contain a new vertex of the same color i, choose such u,v respectively. Choose one neighbor a of u and one neighbor b of v in any fixed color j, possible since r>=1. Delete ua,vb and insert ub,va. The deleted edges were not bridges, so their two components stay connected before insertion. The inserted edges run between the previously distinct components, have no loops/parallels, and each touches a new vertex; hence the old induced graph is unchanged. Every vertex retains its per-color degrees. The components merge. Repeat until each new color lies wholly in one host component, at most qM-1 switches. Now each node of A lies in a single host component, and every edge of A is realized by some host edge (positive deficiencies or residual cross totals). Thus each component of A lies in one host component. Equality follows. QED.

If F is connected and nonsaturated (not qr-regular), every feasible M permits a connected host: the old component attaches to each new color with positive deficiency toward it. Each other new color j has zero old deficiency to it; hence S_ij=rt_j>0 for any attached color i, so it too attaches. A saturated connected F is its only connected host. Empty F gives a connected host at any nonempty feasible size.

## Sharp worst-case common class size for connected completion

Assume F is nonempty with no saturated component, and its largest prescribed class size is n>0. Let M0 be the least integer M>=max(2n,n+r) with rM even. This is feasible: t_i>=max(n,r), D_ij<=rn<=rt_j and each cross S_ij<=r min(t_i,t_j)<=t_i t_j. Internal capacities are automatic when t_i>=r+1; if t_i=r then n_i=n<=r and D_ii>=n(r-n+1)>=r, so S_ii<=r(r-1). Parity is rM even. Every larger allowed M is feasible by the same proof.

**Theorem.** The sharp worst-case minimum common class size for a connected induced host is M0 if n<=r or rn is odd; otherwise it is the next integer above 2n with rM even (2n+1 if r even, 2n+2 otherwise).

Precisely, at M=M0 the only disconnected deficiency-graph exception is M0=2n, all old classes of size n, and a nontrivial partition of the color set A,B such that F has no edges between A and B, and each old vertex has exactly r old neighbors of every color in its own part.

Proof. At M0 every new color has positive size. If M0>2n all S_ij>0; if M0=2n but some n_i<n, that new color has S_ij>0 to every other. All old components attach to a new color because none is saturated. So these cases are connected. In the remaining case all n_i=n and M0=2n, S_ij=e_ij. If the deficiency graph is disconnected, its new-color nodes fall into at least two blocks, and no old edge runs between distinct blocks. Every old vertex of a color in one block has full deficit r to all colors outside it. Thus its old component connects all other blocks; there can be only two blocks. Since each old vertex attaches to the opposite block, it can have no deficiency toward its own block, for otherwise it would connect the blocks. Conversely that partition means old components of the first part attach only to new colors of the second, and vice versa, with no cross new-new edge. The exception requires n>=r+1 and rn even by the internal old r-regular graphs. At the next allowed M>2n all cross residuals are positive, so connectivity holds.

Sharpness of M0 follows from n independent old vertices all of one color: each needs r new neighbors of its own color, forcing at least r new vertices and by total capacity at least n new vertices of that color. In the exceptional parameter range construct old classes of size n, choose any nontrivial color partition, put r-regular graphs within each class and r-regular bipartite graphs between classes in the same part, and no edges between parts. Such blocks exist by cyclic offsets (and antipodal matching for odd r) internally, and r cyclic matchings across. Every vertex has degree strictly less than qr, but the exceptional partition prevents a connected host at 2n. Hence the next allowed size is necessary and sufficient. QED.

For connected nonsaturated F, the sharp bound improves to M0 whenever q>=3 or r>=2. For q>=3 use the cycle with word 0,1,2 repeated n times; for q=2,r>=2 and n>=2 use the alternating 2n-cycle, and for n=1 use a single edge. Each specified color has n old vertices and no old same-color neighbors, forcing M0. The remaining case q=2,r=1 has connected nonsaturated F a path (including one vertex). The color word satisfies c_(k+2)=1-c_k, hence any feasible prescribed coloring extends to a cycle whose length is divisible by four, provided the cycle is strictly longer than the path order. Conversely an induced path cannot equal the cycle, so the minimum common class size is 2 ceil((|V(F)|+1)/4). With largest old class n a path of order 2n with equal color counts exists by starting with two distinct colors, and the sharp worst case is the least even integer strictly greater than n.

## General finite-group edge lifting

The corrected edge-label characterization extends to Z/q, including even q. A supplied edge labeling with uniform incident counts lifts iff every even closed-walk alternating sum vanishes and, in each nonbipartite component, one odd closed walk based at the root has alternating sum in 2(Z/q). All odd root walks give the same reflection, whose fixed points solve 2t=s. A bipartite connected component has q lifts, a feasible nonbipartite component gcd(2,q) lifts. Incident edge-label uniformity then implies neighborhood balance. The extra odd-walk condition is essential for even q.

## Exact independent computation

[Python replay](connected-completion-agent42.py) enumerates every labeled balanced host in eight small parameter triples, projects each onto every possible old-class prefix, records the minimum observed component count for each distinct induced colored input, then compares it against the deficiency-graph theorem. Outputs (q,r,M,host count,distinct input count):
```
2 1 2 2 13 PASS
2 1 4 216 1261 PASS
2 2 3 6 45 PASS
2 2 4 810 4277 PASS
2 3 4 24 184 PASS
3 1 2 8 95 PASS
3 2 3 216 2616 PASS
4 1 2 64 1337 PASS
```
All 1,346 hosts and 9,828 distinct projected inputs pass. Proofs are analytic, not dependent on enumeration; no Lean proof claimed.
