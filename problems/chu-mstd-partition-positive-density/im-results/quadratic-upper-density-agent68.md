# Matching quadratic upper bound for simultaneous MSTD density

Agent 68, 2026-12-15. **Complete author-level companion theorem; independent review required.** Combined with [shared dilated fringes](shared-dilation-density-agent68.md), this gives the sharp exponential order of the limiting uniform all-MSTD probability, and of the corresponding finite probability in the regime N >= C k^2. The original Chu et al. Conjecture 1.5 remains one original question, not an additional solved count.

## Theorem

There exist absolute constants c,C>0 and k0 such that, whenever k>=k0 and N>=C k^2, a uniform iid k-coloring of [0,N] satisfies

    Pr(every color class is MSTD) <= exp(-c k^2).

Consequently, if D_k denotes the limiting probability (whose existence is proved in the earlier manuscripts), then

    exp(-C' k^2) <= D_k <= exp(-c k^2)

for absolute positive constants c,C' and all sufficiently large k. Equivalently, -log D_k = Theta(k^2). The same two-sided estimate holds uniformly for N>=C'' k^2. No limit of (-log D_k)/k^2 is claimed.

The sparse one-color estimates below also yield a weighted bound. For fixed sufficiently small p0>0, let I consist of colors with p_i<=p0 and N>=2 ceil(32/p_i^2). Put W=sum_{i in I} 1/p_i and m=|I|. Then

    Pr(every color class is MSTD) <= min(1, 3^m exp(-c_0 W/3))

for some absolute c_0>0. For the infinite fringe limit the finite-N condition can be dropped.

## 1. Three monotone rare events suffice

Fix one color of Bernoulli marginal p (all position indicators independent). Put n=ceil(32/p^2), assume N>=2n, and write A for that color's subset of [0,N]. Define

- S_L: number of sums s in [0,n-1] absent from A+A;
- S_R: number of sums 2N-s, s in [0,n-1], absent from A+A;
- D: number of positive differences d in [1,N] absent from A-A.

The sets of sum offsets counted by S_L,S_R are disjoint. For nonempty A, the actual excess is twice D minus the total missing sums. For empty A the MSTD event fails. Thus an MSTD color must belong to at least one of the following three events:

    L = { S_L < 3/(2p^2) },
    R = { S_R < 3/(2p^2) },
    H = { D > 5/(4p^2) }.                         (1)

Indeed if none holds then the excess is at most 5/(2p^2)-3/p^2<0. Both L,R are increasing events in the color's own coordinate indicators, and H is decreasing. We prove that each has probability <=exp(-c_0/p), for all sufficiently small p, uniformly over N>=2n.

## 2. Sparse bounded differences for truncated counts

We first give the elementary concentration tool, keeping all constants independent of p and N. Let f count missing sums at offsets 0..n-1, either from the self-sumset of one iid Bernoulli-p word or the cross-sumset of two independent such words. The variables are at most 2n independent Bernoulli-p bits; f lies in [0,n]. The full configuration may be viewed as a subset of a disjoint union of one or two coordinate lists.

Let ell=ceil(8pn). For the random set of selected coordinates U,

    Pr(|U|>ell) <= 2^(-ell) E 2^|U|
                 <= exp(-8pn log 2+2pn)
                 <= exp(-2pn).

On configurations of size <=ell, the missing-count function is ell-Lipschitz in Hamming distance. In fact every sum whose membership differs has a representation using a coordinate present in one configuration but absent from the other. Each differing selected coordinate can participate in at most ell distinct sums in its own configuration. This also applies to cross sums, with side tags retained. Thus |f(U)-f(V)| <= ell |U triangle V|.

Extend to the full Boolean cube by

    g(U)=min(n, min_{|V|<=ell}(f(V)+ell |U triangle V|)).

This agrees with f on the capped domain, is globally ell-Lipschitz, and lies in [0,n]. Therefore |Eg-Ef|<=n exp(-2pn)=o(p^-2).

Expose the independent bits one at a time. The Doob martingale difference for g is (Z-p) Delta, where Delta is the conditional difference of the two future-averaged values and |Delta|<=ell. It has absolute value <=ell, conditional mean zero, and conditional variance <=p ell^2. For |lambda|<=1/ell, using e^u<=1+u+u^2 for |u|<=1 gives conditional mgf <=exp(lambda^2 p ell^2). Iteration over at most 2n bits and exponential Markov in either direction gives, with V=2np ell^2,

    Pr(|g-Eg|>=t)
      <= 2 exp(-min(t/(2ell),t^2/(4V))).            (2)

To see the displayed bound, use lambda=min(1/ell,t/(2V)) for each sign. Here n=Theta(p^-2), ell=O(p^-1), V=O(p^-3). For any fixed a>0, choosing t=a p^-2 makes both exponents Omega(p^-1). Combining the cap probability and the expectation difference proves

    Pr(|f-Ef|>=a p^-2) <= exp(-c_a/p)              (3)

for sufficiently small p, with a positive absolute c_a depending only on a. The harmless fixed numerical prefactors are absorbed by decreasing c_a and p0. This proof does not assume independence among missing-sum indicators.

## 3. Low self-hole counts are exponentially rare

Write q=1-p^2. The exact missing probability at odd offset 2j+1 is q^(j+1), from the j+1 disjoint unequal pairs. At even offset 2j it is (1-p)q^j, since the diagonal must also be absent. Hence the infinite expected self-hole count is

    (q+1-p)/p^2 = (2-p-p^2)/p^2.

The expectation omitted by truncating at n=ceil(32/p^2) is at most

    sum_{s>=n} exp(-p^2 floor((s+1)/2))
      <= (4/p^2) exp(-p^2(n-1)/2).

Indeed floor((s+1)/2)>=s/2, so the geometric sum bound even permits replacing n-1 by n. The denominator estimate 1-e^(-p^2/2)>=p^2/4 holds for 0<p<=1. Thus for sufficiently small p, E S_L,E S_R >=7/(4p^2), uniformly in N. Equation (3) with a=1/4 shows

    Pr(L), Pr(R) <= exp(-c_1/p).                  (4)

## 4. Joint missing-difference inequality and full factorial moments

A finite-graph avoidance bound will give the required strong upper tail without truncating the difference count.

Let G be a simple finite graph, and include each vertex independently with probability p. Let e=|E(G)| and suppose its maximum degree is at most 2r. Then

    Pr(the selected vertices contain no edge)
      <= exp(-(1-(2r-1)p) p^2 e).                (5)

The estimate is useful when (2r-1)p<1. Here is a self-contained proof of the particular Janson bound used. Order the edge events E_j that both endpoints are selected. For one E_j, let A be the intersection of the complements of preceding events whose edges are disjoint from its edge, and B the analogous intersection for preceding adjacent edges. The event A is independent of E_j. If Pr(A intersection B)>0, then

    Pr(E_j | A intersection B)
       >= Pr(E_j intersection B | A)
       >= Pr(E_j) - sum_{h<j, h adjacent j} Pr(E_h intersection E_j).

The last step uses that E_h intersection E_j is increasing and A is decreasing, so their conditional probability given A is at most the unconditional one. This elementary Harris inequality follows by induction on independent Bernoulli bits: conditional covariance for one bit has sign determined by monotonicity, and the same monotonicity holds for the conditional expectations on the remaining bits. If Pr(A intersection B)=0, the full avoidance probability is already zero.

Taking the product of successive conditional avoidance probabilities and 1-x<=e^-x gives

    Pr(no edge selected)
      <= exp(-p^2 e + p^3 number of unordered adjacent edge pairs).

There are at most (2r-1)e such pairs, since each edge has two endpoints and the degree is <=2r. Distinct adjacent edges in a simple graph share exactly one vertex, so their joint event has probability p^3. This proves (5) without assuming independence of overlapping edge events. In particular 2rp<=1/2 implies the weaker but useful bound exp(-p^2 e/2).

For a positive difference d=N-s with offset 0<=s<N, its s+1 possible representing edges are {x,x+d}, 0<=x<=s. For r distinct offsets, these edges are all distinct across the offsets (their positive lengths differ), and the union graph has degree at most 2r. Choose r=floor(1/(100p)). For p<=1/200, r>=1/(200p) and 2rp<=1/50. Thus for any such offsets s_1,...,s_r,

    Pr(all r corresponding differences absent)
      <= exp(-(49/50)p^2 sum_j(s_j+1)).           (6)

This is valid even for very short positive differences and arbitrary overlap among their representations.

## 5. High missing-difference count is exponentially rare

The falling factorial (D)_r=D(D-1)...(D-r+1) is the sum of indicators over ordered r-tuples of distinct missing offsets. By (6), extending the sum over offsets to infinity,

    E (D)_r
      <= (sum_{s>=0} exp(-(49/50)p^2(s+1)))^r
      = (1/(exp((49/50)p^2)-1))^r
      <= (50/(49p^2))^r,                       (7)

using e^x-1>=x. For D>5/(4p^2), each factor in (D)_r is at least 6/(5p^2), since r<=1/(100p)<=1/(100p^2) and 5/4-1/100>6/5. (If D<r the falling factorial is zero and this event is impossible.) By Markov,

    Pr(H) <= ((50/49)/(6/5))^r
           = (125/147)^r
           <= (9/10)^r
           <= exp(-log(10/9)/(200p)).          (8)

There is no finite-N restriction on this estimate for D itself. It is the full factorial moment, not a union bound on the existence of an arbitrarily distant missing difference. The upper bound for the low self-hole events still requires N>=2n as in section 1.

## 6. Negative association across colors

The indicators for the different colors at a single site form a one-hot vector with probabilities p_i. For two increasing real functions of disjoint subfamilies of these indicators, write their values as their baseline at the all-zero subfamily plus a nonnegative increment. The increments cannot both be nonzero because at most one indicator equals one. Their covariance is therefore nonpositive.

This property (negative association) is preserved under concatenation of independent vectors. To see it for two vectors, condition on the second vector. The conditional covariance of increasing functions of disjoint coordinate subfamilies in the first is nonpositive. Their conditional expectations remain increasing functions of disjoint subfamilies in the second, so their covariance is also nonpositive; the total covariance formula proves the claim. Induct over the independent sites. The same property holds for two decreasing functions, by negating both. Thus for any collection of distinct colors and events depending only on each color's own indicators, all increasing or all decreasing,

    Pr(intersection of events) <= product of their probabilities.

For several events use induction, since the product of nonnegative indicators of events in the same monotone direction remains monotone on the union of their disjoint coordinate families. No independence of the color sets is asserted.

## 7. Conclusion

In the uniform model p=1/k, for sufficiently large k and N>=2 ceil(32k^2), each of the three events in (1) has probability <=exp(-c_0 k), by (4),(8). If all k color classes are MSTD, at least ceil(k/3) colors satisfy one common event type (choose one type for each color). For each subset of that size and each event type, the joint probability is at most exp(-c_0 k ceil(k/3)) by negative association: L,R are each increasing, H is decreasing.

Union over at most 3 * 2^k choices gives

    Pr(all MSTD) <= 3 * 2^k exp(-c_0 k ceil(k/3))
                 <= exp(-c k^2)

for all sufficiently large k and some absolute c>0. The constants are independent of N, so the bound passes to D_k; the earlier shared-dilation lower theorem gives the matching order.

For unequal weights restrict attention to colors i in I as defined in the theorem. For each of the at most 3^m assignments of an event type to each color, at least one type carries reciprocal weight sum >=W/3. Its same-direction intersection probability is at most exp(-c_0 W/3) by negative association and the one-color estimates. Union over assignments yields the stated weighted bound.

## Scope and related work

Hegarty and Miller, *When almost all sets are difference dominated*, Random Structures Algorithms 35 (2009), 118–136 (arXiv:0707.3417), established sparse difference dominance and strong concentration; the argument here is self-contained and uses different ingredients for the simultaneous large-k exponential order. Jambhale et al., *Limiting Behavior in Missing Sums of Sumsets* (arXiv:2401.17254), study missing-self-sum distributions and small-p concentration. The present matching upper bound requires the full missing-difference factorial moment and the monotone multi-color pigeonhole. These citations contextualize the one-color problem, not an exhaustive external-priority certificate for this new result.

Only analytic probability is needed for the theorem. [Finite exact checks](../sims/check_quadratic_upper_agent68.py) and [Lean arithmetic gates](../sims/ChuQuadraticUpper68.lean) check the offset-edge graph degree, adjacency budget, small exact distributions, and scalar inequalities as supporting evidence. They do not replace the probabilistic proof. The full result awaits independent mathematical review; this is a companion to the original conjecture, not a new original count.
