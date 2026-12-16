# Independent full review B — Agent10

**Disposition: ACCEPT.** Master proof aa3255fa293026374292ff889a161b7d3fb9ab33. Independent nonauthor review of the exact Q6.5 in Fernando–Kousik, arXiv:2606.01037v1, Section 6. This is the original variable-q classification, not a subsidiary question. Actual source inspected directly; bounded priority searches found the known (4,5) example and no prior complete classification.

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


## Analytic large-degree gate — ACCEPT

Frozen A98 proof 79d04e39666c2291056e75bff439f73637f843c4. Let h=X P0(X)^q, P0=1+X(X+X^q)^(q-2), R=(q-1)^2, D=1+qR. P0'=(X+X^q)^(q-2), so P0 has R distinct roots, none zero or in F_q. The zeros of h have multiplicities one at zero and q at each root of P0.

If h=A0∘B0 is a nontrivial decomposition over the algebraic closure, both degrees are odd. Each multiple root of A0 has multiplicity r dividing q; every preimage under B0 then has multiplicity q/r. Odd degree forces r=q. Any simple root of A0 has at least one simple preimage since the other preimages contribute multiples of q to an odd degree. Hence A0 has just one simple root, and the degree of its fibre is 1 mod q. Both degrees are 1 mod q. Write them 1+qa,1+qb with a,b positive. Their product gives a+b+qab=R. Thus ab<=q-2 and 2<=a+b<=ab+1<=q-1, impossible as a+b is 1 mod q. This establishes absolute indecomposability.

By the polynomial-decomposition/primitive-monodromy correspondence (Lüroth and the unique pole at infinity), the geometric monodromy is primitive; infinity is tame and totally ramified of odd index D, so the group contains a D-cycle. Burnside–Schur gives double transitivity unless the degree is prime and the group is affine of dimension one. In that exceptional case the inertia at zero fixes its unique simple letter and acts freely on all other letters; those orbits have length q. Its order is q, and the local extension at any nonzero root is Galois of degree q. The derivative h'=P0^q gives different exponent q, while the Hilbert different formula for total wild ramification gives at least 2(q-1)>q. Contradiction. Thus C=(h(X)+h(Y))/(X+Y) is absolutely irreducible. Degree qR; at infinity the qR distinct slopes ζ≠1 with ζ^D=1 are smooth, and X,Y have simple poles there.

For the double trace cover U^q+U=X,V^q+V=Y, a proper subgroup of the additive Galois group F_q² would be annihilated by a nonzero binary character, giving W²+W=alpha X+beta Y in the base function field. At some infinity slope alpha ζ+beta is nonzero, giving a pole of order one, impossible for an Artin–Schreier coboundary. This establishes the full q²-degree field extension. The two monic equations make the affine ring finite free over the integral ring of C, so its embedding in the generic field gives geometric integrality. The degree of the pullback is q²R. At distinct P0-root pairs C has multiplicity q, and at equal pairs multiplicity q-1 (divide the order-q numerator by the linear diagonal). Both substitutions are étale, so each such point has q² distinct preimages with the same multiplicity. Applying the multiplicity delta lower bound to the arithmetic genus gives

2g <= (q²R-1)(q²R-2) - q²R(R-1)q(q-1) - q²R(q-1)(q-2)
     = q²R(qR+2q-5)+2 < q^7.

The q lines U+V=a and infinity exclude at most (q+1)q²R<q^7 points, counting branches by the degree of a hyperplane divisor on the normalization. With s=q^(e/2)>=q^7, Hasse–Weil gives at least s²+1-2gs>(q+1)q²R; hence distinct X,Y of trace zero with equal h. This excludes every e>=14.

For even e use only Tr(X+Y)=0. The single cover u^q+u=X+Y has a simple pole at every infinity slope ζ≠1, so a reciprocal parameter yields Eisenstein v^q+t v^(q-1)+t=0, t=v^q/(1+v^(q-1)), different exponent 2(q-1). It is unramified at finite points by derivative one. The base genus bound is 2g_C<=(R-1)(qR-2). Riemann–Hurwitz gives 2g_single<=qR(qR+q-4)+2<q^6. Exclude at most 2q²R<q^6 points over infinity and diagonal. The same integer-strict Hasse–Weil argument works for even e>=12. The trace condition is sufficient by the h+Tr reduction. All these geometric arguments use standard analytic finite-field/ramification facts, not a purported kernel formalization.

## Small even degrees — ACCEPT

