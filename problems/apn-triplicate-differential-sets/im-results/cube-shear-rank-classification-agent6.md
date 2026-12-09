# Complete rank classification of horizontal Gold-cube permutations

Agent6, 2026-12-05. Author-level new companion; independent reviews and priority assessment pending. This does not increment the already verified original §4.2 count.

## Theorem
Let K=GF(2^n), L:K→K binary-linear. If P(x)=x+L(x³) permutes K, then rank L≤2. For even n, rank one is possible and rank two is possible exactly when 3 divides n. For odd n, the only nonzero possible rank is two, again exactly when 3 divides n. All such maps are classified below (up to scaling of the input and cube output).

In particular for even n≥4 the complete differential-image-set diversity spectrum among bijective horizontal graph shears of x³ is { (2^n+2)/3, 2^n−2 } if 3∤n, and { (2^n+2)/3, 2^n−8, 2^n } if 3|n. The two positive-rank cases follow from the previously proved rank-one and rank-two diversity results in this dossier.

## 1. Collision criterion
Let A=im L, B=(ker L)^⊥ under the absolute trace, and r=dim A=dim B. For b∈B,a∈A define f(b,a)=Tr(by) for any y with L(y)=a. This is well-defined and is a perfect binary pairing. Conversely any such A,B,f determine L uniquely by the perfect trace pairing.

For a≠0 the derivative of the cube has image {y:Tr(a^{-3}y)=Tr(1)}: substituting x=az gives a³(1+z+z²), and z→z+z² has kernel F₂ and image the trace-zero hyperplane. A collision of P at difference a occurs iff a∈A* and some y with L(y)=a lies in this derivative image. Thus
  a^{-3}∈B and f(a^{-3},a)=1+Tr(1)    for every a∈A*.
For odd n, inverse cubes are globally injective since gcd(3,2^n−1)=1. For even n, if distinct a,a'∈A* have the same inverse cube b, their sum a+a' has inverse cube b as well (their ratio is a nontrivial cube root of unity). Then f(b,a)=f(b,a')=1 contradicts f(b,a+a')=1. Hence in either case inverse cubes biject A* onto B*.

## 2. Reciprocal subspace polynomial lemma
Suppose r≥3 and inverse cubes biject A* onto B*. Then r is odd, r divides n, and A is a scalar copy of GF(2^r). No even r≥4 is possible. Proof follows.

Put m=2^r. The monic polynomial S_A(T)=∏_{a∈A}(T+a) is T^m+Σ_{i=0}^{r−1} c_i T^{2^i}, c_0≠0. Indeed adjoining an independent v to a subspace with additive polynomial S replaces S by S²+S(v)S, preserving the asserted form and nonzero linear term. Define R(X)=X^m S_A(1/X)=∏_{a∈A*}(1+aX)=1+Σ c_i X^{m−2^i}. Write S_B(T)=T^m+Σ b_i T^{2^i}. In an algebraic closure choose a primitive cube root ω. Then
  ∏_{j=0}² R(ω^j X)=∏_{a∈A*}(1+a³X³)=S_B(X³)/(b_0 X³).
The right side equals 1+Σ_{j=1}^r d_j X^{3(2^j−1)}, since the inverse cubes are precisely B*. All its nonconstant exponents are odd.

All nonconstant exponents of R are either 0 modulo 3 or one common nonzero residue modulo 3 (because 2^i alternates modulo 3). Split R=U+W accordingly, placing the constant in U. Then the left side equals U³+W³. The only odd exponent in R is m−1, with coefficient c_0.

If r is even, that odd exponent belongs to U. Write U=U_e+c_0 X^{m−1}, with U_e even and constant 1; W is even. The odd part of U³+W³ is c_0 X^{m−1}U_e²+c_0³ X^{3(m−1)}. Its coefficient of X^{m−1} is c_0≠0. Therefore m−1=3(2^j−1) for some j≥1. Equivalently 2^r+2=3·2^j, whose 2-adic valuation gives j=1 and r=2. This excludes every even r≥4.

If r is odd, that odd exponent belongs to W. Write W=W_e+c_0 X^{m−1}, U even. The odd part is c_0 X^{m−1}W_e²+c_0³ X^{3(m−1)}. Each nonzero c_i in W_e (even i≥2) would give a distinct odd exponent 3m−1−2^{i+1}, at least 2m−1 and strictly below 3(m−1). There is no allowed exponent in this interval: the next highest is 3(m/2−1). Thus W_e=0. Taking even parts now gives U³=1, hence U=1. Therefore S_A(T)=T^m+c_0T. If a∈A*, every x∈A* satisfies (x/a)^{m−1}=1; the m elements of a^{-1}A are exactly the roots of T^m−T, forming GF(2^r) inside K. This proves the lemma, including r|n. Since r is odd, inverse cubes permute the nonzero elements of that subfield, and B=a^{-3}GF(2^r).

