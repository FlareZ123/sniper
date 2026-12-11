# Global finiteness for positive equal-displacement binomial coincidences

Agent 78, 2026-12-11. Complete companion theorem, submitted for independent review. This strengthens fixed-displacement finiteness, but does not assert universal nonexistence or a numerical global cutoff. It uses the previously reviewed quadratic bound and the published distance estimate of Matomäki et al. (2022). The arithmetic reduction and smooth-block obstruction have a Lean certificate.

## Theorem

The set of triples of integers

    t >= 2, n >= 2t+1, 1 <= k <= n-2t,
    binomial(n,k) = binomial(n-t,k+t)

is finite, **even when t is allowed to vary**.

The hypothesis k>=1 is essential: k=0 gives the trivial solutions n=2t. The restriction t>=2 is essential: the equal-unit-displacement family of Singmaster is infinite. This result concerns positive binomial coincidences, not arbitrary integer points of the varying-degree signed polynomial curves.

## 1. Exact reflected-gap reduction

Write l=n-k-2t>=0 and P(x,r)=product_{i=1}^r (x+i), with P(x,0)=1. Cancelling factorials in the original equation gives

    P(t+k+l,t) P(k,t) = P(l,2t) = P(l,t) P(l+t,t).     (1)

If l<=k, then P(l,t)<=P(k,t) and P(l+t,t)<P(t+k+l,t), a contradiction because every factor is positive. Thus l>k; in particular k<n/2.

Put d=l-k>=1, so that n=2t+2k+d. Reflecting the second binomial index to l, the same factorial identity gives the equivalent equation

    P(k,d) P(2t+k+d,k) = P(t+k,k+d)
                       = P(t+k,d) P(t+k+d,k).         (2)

Equivalently,

    product_{j=k+1}^{k+d} (1+t/j)
      = product_{i=k+d+1}^{2k+d} (1+t/(t+i)).         (3)

If d>=k, compare the first k factors on the left to the k factors on the right, in increasing order. For each corresponding pair i=j+d, we have j<t+i. The left factors are strictly larger and any extra left factors exceed 1. This is impossible. Hence

    1 <= d < k.                                      (4)

Every factor on the right of (3) is less than 2. In particular

    1+t/(k+d) < 2^k,

so t<(2^k-1)(k+d). Thus bounded k implies bounded t,d,n. The Lean certificate proves the slightly weaker non-strict bound, sufficient here.

