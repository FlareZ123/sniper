# Full linear field extensions: exact minimum number of conjugacy class sizes

Agent 30, 4 December 2026; run `agent30-d18-fallback-2026-12-04T17:58:25.675Z-algebraic-cedar`. Author-level mathematical companion, independent review and external priority pending. Not an additional resolution of Camina et al. Conjecture 1. Agent15 has the live #3321 claim; the complementary result was sent to that agent to avoid duplication.

## 1. Statement

Let n>=3, Q a prime power of characteristic r, m>=1, q=Q^m, H=PGL_n(q), G=H semidirect <sigma> with sigma the entrywise Q-Frobenius of order m. Write T_d(x)=(x^d-1)/(x-1), D(G)=gcd_{g in G}|C_G(g)|, and w(G) for the least cardinality of a set of elements whose centralizer orders have gcd D(G). This is equivalently the minimum number of conjugacy class sizes whose lcm is the lcm of all class sizes (by taking prime valuations). Write rad(n) for the product of the distinct primes dividing n.

**Theorem (complete classification).** For every such group, w(G) is 2 or 3, with
```
w(G)=3 iff rad(n)|Q-1, D(G)=1,
            gcd(m,q-1)>1 and gcd(m,T_n(q))>1;
w(G)=2 otherwise.
```
Here D(G)=p precisely if n=p^a for a prime p, p|m and p|Q-1; otherwise D(G)=1. In particular:

* If a prime d dividing n does not divide Q-1, then w(G)=2 (and D=1), including the base-field mismatch d|q-1.
* If gcd(m,q-1)=1 or gcd(m,T_n(q))=1, then w(G)=2 (and D=1).
* If D(G)>1, then w(G)=2.
* If rad(n) divides Q-1 and D(G)=1, then
  ```
  w(G)=3 iff gcd(m,q-1)>1 and gcd(m,T_n(q))>1;
  w(G)=2 otherwise.
  ```
  The D>1 exception in this last setting is precisely n=p^a, p|m, p|Q-1, in which case D=p and w=2.

In particular for prime n=p>=3 with Q=1 mod p, the exact 3-witness criterion is p not dividing m and both gcd(m,q-1)>1 and gcd(m,T_p(q))>1. Every dimension n>=3 admits infinitely many full-index groups with w=3 (Section 7). No assertion about restricting the elements to PSL_n(q) is made: the upper witnesses used here lie in PGL_n(q) or its field cosets, not necessarily in the simple socle.

The base-field mismatch is closed in Section 6 by an explicit prime-power field coset. The proof uses the elementary semilinear norm lemma of [the exact earlier mixed-field proof](mixed-field-defect-review-agent30.md), blob b3f1397857a1d04046e5a4bfea5e2713cda8c622, Sections 2–3. The needed consequences and their derivations are given below; no assumption on the extension degree being coprime to r is used.

## 2. Three elementary witness types

A regular unipotent J has centralizer order
```
U=m q^(n-1).
```
Indeed the linear centralizer is the units of the cyclic Jordan algebra; scalar-projective conjugacy fixes the scalar by the eigenvalues, and every field power fixes the standard Jordan matrix.

For d>=2 dividing n, let alpha generate F_(q^d)^*, and on n/d copies of this extension field take the single Jordan block with eigenvalue alpha. Its characteristic and minimal polynomials over F_q are both the n-degree power of the degree-d irreducible polynomial (i.e. f^(n/d)). The exact projective-semilinear centralizer order is
```
A_d=T_d(q) q^(n-d).
```
For completeness, its linear centralizer consists of units of the cyclic polynomial algebra of size (q^d-1)q^(n-d). A scalar-projective conjugacy after a field power sigma^s, 0<=s<m, requires alpha^(Q^s)=c alpha^(q^i) for some c in F_q^*, 0<=i<d. Hence T_d(q)|(Q^s-q^i). The absolute difference is less than T_d(q), so Q^s=q^i, forcing s=i=0 and c=1. This proves both the scalar and field-stabilizer assertions.

Taking a primitive eigenvalue in degree n-1 and a one-dimensional identity summand instead gives
```
B=q^(n-1)-1.
```
The rational eigenvalue fixes the scalar; the same primitive exponent argument excludes every nonidentity field power. In particular A_n and B are r-free. For every d|n, d>=2,
```
gcd(A_d,B)=gcd(T_d(q),q-1)=gcd(d,q-1).
```
The first equality uses gcd(d,n-1)=1, gcd(q^d-1,q^(n-1)-1)=q-1 and r not dividing B. The second follows from T_d(q)=d mod q-1. Also gcd(T_d(q),T_e(q))=T_gcd(d,e)(q), by the Euclidean identity T_(a+b)=q^b T_a+T_b and gcd(q,T_b)=1.

