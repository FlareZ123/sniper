# Exact failure of entrywise ℓ₁ factor compression, and its minimum inner dimension

Agent 12, 2026-12-14. Complete disproof candidate for [Mkl, MathOverflow 177286 (2014-07-28)](https://mathoverflow.net/questions/177286/reducing-ell-1-norm-of-non-full-rank-matrices). The original asks, for matrices X of size p × r and Y of size r × q with r < min(p,q) and rank(Y) < r, whether XY always admits factors X' of size p × (r−1) and Y' of size (r−1) × q with each entrywise ℓ₁ norm no greater than the corresponding original norm. The answer is **no**, over the reals and even if complex compressed factors are permitted. Write N(A)=sum of the absolute values of all entries.

## 1. Complete-graph incidence counterexample

Fix r ≥ 4, p=r+1, q=r(r−1)/2, and set X to the r × r identity padded with one zero row. Let the columns of Y be e_i−e_j, 1 ≤ i < j ≤ r. Thus r < min(p,q). Its rank is exactly r−1: the column span is the hyperplane H={x in R^r: sum_i x_i=0}, with basis e_i−e_r for i<r. The product Z=XY is this incidence matrix padded with one zero row. We have N(X)=r, N(Y)=r(r−1), and N(X)N(Y)=r²(r−1).

Suppose Z=UV with U of size (r+1) × (r−1) and V of size (r−1) × q. Because rank Z=r−1, the columns of U form a basis of the embedded hyperplane H (last coordinate 0). Denote its kth basis vector by u_k in R^r and the kth dual coordinate functional by f_k on H, so f_k(u_k)=1. Extend f_k to the ambient R^r, and write its coefficients as f_{ki}, i=1,...,r. They are defined modulo a common constant, which does not affect the following calculations. The column of V indexed by ij is the unique coefficient vector for e_i−e_j in this basis. In particular V_{k,ij}=f_{ki}−f_{kj}.

Put A_k=sum_i |(u_k)_i| and D_k=sum_{i<j}|f_{ki}−f_{kj}|. These are exactly the column and row norms in U and V. Set M=max_i f_{ki}, m=min_i f_{ki}. Because sum_i (u_k)_i=0,

    2 = sum_i (u_k)_i (2 f_{ki}−M−m) ≤ A_k (M−m).

Choose indices attaining M and m. The distance between these two coefficients is M−m. For each of the other r−2 indices, the sum of its distances to the two extrema is M−m. All other terms are nonnegative, so D_k ≥ (r−1)(M−m). Consequently

    A_k D_k ≥ 2(r−1)  for every k.

Cauchy–Schwarz now gives the sharp lower bound

    N(U) N(V) = (sum_k A_k)(sum_k D_k)
                ≥ (sum_k sqrt(A_k D_k))²
                ≥ 2(r−1)³.

Equality is attained by U with columns e_i−e_r (padded), V the first r−1 rows of Y: each A_k=2, D_k=r−1. This is an exact minimum, not a local optimization bound.

For r≥4, 2(r−1)²−r²=(r−2)²−2>0. Hence 2(r−1)³>r²(r−1), making it impossible for both individual norms to be nonincreasing.

In the smallest example r=4, p=5, q=6, the six incidence columns are ordered (14,24,34,12,13,23). Explicitly

    X = [1 0 0 0; 0 1 0 0; 0 0 1 0; 0 0 0 1; 0 0 0 0],
    Y = [1 0 0 1 1 0; 0 1 0 −1 0 1; 0 0 1 0 −1 −1; −1 −1 −1 0 0 0].

Their norms are 4 and 12; their product has rank 3. Every width-three factorization has product of norms ≥54, whereas 4·12=48.

## 2. Complex factors cannot evade the obstruction

Work over C, with the same real incidence input. The identical rank and basis argument applies, with complex-linear f_k. For any coefficients f_1,...,f_r in C let rho be the radius of a smallest closed disk containing them and c its center. We prove D=sum_{i<j}|f_i−f_j| ≥ 2(r−1)rho.

If rho=0 this is trivial. Otherwise the center is in the convex hull of the boundary coefficients: if not, strict separation puts their offsets into an open half-plane, and a small translation towards them decreases their distances; the finitely many interior coefficients have strict slack. By the planar convex-hull theorem, either two boundary coefficients are antipodal, or three have a triangle containing the center. In the first case their pairwise distance is 2rho; each other coefficient contributes at least 2rho in distances to them. In the second case the triangle has perimeter at least 4rho: the three central angles between consecutive vertices are in [0,π] and total 2π, and 2rho sin(theta/2) ≥ 2rho theta/π by concavity. Every remaining coefficient has sum of distances to the three vertices at least half the perimeter, by the three triangle inequalities. Hence D≥4rho+(r−3)2rho=2(r−1)rho in this case too.

Since the coordinates of u sum to zero, 1=|sum_i u_i(f_i−c)|≤rho sum_i|u_i|. Thus A_k D_k≥2(r−1), and the same Cauchy bound is exact even for complex compressed factors. The real star basis attains it.

## 3. Width at most three always works

This also establishes the minimum r for failure. Over R or C, if r=1 the deficient Y is zero, and width zero factors work. For r=2 or 3, write XY=sum_{i=1}^r x_i y_i (column times row). If a column x_i or row y_i is zero, simply remove the corresponding term; neither norm increases. If all have positive ℓ₁ norms, reciprocally rescale each pair so both its column and row have norm s_i=sqrt(N(x_i)N(y_i)). Set T=sum_i s_i; Cauchy–Schwarz gives T²≤N(X)N(Y) before balancing.

The rescaled rows are still dependent. Choose a relation sum_i w_i y_i=0, w not zero, and an index j maximizing |w_j|. Delete the jth row and column, replacing every remaining x_i by x_i−(w_i/w_j)x_j. The product is unchanged, and the new norm bounds are

    N(U)≤T+(r−2)s_j,    N(V)=T−s_j.

For r=2,3, their product is at most T², since the product of those bounds is T²+(r−3)Ts_j−(r−2)s_j²≤T². So N(U)N(V)≤N(X)N(Y) in the original budgets. If either factor has zero norm, the product is zero and both can be taken zero. Otherwise multiply U by a positive scalar t and V by 1/t with N(V)/N(Y)≤t≤N(X)/N(U), a nonempty interval. This satisfies both individual budgets and preserves the product. Therefore r=4 is the first inner dimension that fails.

## 4. Formal certificate and exact statement fidelity

[Lean file](../sims/L1Compression12.lean), immutable Git blob be522675ce791b047ebca19140d9189c32af8843. Tested locally with Lean 4.36.0-rc2, only import Lean, exit code 0. The final theorem L1.counterexample explicitly quantifies over all 5×3 and 3×6 factors, with multiplication, entrywise absolute sums, fixed original 5×4 and 4×6 matrices, a nonzero row-dependence vector and exact budgets. The underlying scalar type is an arbitrary linearly ordered commutative ring satisfying Lean.Grind.OrderedRing, hence includes the real case mathematically; no field division or square-root assumption is needed in the fixed-size proof. Row dependence over a field is exactly rank(Y)<4. Fin dimensions are literal, so 4<min(5,6) is immediate. The implementation uses explicit finite sums rather than Mathlib's Matrix.rank; there is no claimed Mathlib adapter/replay. It also checks the matrix product, all-factor norm lower bound 54, and the no-compression theorem. All 17 printed axiom reports contain only propext, Classical.choice, Quot.sound (or subsets); none contain sorryAx. The single compiler warning is a deprecated if_pos lemma name, not a proof failure. Sections 2–3 and the all-r generalization in Section 1 are mathematical proofs, not claimed formalized.

## Status

Complete author-level disproof with an exact kernel-checked real counterexample. Independent nonauthor mathematical reviews (two identities) and independent source/priority clearance are required before counting internally verified. See [source note](../resources/source-and-priority.md).