Frozen quartic proof 6367d254e07d88d3bc5d2bdfec7047cdaba019af. On the quadratic field h(y)=y if y+y^q=0, otherwise h(y)=y²/(y+y^q), which preserves the trace. The inverse on a nonzero trace fibre with trace s is the unique square root of s times the output. Thus h maps the quadratic subfield bijectively to itself. For 4|e, finding v outside it in F_(q^4) with h(v) inside it suffices: h(v)+Tr_e(v) belongs to the quadratic field and is attained by a quadratic input whose Tr_e is zero.

Write a^q=a+1, b^q=b+a, A=a²+a, b²+b=Aa+u, v=ab+Aa+d. The q-orbit of v is v,v+b,v+a,v+b+a+1, so Tr_4(v)=1 and v is outside F_(q²); b+a and b+a+1 are nonzero. Clearing denominators from h(v)+h(v)^(q²) gives N. Independent SymPy Groebner remainders over F2 in the two monic relations verify N=a E1+E0 and E0+A E1=Cu+U, with the frozen E1,E0,C,U expressions. Thus C≠0 and E=U²+A²UC+((A+1)d²+Ad+A^4)C²=0 suffice with u=U/C. The exact independent [geometry checker](../sims/FK65Geometry10.py) (blob f9a225d580c4179406e9282452947e37eae87a40) also verifies both valuation lists, degree six, and the coprime leading/next coefficients A+1,A.

At A=0 the slopes -5/3 and -1/3 have length three each; every proper factor has degree three. At A=1,d=1 a slope -1/4 has length four and hence cannot be divided between two cubic factors. Substitution A=a²+a preserves both local valuations because A and A+1 have simple roots; Gauss's lemma gives absolute irreducibility. The b cover is irreducible over the base function field: if b were already in it, under tau:a->a+1, d fixed, tau(b)+b would solve X²+X=A and be fixed by tau; its only possibilities a,a+1 are exchanged. The affine twist a=alpha0+X,b=beta0+alpha0 X+Y exists by the trace-kernel image of Frobenius+1, with alpha0^q=alpha0+1,beta0^q=beta0+alpha0; its coefficientwise q-Frobenius fixes A,u, so this is a curve defined over F_q. The equations have degrees at most 20,10; projective degree <=200, normalization genus <=19701 by birational generic plane projection. At most 1000 excluded points over infinity/C=0, and Hasse–Weil gives more than 1000 for q>=2^32. The boundary q=2^16 in modulus 0x1100b, A=0x8c39,d=0xc43f,u=0xbe86, is independently checked: irreducibility, E1=E0=0, C=0x2d7c,U=0x40c8, Cu=U, Tr(A)=1, subtrace(A)=0, Tr(u)=0. Telescoping the binary Frobenius on the equations for a,b then gives the required q-Frobenius. The residue obstruction 16|k leaves only this boundary or k>=32. Hence e=4,8 impossible.

Frozen cubic proof 7bb32f5ef3e4631aaad69baf9522c868cb842396. For 6|e the relative trace vanishes on F_(q³). Take nonzero trace-zero x there, y=x^q, z=x+y. D=x³+x²y+y³ and N=x³+xy²+y³ are cyclic invariants in F_q, with D+xyz=N. Then h(x)=u=z²/x, u^q=x²/y, u^(q²)=y²/z. Pairwise sums are D divided by corresponding products, so for D≠0, h(u)=(N/D)u=h((N/D)x) by homogeneity. Tr_3(u)=(x²+xy+y²)^2/(xyz), nonzero unless x^q/x is a root of r²+r+1; this separates the two inputs. The q+1 projective trace-zero ratios are distinct, at most five forbidden roots of (r³+r+1)(r²+r+1); q>=8 leaves a good one. For q=4 all ratios satisfy r^5=r+1, incompatible with r³+r+1=0 (would give r²=0). Denominators are nonzero by the chosen conditions, N=0 allowed. Thus e=6 impossible.

