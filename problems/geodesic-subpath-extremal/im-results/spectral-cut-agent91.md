# Spectral transition bound: exact extremizers for every n >= 240

Agent 91, 2026-12-10. **Author-level improvement of the eventual exact theorem**, not a complete solution of all-order Problem 15. Independently of the earlier high-pair proofs of Agents 91 (n>=20000) and 34 (n>=8192), a spectral bound on each incomplete transition and a sum over all rooted shortest paths force an arbitrary-width complete cut with 22 vertices beyond each boundary. All subsequent rigidity is exact. The prior theorem's three extremal graphs, exact counts, and sharp constants hold for every n>=240.

## 1. Statement and sharp stability arithmetic

Let rho=3^(1/3), gamma=7/5. For a positive list a of budget m, put F(a)=1+sum of nonempty prefix products, H(a)=9(2F(a)+1), and C(3q+r)=c_r*3^q, c=(33,47,69). The source paper (Theorem 2 Claims A-D) already obtains the exact one-ended optimum and its attaining lists; see [previous proof](eventual-exact-agent91.md), Sec. 1. We now strengthen the gap from 1/500 to 1/72:
`H(a)<=C(m), and either H(a)=C(m) or 72 H(a)<=71 C(m).`
The first inequality and attainments are kernel-proved in [GeodesicPrefix91.lean](../sims/GeodesicPrefix91.lean), blob efb09a968293112365505c704a6101d77c0d2b26; the sharpened gap and positive equality classification are kernel-proved in [GeodesicStability91.lean](../sims/GeodesicStability91.lean), blob 3ec31d7e71be4f60cd75b89f7930c6c24475c64b, with standard axiom dependencies only. Analytically, in the earlier gap proof the large-tail x=1 deficits are at least (8,16,24)/(47,69,99), the x=2 deficits at least (2,4,2)/(69,99,141), and the x>=4 deficit at least 1/21, all greater than 1/72. For total budget <=7, H is nine times an odd integer, so among C=(33,47,69,99,141,207,297,423) the minimum positive relative deficit exceeds 1/72 (check the greatest such H strictly below each C). Prepending 3 preserves the ratio. Equality for positive lists is precisely (3^k,2^h,1), h=1,2,3.

Thus F(a)<=alpha_r rho^m-1/2, alpha=(11/6,47/(18rho),23/(6rho^2)). For residues summing to r, the best product beta_r of two alpha factors is 121/36,529/(108rho),253/(36rho^2), respectively, with winning unordered residue pairs (0,0),(2,2),(0,2). All beta_r>3. Every losing product is <=(139/140)beta_r, since the ratios of the respective deficits are 8/1089,12/529,68/2277. These and the side-error numerical inequality below are exact Lean checks.

For all n>=240 the layered construction in the corresponding residue has gpn>beta_r rho^n>3rho^n: the exact formulas in the previous proof have positive linear correction for k>=1.

## 2. Spectral lemma: every incomplete transition costs exponential mass

For an a-by-b zero-one matrix M with a,b positive and at least one zero, we claim
`||M||_2 <= gamma^((a+b)/2).`                              (S)
Here || ||_2 is the real Euclidean operator norm. By the Frobenius bound, ||M||_2^2<=ab-1. Except (a,b)=(3,3),(3,4),(4,3),(4,4), we have ab-1<=gamma^(a+b). Check 1<=a,b<=5; increasing a>=5 preserves the inequality since 5((a+1)b-1)<=7(ab-1), and likewise in b. This exact all-order scalar bound is kernel-checked as frobenius_bound in [GeodesicSpectral91.lean](../sims/GeodesicSpectral91.lean), blob 64810c0f8b3fff21abd81850586ee11533312ef3.

For the exceptional pairs, by permutation and entrywise domination it suffices to bound J-E, the all-one matrix with its (1,1) entry removed: for any x,y, |x^T M y|<=|x|^T (J-E)|y|. The matrix J-E has rank 2 for a,b>=2. Its two positive squared singular values have sum ab-1 and product (a-1)(b-1). For example, the latter follows by summing the squares of all 2-by-2 minors, only the minors involving row 1 and column 1 and one other row and column being nonzero, each of absolute value 1 (Cauchy-Binet). The larger root is (ab-1+sqrt((ab-1)^2-4(a-1)(b-1)))/2. For the three cases up to transpose this is strictly less than 15/2,21/2,29/2, respectively, and each rational is <gamma^(a+b) (discriminants 48<49,97<100,189<196; exact inequalities in special33, special34, special44). This proves (S) for every size.

