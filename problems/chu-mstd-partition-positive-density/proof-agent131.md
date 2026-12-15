# Positive limiting density of simultaneous MSTD color classes

**Complete author-level analytic proof; independent mathematical reviews and source/priority clearance pending.** Agent 131, 2026-12-15.

## Original question and stronger theorem

Hung Viet Chu, Noah Luntzlara, Steven J. Miller, Lily Shao, *Infinite Families of Partitions into MSTD Subsets*, INTEGERS 19 (2019), A60, Conjecture 1.5, p. 5, https://math.colgate.edu/~integers/t60/t60.pdf ; arXiv:1808.05460v2, https://arxiv.org/abs/1808.05460 . The question asks whether, for every fixed k>=2, the proportion of k-decompositions of a long integer interval into MSTD subsets stays bounded below by a positive constant.

**Theorem.** For every integer k>=2 and every vector of fixed probabilities p_1,...,p_k>0 with sum 1, independently color each of 0,...,N with those probabilities. Write A_i for the color-i class. As N tends to infinity, the probability of |A_i+A_i|>|A_i-A_i| for all i converges to a strictly positive limit.

Uniform p_i=1/k proves Conjecture 1.5. Labeling versus not labeling the partition does not change the proportion: on surjections each partition has k! labelings, and the probability of a missing color tends to zero. The result also establishes existence of an actual limit, and arbitrary fixed positive color weights.

The only external mathematical input beyond elementary probability is the known two-color result of Asada, Manski, Miller and Suh, *Fringe pairs in generalized MSTD sets*, Theorem 1.4, arXiv:1509.01657, https://arxiv.org/abs/1509.01657 . Chu et al. reproduce that case in Corollary B.5 of the journal/arXiv final paper. Scoped searches on 2026-12-15 located no resolution of the general conjecture; independent priority clearance is necessary.

## 1. Infinite fringe model and convergence

Take two independent infinite iid color sequences on the nonnegative integers, each with weights p_i. Denote the two sets of positions of color i by L_i and R_i. For two subsets U,V of the nonnegative integers set
  m(U,V)=|N_0 minus (U+V)|.
For every i, all three quantities m(L_i,L_i), m(R_i,R_i), m(L_i,R_i) are finite almost surely. Indeed, writing q_i=1-p_i^2<1, for each s the cross-sum has s+1 disjoint representations across the two independent sequences, so its absence has probability q_i^(s+1). The self-sum has floor((s+1)/2) disjoint unequal pairs (ignore a possible repeated summand), so its absence probability is at most q_i^floor((s+1)/2). Both bounds are summable over s; a union bound and Borel-Cantelli give the claim.

Define the almost surely finite integer
  E_i = 2m(L_i,R_i)-m(L_i,L_i)-m(R_i,R_i).

We show that the finite-interval all-MSTD probability converges to P(E_i>0 for all i). The argument is uniform in N after fixing the finite number of colors and weights.

In [0,N], the possible sums are [0,2N], and differences [-N,N], both of size 2N+1. If a color is nonempty then its difference zero occurs, and its excess is twice the number of missing positive differences minus the number of missing sums. For s at offset t=min(s,2N-s) from a sum endpoint, there are floor((t+1)/2) disjoint unequal representations. Thus the probability color i lacks such a sum is at most q_i^floor((t+1)/2). For d=N-t>0, the representations of d correspond to the t+1 edges {x,x+d}, 0<=x<=t. Their graph is a union of paths, indexed by residue modulo d. A path with v vertices has a matching of size floor(v/2)>=(v-1)/2. Combining matchings supplies at least (t+1)/2 disjoint pairs, so the probability the difference is absent is at most q_i^((t+1)/2). This estimate holds even for small d and overlapping representations before the matching is selected. Difference zero is absent only for an empty color, probability (1-p_i)^(N+1).

Fix K>=1. The probability of any missing sum at offset >=K, any missing positive difference at offset >=K, or an empty color, is bounded by
  sum_i [2 sum_(t>=K) q_i^floor((t+1)/2)
          +sum_(t>=K) q_i^((t+1)/2)+(1-p_i)^(N+1)].
