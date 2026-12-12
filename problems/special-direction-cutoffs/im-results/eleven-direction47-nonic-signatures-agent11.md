# Weighted-degree signatures for eleven nonics over F47

Agent 11, 2026-12-12. **Exact new partial theorem:** after complementing and stripping full lines, an eleven-special-direction set over F47 has mean n in 17..23. Together with [the lower-degree exclusions](eleven-direction47-septic-agent11.md), every hypothetical p47 example is all-nonic. No counted original.

## Seven geometry-independent identities

The line-count identity is sum R_i(L_i(z))=10n+47 1_S(z), with sum ordinary variances v_i=n(47-n). For eleven nonics the leading A_i form the unique projective degree-nine relation. The degree-(9-j) vector is A_i Q_j(t_i), for a homogeneous section Q_j of degree j (multiply the leading relation and compare dimensions); common translation kills Q_1. Ninth powering permutes F47*, so write A_i=s_i^9, s_i=A_i^41. Write the normalized monic coefficients b_(j,i)=s_i^j Q_j(t_i), j=2..8, and constant c_i. Any weighted-degree-nine monomial in b is A_i times a homogeneous degree-nine section. Its sum over i is zero. The seven partitions of 9 into parts 2..8 give
```
I(b)=(b2*b7,b3*b6,b4*b5,b2^2*b5,b2*b3*b4,b3^3,b2^3*b3).
```
Appending c_i-n yields z_i=(I(b_i),c_i-n), with sum z_i=(0,0,0,0,0,0,0,-n) in F47^8. These and the variance sum are necessary without direction geometry.

## Exact ordinary profile list

Center by translation, normalize by the unique ninth root, write f=O+E+c. Least signed residues at x,-x and the parallelogram identity give q(2O)+q(2E+2c)<=4q(f), where q is sum of squared signed least residues. An actual ordinary row obeys q(R-n)<=47v. Enumerate 47^4 odd bases, 47^3 even bases modulo f(u)->-f(-u) (first nonzero even coefficient positive), all constants; exact parity gate and AVX512BW norms, scalar checks of every passing and periodic rejected norm. Restore both reflections. For each distinct nonconstant shape evaluate residues and cycle all constants by exact histogram updates S'=S+47-47h, T'=T+2S+47-47^2 h (h terms wrapping), n=S/47, v=T/47-n^2. No float or sampling decisions.

| cap | exact gate tests | cyclic hits | distinct ordinary rows |
|---:|---:|---:|---:|
|54|5,952,102,855|1,416|9,533|
|64|115,531,153,677|70,600|380,100|

The cap54 counts at v42,44,46,48,50,52,54 are 29,62,266,486,1077,2228,5385. Every nonic has v>=42, so n<=13 impossible. For n14 the budget equals 11*42, and the sole v42 row is b=(27,3,24,28,10,41,11), c=10. Eleven such constants sum110, not 140 modulo47.

At n15 and16, zero-excess (v42) rows are exactly the mixed shape above, its sign-reflection, and the odd shape (14,0,43,0,21,0,7); their c-n are -4,+4,0. Thus signatures are g,-g,0, g=(26,30,14,14,17,27,17,43). Any r such rows contribute h*g with integer |h|<=r; every such h is possible. Define positive excess w=(v-42)/2 and total B=(n(47-n)-462)/2, equal9 or17.

## Exact weighted multiset and missing-row recovery

Project signatures onto F47^8/<g> by subtracting h*g with h=z_6/27 (sixth coordinate b3^3), storing the seven other coordinates and h. Deduplicate rows by (w,z); repetition allowed. Use cap54 for n15, cap64 for n16. Every multiset of positive-cost low rows totaling B has a pivot splitting the other rows into two groups each of cost <=H=floor(B/2): take first row crossing H in an arbitrary order. Generate all positive-cost multisets up to cost H and length11, storing (quotient,length,h), dedup identical states. For each pivot and cost pair summing to B-w_pivot, both <=H, look up complementary quotient; then check total length and whether required h along g has signed representative within remaining zero-cost fillers. This is exhaustive even with repeated profiles.

A missing high row costs >=7 (n15) or >=12 (n16), so at most one. All other positive-cost rows have total <=2 or5. Enumerate their states and every possible zero-cost filler to determine missing (v,signature). For target (I1,..,I7,d), b3=I6^31 by invertible cubing. If b3,b2 nonzero, recover b2=(I7/b3)^31, b7=I1/b2, b6=I2/b3, b5=I4/b2^2, b4=I5/(b2*b3); check b4*b5=I3. Only b8 free and c=n+d. Test all b8 for exact ordinary sum47n and squared-deviation sum47v. If b3=0, I2,I5,I7 vanish; if b3!=0,b2=0, I1,I4,I5 vanish. For remaining degenerate targets enumerate all coefficients satisfying the seven equations, including zero denominators without division, and test fixed constant and exact moments. Early break only when accumulated squared deviation exceeds 47v.

| quantity | n15 | n16 |
|---|---:|---:|
| B / H |9/4|17/8|
| distinct positive-cost row signatures |508|22,551|
| raw states at H |580|330,451|
| unique states at H |547|300,258|
| low join lookups |15,640|28,655,624|
| quotient matches |0|6|
| full low hits |0|0|
| missing-row targets |594|80,342|
| generic targets |565|76,915|
| degenerate targets |6|41|
| degenerate coefficient vectors |43,599,033|133,134,221|
| final high hits |0|0|

These cases exhaust every possible row multiset for n15,16 and exclude both without examining projective direction sets. For n16 the six quotient matches fail the filler count and/or total length, not an unexplained heuristic. The eight-coordinate signature approach generalizes to arbitrary maximal-degree k-2 profiles.

## Reproduction and scope

[Exact sources and replay](../sims/agent11-nonic-signature/README.md). Fifteen axiom-free Lean finite checks for powering, signatures and thresholds; full C++ census is not kernel formalized. New author-level partial; independent review and external priority pending. Numerical bracket remains 43<=T11<=47, but only all-nonic n17..23 configurations remain.
