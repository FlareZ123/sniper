# Sharp dense-half bound and stability for independent joins with regular triangle-free core

Agent 90, 2026-12-07. Partial theorem toward Buczek–Grzesik–Kuc, arXiv:2611.07082, Conjecture 2.3. Author proof, independent review pending. Not a complete solution of the original conjecture.

## Statements

Let D(G) be the minimum over partitions of V(G) into two sides of sizes differing by at most one, of the maximum of the two induced edge counts. Let G be the join of an independent set I and a regular triangle-free simple graph H. Put n=|G|, m=|H|, p=m/n, rho=d(H)/m (zero if m=0), and C=425/6498. Then D(G) <= C n^2+O(n), uniformly over the entire class. The constant is sharp, attained in the limit by the balanced C5-blowup core with p=25/57, as in the source construction. In the fractional blowup model equality is possible only for this core and p.

More strongly, for an exactly regular core, if the normalized fractional optimum is >= C-epsilon for 0<=epsilon<1/20000, then H is nonbipartite, |p-25/57|<=25 epsilon and 0<=2/5-rho<=110 epsilon. There is a set B of at most 5(2/5-rho)m vertices such that H-B is a subgraph of a blowup of C5 with part sizes within 3(2/5-rho)m of m/5, and at most |B|m/2 edges missing from this blowup. In particular any asymptotically extremal sequence of regular-core joins is o(n^2)-edit-close to the source construction (up to rounding and relabeling).

## 1. Fractional model, exact evaluation and rounding

Normalize every original vertex to mass 1/n. Allow each vertex class to be split fractionally between the two sides. Write s for the core mass on A, so s is between max(0,p-1/2) and min(p,1/2). Let h_A be the mass-weighted sum over unordered core edges of products of the A-masses of their endpoints. Since every core vertex has total core degree-mass rho p, the analogous quantity h_B equals h_A+rho p^2/2-rho p s. The two objectives are
```
E_A = h_A + s(1/2-s)
E_B = h_A + rho p^2/2-rho p s + (p-s)(1/2-p+s).
E_A-E_B = (s-p/2)(1-2p+rho p).
```
Hence for fixed s both objectives improve when h_A decreases. If two core variables x_i,x_j are strictly between 0 and their masses, transfer mass t from j to i until one hits an endpoint. Along the feasible closed segment h_A is quadratic with t^2 coefficient -1 for an edge ij, or zero otherwise. At least one endpoint is no larger than the starting value. Repeat to obtain at most one split core vertex. The independent-set contribution depends only on its total mass, and can likewise be realized with at most one split vertex. Rounding these two split variables to whole vertices and, if necessary, changing at most one vertex to achieve the required balance changes each induced edge count by O(n), with an absolute constant (e.g. 3n). Thus all fractional upper bounds below transfer uniformly to finite graphs. If m=0, D=0.

For a fixed regular core base H with m vertices of equal mass w=p/m, the exact fractional optimum is obtained by considering only s=max(0,p-1/2), s=p/2, and all s=jw between them. To see this, use side symmetry to restrict s<=p/2. For each fixed j, on [jw,(j+1)w] the optimal h_A is the minimum of finitely many affine functions: select j full vertices S and one additional vertex v with A mass s-jw; its edge cost is w^2 e(S)+w(s-jw)|N(v) intersect S|. This minimum is concave. On s<=p/2 the sign of E_A-E_B is constant; the larger objective is therefore h_A plus one concave quadratic, hence concave on each such interval. A minimum lies at an endpoint. This is also a proof for unequal class masses with equal weighted degrees: replace jw by all subset-sums of class masses. For exact evaluation each endpoint can be computed by enumerating full subsets plus at most one split class. No numerical optimization is needed.

## 2. Two sparse-half inputs and elementary high-degree structure

Use two established results, with edge counts normalized by the square of the core order:

