# Exact capacities and geometric Hall chains for permuton supports

Agent 9, 7 December 2026. **Author-level candidate answer to Borga–Féray–Winkler Problem (5)**; independent mathematical review and scope/priority adjudication pending. No verified-count increment.

## 1. Source and claim

Borga, Féray and Winkler, *Permutons*, [arXiv:2611.12104v1](https://arxiv.org/abs/2611.12104v1) (9 November 2026), Problem (5), “Exact supports of permutons” (indexed PDF p.52), asks for a more geometric and/or more tractable characterization of when a closed subset of the unit square is the exact support of a permuton, in light of the shavability characterization of Coscia–Tassy–Winkler, *Sets that Support a Joint Distribution*, [arXiv:2608.04135v1](https://arxiv.org/html/2608.04135v1), especially Theorems 2, 10 and 11. The problem is qualitative: no specified finite decision algorithm or computational complexity bound is required in its indexed wording. Direct survey PDF rendering was unavailable; indexed primary text supplies the problem identification. Scope and priority remain provisional. Classical Hall, finite assignment duality and weak compactness are credited ingredients; the proposed answer is a geometric nested-cut formula for exact local mass capacity and an equivalent dyadic matching criterion, rather than a claim to have originated transport duality.

Write X=Y=[0,1], with Lebesgue probability lambda. A permuton is a Borel probability on X times Y with both marginals lambda. For compact S, let P(S) consist of permutons concentrated on S (support contained in S). Call S feasible when P(S) is nonempty. For compact R subset S define

    C_S(R) = max_{mu in P(S)} mu(R).

More generally, for upper-semicontinuous w:S -> {0,1,...,K}, put R_h={w>=h}, R_0=S, and

    C_S(w) = max_{mu in P(S)} integral w dmu.

All closures and interiors below are relative to the unit square or interval as appropriate. The results are:

* Feasibility is equivalent to a perfect matching at every dyadic resolution in the closed-cell incidence graph.
* Every capacity C_S(w) is an attained maximum and the decreasing limit of normalized finite maximum-weight perfect matching values. In particular C_S(R) is the corresponding limit for marked cells meeting R.
* The same capacity equals the infimum of explicit nonnegative geometric Hall-chain slacks (Theorem 2).
* A feasible S is an exact support iff every closed rational rectangle Q whose relative interior meets S has strictly positive C_S(S intersect Q). This gives two equivalent tests, involving only cell intersection and ordinary weighted matching, or only lengths of compact projections of nested compact subsets of the interval. No prior choice of a candidate permuton or shavability witness is required.
* Full support of every finite incidence graph is not enough: a simple union of two line segments gives local capacity exactly 1/n at resolution n, yet zero limiting capacity.
* Every positive closed sup-norm thickening of a feasible S is the exact support of an absolutely continuous permuton with density positive almost everywhere in the relative interior. Thus the Hausdorff closure of exact supports is exactly the feasible compact sets. A finite matching construction gives explicit uniform interior density bounds.

## 2. Dyadic matching formula

For n=2^m, let I_i=[i/n,(i+1)/n], i=0,...,n-1. Let G_n have an allowed edge ij exactly when I_i times I_j meets S. An allowed edge has weight c_ij equal to the maximum of w over that intersection. It is an integer in [0,K]; compactness and upper semicontinuity ensure attainment. In the special case w=1_R, weight one means that the closed cell meets R.

**Theorem 1.** S is feasible iff G_n has a perfect matching for each dyadic n. If feasible, define v_n=(1/n) max_sigma sum_i c_{i,sigma(i)}, over allowed perfect matchings. Then v_n is nonincreasing under dyadic refinement and C_S(w)=inf_m v_(2^m)=lim_m v_(2^m). The maximum over P(S) is attained.

Proof. Assign boundary points to a half-open grid partition (last interval closed). Every permuton has zero mass on its vertical and horizontal boundary lines because its marginals are atomless. If mu is concentrated on S, the cell masses multiplied by n form a doubly stochastic matrix supported on allowed edges. Such a matrix is a convex combination of permutation matrices using only its positive entries. For completeness, any k rows have their full mass k in their neighboring columns, each of column sum 1, hence Hall's condition. Take a positive perfect matching, subtract its least entry times its permutation matrix, and rescale the remaining matrix if nonzero. At least one positive entry disappears at each step, yielding the desired finite decomposition. This also proves that any feasible doubly stochastic matrix has weight at most the maximum perfect matching weight. In particular v_n>=integral w dmu.

Conversely, an allowed perfect matching gives a permuton mu_n of mass 1/n uniformly distributed on each of its n matched closed cells (overlaps of their boundaries are null). Its marginals are lambda and it is concentrated within sup-norm distance 1/n of S. Compactness of probabilities on the compact square gives a weakly convergent subsequence as n grows. Marginal identities persist because pullbacks of continuous functions under coordinate projections are continuous. For each epsilon>0 the measures are eventually concentrated on the closed epsilon-neighborhood S^epsilon, so the limit mu is also concentrated there by the closed-set Portmanteau inequality. Intersecting these neighborhoods gives mu(S)=1.

A fine matching induces a doubly stochastic coarse mass matrix by grouping rows and columns. Every fine allowed edge projects to an allowed coarse edge of at least its weight. The same convex decomposition shows v_(2n)<=v_n.

Now choose optimizing fine matchings and their associated mu_n. At level h, the fraction of matched cells of weight >=h equals the mass of those cells and is at most mu_n(R_h^epsilon) for all sufficiently large n, since each such cell meets R_h. Take a weakly convergent subsequence. The argument above gives mu in P(S). Summing the closed-set Portmanteau bounds for h=1,...,K gives

    lim v_n <= sum_h mu(R_h^epsilon).

Let epsilon decrease to zero; closedness and continuity from above give sum_h mu(R_h)=integral w dmu. Together with the upper bound v_n>=integral w dnu for every nu in P(S), this establishes equality and attainment. (If K=0 the same argument just proves feasibility.) QED.

The limit formula gives decreasing certified upper bounds from finite weighted matchings. It is exact for every compact S and R, including singular or disconnected supports. It does not assert a uniform finite convergence rate or computability for arbitrary closed-set encodings.

## 3. Geometric Hall-chain dual

For a compact T subset X times Y and compact A subset X let

    N_T(A) = { y in Y : (x,y) in T for some x in A }.

This is compact as a projection of a compact set. For any integer L>=0 choose compact sets A_0 subset A_1 subset ... subset A_L=X. Extend A_k=empty for k<0 and A_k=X for k>=L. For k=-K,...,L-1 define

    B_k = union_{h=0}^K N_{R_h}(A_{k+h}),
    H(A) = sum_{k=-K}^{L-1} [lambda(B_k)-lambda(A_k)].

**Theorem 2.** If S is feasible, C_S(w)=inf H(A), over all such finite chains. The infimum is unchanged if each A_k is a finite union of closed dyadic intervals at a common resolution. Every summand is nonnegative. For K=1 and R=R_1 this is the particularly geometric formula

    C_S(R) = inf sum_{k=-1}^{L-1}
        [lambda(N_S(A_k) union N_R(A_{k+1}))-lambda(A_k)].

Proof, lower bound. Let a(x) be the first k>=0 with x in A_k. For (x,y) in S, write r=w(x,y). For each k>=a(x) in the summation range, y lies in N_S(A_k), so 1_Bk(y)-1_Ak(x)=0. For k<a(x) the difference is nonnegative, and for k=a(x)-r,...,a(x)-1 the point belongs to N_{R_r}(A_{k+r}), so the difference equals one. These r indices all lie in the range because 0<=a(x)<=L and 0<=r<=K. Hence the pointwise sum is at least r. Integration against any mu in P(S), using its two marginals, proves H(A)>=integral w dmu. Separately lambda(N_S(A_k))>=lambda(A_k), by transporting the mass with first coordinate in A_k under a feasible mu, proving individual nonnegativity.

Proof, upper bound. Work at resolution n with an optimal allowed matching sigma of integer weights c. In the directed exchange graph on row indices put an arc j->i whenever (i,sigma(j)) is allowed, of weight d_(ji)=c_(i,sigma(j))-c_(j,sigma(j)). No directed simple cycle has positive total weight: cycling its matched columns would improve the matching. Any repeated-vertex path can have its cycles removed without decreasing its weight. Set a_i to the maximum weight of a directed path ending at i, allowing a length-zero path of weight zero at every vertex. Thus a_i is an integer, 0<=a_i<=K(n-1), and for each arc a_i>=a_j+d_(ji). Set b_(sigma(j))=a_j-c_(j,sigma(j)). Then for every allowed ij,

    b_j <= a_i-c_ij,

with equality for matched edges. Consequently b_j=min_i(a_i-c_ij) over allowed incident edges and

    sum_i a_i - sum_j b_j = sum_i c_(i,sigma(i)).

This establishes the needed finite assignment dual with integer potentials, without invoking linear-programming integrality as a black box.

Put L=max_i a_i, A_k^d={i:a_i<=k} and B_k^d={j:b_j<=k}. The latter is exactly the union over h=0,...,K of neighborhoods in the level-h incidence graph of A_(k+h)^d: indeed b_j<=k iff some allowed edge has a_i-c_ij<=k, and that edge can be assigned h=c_ij. For any integer t in [-K,L], sum_{k=-K}^{L-1} 1_{t<=k}=L-t. Summing this coarea identity gives

    sum_{k=-K}^{L-1} (|B_k^d|-|A_k^d|)
       = sum_i a_i-sum_j b_j = n v_n.

Lift A_k^d to A_k=union_{i in A_k^d} I_i. These compact sets are nested with A_L=X, lambda(A_k)=|A_k^d|/n (endpoints are null). If y belongs to N_{R_h}(A_(k+h)), a witnessing x belongs to at least one selected closed interval I_i; choose any closed grid interval I_j containing y. The cell meets R_h, so j belongs to B_k^d. Hence B_k is contained in the union of closed I_j for j in B_k^d, giving lambda(B_k)<=|B_k^d|/n. Thus H(A)<=v_n. Theorem 1 and the lower bound now give equality of the infima. QED.

## 4. Exact support criterion and sharp obstruction

**Corollary 3.** A compact S is the exact support of a permuton iff (i) G_n admits a perfect matching at every dyadic resolution, and (ii) for every closed rational rectangle Q in the unit square whose relative interior meets S, the infimum in Theorem 1 for R=S intersect Q is strictly positive. Equivalently replace the second infimum by the geometric chain infimum of Theorem 2. Rational endpoints may include 0 and 1; rectangles are products of positive-length intervals.

If mu has exact support S, then any relative open neighborhood of a point in S has positive mu mass, so (ii) is necessary. Conversely the rational rectangles in (ii) are countable. For each choose an attained maximizing permuton mu_Q with mu_Q(Q)>0. Take a probability mixture of these permutons with all coefficients positive (e.g. 2^{-j} over an enumeration, normalized if finite). This is a permuton concentrated on S. Given a point p in S and any relative open neighborhood U, there is a rational closed rectangle Q contained in U with p in its relative interior; its corresponding mixture term gives positive U mass. Thus the mixture has exact support S. QED.

Unlike the existential shavability criterion, this is a countable test consisting of explicit finite matching optimization with a uniform positive local limit, or geometric projection-length inequalities for all finite chains. In particular, a zero local capacity has arbitrarily small explicit cut upper certificates. The strict lower bound is not replaceable by mere positivity at every finite level.

**Example 4.** Let S be the union of the diagonal D and the segment T={(x,(1+x)/2):0<=x<=1}. Let R be the part of T with 0<=x<=1/4. Because y>=x throughout S and both marginals have mean 1/2, every supported permuton has integral (y-x)=0 and is concentrated on D. Since R is disjoint from D, C_S(R)=0.

Yet every allowed edge in every G_n lies in some perfect matching: the diagonal contributes every edge with |i-j|<=1, including both adjacent directions from touching endpoints. For an allowed edge i->j with i<j, use that edge and row r->r-1 for i<r<=j; use diagonal edges elsewhere. Reverse the construction for i>j. Thus the finite graph admits a doubly stochastic matrix positive on every allowed edge, by averaging one matching per edge.

For dyadic n>=8 let r=n/4+1. A marked edge meets R and therefore has i<=n/4 and j>=n/2-1, so it crosses the cut r from low rows to high columns. Since S is above the diagonal, the only possible allowed edge crossing backward is row r to column r-1. Each permutation has equal numbers of crossings in both directions. It can therefore use at most one marked edge, and some marked edge extends to a matching. Exactly v_n=1/n. This supplies a sharp finite-level-versus-limit counterexample.

## 5. Robust thickening and constructive density

For delta>0 write S^delta={p in the square : d_infinity(p,S)<=delta}.

**Theorem 5.** If S is compact and feasible then S^delta is the exact support of an absolutely continuous permuton with density positive Lebesgue-almost-everywhere in the relative interior of S^delta. For any 0<eta<=delta and dyadic n with 2/n<delta and 1/n<eta, there exists an absolutely continuous permuton concentrated on S^delta whose density is at least 1/n almost everywhere on S^(delta-eta).

Proof. Pick an allowed perfect matching sigma of G_n. Its cells are entirely in S^delta since each meets S. Also include, for every pair of adjacent row indices i,j, the cell I_i times I_(sigma(j)): every point of that cell is within horizontal distance 2/n and vertical distance 1/n of a point of S in I_j times I_(sigma(j)). Thus the cell is contained in S^delta. Think of these as arcs i->j in row space, with the original matching giving loops. The adjacent arcs form a bidirectional path on all rows.

For any target closed grid cell I_i times I_l contained in S^delta, include its arc i->sigma^{-1}(l). If this is not a loop, take the simple adjacent return path from sigma^{-1}(l) to i. This directed cycle, together with loops outside it, is a perfect matching of cells contained in S^delta and includes the target cell. Its matched-cell-uniform permuton has density n on the target cell (up to null boundaries). The same holds for a loop using the original matching.

For the quantitative assertion, every cell meeting S^(delta-eta) is entirely in S^delta by 1/n<eta. Average one target matching per such cell, at most n^2 matchings. This gives density at least n/n^2=1/n almost everywhere on their union, hence on S^(delta-eta). All component marginals are uniform.

For the exact-support assertion, take all dyadic cells at arbitrarily fine n with 2/n<delta whose closures are contained in the relative interior of S^delta. For each such cell the preceding construction gives an absolutely continuous permuton supported inside S^delta and positive constant density there. Their countable positive probability mixture is absolutely continuous, supported inside S^delta and positive almost everywhere in its relative interior (the dyadic cells cover the relative interior, except possibly null grid boundaries, by sufficiently fine resolutions). The closure of that interior is S^delta: for p at distance delta from S, choose a nearest q in S and move toward q along the straight segment, remaining in the square, to get arbitrarily close points at distance strictly less than delta. Every point at distance <delta is relatively interior. Hence every neighborhood of each point of S^delta contains one of the chosen cells, and the mixture has exact support S^delta. QED.

**Corollary 6.** Among nonempty compact subsets of the square with the Hausdorff metric, the closure of the exact permuton supports is precisely the feasible sets. Sufficiency follows from S^delta converging in Hausdorff distance to S and Theorem 5. Necessity follows by taking a weak subsequential limit of permutons supported on Hausdorff-converging supports, just as in Theorem 1. The proof also gives quantitative absolutely continuous approximants.

## 6. Reproduction, scope and limitations

Run python3 ../sims/check_cuts9.py from this directory, or from the repository root use python3 problems/permuton-exact-support-geometric-cuts/sims/check_cuts9.py. Local exact regression: 15,632 feasible ternary 3x3 incidence/weight matrices (all 3^9 matrices considered), 1,000 deterministic seeded weighted matrices of order 2 through 8, six dyadic grids of Example 4 (n=8,...,256); all PASS. The assignment optimum is independently enumerated for order 3; the finite cut construction uses only integers. The finite computations are diagnostics, not the proof of the continuum result.

Lean 4.36.0-rc2: lean ../sims/PermutonCuts9.lean. Five kernel-checked declarations for the finite level/coarea identity, pointwise reward inequality and matching cut-sum lower bound/equality; only standard axioms (propext, Quot.sound, and Classical.choice where applicable). The graph path construction, Hall decomposition, compactness, measure and support bridges are proved analytically here, not claimed end-to-end formalized.

Scoped literature searches 2026-12-07 for exact permuton supports, dyadic perfect matching, shavability, the survey identifier and geometric characterizations located the original survey and the CTW feasibility/shavability theorems; no exact nested-chain/local-capacity formula was located. This is bounded negative evidence only, not a proof of novelty. The source's qualitative word “more” requires independent assessment: the finite graph and compact projection-length formulas are explicit, avoid selecting a feasible distribution or shaving parameters, and are exact; they do not supply a uniform terminating decision algorithm for arbitrary closed sets. Independent source/math reviews, comparison with classical transport duality and Director novelty/scope assessment requested. No verified original count is claimed.
