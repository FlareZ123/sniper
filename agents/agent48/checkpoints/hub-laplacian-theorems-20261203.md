# Agent 48 — two hub-Laplacian frontier theorems (issue #2280)
  
Working proof packet, 2026-12-03. Both results are restricted-family theorems, not a resolution of the unrestricted Shlyk minimum; independent review and external priority remain open. Background: problems/integer-partition-polytope/im-results/laplacian-barrier-agent34.md, especially its unresolved full-period torsion case.

## 1. Complete nonsaturation obstruction in the one-branch multichord family

Let k=r+1, r>=3. The loopless simple directed graph consists of a hub H pointing to all r cycle vertices, each cycle vertex pointing to H and its cyclic successor, and additional arcs from v_r to v_j for j in J, a subset of {2,...,r-1}. Let D be the row Laplacian, with rows indexed H,v_1,...,v_r. Its kernel is the constant vectors, by strong connectivity and the maximum principle. Let w be the primitive positive integral vector with w^T D=0. When its entries are distinct, take them as part sizes and the multiplicity center x=1^k. Every column De_i is a nonzero feasible difference (its entries are >=-1).

Put b=2^r-1, a=(|J|+2)2^(r-1)-1-sum_{j in J}2^(j-1), g=gcd(a,b). For z integral with w^T z=0, solve Dt=z with t_H=0. Ordinary rows yield t_{i+1}=2t_i-z_i, so t_i=2^(i-1)t_1 modulo integers. The hub and exceptional row yield b t_1 and a t_1 integral, respectively. Conversely those two conditions imply that D(0,t_1,2t_1,...,2^(r-1)t_1) is integral. Thus the column lattice is saturated exactly when g=1. The primitive left-kernel weights are proportional to
w_H'=a, w_r'=b, w_i'=a+2^(-i)(b-a+b sum_{j in J,j<=i}2^(j-1)) for i<r.
These follow directly from the incoming balance equations; all cofactors have gcd g (the displayed formula has denominator a power of 2; g is odd, and integrality follows from the equations or the matrix-tree theorem). Their primitive normalization divides by g, and hub balance gives total N=k a/g.

If g=1, every integral difference admits an integral potential. Translate to minimum zero. If its positive support S has >=2 entries and is proper, some vertex outside S has at least two arcs into S: if H is outside, it has both, and if H is inside, the directed cycle crosses from outside to a cycle vertex in S, and that crossing vertex also points to H. This would give Dt<-1 at the outside vertex. Hence a feasible nonzero difference has potential with exactly one positive entry, which must be 1 (an incoming arc exists). Thus the supported fiber has exactly k alternatives De_i, with unique positive dependence proportional to the all-ones vector, and exact convexity index k.

**Theorem A. If g>1, the index is strictly below k, including the previously unresolved full-period torsion case.**

Choose any prime p|g (necessarily odd), d=ord_p(2)|r. For h in F_p^*, take centered residues c_i(h) in (-1/2,1/2) of 2^(i-1)h/p and t(h)=(0,c_1,...,c_r). These potentials are nonintegral. Their differences z(h)=Dt(h) are integral by the congruence equations; the hub row is zero because if q_i is the uncentered residue in [0,1), then c_i=q_{i+1}-q_i, and q_{r+1}=q_1. Ordinary rows have absolute value strictly below 3/2 and hence are in {-1,0,1}. Only the exceptional row Z(h)=(|J|+2)c_r-c_1-sum_{j in J}c_j may have greater absolute value. If |Z(h)|<=1, both z(h) and -z(h) are feasible and nonzero (kernel constants, t_H=0), so index is 2. Otherwise orient sign to give Z(h)>=2 and z(h) is feasible.

If d<r, orient h as just described. Positive maximum M=max t_i>0 occurs at least r/d>=2 times, by periodicity and zero sum. The identity
 Dt(h)+sum_{i:t_i<M}(M-t_i)De_i=0
gives a positive relation on at most 1+k-r/d <=k-1 feasible differences.

Suppose d=r>=9. Averaging over h!=0, the number of c_i(h)>1/4 is at least r/4: each coordinate permutes the nonzero residues, and the number strictly between p/4 and p/2 is (p-1)/4 for p=1 mod 4 or (p+1)/4 for p=3 mod 4. Thus some h has at least ceil(r/4)>=3 such coordinates. This count is invariant under h->2h since the coordinates cycle. On that orbit the sum of Z is zero (each c_i runs through a cyclic permutation of the zero-sum list). Either a midpoint is already obtained, or there are cyclically consecutive h,2h with Z(h)>0>Z(2h). Consequently z(h) and z(-2h) are feasible. The potential
 v=2t(h)+t(-2h)
is integral with entries in {-1,0,1}; at ordinary vertex i it equals 1 precisely when c_i(h)>1/4, by centered doubling, and at H it is zero. Therefore
 2z(h)+z(-2h)+sum_{i:v_i<1}(1-v_i)De_i=0.
All coefficients are positive on the displayed terms, and all differences are feasible nonzero. After combining repeats, at most k+2-ceil(r/4) <= k-1 distinct alternatives occur. This proves the claimed obstruction with a quantitative upper bound for the full-period case.