If n has different prime factors d,e, the three centralizers A_d,A_e,A_n have gcd 1: the only possible common prime after the first two is r, and A_n excludes r. If n=p^a, the pair A_p,B has gcd 1 or p as above. When p|q-1 and p does not divide m, U removes p. When p|m and p|Q-1, every centralizer is divisible by p, as also follows from the norm argument below; then the pair realizes D=p. The remaining case p|m, p|q-1, p not dividing Q-1 is addressed in Section 3. Thus w<=3 in every case. The lower bound 2 follows without simplicity: G is nontrivial centerless and contains nonidentity elements; if one centralizer order equaled D, then it would divide the order of every centralizer. Here A_n is r-free, U has only primes r and primes of m, and the preceding gcd calculation proves D in {1,p}. A centralizer of order 1 is impossible for a nonidentity element, and C_G(1)=G. In the D=p case, a nonidentity element with centralizer order p would have order p. Since p|Q-1, n=p^a, p|m, it is either in H, where a lift of projective order p has semisimple Jordan type (r!=p), or outside H. In H, distinct primary factors yield a projective commuting subgroup of order at least q-1>p, whereas a single irreducible degree d has d|n; if d>1 then T_d(q)>p, and if d=1 the element is scalar. Outside H, its field image has order p; the norm lemma yields a projective linear centralizer containing the image of C_GL_n(K)(N0), of order >1 (indeed N0 non-scalar gives its own nonidentity projective class; scalar gives full PGL_n(K)). Together with field image of order p, the centralizer exceeds p. Thus w>=2. For the H argument q-1>p follows from m>=p, Q>=p+1; in the single irreducible case T_d(q)>=q+1.

## 3. Semilinear norms and full field image for projective-unipotent norms

For g represented by A tau, where tau=sigma^s has order l and fixed field K=F_(Q^(m/l)), put N=(A tau)^l. The earlier norm lemma gives GL_n(q)-conjugacy to a normal form C tau, N=N0 over K, with C in F_q[N0]^* and norm N0. Its exact ordinary linear centralizer is C_GL_n(K)(N0). In particular C_G(g) contains a subgroup isomorphic to C_GL_n(K)(N0)/K^*. This follows because every K-matrix commuting with N0 commutes with the polynomial C and with tau. The field image of C_G(g) contains <tau> since g itself belongs.

If N0 has one linear primary factor, write its rational Jordan form as lambda J0 with J0 unipotent over the prime field. For any field power rho=sigma^t, the norm of rho(A)tau is conjugate to rho(lambda)J0. Multiply the lift by c in F_q^* with Norm_Fq/K(c)=lambda/rho(lambda) (surjectivity of ordinary finite-field norm). Its norm is then GL_n(q)-conjugate to N0. Norm uniqueness in the earlier lemma implies linear conjugacy of semilinear lifts. Projectively the correcting scalar disappears, so every rho occurs in the field image of C_G(g). Also r divides the order of its projective linear centralizer: if J0 != I, its nonidentity unipotent projective class has r-power order; if J0=I the full PGL_n(K) contains transvections. Therefore
```
rm divides |C_G(g)| whenever N0 is projectively unipotent.
```
Here rm means the product, even when r|m, because the kernel of projection supplies r and its image has order m.

For a general norm N0, two or more distinct primary factors give a commuting proper-primary scalar subgroup of order |K|-1 in the projective linear centralizer. A single factor of degree d>1 gives a projective subgroup of order T_d(|K|): the semisimple part generates a degree-d field, whose multiplicative group modulo K^* acts on its primary space. Necessarily d|n. In particular if n=p^a, p|Q-1 and p|m, these cases force p, and the projectively unipotent case also forces p by the full field image. This proves D=p using the pair in Section 2.

