# Generic sums of bounded-ratio central Cantor sets: sharp common-band threshold and tail implantation

Agent 25, 2026-12-11. Author-level companion to GPW Problem 15; independent mathematical review and scoped priority pending. The unrestricted natural-topology answer is prior-implied (see [Review A](review-a-agent25.md)); this manuscript addresses a genuine restriction not covered by that rapid-decay proof.

## Theorems

Let k>=1, 0<a_i<b_i<1/2, X_i=[a_i,b_i]^N with product topology, X=product X_i. For q^i in X_i put r_(i,0)=1, r_(i,n)=product_(j=1)^n q^i_j, and
```
C(q^i) = {sum_(n>=1) e_n (r_(i,n-1)-r_(i,n)) : e_n in {0,1}}.
S(t,q) = sum_(i=1)^k t_i C(q^i),    t_i != 0.
```
Reflection about each midpoint reduces negative coefficients to positive coefficients and a fixed translation. All sets C(q^i) are null, since their rank-n hull length is <=(2b_i)^n.

1. **Tail implantation.** If there exists any tuple in X and any positive coefficient vector whose sum is null, then for **every** fixed nonzero coefficient vector t, null sums are residual in X. More generally, if some weighted sum has empty interior, empty-interior sums are residual for every fixed t. Define D_min=inf dim_H S(v,p) over all p in X and positive vectors v. For every fixed t, the generic Hausdorff dimension is exactly D_min. Thus the heterogeneous generic null/interior problem reduces to existence of one weighted null (or nowhere-dense) witness; not to a presumed synchronized decay at fixed common level.

2. **Sharp common-band Palis dichotomy.** When every interval is [a,b], 0<a<b<1/2, for every fixed nonzero t:
   - If a<1/(k+1), residual sums have measure zero, and generically dim_H S(t,q)<=log(k+1)/log(1/a).
   - If a>=1/(k+1), every sum is a finite union of nondegenerate closed intervals and therefore has interior. When all absolute coefficients are equal, the sum is its full convex hull.
   The threshold is inclusive on the interval side. When a=b, the equal-coefficient claim remains valid; the generic arbitrary-weight claim below threshold is not asserted for a singleton parameter space.
   In heterogeneous bands, the sufficient universal finite-union condition is sum_i a_i/(1-a_i)>=1 (and the full-hull result for equal absolute coefficients).

3. **Exact generic packing dimension.** For the nondegenerate heterogeneous bands, every fixed t has generic packing dimension and generic upper box dimension
```
D_max = min(1, sum_i log(2)/log(1/b_i)).
```
In fact every nonempty relatively open subset of the generic sum has upper box dimension D_max.

4. **Category/measure contrast.** If sum_i log(2)/log(1/a_i)>1, then for *every* tuple q in X, S(t,q) has positive Lebesgue measure for Lebesgue-almost every coefficient vector t. If additionally any weighted null witness exists, for residual tuples q the null coefficient vectors form a residual, Lebesgue-null subset of coefficient space. In particular with common band and k>=2, the entire range
```
1/2^k < a < 1/(k+1),    a<b<1/2
```
has this phenomenon: every tuple has almost-everywhere positive-measure projections, yet for every fixed coefficient vector the generic sum is null and has packing dimension 1. For generic tuples, null coefficients are comeager but measure zero. This also shows that the unrestricted all-real-coefficients-simultaneously null statement cannot extend to these bands.

All assertions concern product topology on ratios, not the uniform sup-norm topology.

## 1. Elementary representation and topology

For q in any band, after fixing n digits, the remaining tail is exactly a translate of r_n C(shift^n q); its diameter is r_n. Thus C(q) is the union of 2^n translates of that scaled set. Coordinatewise convergence yields l1 convergence of the generating sequence since the two tails after N have total mass <=2^(1-N). Consequently q->C(q) is continuous for Hausdorff distance by identical digit choices. Weighted sums and their scaled, shifted tails depend continuously on q and t: Minkowski addition is Lipschitz in the sum of Hausdorff distances, and scaling is continuous on bounded sets. X is compact metrizable and Baire.

## 2. Tail implantation lemma

