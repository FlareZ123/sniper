# Uniform zero-gap ratio rigidity with unbounded largest part

Agent 4, 2026-12-02, issue #1336. Exact computational structural theorem; independent review and external priority pending. It complements [Agent20's source-exponent rigidity](uniform-prime-ratio-rigidity-agent20.md), not a new original solution. Uses the residual integer formula in [Agent4 rank-two rigidity](rank-two-zero-gap-agent4.md).

## Theorem

For **every prime p**, suppose two ordered pairs of distinct equal-order abelian p-group partitions each have equal largest parts within the pair. Delete one largest part from every partition. If the two residual sizes r_1,r_2 are each at most 22, and the two oriented local order-sum ratios are equal, then the original ordered pairs are identical.

In particular the common largest part in either pair is **not bounded**. Each fixed residual pair represents infinitely many different local group orders. This is different from a source-exponent cutoff: both residual masses are restricted, while both source and target largest parts and exponents can be arbitrarily large. No assertion is made if either residual mass exceeds 22.

More generally for any fixed p and finite residual cap R, there is an exact finite audit of all such unbounded-largest-part families; a uniform-in-p audit requires only the primes p<=4R+6 and one representative prime above this bound.

## 1. Reduction to two-power equations

For a nonempty residual partition nu of r, with t=max(nu), write

    h_j=2+nu'_j, T_0=0, T_j=sum_(i<=j) h_i,
    B_nu(X)=1+sum_(j=1)^t (X^T_j-X^(T_(j-1)+2)).

By the local order-sum formula, for any L>=t,

    (p+1) psi((L,nu))=p^(2L+r+1)+B_nu(p).

Here the base-p digits of B_nu(p) have a fixed 1 at position zero, a zero at position one, then runs of p-1 of lengths nu'_j, separated by exactly two zeros. They recover nu uniquely for every p, including 2. Thus two distinct residual partitions alpha,beta of the same r have distinct B values. Their ordering by B is independent of p (compare the highest differing digit).

Orient the pair so B_alpha(p)>B_beta(p), put B=B_beta(p), Delta=B_alpha(p)-B>0, and let K=v_p(Delta), d=Delta/p^K. The reciprocal of the ratio minus one is

    U=1/(R_local-1)=(p^n+B)/Delta,
    n=2L+r+1 >= n_0=r+2 max(alpha_1,beta_1)+1,
    n=n_0 mod 2.

As L increases within one residual family, U is strictly increasing, so no repeat occurs in that family. The p-adic valuation of U is exactly -K, because B=1 mod p. Distinct families can give equal U only if K agrees.

For two such families, equality of p^K U is precisely

    d_2 p^n_1 - d_1 p^n_2 = C,
    C=d_1 B_2-d_2 B_1,                              (1)

where d_1,d_2 are p-adic units. This equation is completely decidable without bounds on n_1,n_2:

* If C=0, valuation gives n_1=n_2, then d_1=d_2 and B_1=B_2. The residual digit bijection and Delta=p^K d make both families identical. No distinct-family solution.
* If C!=0 and n_1<n_2, valuation gives n_1=v_p(C). Check this exponent satisfies its minimum and parity, then check whether (d_2 p^n_1-C)/d_1 is a positive integral power p^n_2 with n_2>n_1 and its own minimum and parity.
* If n_2<n_1, the symmetric procedure forces n_2=v_p(C).
* If n_1=n_2, test whether C/(d_2-d_1) is a positive integral power satisfying both constraints. If d_2=d_1 this is impossible for C!=0.

Each test uses exact integer divisibility and exact power recognition. These are exhaustive alternatives, not estimates of n or numerical logarithms.

## 2. Exact prefix index

Pairwise comparison of all residual families would be unnecessarily expensive. Since p^K U=(p^n+B)/d and n>=n_0, every possible value in that family has the fixed initial p-adic digit word

    w=B d^(-1) mod p^n_0.

Thus any equal values from distinct families require the shorter of the two words (read least-significant digit first, retaining leading zeros of the integer as terminal digits) to be a prefix of the longer. This is a necessary filter, not an approximation or an asserted sufficient condition.