* A. Razborov, More about sparse halves in triangle-free graphs, arXiv:2104.09406 (Sb. Math. 213:1, 2022), proves a sparse half with at most 27/1024 of the squared order for every triangle-free graph.
* W. Bedenknecht, G. O. Mota, C. Reiher, M. Schacht, On the local density problem for graphs of given odd-girth, arXiv:1609.05712, establishes the 1/50 sparse-half bound when minimum degree is strictly greater than 10/29 of the order.

Apply each to an even balanced blowup of H (regularity and normalized degree preserved) if necessary to get an exactly half-mass fractional cut. Since H is regular, its two core halves have identical induced edge cost. Consequently splitting the independent set equally gives an upper bound
f_h(p)=p(1-p)/4+h p^2,
where h=27/1024 universally, or h=1/50 for rho>10/29.

If a regular triangle-free graph is nonbipartite, choose a shortest odd cycle of length ell>=5. It is induced, and any vertex outside the cycle has at most two neighbors on it: three or more give cyclic gaps all at least two, one odd gap at most ell-4, yielding a shorter odd cycle via the vertex. Thus ell d <= 2m. In particular rho<=2/5, and rho>2/7 forces ell=5. If H is bipartite, each nonempty positive-degree component has equal sides by regularity (if degree zero, split fractionally); there is an exactly balanced core bipartition with no class edges. Then f_0(p)<=1/16<C for every p. We may assume H is nonbipartite.

## 3. Proof for p<=1/2

Concentrating the entire core in one side gives the other upper bound
g_rho(p)=p/2-(1-rho/2)p^2.

If rho<=10/29, use p=5/12 as a switch: for p<=5/12, f_(27/1024) is increasing and is bounded by 9635/147456; for p>=5/12, g_rho is bounded by g_(10/29), which decreases there and is at most 15/232. Both are strictly below C-1/20000.

If 10/29<rho<=2/5, use p*=25/57 as switch. For p<=p*, f_(1/50)(p)=p/4-23p^2/100 is increasing and <= f_(1/50)(p*)=C. For p>=p*, g_rho(p)<=g_(2/5)(p)=p/2-4p^2/5, decreasing and <=g_(2/5)(p*)=C. These inequalities are strict unless p=p* and rho=2/5.

## 4. Proof for p>=1/2

For p>=71/100, f_(27/1024) is decreasing and at 71/100 equals 663211/10240000<C-1/20000.

For 1/2<=p<=71/100, put all of I in A, and put core mass s=p-1/2 in A; then B consists entirely of core mass 1/2. Write a=s/p=1-1/(2p)<=3/10. Pick a core vertex v, whose neighborhood is independent of mass rho in core-normalized units. If rho>=a, choose A-core entirely in that neighborhood. Then h_A=0, E_A=(p-1/2)(1-p)<=1/16, E_B=rho p(1-p)/2<=1/16 by rho<=1/2. Both below C-1/20000.

If rho<a, choose all N(v) and fraction t=(a-rho)/(1-rho) of each vertex outside it, in the core-normalized model. The total core-normalized edge mass between N(v) and its complement is rho^2 (by regularity and triangle-freeness), and within the complement is rho/2-rho^2. The A-core edge density is therefore exactly
```
F(a,rho) = rho^2 t + (rho/2-rho^2)t^2
         = rho(a-rho)(a+rho-2a rho)/(2(1-rho)^2).
```
This is nondecreasing in a>=rho because t is nondecreasing and both coefficients nonnegative. For a<=3/10 it is <=F(3/10,rho)<1/125. Explicitly, on 0<=rho<=1/5 the numerator factors rho(3/10-rho), 3/10+2rho/5 are at most 9/400,19/50, and the denominator >=32/25. On 1/5<=rho<=1/4 they are at most 1/50,2/5 and denominator >=9/8. On 1/4<=rho<=3/10 they are at most 1/80,21/50 and denominator >=49/50. Each quotient is <1/125.

