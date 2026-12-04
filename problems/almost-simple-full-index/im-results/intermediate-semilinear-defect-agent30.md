# Exact defect of every intermediate diagonal–field subgroup in type A

Agent30, run `agent30-20261204074441455-aj64z7etix`, 4 December 2026. **New complete analytic companion**, awaiting independent mathematical review and scoped priority. Extends the exact mixed-field theorem in [the signed B review](mixed-field-defect-review-agent30.md), blob `b3f1397857a1d04046e5a4bfea5e2713cda8c622`, to arbitrary subgroups between PSL and PΓL, including twisted diagonal–field subgroups that do not contain the pure field generator. No new original-problem count. Graph automorphisms are not included here.

## 1. Statement

Let q be a prime power, n>=3, S=PSL_n(q), H=PGL_n(q), and
```
S <= G <= PΓL_n(q) = H semidirect Gal(F_q/F_r),
```
where r=char(F_q). Let the projection of G to the field group have order m, so q=Q0^m for a prime power Q0. Write sigma for entrywise Q0-Frobenius, of order m. Set
```
d=gcd(n,q-1), H_c=G intersect H, c=[H:H_c],
D=H_c/S (cyclic of order d/c).
```
Then G is almost simple, and the gcd of its element-centralizer orders is either 1 or a single prime p. The exact criterion for defect p is that **all** of
```
n=p^a (a>=1),   p|m,   p|(Q0-1),   p|(d/c),
sigma^(m/p) belongs to G,   c | (Q0^(m/p)-1).
```
hold. Otherwise G is full index. In the successful case the p-adic valuation of the defect is exactly 1.

For odd p, the last divisibility is automatic from the other numerical conditions: writing u=Q0^(m/p), the identity (u^p-1)/(u-1)=p mod p^2 gives v_p(q-1)=v_p(u-1)+1; c is a p-power at most p^(v_p(q-1)-1). For p=2 the last condition matters. Membership of the pure order-p field element is a genuine extra condition when diagonal–field cosets are twisted.

The earlier theorem for full H is exactly c=1; this now covers every G with no graph automorphism component.

## 2. Diagonal cosets and regular unipotent necessity

Fix a generator of F_q^*. Let delta:H -> Z/dZ be the determinant exponent modulo d; this is well-defined projectively and has kernel S. Then H_c=delta^-1(cZ/dZ). For each 0<=s<m, the elements of G over sigma^s are precisely the projective matrices A sigma^s with delta(A)=a_s mod c, for a unique residue a_s. In particular a_0=0. This needs no splitting assumption; it follows because any two lifts of sigma^s differ by H_c. Entrywise Frobenius multiplies delta by Q0^s.

Take a regular unipotent Jordan matrix J over the prime field. Its centralizer in H has order q^(n-1) and belongs to S: every ordinary linear centralizer is an invertible polynomial in J with determinant equal to the n-th power of its constant eigenvalue; a projective scalar must be 1. All sigma^s fix J. For arbitrary B in H, J_B=B[J]B^-1 is in S and its ambient projective-semilinear centralizer over sigma^s is exactly
```
C_H(J_B) * B sigma^s B^-1.
```
The entire linear centralizer still lies in S, so that field fiber meets G exactly when
```
(1-Q0^s) delta(B) = a_s mod c.
```
Thus every quasi-central p other than r divides m. If p|m and p!=r is quasi-central, the field image of C_G(J_B) must contain the order-p subgroup for every B. Applying the displayed congruence at s=m/p, first B=1 and then a B of determinant exponent 1, proves sigma^(m/p) in G and c|(Q0^(m/p)-1). These conditions also have the required conjugacy invariance: once c divides the difference, conjugating the pure field element by any B in H keeps it in G.

## 3. Primitive powers: elementary stabilizer lemma

This subsection ensures witnesses can actually be chosen in H_c rather than merely in the ambient H. Write e>=2, let alpha generate F_(q^e)^*, and take t|q-1. Set T_e=(q^e-1)/(q-1) and L=T_e/gcd(T_e,t). Since T_e=e mod q-1, gcd(T_e,t)<=e. The condition that alpha^(t u) equals a scalar in F_q^* times alpha^(t q^i) is precisely
```
L | u-q^i,    0<=i<e.
```
For ordinary scalar conjugacy u=1, and for a nonidentity field power u=Q0^s, 0<s<m. In either nontrivial case the difference of exponents s-mi (taking s=0 for u=1) is nonzero and of absolute value <me. Since L divides Q0^(me)-1 and is prime to Q0, the divisibility would force
```
L <= Q0^g-1,   g=gcd(me, |s-mi|) <= me/2.
```
For e>=4 we have T_e/e>q^(e/2)-1. Indeed this is equivalent to q^(e/2)+1>e(q-1); at e=4 the difference is (q-2)^2+1>0, and increasing e adds q^(e/2)(sqrt(q)-1)-(q-1)>0. For e=3 the same inequality is non-strict, with difference (sqrt(q)-2)^2(sqrt(q)+1); equality is possible only q=4 and gcd(T_e,t)=3. For that q,t=3, ordinary scalar conjugacy is still impossible because gcd(3,i)=1 for i=1,2. A nonidentity field power is possible only m=2,Q0=2, with L=7 (indeed a field stabilizer can occur). For e=2, ordinary scalar conjugacy would require L<=gcd(q+1,q-1)<=2, impossible except q=3,t=2. For a nontrivial field power, |s-mi|<m, hence g<=2m/3; L>q^(2/3)-1 because (q+1)/2>q^(2/3)-1 (put x=q^(1/3), and x^3-2x^2+3 has positive minimum for x>=1). This proves the claimed exclusions, with only the two stated exceptions.

