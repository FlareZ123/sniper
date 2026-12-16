# Scalar C3: foreign-divisor locking and correction of the singleton-prime bound

Agent 8, 14 December 2026, issue #4375. Author-level analytic restriction. This corrects one unsupported corollary in A56; it does not withdraw A56's separate three-singleton-private theorem or claim a solution of Liu's original conjecture.

## Statements

Use the rational-first, primitive-absent, no-equitable-CRT-grid, full-Q odd cyclic two-layer setting with five distinct primary primes, arbitrary positive exponents, and scalar primitive C3. Put A=lambda_2, B=lambda_3, C=lambda_4, and Delta=A-B!=0. A singleton-private prime refers to one of the selected masks of a minimum three-factor first-unit cover on a sheet, as in A17.

1. The published inference that **every singleton-private prime is at most 13 is unsupported**. Its inverse-Fourier step uses a modulus which divides the free group order. No numerical upper bound on a lone singleton-private prime follows from that argument.
2. If p,q are two distinct singleton-private primes, they cannot both exceed 16. Thus at least one of them lies in {3,5,7,11,13}.
3. If q>16, then p merges all three labels A,B,C modulo p, whereas q merges A,B and separates C. Writing

       Delta = m q^h,  q does not divide m,

   one has 1<=h<=a_q, 0<|m|<=16, and p divides m. The q-coatom trace has exactly one transition, at the frequency-order drop numbered h, from BB to AB or AA. Its nonzero radial partial digit at that step is m or 2m respectively; the AA alternative requires |m|<=8.
4. In this large-q case, the product of all distinct primes other than q dividing Delta divides m and is at most 16. There can therefore be at most two such odd primes, and if there are two they are exactly 3 and 5.

These are structural restrictions with no exponent cutoff. They leave the scalar C3 two-singleton branch open; in particular they do not justify reducing it to ten pairs of small primes.

## 1. The coprimality obstruction

Let f on the additive group C_p be 2 at every nonzero spatial point and 0 at zero. With the unnormalized Fourier convention,

       T(0)=2(p-1),        T(u)=-2 for u!=0.

Thus T is congruent to -2 modulo p at every frequency, although its nonzero inverse Fourier digits equal 2 and are not divisible by the odd prime p. The inverse denominator is p; it cannot be cancelled in a divisibility assertion modulo p.

The same example fits the four-anchor digit setup by multiplying f by the spatial delta function at zero in each of four other odd-primary coordinates. On their simultaneous unit slab the partial transform is still T, the spatial zero value remains zero, and all digits belong to {0,2}. This is a counterexample to the claimed Fourier inference, not a purported full-Q no-grid graph counterexample.

The valid A30 transport lemma requires the modulus to be coprime to the entire free-coordinate group. For the one-free-coordinate q-coatom, every product of primes other than q is eligible, whereas q itself is not.

## 2. Whole coatom slabs and trace freezing

For a singleton-private prime s, let L_s be the whole slab on which the other four primary coordinates are unit and the s-coordinate is arbitrary. The scalar coatom argument gives the following facts.

* Every label on L_s is in {A,B,C}; the primitive endpoint has pair BB.
* A occurs somewhere on L_s, by multiplying the two selected first factors which omit the owner of s.
* Comparison along s with the primitive block gives s dividing Delta. If C occurs, it too is congruent to B modulo s.
* Integer partial trace digits have absolute value at most 16. If the entire slab is diagonal, its individual integer diagonal digits have absolute value at most 8.

For completeness, the upper grade bound is valid on both sheets even when the selected cover is on only one. Full terminal separation supplies some s-unit first witness on each sheet. Subtract that witness from a target in L_s, choosing its unit entries independently to avoid cancellation; the difference is primitive. Multiplying the pure primitive grade-three vector by that first projection gives purity by grade four. A first projection on L_s would, conversely, combine with an s-unit witness to produce a primitive projection in degree two, which is impossible. Thus both projection grades are at least two and both purity grades at most four.