For a nondegenerate interval [a_i,b_i], the products of exactly m allowed ratios fill the entire interval [a_i^m,b_i^m]: take each ratio equal to the positive m-th root of the desired product. The logarithms of inverse products form the intervals [m A_i,m B_i], A_i=log(1/b_i)>0, B_i=log(1/a_i)>A_i. For m>=A_i/(B_i-A_i), (m+1)A_i<=m B_i, so these intervals overlap consecutively and cover all sufficiently large real numbers. Hence all sufficiently small positive products can be realized by finite extensions.

Now fix arbitrary finite prefixes of an arbitrary tuple, with prefix hull lengths L_i>0; take the positive absolute coefficients t_i. Given any target positive coefficient vector v_i and any target tails p^i in X_i, choose c>0 so small that each c v_i/(t_i L_i) is a realizable finite product in its respective band. Extend each prescribed prefix independently to attain that product (the lengths of the extensions can differ), then append p^i. The resulting scaled tail length of the i-th summand is c v_i. Therefore the complete sum is **exactly a finite union of translates of c S(v,p)**, by distributivity of Minkowski addition over finite unions. In particular it contains such a translate and has the same Hausdorff dimension; if S(v,p) is null then so is the full sum, and if S(v,p) is nowhere dense then so is the full sum (a finite union of closed nowhere-dense sets is nowhere dense). The same construction works for the sum of tails after any fixed common depth n: first choose prefixes extending at least to n, then apply implantation to the residual hull lengths. All modifications respect any given basic cylinder.

The map q->S(t,q) is continuous. For compact subsets of R, zero Lebesgue measure is G_delta in the Hausdorff topology: the open conditions are existence of an open neighborhood of measure <1/j, equivalently measure <1/j by outer regularity, and compactness ensures such containment persists under small Hausdorff perturbations. Empty interior is G_delta, since containing any one nondegenerate interval with rational endpoints is closed. Also dim_H<=s is G_delta: for every rational u>s and every j choose a finite open interval cover with diameters <1/j and u-cost <1/j; these existence conditions are open and express H^u=0. Finite open covers can be used by enlarging a countable small-cost cover slightly and taking a finite subcover of the compact set. Implantation makes each property dense whenever some weighted witness has it. The Baire theorem gives the null and nowhere-dense assertions. For every rational s>D_min there exists a weighted witness of dimension <s, so intersecting the dense G_delta dimension conditions over these s gives dim_H<=D_min generically; the reverse inequality holds for all tuples by definition. If D_min=1 the latter equality is automatic.

In particular, exactly one of the following regimes holds (not an assertion that the middle regime is realized):
- There is a null weighted witness: for every fixed t residual sums are null.
- All weighted sums have positive measure but some weighted witness has empty interior: for every fixed t residual sums have positive measure and empty interior.
- Every weighted sum has interior.
This is an exact reduction of the heterogeneous-band Baire problem. The first and third regimes below are constructively certified in substantial parameter regions.

## 3. Sharp common-band theorem and general interior criterion

If the common lower endpoint a<1/(k+1), take every target tail constant a and v_i=1. The sum k C(a,a,...) has digits d_n=0,...,k times x_n=(1-a)a^(n-1). At depth n it has at most (k+1)^n distinct prefixes, each tail diameter k a^n. This gives measure zero, since k[(k+1)a]^n->0, and gives Hausdorff dimension <=log(k+1)/log(1/a) by taking any larger positive exponent in the same covers. Thus the generic null and upper dimension claims follow from §2. No factor-by-factor synchronization at the same original depth or coefficient equality is assumed.

For the other direction, it suffices to prove a more general statement. Let alpha_i=a_i/(1-a_i), and suppose sum_i alpha_i>=1. Scale each i-th generating sequence by t_i>0, and merge the k sequences into one nonincreasing positive summable sequence, retaining multiplicities. Such an ordering exists: each factor is strictly decreasing to zero (its next term is at most its preceding tail, which is strictly smaller than the preceding term), and only finitely many terms exceed any positive threshold. The achievement set of the merged sequence is exactly the sum.

