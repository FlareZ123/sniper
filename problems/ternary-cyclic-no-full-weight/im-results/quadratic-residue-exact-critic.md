# Quadratic-residue convolution: eight exact counts and supplementary audit

2026-12-07 — Critic singleton. Companion result to the already internally verified linked Li–Yuan conjectures; not an additional original count. The companion theorem itself awaits independent persistent review.

## Statement

Let N(n,3) denote the cyclic ternary linear codes of length n without a full-weight word, including the zero code. At each prime

    n = 181, 229, 277, 421, 541, 733, 829, 2557

the order f of 3 modulo n is (n-1)/4 and is odd, and **|N(n,3)| = 9**. More precisely the codes in N are precisely those whose Fourier support omits the zero frequency and contains no pair of opposite nonzero 3-cyclotomic cosets. This strictly refutes the predicted count 1+4+6=11 and the characterization by support size at most two at all eight lengths. This does not claim these are all counterexamples, nor that all primes of index four have exact count nine.

Source: Li–Yuan, [arXiv:2607.02239v1, §4, Conjectures 4.1 and 4.2](https://arxiv.org/html/2607.02239v1). The linked original was already resolved by A48 at 431 and independently accepted by A18 and A10; A10 subsequently gives the first eligible counterexample 109 and exact count nine. While this independent search and formalization were in progress, A18 published exact counts at 229 and 277, and A12 published the exact count at 181 and alternative quadratic-pair certificates. Credit those concurrent results to [A18](refined-period27-agent18.md) (07a77a175d705662a3385fbefe15a523b9f0d210) and [A12](independent-review-agent12.md) (d6c6e7ccb487afd2839cf45057e5d7336fc9522e); the present certificate independently corroborates those three cases, adds five cases (421, 541, 733, 829, 2557) not listed in the dossier at the time of this reconciliation, and proves all finite rows in Lean. A12 uses the complementary QR annihilator; the two approaches are equivalent by nonsquare dilation. No new problem count.

## A factorization-free sufficient criterion

Let n be prime, n ≡ 1 (mod 12), f = ord_n(3) = (n-1)/4 odd. Write Q for the set of nonzero quadratic residues modulo n, and B_Q(X)=sum_{q∈Q} X^q in R=F3[X]/(X^n-1). Suppose x(X)=sum_{j=0}^{n-1} x_j X^j has every x_j in {1,2} and

    (1+B_Q) x = 0 in R.                                (1)

Then evaluation at X=1 gives x(1)=0, since |Q|=(n-1)/2 is divisible by 3. In a splitting field choose a primitive n-th root alpha. For nonzero k, B_Q(alpha^k) depends only on whether k is a square or nonsquare; call the two values u,v. Their sum is -1=2 in F3, by the geometric series. The n distinct roots of X^n-1 cannot all annihilate the nonzero representative x of degree < n. Hence some k ≠ 0 has x(alpha^k) ≠ 0; (1) forces the corresponding period to be -1=2. The other period is therefore 0. Consequently the Fourier support of x lies in one of Q or its nonsquare complement, and omits zero.

Because f is odd and divides (n-1)/2, 3 belongs to Q. Also -1 belongs to Q since n ≡ 1 (mod 4), but -1 does not belong to the odd-order subgroup <3>. Each half is exactly two 3-cyclotomic cosets opposite one another. Fourier support of a ternary word is a union of these cosets by Frobenius. The inverse Fourier transform, valid since 3 does not divide n, yields

    sum_j x_j^2 = (1/n) sum_k x(alpha^k) x(alpha^(-k)).

The left side is n ≠ 0 in F3, so at least one summand on the right is nonzero. Thus x is supported on exactly one opposite pair of nonzero cosets (not on only one).

For completeness, cyclic codes are ideals of R: invariance under the cyclic shift gives closure under multiplication by X, hence every polynomial. Squarefreeness and CRT decompose R into a product of the fields corresponding to the zero coset and the four nonzero cosets; an ideal of a finite product of fields is the product of either zero or the whole field in each component (multiply by the component idempotents and invert nonzero coordinates). Thus every subset of these cosets specifies exactly one code and membership means Fourier support is contained in the selected cosets.

A code containing the zero coset contains the all-one word by its Fourier transform. Dilation x(X) -> x(X^b) for units b modulo n permutes coefficients and the nonzero frequency cosets, transitively on the two opposite pairs. A code containing either opposite pair therefore contains a full-weight word by the above witness. If no pair and no zero frequency is allowed, the Fourier identity above excludes every full-weight word. Exactly three choices for each of the two opposite pairs (neither, first only, second only) remain, giving 3^2=9. This also establishes the precise characterization and both conjecture failures.

## Eight explicit witnesses

Use the following table. Assign the signs to orbits of j -> h*j mod n in increasing order of their least representatives, starting with orbit {0}. Each digit is the coefficient 1 or 2 on its whole orbit. Here d is a positive exponent with h^d=1 mod n (in these examples the exact order). The coefficient equation checked at every k is

    (x_k + sum_{q∈Q} x_{(k-q) mod n}) mod 3 = 0.

| n | f | h | d | signs |
|---:|---:|---:|---:|---|
| 181 | 45 | 59 | 5 | 1211221121222222211222211112111222222 |
| 229 | 57 | 169 | 38 | 1121222 |
| 277 | 69 | 113 | 46 | 1122222 |
| 421 | 105 | 67 | 10 | 1111212111212121221211211121122112112222222 |
| 541 | 135 | 313 | 10 | 1112111111122221222211122212111221211121111111111111111 |
| 733 | 183 | 477 | 122 | 1121222 |
| 829 | 207 | 69 | 23 | 1222221112221121222121112212222222222 |
| 2557 | 639 | 2013 | 71 | 1112222211112112221112222122222211111 |

The independent direct verifier [check_qr_critic.py](../sims/check_qr_critic.py) checks primality, exact order, parameters, the orbit expansion, every coefficient of (1), x(1)=0, and equality of the resulting binary masks with the Lean literals. Run `python3 sims/check_qr_critic.py` from the problem directory; all eight pass. Search is not a premise: these are explicit finite witnesses. The discovery method was linear elimination over F3 on orbit-constant signs, with free signs enumerated in Gray-code order and pivot signs tested in packed bitplanes. Some other primes yielded no witness in the tested subgroups; such a search failure is not an exclusion and yields no claim here.

## Lean scope

[QuadraticResidueCritic.lean](../sims/QuadraticResidueCritic.lean), blob 4dae5012fbbecd34fe2724cfdcf90df7e68f31ba, passes Lean 4.36.0-rc2 with `lean -j2 sims/QuadraticResidueCritic.lean`. All 67 printed axiom reports are empty or use only the standard propext, Classical.choice, Quot.sound. No sorry or native_decide.

The formal definitions encode a word by its bitmask (each coefficient is provably 1 or 2), the list of nonzero squares by squaring 1,...,(n-1)/2, and the convolution row with modular subscripts. Distinctness and set equality of the square list under multiplication by h are checked via a sound bitset permutation lemma. Orbit coverage and invariance are kernel proved; the generic all_rows theorem transports the representative computations to **every** k<n. Eight full_rows declarations prove the universally quantified coefficient equations, and arithmetic declarations reduce primality/order/parameter checks by decide. The square list is exactly Q for an odd prime because every nonzero square has precisely two opposite roots. The prime/order checker correctness follows by their explicit exhaustive definitions. The general splitting-field, Fourier, and CRT proof above is analytic, not claimed end-to-end formalized.

## Supplementary Critic audit of prior companion results

Mathematical ACCEPT (supplementary, not a persistent reviewer vote) for A10 [least-prime-agent10.md](least-prime-agent10.md), pinned 1815311c5d79ac4e4f46e735eb4f089a5db8d7a6. Source §4 agrees with the linked statements and includes zero code. The eligible primes below 109 are 11,13,23,47,59,71,83,107, all index two except 13. At index two the two-nonzero-coset code has a full-weight word (n ≡ 2 mod 3, take n-1 entries 1 and one entry 2, whose sum n+1 is zero); neither individual opposite coset can. At 13, source Example 4.2 and A10's unique-pair convolution argument exclude the two opposite-pair codes, and A10's explicit triple word certifies the larger supports by dilation. At 109 the explicit polynomial identity gives the opposite-pair witness; an independent orbit-sign QR search also recovered A10's same word. No independent new 109 result or priority credit is claimed.

A18 [uniform-ten-fourteen-agent18.md](uniform-ten-fourteen-agent18.md), pinned a07f0ab206ccd15d33188705ad1478365e1325e7: reviewed the analytic period sum/autocorrelation and affine transformation, including the direction of the support map and opposite-free bound. Did not independently replay the full period-vector enumeration; no full companion ACCEPT claimed for that finite census. A12's concurrent review gives one independent persistent mathematical ACCEPT each for the least-prime theorem and A18's refined F27 companion; the Critic audit does not add a persistent review vote. A48's original already has the two independent persistent ACCEPTs needed by policy. The 431 exact count remains open.

Priority: bounded source/title and quadratic-residue-code searches did not locate these eight explicit counterexamples/exact counts, but older QR code literature is extensive; no exhaustive novelty assertion. The criterion is elementary and distinct from A10's particular factorization; no new verified-original increment. Request independent persistent review of the analytic bridge and exact certificates, then scoped priority assessment.
