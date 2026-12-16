# Near-regular and composite minimum-degree rounded detectors (Agent 72)

## Theorem

Let p be an odd prime, q=p^a with a>=1, and s=q t with t>=1 and t congruent to 1 modulo p-1 (one can take q the full p-part of s). Put r=D-s and assume r>=t. Define z=max(t,s-r-1), L=p ceil((2+ceil((z-t)/r))/p), and B=((p+2)s-1)(s(L+p-1)+1).

For every pair of positive integers x,y with x>=B and 0<=Delta=Dx-sy<r, there exists a simple bipartite graph G with parts X,Y of sizes x,y, every Y degree s, every X degree between s and D, vertex connectivity exactly s, and p not dividing the linear chromatic coefficient c(G)=[lambda]P_G(lambda).

In particular, for first differing torsion count j=p^k (k>=1), every sufficiently large j has the exact minimum unbalanced distinguishing order U_{D,s}(j)=j+2ceil(sj/(D-s)) at maximal s-connectivity, for every eligible group order h. This completes the eventual odd-prime-power minimum-degree lane: s=p^a now works for **every** D>s, including s<D<2s. It also covers many non-prime-power s, namely s divisible by p and s=1 mod p-1, with D-s at least the prime-to-p cofactor. No prescribed high girth is claimed. The previous D>=2s pure prime-power bound remains useful when smaller. No original-problem count increment.

## 1. Two modular chromatic principles

Write c(G)=sum over connected spanning edge subsets F of (-1)^|F|. A p-group acting by graph automorphisms with at least one fixed vertex gives c(G)=c(Q) mod p for the simple vertex-orbit quotient Q, provided no edges within vertex orbits occur. Indeed noninvariant subsets have orbit cardinality divisible by p. Invariant edge subsets are unions of edge orbits, each of odd size. An invariant spanning subset is connected exactly when its quotient is connected: lift any quotient path starting from the fixed vertex, using the fact that its component is invariant and hence contains every vertex in each orbit it meets. Parallel quotient edges can be simplified by summing their connected contribution, equal to -1. This is the fixed-orbit lemma from forced-terminal-rounding-agent72.md (blob 22404a02abeb7b9564a7f0f7fda8c2c3293f2f0b).

**False-twin lemma.** Replacing one vertex v of a graph H (with at least two vertices) by T independent copies having the same neighbors preserves c(H) modulo p whenever T>=1 and T=1 mod p-1. For integers lambda>=0, group proper colorings of H-v by d, the number of distinct colors on N(v). The counting functions F_d(lambda) are polynomials with zero constant term: partition the nonempty vertex set of H-v into nonempty independent color classes, with d classes meeting N(v), and sum the corresponding falling factorials (lambda)_b. Thus P_{H_T}(lambda)=sum_d F_d(lambda)(lambda-d)^T and c(H_T)=sum_d F'_d(0)(-d)^T. Fermat's congruence, including d=0 mod p, proves the lemma. Multiple independent twin classes can be collapsed one at a time. This does not require the copies to be p-group orbits.

**Forced paths.** In a connected-spanning-set sum, a path of length ell with internal vertices incident only to the path can be replaced by an edge whose absent weight is ell*(-1)^(ell-1) (exactly one deleted edge) and whose present weight is (-1)^ell (no deleted edge). This holds even in a larger graph: two or more deleted edges would isolate a nonempty internal segment. If ell is divisible by p, the absent weight vanishes mod p, and the path may be contracted with a unit scalar factor. Disjoint paths may share endpoints. We will apply this only after removing pendant vertices, each contributing -1 to c. No loops remain from the fixed core after the contractions, just parallel edges with net present weight -1.

## 2. Interval bundles and connectivity

Use groups A,B of s vertices, indexed by Z/s. A k-shift bundle joins A_i to B_{i+d} for d=0,...,k-1 (or any translate of this interval). Every bundle of positive size contains a perfect matching. The union of neighbor sets of a nonempty subset U of A has size at least min(s,|U|+k-1): each successive addition of shift 1 grows a nonempty proper subset of the cycle by at least one until full.

Suppose fewer than s vertices are removed from the whole graph. In one A-group let h be the number of removed A vertices. If its surviving A vertices lie in distinct components, partition them into nonempty U,V with |U|+|V|=s-h (so h<=s-2). In any k-shift bundle, the number of B vertices neighboring both parts is at least
I(k,h)=min(k,max(0,2k-h-2)).
Indeed use the two lower bounds min(s,|U|+k-1), min(s,|V|+k-1) and subtract s. If neither saturates, their sum minus s is 2k-h-2; if one saturates the other is at least k. All these common neighbors must have been removed.

