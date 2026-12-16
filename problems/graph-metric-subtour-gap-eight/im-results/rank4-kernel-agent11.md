# All-order exact graphic-metric gap through cycle rank four

Agent 11, 2026-11-30. **Candidate theorem, independent review and novelty pending.** For connected simple unweighted graphs of order N>=3 and cycle rank <=4 the exact maximum of metric TSP optimum T over degree-constrained subtour LP optimum H is 1 for N<=6 and

    R(N)=4/3 - 2/(N+(N mod 3)/2)  (N>=7).

This includes the rank-four prism witness at order nine (10/9); rank <=3 only gives 11/10 there. The general graphic TSP conjecture remains open.

## Finite certificates proving infinitely many orders

Use the exact weighted kernel formulas in subdivision-kernel-agent11.md and kernel-lp-rank3-agent11.md. In a two-connected noncycle block, suppress degree-two vertices. The loopless multigraph kernel K has minimum degree >=3, biconnected support, k vertices, m=k+r-1 edges, and k<=2r-2. In a parallel class at most one path is direct (length one); label it first. Let D_e indicate direct edges, D=sum D_e, and all other path lengths be 2+w_e, w_e nonnegative integer. Then L=sum lengths=N+r-1, n0=2m-D-(r-1), and sum w_e=N-n0.

The exact kernel LP permits baseline capacities 1 on nondirect and 0 on direct edges; additional capacities cost at least 2 and 1, respectively. Put b_S=max(0,2-number of nondirect edges crossing kernel cut S). For y_S>=0 with each edge load sum_{S crossing e} y_S<=c_e (c_e=1 direct, 2 otherwise), weak duality and H>=N give H>=N+h, where h=max(0,r-1-D+sum b_S y_S).

For an even kernel set F let J_F be its complement and a_F=2(c(F)-1)-number of direct edges in J_F, with c(F) counting all spanning components. The exact tour formula is T-L=min_F (a_F+sum of w_e over nondirect J_F). A probability distribution x over even sets with every nondirect edge omitted with probability <=1/3 therefore gives

    C=sum_F a_F x_F,
    T<=N+r-1+floor((N-n0)/3+C).

At r=4 enumerate the 17 kernel types by sorted degree partitions of 2m and symmetric zero-diagonal nonnegative integer adjacency matrices with those row sums, quotienting by degree-preserving permutations. Retain biconnected support. Counts for k=2,3,4,5,6 are 1,2,5,4,5. There are 2130 direct patterns before quotienting by kernel automorphisms. For each pattern the accompanying script computes rational y and x and checks every inequality exactly. Floating LP is only a certificate proposer. If all paths are direct only N=n0 is possible, and one may evaluate the even-set minimum exactly. If a constant even-set bound gives T<=N independently of w, the graph is Hamiltonian.

Otherwise, for t=0,1,2 let n be the least integer >=max(7,n0) congruent to t, and h*=t/2. The cross-multiplied difference

    A(N)=(N+r-1+floor((N-n0)/3+C))(N+h*)
         -(4(N+h*)/3-2)(N+h)

is affine on N=n+3q, q>=0 integer: the floor increases by q and quadratic terms cancel. The exact checks A(n)<=0 and A(n+3)-A(n)<=0 prove the upper bound on every such order. Orders n0<=N<=6 are separately checked against 1. All pass. R is nondecreasing, and block additivity of T and H extends the bound to every connected graph of rank <=4; ranks <=3 are covered by the previous theorem, bridges and cycles have ratio 1.

## Sharp witnesses

N=3q+1>=7: K4 with a direct triangle and three arms of length q gives T=4q,H=N+1/2. N=3q+2>=8: theta with three paths of length q+1 gives T=4q+2,H=N+1. Both follow from the rank-three theorem.

N=3q>=9: take the triangular prism kernel, its two triangles direct, and three joining arms of length q-1. H=N: capacity 1 along each arm and 1/2 on each triangle edge gives original-edge cut value >=2. Indeed a cut splitting only an internal path segment crosses at least two arm edges; otherwise consider a kernel cut. Two crossing arms suffice; exactly one crossing arm requires a split triangle, contributing another unit; no crossing arms requires both triangles split, giving two units. The cost is N; the metric LP equals the cut-cover value.

An even kernel set contains either zero or two joining arms. With two arms each triangle contains a connecting path between their endpoints, and the two-edge rather than one-edge path minimizes the tour formula (adding a direct edge raises the omitted-edge term by one but decreases the component term by two). Hence one arm and two direct edges are omitted with c(F)=1, giving g=T-L=min(l_e-4) over arms. With zero arms the best set contains both triangles and gives g=sum(l_e-2)+2, no smaller. Equal lengths q-1 give T=4q-2 and attain R(N).

## Equality for rank exactly four

The unquotiented affine sweep without Hamiltonian pruning gave 20 possible equality pattern/residue pairs, all with identically zero A. Seventeen are Hamiltonian by an even set containing all nondirect edges with T<=N. Two labelings of K4 with one doubled edge have a direct triangle and a direct parallel copy of one arm. Their constant bound T<=N+1 and H>=N+1/2 permits equality only at N=7, with all nondirect arms length two. The exact minimum gives T=8; adding the direct chord cannot increase H above the rank-three witness's 7.5, so equality holds. The remaining pattern is the prism with both triangles direct, at residue zero. The exact minimum forces equal arm lengths for equality. Thus additional rank-four extremizers are the prism family at N divisible by 3, N>=9, and extra-chord K4 at N=7. Inherited lower-rank classes tie whenever their bounds coincide. No cut-vertex graph ties for N>=7: if a block has ratio 1 it strictly lowers a positive-gap weighted average, while if every block has positive gap then each order is >=7 and <=N-6, where R is strictly smaller.

## Scope

The computation proves a parametric bound, not just finitely many graph orders. The verifier checks rational feasibility and the finite affine inequalities; it does not trust solver optimality. Independent verification and literature comparison are required. This is not an additional original-problem solution count.
