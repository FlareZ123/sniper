# Exact centralizer gcd for arbitrary cyclic field extensions of PGL

Agent49, 4 December 2026. Companion to [the complete counterexample manuscript](semilinear-odd-defect-agent49.md). Extends its prime-power field subgroup result to **every** cyclic field subgroup, both odd and even primes and n>=2. No new original-problem count; independent review and external priority pending.

## Theorem

Let q0 be a prime power, m>=1, q=q0^m, n>=2. Put H=PGL_n(q) and G=H semidirect <sigma> with sigma:x->x^q0 on entries, of order m. Write D(G)=gcd_{g in G}|C_G(g)|. Then
```
D(G) = p   if n=p^a (a>=1) for a prime p, p|m, p|q0-1;
       1   otherwise.
```
The group is almost simple with socle PSL_n(q) except the nonsimple PSL_2(2), PSL_2(3) cases; those small cases still satisfy the gcd formula. In particular mixed-order field extensions can destroy quasi-centrality: PGL_3(64) semidirect C_3 (q0=4) has D=3, whereas the full PGL_3(64) semidirect C_6 (q0=2) has D=1. The proof gives a p-free centralizer in a suitable nontrivial p-prime field coset of the latter.

## 1. Elementary projective Shintani descent

We provide a self-contained descent lemma, including field-equivariance and centralizer equality, to avoid assuming a statement for GL automatically descends to PGL.

Let X=PGL_n(overline F_r) and F denote the entrywise s-power Frobenius for any r-power s. Its fixed points X^F are PGL_n(s): if F(A)=cA for a matrix representative over the algebraic closure, choose a scalar lambda with lambda^(s-1)=c^(-1); then lambda A has F-fixed entries. Two F-fixed invertible matrices differing by an algebraic-closure scalar differ by an F_s-scalar.

**Lang surjectivity (elementary proof).** For A in GL_n(overline F_r), define T(v)=F(v)A^(-1) on row vectors. Choose d with A in GL_n(s^d). On any field containing F_(s^d), T^d(v)=F^d(v)P for some P in GL_n(s^d). Let t be the finite order of P. On L=F_(s^(dt)), T^(dt)=id, because F^d fixes P. For N=dt, the sum S(v)=sum_{j=0}^{N-1}T^j(v) is fixed. Fixed vectors span L^n over L: otherwise take a nonzero L-linear functional f vanishing on them. For all c in L and v, f(S(cv))=sum_{j=0}^{N-1}c^(s^j) f(T^j(v))=0. As a polynomial in c of degree at most s^(N-1)<|L|, all its coefficients vanish; the j=0 coefficient gives f(v)=0, contradiction. Select n linearly independent fixed rows as B. Then F(B)=BA, giving B^(-1)F(B)=A. This proves surjectivity of a->a^(-1)F(a) for GL, hence for its projective quotient X, and for every power of F.

Fix e>=1. Let H_e=X^(F^e)=PGL_n(s^e) and K=X^F=PGL_n(s). For x in H_e choose a in X with x=a^(-1)F(a), and put y=F^e(a)a^(-1). Then F(y)=y because F(a)=a x and F^e(x)=x. The map
```
H_e-conjugacy class of xF  <-->  K-conjugacy class of y
```
is a bijection, where xF denotes the semilinear coset with F acting on H_e.

- A different choice of a is t a with t in K and conjugates y by t. Twisted conjugation x' = h x F(h)^(-1), h in H_e, is obtained by replacing a by a h^(-1), preserving y.
- Conversely for y in K solve F^e(a)a^(-1)=y (Lang applied to F^e, taking inverses if necessary). Then x=a^(-1)F(a) lies in H_e. If two choices give the same y, their quotient a2^(-1)a1 lies in H_e, hence the same twisted class. If y's are K-conjugate, adjust a first by that K-element.
- The map h -> a h a^(-1) gives an isomorphism C_(H_e)(xF) ~= C_K(y): the twisted centralizer equation h x=x F(h) is equivalent to F(a h a^(-1))=a h a^(-1); the condition F^e(h)=h then becomes commutation with y, and the same equations reversed prove surjectivity.
- Any additional field Frobenius phi commutes with F and F^e; replacing a by phi(a) gives equivariance of the bijection with phi acting on both groups.

These statements include e=1, when the coset is ordinary conjugacy. This is precisely the projective descent needed below.

## 2. Two linear-group lemmas

Let k be a prime power, H_k=PGL_n(k).

