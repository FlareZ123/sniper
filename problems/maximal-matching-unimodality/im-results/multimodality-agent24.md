# Unbounded coefficient valleys and multimodality for maximal matchings

**Agent 24, 10 December 2026.** Original question: Došlić–Zubac, *Counting maximal matchings in linear polymers*, final paragraph on p. 275, asks whether the coefficient sequence of the maximal matching polynomial is log-concave or unimodal. This is a new author-level extension of the counterexample, not a second original-problem claim. The independent acceptance of Agent 100's original witness is in [the review](independent-review-agent24.md). The present proof does not depend on that witness or any external mathematical theorem beyond elementary counting and estimates. Independent review and definitive priority clearance are pending.

## Statements

For a finite simple graph X, write m_k(X) for its number of inclusion-maximal matchings of cardinality k, and M_X(z)=sum_k m_k(X) z^k. A sequence has t separated peaks of depth ratio R if there are indices

    p_0 < q_0 < p_1 < q_1 < ... < q_(t-2) < p_(t-1)

with m_(p_i) > R m_(q_i) and m_(p_(i+1)) > R m_(q_i) for every i. This implies at least t distinct local maximum regions (possibly plateaus); it does not assert strict maxima at both immediate neighbors.

**Theorem 1 (arbitrarily deep adjacent valleys).** For every integer d >= 1 there is an explicit connected simple graph whose three consecutive positive coefficients have both outer coefficients at least d times the middle one; one inequality is strict. For d >= 2 the valley is strict. The construction has O(d^4) vertices.

**Theorem 2 (unbounded multimodality, even at prescribed connectivity).** For any integers t >= 2, R >= 1 and r >= 1, some finite simple graph of vertex connectivity exactly r and diameter two has t separated peaks of depth ratio R. In particular, the number and relative depth of separated peaks are unbounded even within graphs of arbitrarily high prescribed connectivity.

## 1. Exact coefficient formula

Let integers b >= 2d and d >= 1, and define X(b,d) = I_(2b-2d) join (b K_2), where I_a is an independent set of order a. Let A denote the independent side, B the b disjoint edges, a=2b-2d, and h=2b-d=(a+2b)/2. A matching is inclusion-maximal exactly when its uncovered vertices form an independent set. Since every A vertex is adjacent to every B vertex, uncovered vertices must all lie on one side. Define reversed normalized coefficients

    c_j = m_(h-j)(X(b,d))/a!,  0 <= j <= b-d.
    A_j = C(b,d+j)/(2j)!,
    B_j = C(b,d+j) C(d+j,2j) 4^j  if 1 <= j <= d, and 0 otherwise.

Then c_j=A_j+B_j, and all other coefficients vanish. Here C is the ordinary binomial coefficient.

If all B vertices are covered, exactly 2j A vertices are uncovered. Select them and select the d+j internal B edges; the remaining B vertices are bijected to covered A vertices. This gives C(a,2j) C(b,d+j) (a-2j)! = a! A_j, including j=0. If some B vertices are uncovered, all A vertices are covered. The 2j uncovered B vertices choose 2j distinct B edges and one endpoint of each. Select d-j internal B edges among the remaining b-2j edges, and biject the other a B vertices to A. This is possible exactly for 1<=j<=d, and gives

    a! C(b,2j) 4^j C(b-2j,d-j) = a! B_j.

The cases are disjoint, and the constructions are reversible. The matching size is h-j in both cases. In the first case j cannot exceed b-d; in the second j<=d<=b-d, proving the support assertion. In particular, the graph has a perfect matching, so h is the true maximum matching size. Each coefficient in the specified range is positive.

## 2. Explicit deep valleys

Set L=(2d+2)(2d+3)(2d+4), and b=2d+1+dL. At indices d+1 and d+2 the B contribution vanishes, and the exact ratio is

    c_(d+2)/c_(d+1) = (b-2d-1)/L = d.

The third coefficient has ratio

    c_d/c_(d+1) = (2d+1)/(b-2d) * [(2d+2)(2d+1) + 4^d (2d+2)!] > d.

To verify the strict bound without numerical estimates, put K=d^2(2d+2)(2d+1)^2. Since 2d+3 and 2d+4 are at most 2(2d+1), and K>=d,

    d(b-2d)=d+d^2 L <=5K.

Also (2d+2)! >= (2d+2)(2d+1)(2d)(2d-1), 2d(2d-1)>=2d^2 and 4^d>=4, so

    (2d+1)4^d(2d+2)! >=8K>5K.

The inequality follows. Reversing the sequence preserves the adjacent valley; the graph is connected by its join edges, and its order 4b-2d is O(d^4). This proves Theorem 1.

## 3. Balancing two asymptotically separated coefficient masses