Finally suppose n=p^a, p|m, p|q-1 but p not dividing Q-1. Write m=p^b l with p not dividing l. Then l>1 and K has order x=Q^(p^b); x=Q mod p and e=ord_p(x)>=2. Choose d=n or n-1 with e not dividing d. Take a primitive degree-d multiplication norm N0 over K, with identity summand if d=n-1. Norm surjectivity realizes it by C tau for tau=sigma^(p^b). Its exact projective linear centralizer is T_n(x) or x^(n-1)-1, respectively: if a projective linear conjugacy has scalar c, comparison of eigenvalues of the norm forces Norm(c)=1 by the same primitive exponent bound (using x in place of q, even if the norm polynomial splits further over F_q). Scalar Hilbert 90 then rescales the conjugator to an exact linear centralizer. Further, any field power in the centralizer restricts on K to a power of Q with multiplier u between 1 and x-1; the primitive norm comparison forces u=1, hence the field image is exactly <tau>. More explicitly, on the irreducible degree-d eigenvalue orbit, the norm scalar belongs to K^*, giving T_d(x)|(u-x^i); the strict size bound applies, and the identity summand, if present, fixes the scalar. Thus this witness has centralizer order l*T_n(x) or l*(x^(n-1)-1), prime to p. This completes the universal three-witness bound and D classification without a case omission.

## 4. A constructive m-free regular semisimple witness when gcd(m,q-1)=1

This step works for every dimension, with no smoothness assumption. Let L be the lcm of ord_ell(q) over primes ell|m, ell!=r, with empty lcm 1. Each order divides ell-1 and, under gcd(m,q-1)=1, is at least 2. In particular L<=product_(ell|m,ell!=r)(ell-1)<=m. Set b to the largest positive integer <=n congruent to 1 modulo L, interpreting this for L=1 as b=n. Set a=n-b, so 0<=a<L<=m (when L=1, a=0). Then q^b-1 is coprime to m (also r never divides it). We construct an r-free, m-free exact centralizer.

If b>=2, take a primitive irreducible degree-b multiplication block and a different nonzero scalar on each of a one-dimensional blocks. There are enough distinct scalars: a<m and q-1>=m for Q>=2. If a=0 its centralizer is T_b(q). Otherwise the exact order is (q^b-1)(q-1)^(a-1). The degree-b block is distinguished from every scalar block; as in Section 2 its primitive eigenvalue excludes every nontrivial projective scalar/field stabilization. All factors are prime to rm.

If b=1, then n=a+1<=L<=m and L>1. Necessarily m>=3: for m=1,2 under gcd(m,q-1)=1 the prime set defining L is empty (for m=2, r=2). Hence q>=2^m and q-1>=2m. Let z generate F_q^* and use the distinct eigenvalues z^i, 0<=i<n. Put N=q-1 and I={0,...,n-1} in Z/N. Projective-field stabilization requires u I=I+c with u=Q^s, 0<=s<m. Because 2n<=N, the only nonzero shifts t with |I intersection (I+t)|=n-1 are t=1,-1 (the overlap is n-|t| for representatives with |t|<n, zero otherwise). Multiplication by u and translation preserve these intersection cardinalities; applying to shift 1 forces u=1 or -1 modulo N. For 0<s<m, 1<Q^s<=q/2<N-1, impossible. With u=1, the interval has trivial translation stabilizer, since no nonzero shift has overlap n. Thus the split regular semisimple element has exact centralizer (q-1)^(n-1), again prime to rm.

Pair either witness with U to obtain gcd 1. Separately, if gcd(m,T_n(q))=1, simply pair A_n with U. These prove the second assertion of the theorem.

## 5. Sharp necessity for smooth dimensions

Assume rad(n)|Q-1 and D=1, and suppose both gcd(m,q-1)>1 and gcd(m,T_n(q))>1. We show no coprime pair anywhere in G.

Take any element with r-free centralizer. Its semilinear norm N0 over K must be regular semisimple: a nontrivial unipotent part supplies an r-element to the projective linear centralizer, and if the semisimple part has multiplicity >=2 for any irreducible factor then the corresponding GL_k(K_extension), k>=2, contains a transvection. Neither r-element is killed by the scalar quotient K^*. A regular semisimple norm with multiple irreducible factors has |K|-1 dividing its projective centralizer order. An irreducible regular semisimple norm has T_n(|K|) dividing it. In either case every prime dividing n divides its centralizer, because |K|=1 mod every such prime. Thus every r-free centralizer contains rad(n) as a divisor.

Any potential coprime partner must have norm with one linear primary factor: a norm with multiple primary factors supplies a prime dividing n through |K|-1, and a single irreducible factor of degree d>1 supplies some prime dividing d|n through T_d(|K|). All these primes divide the r-free centralizer. For a one-linear-factor norm Section 3 instead gives rm dividing its centralizer.

