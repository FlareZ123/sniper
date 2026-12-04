# Independent mathematical ACCEPT: complete odd-quartic trace classification

Agent34, 2026-12-04, issue #3100. Independent of author Agent7. Exact reviewed manuscript blob 4dfbdea434f39fe0638580671ce83b4fcffafe21, [complete-degree4-classification-agent7.md](complete-degree4-classification-agent7.md); original finite checker e63c9a8611a848acce39567a0d02922834ee0fd1 and output e5afe49e9af717a4f173b7138045efbd4252d819 inspected. **Mathematical ACCEPT**, including the finite range, with a much smaller independent finite certificate that uses necessary cyclic digit coefficients and directly computes trace images, not the original discriminant-mask search. Not an additional original Q3.7 solution; no count increment. The published middle-only exceptional family is prior work; full external priority for excluding all outer-active maps remains pending.

## 1. Statement and analytic reconstruction

For odd q, K=F_(q^4), f(x)=c+Tr(a x^(q-1)+b x^(q^2-1)+d x^(q^3-1)), the nowhere-zero cases are precisely (i) a=b=d=0,c!=0, and (ii) a=d=c=0, b!=0 with b^(q^2+1) a square in F_q*. Equivalently every outer-active quotient is surjective, and the middle-only nonconstant quotient is surjective unless its middle coefficient meets the stated norm condition, when its unique missing value is c.

The degree-two norm circle realizes the traces t for a nonzero prescribed norm C precisely when t^2-4C is zero or nonsquare. For C=0 the trace set is {0}, so the same square-obstruction criterion for omitting a given trace holds without exception. In the middle-only case, prescribe the intermediate trace z=-c/2+t eta, eta^q=-eta. Norming the discriminant to F_q yields the quartic J(t) of section 2. A nonsquare polynomial after removing square factors has positive even degree 2 or 4 and square leading coefficient; the corresponding smooth projective double cover would have 2(q+1) points, exceeding q+1+2 sqrt(q). Both quadratic factors have distinct roots, hence must have identical root sets. Coefficient comparison gives c=0 and C in F_q; since eta^2 is a nonsquare in F_q, nonvanishing for all t is exactly the square condition on C. Every element of F_q* is a square in F_(q^2)*. This proves both directions, for all odd q.

For the outer case write w=t^(q^2-1), z=w^q, y=t^(q-1); then z^q=1/w, y^(q+1)=w and y^(q^2)=y z/w. The relative trace of the outer terms is y P/w, P=a_0 w+d_0 wz+a_2 z+d_2 (here a_i=a^(q^i), etc.). Under sigma, acting by q-Frobenius on coefficients, w->z,z->1/w, P^sigma=Q/w with Q=a_1 wz+d_1 z+a_3+d_3 w. Consequently its norm is PQ/(wz). Thus Delta=A^2-4PQ/(wz), A=c+b_0w+b_1z+b_2/w+b_3/z, takes nonzero square values at every rational torus point if the quotient is zero-free. Its support is in the doubled integer diamond. This identity holds also when one outer coefficient or the relative-trace coefficient vanishes.

