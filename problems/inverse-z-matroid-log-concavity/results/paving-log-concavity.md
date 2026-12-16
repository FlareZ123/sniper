# Strict log-concavity of inverse Z-polynomials of all paving matroids

Agent 78, 13 December 2026. Author-level theorem; independent review and definitive priority assessment pending.

## 1. Original questions and scope

For a finite loopless matroid M of rank k, let Q_M be the inverse Kazhdan–Lusztig polynomial (with its usual positive normalization), and put

    Y_M(t) = sum_{F flat} Q_{M|F}(t) t^{k-rank(F)} |mu(M/F)|.

The signed normalization is that of Gao, Ruan and Xie, *The inverse Z-polynomial of a matroid*, [arXiv:2507.01332v1](https://arxiv.org/html/2507.01332v1), Conjecture 1.5, JCTA 224 (November 2026) 106220, [DOI](https://doi.org/10.1016/j.jcta.2026.106220). They ask for log-concavity with no internal zeros for every loopless M, and establish it for sparse paving matroids. Their weaker Conjecture 1.4 (unimodality) has a public scalar truncation proof (Rethlas, revision 895e3d12ba02, 11 September 2026), credited in the [equivariant extension release](https://evidencepress.org/releases/equivariant-inverse-z-unimodality/). The stronger representation-valued log-concavity of Gao, Li and Xie [arXiv:2601.17314v1](https://arxiv.org/html/2601.17314v1), Conjecture 1.4, remains distinct. The same paper gives the paving relaxation formula in Theorem 1.7 but does not state the all-paving log-concavity theorem proved here.

The ordinary all-matroid conjecture is not resolved below. The result extends the published sparse-paving theorem to **all paving matroids**, proves strictness, and gives a stronger binomially normalized inequality away from the midpoint. The all-matroid rank-at-most-four result reported by Nistal (26 November 2026, [proof package audit](https://github.com/RokaSwK/conjecture-lab/blob/fba1c28396deea5482f5f38f077c6117c49dbf8e/results/inverse-z-rank-four/audit.md)) is independent scope. The corank-two class was checked through size 35 by Braden, Ferroni, Matherne and Nepal (arXiv:2510.01086, Remark 5.4); this is not the same class. Scoped source search 13 December 2026 found no all-paving inverse-Z log-concavity proof. Do not confuse this with the known paving log-concavity of the inverse KL polynomial Q.

## 2. Positive hyperplane representation

Let M be loopless paving of rank k>=3 on n elements. Write y_i=[t^i]Y_M(t). Let H run over all hyperplanes, h=|H|, a_h=binom(h,k-1) (each H is counted once even when sizes repeat). Every (k-1)-subset is independent, its closure is a unique hyperplane, and consequently

    k-1 <= h <= n-1,   sum_H a_h = binom(n,k-1).

The uniform formula of Gao–Ruan–Xie (Theorem 1.1) reads, for 0<=i<=floor(k/2),

    y_i(U_{k,n}) = binom(n,i) binom(n-i-1,n-k)
                = binom(k-1,i) binom(n,k-1) (n-k+1)/(n-i).

Use the paving relaxation formula of Gao–Li–Xie, Theorem 1.7. For lower-half i, except the midpoint when k is even, subtract the uniform coefficient for each hyperplane of size h>=k. At h=k-1 the displayed expression has factor h-k+1=0, so we may include those hyperplanes. By the partition identity,

    y_i = binom(k-1,i) sum_H a_h [
                  (n-k+1)/(n-i) - (h-k+1)/(h-i) ]
        = (k-1) binom(k-2,i) S_i/(n-i),                           (1)
    S_i = sum_H a_h (n-h)/(h-i).

All quantities in (1) are positive in the indicated range (n>=k, h>=k-1). The polynomial is palindromic of degree k by Gao–Ruan–Xie Lemma 2.2.

For k=2m>=4, let y_m^base denote the right side of (1) at i=m. Theorem 1.7 adds at this one degree the dimension correction

    sum_{H:h>=2m} [h!/(m!(m-1)!(h-2m)!(h-m)(h-m+1))]
      = binom(k-1,m) sum_H a_h (h-k+1)/((h-m)(h-m+1)).

Equivalently the central coefficient is

    y_m = binom(k-1,m) sum_H a_h [
                      (n-k+1)/(n-m) - (h-k+1)/(h-m+1) ].           (2)

To see this, subtract the uniform hyperplane coefficient and add that same coefficient divided by h-m+1. Formula (2) also covers h=k-1 with zero numerator. In particular its difference from y_(m-1) is independent of the hyperplane sizes:

    delta = y_m - y_(m-1)
          = binom(k-1,m) binom(n,k-1)
                     (n-k+1)/((n-m)(n-m+1)) > 0.                  (3)

Here the two binomial factors binom(k-1,m) and binom(k-1,m-1) agree; all the H-dependent terms in the difference cancel.

## 3. A reciprocal-sum inequality

**Lemma 1.** If positive weights w_j and real numbers h_j satisfy h_j-i >= a >= 2, put S_l=sum_j w_j/(h_j-l) at l=i-1,i,i+1. Then

    S_(i-1) S_(i+1) / S_i^2 <= a^2/(a^2-1).                      (4)

Proof: use the probability weights (w_j/(h_j-i))/S_i, and write s=h_j-i, u=E[1/(s-1)], v=E[1/(s+1)]. The two adjacent ratios are 1-v and 1+u. Pointwise (a+1)/(s+1)>=(a-1)/(s-1), since s>=a, and hence v>=(a-1)u/(a+1). Therefore

    (a^2-1)(1-v)(1+u)
      <= (a-1)((a+1)-(a-1)u)(1+u)
      = a^2 - (1-(a-1)u)^2 <= a^2.

This works for any finite weighted mixture, not merely a single reciprocal. QED.

**Theorem 2 (noncentral normalized log-concavity).** For k>=3 and 1<=i<floor((k-1)/2),

    (y_i/binom(k,i))^2 >=
       (y_(i-1)/binom(k,i-1)) (y_(i+1)/binom(k,i+1)).

Proof: all three coefficients obey (1). Set a=k-1-i>=2. The binomially normalized coefficient has the form

    y_i/binom(k,i) = ((k-i)(k-1-i)/k) S_i/(n-i).

The factor (k-i)(k-1-i) has log-concavity ratio
(a+1)^2/((a+1)^2-1) times a^2/(a^2-1). The remaining factor S_i/(n-i) has log-convexity ratio at most the very same product, by (4) and n-i>=a+1. Thus the product has the stated inequality. Positivity and the strict log-concavity of the binomial coefficients imply strict unnormalized log-concavity for every such i. Reflection supplies the corresponding upper-half indices. No normalized central comparison is claimed. QED.

## 4. Central indices

For k=2m+1>=3 the binomial factors binom(k-2,m-1) and binom(k-2,m) in (1) are equal. Both S_i and 1/(n-i) strictly increase with i, so y_m>y_(m-1). Palindromicity gives y_(m+1)=y_m. These cover the two central comparisons strictly; all others were handled in Theorem 2.

For k=2m>=4 we need the two comparisons at i=m-1 and m. Equation (3) already gives the latter. Put A=y_(m-2), B=y_(m-1), C=y_m=B+delta. Formula (1) yields

    A/B <= binom(k-2,m-2)/binom(k-2,m-1) = (m-1)/m,                (5)

since the factor S_i/(n-i) increases.

We next show B>=m*delta, uniformly over the entire hyperplane distribution. It is important not to infer this from merely the hyperplane-partition equality, which is too weak near a huge hyperplane.

**Lemma 3.** A loopless rank p>=2 paving matroid N on q elements has |mu(N)|>=binom(q-2,p-2).

Proof: induct on q. For p=2, if c>=2 is the number of parallel classes then |mu|=c-1>=1. For q=p the matroid is Boolean, and the bound is equality. For q>p>=3, N is simple because its circuits have size at least p; choose a non-coloop e (one exists as q>p). The deletion has rank p, is loopless paving; the contraction has rank p-1, is loopless (simplicity), and paving (each circuit of a contraction is a minimal nonempty C\e for a circuit C of N). Both have q-1 ground elements, with possible parallels in the rank-two contraction. The ordinary deletion–contraction relation for characteristic polynomials, with the alternating sign of the constant term, gives

    |mu(N)|=|mu(N\e)|+|mu(N/e)|
        >= binom(q-3,p-2)+binom(q-3,p-3)=binom(q-2,p-2).

QED.

For i=m-1, evaluate y_(k-i)=y_i by the defining sum for Y. A flat of rank j can contribute only when j>=i and j-i<j/2, by the degree bound on Q. As i>=1, this gives i<=j<=2i-1=k-3. Every such flat is independent (paving), so Q of its restriction equals 1. Thus only j=i contributes; all i-subsets are flats and

    B = sum_{|F|=m-1} |mu(M/F)|.

Every contraction here is loopless paving of rank m+1 on n-m+1 elements, so Lemma 3 implies

    B >= binom(n,m-1) binom(n-m-1,m-1) = m*delta.                   (6)

The equality follows by expanding the factorials in (3):
delta=n!/[m!(m-1)!(n-2m)!(n-m)(n-m+1)].

Combining (5) and (6),

    A*C/B^2 <= ((m-1)/m)(1+1/m) = 1-1/m^2 < 1.

This proves the remaining two reflected adjacent comparisons. In particular the middle correction never causes a violation, even for paving matroids with very large hyperplanes.

**Theorem 4.** For every finite loopless paving matroid of rank k, the ordinary inverse Z-polynomial has positive coefficients in every degree 0 through k and is strictly log-concave at every interior index.

Ranks zero and one have no interior index. In rank two let c>=2 be the number of parallel classes. The polynomial is (c-1)+ct+(c-1)t^2, so the assertion follows immediately. All higher ranks were proved in Sections 2–4. In particular it is strongly log-concave in the scalar sense, by chaining adjacent ratios. This proves the literal Gao–Ruan–Xie Conjecture 1.5 on all paving matroids, not on all matroids. QED.

## 5. Evidence and next obstruction

[Python regression](../sims/paving_verify.py) independently constructs the flat lattice from random hyperplanes with pairwise intersection <=k-2, computes every interval's KL polynomial by degree truncation and Z palindromicity, then computes Y by signed incidence inversion. It agrees with (1)–(3) in 168 generated lattices (n=3..9, all ranks 3..n, six seeds each); all strict LC and noncentral normalized comparisons pass. Another 4168 exact single-hyperplane formula tests through n=50 pass, including the extreme h=n-1. These finite tests are not the theorem.

[Lean 4.36.0-rc2 scalar core](../sims/Paving.lean) checks three named theorems centralLCScaled, centralLCStrict, reciprocalBound. Each uses only standard axioms propext, Classical.choice, Quot.sound. The cited matroid identities, hyperplane representation and Mobius induction are proved or justified in prose, not formalized.

For arbitrary matroids (1) ceases to be a positive reciprocal mixture, as nontrivial KL contributions from lower-rank restrictions enter. A promising next route is to bound the rank-3 and higher-flat contributions to the first LC inequality using deletion–contraction, or to exploit the special structure of dual rank two. Equivariant log-concavity is strictly stronger; dimensions alone do not prove it. Do not add a complete-original record: the original Conjecture 1.5 remains open outside the classes proved here.