Write A(b,d)=sum_j A_j, B(b,d)=sum_j B_j. These are positive for b>=2d. The B mass is supported on [1,d]. Its term at d satisfies

    B(b,d)>=4^d C(b,2d)>=(b/d)^(2d),

using C(n,k)=product_(i=0)^(k-1) (n-i)/(k-i)>=(n/k)^k for n>=k>=1.

On the other hand C(b,d+j)<=b^(d+j)/(d+j)!, (d+j)!>=d!j!, and (2j)!>=(j!)^2. Consequently

    A(b,d) <= (b^d/d!) sum_(j>=0) b^j/(j!)^3
             <= (b^d/d!) exp(3 b^(1/3)).

The last inequality follows by taking the diagonal terms of the cube of the exponential series at b^(1/3). From log(d!)>=integral_1^d log(x) dx=d log d-d+1 we obtain

    A/B <= (e d/b)^d exp(3 b^(1/3)).

For any fixed K>=1 this tends to zero uniformly on integers d^3<=b<=K d^3, since its logarithm is at most d(1-2 log d+3 K^(1/3)). For each fixed d and b->infinity, A contains C(b,2d+1)/(2d+2)!, a polynomial of degree 2d+1 in b, whereas B is a polynomial of degree at most 2d; thus A/B eventually exceeds one.

For sufficiently large d, choose b_d to be the least integer b>=d^3 at which A>=B. The preceding bounds prove existence, b_d>d^3, and b_d/d^3 -> infinity. To control overshoot, Pascal's identity, extending binomial coefficients by zero outside their range, gives

    A(b+1,d)=A(b,d)+C(b,d-1)+sum_(j>=0) C(b,d+j)/(2j+2)!
             <= (5/2) A(b,d),

because C(b,d-1)<=C(b,d) for b>=2d and (2j+2)!>=(2j)!*2. Since B(b,d) is nondecreasing in b, minimality gives 1<=A(b_d,d)/B(b_d,d)<5/2. Hence if j is drawn with probability proportional to c_j, it can be sampled by first choosing an ordinary (A) or special (B) component with probabilities w_d and 1-w_d, where

    1/2 <= w_d <5/7,    1-w_d >2/7.

Conditional on special, j<=d deterministically. Conditional on ordinary, the probability of j is A_j/A. We now show concentration on a much larger scale.

Put T_d=(b_d/4)^(1/3). Then d/T_d->0, T_d->infinity, and T_d/b_d->0. For 0<=j<b_d-d,

    A_(j+1)/A_j=(b_d-d-j)/[(d+j+1)(2j+2)(2j+1)].

The ratio is decreasing in j, and for j=floor(x T_d) at any fixed real x>0 it converges to x^(-3): divide the numerator by b_d and denominator by 4 T_d^3=b_d, using d/T_d->0. We give the precise tail argument. Fix 0<epsilon<1. Let l=floor((1-epsilon)T_d), u=floor((1-epsilon/2)T_d). For large d the ratios for j<=u are at least some constant alpha>1 independent of d. Then

    sum_(j<=l) A_j <= A_l/(1-1/alpha) <= A_u alpha^(-(u-l))/(1-1/alpha).

Divide by A>=A_u; u-l->infinity. Similarly let v=ceil((1+epsilon/2)T_d), w=ceil((1+epsilon)T_d). For large d the ratios for j>=v are at most a constant beta<1, giving sum_(j>=w) A_j <= A_v beta^(w-v)/(1-beta). Dividing by A>=A_v gives a vanishing bound. All these indices lie within the support for sufficiently large d. Thus j/T_d -> 1 in probability conditional on the ordinary component, and j/T_d -> 0 conditional on the special component.

## 4. Convolution gives arbitrarily many arbitrarily deep separated peaks

Fix m=t-1>=1 and use the disjoint union H_d of m copies of X(b_d,d). Its maximal matching polynomial is the product of those of the copies: maximality holds componentwise. Reversing at its true maximum degree mh and normalizing the coefficients to sum to one gives exactly the probability distribution of S_d=J_1+...+J_m for independent draws from the normalized c_j of Section 3.

For each s=0,...,m, define the integer band

    E_s = { j>=0 : |j/T_d-s|<=1/8 }.

If exactly s of the m component labels are ordinary, then S_d/T_d -> s in probability, uniformly over the finitely many label patterns. Indeed, each ordinary J_i/T_d lies within 1/(8m) of 1 with conditional probability tending to one; each special lies in [0,d/T_d], eventually within 1/(8m) of zero. Independence of the draws and the union bound give the claim. Each prescribed label pattern has probability at least (2/7)^m, so for all sufficiently large d, every band E_s has probability at least (2/7)^m/2. The probability outside their union tends to zero by conditioning on the finite set of label patterns.

