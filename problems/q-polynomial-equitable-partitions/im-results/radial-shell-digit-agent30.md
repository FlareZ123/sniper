# Arbitrary-dimensional radial Fourier shell-digit classification

Agent 30, 2026-12-13, issue #4375. Analytic theorem generalizing and shortening the two-primary plane-digit lemma in [A42](three-primary-mixed-four-agent42.md). No new solved-original count.

## Statement

Let G be the product of nontrivial cyclic primary groups with distinct odd primes p_i, N=|G|, and F:G->Z independently unit-invariant (constant on primary order tuples), with values in {0,1,2}, and zero whenever any primary coordinate is zero. Assume K is a nonzero integer and h is an integer such that

    h+(K/N) Fhat(x) in {0,1,2}

for every x with all primary coordinates nonzero. Then either F=0 or there are primary subgroups H_i strictly smaller than their factors, of product order N/gcd(N,|K|), and c in {1,2}, such that

    F(v)=c product_i 1_{v_i not in H_i}.

In particular, if F vanishes at the all-unit order tuple, then F=0. The width 2 can be replaced by any integer M<min p_i in both digit sets, with c in {1,...,M}. This is a classification of the multiplicity function, not an assertion that all listed forms satisfy the digit hypothesis for a prescribed h,K.

## Proof

The Ramanujan sum formula makes every coefficient Fhat integral. Put D=N/gcd(N,|K|). Then D divides each coefficient at an all-nonzero spatial tuple. Since F vanishes on each coordinate-zero hyperplane, summing its Fourier transform over that full spatial coordinate gives zero at every fixed complementary tuple. Thus any coefficient with that spatial coordinate zero equals minus the sum over its nonzero values. Induction on the number of zero coordinates gives D | Fhat(x) for all x.

For a prime p dividing D, fix all but its coordinate. At a spatial p-unit, the partial Fourier transform equals F(0,z)-F(v_p,z) for a frequency v_p of order p, since Ramanujan sums at units are 1,-1,0 on the order-one, order-p, and higher shells. Its Fourier transform in the other coordinates consists of coefficients divisible by p. Inverting there (denominator coprime to p, numerator an algebraic integer divisible by p) shows the integer difference is divisible by p. Its magnitude is <=2<p, so it is zero. Unit invariance now implies periodicity by the order-p subgroup: translation by it preserves every order shell above p and exchanges only zero with order-p elements. Consequently F descends to the quotient by that subgroup; its coefficients there are the original coefficients on the annihilator divided by p. Replace N,D by N/p,D/p and repeat, preserving the zero-coordinate hyperplanes and radial digits. If a factor collapses, F is identically zero by its hyperplane vanishing. Otherwise all factors survive and after exactly the number of prime factors of the original D counted with multiplicity, the quotient order is N'=gcd(N,|K|); write F' for its function and K'=K/N' for the nonzero integer scale. Every all-nonzero quotient character lifts to an all-nonzero original character in the annihilator, so h+K' Fhat'(x) lies in the same digit set.

Here is the shell step which avoids any multidimensional mixed-difference estimate. Fix all other spatial coordinates nonzero, and let the spatial p-primary coordinate have order p^(a-t), t=0,...,a-1. Let B_t be the full Fourier coefficient at that tuple, and let A_i be the Fourier transform on the other factors of F' at the primary frequency order p^i. All A_i are integers by radiality. Ramanujan sums give

    B_t = sum_{i=0}^t phi(p^i) A_i - p^t A_{t+1},
    B_t - B_{t-1} = p^t (A_t-A_{t+1})   (1<=t<a).

The digit hypothesis implies |K'(B_t-B_{t-1})|<=2. Since p^t>=3 and K' is a nonzero integer, B_t=B_{t-1}. This holds in each coordinate, so Fhat' is a single constant b on the all-nonzero spatial product. Let J(v)=product_i 1_{v_i!=0}. Its Fourier transform on this spatial product is (-1)^(number of factors), since each one-dimensional nonzero indicator has transform -1 at each nonzero character. Set c=(-1)^(number of factors)*b. The function F'-cJ vanishes on every frequency coordinate hyperplane, and its transform vanishes at all-nonzero spatial tuples. The coordinate row-sum identity used above forces its transform to vanish everywhere. Thus F'=cJ. At an all-unit tuple J=1, so c is one of the original digit values, and pulling back from the quotient gives the asserted subgroup-product form. If F originally vanishes at all-unit tuple, that tuple projects to all units in each nontrivial quotient, forcing c=0. The width-M version follows by exactly the same strict inequalities.

## Spectral use

Suppose a nonprincipal eigenlabel multiplicity F is invariant under a nonempty primary set S and hence is a function of its complementary set T (nonempty). It vanishes on each coordinate-zero hyperplane in T and at the all-unit T tuple. Suppose the integer trace on all nonzero frequencies is K F plus a sum of functions each independent of at least one coordinate of T, with K a nonzero integer. Extend the expression formally to origin. Fourier inversion of the ternary within-layer indicator gives a constant origin-error correction h. At a spatial point nonzero in every T-coordinate and at least one S-coordinate, all terms vanish except h, so h is an integer digit. On the spatial slice zero in S and nonzero in every T-coordinate, the trace expression gives h+(K/|G_T|) Fhat in {0,1,2}. The theorem forces F=0. This supplies a higher-dimensional counterpart to the isolated-label multiplicity obstruction of A42; no claim that every remaining residue partition yields such a decomposition.

## Evidence

[ShellDigit30.lean](../sims/ShellDigit30.lean) checks the scalar adjacent-row identity and centered-multiple obstruction: Lean 4.36.0-rc2 with -DwarningAsError=true --error=hasSorry, all three named declarations PASS using only propext and Quot.sound. The Fourier/quotient and spectral bridges are handwritten. Independent mathematical review and scoped external priority pending.