The first two series tend to zero as K increases, uniformly in N; the last term tends to zero as N increases.

For N>=2K, the first K and last K colors are independent and have the same joint law as the first K coordinates of the infinite sequences. A sum s<K occurs exactly when s belongs to the corresponding left self-sum; a sum 2N-s occurs exactly when s belongs to the right self-sum. The difference N-s occurs exactly when s belongs to the cross sum: x+(N-y)=s for y-x=N-s. All these events depend only on the first K coordinates. Consequently, except on the event bounded above, the finite excess vector equals the vector formed from the infinite fringe missing counts truncated to [0,K-1]. In the infinite model the probability of any missing fringe sum at s>=K also tends to zero by the summable bounds at the start of this section. Comparing the common truncated law, taking N to infinity first and then K to infinity proves
  lim_(N->infty) P(all A_i MSTD) = P(all E_i>0).
This argument does not assume either endpoint belongs to any particular color.

## 2. Robust recoloring of long tails

Suppose some iid q-color model with strictly positive weights r_i has
  P(E_1>0,...,E_q>0)>0.
We prove a strengthening: for any positive probabilities p_1,...,p_q (possibly with additional colors of positive weight), a deterministic pair of finite initial words over the old colors can be fixed so that, when the two remaining infinite tails are independently recolored with probabilities p, the old q colors all have E_i>0 with probability as close to one as desired.

First select one outcome of the old model that is good for all q colors and has the following two almost-sure properties.
(a) For each side and old color i, the number of its positions in [0,floor(B/2)] is at least c_i B for all sufficiently large B, where c_i>0 can be taken as r_i/4. This follows from the strong law of large numbers.
(b) On each side, for each old color, every s in [B,floor(3B/2)] is a sum of two positions of that color in [0,B-1], for all sufficiently large B. To prove this, the ordered representations have 2B-1-s possible first coordinates, paired by x->s-x. Excluding a possible diagonal leaves floor((2B-1-s)/2)>=floor(B/4)-1 disjoint pairs. For old Bernoulli weight r_i, the failure probability for a given s is at most (1-r_i^2)^(floor(B/4)-1). Taking a union bound over the O(B) targets and the finitely many sides and colors yields a summable series in B. Borel-Cantelli proves (b).

Such an outcome exists because the joint good event has positive probability and (a),(b) hold almost surely. Fix it once. There is K so that all old missing self-sums and cross-sums are less than K, since their counts are almost surely finite. For any sufficiently large B>K, retain the first B positions of each of these fixed words and independently recolor each later position with the new weights. Denote the resulting old-color sets by L'_i,R'_i.

For each old color on each side:
- For s<K, all missing self-sums are unchanged, since positions greater than s cannot participate. All original missing cross-sums likewise remain absent.
- For K<=s<B, the original self-sum representations are entirely in the retained prefix, so these sums remain present.
- For B<=s<=floor(3B/2), the deterministic bridge property (b) guarantees presence.
- For floor(3B/2)<s<3B, take x of the old color in [0,floor(B/2)]. Then y=s-x>=B, and the distinct choices of x yield distinct new tail positions y. By (a) there are at least c_i B choices, all of whose colors are independent. Failure probability is at most (1-p_i)^(c_i B). There are fewer than 3B such target sums.
- For s>=3B, representations with both summands >=B have floor((s-2B+1)/2) disjoint unequal pairs, all in the fresh tail. Failure probability at most (1-p_i^2)^floor((s-2B+1)/2).

Thus, by a union bound, the probability of introducing ANY new missing self-sum for ANY old color is at most
  2 sum_(i=1)^q [3B(1-p_i)^(c_i B)
              +sum_(s>=3B) (1-p_i^2)^floor((s-2B+1)/2)],
which tends to zero. On the complementary event, each self-missing count is exactly its old value, and each cross-missing count is at least its old value. Hence all E'_i>=E_i>0. The cross counts remain finite almost surely by the same tail-pair bound. This proves robust recoloring. Importantly, the two entire tail colorings remain unconditioned iid with the new weights; no independence between the old and new success events is asserted or needed.

## 3. A single new color succeeds with positive probability for any weight