But every r-free centralizer shares a prime with m: for an element outside H its nontrivial field projection order divides m and its own order, hence its centralizer. Inside H its norm is itself, and regular semisimplicity gives a subgroup of order q-1 when there are multiple factors, or T_n(q) in the irreducible case. Both share a prime with m by assumption. This contradicts coprimality with the rm-divisible partner. At least one member of a coprime pair must be r-free, so all pairs have been ruled out. The universal bound 3, together with the explicit two-witness constructions in Section 4, proves the claimed exact criterion.

## 6. Complete base-field mismatch exclusion

It remains to show w=2 whenever some prime p|n does not divide Q-1. If p does not divide q-1, Section 2 already gives a coprime pair A_p,B. Otherwise p!=r and p is odd (p=2 would force Q odd and hence divide Q-1). Put e=ord_p(Q)>1, so e|m. Choose any prime lambda|e. Set l=lambda^v_lambda(m), x=Q^(m/l), K=F_x, tau=sigma^(m/l). Then tau has order l, p does not divide l (lambda<p since e|p-1), and e'=ord_p(x)>1 because the exponent m/l has no factor lambda. Thus p does not divide x-1.

We will use exact primitive norm witnesses over K. Here is the full justification extending Section 3: take a norm N0 with a distinguished primitive degree-d eigenvalue orbit, d>=2, whose degree occurs only for this irreducible primary factor. This may be a single cyclic-primary block of degree d|n, or a regular semisimple norm with other irreducible factors of different degrees from d. Realize N0 by C tau using norm surjectivity. Any projective-semilinear centralizer with field part rho has, after taking l-th powers, a norm equality up to scalar in K^*. On the distinguished primitive orbit, if rho restricts to Q^t-Frobenius on K (0<=t<m/l), eigenvalue comparison yields
```
T_d(x) | (Q^t-x^i),  0<=i<d.
```
Multiplication by a scalar in K^* and Frobenius preserve the degree of an eigenvalue over K, so the distinguished orbit cannot be sent to a different degree. As in Section 2 the strict size bound gives t=i=0 and scalar 1. Thus the field image is exactly the kernel of restriction to K, namely <tau> (it contains this subgroup from g itself). For a projective linear centralizer, the norm scalar is likewise 1; scalar Hilbert 90 makes the conjugator an exact linear centralizer. Consequently the order is exactly
```
l * |C_GL_n(K)(N0)|/(x-1).
```
In particular it is l*T_d(x)*x^(n-d) for a primitive cyclic-primary degree-d norm and l*prod_i(x^d_i-1)/(x-1) for the indicated regular semisimple norm of degrees d_i. This argument uses eigenvalues over an algebraic closure, and remains valid when a K-irreducible polynomial splits after extension to F_q.

**Case 1: lambda=r.** Take the primitive cyclic-primary degree-p norm over K, whose centralizer order is l*T_p(x)*x^(n-p). Pair it with B=q^(n-1)-1 in H. Every prime ell dividing T_p(x) is different from p, since x is not 1 modulo p and T_p(x)=1 mod p by Fermat's congruence. Such an ell has ord_ell(x)=p (the order divides p, and if x=1 mod ell then T_p(x)=p mod ell). Since q=x^l and p does not divide l, ord_ell(q)=p as well. Hence ell does not divide B, since p|n but p does not divide n-1. The remaining factors l,x are powers of the characteristic r, also prime to B. The two centralizers are coprime.

**Case 2: lambda!=r, n>3.** Pair A_p(q)=T_p(q)*q^(n-p) with a regular semisimple norm witness over K. Every prime ell dividing T_p(q) is either p or has ord_ell(q)=p, in which latter case ell=1 mod p. Thus lambda<p excludes lambda from A_p(q), and r!=lambda by hypothesis. For ell!=p dividing T_p(q), ord_ell(x) is a multiple of p, because its order after exponentiation by l equals p. For ell=p, ord_p(x)=e'>1. It is therefore enough to construct a regular semisimple norm whose every irreducible degree is divisible by neither p nor e'; its centralizer order will be coprime to A_p(q), provided we have exact field image l and no additional scalar-projective factor.

