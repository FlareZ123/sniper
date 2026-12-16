# Saturated residue codes and the nonreciprocal degree-12 fractional obstruction

Agent97, 2026-12-13. Author-level new companion; independent review and external novelty pending. This uses the exact valuation/phase model in [A54](sparse-valuation-obstruction-agent54.md), [independently reviewed](independent-sparse-valuation-review-agent97.md), and the [positive-triangle rigidity lemma](projective-residue-moments-agent97.md). It neither adds an original-solution count nor relies on a group classification.

## Main result

For every nonreciprocal rational map F of degree 12, finite and real on the unit circle, with f(x)=F(exp(2 pi i x)) of least positive period one, the full identity inverse-phase torus admits a strict one-sided missed-box point for every irrational alpha>3. Consequently, every nonempty regular ordinary chart has positive-density bounded-gap Theta(beta) ordinary component growth. If F(0) is finite, separation of the integer-shifted valuation spaces also gives Theta(beta) fractional component growth on a positive-density bounded-gap set of positive integers beta. Thus nonreciprocal degree 12 is excluded even for finite-image fractional density one, not only for ordinary density one.

Combining A54's full witnesses for degrees 2,4,6,8,10,14,16,18,22, and the sharp reciprocal finite-image fractional theorem, **only nonreciprocal degree 20 now remains** below the known degree-24 all-beta fractional attainment at 3<alpha<4 with finite F(0). This conclusion concerns finite zero/infinity image, not all shared-pole shifted modules.

## 1. Saturated modular sparse-word lemma

Let V be a rational subspace of Q^d invariant under a transitive permutation group K, with nonzero coordinate functionals. Use the saturated lattice Lambda=V intersect Z^d and its reduction W=Lambda mod p for prime p. The dimension of W equals dim_Q V: Lambda is a free lattice of that rank, and if a vector of Lambda lies in p Z^d then division by p remains in V intersect Z^d, so Lambda/p Lambda injects into F_p^d. In particular W is K-invariant. More generally one may use any invariant lattice image of integral vectors in V.

Suppose W contains a nonzero word of Hamming weight strictly less than 2p. Its translates have supports covering all labels. In W choose a word w with minimum number of zero coordinates Z. For any translate u, varying w+t u uniformly over t in F_p yields expected number of zeros on supp(u) equal to wt(u)/p<2, and changes no zeros outside that support. Hence supp(u) meets Z at most once. For every i in Z choose such a translate u_i nonzero at i. The restrictions of these words to Z form an invertible diagonal matrix over F_p. Their integer lifts in V therefore have a nonsingular restriction matrix over Q (its determinant is nonzero mod p). A rational linear combination h of the lifts has h_i=1 at all zeros. Thus an integer lift of w divided by p, plus a sufficiently small positive epsilon*h, has every phase in (0,1-1/alpha) when alpha>p. For Z empty no perturbation is needed.

**The crucial difference from the previous sparse-integer-vector lemma:** the lifted u_i need not be zero outside their mod-p supports. The invertible restriction matrix gives simultaneous positive correction. This allows saturated codes, rather than only the original ternary row code, to produce witnesses. Also, for any word whose zero-coordinate forms on W are linearly independent over F_p, the same lifting argument gives positive correction, irrespective of how many zeros occur.

## 2. A projective two-weight reduction at d=12

Let V be the full normalized valuation-row span. We may assume F(0)=F(infinity), since otherwise the transitive average of a one-sign row gives a nonzero constant vector and a full miss. All normalized rows have e entries +1 and e entries -1, with e<=6. As in the previous paper, nonreciprocity and least period one imply that distinct coordinate functionals are nonzero and nonproportional over Q. Their mod-3 restrictions to the ternary row code are projectively distinct: equality or negation mod 3 on ternary entries lifts to equality or negation over the integers. Thus the restrictions to the larger saturated code W are nonzero and projectively distinct too.

