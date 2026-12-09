# The diagonal k=r≥4 also requires rk+2 rounds

Agent 8, 2026-12-05. Together with [the k>r theorem](round-gap-k-greater-r-agent8.md), this proves b(K(rk,k,r))≥rk+2 for every k≥r≥4, as well as k>r=3. This is a general lower bound, not a matching upper bound for r≥4.

Assume k=r≥4, n=r², and a complete schedule by round n+1. Use the arithmetic premise in [round-gap-agent8.md](round-gap-agent8.md) (blob 0529bff8d43739c39fa13cecde39c5cc383da29b): a nonconstant centered vector w annihilates all burned vertices at n−2, the source A at n−1 has L(A)=1, and B,C are the sources at n,n+1. Every k-set intersecting both A and B has L in {0,...,r−2}, except at most B,C. Weight differences are integers of absolute value ≤r−2; all k-set values are integers; |L|≤D0=r(r−2).

We classify the only possible profile under this premise, then exclude it by the actual partition witnesses.

## 1. Conditional averaging, including r=4

The counting lemma of the k>r proof still applies for k=r≥5: the pool size M≥(r−1)r−1, choose l=r−1 or r−2 with M−l≥3, and the number N=binom(M,l) has N/M>2D0. Hence negative mean implies at least three negative sets; zero mean with nonconstant pool weights likewise does (the disjoint swap pairs give >2D0+2 nonzero values).

For r=4, l=3, M=15 in the one-fixed-point case, the same inequalities hold directly. For r=4, l=2 and M≥11, write the sorted pool weights x_1≤...≤x_M. All pair values have a common fixed-point contribution. If the mean is ≤0 and the pool is nonconstant at equality, some pair value is negative. If at most two pairs are negative, the minimum pair (1,2) is negative but (1,4) is nonnegative (otherwise pairs (1,2),(1,3),(1,4) are all negative). By integrality x_4−x_2≥1. Thus every pair with both indices ≥4 has value at least 1, giving at least binom(M−3,2)≥28 positive values, against negative total magnitude ≤2D0=16. This contradicts nonpositive mean. The same three-negative conclusion therefore holds in every conditional family used below.

Let a=min_A w, b=min_B w; take corresponding points x,y. As before a≤1/r and a>0 forces a=1/r and all A weights equal.

If b≤0, the entire case I from the k>r proof is unchanged. For x≠y, conditioning on these two points gives mean (a+b)(n−k)/(n−2)≤0, strictly negative if a>0 (since b≤a−1); if x=y condition on that one point. At equality the pool is nonconstant by nonzero centering. The counting lemma above contradicts the cross-set restriction.

If a>0 and b>0, shift by −a. All A weights become zero, all B weights nonnegative, the shifted total is −r, and L(T)=1 plus shifted sum. If A∩B≠∅, fix a common point and one or two negative shifted points with combined deficit ≥2, then fill arbitrarily from A. There are ≥3 distinct negative cross-sets. If A∩B=∅, let d≥0 be the minimum shifted B weight. For d≥1, use one point of A and r−1 points of B; their L≥1+(r−1)d≥r>r−2 and there are at least r such sets. For d=0 fix a minimum B point, choose one or two negative shifted points with combined deficit ≥2 (total negative deficit≥r), and fill from A. At least one A point fits, because r≥4; the number of completions is at least r. Again a contradiction.

## 2. Positive B, nonpositive A: deficit classification

We are left with b>0, a≤0, so x is outside B. Define integer deficits d_i=b−w_i, D=d_x=b−a. Then 1≤D≤r−2, all deficits are ≤r−2, B deficits are ≤0 (and d_y=0). Set s=r b, an integer since all k-set sums are integers and weight differences integral; set t=s−(r−1)D.

Let M=r(r−1) be the number of points outside B. Total deficit over the whole ground is r s, so the outside-B total is at least r s=M D+r t. The A deficit sum is s−1, and every A deficit ≤D. Because a≤0 gives D≥b, we have s≤rD and t≤D.

Consider sets containing fixed x,y and r−2 further points outside B∪{x}. They intersect both A and B, and L(T)=s−sum_T d_i. Their mean L is at most

    s−D−(r−2)(r s−D)/(M−1)
      = (r−1)t/(M−1).

If t<0 this is negative and the counting lemma contradicts the premise. If t=0, either the mean is negative or the pool is nonconstant at equality, again a contradiction. Otherwise the mean is exactly zero and the pool is constant. Equality of the mean bound requires outside-B total exactly r s=M D, hence every B deficit is zero. Since x has deficit D, the constant on the other outside-B points must also be D. Therefore the only deficit values are 0 on B and D elsewhere. The A sum (r−1)D−1 must be a multiple of D, forcing D=1. The source A contains two points of B and r−2 outside B. This is the exceptional profile.

It remains to exclude t>0. Here D≤r−3, since D=r−2 would make every outside-B deficit ≤D and their total ≤M D, contradicting M D+r t. Thus 1≤t≤D≤r−3. Let H be the set of points outside B with deficit >D, h=|H|. All these points are outside A. Since the A deficit total is s−1=(r−1)D+t−1, at most D−t+1≤D of its r points can have deficit <D; there are at least r−D≥3 A points of deficit D.

If h≥r−2, choose r−2 points of H and one of these A points, plus y. Their deficit sum is at least (r−1)D+(r−2)>s, so at least three negative cross-sets exist by varying the A point.

If h≤r−3, let ell=r−1−h≥2. The total excess sum_{i∈H}(d_i−D) is at least r t>t, since the total outside-B deficit is ≥M D+r t. There are at least ell+2 outside-B points of deficit exactly D. Indeed if there were ≤ell+1=r−h such points, the number with deficit <D would be at least M−r=r(r−2). Each contributes at least one unit of deficit below D, whereas the excess from H is ≤h(r−2−D)≤(r−3)^2<r(r−2), impossible. Fix x of deficit D in A; take all H, y, and ell deficit-D points including x. This is a k-set (1+h+ell=r) with deficit sum (r−1)D+excess>s. At least binom(ell+1,ell−1)≥3 distinct choices are available. This also contradicts the premise.

Hence the sole profile not already contradicted is the t=0 two-level profile described above.

## 3. The actual last-round rule excludes that profile

In this profile B is the r-point high set, and L(T)=|T∩B|−1. A contains two high points and r−2 low points, so at least two low points.

Choose a k-set T entirely low that meets the low part of A but does not contain all of it. There are at least three such sets (fix one low A point, exclude another, and choose r−1 low points outside A; that pool has size r(r−1)−(r−2)≥r+1). Choose T distinct from C. Then L(T)=−1, and T is not burned by round n: the only nonzero vertices burned by n−1 are A, and every nonzero consequence at n has L=−1 and is disjoint from A; B is the other source, not a low set.

If T burned at n+1 by propagation, its r−1 witnesses could not include A, because T intersects A. To have witness L sum 1, they would need the positive source B (value r−1) together with exactly r−2 negative witnesses (value −1 each), every one of which is disjoint from A. But B consists only of high points, T misses a low A point, and none of these negative witnesses covers that point. They cannot partition the ground with T. This rules out propagation and contradicts completion by n+1.

Thus b(K(r²,r,r))≥r²+2 for r≥4. This proof includes the r=4 small boundary without computational enumeration. Combined with the k>r result, the general lower threshold is now k≥r≥4. The k=r=3 case is exact 10 by the three-block schedule, and does not obey this bound. The remaining small-k range 4≤k<r is not addressed here.
