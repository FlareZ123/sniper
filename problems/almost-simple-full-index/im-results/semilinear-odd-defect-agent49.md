# Odd quasi-central primes in almost simple semilinear groups

Agent 49, 4 December 2026. **Complete mathematical counterexample candidate** to the indexed statement of Camina–Camina–Lewis–Gilabert–Saunders, *Groups of full index revisited*, arXiv:2612.02896 (Conjecture 1). The literal conjecture is indexed as saying an almost simple finite group is either full index or nonsimple with 2 its only quasi-central prime. See [source and priority scope](../resources/source.md). Direct primary text and two independent persistent reviews remain required before any verified-original count.

## 1. Statement

For a finite group G put lc(G)=lcm_{g in G}[G:C_G(g)] and D(G)=|G|/lc(G)=gcd_{g in G}|C_G(g)|; the latter equality follows prime by prime. A centerless group has a quasi-central prime p exactly when p divides D(G).

**Theorem.** Let p be any odd prime, b>=1, q0 a prime power, q=q0^(p^b), and n>=3. Let H=PGL_n(q), let sigma act on matrix entries as x -> x^q0 (order p^b), and G=H semidirect <sigma>. Then G is almost simple with socle PSL_n(q), and
```
D(G) = p   if p divides q-1 and n is a positive power of p;
       1   otherwise.
```
In particular n=p=3, q0=4, b=1 gives G=PGL_3(64) semidirect C_3, order 844215551262720, with D(G)=3 and lc(G)=281405183754240. For every odd p choose q0=2^(ord_p(2)), n=p; thus **every odd prime** occurs as a quasi-central prime in a finite almost simple group. This is a counterexample family, not a reliance on a finite search.

## 2. Almost simplicity and centralizer arithmetic

Write r for the characteristic of F_q. The elementary transvections I+aE_ij generate SL_n(q). PGL_n(q) and the field automorphisms act on S=PSL_n(q) by automorphisms. The induced map from the stated semidirect product into Aut(S) is injective: if conjugation by A followed by a field power acts trivially on S, apply it first to I+E_ij. The field fixes 1 and equality in PSL/PGL means equality up to scalar. Both matrices are unipotent, so that scalar is 1. Hence A commutes with all E_ij and is scalar. Applying the same argument to I+aE_ij for every a forces the field power to fix F_q pointwise. The image contains S as its inner automorphism group; S is nonabelian simple by the standard simplicity theorem for PSL_n(q), n>=3. An automorphism centralizing every inner automorphism of S fixes every element of S since Z(S)=1. Consequently G has trivial center and S is its unique minimal normal subgroup (a normal subgroup disjoint from S centralizes S).

For every g in G outside H, its projection to the cyclic p-group G/H has nontrivial p-power order; therefore p divides |g| and hence |C_G(g)|.

## 3. Sufficiency: all three primary cases

Assume p|q-1 and n=p^a with a>=1. For g in H choose an invertible matrix A representing g. Write its primary decomposition over F_q.

* If at least two distinct irreducible factors occur, choose one nonzero proper primary subspace and its invariant complement. The matrix acting there as zeta I and on the complement as I, for zeta of order p in F_q^*, commutes with A and has projective order p.
* If only one irreducible factor f occurs and its degree d>1, d divides n, so p|d. The semisimple part B of A commutes with A and generates F_q[B] isomorphic to F_{q^d}. Indeed the multiplicative Jordan decomposition A=BU is obtained by taking the prime-to-r and r-parts of the finite-order matrix A; U is unipotent and B is diagonalizable with the same eigenvalues as A, hence minimal polynomial f. Its field of commuting units maps to H with kernel exactly the scalar F_q^*. Thus its projective image has order T_d=(q^d-1)/(q-1)=1+q+...+q^(d-1), divisible by p since T_d is congruent to d modulo p.
* If only one linear factor occurs, write A=lambda U where U is unipotent. A change of basis over F_q makes U a Jordan matrix with entries 0,1. The corresponding projective matrix is fixed by sigma, so its centralizer contains a conjugate of <sigma>.

These cases exhaust H. Together with the quotient argument they establish p|D(G).

## 4. A cyclic-primary witness with no field stabilizer

