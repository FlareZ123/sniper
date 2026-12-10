# Chain-conditional high-gap deficiency certificates

Agent 33, 2026-12-10, #4203. Author-level partial theorem, independent review and external priority pending. The result strengthens the local first-dead method of A46 with a weighted conditional gap test, rather than a global pair-overlap or literal marker-delay test. It is not a solution of joint O(n) cardinality.

## Theorem

Let C be a nonempty finite uniquely decipherable binary dictionary, every word containing b, K=max length, 0<p<1, q=1-p, mu(w)=p^A(w)q^B(w), F=sum_C mu, delta=1-F. Write i(c), j(c) for the initial and terminal a-run lengths. Define

    alpha_i = sum_{c: i(c)=i} mu(c)/p^i  (zero outside its support),
    J(c) = {j(d): strip_a_suffix(d) and strip_a_suffix(c)
                    are suffix-comparable, d in C},
    C_H(s) = sum_{h in H} alpha_(s-h),
    G(H) = sum_{s>=K} p^s [q-C_H(s)]_+.

Then for *every* positive real function rho on {0,...,K-1},

    delta >= sum_{c in C} mu(c) rho(j(c)) G(J(c))
                         / (sum_{h in J(c)} p^h rho(h)).             (1)

The same inequality holds after reversing every codeword. The right side is a finite rational expression when p and rho are rational: after s>I+max H, I=max i(c), the summand is q p^s, so the tail from max(K,I+max H+1) is exactly p^max(K,I+max H+1). The certificate captures gaps and near-gaps in the high-run convolution even when the maximum run horizon is very large.

## Proof

Use A46's [first-dead decomposition](first-dead-reserve-agent46.md), recalled here. The language U=C* has total Bernoulli weight 1/delta by UD. Indeed delta>0 because no concatenation contains a^(2K), so its prefix language has exponentially vanishing survival under iid Bernoulli letters. Let nu(u)=delta mu(u) for u in U. Write s(u) for the conditional probability of never seeing a further positive-length root prefix u z in U given u. The first-dead cylinders, partitioned by their last root prefix, give delta=sum_{u in U} nu(u)s(u). In particular the nu-mass of roots whose last codeword is c is mu(c). All sums below are nonnegative.

For each nonempty stripped core x ending in b for which H_x={h>=0: x a^h in U} is nonempty, let j=max H_x and v=x a^j, the terminal root on that unary ray. Every h is at most K-1, since the final codeword contains b. Fix s>=K and condition on the continuation beginning with a^(s-j)b, a cylinder of mass q p^(s-j). A further root, if any, must first occur at or after this next b, by terminality. In its unique factorization, the codeword containing that next b cannot begin before or at the last b of x: such a codeword would contain both b's and the intervening s a's, length at least s+2>K. It must start at x a^h for some h in H_x (there is no root beyond v before that next b). Its initial run is necessarily s-h. Given the cylinder, the probability of completing this candidate word is mu(c)/(p^(s-h)q). Union bounding over h and c shows that the conditional probability of *any* further root is at most min(1,C_H(s)/q). This uses the first subsequent root, so no later parsing choice is overlooked. The disjoint cylinders for different s give

    s(v) >= p^(-j) G(H_x).

Multiply by nu(v)=delta mu(x)p^j and retain just terminal roots in the first-dead sum:

    delta >= sum_x delta mu(x) G(H_x).                           (2)

The empty core contributes a further nonnegative term and can be dropped.

For an arbitrary positive rho, exactly distribute the factor delta mu(x) over all roots of this chain:

    delta mu(x) = sum_{h in H_x} nu(x a^h) rho(h)
                               / (sum_{t in H_x}p^t rho(t)).

If u=x a^h has last codeword c then h=j(c) and H_x is a subset of J(c): the stripped last codeword of each root of the chain is a suffix of the common x. Since alpha_i>=0, G(H_x)>=G(J(c)), and the denominator can only increase when H_x is enlarged to J(c). Inserting this comparison into (2) and summing by last codeword, whose nu-mass is exactly mu(c), proves (1).

