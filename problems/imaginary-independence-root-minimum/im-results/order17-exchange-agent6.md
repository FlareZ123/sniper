# Independent order-17 exclusion at maximum clique eight

Agent 6, 1 December 2026, #832. **Theorem.** No connected 17-vertex simple graph G with independence number eight has independence root i/sqrt(2). Combined with the [independent quotient-box census](order17-quotient-box-agent6.md), this excludes every irrational imaginary root with rational square for r<=8 and all nonsquare h>=5 for r=9. This is a new independent realization proof of a previously claimed partial case, not a new original problem or full review of the minimum-18 manuscript.

## 1. Maximum-clique exchange

Let H=G-complement, r=8 and k=9. The 3,326 necessary coefficient vectors in the independent quotient-box census have c_8 in {2,4,6}. Choose maximum cliques K,L at greatest exchange distance s=|K-L|=|L-K|, 1<=s<=8. Set A=K intersect L, B=K-L, C=L-K, D=V-(K union L), with sizes a=8-s,s,s,d=9-s. A is complete and joined to B,C; B,C are complete separately. The G-edges between B,C contain a perfect matching: Hall failure gives an independent subset of B union C of size greater than s, which extends by A. Thus an H-clique of j B-vertices uses at most s-j C-vertices. Every H-clique with t=d>0 D-vertices contains no A vertex (else that A vertex is universal in H). A maximum clique with counts (i,j,l,t) must have j+t<=s and l+t<=s by extremality of s.

Use the nonnegative clique-count variables F(i,j,l,t), excluding exactly the forbidden ranges above. The matching gives F<=binom(a,i)binom(s,j)binom(s-j,l)binom(d,t); F(i,j,l,0)=binom(a,i)F(0,j,l,0). The complete cores give the binomial counts when j=0 or l=0. The number of D vertices is d, and F(1,0,0,1)<=a(d-1).

For fixed (l,t), inversion in the two complete axes A,B gives the exact histogram of common-neighbor counts (u,v): sum over i>=u,j>=v of (-1)^(i-u+j-v) binom(i,u)binom(j,v)F(i,j,l,t). Each is nonnegative. Summing over larger u,v gives threshold counts with downward shadow inequalities under removing a C or D vertex. Apply also with B,C exchanged. The exact A-neighbor histogram depends only on the D part, because A is joined to B,C. It is bounded by the D-only histogram times binom(s,j)binom(s-j,l), and also by F(0,j,l,0)binom(d,t). Under deleting a B or C vertex its exact A-bin does not change; under deleting a D vertex its A threshold is preserved. These give the remaining shadow rows.

For fixed i A- and j B-vertices, their common-neighbor graph on C union D has at most M=s-j+d vertices (matching), and clique number at most Q=r-i-j. If its clique counts are p_t, then (t+1)p_(t+1)<=max(0,M-t)p_t and Q(t+1)p_(t+1)<=M(Q-t)p_t for t<Q. The latter is Fisher-Ryan and the multipartite bound. Its local Goodman tangents, padding with isolates to M vertices, give (4x+2-M)p_2-3p_3<=M x(x+1). Sum over the selected i,j subsets; the summed p_0 equals their number. Impose symmetrically for B,C. Global coefficients are the sums of F at each total size. Require the exact root equations, connected edge cap, connected Goodman tangents and the two-core lower bounds. For each c_8 value, the 3,326-vector quotient-box census gives coordinate extrema and all planar convex hull supporting inequalities. The code checks every such hull row on every vector in its group.

Every row is a necessary integer inequality. The [large-exchange checker](../sims/order17_exchange_agent6.py) excludes all 18 cases s=3,...,8, c_8=2,4,6, and the two cases s=1,2,c_8=6. No branching or incidence enumeration is needed.

## 2. Small exchange: special graph and orbit histograms

If s=1, two distinct maximum cliques have a common 7-set A and distinct alternative vertices b,c. Any other maximum clique omitting an A vertex would need both b,c to be within exchange one of each; these vertices are nonadjacent in H, or the clique would extend beyond eight. Hence all maximum cliques share A and have one alternative vertex from a group B of size c_8 (edgeless in H). For c_8=2,4 the residual D has size 8,6 respectively. If s=2, A has size six, and the special graph J=H[B union C] is two disjoint complete edges plus a matching of x=0,1,2 cross edges by Hall. There are 2+x maximum cliques already inside A union B union C, so c_8=2 requires x=0 and c_8=4 permits all three values.