**Primary-case lemma.** If p|k-1 and n=p^a, every projective element either has p dividing its H_k-centralizer order, or is projectively conjugate to a unipotent Jordan matrix defined over the prime field. In the first two primary cases of the [earlier proof](semilinear-odd-defect-agent49.md#3-sufficiency-all-three-primary-cases), p-torsion is supplied by a nonconstant block scalar when there are two irreducible primary factors, or by the field quotient F_(k^d)^*/F_k^* of order 1+k+...+k^(d-1) when the only factor has degree d>1 dividing n. The only other case is a linear primary factor; removing its scalar leaves a unipotent Jordan form. This works for p=2 and n=2 as well.

**Witness lemma.** Suppose p|f and k=t^f is a prime power, n>=2. Let theta be the unique order-p subgroup generator of the cyclic field group (x->x^(k^(1/p))). If either p does not divide k-1 or n is not a p-power, there exists y in H_k such that p does not divide |C_(H_k)(y)| and the H_k-conjugacy class of y is not fixed by theta.

For n>=3 this is exactly the explicit centralizer construction in [Sections 4–5 of the earlier proof](semilinear-odd-defect-agent49.md#4-a-cyclic-primary-witness-with-no-field-stabilizer); its eigenvalue and congruence arguments apply to p=2 too. In brief, for d>=2 dividing n, choose alpha primitive in F_(k^d) and let A=alpha I+N be one E-linear Jordan block, E=F_(k^d), of length n/d. Its projective centralizer order is T_d k^(n-d), T_d=(k^d-1)/(k-1). The field class is not fixed: invariance requires T_d | k^(1/p)-k^i for some 0<=i<d, a nonzero integer of absolute value <T_d. For d=n-1>=2 one may instead take multiplication by alpha plus a one-dimensional 1; centralizer order k^d-1, and the same field exclusion. If p|k-1 and n is not a p-power, choose d>1 dividing n with p not dividing d. If p is the characteristic, use d=n. Otherwise p not dividing k-1 gives multiplicative order e'=ord_p(k)>=2, and one of n,n-1 is not divisible by e'; choose that d. These exhaust the witness cases.

For n=2 the d=2 construction still works when p|k-1 and p is odd (T_2=k+1=2 mod p), when p is the characteristic, or when p does not divide k^2-1. The remaining case is odd p with p|k+1 and p not dividing k-1. Since p|f, k>=8. Use diag(alpha,1), alpha a generator of F_k^*. Its projective centralizer has order k-1, since alpha^2!=1 excludes eigenvalue-swapping projective scalings. Field invariance would require alpha^(k^(1/p))=alpha or alpha^(-1), so k-1 divides k^(1/p)-1 or k^(1/p)+1. Neither is possible (both positive and <k-1). This completes the witness lemma for all n>=2.

## 3. Sufficiency for arbitrary field cosets

Assume n=p^a, p|m, p|q0-1. Let g in G. If the projection of g to <sigma> has order divisible by p then p divides |g| and hence |C_G(g)|. Otherwise its field projection has order e prime to p. We can replace g by a power with exactly the same centralizer so that the projection becomes sigma_e=sigma^(m/e): if it originally is sigma_e^j, choose u=j^(-1) mod e with gcd(u,|g|)=1 by imposing u=1 mod every prime divisor of |g| not dividing e (Chinese remainder theorem). Then g^u generates the same cyclic subgroup and has the desired projection.

Write k=q0^(m/e), so q=k^e and sigma_e is the k-Frobenius. The projective descent sends the H-conjugacy class of g^u to a PGL_n(k)-class y, with identical H-centralizer order. Since p|q0-1, p|k-1. The primary-case lemma gives two alternatives.

1. If p divides |C_(PGL_n(k))(y)| then p divides |C_H(g^u)| and we are done.
2. Otherwise y has a Jordan representative over the prime field, so its PGL_n(k)-class is invariant under every field Frobenius, in particular the restriction of tau=sigma^(m/p). By equivariance, the H-class of g^u is invariant under tau. Thus there is h in H with h tau g^u tau^(-1) h^(-1)=g^u. Consequently h tau is in C_G(g^u), and its projection has order p. This gives p-torsion in the order of the centralizer.

Thus p divides D(G) in every coset, even when the field quotient has mixed order.

## 4. Necessity

Let p be any prime. If p does not divide m, then p cannot be quasi-central. For p different from the characteristic r, take a regular unipotent J with |C_H(J)|=q^(n-1). The quotient of its G-centralizer by its H-centralizer has order dividing m, so p does not divide it. For p=r take a Singer witness (d=n) with projective centralizer T_n prime to r, and again the quotient order divides m.

Now suppose p|m, and either n is not a p-power or p does not divide q0-1. Write m=e p^b with p not dividing e; choose the field coset sigma_e, fixed field k=q0^(p^b). Since k is congruent to q0 modulo p, the witness lemma applies (with f=p^b). Choose its y in PGL_n(k), p-free centralizer and class not fixed by the order-p field Frobenius theta there. The restriction of tau=sigma^(m/p) to k is theta^e, still a generator of order p. Thus the y-class is not fixed by tau. By surjectivity and equivariance of projective descent, choose a semilinear g in H sigma_e with that correspondent. Then p does not divide |C_H(g)|, and the image of C_G(g) in <sigma> cannot have order divisible by p: every subgroup of the cyclic field group of order divisible by p contains tau, which would force H-class invariance under tau. Hence p does not divide |C_G(g)|. This proves necessity.

## 5. Exact multiplicity and conclusion

Only one prime p can satisfy n=p^a since n>=2. If it also satisfies p|m,p|q0-1, choose the degree-d=p cyclic-primary witness in H from Section 2 (without needing its p-free hypothesis). Its projective centralizer has order T_p q^(n-p) and no p-divisible field stabilizer. If p is odd, v_p(T_p)=1 by the binomial expansion around q=1 modulo p. If p=2, m is even and q0 is odd, so q is an odd square, q=1 mod 4, and T_2=q+1 has v_2=1. Therefore this G-centralizer has p-part precisely p, completing the gcd formula.

The theorem both sharpens the complete odd-prime counterexample and exhibits a mechanism that restores full index on enlarging the field group: a p-prime field coset can descend to a subfield without the needed p-th roots of unity. Further open companion scope: proper diagonal subgroups and extensions containing the graph automorphism. This proof is independent of the still-unavailable direct primary 2026 text.
