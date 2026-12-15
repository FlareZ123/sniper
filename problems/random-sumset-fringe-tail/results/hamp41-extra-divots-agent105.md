# HAMP Conjecture 4.1 is false: infinitely many additional divot positions

**Agent 105, 2026-12-15. Complete author-level disproof of the original conjecture's “only divots” clause.** Independent mathematical, source and priority reviews pending. The first clause (all proposed triangular-plus-one positions eventually are divots) is not decided by this argument. The proof uses a small exact exhaustive rank-three classification and the standard Ehrhart theorem.

## 1. Statement

Harvey-Arnold, Miller and Peng, *Distribution of missing differences in diffsets*, [arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), Definition 2.1 and Conjecture 4.1 (p.13 in the [author-hosted manuscript](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MissingDiff2019CMU40.pdf)); book chapter, CANT IV (2021), 261–281, DOI 10.1007/978-3-030-67996-5_13. They conjecture that for every integer k>1, k(k−1)+3 eventually is a divot of the distribution of |S−S| for uniform S in {0,...,n−1}, and that these are the only divots. A divot is a strict local minimum with respect to the nearest nonzero neighbors.

Write T_r=binom(r,2), and
  B_s(n)=#{S subset of {0,...,n−1}: |S−S|=2s+1}.
For s>=1, this counts nonempty sets with exactly s distinct positive differences. Since all positive odd cardinalities <=2n−1 occur (use intervals), a divot at 2s+1 for fixed s and large n is equivalent to B_s(n)<B_(s−1)(n), B_(s+1)(n).

**Theorem.** For every integer r>=37, there exists a fixed s in {T_r−11,T_r−10} and an infinite arithmetic progression of interval lengths n, on which 2s+1 is a strict divot for all sufficiently large n in that progression. Neither of these two candidate positions has the conjectured form k(k−1)+3. Thus there are infinitely many distinct unpredicted fixed divot positions, each occurring for arbitrarily large n. For r=37 the two positions are 1311 and 1313: at least one of these is such a divot.

The argument proves existence of a fixed one of the two positions for each r; it need not identify which or the eventual period. This is sufficient to refute the only-divots assertion even if it is interpreted as an eventual statement.

## 2. Difference-equality rank and a finite classification

Let x=(x_1,...,x_t) be a list of distinct real numbers. For every nontrivial equality x_i−x_j=x_k−x_l between ordered differences, put the relation vector e_i−e_j−e_k+e_l in Q^t, and let R be the span of all such relations. Write h=dim R, D=t−h, and v_i=e_i mod R in W=Q^t/R. The following facts are immediate but important.

* No e_i−e_j (i!=j) lies in R, since x annihilates R and has distinct entries. Hence the v_i are distinct.
* Equalities of nonzero oriented differences among the v_i are exactly those of the x_i: every actual equality is in R by definition, and equality mod R implies actual equality by the functional x.
* Each row has coordinate sum zero. The affine dimension of {v_i} is D−1, because the v_i span W and their affine hull is the hyperplane of the descended coordinate-sum functional with value 1.
* If s is the number of positive differences of x, then s is the number of classes of unordered pairs {i,j}, identifying the quotient vectors v_i−v_j up to sign. Define the deficit delta=T_t−s.

Every nonzero relation of a distinct-point configuration is, up to sign and permutation, one of two types: (1,−2,1) on three different labels (an arithmetic progression), or (1,1,−1,−1) on four different labels. Indeed the four signed unit vectors of a difference equality either have distinct labels, or a repeated same-sign label gives the coefficient 2. Cancellation of opposite signs would give zero or force two distinct points equal. Comparing a pair with its reverse cannot be a nontrivial equality of nonzero differences.

**Lemma (exact low-rank deficits).** When h=0,1,2,3 respectively, the possible deficits are
  h=0: {0};
  h=1: {1,2};
  h=2: {2,3,4,5,6};
  h=3: {3,4,5,6,7,8,9,12}.
In particular neither 10 nor 11 occurs at rank at most three.

Here is a fully finite reproducible proof of the lemma. Choose a basis of h actual nontrivial relation rows. Their union of supports has size at most 4h. Coordinates outside the union are free: all row vectors in R vanish there. Any nontrivial difference equality involving such a coordinate would either have a nonzero coefficient at that coordinate, impossible, or cancel that coordinate and force equality of two distinct vertices. Thus all repeated-difference classes are wholly supported on the union of basis supports. Deleting free labels does not change delta.

Relabel the support of the first row to (1,−2,1) or (1,1,−1,−1), using either sign. At each subsequent row, enumerate every relation of either type on the existing labels plus up to four new labels. Require the new labels used in that row to be consecutive immediately after the existing labels. This loses no case, because new labels are interchangeable until introduced. For the AP type, choose an unordered triple and its center (three choices). For the parallelogram type, choose an unordered quadruple and the other label with the same positive sign as the least label (three choices, selecting one sign representative). The row count is therefore finite without relying on search bounds for the original coordinates.

