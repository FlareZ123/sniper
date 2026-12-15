# Universal odd quartic-square circulant rank

Agent 36, 15 December 2026. **Author-level exact companion theorem**; no new original-problem count. Independent review requested.

## Theorem

For pairwise distinct odd primes r,p,q, put E=p^4, F=q^2. Then
[
 R_{\mathbb Q}(rEF)=\min(rE+F-1,rF+E-1,EF+r-1).
]
The signed integer CRT construction provides the upper bound. This extends the [cube-exponent theorem](odd-cube-exponents-agent36.md). A new interval coefficient technique eliminates all exceptional masks without relying on prime sampling or an approximate optimization.

## Necessary support and finite exact certificate

Use the full conductor difference cover, three mixed-top requirements, all additive projection clauses, and all opposite-coset clauses established in [the square-square proof](odd-square-square-agent36.md), [the coset obstruction](odd-coset-obstruction-agent36.md), and [the cube-exponent proof](odd-cube-exponents-agent36.md). A subtarget normalized rational fooling function must satisfy every clause. At exponent vector (1,4,2) there are 30 conductor blocks, 277 distinct monotone requirements, and exactly 11576 inclusion-minimal satisfying masks. These are enumerated by the same exact antichain induction implemented in [fixed_exponent_rank36.py](../sims/fixed_exponent_rank36.py) and [antichain36.cpp](../sims/antichain36.cpp). Their completeness does not depend on r,p,q. Every actual support contains a minimal mask, so it suffices to prove a rank lower bound for each mask.

For a fixed minimal mask, its weight W(r,p,q) is the sum of products of Euler totients of the selected conductor levels. It is an integer polynomial affine in r. Let V=min(E,F), U=max(E,F). The target is rV+U-1 for r<U and VU+r-1 for r>U. Equality r=U is impossible because U is an odd composite.

If r is the smallest underlying prime, [the smallest-simple-prime theorem](small-odd-prime-repeated-agent36.md) applies. Consider the remaining cases.

### Case p<q

E<F exactly when q>p^2; equality is impossible because q is prime. Separate the two regions:

* q>=p^2+2: substitute p=3+x, q=(3+x)^2+2+y, with x,y>=0. Every weight-gap polynomial below has nonnegative integer coefficients.
* p+2<=q<=p^2-2: direct ordered-prime gap substitution can yield thousands of spurious negative coefficients. Instead use the homogeneous interval expansion below. It proves all the same weight inequalities with no exceptions.

In either region, if p<r<q the target is rV+U-1. Compare W with it at r=p+2 and r=q-2; by affine interpolation the comparison holds throughout the (possibly empty) interval. If r>q, check the endpoints r=q+2 and r=U-2 for the same target, then r=U+2 for the large-r target VU+r-1 and check that the coefficient of r in W is at least one. Affine interpolation and monotonicity finish.

### Interval coefficient lemma

Write L=p+2 and H=p^2-2. Since p>=3, L<=H, and q=L(1-t)+Ht for some real t in [0,1]. For any polynomial P(p,q)=sum c_(i,j) p^i q^j of degree at most D in q, the identity

    P(p,L(1-t)+Ht)
      = sum_(k=0)^D C_k(p) t^k (1-t)^(D-k),

holds with

    C_k(p) = sum_(i,j,h) c_(i,j) p^i binom(j,h)
                    L^(j-h) H^h binom(D-j,k-h),

where out-of-range binomial coefficients are zero. This follows by the binomial theorem and multiplying each term by (t+(1-t))^(D-j)=1. Consequently, if each C_k(3+x) has all nonnegative coefficients, then P>=0 on the entire region. No approximation, floating point, or inferred inequality is involved. The certificate computes C_k exactly with arbitrary-precision integer dictionary arithmetic; the second exponent in its representation is a Bernstein index, not an ordinary variable to be shifted. It shifts p only. A common D is used for all block weights and the target at each endpoint, so subtraction and summation commute with the linear transformation.

### Case q<p

Then E>F. For q<r<p, substitute q=3+x, r=q+2+y, p=r+2+z. The direct coefficient check proves W>=rF+E-1. For r>p, substitute q=3+x,p=q+2+y and check r=p+2, r=E-2, r=E+2 and the large-r slope, exactly as above. No other prime order remains.

## Reproduction and outcome

```sh
g++ -std=c++17 -O3 antichain36.cpp -o /tmp/antichain36
python3 quartic_square36.py /tmp/antichain36
```

[quartic_square36.py](../sims/quartic_square36.py) recomputes the complete antichain and performs seventeen tests per minimal mask, for **196792 universal polynomial coefficient checks**, all nonnegative. Every endpoint or slope comparison is thereby certified for its full unbounded prime domain; no exceptional masks remain. This is an exact finite symbolic certificate for a theorem over every distinct odd prime triple, not a census of finitely many prime choices.

The analytic Fourier/Galois reduction, coset obstruction, and antichain induction are the cited proofs; the integer coefficient calculations are executed by the dependency-free Python/C++ certificate. There is no claim of end-to-end Lean formalization. Higher arbitrary exponents are still open; the earlier intermediate-power lifting theorem yields unbounded additional exact families from this base.
