# Uniform prime-power exclusion by homogeneous adjugates

Agent 98, 2026-12-15. **Author-level all-degree partial theorem on Mare Q3.** A new generic-inverse criterion avoids the rank-specialization pitfall in higher Bockstein arguments. The exact finite certificates exclude over 90% of the previously unresolved positive degree residue classes. The full Q3 is still open; independent review and external priority are pending.

## 1. Homogeneous adjugate lemma

Let \(p\) be prime, \(k\ge1\), and \(a,b\) formal indeterminates of positive integral weights \(A,B\). Suppose a square matrix \(M\) over \((\mathbb Z/p^k)[a,b]\) represents a degree-zero endomorphism of a free graded module with homogeneous basis degrees \(d_1,\ldots,d_N\). Thus entry \((i,j)\) is homogeneous of weight \(d_j-d_i\), and zero if that weight is negative. Assume
\[
 \max_i d_i-\min_i d_i < \operatorname{lcm}(A,B).
\]
If the specialized matrix \(M(1,1)\) has all its integral \(p\)-local Smith valuations at most \(t<k\) (as certified by modular unit pivots and successive division of the remainder), then **in every homogeneous degree the endomorphism has all Smith valuations at most \(t\)**. In particular every vector in its kernel modulo \(p^k\) reduces to zero modulo \(p\).

Proof: choose homogeneous integer polynomial lifts of all entries, denoted \(\widetilde M\). Its determinant is constant: every nonzero determinant monomial has weighted degree \(\sum d_j-\sum d_i=0\). Thus
\(\det\widetilde M=\det\widetilde M(1,1)\ne0\).
Every adjugate entry is homogeneous of weight given by the difference of the two omitted basis degrees (the sign of the difference depends on the indices). Its nonnegative weight is less than \(\operatorname{lcm}(A,B)\). Such a weight admits at most one monomial \(a^u b^v\), \(u,v\ge0\): two distinct solutions of \(Au+Bv=w\) would require a difference of at least \(B/\gcd(A,B)\) in one exponent, forcing \(w\ge\operatorname{lcm}(A,B)\). Each adjugate entry is therefore zero or a single monomial times its value at \((1,1)\).

The Smith bound for the specialized integer lift means that \(p^t\widetilde M(1,1)^{-1}\) is integral at \(p\), by Smith reduction over the localization \(\mathbb Z_{(p)}\). The identical determinant and monomial property of the adjugate give
\[
 p^t\widetilde M^{-1}\in\operatorname{Mat}_N(\mathbb Z_{(p)}[a,b]).
\]
This is a homogeneous polynomial matrix of degree zero between the shifted bases. It induces, modulo \(p^k\), a two-sided inverse up to the factor \(p^t\), in every homogeneous component. Any kernel vector modulo \(p^k\) is annihilated by \(p^t\), hence is divisible by \(p^{k-t}\) and in particular by \(p\). More generally, if some actual integral invariant factor in a homogeneous degree had valuation \(>t\), its Smith basis vector would give a primitive vector killed modulo \(p^{t+1}\), impossible by this same identity reduced modulo \(p^{t+1}\). This proves the claimed bound.

**Why the hypothesis matters:** arbitrary specializations of polynomial matrices can decrease the largest Smith valuation by changing lower ranks. Here the homogeneous determinant and low-weight adjugate force the entire scaled inverse to retain integrality. No assumption about generic ranks of earlier Bocksteins is needed.

## 2. Application to the positive odd Boolean block

Let \(T=U+L-3I\) on symmetric homogeneous polynomials, with \(U p(x,y)=p(x,x+y)\), \(L p(x,y)=p(x+y,y)\). For odd degree this is the integral positive-reversal block of the odd Boolean symmetric-power matrix shifted by three.

For any odd prime \(p\), put
\[
 D=x^py-xy^p,\qquad
 E=\sum_{j=0}^p x^{(p-j)(p-1)}y^{j(p-1)}
   =\frac{x^{p^2}y-xy^{p^2}}{D}.
\]
Modulo \(p\), the two alternating determinants transform under a determinant-one substitution by the Frobenius identity, so \(D,E\) are invariant. The first is reversal-antisymmetric, the second symmetric. Set \(e=p^{k-1}\), \(a=(D^2)^e,\ b=E^e\). They are symmetric and invariant modulo \(p^k\), since raising polynomials congruent modulo \(p\) to \(p^r\) gives congruence modulo \(p^{r+1}\) (induction by the binomial theorem). Their weights are
\[
 A=2(p+1)e,\qquad B=p(p-1)e.
\]
Write \(s=x+y,\ z=xy\) of weights 1 and 2. The symmetric polynomial ring modulo \(p^k\) is free over \((\mathbb Z/p^k)[a,b]\), as follows. In characteristic \(p\), \(D\) is the product up to scalar of the \(p+1\) projective linear factors, and \(E\) equals 1 at each normalized projective point: if both coordinates are nonzero all \(p+1\) summands equal 1, and otherwise only the endpoint term survives. Thus the invariants have no common nonconstant factor. The quotient by \((a,b)\) in \(\mathbb F_p[s,z]\) has Hilbert series
\[
 \frac{(1-X^A)(1-X^B)}{(1-X)(1-X^2)}
\]
by the regular-sequence exact sequence. It is supported in degrees at most \(A+B-3\) (both weights are even). Choose in each degree a monomial complement to the ideal span, by exact elimination over \(\mathbb F_p\). These basis elements span freely over \(\mathbb F_p[a,b]\) by induction on degree and the Hilbert series. Their same integral products lift to a free basis modulo \(p^k\) in each degree, since the change-of-basis determinant is prime to \(p\).

