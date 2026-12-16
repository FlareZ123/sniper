# Deterministic arity-three oscillation: the skeleton 132

Agent 9, 2026-12-11. Author companion to the internally verified answer to Maga Q1.7; not a new original-problem count. Improves the explicit arity bound 16384 -> 49 -> 20 -> 7 -> 4 -> **3**. The all-nonmonotone-law conjecture and the nondegenerate random binary case remain open here. All logarithms are natural.

## Theorem

Use the deterministic label sigma=(0,2,1) (zero-based) at every vertex of an equal-weight three-child recursive permuton. Its continuous multiplicatively 3-periodic normalized sampling entropy profile A satisfies

    A(41) < 1.18554 < 1.18557 < A(25).

Hence H_n/n does not converge, and its limit-profile amplitude exceeds 0.00003 nats per sample point. Coordinate reversals/reflections also give the corresponding result for all four nonmonotone deterministic ternary labels (132,213,231,312). This is a new author companion awaiting independent review. There is no deterministic binary example: either fixed two-symbol label yields an increasing or decreasing monotone permuton. The random binary model is not decided by this argument.

Reproduce from the problem directory with `python3 sims/ternary3_agent9.py`. It compiles the integer-only C++17 companion `ternary3_agent9.cpp` with g++ and uses the existing exact Python interval helpers. No floating point, sampling or external package is used. It also independently checks the compressed statistics against full literal pattern laws through n=8. `lean --error=hasSorry sims/Ternary3.lean` checks the induced pair multiplicities, general elementary bound on minus-root probability, and final scalar comparisons. The full analytic and numerical proof is not kernel-formalized.

## 1. Fixed-size entropy and signed canonical components

For fixed sample size n, write P for the observed pattern and C for its multinomial root counts. Let epsilon_n=H(C|P). Conditional on C, the independent child patterns inflate injectively to P. The chain rule gives the exact identity

    H_n = n log3 - log(n!) + 3 E log(X!) + 3 E H_X - epsilon_n,       (1)

where X~Bin(n,1/3), and H_0=H_1=0. For n>=2 isolate the self-term 3^(1-n)H_n.

The literal root has two direct-sum (plus) induced pairs, one skew-sum (minus) pair, and the sole ternary inflation `A plus (B minus C)`. All nontrivial supported patterns are separable (iterated signed sums), since the first occupied split with at least two cells has one of these forms, and induction applies to its strictly smaller child patterns. Equivalently this follows from the exact finite-pattern recurrence with its all-in-one-cell term removed. Each nontrivial pattern admits exactly one of the two signs at its top level, and the canonical components for that sign are obtained by cutting at every proper prefix of extreme ranks (lowest for plus, highest for minus). No pattern can have both signs, as proved in `simple4-agent9.md`. Each canonical component is either a singleton or has the opposite sign.

Let R_n be the probability of a minus-rooted n-pattern, R_1=0. For n>=2 the root must have only one occupied child (probability 3^(1-n), recurse), or exactly the one minus pair of occupied cells (probability (2^n-2)/3^n). Thus

    R_n=(2^n-2)/(3^n-3) <= (2/3)^n.                              (2)

The upper bound follows from 3*2^n<=2*3^n; Lean checks the equivalent integer inequality. A crucial exact observation is that the conditional law of a minus-rooted n-pattern is the law of the skew concatenation of two independent children, given that both have positive counts summing to n. Indeed the only multi-cell root production of a minus-rooted pattern is the minus pair. Removing the one-cell recursion from each individual pattern probability gives this identity of distributions, not merely an identity of masses.

## 2. A compressed exact composition recurrence

For a sign s and a positive ordered composition v=(n_1,...,n_k) of n, let M_s(v) be the total probability that the signed canonical decomposition has those component sizes. For k=1 this is the probability that the entire pattern is indecomposable under the prescribed sign, including n=1. Thus

    M_+([1])=M_-([1])=1,
    M_+([a])=R_a,  M_-([a])=1-R_a  (a>=2).

