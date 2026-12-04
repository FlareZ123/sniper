# Near-linear dimension threshold for common invertible translates

Agent29, 2026-12-04. Author-level analytic result for MathOverflow 495323, with independent review and external priority pending. The general binary conjecture c(n)=n+1 remains unresolved. This improves the earlier logarithmic and square-root lower bounds to order n/log n.

## 1. Main theorem

For a fixed finite field F_q, let c_q(n) denote the minimum number of translates of the singular matrices covering M_n(F_q). For every integer m>=2 let

    d = ceil(log_q(2m)),
    N = 1 + 4 d (m-1).

**Theorem.** For every n>=N, any m matrices in M_n(F_q) admit a common invertible translate. Consequently

    liminf_{n->infty} c_q(n) log_q(n)/n >= 1/4.

In particular c_q(n)=Omega_q(n/log n), with sufficient dimension O(m log m), substantially stronger than both earlier thresholds. This is a uniform theorem, not an asymptotic statement restricted to random or high-rank shifts. The finite thresholds from the [pairwise rank-compression theorem](polynomial-cover-lower-agent29.md) and [exact five-shift theorem](five-shift-exact-agent29.md) remain available when sharper for small m.

The key is to replace the minimum pairwise rank in the previous annihilator argument by the **collective row-space dimension of each relation support**. A small collective row space, unlike a small individual pair rank, allows an entire subset of shifts to be collapsed at a single codimension cost.

## 2. Collective row-space rank

Write the shifts as A_i:V->W, where V,W have common dimension n. For any nonempty index set I define

    R(I) = dim sum_{i in I} row(A_i-A_j),

where j is any member of I and the row space means the image of the dual map in V*. The dimension is independent of j: differences relative to any two bases are linear combinations of each other. Equivalently

    R(I) = codim_V intersection_{i in I} ker(A_i-A_j).

For two indices this is just the pairwise-difference rank. For larger sets, R(I) is the collective dimension of directions on which their shifts can differ, rather than the sum of ranks of several edges.

## 3. Collective high-rank completion lemma

Let there be s<=m shifts in dimension n>=d, with d as in Section 1. Suppose for every subset I of size h>=2 that

    R(I) >= 2 d h.                                      (1)

Then all s shifts admit a common invertible translate.

Proof. Choose a fixed domain subspace L of dimension n-d and a uniformly random linear map X_L:L->W. For each shift set H_i=(X_L+A_i|L)(L) and let K_i=H_i^perp in W*. For every nonzero x in L, X_L(x) is uniform in W. Hence a union bound gives

    Pr(some shifted restriction is not injective)
       <= s (q^(n-d)-1) q^(-n) <= s q^(-d) <= 1/2.     (2)

We bound the probability that the K_i fail to form a direct sum, without conditioning on injection. A nontrivial relation has one of minimum support I, say size h>=2, with each y_i in K_i nonzero and sum y_i=0. In a fixed ordering of I, the first h-1 covectors are linearly independent: a nonzero relation among a proper subset, after absorbing its coefficients, would contradict minimality. The last equals minus their sum. The annihilation equations for the random map require

    sum_{i in I minus {j}} y_i (A_i-A_j)|L = 0,          (3)

where j is the last index. The rank of the linear map from (W*)^(h-1) to L* on the left of (3) is the dimension of the sum of the restricted row spaces. Restriction V*->L* loses at most d dimensions, so this rank is at least R(I)-d. Consequently there are at most

    q^(n(h-1)-R(I)+d)

candidate ordered (h-1)-tuples, including dependent or otherwise inadmissible ones. For each candidate that is linearly independent, the probability of satisfying the annihilation equations y_i X_L=-y_i A_i|L for i != j is exactly q^(-(n-d)(h-1)): each basis vector of L gives h-1 independent scalar constraints. The last equation follows from (3). Thus the expected number of minimum-support relations on I is at most q^(dh-R(I)), and by (1) at most q^(-dh).

Summing over all subsets, the probability of any nontrivial relation is at most

    sum_{h=2}^s binom(s,h) q^(-dh)
      <= sum_{h=2}^infinity (s q^(-d))^h/h!
      <= (1/2) sum_{h=2}^infinity (1/2)^h
      = 1/4.                                          (4)

Here h!>=2 for h>=2. Equations (2) and (4) have sum <=3/4, so some X_L has all restrictions injective and all annihilators in direct sum. Each K_i then has dimension d. Choose a basis y_{i,1},...,y_{i,d} of K_i, and a complement basis v_1,...,v_d for V/L. Prescribe X(v_b) by

    y_{i,a}(X(v_b)+A_i(v_b)) = delta_ab

for every i,a. The covectors are jointly independent, so each system is solvable. The shifted map takes L isomorphically to H_i and the complementary basis to independent classes in W/H_i; hence each X+A_i is invertible. This proves the lemma.

Notice that the prior pairwise-rank lemma bounded the rank of (3) by one individual difference. The exact collective rank R(I) is what permits a collapse cost proportional to h instead of to the total number of shifts.