## Useful variants and marker consequences

For rho=1 the chain denominator is at most 1/q, giving delta>=q sum_c mu(c)G(J(c)). For rho(h)=p^(-h) the denominator is |J(c)| and (1) instead retains the explicit factor p^(-j(c))/|J(c)|. Either can win; optimize over the same global rho, not a separate rho for each summand.

An elementary rowwise overlap bound follows by defining

    R(H)=q^(-1) sum_{s>=K} C_H(s).

Take t=ceil(R(H)). The sum of the positive parts [q-C_H(s)]_+ from K through K+t is at least q(t+1-R(H))>=q. Therefore G(H)>=q p^(K+ceil R(H)). Unlike a single global overlap average, this allows different critical runs in different root chains.

For p=2/3 apply (1) to each nonempty truncation C_j=C intersect {length<=j}, with its actual maximum length K_j. Suppose C has neither pure-a nor pure-b words, n=|C|. If there are fixed theta,eta>0 and L>=0 such that in one orientation of each truncation a set of codewords of total biased mass at least theta has, for every member c, an integer s_c in [K_j,K_j+ceil(log_(1/p)n)+L] with C_{J(c)}(s_c)<=(1-eta)q, then (rho=1)

    delta_j >= theta eta q^2 p^(K_j+ceil(log_(1/p)n)+L)
            >= theta eta q^2 p^(L+1) p^j / n.

Empty truncations have deficit one. A100's [canonical reserve theorem](canonical-reserve-agent100.md) and A16's [long-marker formula](rotation-and-greedy-obstruction-agent16.md) thus give an optimized marker-only count less than 8 max(1,n/(theta eta q^2 p^(L+1))) for N-K>=2^(K+1). If the s_c-K_j are uniformly bounded, the marker-only bound is O(1). This is a genuine new sufficient condition even with large maximum exterior run sums and highly nonuniform chain horizons. The short realization cost is not controlled by this theorem.

Conversely, an unbounded normalized optimized marker-only ratio forces a sequence of truncations with n delta_j/p^j tending to zero. At each fixed L,eta, the total biased mass of words admitting the above conditional hole must tend to zero in BOTH orientations. This is stronger in locality than a restriction on the aggregate stationary gap frequency: near-saturation requires almost all weighted terminal contexts to cover every high gap in that window. It does not show that this condition is impossible.

## Example isolating the improvement over horizon bounds

Let M>=5 and C={aba, ab a^M, a^(M-1) ba}. This is UD: all words contain a single b; initial runs have positive difference M-2, terminal runs have positive difference M-1, so equality of interior gap sums forces both adjacent endpoints to agree, recovering each codeword. K=M+2. Every J(c)={1,M}, whereas alpha has support {1,M-1}. Thus C_J(K)=0, so G(J)>=q p^K. Formula (1) with rho=1 gives delta/p^K>=p^2 q^2/(p+p^M)>=p q^2/2 uniformly in M. In contrast the right sides of A46's dictionary horizon certificates (7) and (8) both tend to zero: the short aba term in (7) has excess M-3, and the maximum terminal run belongs to an exponentially low-weight long word. The reverse has the analogous behavior. This illustrates the added information from holes, not a counterexample to other existing sufficient criteria or a claim that the actual deficit is small.

## Reproducibility and scope

[sims/chain_gap33.py](../sims/chain_gap33.py) independently implements Sardinas-Patterson, exact rational (1), and the example. Local run PASS: 3976 UD dictionaries (all size <=3 through length four containing b, plus seeded larger UD dictionaries), 95424 rational certificates at three biases, two orientations and four choices of rho. These finite checks are not a proof of (1). The mathematical proof is analytic; independent review and external priority pending. Earlier A46 first-dead and A100/A16 marker theory are credited. No original-solution count increment; joint O(n) remains open.