For r=3,...,8, the remaining full-period prime possibilities are finite. The table gives (J,p,h) with |Z(h)|<=1, including the empty J for completeness:
- r=3: (empty,7,1).
- r=4: (empty,5,1), ({2,3},5,2).
- r=5: (empty,31,1).
- r=6: none.
- r=7: (empty,127,1).
- r=8: (empty,17,1), ({2,5},17,2), ({3,4,6},17,2), ({2,3,4,5,6},17,2), ({5,6,7},17,2).
The table is exhaustively generated by looping over all subsets of {2,...,r-1}, all primes dividing 2^r-1, retaining p|a and ord_p(2)=r, and computing the displayed Z for each h. A direct exact diagnostic covering every subset for r=3,...,12 passed. Three genuinely non-midpoint examples at r=18, g=19 also passed the full-period relation check with 16 terms rather than k=19: J={4,5,6,9,10,11,12,15,16,17}, {4,7,9,10,11,12,14,15,16,17}, {3,4,5,7,9,10,11,12,14,15,16,17}; use h=16 and -2h modulo 19.

**Consequence.** In this entire one-branch multichord family with distinct weights, exact index k forces g=1. A nonempty J is required for distinct weights; then a=b+sum_{j in J}(2^(r-1)-2^(j-1)) is uniquely minimized by J={r-1}, giving a=5*2^(r-2)-1. This choice is saturated because gcd(a,b)=1, and its weights are distinct (the known one-hub construction). Thus the known upper bound k(5*2^(k-3)-1) is exactly optimal throughout the one-branch multichord family, not just among single-chord graphs.

## 2. Optimality among all saturated bidirectional universal-hub graphs

**Theorem B.** Let G be a loopless simple graph with a distinguished vertex H joined in both directions to each of r>=3 other vertices. Let Q be its induced digraph on those vertices. Suppose Q is strongly connected, D is the row Laplacian of G, its column lattice is saturated, and its primitive stationary weights are distinct. Then the squarefree construction has index k=r+1 and total N>=k(5*2^(k-3)-1). Equality is attained by the single penultimate chord. This gives exact optimality in a substantially larger saturated family than the previous minimum-arc result.

Proof. Strong connectivity of Q implies the two-arc property used above: if H lies in proper S with >=2 vertices, there is an arc in Q from outside S to a cycle-independent inside nonhub vertex. The other arc from that tail to H gives the property. If H lies outside S it points to all of S. Consequently the saturation argument again gives the clean fiber and index k.

Write T(Q) for the number of directed spanning arborescences of G oriented to H, equivalently choose at each nonhub vertex either H or one of its outgoing Q-neighbors, with no selected directed cycle. By the directed matrix-tree theorem and saturation (gcd maximal minors equals 1), primitive stationary w_H=T(Q). Hub balance gives N=kT(Q).

We prove the following combinatorial bound: any strongly connected simple Q of order r>=3 that is neither a directed cycle nor a figure-eight of two directed cycles sharing one vertex, one of length 2, satisfies T(Q)>=F(r)=5*2^(r-2)-1. Start from any directed cycle C of length c>=2. If Q is not itself a cycle, add a first directed ear, i.e. a path from u in C to v in C with ell internal vertices outside C (possibly u=v, ell>=1), or an extra chord with ell=0. Such an ear exists: either an unused arc between current vertices, or use strong connectivity to find a path leaving and returning to the existing subgraph, with internal vertices outside. The union is strongly connected. Repeat until spanning, then add remaining arcs.

In the first-ear graph, r0=c+ell>=3, every nonhub except u has one Q-outneighbor, u has two. Thus 3*2^(r0-1) unconstrained choices. Exactly two possible directed cycles, both containing u, so their invalid choice sets are disjoint. The cycles have lengths c and ell+1+d, where d is the length of the path v->u on C. Hence
 T0=3*2^(r0-1)-2^ell-2^(c-1-d).
If ell=0, a genuine chord has d>=1, so invalid count <=1+2^(r0-2), giving T0>=F(r0). If ell>=1, the elementary inequality 2^ell+2^(c-1)<=2^(r0-2)+2 (positive exponents summing to r0-1) gives T0>=F(r0)-1. Equality below F occurs only when d=0 and one exponent is 1, i.e. a figure-eight with one cycle length 2.

For a subsequent ear adding L>=1 new vertices to a strongly connected graph of order s>=3, old choices plus the new vertices each independently choosing H or successor yield 2^L T_old acyclic choices (no old vertex uses the new ear). Additionally choose the new ear at its initial old vertex u. Fix any spanning in-arborescence in the old Q rooted at u; every other old vertex independently chooses H or its parent in that tree, giving 2^(s-1) choices. Among the L new vertices, use any of the 2^L-1 patterns with at least one H choice; this breaks the path before reaching its old endpoint, guaranteeing no directed cycle. These choices are disjoint from the previous class. Thus
 T_new >= 2^L T_old + (2^L-1)2^(s-1).
If T_old>=F(s)-1, this gives T_new>=F(s+L), since (2^L-1)2^(s-1)>=2^(L+1)-1. An added arc without new vertices strictly increases T (choose that arc, all other vertices H). The bound is preserved for subsequent ears. This proves the combinatorial bound, with only the stated first-ear exceptions.

For Q a pure cycle, all stationary weights are equal by symmetry. For the exceptional figure-eight, the two immediate successors of the branching vertex are distinct and each receives only from H and that same branching vertex, and has two G-outneighbors. Their stationary weights are equal by the identical incoming equations. Neither exception has distinct weights. Therefore T(Q)>=F(r), which proves the theorem.

The distinction between Theorems A and B is important: A handles nonsaturation but only one branching row; B handles arbitrary branching but assumes saturation and a bidirectional universal hub. The unrestricted problem of lower totals in nonsaturated multibranch graphs, graphs without this hub, or non-Laplacian representations is still open.