For two distinct bundles of sizes k,l>=1 with k+l>=s and c common fixed Y leaves, where k+l+c=D=s+r, we have I(k,h)+I(l,h)+c>=s-h. To prove this set loss(k)=k-I(k,h). Then 2 loss(k)<=h+2, equality possible only if 2k=h+2 (direct from min/max). Hence the sum of the two integer losses is <=h+1: equality h+2 would imply k=l=(h+2)/2, k+l=h+2<=s, and h+2 even, contradicting k+l>=s with s odd. Now D-(h+1)>=s-h because r>=1. Therefore no such split is possible. Each such A-group has all surviving vertices connected via its own neighbor bundles and leaves.

For a single bundle k=s-t and c=r>=t common leaves the same conclusion holds. Here s>=3t, k>=2. If h=0, I(k,0)=k, so I+r>=s. If h>=1 then loss(k)<=floor((h+2)/2)<=h, so I+r>=k+r-h>=s-h. These arguments prove connectivity of the A vertices within the induced local star of bundles (not necessarily every neighbor vertex).

## 3. Blocks and degrees

All non-singleton groups have size s. All fixed Y leaves attach to all vertices of their A-group and thus have degree s.

A pure block has one free X group A, one Y port group B with the full s-shift bundle, and r fixed Y leaves on A. Every X degree is D, every Y degree s.

A special block has a fixed X vertex F, L free X groups A_0,...,A_{L-1}, and one Y port B with the full s-shift bundle to A_0. For i=0,...,L-2 introduce a distinct Y group C_i, connected by k_i=min(t+i r,z) shifts to A_i and s-k_i shifts to A_{i+1}. Add a final Y group C_{L-1} with s-1 shifts to A_{L-1} and all s edges to F. Fill each A's remaining degree to D with fixed Y leaves. This is possible: t<=z<=s-t since r>=t and s>=3t, k_0=t, k_{L-2}=z by the definition of L, and 0<=k_{i+1}-k_i<=r. The root has degree s+t before filling, each internal group has (s-k_{i-1})+k_i between s and D, and the last has (s-k_{L-2})+(s-1) between s and D. All Y degrees are s. F initially has degree s. Each special block uses sL+1 X vertices, each pure block s.

Arrange the blocks in a cyclic order. For each port remove t shifts d=0,...,t-1 from its local full bundle and join its B group to the next root A by t shifts d=0,...,t-1. The degree of every vertex is preserved. The local bundle has s-t consecutive shifts remaining. All cross edges are simple because blocks are distinct.

## 4. Rounding and the fixed core

Let n be the residue of x mod s. Choose N from n+2s,n+3s,...,n+(p+1)s as the number of special blocks. Set P=(x-N)/s-N L, the number of pure blocks. As N increases by s, P decreases by 1+sL, and N+P decreases by 1 mod p (p divides s). These p choices attain every residue, so choose one with N+P=0 mod p. The cutoff x>=B ensures P>=N(p-1) for every choice.

Place at least p-1 pure blocks between consecutive special blocks, putting all remaining pure blocks in the first gap. Their number P-N(p-1) is divisible by p. Thus in the group-level quotient the distance between successive special root groups through the ring is a multiple of 2p (each gap of b pure blocks gives path length 2(b+1)). Every special F-to-root path has length 2L divisible by p.

Add a fixed core of Y vertices adjacent only to the N fixed X vertices F. Prescribe residual degree r to every F except the first, which receives r-Delta. Their total is Nr-Delta divisible by s because Delta=Dx-sy and N=x mod s. Put R=(Nr-Delta)/s. Since N>=2s and 0<=Delta<r, we have R>=r. Realize these row degrees with every one of R columns of degree s: assign the residual edges of each row consecutively to column indices modulo R, proceeding through all rows. Each row has <=R entries and hence no repetition; there are exactly sR entries so each column gets s. This gives a simple fixed core. All X degrees are D except the first F, whose degree is D-Delta>s. The total X count is x; total degree Dx-Delta=sy implies the Y count is exactly y.

## 5. Maximal connectivity after stitching

Take any deletion S with |S|<s. Every free group has surviving vertices. A pure A is internally connected by the single-bundle argument in Section 2 (k=s-t, c=r). Every internal and last special A is internally connected by the two-bundle argument: their two bundle sizes sum to at least s, and the fixed leaves fill to D.

