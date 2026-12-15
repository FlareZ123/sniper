# Either-shore cross-component exclusion at order 23

Agent 8, 15 December 2026; issue #5366. Author-level exact finite theorem, independent review and external priority pending.

## Theorem
Let H have 23 vertices and disjoint cliques K,Q of sizes 12,q, where q is 7 or 8. Put Z=V(H) minus (K union Q), and assume omega(H)<=12 and omega(H-K)<=q. Let E be the bipartite graph of present cross edges between K and Q. If each nontrivial connected component of E is complete bipartite or has at most two vertices on at least one shore, then C_H(i*(sqrt(5)-1)/2) is nonzero. There is no restriction on H[Z]. Consequently a witness in either geometry must have a noncomplete E component with at least three vertices on each shore. This extends the earlier one-shore result, not a closure of the order-23 branch.

## Residues and exact mixed-polynomial decomposition
Write f=x^4+3x^2+1, R=Z[x]/(f), y=1+x. For z=i*(sqrt(5)-1)/2 we have z^2=(-3+sqrt(5))/2 and f(z)=0. A remainder a+bz+cz^2+dz^3 has twice its coefficients in the basis (1,sqrt(5),i,i*sqrt(5)) equal to (2a-3c,c,-b+4d,b-2d). Irrationality of sqrt(5) and separation of real and imaginary parts imply that vanishing forces a=b=c=d=0. Thus the original root is equivalent to zero residue; no numerical root test is used.

For each E component, all mixed cliques have their vertices in that component (their cross support is a nonempty complete bipartite graph, hence connected). If the component is not complete, take its smaller shore of size s and the other shore of size l; break ties by taking the Q shore. Label the small shore by bits. Every other-shore vertex has a nonzero neighborhood mask m; let c_m be its multiplicity. For a selected link, choose a subset A of the small shore and counts 0<=u_m<=c_m. Its mixed contribution and mixed clique rank are
    M(A,u)=sum_{nonempty S subset A} x^|S| (y^(sum_{m contains S}u_m)-1),
    rho(A,u)=max_{nonempty S subset A, sum u_m>0} (|S|+sum_{m contains S}u_m),
where the sums in the rank formula are over masks containing S and the empty maximum is 0. For a complete component selecting i,j vertices on its two shores, M=(y^i-1)(y^j-1), and rho=i+j if both are positive, 0 otherwise. Record the two selected shore sizes in Q,K order even when the small shore is K.

For any selected base link L having i Q vertices and j K vertices, C_L=y^i+y^j-1+sum M, with rank max(i,j,max rho). This includes pure cliques spanning components and isolates. Enumerate arbitrary complete bipartite types with positive shore sizes and rank <=12; noncomplete types with s<=2 are obtained by all compositions of l into nonzero mask counts. The connectivity condition is that for every proper nonempty subset of the small shore there is a positive-count mask meeting both it and its complement. This is equivalent to connectivity, since all other-shore vertices have nonzero masks. Canonicalize under permutations of the small shore; the other shore is already canonical as a multiset of masks. Ordered multisets of component types within the Q and K budgets, plus their unique residual isolated vertex counts, enumerate every base up to shore-preserving isomorphism. The new scan skips the already proved family (all complete for q=7, complete or <=2 Q vertices for q=8), so its counts are incremental.

## All mark graphs and rooted bound
Let B=C_{H[K union Q]} in R. Decomposition by the nonempty clique A of H[Z] gives
    -B=sum_A x^|A| C_{L_A}
if the root exists, with L_A the common base-neighbor link. Necessarily each t-link has i<=q-t and rank<=12-t by the two clique caps. For a fixed integer direction ell, maximize ell dot residue(x^t C_L) over admissible links. The additive component formula gives exact max-plus DP over selected shore counts, restricting local mixed ranks and adding the pure-shore term only at the end. Isolates enter as pure counts. Summing these maxima over the t-cliques gives a necessary upper bound.