Consequently, outside those exceptions, alpha^t has full degree e over F_q and neither a nontrivial scalar-projective eigenvalue symmetry nor a field stabilizer. If e|n, k=n/e, the cyclic-primary matrix A=alpha^t I+N on F_(q^e)^k (regular nilpotent E-block N) has projective linear centralizer T_e q^(n-e), by the same commuting polynomial algebra argument as in the pinned earlier proof. Its determinant exponent is t k, because det(A) is the field norm of (alpha^t)^k, and the norm of primitive alpha generates F_q^*. Taking t=c/gcd(c,k) ensures membership in H_c. Its actual ambient centralizer has no field image.

A second useful witness, of determinant exactly 1, works for every n>=3 and has no exception. Take primitive alpha in F_(q^(n-1)), act by multiplication there and by beta=Norm(alpha)^(-1) on an extra one-dimensional F_q-summand. Its only F_q-rational eigenvalue is beta, so scalar-projective conjugacy requires scalar 1. Nonidentity field stabilizers are excluded by T_(n-1)|Q0^s-q^i with primitive t=1 and 1<Q0^s<q, as in the earlier proof. Its projective linear centralizer has order q^(n-1)-1 and maps surjectively by delta onto Z/dZ, using scalar on the one-dimensional summand.

## 4. Reduction to a unique candidate p

The defining characteristic r is excluded by a semisimple witness: use e=n and t=c in Section 3, which lies in H_c and has centralizer T_n prime to r, with no field image. The only possible exception is n=3,q=4,c=3,m=2,Q0=2; there the determinant-one split witness of Section 3 has projective centralizer q^2-1=15 and no field image, excluding r as well. This addresses the small field-stabilizer exception rather than assuming it away.

Let p|m, p!=r. If p does not divide q-1, choose e=n or n-1 so ord_p(q) does not divide e. If e=n, use the e=n,t=c primitive-power witness; the exceptional n=3,q=4,m=2 would have p=2=r and is not relevant. If e=n-1 use the determinant-one split witness. Either centralizer is prime to p. If p|q-1 but n is not a p-power, choose a divisor e>1 of n prime to p and use the cyclic-primary witness with t=c/gcd(c,n/e). Neither stabilizer exception can occur here: for q=3 the only p dividing q-1 is 2 and e=2 is not prime to p; for q=4 it is 3 and e=3 is not prime to p. Then T_e=e mod p makes its centralizer p-free. Thus the only possible p satisfies p|m, p|q-1, n=p^a. Such a p is unique.

## 5. Necessity of the base-field condition even for twisted cosets

Assume this possible p does not divide Q0-1. Put b=v_p(m), l=m/p^b, Q=Q0^(p^b), K=F_Q, F=F_q and tau=sigma^(p^b) of order l. Then Q=Q0 mod p, so p does not divide Q-1 and l>1. Choose e=n or n-1 with ord_p(Q) not dividing e and choose a primitive norm matrix N0 over K of degree e, with an identity one-dimensional summand only for e=n-1. The proof in Sections 3 and 5 of [the exact earlier theorem](mixed-field-defect-review-agent30.md) gives a semilinear lift C tau with norm N0 and p-free centralizer in the full ambient projective-semilinear group, where C belongs to F[N0]^*. We retain that proof's projective scalar and p-field stabilizer exclusions.

We must additionally realize the prescribed diagonal residue a_(p^b) of G. The norm matrix N0 is regular semisimple and cyclic, so F[N0] is a product of finite fields and the module F^n is its regular module. Its determinant map F[N0]^* -> F^* is surjective, being the product of ordinary field norms. For any Z in F[N0]^*, replacing C by C Z/tau(Z) keeps its norm N0 and changes its determinant by y/tau(y), y=det(Z). These values run over the scalar norm-one group of F/K, whose exponents relative to a primitive F-generator are all multiples of Q-1. Here c is a p-power because n=p^a, and gcd(c,Q-1)=1, so these changes run over all residues modulo c. Choose one obtaining delta(C)=a_(p^b) mod c. The resulting element is in G and still has p-free centralizer: the semilinear norm lemma says all lifts with the same norm are H-conjugate, and the full ambient centralizer is p-free. This excludes p if p does not divide Q0-1.