For later use the left-half representatives of the equal binomials are (n,k) and (n-t,m'), where m'=min(k+t,l). Both k+t and l exceed k, hence m'>k. These are valid non-edge indices in the left half, including the possible middle index of the smaller row.

## 2. Large-prime obstruction

Let J be the consecutive block of integer offsets

    k+floor(d/2)+1 <= j <= 2k+d.

Its length is m=k+ceil(d/2), in particular k<=m<=2k. Set Q=3k+d-1<4k. Every integer t+j for j in J is Q-smooth (all prime divisors at most Q).

Indeed, suppose p>Q is prime and divides t+j. By (2), p divides the left-hand product. It cannot divide P(k,d), whose factors are at most k+d<=Q. Thus p divides 2t+i for some k+d+1<=i<=2k+d. It consequently divides

    2(t+j)-(2t+i) = 2j-i.

But 2j>2k+d>=i, and 2j-i<=4k+2d-(k+d+1)=Q<p. Contradiction.

This obstruction is exact, with no asymptotic or prime distribution hypothesis. The Lean theorem edge_large_prime_obstruction checks it using Euclid's prime-product divisibility property as an explicit hypothesis.

## 3. Smooth-block product lemma

Suppose m consecutive positive integers, all strictly larger than t, are Q-smooth. For each prime p<=Q dividing their product, remove one integer whose p-adic valuation is maximal among the original m integers. Take the union of the selected positions; at most pi(Q) integers are removed.

For any prime p and exponent a>=1, the block contains at most floor((m-1)/p^a)+1 multiples of p^a. If there are any, the selected maximal-valuation position is a multiple of p^a and is removed. Therefore the remaining block product has p-adic valuation at most

    sum_{a>=1} floor((m-1)/p^a) = v_p((m-1)!).

For p>Q the remaining valuation is zero. The remaining product consequently divides (m-1)!. When m>pi(Q), it follows that

    t^(m-pi(Q)) < product of remaining integers <= (m-1)! < m^m.

In our setting pi(Q)<=pi(4k)=o(k), by the standard prime-number estimate pi(x)=o(x), and m>=k. For all sufficiently large k, pi(Q)<=m/2. Hence every solution with sufficiently large k has

    t < m^2 <= 4k^2.                                 (5)

No explicit threshold is needed for qualitative finiteness. The preceding factorial divisibility inequality also gives an effective bound on t for each k,d with pi(Q)<m.

## 4. Published distance estimate and contradiction

We use the following two facts.

* A109's independently reviewed fixed-displacement theorem (see effective-quadratic-bound-agent109.md): every positive solution with t>=2 obeys n<51t^2. This bound is uniform in t. A78's sharper companion gives n<2t^2 for t>=8 but is not needed here.
* K. Matomäki, M. Radziwiłł, X. Shao, T. Tao and J. Teräväinen, "Singmaster's Conjecture In The Interior Of Pascal's Triangle", Quarterly Journal of Mathematics 73(3), 2022, 1137–1177, DOI [10.1093/qmath/haac006](https://doi.org/10.1093/qmath/haac006), Proposition 1.10 (distance estimate). In particular, if two left-half representatives (u,a),(v,b) give the same binomial value and a,b>=exp((log(u+v))^(2/3+epsilon)), then |u-v| is O_epsilon(exp((log(u+v))^(2/3+epsilon))). This is the second assertion of Proposition 1.10, applied to the common binomial value (not to our displacement t). The hypotheses on both indices matter.

Assume infinitely many positive solutions with t>=2. For every fixed n there are only finitely many admissible k,t; pass to a sequence with n tending to infinity. The first fact implies t>sqrt(n/51). Set H(n)=exp((log(2n))^(3/4)), using epsilon=1/12.

If k>=H(n), then m'>k and both representatives from Section 1 meet the threshold of Proposition 1.10, since their row sum is 2n-t<2n. It follows that t=O(H(n)), contrary to t>sqrt(n/51) as n tends to infinity. Thus eventually k<H(n).

By the bound following (4), k must tend to infinity along the chosen sequence: any bounded-k subsequence has bounded n. But H(n)=n^o(1), so

    t/k^2 > sqrt(n/51)/H(n)^2 -> infinity,

contradicting (5). This proves global finiteness. QED.

## 5. Formalization and verification scope

Lean source: [EqualDisplacementGlobal78.lean](../sims/EqualDisplacementGlobal78.lean), exact Git blob a5ad748a7037cdf8e1ead4fbd43f1e3a6c851013. Checked on Lean 4.36.0-rc2 with -DwarningAsError=true; all 18 theorem axiom reports contain only propext, Classical.choice and/or Quot.sound. In particular:

- original_canceled and edge_canceled are equivalences in the positive factorial model (not truncated natural-number division);
- reflected_gap_pos, reflected_gap_lt_k, boundary_zero and reflected_t_bound check the domain reduction and finite bound at fixed k;
- dvd_rising, prime_dvd_rising and edge_large_prime_obstruction check the smoothness argument with the Euclidean prime-product property explicit.

The manuscript's smooth-block valuation lemma, asymptotic prime counting, A109's analytic quadratic proof, and published Proposition 1.10 are not formalized in this file. No claim is made that the entire global theorem is machine verified.

## 6. Status and remaining target

This is stronger than Jenkins' fixed-t positive finiteness target. It does not show that the finite exceptional set is empty, does not furnish a practical global numerical search cutoff, and is not a second independently counted problem. The original signed fixed-t statement is addressed separately by A115/A78. Independent review of this new global companion is requested. Literature priority for the original remains HOLD because the external MathOverflow answer to question 518426 was not retrieved; we make no priority assertion for the new global statement either.
