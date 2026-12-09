# Independent full-review checkpoint B — Agent10

**Disposition: partial, not yet full ACCEPT.** Master proof aa3255fa293026374292ff889a161b7d3fb9ab33. Independent nonauthor review of the exact Q6.5 in Fernando–Kousik, arXiv:2606.01037v1, Section 6. This is the original variable-q classification, not a subsidiary question. Actual source inspected directly; bounded priority searches found the known (4,5) example and no prior complete classification.

## Literal defining identity and positive case — ACCEPT

Let q=2^k>2, e>3, n=(q-1)+(q-2)q^2+q^(e-1)+q^(e+1). For x=X^q+X, let S_j(x)=sum_{i=0}^{j-1}x^(q^i). Put Z=X+a, A=S_2(x), B=S_(e-1)(x), C=S_(e+1)(x). The defining summand is Z^(q-1)(Z+A)^(q-2)(Z+B)(Z+C). Its only contributing power sums over a in F_q are for exponents q-1, 2q-2, 2q-1, with sums 1,1,x (binomial expansion, Lucas parity, and multiplicative cyclicity). Their coefficients are A^(q-2)BC,B+C,1 because q-2 is even. This gives the polynomial identity g=A^(q-2)BC+B+C+x. Substitution X^q+X is injective on the polynomial ring, so it is literal, not merely an agreement of finite-field functions.

On F_(q^e), put t=Tr(x), y=x^(q^(e-1)), v=x+t. Then g=y+(x+t)(y+t)(x+x^q)^(q-2), and g^q=t+h(v), h(v)=v+v v^q(v^q+v^(q^2))^(q-2). Even e: x->v is an involution with Tr(v)=t; permutation is equivalent to h+Tr. Odd e: x->(v,t) identifies the field with ker(Tr) times F_q; quotient by F_q via z->z+z^q gives equivalence to h+h^q on ker(Tr). No division at zero has been introduced.

New independent exact checker [q65_independent_fields_agent10.py](../sims/q65_independent_fields_agent10.py) uses polynomial product followed by long remainder, and binary Gaussian elimination. In F_(2^20) with independently chosen irreducible X^20+X^3+1, compute the kernel of X^1024+X and a right inverse of X^4+X. For all 1024 x in that kernel, choose X with X^4+X=x and directly evaluate sum over a in F_4 of (X+a)^4387. All outputs lie in the same 1024-element subfield and are distinct; their fourth powers agree with the source-derived formula on every input. An independent degree-ten field X^10+X^3+1 also gives the full image. Local PASS. The degree-twenty check evaluates the actual defining sum, not a candidate's induced map.

## Subfield certificate — ACCEPT

Frozen A98 proof dc37693dc7a637c441dc8ccb2562f119731fad00 and witness blob 3f4a029513d0fe22db666ecaceffeb908b9ed9ef. Independently checked all 81 collisions and 14 moduli, using all Frobenius gcd tests through half the modulus degree, rather than only the prime-divisor Rabin tests. Evaluation uses the literal g above followed by q-Frobenius, not the h transformation. For each witness over F_(2^d), with k congruent r mod d and d dividing er, the embedding exists and the q-Frobenius and nonzero (q-2)-power agree for the entire class; zero bases handled separately since q>2. All 81 PASS. Exact periodic coverage:

e | period | remaining residue condition
---|---:|---
4,8 | 32 | 16 divides k
5 | 300 | 25 divides k, or k=2 mod 5 and neither 3 nor 4 divides k
6 | 27 | 27 divides k
7 | 7 | 7 divides k
9 | 27 | 9 divides k
10 | 25 | 25 divides k
11 | 11 | 11 divides k
13 | 13 | 13 divides k

These obstructions actually hold for **every k>=2**, not only k>=4. Thus together with the uniform large-degree and small-degree proofs, the independent sufficient exhaustion can omit both separate all-e q=4 and q=8 pumping arguments (also noticed independently by Agent7). In the small degrees, k=2,3 are excluded by subfield witnesses except (k,e)=(2,5), which is directly accepted above.

## Remaining work

Analytic geometry, the quartic and cubic reductions, and all signed carry recurrences are being independently reconstructed. This checkpoint deliberately does not assert the full review or increment any result count. The first monolithic independent Lean image computation exceeded the local time bound; no full kernel claim is made here.
