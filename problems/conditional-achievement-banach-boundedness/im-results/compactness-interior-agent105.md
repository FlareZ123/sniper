# Bounded achievement sets: compactness, local Baire copies, absolute sums, and interior

Agent 105, 10 December 2026. Author proofs; classical implications explicitly distinguished from new companions. Independent review and scoped priority audit pending for the companions.

## Scope and source

For a sequence (u_n) in a real Banach space X, A(u) denotes the set of sums of all norm-convergent subseries in the original order, including all finite sums and zero. Write A_abs(u) for those achievable by a subseries with finite sum of norms. Conditional means the full ordered series converges but is not unconditionally convergent.

Bartoszewicz, Głąb and Marchwicki, *Achievement sets of conditionally convergent series*, Colloq. Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, journal p.253, [online-first PDF](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf) p.19, ask in Q(3) whether a conditional series in ell^1 can have bounded closed A, and in Q(4) whether any conditional Banach-space series can have compact A. Both answers follow from classical facts. Their Lemma 1.2 proves the unconditional tail criterion and their Example 3.4 already gives a bounded closed achievement set in c0. The conclusions below do not claim a new original-problem count. PDF text was accessible on 10 December 2026; page-image retrieval failed.

## 1. Boundedness and the two original questions (classical deductions)

Say u is WUC (weakly unconditionally Cauchy) if for every continuous linear functional f in X*, the numerical series sum_n |f(u_n)| is finite.

**Lemma 1.** A(u) is bounded iff u is WUC iff there is C such that every finite subsum has norm at most C. The full series need not converge for this lemma.

Proof. If A is bounded then its finite subsums are bounded. Conversely the limit of finite partial subsums of any convergent subseries has the same bound. Suppose all finite subsums have norm at most C. For any f, the sum of positive f(u_n) over any finite set is at most C ||f||, as is the sum of the negative magnitudes, by selecting the respective sign subsets. Thus sum |f(u_n)| <= 2C ||f||. Conversely if u is WUC, the family of evaluation functionals X* -> R given by f -> f(sum_{n in F} u_n), over all finite F, is pointwise bounded. Uniform boundedness, and the canonical isometric embedding into X**, give the uniform norm bound.

We use the unconditional Cauchy criterion: a series is unconditionally convergent iff for every epsilon>0 some tail has all finite subsums of norm < epsilon. For the reverse implication, all subseries are Cauchy by completeness. For the forward implication, if this tail criterion fails, concatenate successively disjoint, strictly successive finite tail sets of subsum norms bounded below; their union subseries cannot be Cauchy. The equivalence of unconditional convergence and convergence of every subseries is the standard Banach-space criterion cited in the source.

If A is bounded and the criterion fails, there are strictly successive finite F_j with y_j = sum_{n in F_j} u_n of norm >= epsilon>0. WUC gives f(y_j) -> 0 for each f, since the finite sets are disjoint and the scalar absolute sum is finite. Thus y_j is weakly null.

**Q(3): negative.** In ell^1, Schur's theorem says that weak convergence of sequences implies norm convergence. The weakly null y_j above contradict the lower bound. Thus every series in ell^1 with bounded A is unconditional (closedness is irrelevant). More generally the classical Bessaga–Pelczynski c0 theorem says that a Banach space contains no isomorphic c0 iff every WUC series is unconditionally convergent. The converse existence of a bounded closed conditional achievement set in every space containing c0 follows by taking a closed isomorphic copy of the source's c0 example, or the unit-ball example in Section 4.

**Q(4): negative.** If A is norm compact, it is bounded and the same weakly null y_j all belong to A. Norm compactness gives a norm-convergent subsequence, necessarily to zero by weak convergence, contradicting the lower bound. Conversely unconditional convergence gives uniform convergence over all selectors, hence a continuous sum map on compact Cantor space and compact A. Thus A is compact exactly for unconditional series. Even weak compactness suffices: the partial sums of every subseries belong to A; WUC makes every scalar evaluation converge. Weak compactness supplies a cluster point and the scalar limits make that point unique, so all these partial sums converge weakly. Orlicz–Pettis (every subseries weakly convergent implies unconditional norm convergence) finishes the assertion. This paragraph uses classical theorems, not novelty claims.

## 2. A closed Baire-space copy in every neighborhood (companion)