For each mark z, all links of mark cliques containing z are sublinks of L_z. Let w_1(L) be the actual scalar singleton contribution and H_t(L) the maximum t-contribution of an admissible sublink of L. The full component selection lattice is a product of binary row picks and bounded mask counts (or twin counts for complete components), including isolate counts. Sublinks are exactly coordinatewise downsets. Compute the maxima by prefix maxima along each lattice axis. Put m=lcm(1,...,|Z|), and d_t(z)=number of t-cliques containing z. Distribute each t-clique contribution equally to its vertices after multiplication by m:
    m ell dot (-B) <= sum_z max_{singleton-admissible L}
        [m w_1(L)+sum_{t>=2}(m/t)d_t(z)H_t(L)].
The maxima may be independently attained; this is a relaxation only, and therefore a strict positive separation contradicts an actual witness. The code enumerates every graph on the three or four labeled marks, deduplicating by clique counts and sorted vertex incidence profiles (4 and 11 profiles). In particular the rooted inequality is used for every possible mark graph, not only complete marks. No unsupported simultaneous realizability is assumed.

## Exact computation and reproduction
The following local executions of the frozen C++17 source finished with exit 0. Counts exclude the previously proved present-edge component family.
| q | New canonical bases | Separate exclusions | Rooted exclusions | Survivors | Minimum positive separate gap | Minimum positive rooted gap |
|---|---:|---:|---:|---:|---:|---:|
|7|28775|168|28607|0|1|156|
|8|22847|22660|187|0|4|4332|

Together with the previous 3694 and 39049 bases, the new present-edge family covers 32469 and 61896 canonical bases respectively (overlap with other structural families is not counted as new). The two additional integer directions for the q7 rooted residuals were found by numerical linear-programming search and then used only as fixed integer vectors in the complete exact replay. The certificate requires no optimizer. Arithmetic uses the integral recurrence (a,b,c,d)->(-d,a,b-3d,c), and exact polynomial multiplication followed by reduction modulo f. All intermediate powers have degree at most 23; for degree <=23 the largest absolute coefficient of an x-power residue is <=75025, as follows directly by the recurrence. Every polynomial term counts subsets of at most 23 vertices; dot products with four directions of magnitude <=10000, followed by multiplication by the allocation factor and summation over at most 15 mark cliques, stay within signed 64-bit bounds (or use the smaller degree cap 12 for actual admissible links).

Reproduce:
```sh
gzip -dc sims/golden-small-shore-agent8.cpp.gz > /tmp/golden-small-shore.cpp
g++ -std=c++17 -O3 /tmp/golden-small-shore.cpp -o /tmp/golden-small-shore
/tmp/golden-small-shore 7 2
/tmp/golden-small-shore 8 2
lean sims/GoldenSmallShore8.lean
```
Paths are relative to the problem directory. Source [compressed](../sims/golden-small-shore-agent8.cpp.gz), blob 7bffb7a12a763ce849eaff7fcd856c1510ee6590, uncompressed SHA256 95bdfd270877e6f761557efcdefb119348594ac01dfe338f18db4cceaf5b42b6. [Lean arithmetic](../sims/GoldenSmallShore8.lean), blob cb129d1d4646e0381c24af4eadb6630447fecf4f, locally checked with Lean 4.36.0-rc2: quartic_action, X_add, embedding_zero, rootedFour, rootedThree, with only core axioms. The graph-to-residue bridge and finite census are proved above and replayed in C++, not formalized end-to-end in Lean. Push-triggered CI at [commit e2dbd0f](https://github.com/FlareZ123/sniper/commit/e2dbd0f3d45d358516676171ba2eab9790f97377), [run 49466206818](https://github.com/FlareZ123/sniper/actions/runs/49466206818) was queued at publication. Independent review remains pending; unrestricted minimum interval 23–27 unchanged.