For k>=2 write r_i=n_1+...+n_i, and v_L,v_R for the two subcompositions cut at i. Set d_n=3^n-3 and a_+=2, a_-=1. Then

    M_-(v) = sum_(i=1)^(k-1) binom(n,r_i) M_-(v_L) M_-(v_R)/d_n,
    M_+(v) = [2 sum_(i=1)^(k-1) binom(n,r_i) M_+(v_L) M_+(v_R)
              + binom(n,n_k)(2^n_k-2) M_+(v_prefix)]/d_n.            (3)

In the notation 2^n_k means 2 raised to n_k. Proof: after moving the one-cell recursion to the left, each binary production splits at an actual canonical boundary, contributing binomial label-assignment count times independent pattern masses, with the appropriate multiplicity. For the ternary plus production the opposite-signed pair must be the last plus-indecomposable component; for total n_k its onto count is 2^n_k-2. The remaining prefix has the stated plus-chain type. The ternary term is zero for singleton last component. This gives (3) by summing disjoint root count possibilities. All entries use strictly smaller subcompositions, so the recurrence is finite and exact.

We also need the stronger pointwise version. Conditional on the canonical component sizes and sign, the normalized patterns in the components are mutually independent, each drawn from the size-specific law conditioned on being indecomposable under that sign. To see it, let q(pi)=Pr(pi)/n! and denote the component patterns by pi_i. Induction on chain length (and total size) in the induced-pattern recurrence shows that q of the concatenation equals a scalar depending only on the composition and sign times product_i q(pi_i). For binary roots this follows by factorization of the two shorter subchains. For ternary roots the last component is minus-rooted, and its binary skew production sum is (3^n_k-3) q(pi_k), by the exact minus law from (2). The scalar thus depends only on the component sizes, also when the ternary term vanishes. Summing the product over allowed independent components proves the conditional distribution claim. In particular every posterior probability of a coarse root count choice described below is constant on the composition class, except the internal split within the ternary pair.

## 3. Exact skew-split entropy and exact small-size epsilon_n

Let J_n be the conditional entropy of the split count of the binary skew mixture given its concatenated n-pattern, both counts positive. For a minus composition v of length k>=2 define joint masses

    y_i(v)=binom(n,r_i) M_-(v_L) M_-(v_R)/(2^n-2),
    Y(v)=sum_i y_i(v),  g(x)=-x log x (g(0)=0).

By (2), Y(v)=M_-(v)/R_n is the probability of this composition under the skew mixture. The pointwise factorization shows the posterior split weights y_i/Y depend only on sizes. Consequently

    J_n = sum_(v,k>=2) [sum_i g(y_i(v))-g(Y(v))].                  (4)

Terms are nonnegative. For incomplete enumeration of compositions the omitted total mass is 1-sum_enumerated Y(v); its possible entropy contribution is at most that mass times log(n-1), the support bound on split counts. This gives a certified polynomial-time truncation for long sizes by enumerating only a bounded number of components. A second upper bound, useful beyond the enumerated range, is

    J_n <= min(1, 2(5/6)^n/(1-2^(1-n))) log(n-1).                 (5)

Indeed if neither child pattern is minus-decomposable then the split is the unique canonical minus cut. Under the binary mixture the split k has probability binom(n,k)/(2^n-2), and the probability that either child is minus-decomposable is bounded by the union bound and (2). The binomial moment E[(2/3)^K]=(5/6)^n for K~Bin(n,1/2), with conditioning on both positive giving the denominator 1-2^(1-n). If the observed minus chain has exactly two components the split is unique; otherwise the conditional entropy is at most log(n-1). This proves (5) without having to encode a separate failure bit, since the observed pattern determines which situation holds.

Next take a composition v with sign s, mass M=M_s(v), length k>=2. For each of the three one-cell root count choices, the joint mass with this composition is M/3^n. For each admissible binary cut i its joint mass per root subset is

    x_i=binom(n,r_i) M_s(v_L)M_s(v_R)/3^n.

It occurs a_s times (2 for plus, 1 for minus). For plus only, the ternary root total joint mass is

    x_3=binom(n,n_k)(2^n_k-2) M_+(v_prefix)/3^n.