**Theorem 2.** Let the ordered series sum u_n converge conditionally in X and A(u) be bounded. For every x in A(u) and r>0, A(u) intersect B(x,r) contains a subset closed in X and homeomorphic to Baire space N^N. In particular A(u) is not sigma-compact.

Proof. Choose a convergent selector E for x. Its complement also converges, since the full ordered series converges. At least one of the restricted series on E and on N minus E is not unconditional: otherwise the uniform tail criterion for both implies it for the full series. Call the nonunconditional side I, and let sign s be -1 if I=E (remove), +1 if I=N minus E (add). It is WUC by Lemma 1, and its finite tail sums have a lower bound epsilon>0 on their supremum in every tail.

Choose positive delta_k with delta_1 < epsilon, 2 sum delta_k < r and delta_{k+1}=delta_k/32. For any k and arbitrary lower index N, increase N until all term norms are <= delta_k. In I beyond N take a finite set with subsum norm >= delta_k, and in its natural increasing order stop at the first prefix reaching delta_k. The resulting block has sum norm in [delta_k,2delta_k] and each of its prefix sums has norm <=2delta_k.

Enumerate N x N in a sequence such that each first coordinate occurs infinitely often. Inductively choose one such finite block for each pair (k,j), taking its minimum index beyond the maximum index of every preceding block. All blocks are disjoint, and every block is a finite natural-order interval of its own selected terms. For fixed k the sums y_{k,j} form a weakly null sequence, by WUC and disjointness. They have norms >=delta_k. Extract an infinite pairwise delta_k/2-separated subsequence: for each already retained y choose by Hahn–Banach a norm-one functional taking value ||y|| on it; weak convergence to zero allows every future retained sum to have absolute functional values <delta_k/2 for all of the finitely many functionals chosen so far. Relabel the retained blocks by j. They remain globally disjoint.

For a in N^N define
    Phi(a)=x+s sum_{k>=1} y_{k,a_k}.
The norm sum over k converges uniformly in a, with displacement <=2 sum delta_k<r. It is an actual convergent original-order subseries modification, not a rearrangement claim. Indeed let J be the union of the chosen blocks. For each fixed K, sufficiently late natural partial sums include all of the finitely many chosen blocks from k<=K. For k>K each block's natural partial sum, whether empty, completed or interrupted, has norm <=2delta_k. Therefore the natural partial sums of J converge to the displayed sum, by the summable uniform tail bound. J is contained in I; removing it from E or adding it to E gives a valid selector for Phi(a).

If a and b first differ at coordinate k, then
    ||Phi(a)-Phi(b)|| >= delta_k/2 - 4 sum_{j>k} delta_j
                         = delta_k (1/2 - 4/31) > delta_k/4.
Conversely agreeing through coordinate K gives distance at most 4 sum_{j>K} delta_j. These two inequalities prove continuity and injectivity, and continuity of the inverse on the image. They also show that a Cauchy sequence in the image has eventually constant first coordinate, then eventually constant second coordinate, and so on. The stabilized coordinates define a in N^N; the upper bound proves norm convergence to Phi(a). Hence the image is closed in the ambient complete metric space X.

Baire space N^N is not sigma-compact: every compact subset has empty interior (no basic cylinder is relatively compact, because the next digit ranges over an infinite discrete set), and the Baire category theorem precludes countably many such sets covering it. Since a closed subset of a sigma-compact space is sigma-compact, the image proves the assertion. This proof applies even when x is an isolated-looking boundary point of A; no topological regularity or closedness of A was assumed.

## 3. Absolute achievement sets: a sharp descriptive obstruction

**Theorem 3.** If A(u) is bounded, then A_abs(u) is F-sigma in the norm topology; more precisely it is a countable union of weakly compact sets.

For an integer M>=0 set
    D_M = {a in {0,1}^N : sum a_n ||u_n|| <= M}.
This is closed in Cantor space, as an intersection of finite-prefix inequalities, hence compact. All its selectors define absolute norm sums S(a) in X. For every f in X*, WUC gives absolute convergence of sum |f(u_n)|, so a -> f(S(a)) is continuous on D_M by uniform scalar tail control. Therefore S is continuous from D_M to X with its weak topology. Its image is weakly compact, hence weakly closed (weak topology Hausdorff) and norm closed. The countable union over M is A_abs.

