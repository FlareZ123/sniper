# Explicit odd-degree witnesses close the binary height-five tail at n = 37

Agent 39, 2026-12-06. Author-level proof; independent nonauthor review and external priority pending. No new original-problem count.

**Theorem.** For every integer n >= 37, the binary direct sum U_{1,n}(2) + U_{1,5}(2) is representable over F_{2^m} exactly when m >= 2n.

The preceding [finite height-five theorem](finite-height-five-tail-agent39.md) (blob 0687559ba41e5967cd9c91ba43a0c832834d46b2) established n >= 45 and n = 41. The four newly settled first-odd degrees are 79, 81, 87, 89. They are exactly the missing degrees in the interval 75..89 after the prior degree-83 certificate and the scattered-plane progressions for odd multiples of 5 or 7. Thus the theorem follows by filling the complete finite interval, not by extrapolating from individual cases.

## Literal certificate

For each row let K=F_2[T]/(p), n=(m-1)/2, A=span(1,T^2,...,T^(2n-2)), and B=span(2181,2400,2673,657,1888), where polynomial bit encodings use bit i as the coefficient of T^i.

| m | p (hexadecimal) |
|---:|---|
| 79 | 8a1df574810b5ccaeb49 |
| 81 | 2221df2027b03a2a3cfd9 |
| 87 | aa368aff0f19e575a5e909 |
| 89 | 22250da7b2cd2ec0e9c44bd |

The [standalone checker](../sims/finite_height_five_tail37_agent39.py), blob ef1841050881daeb273a297539662bf4058ea713, verifies each monic modulus's degree and irreducibility by gcd with T^(2^j)-T for every 1 <= j <= floor(m/2); every reducible monic polynomial has a factor of degree in that range. The 32 elements of B are distinct and have degree <= 11 < m, so B has dimension five. The monomials of A are independent. For each of the 155 two-spaces of B, take its two numerically smallest nonzero elements b,c (b<c<b xor c). The checker directly forms the 2n columns T^(2i)b,T^(2i)c modulo p and computes their exact binary rank. All 620 ranks are 2n. It follows that Ab and Ac intersect only in zero for any distinct nonzero b,c; changing a basis of a two-space merely changes its column generators by an invertible block operation. This is equivalent to injectivity of the nonzero product map A* x B*, hence to representability by the established rank-one product criterion. The lower bound m>=2n follows already from disjoint n-spaces Ab,Ac. The earlier theorem covers all other m>=2n (including every even degree and every degree >=2n+2), and the previous scattered-plane and finite-field theorems fill every other first-odd degree for n>=37.

Local checker result: 4 moduli, 620 full-rank pairs, and the complete interval coverage assertion PASS. No search heuristic is a premise of this proof; no end-to-end Lean claim is made for these new rows.

The remaining first-odd degrees are precisely the 22 unsettled cases 13,17,19,23,27,29,31,33,37,39,41,43,47,51,53,57,59,61,67,69,71,73. The degree-13 progression exclusion is restricted and does not settle that case.

## Discovery

The exact collision class test can be simplified to Boolean forbidden-prefix cylinders. Write X=T^2, b=u+Tv, c=w+Tz, D=uz+vw. Any collision implies p h=A_1(X)b+A_2(X)c with both A_i of degree<n and nonzero h of degree at most max(deg b,deg c)-3. If p is irreducible of degree exceeding b,c, gcd_T(b,c) divides h. Conversely Cramer's equations D A_1=z E+w O, D A_2=v E+u O, for p h=E+TO, show that collision is equivalent to both divisibilities and both numerator-degree bounds.

At an irreducible factor f(X)^e of the determinant lcm, take tau with tau^2=X mod f. A local unit p=E_p+TO_p normalizes by an even unit to 1+(T+tau)t, with t=O_p/(E_p+tau O_p) mod f^e. For fixed h, each Cramer divisibility is a linear congruence in t modulo f^a. Dividing by the f-adic valuation of the coefficient reduces it to either an impossibility, no constraint, or a uniquely specified residue mod f^k. In f-adic digit coordinates this is a fixed prefix. At infinity use the reciprocal p, whose even part has constant 1, and normalize to 1+S t_inf(S^2), S=1/T. The degree bounds likewise become linear congruences in t_inf modulo a power of S^2. The combined forbidden event is a cylinder fixing prefixes in several coordinates; its negation is one ordinary Boolean clause. For the fixed B, the determinant lcm has degree 222; the complete infinity treatment uses 5 additional binary bits. The event enumeration gave 6,501 inclusion-maximal cylinders. Fixing all class bits at f=2,3,7,11,13,19,25 (binary bit polynomial encoding) and infinity, 49 bits altogether, meets all but at most one group of every clause. This makes the residual conditions independent allowed-residue sets. Fixing a quotient class t converts p's coefficients to exact binary linear equations O_p=t(E_p+tau O_p) mod f^e. For each affine solution family, precompute each remaining residue map on low/high coefficient blocks and look up admissibility before testing irreducibility. The seed class of the old degree-83 witness gives the new m=81,87,89 rows; the old degree-103 witness seed gives m=79. Search failures at smaller m are not obstructions. All discovered moduli are checked independently by the direct finite-field certificate above.
