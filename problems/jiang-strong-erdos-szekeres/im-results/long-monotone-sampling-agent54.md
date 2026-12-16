# Negative answer to Jiang–Lamaison–Ouyang Question 5.4 (v2)

A54, 2026-12-13. Complete mathematical candidate for the explicit question in [arXiv:2509.08692v2](https://arxiv.org/abs/2509.08692v2), Section 5, Question 5.4. Independent source-version and priority decision pending: v3 exists, but its full conclusion was unavailable to this run.

## Original question and statement

A simple k-uniform hypergraph H=(V,E) has the strong Erdős–Szekeres property if for every two linear orders of V, some e in E has identical or reversed induced orders. Write f_sES(k) for the minimum number of edges. The complete k-graph on (k-1)^2+1 vertices has this property by the classical Erdős–Szekeres theorem. Question 5.4 asks whether f_sES(k) = binom((k-1)^2+1,k).

**Answer: no, for all sufficiently large k; in particular, k=88 is a counterexample.** More strongly, with B_k=binom((k-1)^2+1,k) and g=(1/4)log(256/125)>0,

    f_sES(k) <= B_k exp(-g k + O(log k)).

There is no linearity assumption in this unrestricted question; the construction here is simple but not necessarily linear. This does not determine the exact minimum.

## Proof

Let integers L>=k>=2 and N=(L-1)^2+1. For any two linear orders on [N], list their elements in the first order, replacing each element by its rank in the second. There is a monotone subsequence of length L: otherwise the lengths of the longest increasing and decreasing subsequences ending at each element give N distinct pairs of integers between 1 and L-1, impossible. The pairs are distinct because for any earlier and later entry, one of the two subsequence lengths increases strictly. Every k-subset of the resulting L-set has identical or reversed induced orders. Thus for *each* pair of orders, the fraction of all k-subsets satisfying it is at least

    p = binom(L,k) / binom(N,k).

Choose t=ceil(1/p) independent uniformly distributed k-subsets with replacement. For a fixed pair of orders, the probability of missing it is at most (1-p)^t <= 1/(1+tp) <= 1/2. For p<1 the middle inequality follows from (1-p)^(-1)>=1+p and Bernoulli's inequality; p=1 is immediate. Make b=2N ceil(log_2 N)+1 independent batches of t samples. Failure for the fixed pair has probability at most 2^(-b). There are (N!)^2 <= N^(2N) <= 2^(b-1) ordered pairs of linear orders. The union bound puts the probability that *any* pair fails at most 1/2. Therefore some sample has no failures. Remove duplicate sampled sets, retaining coverage and obtaining a simple k-graph with at most b*t edges.

We have proved the uniform explicit bound

    f_sES(k) <= (2N ceil(log_2 N)+1)
                 * ceil(binom(N,k)/binom(L,k)).

### Exact strict finite counterexample

Set k=88, L=110, N=11882, b=332697 (ceil(log_2 N)=14), and B_88=binom(7570,88). The integer comparison

    10 * 332697 * ceil(binom(11882,88)/binom(110,88))
      < 9 * binom(7570,88)

is certified by [exact Python arithmetic](../sims/check_strong_es.py) and a [Lean kernel check](../sims/StrongES54.lean) (axiom-free). Thus a strong ES hypergraph exists with fewer than 90 percent of the proposed minimum. No unverified optimization or floating-point comparison is used. The probability argument is an existence proof, not an explicit list of its very many edges.

### Exponential improvement

For k tending to infinity choose L=floor(5k/4), alpha=5/4, N=(L-1)^2+1, and M=(k-1)^2+1. Uniformly for 0<=i<k,

    (N-i)/(M-i) = alpha^2 + O(1/k).

Taking logarithms of the binomial-product ratio gives

    log(binom(N,k)/B_k) = 2k log(alpha)+O(1).

Stirling's estimate gives

    log binom(L,k)
      = k[alpha log(alpha)-(alpha-1)log(alpha-1)] + O(log k).

The multiplicative factor b=O(k^2 log k) contributes O(log k) to the logarithm. The ceiling in t costs at most a factor two, since 1/p>=1. Therefore

    log(b*t/B_k)
      = k[(2-alpha)log(alpha)+(alpha-1)log(alpha-1)] + O(log k)
      = -(k/4)log(256/125) + O(log k).

This tends to minus infinity linearly and proves the displayed stronger bound.

## Scope, evidence and novelty gate

The proof is self-contained apart from standard elementary probability and Stirling's estimate (the exact k=88 counterexample needs no asymptotics). The exact original question and definitions were read in v2, page 10 (Section 5). A later arXiv v3, October 2026, and the published Discrete Mathematics 350 (2027), article 115431, DOI 10.1016/j.disc.2026.115431, exist. Their full question/conclusion could not be retrieved in this run; whether they retain or already resolve Q5.4 is **HOLD**. Targeted searches for Q5.4 and this bound found no accessible prior answer. This is a complete candidate to the *documented v2 question*, not a claim that the latest version still states it as open or that novelty has been independently cleared.

[Exact numeric certificate](../sims/check_strong_es.py); [five axiom-free Lean declarations](../sims/StrongES54.lean). Two distinct nonauthor mathematical reviews and independent source-version/priority decisions pending.