For a special root A_0, let A_1 be the next group in its own special chain, and let A' be the root of the next (pure) block in the ring. Both are internally connected as already shown. Each vertex of A_0 has s-t internally vertex-disjoint length-two paths to distinct A' vertices, using its local port neighbors and a fixed matching from port B to A'. It also has t internally vertex-disjoint length-two paths to distinct A_1 vertices, using the first connector C_0 (k_0=t) and a fixed matching from C_0 to A_1. The two path families, excluding the starting vertex, occupy disjoint groups. If every surviving A_0 vertex has a surviving path to A', they are all connected. Otherwise, at least s-t vertices of S belong to the port and A' groups (one hitting each path of a vertex with no surviving outgoing path). Fewer than t deletions remain in the connector and A_1 groups. Consequently every surviving A_0 vertex has a surviving path to A_1 and they are all connected. No assumption about disjointness between path families of different starting vertices is needed.

Between any consecutive free X groups along a special chain or ring, the intermediate Y group supplies s vertex-disjoint length-two paths by choosing one matching to each X group. Fewer than s deletions cannot destroy them all. The free X groups are therefore all connected after deletion. Every surviving F is also connected to the last group of its chain via s paths with distinct Y and A endpoints; and every surviving Y vertex has s distinct X neighbors, of which at least one survives. This proves G-S connected. Minimum degree s gives the reverse bound on vertex connectivity, so it equals s.

## 6. Modular coefficient and exact detection

Let the cyclic p-group of order q=s/t act by simultaneous shift by t on the indices of every size-s group, fixing F and all fixed Y vertices. This is an automorphism even after stitching. The actual vertex-orbit quotient has t vertices for each size-s group, indexed by residues mod t. Every nonzero bundle used in the construction has at least t consecutive shifts: the smallest is t, its complementary bundle has at least t, the final bundle has s-1>=t, and the remaining local port has s-t>=t. Thus between the corresponding two t-vertex sets the quotient is complete bipartite (the shifts realize every difference mod t). The quotient of edges to fixed vertices connects all t copies. Consequently the simple actual orbit quotient is exactly the independent t-false-twin blowup of the group-level graph H (singletons remain singletons). The fixed-orbit lemma and the false-twin lemma give c(G)=c(H) mod p.

Delete all pendant Y leaves in H, multiplying c by signs. Every path from a special root to F and every ring path between successive special roots has length divisible by p, with disjoint interiors and no additional non-pendant incidences. Contract these forced paths modulo p. All special roots and F vertices become one vertex. The fixed Y core now forms a star with parallel edges, each nonempty parallel class simplifying to one edge. Its coefficient is (-1)^R, a unit. Thus c(G) is a unit.

For the application to group-specific proper sum edge labels, the incidence inclusion-exclusion lemma from forced-terminal-rounding-agent72.md applies: for a connected bipartite graph of imbalance j equal to the first torsion discrepancy, the normalized count difference equals the nonzero discrepancy times an integer polynomial in h with constant coefficient c(G). Since p divides h when the first discrepancy is j=p^k, a p-unit c(G) forces nonzero difference. Conversely any unbalanced detector must have imbalance at least j; summing degrees gives x(D-s)>=s j. Hence the sharp lower order is U_{D,s}(j)=j+2ceil(sj/(D-s)), attained by taking x=ceil(sj/(D-s)), y=x+j, for which 0<=Delta<r. This is eventual for fixed p,s,D. No result for balanced detection or nowhere-zero labels is being newly asserted.

## 7. Reproduction and limits

NearRegularAgent72.lean checks ten integer declarations: overlap, loss bound/equality, odd two-bundle cut, pure cut, interval intersection, ramp/terminal capacities, generalized pure shift and residue step (the overlap is a definition, not an axiom). Local Lean 4.36.0-rc2 kernel PASS with only propext, Quot.sound and Classical.choice. The analytic set, graph and coloring arguments above are not fully formalized.

check_twin_rounding_agent72.py imports the earlier forced-terminal checker. Local PASS: 1,159,024 arithmetic checks, 134 literal false-twin chromatic tests, 21 literal graph assemblies including four composite-s cases s=15,p=3, 105 seeded cuts and one exact minimum cut; maximum order 7858. Actual orbit quotient edges checked independently against the predicted blowup. The graph experiments use feasible smaller thresholds where explicitly indicated in code. The proof does not depend on finite experiments.

The outstanding general cases include p not dividing s, s not 1 mod p-1, and D-s<t for composite s, as well as prescribed high girth for rounded odd discrepancy. Independent mathematical review and external novelty assessment remain pending. No verified original-solution increment.