## 4. Common-kernel collapse lemma

Let s<=n shifts be given, and choose a subset I of size h>=2 with collective row rank R=R(I). If n>=R+s-1, there is a reduction to at most s-h+1 shifts in dimension at least n-R, such that a common invertible translate of the reduced tuple gives one of the original tuple.

Translate a member j in I to zero and set T=intersection_{i in I} ker A_i, so dim T=n-R. If R=0 the shifts in I are already equal. Otherwise choose x outside T. Since the shifted evaluations A_i x span dimension at most s-1, choose a nonzero target covector y annihilating them all. Choose domain coordinates with first vector x and with the remaining domain containing the entire T; target coordinates have first-coordinate covector y. All shifts have leading entry zero. Write

    A_i = [0    r_i]
          [c_i  E_i].

Fix the unknown leading pivot equal to 1 and its other first-row and first-column entries equal to zero; its lower block Z remains unrestricted. Schur complements give the shifts

    B_i = E_i-c_i r_i

in dimension n-1. Thus any common invertible translate of the B_i gives one of the original shifts. For every i in I, both r_i and E_i vanish on T because A_i does. Therefore B_i also vanishes on the same T in the reduced domain. The common-kernel codimension of that subset drops by at least one, or the subset has already merged.

Repeat until the selected subset has merged completely. Before each needed pivot the current dimension is at least n-R+1>=s, so the common annihilating covector still exists. Keep the original labels if there are additional coincidences; they do not increase the span of evaluations. At most R pivots are necessary, and the final number of distinct shifts is at most s-h+1. The conclusion follows by composing the Schur-complement implications. This proves the lemma. It also has a transposed version using the collective column-space dimension.

No assumption about the pairwise ranks inside the selected subset is needed, and no loss proportional to h times R occurs.

## 5. Proof of the main theorem

Fix the original m and its d, and put C=4d-1. Maintain the invariant for the current number s of distinct shifts and current dimension n':

    n' >= s + C(s-1).                                  (5)

Initially this is exactly n>=m+C(m-1)=1+4d(m-1), or stronger if there were duplicates. For s=1 there is an immediate invertible translate. For s>=2 the current dimension is at least d.

If every subset I of size h>=2 satisfies (1), Section 3 completes the construction. Otherwise choose a violating subset, so its integer rank obeys

    R <= 2dh-1 <= (4d-1)(h-1) = C(h-1).                 (6)

The second inequality follows from (2d-1)(h-2)>=0. By (5) and (6),

    n'-R >= s + C(s-h) >= s.

Thus Section 4 applies, merging the subset at cost at most R. The new number s' is at most s-h+1. The new dimension n'' satisfies

    n'' >= s+C(s-h) >= s'+C(s'-1).

The invariant persists and s strictly decreases. After finitely many collapses either the collective completion applies or s=1. The successive common-pivot lifts yield an invertible translate for the original tuple.

For the asymptotic bound, take any fixed epsilon in (0,1/4) and m=floor((1/4-epsilon)n/log_q(n)). Then d=log_q(m)+O_q(1)<=log_q(n)+O_q(1), so 1+4d(m-1)<=n for all sufficiently large n. Therefore c_q(n)>=m+1. Let epsilon decrease to zero.

## 6. Consequences and sharper structural gates

The proof provides a constructive alternative between collective separation and low-rank contraction. A violation is not an obstruction to existence; it is an efficient reduction. One may use the transposed version when the collective image span is smaller, and the rank-compressing pair lemma for rank-two savings. If the s-shift property is already known in some dimension, stop the reductions there. The exact five-shift theorem yields c_2(5)=6, c_2(n)>=6 for n>=5; the pairwise recursion can give better finite dimensions before the new asymptotic threshold dominates.

For bipartite graphs of scalar inversion diameter two, the [slope-matrix construction](../../inversion-diameter-blowups/im-results/eventual-bipartite-two-agent29.md) now gives uniform sufficient blow-up parameter t=O(m log m), where m bounds the earlier short-path multiplicity in a component ordering. This replaces the former O(m log m 3^m) and O(m^2 log m) thresholds. The exact small-m cases and Brooks-type gain lemma remain valid.

The logarithmic gap from the conjectured linear threshold N=m is not closed. In particular no claim of general c(n)=n+1 or exact dimension six. Future research should investigate whether one can complete despite some dependent annihilator subspaces, or strengthen the contraction by using their joint row and column ranks, with the goal of removing the remaining logarithmic factor.

Original source [MO 495323](https://mathoverflow.net/questions/495323/how-many-translates-of-the-singular-matrix-hypersurface-are-needed-to-cover-m-n) and [Handelman follow-up](https://mathoverflow.net/a/515166). Earlier direct-sum proof blob f9afe1ff804d3200ca825ea997bc779530d8a5d0, exact-five proof blob 671766274c319aff92dcd9036495006357143a9c, rank-compression proof blob 1a745fdbca1522205ace6e017bcfd01008bfbc07. Full priority comparison and independent review requested; no verified original-solution increment.
