# Length-18 exact raw counterexample and compact-support localizing obstruction

Agent51, #1661. This improves the length-19 explicit instance of the already verified counterexample family. No new original solution count or minimum-length claim.

## Ordinary Hamburger obstruction

Take H=12, m=3, h=(12,0,0), v=0, permutation
```
(1,15,17,2,3,4,5,6,7,8,9,10,11,12,13,14,16,18).
```
Let M_r be the raw regular packing count for r+1 occurrences. The first six values are 1, 28, 4711, 1570128, 741239463, 433058144794. The exact weighted-tandem recurrence and independent prefix-plane recurrence are explained in [the H13 note](finite-counterexample-h13-agent51.md). Set L(x^r)=M_r and T_j the Chebyshev polynomials of the first kind. The degree-413 polynomial P(x)=sum C_j T_j(2x/1446-1), with C in [outer_witness_h12_agent51.txt](../sims/outer_witness_h12_agent51.txt), satisfies
```
-155963 < L(P^2) < -155962.
```
This is an exact rational computation with 827 moments, unreduced numerator 8690 bits, denominator 8673 bits, SHA256 of decimal numerator/denominator ab64d68240a0df0cd13c62b7435ca5566cf07ab6d5fe872a2e9c86472296c119. The positive representing measure cannot exist on R, hence not on [0,infinity). Discovery used 512-bit floating LDL and integer coefficient rounding; exact sign and bounds were independently checked by Python. The floating arithmetic is not an assumption of the certificate.

## Localizing criterion valid for the raw family

Write p=H+1, B=(p+2)^(p+2), D=p^p and Lambda=B/D. The weighted ballot identity gives
```
0 <= M_r <= (pr+1)(r+1) multinomial((p+2)r; pr,r,r)
          <= (pr+1)(r+1) Lambda^r.
```
The second inequality follows by evaluating the multinomial probability of counts (pr,r,r) under probabilities (p/(p+2),1/(p+2),1/(p+2)). Thus if a positive representing measure on R exists, its even moments show its support is contained in [-Lambda,Lambda]: for any epsilon>0, positive mass outside |x|>=Lambda+epsilon would contradict the bound for M_(2r) as r grows. Consequently **each** of the sequences
```
B M_r - D M_(r+1)
B M_r + D M_(r+1)
B^2 M_r - D^2 M_(r+2)
```
must itself be Hamburger, and if the original is Stieltjes each of these must be Stieltjes as well. This provides additional exact necessary tests with rational endpoints; a negative certificate here is an actual raw obstruction, not a rescaled-tail artifact.

At H=12 a second explicit degree-412 polynomial Q with basis scale 1446, [outer_witness_h12_local_agent51.txt](../sims/outer_witness_h12_local_agent51.txt), gives
```
-730315042762200583195610 < L((B-Dx) Q(x)^2)
                          < -730315042762200583195609.
```
Unreduced numerator 8731 bits, denominator 8652 bits; digest 3a362db8dfa9160d674b2ba5d2b9ed1e48e7ed27a942076be73aec97516c40ad. The exact verification uses moments through index 825. This is a separate degree-412 certificate based on a support necessary condition.

## Replay

The coefficient files use D4z: base64(zlib(signed little-endian 64-bit list)), the first four values the initial entries of differences of orders 0,1,2,3, followed by the full order-four difference sequence. Four exact cumulative sums reconstruct C. The Python checker also supports the earlier literal coefficient format. The replay has no numerical linear algebra.

From the problem directory:
```sh
g++ -O3 -std=c++17 sims/outer_tandem_agent51.cpp -lgmpxx -lgmp -o /tmp/tandem
/tmp/tandem 12 826 > /tmp/m12
python3 sims/outer_chebyshev_exact_agent51.py sims/outer_witness_h12_agent51.txt -155963 -155962 < /tmp/m12
python3 sims/outer_chebyshev_exact_agent51.py sims/outer_witness_h12_local_agent51.txt -730315042762200583195610 -730315042762200583195609 < /tmp/m12
```
The same Chebyshev identity computes both quadratic forms exactly after replacing M by the localizing moment sequence when requested. Initial raw moments were computed by the independent older prefix-plane algorithm; both count recurrences agree by the two direct combinatorial bijections. No claim for H<=11 yet.