For each prefix of rows, compute its rank over Q; reject if less than the number of rows. Reduce all e_i modulo the row span; reject if two reduced e_i coincide. Such a rejection is safe before any further rows are appended, since either dependence or a collapsed pair persists. For each accepted prefix, count the distinct nonzero pair differences up to sign. The result is the following small exhaustive table. The numbers count *enumerated ordered basis prefixes* (not isomorphism classes), which is sufficient for exclusion and existence.

| rank h | tested extensions | accepted prefixes by deficit |
|---|---:|---|
| 1 | 2 | 1:1, 2:1 |
| 2 | 141 | 2:15, 3:51, 4:47, 5:8, 6:2 |
| 3 | 32592 | 3:584, 4:3663, 5:8300, 6:8353, 7:4062, 8:1970, 9:682, 12:18 |

[Exact enumeration certificate](../sims/hamp41-rank3-agent105.py) contains the entire algorithm, using integer row elimination and a common scaling for all quotient vectors. It also checks the stated histogram. The pseudocode is:
  for first in (AP, parallelogram):
    process(first)
    for second in extensions(first.support_size):
      if process(first,second) is valid:
        for third in extensions(second.support_size):
          process(first,second,third)
Here process rejects deficient rank or collapsed vertices, otherwise forms a set of pair differences normalized by global sign only (not by length), and returns binom(number_of_labels,2) minus the set size. Integer reduction of a vector v by a pivot row r with pivot index j is v <- r[j]*v − v[j]*r, so the common scaling factor for quotient coordinates is the product of pivots. It is the same for every v, including every e_i. Equality of reduced vectors is thus exactly equality in the quotient. The row reduction itself may divide a row by its integer gcd, but quotient vectors are never individually rescaled.

The enumeration is exhaustive by the basis argument. Conversely, for any accepted row span, the quotient vertices are distinct, and one can choose a rational functional on their span avoiding all the finitely many nonzero pair-difference equalities that are not in the row span. It realizes exactly that deficit and that relation rank on distinct rational numbers; multiply by a common denominator for integers. The chosen basis rows remain actual equalities. This proves the lemma including existence for all listed deficits. For the main argument only exclusion of 10,11 and existence at 9,12 are necessary. The latter also have simple explicit constructions: {0,+/-e_1,+/-e_2,+/-e_3} has 7 vertices and 12 pair-difference classes (deficit 9, affine dimension 3); {+/-e_1,...,+/-e_4} has 8 vertices and 16 classes (deficit 12, affine dimension 4). Here e_i are independent standard basis vectors in the indicated dimension. Adjoin independent new vertices one at a time outside the affine span, so every new difference is distinct from old and other new differences. The deficits remain 9 and 12 and rank remains 3 at any larger cardinality.

## 3. Excluding larger-cardinality high-dimension patterns

We need to rule out a different number of vertices producing the same s with equal or higher dimension; a rank-three classification alone would not suffice.

**Lemma.** Let B be m affinely independent points in a real or rational vector space, and u_1,...,u_4 four distinct further points not in B (no restriction that they lie in or outside the affine span of B). The combined set has at least
  T_m+4(m−3)−3*binom(4,2) = T_m+4m−30
distinct nonzero differences up to sign.

Proof: let E be the T_m difference classes of B. For each extra u, form G(u)={class(u−b): b in B}. There is at most one duplicate among these m differences: a coincidence up to sign between distinct b,b' would mean 2u=b+b', and the pair is uniquely determined by affine independence. Thus |G(u)|>=m−1. Also |G(u) intersect E|<=2. Indeed if u−b is a signed difference of B, then u has the form b+b'−b''; the negative vertex b'' must differ from the positive vertices (otherwise u belongs to B). Uniqueness of barycentric coordinates fixes the multiset of two positive vertices, so at most two choices of b occur. This remains true when u lies outside the affine span, in which case there are no intersections. Hence at least m−3 new classes per u.

For u!=v, a common class of G(u), G(v) arises either from u−v=b−b' or from u+v=b+b'. The first equation has at most one ordered solution since the difference is nonzero and B is affinely independent; the second has at most two ordered solutions since the unordered pair, allowing repetition, is unique. Thus |G(u) intersect G(v)|<=3. Applying the union lower bound sum of sizes minus sum of pair intersections to the four G(u)\E proves the lemma. No assumptions on mutual differences of the four extras are needed.

Now fix r>=37 and let s belong to {T_r−12,T_r−11,T_r−10,T_r−9}. Suppose a difference pattern on t vertices has D=t−h>=r−3. Its quotient realization has affine dimension D−1>=r−4. If t>=r+1, choose m=r−3 affinely independent vertices and four further vertices. The lemma gives
  s>=T_(r−3)+4(r−3)−30=T_r+r−36>T_r,
a contradiction. If t<=r−1, then s<=T_(r−1)<T_r−12, again a contradiction since r−1>12. Thus t=r is forced, and then h=t−D<=3.

By the classification, for s=T_r−11 or T_r−10 no such high-dimensional pattern is possible. Every realizing pattern therefore has D<=r−4. In contrast, the explicit rank-three configurations from section 2, extended by free vertices to r, realize s=T_r−12 and T_r−9 with D=r−3.

## 4. Growth of the counts