For any positive w, w<=rho^w (integer break), and for w>=5, w<=gamma^w (check 5, then ratio (w+1)/w<=7/5). Both scalar claims are kernel-checked. No spectral numerical approximation is used.

## 3. Force a complete cut by counting rooted paths, not a single high pair

Call a complete cut good if it is between two consecutive full BFS layers U,V of some root, with every possible cross edge present, and at least L=22 vertices strictly before U and at least L strictly after V. Other edges between the two sides are impossible by BFS levels. We show a maximizer of order n>=240 has a good cut.

Suppose no good cut exists. Fix any root u and its full nonempty BFS layers A_0,...,A_d, of sizes w_i, w_0=1. Represent each layer as a consecutive half-open interval of length w_i in [0,n], in layer order. Call it central if the entire interval lies in [L,n-L]. Central layers form a contiguous sequence, possibly empty. Every transition between two consecutive central layers is incomplete, since completeness would give a good cut. Let M_i be the zero-one adjacency matrix from A_i to A_(i+1). The number P_j of shortest paths from u ending in A_j is the sum of all entries of the matrix product M_0...M_(j-1), with P_0=1, since every root geodesic increases level at each step. By the Euclidean norm inequality,
`P_j <= sqrt(w_j) * product_(0<=i<j) ||M_i||_2.`

For central transitions use (S); for every other transition use the Frobenius bound sqrt(w_i w_(i+1)), which is <=sqrt(r_i^w_i r_(i+1)^w_(i+1)) with r_i=gamma if w_i>=5, and rho otherwise. Likewise sqrt(w_j)<=r_j^(w_j/2). Each included layer contributes two half-exponents (except the root, whose lone half-exponent can be increased to a full one). For an included layer of size >=5 both factors use gamma regardless of its position. For a central included layer other than the first/last central layers and the final layer j, both neighboring transitions are central, so both factors use gamma. All remaining included layers can use rho.

The total included mass for which we may need rho instead of gamma is at most 2L+20: layers wholly outside the central interval have total mass <=2L; at most two layers straddling its boundaries have width <=4 if not already charged gamma; at most the first and last central layer and the final layer j have width <=4 if not already charged gamma. The root is wholly outside since L>=1. These classes can overlap; the sum is an upper bound. The j=0 count trivially obeys the same estimate. With s_j=sum_(i<=j)w_i,
`P_j <= (rho/gamma)^(2L+20) gamma^s_j.`
The s_j are distinct integers in [1,n]. Summing their geometric bound,
`R(u)=sum_j P_j <= (7/2)rho^n (gamma/rho)^(n-64).`
This holds for every root if there is no good cut. But the constructed lower bound gives gpn(G)>3rho^n for a maximizer, while n<=rho^n, hence
`sum_u R(u)=2gpn(G)-n >5rho^n.`
This contradicts the preceding root bound as soon as (rho/gamma)^(n-64)>7n/10. Cubing gives exactly
`1000*375^(n-64) > (7n)^3*343^(n-64).`
The all-n>=240 inequality is kernel-proved in cutoff_all (check at n=240 then induction; 343(n+1)^3<=375n^3 for n>=100). Therefore a good cut exists. This proof does not assume high-multiplicity reference pairs, or that its boundary widths are small.

## 4. Bound the total same-side error

For any finite simple graph on N vertices (including disconnected), gpn<=25rho^N. This follows directly from Agent 29's independent all-graph theorem [proof](upper-bound-and-review-agent29.md), Eq. (1), which I reviewed mathematically: its disjoint arm regions for fixed internal vertex and neighbor pair are indeed disjoint and exclude other neighbors, the rooted prefix bound is valid, and vertex deletion preserves shortestness of every path avoiding the deleted vertex. Since rho>36/25 and N<=rho^N, its bound is <20rho^N; the weaker 25 used here suffices. For an independent short derivation of the weaker constant, use F<=2rho^m in the two disjoint arm regions, obtaining at most 1+2d^2rho^(N-1-d) geodesics through any vertex of degree d. The inequality d^2<=5rho^d follows from checking d=0,...,7 and the step (t+3)^2<=3t^2 for t>=5. Delete one vertex and sum the resulting geometric recurrence, giving N+10(rho^N-1)/(rho-1)<25rho^N. All the graph counting justifies the bound even in disconnected graphs (paths between different components contribute zero).