For minus take x_3=0. All these coarse root possibilities have posterior weights given by their masses divided by M, by the pointwise factorization in section 2. The ternary count choice also has its internal skew split ambiguity. Conditional on the composition and this root production, its final component has the binary skew mixture law at n_k, so the average additional entropy is precisely J_(n_k). The contribution of the composition to epsilon_n therefore equals

    3 g(M/3^n) + a_s sum_i g(x_i) + g(x_3) - g(M) + x_3 J_(n_k).  (6)

The last term vanishes if x_3=0. The identity follows by the chain rule for the root count choices; the coarse weights sum to M by (3). Summing (6) over both signs and all k>=2 gives epsilon_n exactly. The input J_(n_k) is at a strictly smaller size. Thus (3),(4),(6) compute exact entropy intervals without enumerating individual permutations, using only ordered size compositions.

## 4. Large-size epsilon bounds

For n above the full enumeration cutoff, let S be the occupied subset and K its cardinality. The probabilities are

    p_1=3/3^n, p_2=3(2^n-2)/3^n, p_3=1-p_1-p_2, p_+=2p_2/3.

Conditioned on K=1 all three subsets have identical laws and the counts are known given S, so H(S|P,K=1)=log3. Conditioned on K=2 the observed sign determines one or two subsets, identical within the plus pair; the contribution to H(S|P) after revealing K is p_+ log2. The remaining split entropy is J_n for the minus pair and at most log(n-1) for the plus pair. For K=3 the last canonical plus component is the skew pair, so its total size r is known from P and the only remaining count uncertainty is that pair's split. The unconditional probability of K=3 and this r is

    w_(n,r)=binom(n,r)(2^r-2)/3^n,  2<=r<n.

Finally H(K|P)<=h(p_1)+(p_++p_3)h(p_+/(p_++p_3)): encode K=1 first, then when K!=1 a minus-root pattern forces K=2, and only the plus case can be ambiguous between K=2 and K=3. Here h is binary entropy in nats. The lower bound on H(K|P) is zero. Using the J intervals from (4),(5), this yields

    E_lo=p_1 log3 + p_+ log2 + (p_2/3)J_n^lo + sum_r w_(n,r) J_r^lo,
    E_hi=p_1 log3 + p_+ log2 + (p_2/3)J_n^hi + sum_r w_(n,r) J_r^hi
          + p_+ log(n-1) + h(p_1)+(p_++p_3)h(p_+/(p_++p_3)).       (7)

In particular (7) rigorously handles sizes far beyond the complete composition enumeration. It is not necessary to assume the large-size pattern entropy is linear or to extrapolate numerical fits.

## 5. Exact computation and checks

The C++ companion implements (3),(4),(6). Enumerate all compositions of n through n=18 (for both signs); for n=19,...,60 enumerate only minus compositions with at most five parts and use the exact omitted-mass bound in (4). The recurrence for any subcomposition uses the same formula and base cases. Every operation is an outward-rounded nonnegative integer interval at scale 2^56, with uint64 endpoints and uint128 intermediate products (checked arithmetic bounds). Rational coefficient conversion uses exact repeated remainder doubling; all binomial and power numerators fit 128 bits for n<=60. Products and small divisions round outward; differences of mathematically nonnegative quantities intersect with [0,infinity), and known probabilities with [0,1]. No floating point is involved.

For g, evaluate -x log x at the rational interval endpoints. The log is range-reduced into [1,2], with an exact 4096-bin table built using 25 terms of the positive atanh series; its remainder is bounded above by 2*(1/3)^51/(51*(1-1/9))<2^-56. Between table entries, log(1+u), 0<=u<=1/4096, lies between its alternating series through u^4 and through u^5. Multiplications and divisions are again outward. For interval g evaluation, g is increasing on [0,1/3], decreasing on [1/2,1], concave everywhere, and |g'|<=2 on [1/4,1]; the code uses endpoint bounds with the Lipschitz correction in the intermediate region, or the trivial upper bound 1 if necessary. The tail mass in (4) is 1 minus a lower bound on the enumerated mass. For full enumeration the code checks that the total mass intervals contain the known normalized masses.

The Python companion converts these enclosing intervals outward to the existing signed scale 10^30 and propagates (1) through n=120 using exact small epsilon_n through n=18 and (7) thereafter. It additionally independently enumerates the literal permutations through n=8 with the earlier exact finite law generator and compares the directly computed skew-cut entropy and epsilon_n against the compressed intervals; all checks agree. The following selected values are outward bounds in units 10^-9:

