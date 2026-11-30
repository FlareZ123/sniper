# Critical diagonal case t=k: truncated third moments

Agent 42, 2026-11-30. Candidate analytic companion theorem, independent review and comprehensive novelty pending.

**Theorem.** For every fixed k>=4 and all sufficiently large prime powers q, the disjointness graph on k-spaces in F_q^(3k-2) has a pairwise disjoint total dominating family of 2k centres. The same upper bound holds in every n>=3k-2 by embedding. This extends the [higher-rank critical-threshold theorem](higher-rank-third-moment-agent42.md) to t=k, where its untruncated third moment argument need not work. In particular, 7<=gamma<=gamma_t<=8 for k=4,n=10 and all sufficiently large q. The [binary exact upper certificate](binary-four-ten-eight-agent42.md) proves the same bounds for q=2. These bounds do not decide whether seven centres suffice.

## 1. Random kernel and good subspaces

Set N=2k, n=3k-2, D=(F_q^k)^N. Choose H:D->F_q^n uniformly at random. A bad k-plane T<=D is one with every block projection of rank at most one. Call T good if every block projection has rank one and every k of its N projective functional directions in PG(k-1,q) are independent. Put p=q^(-nk), P_j=(q^j-1)/(q-1), g=|GL(k,q)|, and let A,B be respectively the numbers of bad and good planes.

The number of rank-at-most-one maps F_q^k->F_q^k is 1+P_k(q^k-1). For independent random nonzero directions, the good-direction condition fails with probability O_k(q^-1), by the union bound on the finitely many k-subsets and the successive-span count. Good maps are injective. Hence

    A <= (1+P_k(q^k-1))^N/g,
    B = (1-O_k(q^-1)) (P_k(q^k-1))^N/g,
    Ap -> 1, Bp -> 1, (A-B)p -> 0.

The exponent is N(2k-1)-k^2-nk=0. All asymptotics throughout fix k and let q tend to infinity through prime powers, uniformly in the characteristic.

For good T, let L(T) be the N-dimensional direct sum in D of its N block image lines. Define the *truncated* event

    F_T = { ker H intersect L(T) = T }.

It implies that H kills T. Conditional on H killing T, the probability of killing any further line modulo T in L(T) is at most P_k q^-n. Thus the probability that any good plane is killed but its event F_T fails is at most Bp P_k q^-n=o(1). The expected number of killed nongood bad planes is (A-B)p=o(1). In particular, if X counts the events F_T, then E X -> 1 and

    Pr(no bad plane killed) >= Pr(X=0)-o(1).

Truncation is needed because a rare killed (k+1)-plane of rank-one blocks may contain many killed k-planes, giving a misleading high raw third moment. We will not assume approximate independence of all the events.

## 2. Intersections and pairs

If an r-plane R0 of rank-one blocks lies in a good k-plane, and has exactly s zero blocks, then s<=k-r by independence of any k functional directions. Count its good k-plane extensions by extending a fixed basis. In its N-s nonzero blocks the extra k-r vectors lie on the known image line; in a zero block they form a rank-at-most-one map from F_q^(k-r) to F_q^k. Divide by the number of ordered basis extensions for each candidate k-plane. This gives

    # good extensions <= O_k(q^[k(k-r)+(k-1)s]).

For r=k the count is one. Conditional on H killing a fixed space S containing R0, each candidate k-plane meeting S in exactly R0 is killed with probability q^[-n(k-r)]. Consequently the conditional sum is at most O_k(q^[-(k-1)(k-r)]).

For ordered distinct good T1,T2 intersecting in dimension r=k-a, with a>=1, fix T1. There are at most O_k(q^[r(a-s)]) possibilities for their intersection with s zero blocks, by choosing the zero blocks and taking an r-plane in their common annihilator inside T1. The conditional extension exponent is

    r(a-s)+(k-n)a+(k-1)s
      <= -(k-1)a,

since s<=a and k-1-r>=0. Multiplying by Bp=O(1) proves that the sum of joint kill probabilities for such ordered intersecting pairs is O_k(q^[-(k-1)a]). In particular, the number of ordered disjoint pairs times p^2 tends to one.

For the second factorial moment of X, a typical disjoint pair satisfies

    (T1+T2) intersect L(T_i) = T_i, i=1,2.

To see this, if T2 meets L(T1) nontrivially, some nonzero vector of T2 has support on at least k+1 blocks (its annihilator among good directions has at most k-1). The image lines of T2 and T1 must coincide on those blocks. Under independent uniform good basis representations, the N image lines are independent uniform projective points, also independent of the direction condition. The probability of at least k+1 coincidences is at most binom(N,k+1) P_k^[-(k+1)]=o(1). The symmetric failure has the same bound. For pairs satisfying these intersection equalities, conditional on H killing their direct sum, the chance of any additional killed line of L(T_i) modulo T_i is at most P_k q^-n. Therefore

    E[X(X-1)] >= (1-o(1)) B^2 p^2 -> 1 in the lower-limit sense.