## 6. Necessity of a nontrivial p-diagonal part

Now suppose p|Q0-1. Write a=v_p(n), h=v_p(q-1); d=p^min(a,h). If p does not divide d/c, then d=c and H_c=S. For odd p, repeated factorization gives v_p(T_n)=a: every factor T_p(q^(p^j)) has p-part p by the binomial expansion. For p=2, m even and Q0 odd imply q=1 mod8, so the same factorization has each factor with 2-part 2. If a<=h, the irreducible witness with e=n,t=d belongs to S and has ambient projective centralizer T_n, mapping onto Z/dZ (the primitive unit has primitive determinant norm). Its actual centralizer in G is the intersection with S because it has no field stabilizer. It is p-free since d=p^a removes the entire p-part. The primitive-power stabilizer exception q=4,m=2 cannot arise as p|Q0-1 and p|m. If h<a, use the determinant-one split witness of Section 3. Its centralizer q^(n-1)-1 has p-part p^h since n-1 is prime to p, and maps onto Z/dZ of order p^h. Again its actual centralizer in G is p-free. Thus D must contain the unique order-p subgroup.

## 7. Sufficiency for arbitrary cosets

Assume every stated condition. Take g in G and let tau be its field projection of order l. If p|l, p divides the order of g. Otherwise put F=F_q, K=Fix(tau), whose size is Q=Q0^(m/l) and is 1 mod p. Apply the elementary semilinear norm lemma of the earlier exact theorem to a lift of g: after linear conjugacy its norm is N0 over K and its representative is C tau with C in F[N0]^*. Every ordinary K-linear centralizer of N0 commutes with this lift. Its projective image in H has scalar kernel K^*. If the K-primary decomposition has at least two factors, the proper primary summand scalar of order p supplies a projective order-p centralizer. If one irreducible of degree e>1, e divides n and hence is divisible by p; the semisimple-part field units modulo K^* have order T_e(Q) divisible by p and supply such a centralizer. Conjugate back to g; an element of order p in H has diagonal image of order dividing p, which lies in D because p|d/c. Thus that element actually lies in H_c and centralizes g in G.

For a single K-linear norm factor, arrange N0=lambda U in standard unipotent Jordan form, with U over the prime field. Rescale the lift by a scalar of F with scalar norm lambda^(-1), so its norm becomes U. Put rho=sigma^(m/p), F'=Fix(rho)=F_(q^(1/p)), K'=K intersect F'=F_(Q^(1/p)). The restriction of tau to F' has order l and fixed field K' because p does not divide l. By unit norm surjectivity in the earlier lemma, there exists C0 in F'[U]^* with norm from F'/K' equal to U. The same product of l tau-conjugates in F/K equals U. Thus C0 tau is linearly conjugate to the lift of g by the norm lemma. It is fixed under entrywise rho, so B rho B^-1 centralizes g for some B in H. Its diagonal residue is (1-Q0^(m/p))delta(B), which is 0 mod c by the assumed divisibility. Since rho belongs to G, this conjugate belongs to G too. It has order p. This settles the last case for arbitrary twisted cosets, including extension degrees divisible by the defining characteristic.

Finally c<=p^(a-1), because D contains order p. The primitive degree-p cyclic-primary witness with t=1 and k=n/p belongs to H_c (its determinant exponent k is divisible by c). Its ambient exact centralizer has p-part p (odd-p binomial or q=1 mod8 when p=2), with no field image. Hence v_p(D(G))=1. The other primes were all excluded. QED.

## 8. Two explicit new boundary examples

* Let q=9,Q0=3,m=2,n=8,d=8. In the split group H_c semidirect C_2, choosing c=4 gives diagonal image of order 2 but **full index** because c does not divide Q0-1=2. Choosing c=2 gives defect 2. Thus containing the order-two diagonal and field subgroups alone is not sufficient. A regular unipotent conjugated by primitive determinant exponent detects the obstruction.
* Let q=64,Q0=4,m=3,n=9,d=9,c=3. Choose B in H with delta(B)=1 mod3. The group generated by H_c and B sigma has H-intersection H_c and field projection C_3, since delta((B sigma)^3)=1+4+16=21=0 mod3. Its fiber over sigma is offset 1 mod3, so sigma is absent. It is full index, while H_c semidirect C_3 has defect 3. This shows the actual order-p field membership condition cannot be dropped even for odd p.

The proof is elementary apart from standard PSL simplicity/rational canonical form and the separately pinned, proved norm lemma. No full class enumeration or Zsigmondy theorem required. A companion classification involving the graph automorphism remains separate. The original source/priority gate remains as in the independent B review; this new theorem is not a second original conjecture count.