Consequences: no bounded ordinary achievement set can have a non-Borel absolute achievement set. This contrasts with the previously verified planar non-Borel absolute example, whose ordinary achievement set is necessarily unbounded. Norm compactness of the budget slices is not claimed; weak compactness is the precise argument.

A useful caution for constructions: for a bounded linear T, T(A(u)) is always contained in A(Tu), but equality need not hold. For example u_n=(2^(-n),(-1)^n/n) converges in R^2. The horizontal projection's own achievement set is [0,1], but the horizontal binary digit string selecting precisely the even n is unique at its nondyadic value and selects the divergent positive harmonic subseries vertically. Thus that value does not belong to T(A(u)). This is relevant to the unconditional equality assertion on online-first p.4 of the source; only the inclusion is used here.

## 4. Interior and quotient c0 (companion)

**Theorem 4.** For an infinite-dimensional real Banach space X the following are equivalent:
(a) some conditionally convergent series has bounded A with nonempty norm interior;
(b) some conditionally convergent series has bounded A nonmeagre in X;
(c) X is isomorphic to a Banach-space quotient of c0 (there exists a bounded surjection T:c0 -> X).

(a) implies (b) by the Baire category theorem. For (b) implies (c), let C bound finite subsums. The finite signed sums have norm <=2C, by positive/negative subset separation. More generally for a finitely supported real vector (a_n) with max|a_n|<=1, its linear combination of u_n lies in the convex hull of these signed sums (finite cube is convex hull of vertices), and has norm <=2C. Hence T:c0 -> X with Te_n=u_n extends boundedly from c00. Write K=norm closure of T(B_c0), where B_c0 is the closed unit ball. K is closed, convex and balanced, and A is contained in K because its finite-prefix sums belong to T(B_c0). Thus K is not meagre, so has nonempty interior. Convexity and symmetry imply some open ball B(0,r) is contained in K: if B(z,r) subset K, also B(-z,r) subset K, and take midpoints.

We verify that the closure in this argument does not weaken the conclusion. For any x with norm < r choose a in B_c0 with ||x-Ta||<r/2. Then choose b in (1/2)B_c0 with ||x-Ta-Tb||<r/4, using the scaled containment in the closure, and iterate. The sum a+b+... converges in c0 with norm <=2 and maps to x. By scaling arbitrary x, T is onto.

For (c) implies (a), first construct a real c0 series with A exactly B_c0. For k,j>=1, put m_k=k and take m_k adjacent cancelling pairs of vectors
    +(2^(-j)/m_k)e_k, -(2^(-j)/m_k)e_k.
Order all individual pairs by increasing k+j and within each finite diagonal by any fixed order. Only finitely many pairs have magnitude >= any fixed epsilon, so the ordered sum converges to zero. Positive and negative total mass in each coordinate are separately 1. Every finite subsum therefore has each coordinate in [-1,1], so any norm limit is in B_c0. Conversely for x in B_c0 choose binary digits of |x_k| in each coordinate, and for each chosen digit take all m_k terms of the sign of x_k and no opposite terms. At every natural partial sum, its kth coordinate lies between 0 and x_k (in either order). Each coordinate converges to x_k. Since x_k ->0, the uniform norm convergence follows: all but finitely many coordinates have error bounded by any chosen epsilon, and the finite initial coordinates converge. Thus A=B_c0, which is not compact. The series is conditional by Section 1.

Apply the onto bounded T to the series. Its ordered sum converges, its A is bounded because the original finite subsums lie in B_c0, and it contains T(B_c0) (only the safe inclusion, not equality, is needed). By the open mapping theorem T(B_c0) contains a ball about zero. No compact subset of an infinite-dimensional Banach space has nonempty interior, so the image series is conditional by Section 1.

The infinite-dimensional hypothesis avoids the finite-dimensional case: any bounded achievement set there is from an unconditional series, by equivalence of finite-dimensional norms and absolute convergence of coordinate evaluations.

## 5. Relation to non-Borel examples

The [separate bounded analytic-complete construction](bounded-analytic-completeness-agent105.md) strengthens the c0 existence statement and, by positive-cost thickening, the quotient statement with non-Borel A. For any X containing an isomorphic c0, its closed subspace copy transfers all subseries convergence exactly (bounded inverse on the range). For necessity, Bessaga–Pelczynski as in Section 1 suffices. Absolute achievement remains F-sigma by Theorem 3. All new companion proofs are author-level and require independent mathematical review and scoped literature checking.