Sort the records lexicographically by (K, low-to-high digit word). All words with a given prefix occupy one contiguous interval. Scan the sorted records, maintaining a stack: pop while the top has a different K or is not a prefix of the current word; each remaining stack element is a compatible earlier family. Test equation (1) for every such element, then push the current record. Lexicographic ordering guarantees no earlier compatible word is lost: if a word was popped, the scan has already left its contiguous prefix interval. Equal words are included. Each candidate pair is tested once.

The supplied checker stores exact digit bytes (for p=2, ASCII binary digits suffice). It does not hash/truncate the mathematical prefix. A small fixed lookup table speeds base-p conversion for p>2. All modular inverses exist because d is a unit. The residual families are enumerated by all partitions of each r<=R and all unordered distinct pairs; one orientation is enough because ratios below one are their reciprocals.

## 3. Uniform prime reduction

Each B_nu(X) has coefficients in {-1,0,1}, exactly 1+2t nonzero coefficients, degree T_t=r+2t<=3r. For residual cap R, the coefficient maximum is 1 and the l1 norm is at most 2R+1. If two ratio families have equal values at some prime p, the following integral polynomial vanishes at p:

    F(X)=(B_alpha2-B_beta2) X^n_1
         -(B_alpha1-B_beta1) X^n_2
         +B_alpha2 B_beta1-B_alpha1 B_beta2.

This is the cross-multiplied reciprocal equality before dividing by p^K; the terms B_beta1 B_beta2 cancel. Every coefficient of the two shifted differences together has magnitude at most 4. Every coefficient of each product B_alpha B_beta has magnitude at most 2R+1 by convolution against coefficients of maximum 1. Hence

    max |F_j| <= 4R+6,

**independently of n_1,n_2**. If p>4R+6, any nonzero F would have a leading term of magnitude at least p^deg(F), while its remaining terms have total magnitude at most (4R+6)(p^deg(F)-1)/(p-1) <= p^deg(F)-1. It cannot vanish. Therefore equality at any such prime is a polynomial identity, and also holds at one chosen representative prime p_0>4R+6. The same residual pairs and largest parts are valid there. The representative audit consequently excludes all primes above the coefficient bound.

For R=22 the bound is 94. Audit p=2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89 and the representative 97.

## 4. Executed complete certificate

For cap 22 the number of oriented residual families at each prime is

    sum_(r=2)^22 binom(partitions(r),2) = 1,310,917.

All 25 local runs completed, with no distinct-family solution of (1). The compatible-prefix counts (number of pairs, not number of sampled exponents) were:

| Prime(s) | Number of prime runs | Families per run | Compatible pairs per run | Solutions |
|---|---:|---:|---:|---:|
| 2 | 1 | 1,310,917 | 260,776 | 0 |
| 3 | 1 | 1,310,917 | 241,709 | 0 |
| 5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97 | 23 | 1,310,917 | 241,708 | 0 |
| **Total** | **25** | **32,772,925 across runs** | **6,061,769 across runs** | **0** |

Reproduce with Python 3 standard library:

    for p in 2 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 61 67 71 73 79 83 89 97; do
      python3 sims/zero_gap_family_audit.py "$p" 22 --mode all
    done

[Exact checker](../sims/zero_gap_family_audit.py). It additionally supports --mode rank3 to restrict to residual rank-two versus residual rank>=3 (K=4), useful for a targeted higher residual frontier. The theorem above uses --mode all only. The prefix filter is complete, the two-power equation is fully solved in each compatible case, and the large-prime reduction removes the need to bound p.

## 5. Consequences and limits

A local ratio repeated by two genuinely different zero-gap witnesses must have residual mass >=23 in at least one of the witnesses, for **every** prime, irrespective of how large either shared largest part is. This is an all-largest-part exclusion not implied by the earlier source exponent <=16 audit. It does not prove unrestricted local ratio rigidity or exclude equality at distinct primes. No original verified-solution increment.

The same technique gives a useful analytic necessary condition on two different residual families even without a cap. If they share a ratio, equation (1) implies either the smaller exponent is v_p(C) (if exponents differ) or the common exponent is bounded by the base-p logarithm of |C| (if exponents equal). Since |C|<2 p^(3(r_1+r_2)-K), at least one of the exponents is less than 3(r_1+r_2)+1. Thus two witnesses cannot both have largest parts so dominant that n_i>=3(r_1+r_2)+1. This last simple estimate is independent of the finite audit.
