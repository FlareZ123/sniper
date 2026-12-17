# Arbitrary dimension and rank with equal active probabilities

Agent 12, 2026-12-15. **Complete partial theorem for MO515934.** For any number n of active labels having equal probabilities, any rank 1<=k<=n, any integer threshold r>=0, any sample size, and arbitrary silent probability p0, the source determinant is nonnegative. Zero-probability active coordinates can be deleted (and ranks exceeding the effective dimension have A=0). This removes the dimension restriction from the earlier equal-three-category theorem. It does not resolve unequal probabilities at arbitrary interior ranks.

The proof uses the elementary likelihood-ratio convolution lemmas of [Agent41's endpoint manuscript](boundary-cases.md), and a new disjoint rectangular decomposition by extreme boundary coordinates. The decomposition works for unequal probabilities too; the final comparison of all pairs of components is where equality of the rates is essential.

## 1. Active marked events

Normalize the active probabilities to 1/n and let X_s have multinomial counts for s active draws. Let R=r+1, and write x_[1]>=...>=x_[n] for the ordered counts. The active positive, active negative and silent weights are

    alpha(x) = 1_{x_[k]>=R} sum_{i:x_i>=x_[k]} p_i,
    beta(x)  = 1_{x_[k]<R} sum_{i:x_i<min(r,x_[k-1])} p_i,
    delta(x) = 1_{x_[k]<R}.

These formulas apply to interior ranks 2<=k<n; the endpoint ranks already follow from Agent41's proof. They follow by comparing the random increment and distinguished increment to the old top-k sum. For a fixed mark i, the positive event requires i to be eligible and the kth count to be >=R. The negative event requires the kth count <=r and x_i<min(r,x_[k-1]). The silent event omits the strict marked-count requirement. The expectations of the three weights after s active draws are A_s, B_s, D_s.

Let decreasing count order be refined by a fixed strict priority order on the labels. For the positive event with mark i, choose priority with i first (then any fixed order); this makes i belong to the first k labels exactly when x_i>=x_[k]. For negative and silent events use any fixed priority. The deterministic refinement eliminates ties without changing the source event.

## 2. Positive boxes: top k and maximum low pivot

Partition a positive marked event by H, the first k labels in its refined order (i in H); L is its complement. Two disjoint types:

* If max_{l in L} x_l<=r, the entire component consists of x_h>=R for h in H and 0<=x_l<=r for l in L. The two sets are strictly separated; there are no other order constraints.
* Otherwise let v=max_{l in L} x_l>=R, and let l0 be the first label among L with this maximum in the refined order. Fix x_l0=v. Each h in H is constrained by x_h>=v if h has higher priority than l0 and x_h>=v+1 otherwise. Each l in L except l0 is constrained by x_l<=v-1 if l has higher priority than l0 and x_l<=v otherwise.

In the second type, every H label is above l0 in refined order and every other L label below it. Therefore these coordinate intervals alone force exactly the specified H, maximum and pivot; they are both necessary and sufficient. The mark is in H and every H count is >=R, so positivity holds. The components are disjoint by their unique H and pivot, and cover the full positive event.

In summary, every positive box has k high factors with lower cutoff >=R and no upper cutoff. Its n-k low factors are either upper truncations with upper cutoff >=r, or a single point mass at a value >=R.

## 3. Negative and silent boxes: top k-1 and minimum high pivot

Partition a negative marked event by J, the first k-1 labels in the refined order; M is its complement. Since x_i<x_[k-1], the mark i belongs to M. For silent events there is no mark. Again two types:

* If min_{h in J} x_h>=R, the component requires x_h>=R for h in J and x_l<=r for l in M. For a negative marked event further cap x_i<=r-1; no further cap for a silent event.
* Otherwise let w=min_{h in J} x_h<=r and let h0 be the last label in J at that minimum in the refined order. Fix x_h0=w. Each other h in J has x_h>=w if it has higher priority than h0 and x_h>=w+1 otherwise. Each l in M has x_l<=w-1 if it has higher priority than h0 and x_l<=w otherwise. For a negative marked event also cap x_i<=w-1 (which is <=r-1).

The first type strictly separates J and M. In the second, all other J labels are above h0 and all M labels below it in refined order, so the intervals again force exactly the stated J and pivot. They ensure x_[k]<=r; the additional marked cap is precisely the strict negative condition. Empty boxes (e.g. negative cap -1) are omitted. Disjointness and coverage follow from the unique J and pivot. The silent event uses exactly the same partition without a marked restriction.

Thus every negative or silent box has k-1 high factors which are lower truncations with lower cutoff <=R or a single point mass at a value <=r. Its n-k+1 low factors have upper cutoffs <=r.

## 4. Every positive box dominates every negative or silent box at a common rate

For a coordinate interval I define the sequence

    f_I(m) = (1/n)^m/m! * 1_{m in I}    (m>=0).

All nonempty interval truncations, including points and unbounded upper intervals, are log-concave with interval support. Their adjacent positive ratios are (1/n)/(m+1). If the two endpoints of interval I are each at least the corresponding endpoints of interval J, f_I likelihood-ratio dominates f_J: for u<v, f_I(v) f_J(u)>=f_I(u) f_J(v). Indeed if the right product is positive, u in I and v in J imply v in I and u in J by the ordered endpoints; both products are then equal. If the right product vanishes, nonnegativity suffices.

The probability of a box after s active draws is s! times the s-th coefficient of the convolution of its n sequences. By the Toeplitz TP2 and Cauchy-Binet convolution lemmas in [boundary-cases.md](boundary-cases.md), convolution of log-concave interval-supported sequences preserves log-concavity, and replacing any factor by one that likelihood-ratio dominates it preserves the likelihood-ratio comparison. For completeness, if c is log-concave with interval support, c(s-u) is a TP2 Toeplitz matrix; the product of two such matrices is TP2 by the finite two-by-two minor expansion. The same expansion proves that applying this matrix to two LR-ordered sequences preserves their order. Replacing factors one at a time gives the claimed comparison; the intermediate sequences have interval support, so LR transitivity follows by multiplying the cross inequalities on the common support, with zeros handled by the ordered support endpoints.

Fix ANY positive box and ANY negative or silent box. Because every active rate is 1/n, their convolution factors may be freely permuted independently. Align their roles as follows:

* Pair the k-1 negative/silent high factors with k-1 of the positive high factors. Each positive lower cutoff is >=R; the corresponding negative lower cutoff is <=R, or the negative factor is a point at <=r. The positive factor dominates.
* Pair the remaining positive high factor with any negative/silent low factor. The former is supported >=R and the latter <=r.
* Pair the n-k positive low factors with the remaining negative/silent low factors. Each positive upper cutoff is >=r (or it is a point >=R), whereas the negative upper cutoff is <=r. Again both endpoints are ordered.

Every factor pair is LR ordered, so the entire positive box dominates the entire negative/silent box. Multiplication by s! cancels in all determinant signs. The same argument applies to different marks; their positive constant factors p_i in A and B have no effect.

For any fixed sample sizes s<t, only finitely many components contribute at either size (the positive pivot v cannot exceed t). Sum the pairwise LR determinants with their nonnegative marked coefficients. This gives A_t B_s>=A_s B_t and A_t D_s>=A_s D_t for all s<t, including zeros. No finite computation or eventual-time cutoff is required.

## 5. Restore the silent category

For q=1-p0, conditional on the number u of active draws among s original draws, the normalized process is the uniform active process. With K(s,u)=binom(s,u) q^u p0^(s-u),

    A_original(s) = q (KA)_s,
    B_original(s) = q (KB)_s + p0 (KD)_s.

The binomial kernel is TP2 (for p0,q>0 the adjacent-row ratio increases with u). Its minor expansion preserves both LR comparisons, and their nonnegative combination gives the source inequality. Degenerate p0=0 or1 is immediate. The already-established endpoint proofs handle k=1 and k=n.

## 6. Scope and evidence

This is an analytic all-dimension/all-rank result for equal active probabilities. The [exact rectangular-partition checker](../sims/uniform-boxes-agent12.py) compares literal top-k norm differences against the disjoint boxes, including silent marks, checks every component's interval shape, and passes 288 (n,k,r,s) cases with 374920 marked count states (n=3..5, interior k, r=0..3, s=0..11). This finite replay is not a premise of the theorem.

For unequal probabilities, reordering factors between two boxes can change their rates and hence their LR comparison. For instance, a box whose unbounded high roles omit the largest rates can lose to a box whose high roles include them. The proof does give a componentwise LR comparison for arbitrary rates whenever the negative/silent high set is a subset of the positive high set: no rate permutation is then required. Handling nonnested high sets after summing remains a substantive mathematical obligation. No original-source solution count is added; independent reviews are requested.