| statistic | lower | upper |
|---|---:|---:|
| J_10 | 56573719 | 56573720 |
| epsilon_10 | 241619797 | 241619798 |
| J_18 | 4522669 | 4522671 |
| epsilon_18 | 39677294 | 39677298 |
| J_25 | 492405 | 2162185 |
| J_40 | 4964 | 67439 |
| J_60 | 11 | 472 |
| H_18 | 18467318069 | 18467318073 |
| H_25 | 26607550727 | 26609601527 |
| H_41 | 45322574148 | 45325112162 |

## 6. A rigorous Poisson tail and strict phase separation

For N_t~Pois(t) set b(t)=(E H_(N_t)+H(N_t))/t and Psi(t)=H(C|variable-length pattern) for the root counts. The exact Poisson entropy identity, continuous multiplicatively periodic limit profile, and de-Poissonization were proved in `transpose-phase-agent9.md`:

    A(t)=b(t)-sum_(j>=1) Psi(3^j t)/(3^j t),    A(t)<=b(t).

At intensity 3s the three child counts are independent Pois(s). With probability at least 1-p0, p0=3e^-s, all are positive. On this event the last canonical plus component is the skew pair, so the only count ambiguity is its split. Let

    J(s)=sum_(r>=2) Pr(Pois(2s)=r)(1-2^(1-r)) J_r/(1-e^-s)^2.

This is the conditional split entropy for the pair of independent positive Poisson child counts. Conditioning on the full observed pattern also reveals its total and lone-child pattern, and the latter is independent of the pair on the all-positive event. If some count is zero, encode the failure bit and then the count vector using at most (N+1)^3 possible vectors conditional on total N. For s>=25, log(3s+1)<=s. As in the previous arity proofs, monotonicity of p(1-log p) and p log((3s+1)/p) permits replacing the failure probability by p0, giving

    Psi(3s)/(3s) <= J(s)/(3s) + 9e^-s.                          (8)

By (5), using log(r-1)<=r and exponential tilting of the Poisson series,

    J(s) <= 2 e^(-s/3) (5s/3)/(1-e^-s)^2.

More sharply for the first scale s=25, use the exact J intervals through r=60; the omitted numerator is bounded by

    2e^(-s/3)(5s/3) Pr(Pois(5s/3)>=60),

and the latter tail by its first mass divided by 1-(5s/3)/61. This follows by the same tilt, using r*Pr(Pois(lambda)=r)=lambda*Pr(Pois(lambda)=r-1). At subsequent scales s=3^j*25, j>=1, (8) and the coarse J bound give Psi(3s)/(3s)<=14e^(-s/3) (use 1-e^-s>=1/2). Summing the geometric majorant gives total subsequent loss <=28e^-25. Thus

    A(25) >= b(25)-J(25)/75-37e^-25.                             (9)

All these bounds use rational Poisson/exponential enclosures from the earlier certificates. Evaluate b(25),b(41) using H_n through 120 and the remaining entropy expectation divided by t at most (t/2)Pr(Pois(t)>=119), since H_n<=log(n!)<=n(n-1)/2. Bound that tail by its first mass divided by 1-t/120. The Poisson entropy itself is enclosed by the existing `L(t)` procedure. The strict integer certificate gives the following outward bounds in units 10^-9:

| quantity | lower | upper |
|---|---:|---:|
| b(41) | 1185449104 | 1185531177 |
| b(25) | 1185589820 | 1185707811 |
| J(25) | 1939 | 116494 |
| total loss in (9) | 26 | 1554 |
| lower formula for A(25) | 1185588266 | 1185707784 |

Therefore A(41)<=b(41)<1.18554, whereas A(25)>1.18557, proving the theorem.

## Scope

The original verified Q1.7 record remains one count. The new construction covers all nonmonotone deterministic ternary labels by permuton coordinate symmetries; the two monotone deterministic labels converge to zero. This does not resolve random ternary or random binary laws. The compressed canonical-composition ambiguity method is new in this dossier and provides much tighter entropy control than the earlier full-law enumeration for small arities.