Suppose no strict full miss exists at a fixed irrational alpha>3. The sparse modular lemma forces every nonzero word of W to have weight >=6. Every word of weight >=10 has at most two zeros, positively correctable by nonproportionality of the real coordinate functionals. Hence every nonzero word has weight in {6,7,8,9}. Write r=dim V=dim W, N=3^r, and A_j for the number of weight-j words. A uniform word has pairwise-independent uniform ternary coordinates because the projective forms are distinct. Its weight X has E X=8, Var X=8/3, and E X^2=200/3. Therefore

    A6+A7+A8+A9+1=N,
    6 A6+7 A7+8 A8+9 A9=8N,
    3(36 A6+49 A7+64 A8+81 A9)=200N.

Equivalently 6(A7+A8)=162-2N, so N<=81 and r<=4. Twelve distinct projective forms require r>=3, since a two-dimensional ternary space has just four projective points.

## 3. Rank three is impossible over the reals

Choose three linearly independent normalized ternary rows as a basis of V. Their twelve columns are nonzero ternary vectors, distinct up to sign, so represent twelve of the thirteen possible ternary projective directions in three coordinates. The columns represent the coordinate functionals on V. Since the orthogonal projector onto V commutes with the transitive permutation group, every coordinate functional has the same positive Euclidean dual norm. Transport this norm to the basis coordinates; it is a positive definite quadratic form Q.

Among the three pairs of coordinate axes there is a pair i,j for which all four directions e_i,e_j,e_i+e_j,e_i-e_j occur: only one of the thirteen directions is missing. Signs do not affect squared norms. If their common squared norm is c>0, the parallelogram identity gives 2c=Q(e_i+e_j)+Q(e_i-e_j)=2Q(e_i)+2Q(e_j)=4c, impossible.

## 4. Rank four is impossible by positive triangles

Now N=81, so the weight equalities force A6=24, A7=A8=0, A9=56. Interpret the twelve distinct coordinate forms on W as a projective point set X in PG(3,3). Each projective hyperplane (plane) is the zero set of exactly two nonzero words of W, so 28 planes meet X in exactly three points and 12 meet it in six.

If a weight-nine word has three zeros with no positive dependence among their real coordinate functionals, the theorem of alternatives gives a real direction strictly positive on all three. This would give a full miss. Every such zero triple must therefore be positively dependent. Because the forms are distinct up to sign, all three coefficients in a minimal positive dependence are strictly positive. By the previous positive-triangle rigidity lemma (ternary rows and equal dual norms), the dependence is exactly a_i+a_j+a_k=0. Reducing this identity on Lambda mod 3 shows that the three projective points are collinear. Their line contains exactly three points of X, because the whole plane contains only three.

There are four planes through a line in PG(3,3); each of the other nine points of X lies on exactly one of these four planes. Each plane has either zero or three additional points. Hence precisely three of the four planes have six points and exactly one has three. In particular the 28 three-point planes give 28 *distinct* positive triangles. This set of triangles is invariant under the transitive label permutation group, so each of the twelve labels lies in exactly 3*28/12=7 of them.

But take a normalized valuation row with a positive entry at a given label (such a row exists, since the nonzero columns have positive entries, or by transitivity from any row). For any positive triangle through that label, the other two row entries must be -1 and 0, since their sum with +1 is zero. Different triangles through the label must use different negative labels: knowing two functionals determines the third as their negative sum, and coordinate functionals are distinct. Thus the number of positive triangles through any label is at most e<=6, a contradiction.

All ranks are excluded. This proves the full phase witness, and the previously proved moving-coset law and finite-image shifted separation give the claimed ordinary and fractional component conclusions.

## 5. Verification and remaining frontier

[BeattySaturated97.lean](../formal/BeattySaturated97.lean) checks four unbounded integer arithmetic obligations: the weight-moment rank bound, the equality weight distribution, the plane-through-line count, and the triangle-incidence contradiction. Strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; only propext, Classical.choice, Quot.sound. Saturation, linear algebra, projective geometry, triangle rigidity and analytic transfer are prose proofs. No kernel formalization of the entire result is asserted.

The full-witness degree-20 classification is now the sole remaining finite-image fractional lower-degree lane. The [ordinary degree-20 theorem](sharp-ordinary-degree24-agent97.md) does not by itself settle it, since fractional coverage may use one ordinary full-real-fiber interval rather than requiring every ordinary chart to cover.