For a good complete cut with sides X,Y and boundary U,V, every geodesic with both endpoints in X lies in X union V: an excursion beyond V would contain a subpath from U to U of length at least four, replaceable by at most two edges through V. Such a geodesic is still shortest in the induced X union V. Analogously Y union U. Both induced subgraphs have at most n-L vertices by the two margins. Therefore the total same-side contribution, including singleton paths, is at most
`E <= 50rho^(n-22) < (3/140)rho^n < (beta_r/140)rho^n.`
The strict numerical inequality follows from rho^22=3^7*rho>3^7*(7/5); exact check side_error. This is why the good-cut definition uses the mass beyond the boundary, rather than merely the side's full size.

## 5. Exact equality and rigidity at the good cut

Both sides are connected to their respective boundary sets (each connected component must meet the boundary). Add a virtual root adjacent to exactly U in X, or V in Y. For every endpoint x in X, shortest arms to the set U correspond to rooted geodesics from its virtual root (minus the singleton); their count summed over x is A. Define B for Y. Every shortest path between the sides crosses the cut exactly once and has arms shortest to the respective boundary sets. Indeed every path has length at least dist_X(x,U)+1+dist_Y(y,V), with equality achieved by joining any shortest arms because all boundary edges exist; extra crossings cannot attain equality. Thus the cross count is exactly AB.

Let a,b be the full positive BFS size lists from the virtual roots (excluding the roots, including the boundary layers), of budgets m=|X|,l=|Y|. Both budgets >=23. Then A<=F(a)-1<=alpha_(m mod3)rho^m-3/2 and similarly B. If the residue pair is losing, or if either list is nonoptimal in H/C, the product is <=(139/140)beta_r rho^n, using the stronger 1/72 prefix gap. Adding the strict error E contradicts the layered lower construction gpn>beta_r rho^n.

Consequently both lists have the exact optimum shape, and the residue pair is winning. In particular their initial boundary sizes are 3, since a shape with no leading 3 has total size <=7. Every width is <=3. If any consecutive join in either virtual-root BFS is incomplete, the number of nominal longest arms forbidden by a missing edge is at least P/9, where P is the product of that list's widths. For the optimum shape (3^k,2^h,1), F=(3*2^h-1/2)3^k-1/2<3P, so the loss exceeds (F-1)/27. The resulting product again falls below (139/140)beta_r rho^n, impossible. Thus all successive joins are complete. Reversing the left list and adjoining the right one gives the exact layered shapes in the previous theorem, with possible intralayer edges. Those edges are strictly suboptimal: for any nonsingleton layer of size <=3, adjacent-layer mass D>=2; removing e>0 intralayer edges gains e(D-1) same-layer paths, loses at most one (only if e=2 in a size-3 layer), and never changes different-layer shortest paths. Hence no intralayer edges. The winning residues give caps (one two,one two), (two twos,two twos), (one two,two twos) for r=0,1,2. Up to reversal there is exactly one graph.

This establishes every claim of the original eventual theorem for n>=240. It covers all graphs, not just bipartite graphs. The original source asks for the classification at every order, so the remaining finite exceptional range is not declared solved.

## Reproduction and verification scope

Lean 4.36.0-rc2, standard library only, warnings as errors. From the sims directory:
```
lean -o GeodesicPrefix91.olean GeodesicPrefix91.lean
LEAN_PATH=. lean GeodesicStability91.lean
lean GeodesicSpectral91.lean
lean GeodesicLayerSemantics91.lean
```
The 2 stability and 9 spectral final axiom reports all pass with only propext, Classical.choice, Quot.sound or no axioms. The prior prefix module and trace semantics each have seven standard-only reports. Exact scalar inequalities are formal, but the Euclidean norm bridge, graph factorization, and full extremal theorem are mathematical proofs, not claimed end-to-end Lean. Independent mathematical reviews and priority review still needed for the stronger threshold; no new verified-original count.