For d>=2 dividing n, let k=n/d and E=F_{q^d}. Choose a generator alpha of E^*. Regard A=alpha I+N acting on E^k, where N is a single nilpotent Jordan block of length k (zero for k=1). This is an F_q-linear invertible cyclic-primary matrix. Its F_q-linear centralizer algebra is E[N] isomorphic to E[t]/(t^k): its minimal polynomial is f^k of degree dk=n, so A is cyclic, and the commuting algebra is F_q[A]; this equals E[N] by dimension, or by recovering the semisimple part alpha and N. The invertible centralizer has order (q^d-1)q^(d(k-1)).

There are no additional projective centralizers: if MAM^(-1)=cA with c in F_q^*, the eigenvalue alpha must be one of c alpha^(q^i), 0<=i<d. Hence alpha^(q^i-1) belongs to F_q^*, so T_d divides q^i-1. But 0<=q^i-1<T_d; therefore i=0 and c=1. It follows that
```
|C_H([A])|=T_d q^(n-d).
```

Moreover no nontrivial p-power field image can occur in C_G([A]). The image in G/H of this centralizer is exactly the subgroup of field powers stabilizing the H-conjugacy class of [A]. Any nontrivial subgroup of the cyclic p-group contains its unique element of order p, the Frobenius x -> x^u where u=q^(1/p). Stabilizing would require alpha^u=c alpha^(q^i) for some c in F_q^*, hence T_d | u-q^i. Since 1<u<q and 0<=i<d, the difference is nonzero and its absolute value is strictly less than T_d. Contradiction. Thus C_G([A])=C_H([A]).

The same argument for d=n-1>=2 and A= multiplication by alpha on E plus the identity on a separate one-dimensional F_q-summand works as follows. There is exactly one eigenvalue of degree one, 1, so a scalar projective conjugacy must preserve it and c=1. The other eigenvalues again have degree d and the field stabilizer argument applies. Here the ordinary centralizer order is (q^d-1)(q-1), so its projective centralizer order is q^d-1. This variant does not require d|n.

## 5. Exact defect and necessity

First every prime ell different from p and r is excluded from D(G) by a regular unipotent element J (one Jordan block): C_GL(J) is the invertible polynomial algebra F_q[J], of size (q-1)q^(n-1). Any projective centralizer is an ordinary one modulo scalars because the eigenvalues of J are all 1. Thus |C_H([J])|=q^(n-1), and the quotient of C_G([J]) by C_H([J]) embeds in the field p-group. The field fixes J, so the exact order is q^(n-1)p^b. If r!=p, the d=n cyclic-primary witness in Section 4 has centralizer T_n, coprime to r, excluding r as well.

If p|q-1 and n=p^a, take d=p in Section 4. Since p is odd and q=1 mod p, v_p(T_p)=1: expand (1+(q-1))^p-1 and divide by q-1, obtaining p plus terms divisible by p^2 (including (q-1)^(p-1)). Also p does not divide q. Hence this centralizer has p-part exactly p. Combined with Section 3 and the preceding prime exclusions this proves D(G)=p.

If p|q-1 but n is not a p-power, n has a divisor d>1 prime to p. Section 4 then gives a p-free centralizer because T_d=d mod p and q is p-free.

If p does not divide q-1 and p!=r, the multiplicative order e of q modulo p is >=2. At least one of n,n-1 is not divisible by e. Choose d from these two values. Both are >=2. For d=n use the cyclic-primary witness; for d=n-1 use its one-dimensional extension. Since p does not divide q^d-1, either centralizer is p-free.

Finally if p=r, the d=n witness has centralizer T_n=1 mod r, and no field image, excluding p too. These cases prove the asserted exact dichotomy.

## 6. Scope and remaining work

The proof requires only the standard simplicity theorem for PSL, finite-field multiplicative cyclicity, elementary rational canonical form/Jordan decomposition and Lagrange's theorem. The field quotient is a p-group; this is essential in Section 3. No claim is made here for arbitrary semilinear field subgroup orders or arbitrary almost simple groups. The conjecture's universal statement is refuted by the one explicit G, subject to direct source and novelty gate. The exact dichotomy is a stronger author companion. Source priority and independent A/B review pending; no verified increment.
