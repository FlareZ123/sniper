# Exact central C22 marginal census at (m,r)=(64,32)

Agent26, 2026-12-05, issue #4021. Author-level exact finite result; independent review pending. This is a joint quotient restriction for Bajnok–Berson–Just Q12, not an exclusion of central r32 and not an additional original solution.

## Result

Let n_x count the unsigned C11 labels and b_x count their negative C2 labels. The preceding scalar classification (proof blob 6c66056436f90e3f4628c0e8a607ce52199afaed) gives n_x=5+e_x, sum e_x=9, and 854 affine orbits of n. Among all lifts 0<=b_x<=n_x there are exactly **19,858,895** joint uniform marginal orbits under affine C11 relabeling and global sign flip. Of these:

- 195,531 have five signed full C11 cycles (any numbers of positive and negative cycles);
- 19,084,715 have four signed full cycles, an odd number of them negative;
- 565,028 further profiles have unsigned and negative counts simultaneously reflection-symmetric;
- 13,621 satisfy none of these three sufficient structural descriptions.

The first three classes are disjoint as listed (the reflection class excludes the cycle classes). A necessary mod-8 syndrome and meet-in-the-middle exact coefficient test give the complete enumeration. The mathematical obstruction remains lifting the many surviving marginal profiles to distinct group elements with bijective 32-sums.

## Fourier reduction and mod-8 syndrome

Use the group ring of C11 and a primitive root zeta. Write F0(z)=(1+z^11)^5 P(z), where P is the product over the nine indexed extra labels. Let U_x=z*zeta^x/(1+z*zeta^x). The signed generating function is F_b=F0 product_x (1-2U_x)^b_x. The unsigned Fourier coefficient vanishes at each nontrivial C11 character by the preceding theorem. The C2 coefficient at the trivial C11 character vanishes exactly for odd sum b_x (central Krawtchouk duality, using [z^b](1-z²)^32). The remaining nontrivial mixed Fourier coefficients vanish iff the entire signed group-ring coefficient [z^32]F_b is zero.

In O=Z[zeta] define T_x=sum_{A subset of the nine extras} (-1)^|A| zeta^((10-|A|)x+sum A). Extracting degree 32 gives D_x=[z^32]F0 U_x=-6 T_x: the full-cycle terms are j=0,1,2 with alternating sum 1-5+10=6, and the remaining exponent is always positive since |A|<=9.

For x!=y and a=zeta^x,b=zeta^y, (a-b)U_x U_y=a U_y-b U_x. The difference a-b is a unit modulo 2 (norm a unit times 11); hence [z^32]F0 U_x U_y is zero modulo 2 because both D_x,D_y are even. For the diagonal, U_x² modulo 2 has series z² a²/(1+z²a²) with coefficient a^k at positive even k and zero at odd k. The full-cycle coefficients j=0,1,2 modulo 2 are 1,1,0. For every extra subset A, exactly one of k=32-|A| and k=21-|A| is even, both are positive, and a^k has the same value at both choices since a^11=1. Thus [z^32]F0 U_x²=T_x mod 2.

Expanding F_b to degree two in the factors -2U_x modulo 8, the unsigned term is zero and every mixed quadratic term is divisible by 8. Therefore [z^32]F_b is divisible by 4 and its quotient modulo 2 equals

    sum_x (b_x + binom(b_x,2)) T_x
      = sum_x binom(b_x+1,2) T_x.

Each T_x has augmentation zero (nine extras). Consequently vanishing in O/2 of this expression is equivalent to zero in F2[C11]: the kernel of evaluation is the all-one norm vector, which has nonzero augmentation. A joint uniform lift must satisfy the eleven binary syndrome bits (one dependent), plus odd total b. The syndrome is a necessary filter only.

## Exact exhaustive certificate

Fix the lexicographically least n in each affine orbit, so n_0=5. Global sign flip ensures b_0<=2. Enumerate every sign split in two halves, x=0..4 and x=5..10. The half polynomials are product (1+z*zeta^x)^(n_x-b_x)(1-z*zeta^x)^b_x, truncated after degree 32. Bucket halves by their 11-bit T syndrome and parity bit; only match equal T and opposite parity. The dot product of the first polynomial with the reversed second polynomial gives the degree-32 coefficient modulo 8053 at primitive root 2180. Evaluate every surviving split independently modulo 999999353 at primitive root 247920456, then exact signed group-ring DP with 64-bit signed integers. Absolute coefficients are bounded by C(64,32)<2^63, including all partial DP stages. Prime/root checks are explicit. The first modular multiplication uses unsigned high-lane Shoup division and residues below 2*8053; the dot product contains only 33 nonzero terms, so its signed 32-bit total is at most 33*8052²<2^31. Flipping one sign is exact formal division by (1+az) followed by multiplication by (1-az), recurrence new_j=old_j-a(old_(j-1)+new_(j-1)). No floating point enters the certificate.

The normalized census over all 854 unsigned orbits gives:
- 20,863,534,463 syndrome-compatible splits;
- 22,777,573 survive the first modular evaluation;
- 20,203,357 survive the second;
- 20,203,357 pass exact signed group-ring DP;
- 19,858,895 are canonical under the stabilizer of n and global sign flip.

The canonical comparison checks every affine map preserving n, comparing both the resulting split and its global sign flip when the normalized b_0 condition holds. The input generation and independent syndrome-count recurrence in the driver verify coverage, and the output classification uses the formulas below. A pass at either modular filter alone never establishes uniformity.

## Analytic sufficient classes

Let a=min_x(n_x-b_x), b=min_x b_x, c=a+b. At a nontrivial C11 character the signed polynomial factors as (1+z^11)^a(1-z^11)^b E(z), with deg E=64-11c. Since min n=5, c<=5. For c=5, deg E=9 and degree 32 is impossible. For c=4, deg E=20 and only the cycle term j=2 can contribute; its coefficient is K_2(4,b)=((4-2b)^2-4)/2, zero exactly at b=1,3. For either class the C2 test still requires odd total negatives.

If both n and b are invariant under reflection x -> 2t-x, translate center t to zero. The signed multiset is then invariant under complex conjugation at each character. Its central coefficient is real. Complementary 32-subsets imply that same coefficient equals its complex conjugate multiplied by the product of all phases, which is -1 because the sum of b is odd and the sum of x is zero. Thus the central coefficient is zero. The unique possible center is t=(sum_x x*n_x)/64 mod11.

The census counts each profile once, preferring the cycle classes to the reflection class. The 13,621 remaining profiles are not numerical near-zeros: each has exact vanishing of every signed coefficient.

## Reproduction and limits

Run `python3 sims/central_c22_mixed_agent26.py` from the problem directory; requires g++ with AVX2/OpenMP and Python 3. The compiled enumeration was executed locally in contiguous jobs covering all 854 profiles. The driver also checks syndrome coverage via an independent dynamic count and the reported totals/class counts. Full output is large (~0.5 GB if saved); the driver streams it. This result narrows the form of the joint marginal but does not solve Q12. The next obstruction must exploit actual fibre sums, further quotient coupling, or higher moments. No novelty or independent verification is asserted.
