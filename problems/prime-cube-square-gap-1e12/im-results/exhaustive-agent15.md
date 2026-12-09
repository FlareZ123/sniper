# P2484 full-range minimum and certified near-square filter

Let D=49600 and p range over all primes from 10^6 through 10^12 inclusive. For any positive integer q, if |q^2-p^3|<=D, then with r=sqrt(p) and t=pr=r^3 we have |q-t|=|q^2-p^3|/(q+t)<=D/t. For p>=10^6 this is <=4.96e-5, and for p>=10^8 it is <=4.96e-8. In particular q is the unique nearest integer to t. Thus we need not find both adjacent primes for every p; it suffices to find every prime pair within D. The incumbent meets D and, as nearest integer to t, is necessarily the adjacent prime on its side.

## Coverage

W=2*3*5*7*11*13*17=510510; all p>=10^6 prime are coprime to W. Enumerate the residues 1<=a<W with gcd(a,W)=1, and all blocks b from floor(L/W) to floor(R/W). Each x=bW+a in [L,R] is processed once; no eligible prime is omitted. Extraneous lanes in boundary blocks are excluded from filtered-hit statistics. There are 92160 residues per block. The eleven contiguous ranges in replay.txt partition [10^6,10^12]. All p are integers below 2^40, exactly representable in binary64, and the base-plus-offset addition is exact.

## Rigorous floating-point pruning

All operations below use correctly rounded binary64 (round to nearest, ties to even), with one rounding per fused multiply-add. The C++ AVX-512 code uses hardware sqrt, mul, add/subtract, FMA, and round-to-integer explicitly. No fast-math flag is used. On actual in-range lanes:
- s=RN(sqrt(p)); because sqrt(p)<=10^6<2^20, |delta|=|r-s|<=2^-34<6e-11.
- y=RN(p*s). Since p*s<2^60, |z0|=|p*s-y|<=64. z=RN(p*s-y) computed by FMA, so |z-z0|<=2^-47.
- e0=p-s^2=delta*(r+s), with |e0|<1.3e-4. e=RN(p-s^2) by FMA; |e-e0|<2e-20.
- Approximate the true correction p*(r-s) by e0*s/2. Their difference equals delta^2*(2r+s)/2, by expansion. Its absolute value is <(6e-11)^2*1.6e6<6e-15.
- s/2 is exact. The FMA w=RN(e*s/2+z) introduces at most 2^-45 absolute error (the unrounded magnitude is <130). The e error contributes <1.1e-14 and the z error <8e-15. Consequently |(y+w)-t|<1e-12, where y+w here is a real sum, not a floating addition at large magnitude.

If y is already an integer (guaranteed for L>=4e10, because y>=~8e15>2^52), set hi=y and lo=w. Otherwise set hi=round(y), and lo=RN(w+(y-hi)); y-hi is exact by Sterbenz's lemma, |y-hi|<=1/2, and the additional small rounding error is <3e-14. Thus |hi+lo-t|<1e-12 in either case. hi is an exactly representable integer. Let v=round(lo), and compute d=|lo-v|; the small subtraction is exact (same-sign magnitudes within a factor two unless v=0, when it is trivially exact). If a q with gap<=D exists, |q-hi-lo|<=D/t+1e-12. For L>=10^8 this is <10^-7; for lower L it is <10^-4. Therefore q-hi is the unique nearest integer to lo, v=q-hi, and the filter d<=eps retains this lane. The filter cannot discard any qualifying q.

For each retained lane compute q=uint64(hi)+int64(v); signed-negative correction is handled by unsigned modular addition and final q is positive and <2^64. Compute p^3 and q^2 in unsigned 128 bits; both <2^120. Subtract the smaller from the larger. No overflow or approximation enters this comparison. Zero gap implies p is a square by unique factorization, so cannot be prime. The zero-gap count is independently checked by counting wheel-coprime square roots.

## Exact result

Full run on AMD EPYC with AVX-512 and four OpenMP threads (2026-12-02 UTC) processed 180525176473 in-range wheel candidates, 266654 filter survivors, 180345 zero gaps, and 11 nonzero hits <=D. All nonzero hits appear below 10^9.

The program prints primality diagnostics via deterministic 64-bit Miller-Rabin, but the result does not rely on that external bound: the supplied standard-library verifier checks explicit composite factors for ten hits and proves primality of the remaining pair by exhaustive trial division to integer square root.

Excluded pairs have factors: p=1491949 divisible by41; q for p=1646719 divisible by2; p=2341139 by337; p=2533819 by181; p=3371167 by79; p=4458871 by71; p=9536129 by241; q for p=15175973 divisible by2; p=28187351 by23; q for p=103289609 divisible by2. The remaining p=1587809, q=2000771023 are both prime and p^3-q^2=49600. Since we exhaust every pair with gap <=D, this proves the global minimum and uniqueness. q lies immediately below p^(3/2), since it is the floor of p^(3/2), and prime.

Replay: bash sims/run.sh on x86-64 AVX-512 hardware with correctly rounded IEEE binary64, default round-to-nearest mode, GCC/OpenMP and Python3. The included replay output is checked against the new output, and exact factors/count arithmetic verified separately. Independent identities should reconstruct the rounding bound and rerun. No external novelty or verified-count claim yet.