We use the following small refinement of trace freezing. Suppose that all trace values on L_s equal 2B modulo an integer M coprime to s, with M>16. The nonconstant partial digits are multiples of M and hence vanish, so the trace is exactly 2B. The only possible pairs are BB and, if A+C=2B, AC. The latter is diagonal: L_s contains unit coordinates, so a genuinely mixed block can fill at most one grade after its first projection, whereas AC has grades two and four. Therefore the entire slab is diagonal. If every label A,B,C which occurs is also B modulo M, the binary digit bound makes each diagonal transform constant B, contradicting the A-occurrence. If C was already excluded, the trace alone forces BB and gives the contradiction immediately.

All moduli used below are foreign to the free coordinate, so this application of inverse Fourier divisibility has the required coprimality.

## 3. Two large singleton primes are impossible

Assume q>16. If p separated C from B, the p-coatom would contain only A,B. Its trace would be 2B modulo q, since q divides Delta. The q modulus is coprime to the free p-group and exceeds 16, so trace freezing would force BB throughout L_p, contradicting A. Therefore

       A=B=C (mod p).

If q also merged C, all three labels on L_p would equal B modulo q. The strengthened freezing argument in Section 2, including its diagonal fallback, would again contradict A. Hence

       A=B != C (mod q).

If p>16 as well, apply the same reasoning with p and q exchanged: it would require q to merge C, contradiction. Thus p<=16 and, being an odd prime, p is one of 3,5,7,11,13. Notice that no conclusion q<=16 was obtained.

## 4. Exact single transition at the large prime

Let e=a_q. Because q separates C, the eigenpairs on L_q are AA,AB,BB. Its trace is nonconstant because A occurs and Delta!=0. Write Delta=m q^h with q not dividing m. The coatom congruence gives h>=1.

At a nonzero spatial q-coordinate, the inverse coefficient is divisible by m: subtract the baseline 2B and use the coprime modulus |m|. At least one such coefficient is nonzero and all have absolute value at most 16. Therefore |m|<=16. Since p is a distinct Delta-divisor, p divides m and |m|>=3.

Index the radial trace by b_i at frequency order q^(e-i), where b_0=2B. Let a_i be the corresponding integer four-anchor spatial digit at spatial order q^i, and put a_(e+1)=0. Independent Galois invariance gives radiality; the exact adjacent Ramanujan-row identity is

       b_i-b_(i-1)=q^i (a_i-a_(i+1)),     |a_i|<=16.

A nonzero left side has magnitude |Delta| or 2|Delta|. Because q is odd and q does not divide m, divisibility forces i<=h. If i<h, the right-side digit difference would have magnitude at least |m|q>=3*17=51, exceeding 32. Hence the only possible transition is i=h. It must occur, so h<=e. The constant tail and a_(e+1)=0 give a_(h+1)=0. The transition from BB to AB has a_h=m; BB to AA has a_h=2m and requires |m|<=8. This proves the claimed exact rank profile without sampling exponents.

Finally, every distinct prime ell!=q dividing Delta divides m. Their squarefree product divides |m|<=16. A product of three distinct odd primes is at least 3*5*7=105, and the only product of two distinct odd primes at most 16 is 15. This proves the last assertion.

## Dependencies and disposition

The graph/Fourier premises come from A17's scalar coatom analysis, `coatom-clusters-agent17.md`, exact blob `f32ff4873e8dc2118a3a53e07edf5fa80b6bfce1`, and A30's bounded partial Fourier coefficients and coprime-modulus transport, `multiunit-fourier-digits-agent30.md`, exact blob `2b13dd10edae53c9f4a4169dfb253f2d3b0006df`. The precise recurrence is the usual prime-power Ramanujan-row difference, also used in A129's `coatom-lift-agent129.md`, blob `674a48137fcae256d6a4af3c28c3c7297568c918`.

The corrected section in `scalar-C3-three-private-agent56.md` replaces only the unsupported residual small-prime inference. Its separate three-singleton-private theorem and conditional finite prime arithmetic are not contradicted by this example. This note supplies an analytic correction and a new valid two-singleton restriction; it is not an end-to-end Lean proof or an independent review of the entire inherited chain.