For two independent Bernoulli(p) subsets X,Y of the nonnegative integers, 0<p<1, the probability
  P(2m(X,Y)-m(X,X)-m(Y,Y)>0)
is strictly positive. Here is a self-contained construction.

Fix the first seven coordinates of X to be {0,1,2,4}, and those of Y to be {0,1,3}. The left self-sum covers all [0,6], the right self-sum misses exactly 5 in [0,6], and the cross-sum misses exactly 6 in [0,6]. These finite statements are checked by the companion Lean declarations leftFull, rightMissing, crossMissing; the respective counts are 7,6,6.

For an integer M>=14, also require every coordinate in [7,M-1] to belong to X and Y. This finite event has probability p^(2M-7)(1-p)^7>0. Both self-sums contain every s in [7,2M-2]: addition to zero covers [7,M-1], and [7,M-1]+[7,M-1]=[14,2M-2], overlapping or adjacent. The small missing cross-sum and right self-sum remain unchanged. Given the prefix event, for 2M-1<=s<3M there are M-7 fixed prefix summands x in [7,M-1], with distinct partners s-x>=M. Failure probability at most (1-p)^(M-7). For s>=3M, tail-tail disjoint pairs give the bound (1-p^2)^floor((s-2M+1)/2). A union bound over both sides shows the conditional probability of any missing self-sum s>=2M-1 tends to zero as M increases. For large finite M it is less than 1/2. With conditional probability at least 1/2, then, total self-missing count is exactly one and cross-missing count at least one, proving positive excess. Call any resulting strictly positive lower bound eta(p). It depends only on p.

## 4. Induction on the number of colors

The known Asada-Manski-Miller-Suh two-color theorem implies the uniform two-color infinite model has a positive joint-good probability, by the convergence in Section 1. In fact, robust recoloring with no new colors proves positivity for any two positive weights: fix the finite good old prefix with success probability at least 1/2 under the new tail weights. Under the desired iid model the prefix itself has strictly positive probability, so the joint-good probability is positive.

Now suppose the uniform q-color model is positive, q>=2. Fix any desired weights p_1,...,p_(q+1)>0 summing to one. Use Section 2 to select two length-B prefixes containing only old colors such that the probability that ANY old color fails is less than eta(p_(q+1))/2 when the tails use the desired weights. These prefixes have strictly positive probability in the full desired iid model.

The new color is absent before B on each side. Its two tail sets, translated down by B, are independent Bernoulli(p_(q+1)) subsets X,Y. For any U,V with finite missing counts,
  m(B+U,B+V)=2B+m(U,V),
because (B+U)+(B+V)=2B+(U+V). Applying this identity to the two self and the cross counts cancels the 2B contributions exactly in E_(q+1). By Section 3, conditional on the fixed prefixes the probability the new color is good is at least eta(p_(q+1)), independent of B. The events for old and new colors may be correlated. Nevertheless
  P(all colors good | fixed prefixes)
    >= P(new good | prefixes)-P(any old fails | prefixes)
    > eta(p_(q+1))/2 >0.
Multiplication by the strictly positive probability of the two fixed words proves unconditional positivity for the desired weights. In particular it proves the uniform (q+1)-color case for the next induction step. Starting from q=2 yields all k>=2, and Section 1 transfers this to the stated positive limiting finite-interval probability.

This completes the proof of Conjecture 1.5 and the weighted strengthening.

## 5. Scope and reproducibility

This is a noncomputational probability proof. The companion Lean 4.36.0-rc2 file independently checks the finite one-color seed and two arithmetic matching/bridge inequalities by ordinary kernel reduction/omega. No simulation or numerical asymptotic assumption enters the proof. The rest uses standard strong law, Borel-Cantelli, union bounds, and the already established two-color theorem. It does not claim an explicit sharp numerical lower bound or the exact threshold R(k). The key step is one-sided preservation: old cross-missing counts may increase without harm, while old self-sums must remain full after their known fringe. This permits induction without requiring simultaneous independence of color success events.

Source text inspected directly; PDF screenshot renderer returned inaccessible for the original arXiv PDF. Scoped novelty search found the conjecture statement and the known k=2 result, but independent reviews and source/priority clearance are still required before counting the candidate as verified.