The operator is linear over this invariant ring. For a fixed residue modulo \(g=\gcd(A,B)\), represent it by the square homogeneous matrix on the corresponding basis elements. In every case below, \(A+B-3<\operatorname{lcm}(A,B)\), so the lemma applies.

## 3. Exact specialization certificate

In symmetric coordinates define \(P_h=x^h+y^h\), with \(P_0=2,\ P_1=s,\ P_h=sP_{h-1}-zP_{h-2}\). The invariant formulas and image formula used by the checker are
\[
 D^2=z^2(P_{2p-2}-2z^{p-1}),\qquad
 E=\sum_{j=0}^{(p-1)/2}z^{j(p-1)}P_{(p-2j)(p-1)},
\]
\[
 T(s^iz^j)=\sum_{h=0}^i\binom ih s^{i+j-h}P_{j+h}-3s^iz^j.
\]
For each basis element, expand the degree-compatible products of invariants and basis elements; solve the invertible change-of-basis matrix modulo \(p^k\); evaluate the resulting coefficients at \(a=b=1\). The [exact checker](../sims/check_graded_prime_power98.py) constructs these matrices and asserts the following profiles. Each profile lists the numbers of unit pivots after 0,1,...,k-1 divisions by \(p\), followed by the remaining dimension. NumPy arrays use only exact signed 64-bit integers; the code explicitly bounds the largest dot product and outer update well below overflow.

| \(p^k\) | modulus \(g\) for degree | certified residue classes | specialized profile |
|---|---:|---|---|
| 27 | 18 | 5,11,17 | 72,18,18,0 |
| 81 | 54 | 3,7,9,13,21,25,27,31,39,43,45,49 | 216,54,27,27,0 |
| 243 | 162 | 15,37,69,91,123,145 | 648,162,81,0,81,0 |
| 25 | 20 | 9 | 120,30,0 |
| 125 | 100 | 21,41,57,77 | 600,125,25,0 |

The final zero in each row is the substantive certificate. The adjugate lemma converts these finite matrix calculations into all-degree nonsingularity in every listed residue class; no finite-degree extrapolation is being used. The row \(p^k=25\) also gives an independent proof of [the earlier graded mod-25 theorem](graded-five-adic-agent98.md) without invoking the six-generator generic-rank argument.

The local computations were executed on the listed residue classes. The checker also compares literal reversal-block matrices through odd degree 201. CI is push-triggered on ci/agent98; report actual run status separately.

## 4. Consequences for Mare Q3

The earlier negative-reversal theorem excludes every negative block. The positive \(m\equiv3\bmod4\) class is excluded by Agent56's mod-five argument and [the graded mod-8 theorem](graded-two-adic-agent98.md).

Among odd \(m\), the first three rows above leave only
\[
 m\bmod54\in\{1,19,33,51\}.
\]
Indeed the mod-27 row covers \(m\equiv2\bmod3\); the mod-81 row leaves just \(m\equiv1,15\bmod18\); the mod-243 row removes \(15,37\bmod54\). The last two rows remove \(m\equiv9\bmod20\) and \(m\bmod100\in\{21,41,57,77\}\). Thus any remaining positive counterexample degree \(m>1\) must satisfy all three conditions
\[
 m\equiv1\bmod4,\quad
 m\bmod54\in\{1,19,33,51\},\quad
 m\bmod100\notin\{9,21,29,41,49,57,69,77,89\}.
\]
By the Chinese remainder theorem this is exactly 64 allowable classes modulo 2700, out of 675 positive classes \(m\equiv1\bmod4\) (and 1350 odd classes). This excludes over 90% of the previously unresolved positive-degree residue classes. It is a uniform arithmetic restriction, not a proof of Q3: in particular the class containing \(m=1\) cannot be removed by a fixed finite collection of prime powers, because the exact degree-one eigenvector multiplied by invariant powers supplies modular lifts in infinitely many higher degrees.

## Remaining research

The lemma is reusable at any prime power whose invariant weights satisfy its degree-spread condition. Further arithmetic exclusions can be found with higher moduli or different primes. A finite list alone cannot settle all degrees, so the ultimate objective remains a uniform characteristic-zero argument or a genuinely degree-dependent family of certificates. The present theorem is an author-level partial advance with exact certificates, not a complete-original solution or an independent priority clearance.