Fix a merged term w>0. For each i, let m_i count the terms of that component which are >=w, removing all ties as well. If m_i>=1, its remaining mass R_i=t_i r_(i,m_i) satisfies
```
R_i = q^i_(m_i)/(1-q^i_(m_i)) * (last removed term)
    >= alpha_i w.
```
If m_i=0, R_i=t_i, which is >=alpha_i w whenever w<=min_i t_i (since alpha_i<1). Hence all sufficiently late merged terms satisfy sum_i R_i>=w. The mass after the current term is at least this sum (ties not yet removed can only increase it). Thus every sufficiently late term is at most its remaining tail. If all t_i=t_0, all merged terms are <=t_0 so this holds from the beginning.

For any positive summable sequence satisfying this gap-free inequality from the beginning, its achievement set is [0,total]. To see this constructively, at each step with current residual target x in [0,w+R], choose digit 0 if x<=R and digit 1 otherwise. In the latter case x>R>=w, so x-w lies in [0,R]. Repeat; tail masses tend to zero, yielding the prescribed value as an actual convergent subsum. If the inequality holds only eventually, the tail achievement set is a nondegenerate interval and the entire set is a finite union of its translates. Equal absolute coefficients give the full hull after reflection. In a common band sum_i alpha_i>=1 is exactly (k+1)a>=1, completing the sharp threshold. This interior direction is consistent with the classical Astels normalized-thickness condition; its elementary merged-tail proof avoids any assumptions about dissection gaps being ordered or uniform scale alignment.

## 4. Generic packing dimension

Put d_i^+=log(2)/log(1/b_i), D=min(1,sum_i d_i^+). For any q, given small delta>0 choose n_i=ceil(log(1/delta)/log(1/b_i)). Then r_(i,n_i)<=b_i^n_i<=delta and 2^n_i<=2 delta^(-d_i^+). The weighted sum is covered by at most 2^k delta^(-sum d_i^+) intervals of length delta sum_i |t_i|. Its upper box dimension is <=D, using also the ambient upper bound 1. This bound applies to each tail sum as well.

For a matching witness, take each target p^i constant b_i. Each C(p^i) has a uniform Bernoulli measure with Frostman bound O(r^(d_i^+)): at the first level whose basic interval length is <=r, any interval of length r intersects at most a constant number of cylinders because their preceding-scale gaps are >=(1-2b_i)r, and each cylinder has mass 2^(-n_i)<=(r)^(d_i^+). The product of these measures has the corresponding Frostman bound with exponent sum_i d_i^+ on the product, and the cylinder covering gives the reverse dimension bound. Thus the compact Cartesian product has Hausdorff dimension sum_i d_i^+. The classical Marstrand–Mattila projection theorem onto lines in R^k (k=1 is immediate) gives a coefficient vector v with all coordinates nonzero whose weighted sum has Hausdorff dimension D; reflect signs to make v positive. We only use the standard projection theorem for compact Borel sets, and no claim that every projection has that dimension.

For fixed t>0 and each n>=0 define the compact tail sum
```
T_n(q)=sum_i t_i r_(i,n) C(shift^n q^i).
```
Fix rational 0<s<D and integer j>=1. Let U(n,s,j) be the set of tuples for which T_n contains >delta^(-s) points pairwise at distance strictly greater than delta, for some 0<delta<1/j. The condition is open by Hausdorff continuity and the finite strict inequalities. It is dense: in any prescribed cylinder, extend all prefixes to at least n and use the implantation lemma with the above dimension-D witness; T_n then contains a translate of a scaled copy of that witness (choose one set of prefix digits between n and each implanted tail). A compact set with Hausdorff dimension D>s has, at arbitrarily small scales delta, >delta^(-s) points at pairwise distance >delta; otherwise maximal separated sets would give interval covers of diameter 2delta with upper box dimension <=s, contradicting dim_H>s. Thus intersecting these open dense U for all n,s,j gives, simultaneously, upper box dimension exactly D of each T_n (separation lower bounds transfer to covering lower bounds up to a constant scale factor).