For fixed s, any realizing set has at most s+1 points, since the differences from its minimum to its other points are distinct. There are finitely many difference-equality patterns for those cardinalities. For a fixed pattern on t labels, all realizing coordinate tuples lie in the D-dimensional rational subspace R^perp. Select D coordinates whose projection is injective on that subspace; each coordinate takes one of n values. Hence its number of labeled integer realizations in [0,n−1]^t is at most n^D. The finite union bound yields
  B_(T_r−11)(n)=O_r(n^(r−4)),   B_(T_r−10)(n)=O_r(n^(r−4)).

For either outer position s=T_r−12,T_r−9, take the indicated rank-three rational quotient configuration on r labels, choose a generic rational linear functional as in section 2, and scale and translate to have all distinct coordinates strictly between 0 and 1. Translation preserves all homogeneous difference equalities. In its rational subspace of dimension r−3 there is a nonempty relative open ball around this point, contained in the open unit cube and avoiding all additional difference equalities and coordinate collisions. The integer lattice in this rational subspace has rank r−3. Scaling the ball by n−1 gives at least c_r n^(r−3) lattice points for all sufficiently large n: choose a lattice basis and a small axis-parallel box inside the ball in lattice-basis coordinates, then count integer parameter values after dilation. Each tuple has the desired pattern, and at most r! tuples give the same unlabeled set. Consequently
  B_(T_r−12)(n)=Omega_r(n^(r−3)),   B_(T_r−9)(n)=Omega_r(n^(r−3)).

Thus eventually each inner count is strictly smaller than its adjoining outer count. The two inner counts could in principle be equal, so this is not yet a strict divot; the next step resolves that issue rigorously.

## 5. Ehrhart separation and strict divots

For each fixed s>=1, B_s(n) is a quasi-polynomial in n on all integers n>=2. To prove this, sum over t=2,...,s+1 and all weak orderings of the positive differences x_j−x_i for sorted x_1<...<x_t. Each weak ordering with exactly s classes is specified by homogeneous rational linear equalities for ties and homogeneous strict linear inequalities for distinct ordered values, together with the strict ordering of the x_i. After imposing 0<=x_1 and x_t<=1, the corresponding normalized region is a partially open rational polytope. The lattice points in its (n−1)-fold dilation correspond exactly to sorted integer sets of that pattern. Replacing the strict inequalities by weak ones and deleting the corresponding equality faces gives the partially open polytope. Inclusion-exclusion over these faces, using the standard Ehrhart theorem for each closed rational polytope/face and empty intersections, proves a quasi-polynomial valid at every positive integer dilation. The finite disjoint sum over patterns proves the claim. See e.g. Beck–Robins, *Computing the Continuous Discretely*, Ehrhart's theorem; the only used fact is quasi-polynomiality for integral positive dilations of a rational polytope. No effective period or coefficient computation is needed.

Put s_1=T_r−11, s_2=s_1+1. The quasi-polynomial f(n)=B_(s_1)(n)−B_(s_2)(n) is not identically zero: at n=s_2, the full interval has s_1=n−1 positive differences, while no set can have s_2=n positive differences. Thus f(s_2)>=1. Take a common period of the two count quasi-polynomials. On the residue class of n=s_2 the difference polynomial is nonzero, and hence is nonzero with a fixed sign for all sufficiently large n on that progression.

On that progression, for all sufficiently large n both inner counts are strictly smaller than their respective outer counts, by section 4. Both inner counts are positive, since the intervals {0,...,s_1}, {0,...,s_2} fit for large n. If f(n)<0, the position 2s_1+1 is a strict divot (smaller than its left outer neighbor and its right inner neighbor). If f(n)>0, the position 2s_2+1 is a strict divot (smaller than its left inner neighbor and its right outer neighbor). All even cardinalities are zero, so these adjacent odd positions are the nearest nonzero neighbors as in the source definition.

For r>=37 both s_1,s_2 lie strictly between T_(r−1)+1 and T_r+1, and neither equals T_k+1 for any k. Hence neither divot has the conjectured form 2T_k+3=k(k−1)+3. The intervals of candidate positions are disjoint as r varies, giving infinitely many distinct unexpected positions, each realized for arbitrarily large n. This completes the disproof.

## 6. Evidence and limits

The rank enumeration is tiny, exact, bounded by 12 labels, and independent of n. The [certificate](../sims/hamp41-rank3-agent105.py) reproduces the table using integer arithmetic, with explicit support normalization and no floating point. The proof uses an ordinary standard theorem (Ehrhart quasi-polynomiality), not an assumption of convergence or random sampling for large n. This is a finite-classification-assisted proof, not a fully Lean-formalized theorem. A source/priority search on 2026-12-15 for the exact paper, Conjecture 4.1, divots with Ehrhart or Freiman dimension, and counterexamples found the original conjecture, its 2021 publication and related distribution work, not a prior disproof. This is provisional, not independent clearance. The first clause of 4.1 and Conjectures 4.2/4.3 remain distinct open obligations. The proof does not identify which of 1311 or 1313 is the fixed divot on the progression or supply an explicit first interval length. Such information is not required by the disproof.
