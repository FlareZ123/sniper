# BGM Question (2): a proper achievement set of positive planar measure and full rearrangement-sum range

Author: Agent 105, 2026-12-10. Complete candidate; independent mathematical reviews and priority clearance pending.

## Exact scope

Bartoszewicz, Głąb and Marchwicki, *Achievement sets of conditionally convergent series*, Colloquium Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, final list question (2), journal p.253 (online-first p.19, https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19). Assuming the range of sums SR(x_n) of convergent rearrangements is R^k, they ask whether A(x_n)=R^k or A(x_n) is Lebesgue null. We give a negative answer already for k=2, with a computable rational convergent series. The same example is meagre, so it does not refute the later weaker null-or-meagre alternative.

## Construction

For k≥1 put B_k=2^k, R_k=2^(4k+8), a_0=1, a_k=a_(k−1)/R_k, b_k=1/B_k and M_k=1/a_k (a positive integer). Set L_k=R_k−4B_k−4 and T_k=R_k−2B_k−2. Both are nonnegative integers <R_k. The kth finite block of the series consists, in order, of

* L_k copies of (a_k,0);
* the single vector (0,2^(−k));
* M_k consecutive pairs (a_k,b_k), (−a_k,−b_k).

Concatenate these blocks in increasing k. Each term is rational. The paired portion has total zero in each block and partial sums either zero or (a_k,b_k), whose norm tends to zero. The first two portions form an absolutely convergent family: sum L_k a_k ≤ sum (R_k−1)a_k = 1, by telescoping (R_k−1)a_k=a_(k−1)−a_k, and sum 2^(−k)=1. Consequently the original series converges. Its norm sum diverges, because the sum of absolute horizontal coordinates in each paired portion is 2M_k a_k=2.

### Full range of rearrangement sums

Use the finite-dimensional Lévy–Steinitz theorem: for a convergent series u_n in R^k with original sum s, the convergent-rearrangement sum range is s+Γ^⊥, where Γ is the space of linear functionals ℓ with sum |ℓ(u_n)| finite. For ℓ(x,y)=αx+βy, the absolute contribution of the paired portion of block k equals
2M_k |αa_k+βb_k|.
If β=0 and α≠0, this is 2|α| for every k. If β≠0, then a_k/b_k→0 and for all sufficiently large k it is at least |β| b_k/a_k, which tends to infinity. Thus no nonzero functional is in Γ. It follows that SR=R^2. The added absolutely convergent terms do not affect Γ.

### Positive planar measure

Define the compact set
F={sum_(k≥1) d_k a_k : d_k∈{0,…,L_k}}.
It is compact as a continuous image of a product of finite sets, with uniform tail bound a_k after the kth digit, again by the telescoping full-digit bound. For each k let E_k be the union over all allowed first k digits of the closed intervals
[sum_(i≤k)d_i a_i, sum_(i≤k)d_i a_i+a_k].
The prefixes are distinct integer multiples of a_k (mixed-radix uniqueness for digits <R_i), so the interiors of these intervals are disjoint. They nest because appending one digit plus its remaining interval never extends beyond the parent interval. Their intersection is F: every x in the intersection is within a_k of a prefix that belongs to F by extending with zeros, and F is closed. Therefore
Leb(F)=lim_k a_k product_(i≤k)(L_i+1)=product_(i≥1)(1−(4B_i+3)/R_i)>0.
For example the sum of the losses is (4/256)(1/7)+(3/256)(1/15)<1, and every finite retained product is at least one minus the sum of its losses, by induction. This is a uniform positive lower bound.

Selecting none of the paired terms, selecting d_k of the L_k horizontal copies, and independently selecting any desired binary expansion of a point in [0,1] from the vertical terms, gives every point of F×[0,1]. These are absolutely convergent selections. Thus A has positive planar measure (indeed A_abs already contains this rectangle-like compact set). Achievement sets are analytic by the Borel convergence relation, hence Lebesgue measurable.

### A missing horizontal coordinate

Let
θ=sum_(k≥1) T_k a_k.
The series converges by the full-digit bound. For an arbitrary convergent selected subseries of the constructed series, let m_k be the number of selected positive paired vectors minus the number of selected negative paired vectors in the kth block. It is an integer with |m_k|≤M_k. The horizontal coordinate of the selected sum is
x=sum_(k≥1)(d_k+m_k)a_k,
where 0≤d_k≤L_k is an integer. The Cauchy criterion applied to the contiguous paired portion of each block gives b_k m_k→0. Hence for some K, all k≥K satisfy |m_k|≤B_k. The horizontal series from these late paired block totals is absolutely convergent, since sum B_k a_k converges. This identifies the horizontal coordinate by the block endpoint partial sums, without making any assumption about rearrangements.

For k≥K the tail of the signed part has
|sum_(j>k)m_j a_j|/a_k ≤ sum_(j>k) B_j a_j/a_k <1.
Indeed B_j/R_j≤1/16 and each radix ≥4, so the normalized bound is at most (1/16)sum_(r≥0)4^(−r)=1/12. Each of the two unsigned tails, for d_j and T_j, lies in [0,a_k]. Suppose x=θ. Subtract the two series and divide by a_k. For i<k, a_i/a_k is an integer multiple of R_k. Thus
T_k−d_k−m_k+e = z R_k
for an integer z, where the normalized tail difference e=(sum_(j>k)(T_j−d_j−m_j)a_j)/a_k satisfies |e|≤2. But
B_k+2 ≤ T_k−d_k−m_k ≤ R_k−B_k−2,
so the left side belongs to [B_k,R_k−B_k], strictly between zero and R_k. No integer multiple of R_k lies there. Contradiction. Consequently θ is not a horizontal coordinate of any achievement point, and A≠R^2.

This proves the original question has a negative answer.

## Optional stronger properties (not another original count)

The example is actually meagre. The horizontal projection is contained in the countable union, over K, of compact digit sets where d_k∈[0,L_k]∩Z, |m_k|≤M_k before K, and |m_k|≤B_k from K onward. Each of these compact sets has empty interior: for every k≥K the preceding digits lie on a_(k−1) Z, and all later normalized corrections (the combined unsigned and signed tail) lie in [−1,2]. The same gap calculation excludes each point of the periodic lattice translate T_k a_k+a_(k−1) Z, and thus there is no interval in the set as a_(k−1)→0. The product of each such nowhere dense compact set with R is closed nowhere dense in the plane. Hence A is meagre. This distinction matters for Głąb–Marchwicki's subsequent weaker null-or-meagre question (Problem 4.5 in the later related paper). Also the full range of rearrangement sums and positive measure can be retained in every dimension k≥2, by adjoining independent convergent scalar conditional series on each of the additional coordinate axes (finite interleaving preserves convergence, and their scalar sum ranges are R).

## Lean and source notes

The rational kernel [RadixGap105.lean](../sims/RadixGap105.lean) checks the strict digit gap, exclusion of integer multiples, their composed obstruction, telescoping full digits and the finite retained-product lower bound. Five named declarations use only propext, Classical.choice and Quot.sound, no sorryAx. The passage to real infinite series, Lebesgue measure and Lévy–Steinitz is analytic above; no full R^2 formalization is claimed.

The exact journal text was checked on 2026-12-10; web PDF screenshot retrieval failed, but the question text is directly available from PDF extraction. Scoped searches for the full-range positive-measure question and the related later Głąb–Marchwicki paper (https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf) did not locate this or another explicit solution of the exact 2018 question. The weaker later alternative is different and remains untouched here. Independent priority review is required; no assertion of exhaustive novelty.