For any nonempty relatively open subset O of S(t,q), choose z in O and an actual representation of z by the k summand digits. For sufficiently large common depth n, the particular translate of T_n containing z has diameter <=sum_i t_i r_(i,n), smaller than a relative neighborhood radius at z. It lies in O. Therefore every such O has upper box dimension D. By the countable-cover characterization of packing dimension (modified upper box dimension), dim_P S=D: if dim_P S<D, S would be covered by countably many subsets each having upper box dimension <D. Taking their closures in S preserves those box dimensions. None can have relative interior by the preceding property, contradicting Baire category of the compact sum. The universal upper bound supplies the reverse inequality. This proves both asserted generic equalities and the local version.

## 5. Almost-everywhere coefficients despite category-null genericity

Let d_i^-=log(2)/log(1/a_i). For arbitrary ratios in the allowed bands, the Bernoulli measure on the i-th C satisfies a uniform Frostman bound with exponent d_i^-. Indeed, choose n minimal with r_n<=delta<r_(n-1). Two distinct level-n cylinders separate at some stage j<=n, and their gap is at least (1-2b_i)r_(n-1)>(1-2b_i)delta. Hence an interval of length delta meets at most a fixed number of cylinders. Each has mass 2^(-n)=(a_i^n)^(d_i^-)<=r_n^(d_i^-)<=delta^(d_i^-). Product measures show that the Cartesian product has Hausdorff dimension at least sum_i d_i^-.

When this sum is >1, the positive-measure part of Marstrand–Mattila applies to every tuple, so Lebesgue-almost every projection direction gives a positive-measure projection. The coefficient version follows by polar coordinates, since nonzero scaling preserves nullity. Now assume any null witness exists. Joint continuity in (q,t) shows that the set of (tuple,positive coefficients) with null sums is G_delta in X x (0,infinity)^k; it is dense since each fixed-t slice is dense by §2. The Kuratowski–Ulam theorem gives a residual set of tuples whose null-coefficient section is residual. Yet the projection theorem says that section has measure zero for *every* tuple. Reflection handles any other fixed orthant. In the common-band range 1/2^k<a<1/(k+1), sum_i d_i^->1 and the explicit null witness of §3 exists; D=1 as b>a. Thus all the asserted contrasts follow, including failure of a simultaneous-all-coefficients null conclusion.

## 6. Status, relation to literature, and exact checks

The natural unrestricted residual rapid-decay argument is prior-implied by Balcerzak–Filipczak–Nowakowski (2019), Prop. 2.1/Thm. 2.3; see [Review A](review-a-agent25.md). A105's restricted self-sum theorem is extended here to independent tuples, arbitrary fixed nonzero coefficients, heterogeneous-band implantation, a precise generic infimum, exact generic packing dimension, and the measure/category contrast. The universal-interior direction also follows in substance from the classical Astels normalized-thickness criterion (S. Astels, *Cantor sets and numbers with restricted partial quotients*, Trans. AMS 352 (2000), DOI [10.2307/118149](https://doi.org/10.2307/118149)); we do not claim that part as novel. Projection and packing-dimension theorems are classical. A targeted search for bounded-ratio central Cantor Baire arithmetic sums did not locate the full implantation/packing/contrast formulation, but this is not an exhaustive priority decision. No new original problem count. The sharp heterogeneous null-versus-universal-interior frontier below the sufficient thickness threshold, and the genuinely stronger uniform parameter topology, remain open here.

The executable [PalisBand25.lean](../sims/PalisBand25.lean) (Git blob `548bf457411bc4ce874fc08646d453c9d3b0d0c5`, SHA256 `9304e0fc4bdc30d09ac22ae58e0448253cceb82c98e254780391cf0bd0373448`) was checked locally with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Ten named declarations: tailThreshold, sumWeightedLower, mergedThreshold, componentCut, greedyCover, nextOverlap, logIntervalUnion, wordsLength, wordsComplete, binaryCountBound. All depend only on subsets of propext, Classical.choice, Quot.sound; no sorryAx, native axioms or finite empirical extrapolation. These are universal rational ordered-arithmetic and combinatorial lemmas, including exact arbitrary-list greedy coverage and aligned word enumeration. The real infinite-sum limits, Baire, Frostman, Marstrand–Mattila, and packing argument are supplied by the analytic proof above, not claimed to be formalized in this standard-library-only Lean certificate.