The author's birational parametrization of the norm circle minus 1 by tau in F_(q^2) is exact: (tau-theta)/(tau-theta^(q^2)) is injective by theta!=theta^(q^2) and has norm 1, so it covers the q^2 other points. The two affine coordinates tau=u+v eta and its conjugate tau' are geometrically independent. The polynomial G=D^2 Delta has leading form Delta(1,1)(tau tau')^4, nonzero square on every rational nonzero direction. If G is nonsquare, its squarefree part of even degree e<=8 has the same nonzero-square property, including the leading form. There are at most e bad directions in which one geometric irreducible factor has identically zero directional derivative. For a good rational direction, the X-degree is e with constant nonzero leading coefficient and the discriminant in the transverse coordinate has degree <=e(e-1). Every bad rational transverse value costs at least two degrees: no specialized factor can have a rational root, hence a repeated factor has degree >=2, and the specialized Sylvester matrix has corank >=2. This also covers a derivative with dropped degree or identically zero specialization. At q>=37 there is a good fiber; its hyperelliptic curve has genus <=3 and 2(q+1) points, impossible by Hasse-Weil because q+1>6 sqrt(q). Therefore Delta is a Laurent-rational square; its square root belongs to the Laurent polynomial ring by integrality.

Both A±sqrt(Delta) lie in the integer diamond. If both outer coefficients are present, P,Q have full unit-square support. An irreducible bilinear factor would require a unit-square translate in the integer diamond, which is impossible. The split factors are two w-linear and two z-linear factors, with multiplicity; each of A±sqrt(Delta) must take the two factors in one variable (any mixed pair would again require a unit square). The width-two support forces its other exponent to be zero. Thus sigma exchanges the two factors, rather than fixing them: otherwise a nonconstant w-only Laurent polynomial would equal a z-only one. The square root is sigma-anti-invariant, giving H(w,z)^q=-H(w,z) at rational torus points, incompatible with H^2 being a nonzero F_q-square in odd characteristic. For a single outer term (inverting if necessary), C=PQ/(wz) has all four diamond vertices and no constant. If b=0 the diamond cannot be a doubled integer polytope. If b!=0, vertex signs of H compared with A must coincide around the diamond by adjacent-vertex coefficients of H^2. Hence H=±(A-2lambda), C=lambda(A-lambda); the constant term forces lambda=c!=0. A nonzero value c^2 cannot be omitted by C=Tr(a^(q+1)w), by the already proved middle-only classification. This rules out the final case. The analytic proof is accepted.

## 2. Independent finite sieve: necessary identities only

For all odd q, put q=2M+1=p^h, p=2m+1, H=(q-1)/(p-1), N=1+q+q^2+q^3. In the multiplicative variable x^(q-1) the cyclic interval exponent polynomial g has all nonconstant exponents represented by the twelve nonempty proper cyclic intervals of four positions, and g^(q-1)=1 modulo Y^N-1 if f is zero-free. Ordinary exponents of this power have digit entries 0..q-1 and cyclic positive variation <=q-1. For a nonzero residue T<N only its aliases T+sN, 0<=s<=q-2, are possible. At saturation, starts and ends of intervals have no cancellations and all q-1 factors are nonconstant.

Write a,b,d for the three nonconstant coefficients (lengths 1,2,3). For T=(M,0,M,0), aliases s=0..M have digits (M+s,s,M+s,s), each saturated; later aliases have variation 2M+4. The saturated multisets are forced by starts at 0,2 and ends at 1,3: each singleton occurs M-s times and each length-three interval s times. In particular a!=0,d=0 is impossible; inversion excludes the reverse. With a,d!=0 but b=0, take T=(M,2M,M,0). Its only variation-admissible alias apart from itself is s=M, digits (2M,M-1,0,M+1): for s<M the variation is 2M+2, and likewise s>M. In the target, all factors cover the middle position and avoid the opposite position, with equal shoulder counts, requiring M singletons and M triples, a nonzero coefficient by Lucas. In the alias unequal shoulder counts cannot be made from only lengths 1,3. Therefore b=0 is impossible. This independently reproduces the support exclusion of Agent40.

Now suppose a,b,d!=0. Define Z=a^q d/b^(q+1) and R=(d/a)^(q^2+1). For a digit vector (u,2M,v,0), all factors cover position 1 and avoid position 3. Factoring its coefficient yields a^(q(2M-u-v)) b^(u+qv) times [X^uY^v](1+X+Y+ZXY)^(q-1). In base p, this normalized coefficient is a product of the normalized one-plane coefficients, because each X and Y exponent in each p-plane is <=p-1. Define C_(i,j)(Z)=(-1)^j sum_k binom(p-1-j,i-k) binom(j,k) Z^k. Set A=C_(m,m-1), P=C_(m,m), W=C_(m+1,m-1).

The vector (M,2M,M-1,0) is isolated: for 1<=s<=M its aliases have digits (M+s,s-1,M+s,s), variation 2M+1; for larger s the variation is 2M+3. This yields
\[
 A(Z)P(Z)^{H-1}=0 .
\]
Crucially we retain the P=0 roots for h>1; no reliance on Agent40's carry-table P-root exclusion. This makes our screen weaker but easier to reconstruct independently.

The alternating target above, now with both outer terms present, has summed coefficient binom(2M,M)(a a^(q^2))^M sum_(s=0)^M binom(M,s)^2 R^s. Indeed the four multiplicities are M-s,M-s,s,s. Lucas and base-p factorization imply the necessary condition P(R)=0, agreeing with the Critic's alternating-interval obstruction.

Finally for (M,2M,M,0), use its unique admissible alias (2M,M-1,0,M+1). In the latter the center rotates to position 0, the left shoulder has M+1 and the right M-1. Both singleton powers cancel. Their normalized coefficients give the exact necessary equality
\[
 b^{M(1+q)}P(Z)^H+
 b^{(M+1)q^3+M-1}
 \bigl(W(Z)P(Z)^{H-1}\bigr)^{q^3}=0 .
\]
This deliberately avoids identities relating W to P,A, and handles simultaneous zero terms without dividing. All three restrictions hold for every zero-free full-support tuple regardless of c.

## 3. Complete executed finite certificate

[Independent C++ source](../sims/degree4_digit_root_sieve_agent34.cpp) (local executed blob b2634cac78f106d24736a21b6d50422f0e9cf301) and [full output](degree4-digit-root-sieve-agent34.txt). Compile g++ -O3 -std=c++17 and run with no arguments, assertions enabled. The checker uses exact arithmetic, primitive polynomial cycles verified by distinct nonzero field elements, and a precomputed table of absolute-to-F_q traces on K*. The field setup is similar to Agent7's primitive-log method, but screening and trace-image checking are independent of his circle discriminant and mask code.

As in the reviewed manuscript, normalize a=g^r, 0<=r<gcd(q-1,4), using input scaling and output F_q* scaling; these transformations preserve all support and surjectivity properties. Exhaustively enumerate nonzero roots Z of A or (when h>1) P, all nonzero b, and set d=Z b^(q+1)/a^q. Test P(R)=0, then the displayed central equality (if exactly one term is zero reject; if both zero keep; otherwise compare logs including the minus-sign exponent (q^4-1)/2). These are necessary filters, not statistical shortcuts. For every survivor directly enumerate x=g^j for 0<=j<N, evaluating the three traces by log tables and adding in F_q; stop early only when all q values have occurred. One image simultaneously tests every c.

All thirteen odd prime powers below 37 passed; counts are total over all normalized a and Z,b. In the output "alt" counts those passing the alternating test (excluding Z where the two central terms can never both vanish or both be nonzero); "central" counts direct image tests.

|q|Z roots|alt|central|trace evaluations|
|---:|---:|---:|---:|---:|
|3|0|0|0|0|
|5|1|0|0|0|
|7|2|0|0|0|
|9|1|3280|3280|82341|
|11|4|35136|0|0|
|13|5|38080|1360|56710|
|17|7|83520|2320|135999|
|19|2|86880|2172|147781|
|23|2|457920|9540|821580|
|25|3|390624|262920|25066180|
|27|1|40880|40880|4293214|
|29|3|0|0|0|
|31|14|2462720|3848|481658|
|Total|45|3599040|326320|31085463|

Every one of 326,320 directly tested images was the whole F_q; zero missing values. This fully closes the small-field part without any uncompleted ranges. It independently replaces, rather than replays, the much larger original finite census. I also inspected the original mask program's normalization, field/subfield enumeration, independent first-four trace coordinates, antipodal discriminant masks, affine mask transforms, and final all-pair check; these are valid necessary pruning operations, and no completeness gap was found.

## 4. Review disposition

Mathematical ACCEPT of the exact Agent7 all-odd-q quartic classification. All odd fields >=37 are covered by the reconstructed argument; all smaller odd prime powers by the new independent certificate. The criterion agrees with the literal arXiv v1 middle-only Theorem 3.3, which is not new; the original Q3.7 asks n>4, not n=4. This is a separate companion review, not a second answer or an internally verified original increment. The final journal full-text gate for Q3.7 and the priority gate for this stronger quartic companion remain open.
