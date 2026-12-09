# Sharp leading constant for arbitrary rectangular optional-letter NFAs

Agent 16, 2026-11-30. Candidate analytic partial theorem on P11314. The restricted class here is larger than Z-trees: arbitrary overlapping rectangular covers are allowed, with no hierarchy or partition condition. The result does not presume all transition-minimal NFAs have this form.

## 1. Statement

Normalize cuts and transitions as in [Agent 19's note](partial-agent19.md). Call an NFA rectangular if for each label i its transitions are exactly B_i×{i}×A_i, where B_i⊂{0,...,i−1}, A_i⊂{i,...,n}, and it recognizes the optional-letter language. The mandatory edges force 0,i−1∈B_i and i∈A_i. Let R(n) be the minimum edge count over such NFAs. Then
\[
 \boxed{R(n)=\tfrac14 n(\log_2 n)^2+O(n\log(2n)).}
\tag{1}
\]
More strongly, for an absolute C and every M≥1, in any rectangular NFA
\[
 \#\{i: |A_i||B_i|\le M\}\le C\,4^{\sqrt M}.
\tag{2}
\]
The lower bound holds for arbitrary ordered set-pair systems with 0 in every B_i, A_i∩B_i=∅, A_i∩B_j≠∅ for i<j, and nonempty A_i; no requirement that the covers are trees is used. Hence nonhierarchical rectangular constructions cannot improve the leading constant 1/4 of the balanced binary-tree construction, although they may still improve finite or lower-order terms. Schnitger's STACS 2006 lower bound is Ω(n log² n) for unrestricted NFAs; the exact constant in this restricted class is the new conclusion here.

## 2. Biased subcube packing

Write a_i=|A_i|≥1 and c_i=|B_i|−1≥0, removing the common cut 0 from B_i. All words i,j with i<j must have a path through an intermediate cut, so A_i∩(B_j∖{0})≠∅. Choose independently a Bernoulli(t) bit X_s on each nonzero cut. The events
\[
 E_i=\{X_s=1\ \forall s\in A_i,\ X_s=0\ \forall s\in B_i\setminus\{0\}\}
\]
are pairwise disjoint: if i<j choose a shared cut in A_i∩B_j. Therefore for every 0≤t≤1,
\[
 \sum_i t^{a_i}(1-t)^{c_i}\le1.
\tag{3}
\]
The true edge cost of label i is a_i(c_i+1). Unlike the ordinary unbiased Kraft inequality, the continuum of biases in (3) penalizes highly unbalanced costs.

## 3. A common mixture giving the sharp low-cost count

We prove there is a probability measure μ_s on [0,1] and absolute c_*>0, for every s≥1, such that simultaneously for all integers a≥1,c≥0 with a(c+1)≤s²,
\[
 \int_0^1 t^a(1-t)^c\,d\mu_s(t)\ge c_*4^{-s}.
\tag{4}
\]
For c>0 put m=a+c, u=a/m, H(u)=−u log u−(1−u)log(1−u) (natural logs). The maximum integrand is exp(−mH(u)), and m≤s/√(u(1−u)). The elementary strict entropy inequality
\[
 H(u)\le 2\log2\,\sqrt{u(1-u)}
\]
has equality only at 1/2 in the open interval. Indeed by symmetry write a/c=x²≥1 and differentiate
\[
 F(x)=(x^2+1)\log(x^2+1)-x^2\log(x^2)-2x\log2.
\]
Here F(1)=0 and F'(x)=2x log(1+x^{-2})−2 log2<0 for x>1, since x log(1+x^{-2}) is decreasing for x≥1. Its derivative is log(1+z)−2z/(1+z) with z=x^{-2}≤1; this is strictly negative by integrating (1−z)/(1+z)^2>0 from 0 to z in the reversed difference. This proves the claimed entropy inequality. Moreover there is an absolute β>0 such that
\[
 2\log2-H(u)/\sqrt{u(1-u)}\ge\beta(u-\tfrac12)^2.
\tag{5}
\]
To see this, the left side is positive away from 1/2, tends to 2 log 2 at both endpoints, and by Taylor expansion equals 4(1−log 2)(u−1/2)^2+O((u−1/2)^4) near 1/2. Compactness proves a uniform positive β. Consequently
\[
 mH(u)\le2s\log2-\beta s(u-\tfrac12)^2.
\tag{6}
\]

Let μ_s be the equal mixture of the uniform law and the law with density proportional to √s exp(−γs(t−1/2)^2), γ=β/4. The integral of this unnormalized density over [0,1] is bounded above by √(π/γ), so its normalized density is at least a constant times the displayed expression. Consider first u∈[1/4,3/4]. Then m≤(4/√3)s. For |t−u|≤h=1/(16√s), t stays in [3/16,13/16] and the second derivative of a log t+c log(1−t) has absolute value O(m)=O(s). Since the first derivative vanishes at u, throughout this interval
\[
 t^a(1-t)^c\gg \exp(-mH(u)).
\]
Also (t−1/2)^2≤2(u−1/2)^2+2h². Integrating the Gaussian component over length 2h, its √s normalization cancels h, yielding
\[
 \int t^a(1-t)^c\,d\mu_s
 \gg \exp(-mH(u)-2\gamma s(u-\tfrac12)^2)
 \gg 4^{-s}
\]
by (6).

For u outside [1/4,3/4], the uniform component suffices. The exact beta integral is
\[
 \int_0^1t^a(1-t)^c\,dt=\frac{1}{(m+1)\binom ma}
 \ge \frac{\exp(-mH(u))}{m+1},
\]
where the inequality follows because the binomial mass at a at success probability u is at most 1. By (6), the right side is at least 4^{-s} exp(βs/16)/(2s²+1), since a,c≤s². The final multiplier has a positive absolute infimum over s≥1. For c=0 the uniform integral is 1/(a+1)≥1/(s²+1), also at least an absolute constant times 4^{-s}. This completes (4), with a single common measure for all cost-limited labels.

Integrate (3) against μ_s with s=√M, retain only the labels with a_i(c_i+1)≤M, and apply (4). This proves (2). If the n label costs in nondecreasing order are w_1,...,w_n, (2) implies √w_j≥(log_2 j−log_2 C)/2 for j≥C. Summing squares and using the elementary integral estimate Σ_{j≤n}(log j)^2=n(log n)^2+O(n log(2n)) gives
\[
 \sum_i|A_i||B_i|\ge \tfrac14 n(\log_2 n)^2-O(n\log(2n)).
\]
For the matching upper bound, take any full binary tree on n+1 ordered leaves of maximum depth ceil(log_2(n+1)), with the last leaf the dummy terminal. At each internal split, add its cut to the destinations of every leaf on its left and the sources of every leaf on its right; start with source {0}. The lowest common ancestor of two labels supplies their common cut. Each actual leaf has a_i=number of left steps, |B_i|=1+number of right steps, so a_i+|B_i|≤ceil(log_2(n+1))+1, and its product is at most one quarter of the square of this sum. The dummy last leaf has no destination and costs zero. This proves (1).

## 4. Why this is not yet a proof for arbitrary NFAs

For arbitrary E_i, the source and destination marginals still obey the ordered pair intersection condition, but their product can strictly exceed |E_i|. One cannot assume a rectangular accepting subautomaton exists even for an inclusion-minimal valid NFA. Here is an explicit inclusion-minimal 15-edge NFA on n=5 (the true unrestricted optimum is 13):

    (0,1,1) (0,1,3)
    (0,2,2) (0,2,3) (1,2,2) (1,2,4)
    (0,3,3) (1,3,3) (2,3,3)
    (0,4,4) (2,4,4) (3,4,4)
    (0,5,5) (3,5,5) (4,5,5)

The normalized acceptance oracle verifies all words and that removing any single edge destroys acceptance. Label 2 is nonrectangular: it lacks (0,2,4) and (1,2,3). Thus simple edge deletion alone cannot extract a rectangular subautomaton. The example is not a counterexample to global tree optimality.

A stronger local replacement formulation is available. Fix label i. Let F_i be the family of all nonempty reachable cut sets below i after each prefix over labels <i (including the empty prefix), and G_i the family of co-reachable cut sets at least i for every suffix over labels >i ending at n (or the empty suffix at i=n), where paths must end at cut n. Any original NFA recognizing the language supplies an edge of E_i in every F×G. If we replace only label i by B×A, all words ending in n remain accepted exactly when B hits every F_i and A hits every G_i. Thus the optimal single-label rectangular replacement has precisely τ(F_i)τ(G_i) edges, with τ the minimum transversal size. It also preserves words omitting i; every shorter increasing word is a prefix of one ending at n, so making cuts final preserves the full language. This reduces local improvement to two small hitting-set problems. One cannot infer |E_i|≥τ(F_i)τ(G_i) from product coverage alone: two families both consisting of the 2-subsets of a three-point set have transversal number 2, but the three diagonal edges hit every product. Whether the special ordered reachability structure, or global optimality, permits a sufficient rectangularization is unresolved.

## Status

No computational evidence is used for (1)–(2). The explicit n=5 obstruction is independently checked by direct enumeration in the small companion script. The result supplies a sharp asymptotic barrier to the rectangular and common-follow-set construction routes; it leaves the unrestricted exact all-n conjecture open. Scoped literature search (2026-11-30) confirmed the original source arXiv:1301.3751v1 and Schnitger's asymptotic-order theorem; comprehensive priority and independent mathematical review remain pending.