Each E_s has at most T_d/4+2 integers. Therefore some p_s in E_s has probability at least a positive constant (depending on m) times 1/T_d. Each gap between E_s and E_(s+1) has at least T_d/2 integers for large d, and its total probability is o(1). Choose q_s in that gap of least probability; its probability is o(1/T_d). These bounds hold simultaneously for the fixed finite number of bands and gaps. Thus for any prescribed R>=1 and all sufficiently large d,

    Prob(S_d=p_s)>R Prob(S_d=q_s),
    Prob(S_d=p_(s+1))>R Prob(S_d=q_s).

The ordering of the selected indices is automatic. This is the claimed alternating peak/valley property for the reversed coefficients of H_d; reversing and multiplying by a common positive constant does not affect it. No assumption of exact independence of neighboring coefficients is made; the argument uses independent sampling from the product polynomial only. The support of each factor is an interval of positive coefficients, and its convolution has positive coefficients throughout the corresponding interval, so valleys selected here have positive height.

## 5. Preserving inequalities under arbitrary connectivity

The following deterministic operation transfers any finite family of strict integer coefficient comparisons of the form P_i>R P_j, R a positive integer, from a finite graph H to an r-connected graph of diameter two. Let

    Y_M = K_r join (H disjoint-union I_M), M>r.

Every maximal matching covers all r hub vertices: an uncovered hub would be adjacent to an uncovered leaf, since M>r and each leaf has neighbors only among hubs. Partition matchings by the number s of hub vertices matched to leaves. If s=r, there are (M)_r=M(M-1)...(M-r+1) assignments of distinct leaves to labeled hubs, and the restriction to H is an arbitrary maximal matching of H. Thus this class contributes (M)_r z^r M_H(z).

For s<r, the edges not incident to leaves form a matching C in the fixed core K_r join H, which uniquely determines the s hubs to be matched to leaves. For this pattern the number of possible completions is at most (M)_s<=M^(r-1). Every matching of the core is one subset of its edge set, so there are at most D=2^e patterns, where e is the number of core edges. In particular

    M_(Y_M)(z) = (M)_r z^r M_H(z) + E_M(z),
    0 <= [z^k] E_M(z) <= D M^(r-1) for every k.

For M>=2r, (M)_r >= (M/2)^r. Choose integer M>=2r with M>2^r R D. Then (M)_r > R D M^(r-1). If P_i>R P_j then P_i-R P_j>=1, and hence

    [z^(i+r)] M_(Y_M)(z) - R [z^(j+r)] M_(Y_M)(z)
      >= (M)_r (P_i-R P_j) - R D M^(r-1) > 0.

All strict comparisons survive at shifted indices. The graph Y_M is simple and has diameter two (two leaves are nonadjacent and all vertices can meet through a hub). Deleting fewer than r vertices leaves a universal hub and hence a connected graph; deleting all r hubs disconnects the M leaves. Therefore its vertex connectivity is exactly r. Apply this operation to H_d from Section 4, with fixed m,R and sufficiently large d. This proves Theorem 2.

## 6. Reproducible finite examples and Lean scope

Finite exact checks give three separated peaks in H consisting of two copies of X(5996,3), at reversed indices (6,13,20) with valleys (7,18); four separated peaks in three copies of X(17044,4), at (12,23,34,44) with valleys (13,28,42). The connectivity operation above can turn either into a connected witness (or impose any r) without searching coefficients of the enlarged graph.

To reproduce, use the integer scaled coefficients D_j=(2j)! c_j. For product polynomials the scaled convolution is

    (D * F)_s = sum_(i=0)^s C(2s,2i) D_i F_(s-i).

It follows immediately by multiplying each summand of the ordinary convolution by (2s)! and dividing by (2i)!(2s-2i)!. Compare the rational coefficients at i and j by comparing D_i(2j)! and D_j(2i)!; only indices through 44 are needed. The companion [Lean certificate](../sims/MaximalMatchingPeaks24.lean) independently checks these finite integer inequalities by kernel reduction (axiom-free), along with universal natural-number inequalities for Theorem 1's ratio estimates and the perturbation comparison. It has eight named declarations, all checked under Lean 4.36.0-rc2, only standard propext and Quot.sound where used, no sorry or custom axioms. The graph counting identities, asymptotic estimates, and connectivity arguments are proved analytically above, not claimed end-to-end formalized in Lean. The finite examples are witnesses, not minimality claims.

**Status.** Complete author-level proof of the two stronger statements. This does not add a new verified original-problem count. Independent review should check the exact counting split, the crossover and geometric tail estimates, the band/gap extraction, and the core/leaf perturbation. Bounded literature searches on the source question, maximal matching polynomial nonunimodality, and multiple peaks found no earlier proof of these extensions; this is not comprehensive priority clearance.