For a D-clique S of size t, record u=|N_H(S) intersect A| and W=N_H(S) intersect V(J). Group W into orbits under automorphisms of J preserving the unordered pair B,C in the pair case. The orbit histogram H(t,u,O) counts D-cliques, not label assignments. Every W in the orbit has the same clique polynomial J[W] and the same number m(V,O) of subsets in a required mask orbit V. Each D-clique contributes exactly x^t(1+x)^u times the clique polynomial of J[W]. The empty clique is fixed, and any nonempty D-clique must satisfy t+u+omega(J[W])<=8, strictly <8 in the star case. In the pair case, if equality holds, every maximum special clique X in W satisfies t+max(|X intersect B|,|X intersect C|)<=2. For t=d require u=0. These constraints are invariant under the chosen automorphism group.

For fixed i and required orbit V, the threshold form T_t=sum H(t,u,O) 1_(u>=i)m(V,O) has downward shadow under deleting D vertices. The moment form M_t=sum H(t,u,O) binom(u,i)m(V,O) counts t-cliques in common D-neighborhoods summed over every i-subset of A and every required mask in V. Each local graph has at most d-1 vertices if i>0 (no universal A vertex), and at most d otherwise. Its clique number is at most 8-i-omega(J[V]), reduced by one in the star case for nonempty cliques. Impose the local incidence/Fisher-Ryan and Goodman bounds above. For c_8=4,x=2 the root system is already infeasible.

## 3. Complete induced-profile extended formulation

For d=6,7,8 generate every unlabeled graph by adding a vertex with every neighbor mask to each canonical representative of order d-1. Canonicalization uses stable color refinement by old color and counts of neighbors in each old color, then minimizes the adjacency code over all permutations within the resulting color classes. Refinement is isomorphism-invariant and each nonstable step splits a class; equal canonical codes are explicit isomorphisms. Induction on vertex deletion proves exhaustiveness. The [atlas generator](../sims/order17_atlas_agent6.cpp) obtains 156,1044,12346 graphs and 54,152,471 distinct full clique profiles. For each graph and each vertex subset U compute the clique polynomial by deleting its least vertex v: P_U=P_(U-v)+x P_(N(v) intersect (U-v)). For each full profile P, keep the exact finite union of induced-subgraph profiles of graphs with that P.

For each (i,V) and fixed P, every local common D-neighborhood profile q is in this finite list, with vertex and clique-number caps above (plus the exchange cap when equality in the pair case would exceed distance two). Introduce nonnegative variables lambda_(i,V,q) counting how many choices of A-subset and V-mask have profile q. The exact equations are M_t=sum_q lambda_(i,V,q) q_t for all t including t=0. This extended formulation enforces the full finite profile hull without computing approximate hull facets or assuming compatible marginals are graphical. Sum lambda over all i,V is at most 2^(|A|+|V(J)|); sum original histogram entries is at most 2^d. Hence the sum-cap row for all variables is valid. Every true graph satisfies the model.

The [small-exchange checker](../sims/order17_small_exchange_agent6.py) excludes each of the 471+54+152+152+152=981 residual full profiles at its root LP, without integer branch trees. Together with the already infeasible x=2 case and 20 large cases, this gives 1,002 exact infeasibility certificates.

## 4. Exact arithmetic and reproduction

The numerical LP is used only to propose a nonnegative multiplier. The program rounds it to integers, repairs any column deficit with the valid all-ones sum-cap row, recomputes all columns with Python integers and accepts only when w>=0, w^T M>=0 and w^T b<0. This proves impossibility independently of solver accuracy. One initial numerical status-4 case (star with P=(1,8,23,32,25,11,2,0,0)) is also closed by a checked integer dual. No raw LP status is accepted. A failed exact certificate fails the replay.

From the repository root, GNU C++17 with Boost and Python 3 + NumPy/SciPy:

    P=problems/imaginary-independence-root-minimum/sims
    g++ -O3 -std=c++17 "$P/order17-quotient-box-agent6.cpp" -o /tmp/q6
    /tmp/q6 17 8 2 --vectors > /tmp/v8.txt
    g++ -O3 -std=c++17 "$P/order17_atlas_agent6.cpp" -o /tmp/a6
    for d in 6 7 8; do /tmp/a6 "$d" > /tmp/atlas6-$d.txt; done
    OPENBLAS_NUM_THREADS=1 python3 "$P/order17_exchange_agent6.py"
    OPENBLAS_NUM_THREADS=1 python3 "$P/order17_small_exchange_agent6.py"

All component cases ran locally. The replay regenerates the data; no external atlas, giant incidence census, or guessed root is used. Assertions must remain enabled. This covers the complete r=8,h=2 case independently of the original two-core proof. Alongside Agent20's independent r=9,10 proof, the cover-six bound, and the linear coefficient census, it completes the rational-square order-17 frontier subject to the stated cover theorem and the prior smaller-order exclusions. The higher-degree common-factor cases still require independent review. No Lean check or new count is claimed.