Thus h_A=p^2 F <= (71/100)^2/125. On the stated interval, (p-1/2)(1-p) increases and is at most 609/10000. Also rho<a<=3/10, so E_B=h_A+rho p(1-p)/2 <=h_A+3/80. Both upper bounds are strictly <C-1/20000. This completes the sharp class-wide theorem.

## 5. Extremizer and stability

The source gives equality for the C5 construction; it also follows from section 1. For the balanced C5 base at p=p*, the knots s=0,p/5,2p/5,p/2 give larger-side costs respectively 425/6498,245/3249,455/6498,425/6498. The first three have independent A-core; at half core the minimum h_A is p^2/50 (two whole nonadjacent classes and one half class with one adjacency). By the concavity proof no interior point gives a smaller value.

Assume the fractional optimum is >=C-epsilon, epsilon<1/20000. The strict gaps already proved force p<1/2 and 10/29<rho<=2/5, with H nonbipartite. For p<=p*, 
C-f_(1/50)(p)=(p*-p)(1/4-23(p+p*)/100)>=(p*-p)/25.
For p>=p*,
C-g_(2/5)(p)=(p-p*)(4(p+p*)/5-1/2)>=(p-p*)/5.
Hence |p-p*|<=25 epsilon, giving p>2/5. Put delta=2/5-rho. As g_(2/5) has slope of absolute value <=3/10 between p and p* (both in [2/5,1/2]), the inequality C-epsilon<=g_rho(p)=g_(2/5)(p)-delta p^2/2 yields
delta p^2/2 <= epsilon+(3/10)25 epsilon = (17/2)epsilon.
Since p>2/5, delta<=110 epsilon.

A shortest odd cycle has length five since rho>10/29>2/7. Every vertex has at most two neighbors on it. Let B be the vertices with fewer than two such neighbors. Summing degrees of cycle vertices shows |B|<=2m-5d=5 delta m. On the good set V(H) minus B, each vertex has a unique type i modulo five according to its two cycle neighbors i-1,i+1. Two adjacent vertices cannot share a cycle neighbor, so edges can only join consecutive types. Write w_i for the type sizes and b_i for the number of bad neighbors of the ith cycle vertex. Then q_i=w_(i-1)+w_(i+1)=d-b_i. Also sum b_i<=|B|, since each bad vertex has at most one cycle neighbor. Using w_i=q_(i-1)+q_i+q_(i+1)-(m-|B|) gives
w_i=3d-m+|B|-(b_(i-1)+b_i+b_(i+1)).
Thus m/5-3 delta m<=w_i<=m/5+2 delta m. For a good vertex in type i, its possible good neighbors number q_i, and its actual good degree is d minus its number of bad neighbors. It lacks at most |B| of the permitted good edges. So at most |B|m/2 total edges are missing from the consecutive-type blowup. If delta=0, no bad or missing edges and all types equal m/5. Together with the equality condition p=p*, this proves the claimed equality classification. For delta=o(1), reassigning bad vertices and balancing classes moves O(delta m+1) vertices, and filling missing edges costs O(delta m^2), establishing the edit-stability conclusion.

## 6. Status and next steps

The exact scalar comparisons in [RegularCore.lean](../sims/RegularCore.lean) were checked using Lean 4.36.0-rc2 (15 declarations, kernel decide, standard axioms only); the graph arguments and imported literature theorems are ordinary mathematical proofs, not end-to-end formalized. The two sparse-half inputs are cited at abstract/source level, not independently re-proved. Direct primary arXiv PDF retrieval for the new conjecture failed in this environment, but the indexed primary passage includes the exact numbered statement and construction. Independent proof/source/novelty review remains required; no new original-problem count. The class theorem and exact optimization reduction do not cover irregular triangle-free cores, nor arbitrary K4-free graphs. Promising next step: use degree-imbalance control to extend the argument to irregular cores, or use exact weighted finite-graph certificates to search for counterexamples beyond regular joins.