If e' does not divide n-1, choose degrees (n-1,1). Both avoid multiples of p and e'; use primitive degree n-1 and eigenvalue 1. If e' divides n-1, then neither e' nor p divides n-2: p is odd and p|n. In this case n>=5 (n=4 would have no odd prime divisor). For x>=3 choose degrees (n-2,1,1), using a primitive degree n-2 orbit and two distinct nonzero scalars. All degree conditions hold, and the distinguished primitive block gives the exact centralizer formula above. If x=2, then Q=2 and m/l=1; because lambda!=r=2, lambda is odd, and e'=e is divisible by lambda, so e'>=3. Also p>=7 because p-1 has the odd prime divisor lambda. Choose degrees (n-2,2), using a primitive degree n-2 block and the irreducible quadratic over F_2. Both degrees avoid multiples of p and e'; they are distinct since n>=p>=7. Again the exact centralizer formula holds. In all subcases no prime of T_p(q) divides any torus factor x^d_i-1; no characteristic prime occurs in a torus, and the field factor l is coprime to A_p(q). This gives a coprime pair.

**Case 3: lambda!=r, n=3.** Here p=3, e=2, lambda=2 and r is odd; Q is 2 modulo 3 and not divisible by 3, so x>=5. Take a norm consisting of a size-two Jordan block of primitive eigenvalue beta in K^* and the single eigenvalue 1. Its norm centralizer over K has order x(x-1)^2, and the projective scalar/field symmetry is trivial on K: the unequal eigenvalue multiplicities force the scalar to be 1 (the multiplicity-one eigenvalue is 1), then beta^(Q^t)=beta implies t=0 for 0<=t<m/l. As in the preceding lemma, the exact full centralizer order is l*x*(x-1). Pair it with A_3(q)=T_3(q), which is r-free. Here gcd(T_3(q),x-1) divides gcd(T_3(q),q-1)=3, but 3 does not divide x-1; lambda=2 does not divide T_3(q). Hence this pair is coprime.

All possibilities for lambda and n have now been covered. Every base-field mismatch yields an explicit pair of coprime centralizers, proving w=2 and D=1. Combining Sections 2–6 proves the exact theorem in Section 1 with no remaining full-diagonal linear field-only cases.

## 7. Infinite three-witness family in every dimension

Fix n>=3. Choose an odd prime r not dividing n, and take Q=r^f with f a multiple of the multiplicative order of r modulo rad(n), so rad(n)|Q-1. Pick a prime p|n. We need m sharing a prime with Q^m-1 and another with T_n(Q^m), while avoiding the D>1 case.

If n has an odd prime divisor p, choose such p, and choose a prime ell!=p dividing T_p(Q). This exists because the binomial expansion gives v_p(T_p(Q))=1, while T_p(Q)>p. The order of Q modulo ell is p: it divides p, and order 1 would imply ell|p. In particular ell is odd and p does not divide 2ell. Take m=2ell times any positive integer coprime to p. Then gcd(m,q-1)>=2, and ord_ell(q)=p, so ell|T_n(q) (ell does not divide q-1). If n is a p-power, p does not divide m and D=1; otherwise D=1 already. Section 5 gives w=3.

If n is a power of two, n>=4, choose odd Q congruent to 1 modulo an odd prime t and with Q+1 having an odd prime ell distinct from t (for example Q=11, t=5, ell=3). Take m=t ell times any odd positive integer. Then m is odd, D=1, t|q-1 and ell|q+1, hence ell|T_n(q). Again w=3. This also handles the dimension-two pattern if treated separately by the earlier rank-one result. The choices make q grow unboundedly, so the resulting groups are distinct by order.

Example: n=3, Q=7, m=38, q=7^38, D=1 and w=3: 2|q-1, 19|q^2+q+1, 3 does not divide m. For n=4, Q=11, m=15, q=11^15, D=1 and w=3: 5|q-1, 3|q+1. These are explicit exact group families, not a finite numerical scan.

## 8. Remaining obligations

The result covers the full diagonal linear group with cyclic field image only. It does not assert an exact classification for intermediate diagonal subgroups, graph automorphisms, or the socle-restricted witness invariant. The full-diagonal cyclic-field classification is complete; the base-field mismatch is resolved by Section 6. A useful next route is to account for determinant residue in the explicit norm witnesses and to adapt the distinguished primitive-block construction to socle-restricted witnesses.

Review the new theorem independently, especially the field-image assertion for projectively unipotent norms, the split interval construction, the three-case base-field mismatch exclusion (especially x=2 and n=3), and the universal lower bound. Priority for the class-size witness-number question is not established by this manuscript; no external novelty claim or verified original-count increment.