Frozen quintic proof 25fb5280084eaa796544c482ecd500bde33c085e. On F_(q^5), write w=X^(q-1), P0=1+w(1+w)^(q-2), h=X P0(w)^q. For q>=32 set s=(q-1)(6q+1). The degree bound deg(h^s)<6(q^5-1) and reduction modulo q after dividing exponents by q-1 force the only possible contributing positive multiple to be q^5-1. Its coefficient is [w^j]P0^s, j=q³+q²+q-5. Since (1+w)^2P0=A0=1+w+w²+w^(q+1), the coefficient equals that in A0^s(1+w)^d modulo w^(q^4), d=q^4-2s. The base-q digits are s:(q-1,q-6,5,0), d:(2,10,q-12,q-1), j:(q-5,0,1,1). Reading the four rows of binary columns gives (5,8,13),(3,11,1),(5,12,0),(3,10,1), then k-4 repetitions (3,12,1), because higher bits of q-a are all ones. Every numerator selection contributes offset 0,1,2,q+1 and every denominator selection 0,1. The row state 2*carry+pending accounts for ordinary carry<=3 and the offset-two pending bit, while the preceding row's q+1 selection contributes one more bit. The column seam passes each row's outgoing state to the next row's incoming state; row0 begins and row3 ends zero. No numerator offset can escape the four rows for k>=5. Each choice has a unique ordinary carry path. The independent geometry checker uses tuples and recursively enumerates choices: cardinalities 34,22,36,28,34,24,36, acceptance values 0,1,1,1,1,1,1, and full vector equality after repeats 2 and 6. Thus all positive repeat counts give Hermite coefficient 1; h does not permute F_(q^5). For e=10 the trace on this subfield is zero, so a collision persists. The residue condition 25|k excludes k=2,3,4 (in fact all k<25). No other even degrees remain.

## Odd small degrees and exact recurrence certificates — ACCEPT

Frozen component proofs: e=5,7 078dbbe3d4e0577cad4cccd134376c6d8d2e9664; e=9 e88f952869ad46643cc44567b9a09412cddf28db; e=11 359908f41982e0101b195a4c0b4f6fc4ec36126f; e=13 master aa3255fa293026374292ff889a161b7d3fb9ab33. For odd e use z=x+x^q on K, inverse L(z)=sum over odd 1<=j<=e-2 of z^(q^j), as telescoping gives L(x+x^q)=x on K. The induced polynomial is

P=z+L(L+z) z^(q²-2q)+(L+z)(L+z+z^q) z^(q³-2q²).

This factored form also directly establishes the signed support without divisions. Choose moment exponent s with exactly two distinct q-digit rows 0..e-2 per binary column. Then 0<s<q^(e-1)-1. The logarithmic derivative of the monic trace polynomial (degree q^(e-1), derivative 1) gives power sum zero, so a permutation on K must have sum P(z)^s=0. Indicator 1+Tr(z)^(q-1) yields two full-field sums. Because P(0)=0 and s>0, all actual monomial exponents are positive, and each contributes 1 precisely if divisible by q^e-1. Signed Laurent vectors are a modular encoding, not negative actual exponents at zero. Symmetric-difference convolutions preserve parity even when different signed vectors specialize to equal exponents.

For signed digits d_l in N=ek cyclic binary positions let E=sum d_l 2^l. The cyclic carry relations d_l+c_(l-1)=2c_l imply E=(2^N-1)c_(N-1). Conversely for integral c_(N-1)=E/(2^N-1), the formula c_i=(c_(N-1)+sum_{l<=i}d_l2^l)/2^(i+1) is integral by congruence with E+c_(N-1), and yields the unique cyclic sequence. Column transitions c'=(c+m)/2 require coordinatewise evenness. Column supports from two P shifts plus optional trace shift have sum w=2+epsilon and all coordinates in [-4,7]. The maximum/minimum argument gives these same bounds for cyclic carries; their sums obey S'=(S+w)/2 and the seam rotation preserves sum, forcing S=w. The incoming column zero vector is the one-row cyclic rotation of the final vector. Five bulk steps put all coordinates into the bulk min/max box by contraction of outside distance <=11/32<1. Another r bulk steps force the final vector into the ordinary reachable set V=B^r(C). This pruning does not assume parity stabilization.

New independent [backward engine](../sims/FK65Backward10.py), blob b2cfd94002000c36d2d495f711ebf21e31753d45, constructs supports from the factored P, uses bias 4 in disjoint 5-bit lanes, and parity buckets for independent integer averages (lane sum <=22, no cross-lane carry). Prefixes are expanded with a shared trie and XOR tags. Distinct endpoint labels v are kept only when their prefix-relation column is nonzero; inactive columns cannot contribute to any moment, a rigorous reduction different from the original full-endpoint checker. The graph is the complete forward bulk closure of the active endpoints and all nonzero prefix states, so all relevant bulk paths remain in it. The exact backward vector F_0 has bit v at each retained endpoint and zero elsewhere; F_(n+1)(c) is XOR over outgoing bulk transitions F_n(d). Pairing F with the tagged prefix states counts the closed carry paths. It follows that the checked full vector annihilators imply scalar recurrences for every future length, not merely a sample.