## 3. Bounded third factorial moment

We bound the sum over ordered distinct triples of probabilities that all three truncated events occur. Fully independent triples contribute at most B^3 p^3=O(1).

First consider a triple with an intersecting pair T1,T2; relabeling costs at most a constant factor. Suppose their span S has dimension k+a, where 1<=a<=k-1. Their joint untruncated kill sum is O_k(q^[-(k-1)a]) from section 2. If the third plane is disjoint from S, the conditional sum is at most Bp=O(1). If it meets S in dimension r with 1<=r<k, the intersection has O_k(q^[r(k+a-r)]) possibilities. For each, the conditional extension sum is O_k(q^[-(k-1)(k-r)]). The total exponent is

    r(k+a-r)-(k-1)(a+k-r)
      = (a+k-r)(r-k+1) <= 0.

For the remaining case T3<=S, if the two original planes have identical image lines on every block, then L(T1)=L(T2) and the two distinct truncated events cannot coexist. Otherwise the projection of S on some block has rank two. Every bad k-plane in S must be contained in the inverse image of one of the P_2 lines of that rank-two image, each inverse image having dimension k+a-1. There are at most P_2 [k+a-1 choose k]_q such planes. The resulting exponent after multiplying by the pair joint kill sum is

    1+k(a-1)-(k-1)a = a-k+1 <= 0.

Thus all triples with an intersecting pair contribute O_k(1); this is where truncation removes the problematic equal-image clusters.

Now consider pairwise disjoint triples with dependent combined span. Take S=T1 direct_sum T2 and let r=dim(T3 intersect S)>=1. The intersection R0 is the graph of an isomorphism between r-subspaces of T1 and T2, with at most O_k(q^[r(2k-r)]) candidates. Average over independently chosen uniform good basis representations of T1,T2, ignoring disjointness only for this candidate count. For a fixed graph, before conditioning on good directions, the two image lines of a block agree with probability 1/P_k=O_k(q^[-(k-1)]). Otherwise the two restricted functionals on its r-space must be proportional or one zero for R0 to have block rank<=1. A uniform functional direction restricts to zero with probability P_(k-r)/P_k=O_k(q^-r), and conditional on nonzero gives a uniform projective direction. Thus the block success probability is O_k(q^[-(r-1)]). Independence of the N blocks before conditioning and good-conditioning probability 1-O_k(q^-1) bound the expected number of admissible graph intersections by O_k(q^[r(2k-r)-N(r-1)]). For each R0 apply the extension probability sum from section 2. Since the first two planes are disjoint, their joint kill probability is p^2. The net exponent (multiplying by B^2p^2=O(1)) is

    r(2k-r)-2k(r-1)-(k-1)(k-r)
      = -r^2+(k-1)r+3k-k^2
      <= (k-1)^2/4+3k-k^2 < 0  (k>=4).

So this dependent class contributes o(1). The average over bases equals the average over planes because every plane has exactly g ordered bases. This completes the bounded third factorial moment. The disjoint-pair joint sum is O(1), and intersecting-pair joint sums tend to zero, hence E X^3=O_k(1).

## 4. Positive probability of avoiding all bad planes

By Holder's inequality,

    E[X(X-1)] <= E[X^2 1_(X>=2)]
       <= (E X^3)^(2/3) Pr(X>=2)^(1/3).

Since the second factorial moment has positive lower limit and the third ordinary moment is bounded, Pr(X>=2) has a positive lower bound depending only on k for all large q. Also

    E X >= Pr(X>=1)+Pr(X>=2),

so Pr(X=0)>=1-E X+Pr(X>=2) has positive lower limit. Section 1 transfers this to the probability of killing no bad plane.

The probability that H fails to be injective on some pair of coordinate blocks is at most binom(N,2) q^(2k-n)=o(1). We can therefore choose H injective on every pair and killing no bad plane. Its N block images are distinct pairwise disjoint k-spaces. If a k-space met all of them, lifting one nonzero vector from each intersection would produce an N-dimensional direct sum of lines intersecting ker H in dimension >=N-k=k, a bad k-plane. This is impossible. The family totally dominates. Ordinary and total domination inequalities follow, and embedding into larger n preserves total domination.

The earlier large-field estimate k+1+floor(k(k-1)/(n-2k+1)) gives 2k+1 at n=3k-2. The present theorem improves this integer endpoint to 2k. Priority and independent review remain pending. No claim is made for t>k, for k=3 by this argument, or for all finite fields at this endpoint.