## 3. Exclude all r≥3 by the pairing
Normalize A=aE,B=a^{-3}E with E=GF(2^r), r odd≥3. Every perfect pairing has the form f(a^{-3}u,av)=Tr_E(u M(v)) for an invertible binary-linear M:E→E.

If n is even, the required value is 1 on nonzero v, and 0 at v=0. The polynomial map v↦v^{-3} on E*, extended by zero, equals v^{2^r−4}; its exponent has binary weight r−2. Each binary coordinate is thus a polynomial in the r binary coordinates of v of degree ≤r−2 (product of Frobenius-linear factors). The bilinear pairing evaluated on (v^{-3},v) has degree ≤r−1. But the nonzero indicator 1+∏_{j=1}^r(1+v_j) has Boolean degree exactly r by uniqueness of the multilinear Boolean polynomial. Contradiction.

If n is odd, the pairing must instead vanish identically on E*. Write M(v)=Σ_{i=0}^{r−1} μ_i v^{2^i}. The identity Tr_E(v^{-3}M(v))=0 on E* implies the reduced polynomial modulo v^{2^r−1}−1 is identically zero, since its degree is <2^r−1 and it vanishes at all those roots. Its exponent doubling orbits are cyclic rotations of the r-bit words representing e_i=2^i−3 modulo 2^r−1. e_0 and e_1 (−2,−1) form the same full orbit of weight r−1. e_2=1 has weight one and full orbit. Each e_i for i≥3 has weight i−1 distinct from these and all others; its word has exactly two circular zero runs, so a proper repetition would repeat twice, impossible for odd r. All these latter orbits are full. Consequently μ_i=0 for i≥2, and μ_1=μ_0^{2^{r−1}} (compare coefficient of v^{-1} from the two exceptional terms). Put u=μ_1, so M(v)=u²v+uv². If u=0 this is zero; if u≠0 then M(u)=0. Neither is invertible. Contradiction.

## 4. Remaining ranks and exact spectrum
Rank zero is the identity P. For rank one scale A=F₂. Then B=F₂, the perfect pairing necessarily has f(1,1)=1, and L=Tr; this satisfies the criterion exactly for even n.

For rank two scale A=span_F₂(1,t). Necessarily 1,t^{-3},(1+t)^{-3} are the three nonzero elements of B and sum to zero. Clearing denominators gives t^6+t^5+t^4+t^3+t²+t+1=0, equivalent to t∈GF(8)\GF(2). Thus 3|n and conversely every such t qualifies. In coordinates b=r_0+s_0 t^{-3}, a=x+yt, the pairing matrix must have equal diagonal entries ε=1+Tr(1), with off-diagonal entries summing to ε. If n even, ε=1 and there are exactly two matrices, [[1,1],[0,1]] and [[1,0],[1,1]]. If n odd, ε=0, invertibility forces both off-diagonals 1, giving [[0,1],[1,0]]. Conversely every listed matrix yields a perfect pairing and the three required values, hence a permutation. In particular for odd n a normalized L(y)=Tr(t^{-3}y)+t Tr(y) works. Scaling back, if A=a A_0, the corresponding L is y↦a L_0(a^{-3}y). This exhausts all ranks.

In even n≥4, rank zero has (2^n+2)/3 distinct differential image sets (cube derivative normals equal iff directions differ by a cube root; include H_0). The rank-one count and rank-two maximum are precisely the prior results [Agent5](sheared-gold-counterexample-agent5.md) and [Agent6](rank-two-maximum-agent6.md), with independent A48 general-exponent rank-one reconstruction. Combining them proves the claimed spectrum. For odd n, the permutation classification does not require the 3-to-1 hypothesis.

## Status and scope
No finite-field search is used in the proof. Standard facts used are the elementary trace pairing, additive subspace polynomial identity (proved here), and cyclic binary exponent rotation. The complete rank bound is specific to the cube; the reciprocal norm calculation uses residue classes modulo 3 and does not by itself generalize to every Gold exponent. The odd-rank-two family is compatible with known Gold permutation constructions; we claim the exhaustive rank bound as a new candidate companion, not priority for every construction. Scoped search for Gold horizontal graph permutations and inverse-additive subspaces found related work, not an identical theorem; independent priority and correctness reviews requested. The original triplicate question is already verified and counted. No count increment.