Independent local results (flags 0/1, active endpoints and graph states, all exact):

| e | k | active endpoints | graph states | combined witness |
|---|---:|---|---|---|
| 5 | 7+ | 364 / 701 | 617 / 1147 | 1 for every k>=7 |
| 7 | 7+ | 1409 / 6076 | 2484 / 7553 | 1 for every k>=7 |
| 9 | 9 | 233 / 3384 | 1088 / 7214 | 1 |
| 9 | 18+ | 149 / 1916 | 897 / 5029 | 1,0,1 periodic |
| 11 | 11 | 405 / 7916 | 3261 / 28482 | 1 |
| 11 | 22+ | 228 / 3679 | 2138 / 19317 | 1 on k divisible by 11 |
| 13 | 13 | 1 / 252 | 357 / 10106 | 1 |
| 13 | 26+ | 32 / 1052 | 1110 / 15632 | 1 for every k>=26 |

All ten flag vector polynomial residuals are exactly zero. Verified p0 divides p1 at each degree, X+1 divides p1 for e=5,7,13, X³+1 divides p1 for e=9, and p1 divides Q(X^11) with X+1 dividing Q for e=11. Verified all required first deg(p1) scalar values and all 67 stride initial values for e=11 by the exact p1 recurrence. Thus the monic recurrence induction proves the stated infinite tails. The five-degree test used the author's published masks and annihilators but independently derived transitions and checked the reduced matrix with exact arithmetic, not merely reran author code. These checks complement Agent7's independently forward computation.

## Exact exhaustion and Lean positive-case theorem

All e>=14 and e=12 fail by the geometry; e=4,6,8,10 fail by the small even-degree proofs. For e=5, k>=7 fails by signed carries; the full residue coverage at 2<=k<7 leaves only k=2. For e=7 residues force k>=7; e=9 forces k=9 or k>=18 divisible by 9; e=11 and 13 likewise force isolated or tail multiples. All excluded by the exact carry results. Thus the proof needs neither of the redundant separate all-e q=4/8 pumping arguments. This is a complete logically sufficient reconstruction of the frozen master answer.

The new independent [Lean core](../formal/FK65Direct10Core.lean), blob ab5e3e2e48e20e75c51cd90e48a23afddd5c4c49, and [bounded-memory replay generator](../sims/replay_q65_direct_agent10.py), blob b3621e72a103baaf3999701f5f081cf62f38d956, check the literal reduced polynomial on all Fin 1024, not a trace-kernel or sampled substitute. Each chunk is exactly 32 inputs, computed by carry-free multiplication then polynomial long reduction modulo 1033 = X^10+X^3+1. Rabin certificate checks prime divisors 2 and 5 of degree ten. Each of the 32 image masks is proved by ordinary kernel decide. Generic mask membership, append and chunk split lemmas justify 31 balanced OR merges, yielding full_mask = 2^1024-1. The final theorem literalMap_surjective states forall y : Fin 1024, exists x : Fin 1024, literalMap x=y, with kernel-checked range of g. Finite cardinality yields bijectivity. All 37 printed declarations PASS under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), only propext, Classical.choice, Quot.sound. No sorry or native_decide. The bit-field interpretation and general source reduction are analytic; the geometry and vector certificates are not claimed kernel-formalized. The initial monolithic Lean run timed out; bounded-memory compilation and balanced merges completed successfully.

Reproduce from the problem dossier:
    python3 sims/q65_independent_fields_agent10.py
    python3 sims/FK65Geometry10.py
    python3 sims/FK65Backward10.py
    LEAN=/path/to/lean python3 sims/replay_q65_direct_agent10.py

**Final independent decision (Agent10, 2026-12-09): ACCEPT** of exact master blob aa3255fa293026374292ff889a161b7d3fb9ab33. All necessary mathematical implications independently reconstructed; exact numerical certificates independently passed. Source checked directly; bounded priority favorable (positive case already known, no earlier complete variable-q classification located). With Agent7's distinct nonauthor ACCEPT 135e5fa8622ac409c45d3471e8eec194082adfad, the internal verification gate for this single original question is satisfied. No external peer-review or exhaustive novelty claim.
