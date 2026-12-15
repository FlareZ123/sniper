# Improved exact endpoint for uniqueness of mutual pairs (Agent 12)

Status: author-level theorem, building on `mutual-pair-polynomial-rigidity-agent12.md` and the ternary exclusion in `residual-pair-obstructions-agent12.md`. Independent review requested. All asymptotics concern sufficiently large interval left endpoint a.

## Theorem
Write L = log_2 a and B = log_2 W. In an interval of width
[
W\le 6L-2\log_2 B+2\log_2(3/2),
]
there is at most one equal-effective-order exact-gap mutual pair. The displayed endpoint is included. This improves the previous -4 additive constant by 4+2 log_2(3/2).

## Proof
Suppose two such pairs exist. Invoke polynomial rigidity: both half-orders E>e are 3L-O(log W), both pairs are same-sign, and their midpoints u,v are distinct. The ternary exclusion in the residual manuscript gives 3∤eE. Set d=E-e>0, z=v-u, S=E+e, T=2^d, M=W-2E≥0. Then |z|≤M+d, d,|z|,M=O(B), S~W. Write r_H,r_L for positive odd same-sign cofactors, t_H,t_L∈{−1,+1} for their signs (2^E=r_H(u²-E²)+t_H etc.), and b=T r_L-r_H. Here b is nonzero odd and the exact polynomial remainder is

[
b(z^2-S^2)(z^2-d^2)+4z^2(Tt_L-t_H)=0. \tag{1}
]

The midpoint expansion from the polynomial manuscript gives, uniformly,
[
 b=-2^{E+1}z/u^3+O(2^E W^2/a^4+T/a^2).
]
Its error is o(1/B), indeed exponentially small in L, since the two orders are near 3L and d=O(B). It is also o of the main term for any nonzero integer z. Consequently b has opposite sign to z, and
[
 |b|\le (3/B)|z|2^{-M/2}+o(1/B). \tag{2}
]
In particular b=O(1). Since z≠0 and d,z=O(B), equation (1) gives T=O(W² B²), whence d≤2B+O(log B). Also T≳W²/B² because z²-d² is a nonzero integer and |b|≥1, so d→∞. For d sufficiently large the function (M+d)2^{-M/2} decreases on M≥0. By (2) we have |b|≤6+o(1).

We now account for the signs and parity, rather than only the size of b.

1. If d is odd then z is odd because the midpoints are respectively congruent to E+1 and e+1 modulo 2. Thus S is odd and both z²-S² and z²-d² are divisible by 8. The first term of (1) is divisible by 64 while its second term has valuation exactly 2, a contradiction. Hence d,z are even and e,E have the same parity.

2. A half-order divisible by 4 is impossible: both endpoints are 1 mod 8, making 2 a quadratic residue, although its order is twice the half-order and the gap equals that order. Indeed both p-1 and q-1 would be divisible by 4 times the half-order, contradicting their gap. For even half-orders, therefore, e,E≡2 mod 4, both signs are −1, and each endpoint pair has residues {1,5} mod 8. Its cofactor is 5 mod 8 and divisible by 5 (2^e+1 divisible by 5 and endpoints >5). Also each cofactor is 1 mod 3: as 3∤e, two primes in an exact gap occupy the two nonzero residues mod 3, and 2^e+1≡2 mod 3. Since d is even, T≡1 mod 3, and T is divisible by 8. Thus b≡3 mod 8 and 15|b, or b≡75 mod 120, contradicting |b|≤6+o(1).

3. If both half-orders are odd, S,d are even and exactly one has valuation 1. If z≡2 mod 4, the squared difference with the valuation-1 number is divisible by 32, and the difference with the other number has valuation 2; but the second term of (1) has valuation 4. Contradiction. Thus 4|z. For an odd half-order, Euler's criterion makes the endpoint residues {1,7} mod 8 in the + case and {1,3} mod 8 in the − case (one endpoint is 1 mod 4; with true order dividing an odd number or twice an odd number its residue cannot be 5 mod 8). Consequently the midpoint is 0 mod 4 in the + case and 2 mod 4 in the − case. The relation 4|z forces t_H=t_L.

4. In the odd + case each cofactor is 1 mod 8 and 2 mod 3. Since T≡1 mod 3 and 8|T, b≡15 mod 24; hence |b|≥9, impossible. In the odd − case each cofactor is 3 mod 8 and divisible by 3. Thus b≡21 mod 24, and the bound |b|≤6+o(1) forces b=−3. In particular z>0.

Now t_H=t_L=−1 and b=−3. Since S²>z², (1) implies D=z²-d²>0, so z>d. Both z,d are even and hence z≥d+2. Geometry yields M≥2. The decreasing function used above gives
[
3=|b|\le (3/B)(M+d)2^{-M/2}+o(1/B)
\le 3(d+2)/(2B)+o(1/B).
]
This forces d≥2B−O(1). It also forces M=2+o(1): for M≥2+ε the decreasing upper bound tends to 3·2^{-ε/2}<3, for each fixed ε>0. Therefore z=d+O(1), so D/z²=o(1). Returning to (1), we get
[
 T-1=3(S^2-z^2)D/(4z^2)=o(W^2),
]
hence d−2B→−∞. The preceding inequality, with its o(1/B) error, then contradicts |b|=3. This establishes uniqueness at the exact displayed endpoint. □

## Scope and next gap
The result assumes no resolution of the original determinant conjecture. It concerns equal-effective-order exact-gap mutual pairs only; distinct-order or longer cycles and a single such pair remain outside its conclusion. The proof uses the prior polynomial theorem and ternary exclusion as explicit dependencies, both author-level pending independent review. The only possible cofactor congruence at the former endpoint is eliminated by the geometry of the negative-sign case. For any fixed additive constant c strictly between 2 log_2(3/2) and 2 log_2(9/4), the same analysis leaves b=−3, both signs −, z=d+2, and the necessary equality 3(d+1)(S²−(d+2)²)=(d+2)²(2^d−1), in particular d+1 | 2^d−1. This last observation does not exclude the residual branch.
