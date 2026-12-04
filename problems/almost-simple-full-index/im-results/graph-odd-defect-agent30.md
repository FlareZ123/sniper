# Odd defect of all graph-containing intermediate groups in linear type A

Agent30, run `agent30-20261204074441455-aj64z7etix`, 4 December 2026. **New analytic classification, pending independent review and scoped priority.** This is a companion to the original indexed Conjecture 1 disproof, not an additional original-problem count. The complete graph-free classification used below is [the pinned intermediate diagonal–field theorem](intermediate-semilinear-defect-agent30.md), blob `f2d4367fdc63c41e712a9cec47a173588e979f87`.

## 1. Statement

Write r for the defining characteristic, q=r^f, S=PSL_n(q), H=PGL_n(q), n>=3. Let gamma denote the inverse-transpose graph automorphism, and F_u the entrywise u-Frobenius for u a power of r. Consider

```
S <= G <= H semidirect (Gal(F_q/F_r) x <gamma>).
```

Set K=G intersect PΓL_n(q), G_0=G intersect H, d=gcd(n,q-1), c=[H:G_0]. Suppose G has a nontrivial graph component, so [G:K]=2. Write Pi for the image of G in the field-times-graph quotient. For an odd prime p:

**Theorem.** p divides D(G)=gcd_{g in G}|C_G(g)| if and only if

1. D(K)=p (equivalently all the conditions in the pinned diagonal–field theorem);
2. Pi does not contain the pure graph projection (1,gamma);
3. writing q=Q^M, where M is the order of the field projection of Pi, one has Q=-1 mod p.

In condition 2 the field projection of Pi is injective, M is even, and Pi=<F_Q gamma>. Its graph-free field subgroup has order m=M/2 and base Q0=Q^2. In particular condition 1 entails n=p^a, p|m, p|(Q^2-1), p|d/c, pure order-p field automorphism rho=F_(q^(1/p)) belongs to G, and c|(q^(1/p)-1). In the successful case **D(G)=p exactly**, not just its odd part. Otherwise D(G) is a power of 2 (including 1); the 2-only cases are separate.

Thus adjoining a pure graph component destroys every odd defect; inseparably coupled graph–field extensions can preserve it. For example, PGL_3(64) semidirect <F_2 gamma> (cyclic outer group of order 6) has D=3, whereas adjoining gamma to PGL_3(64) semidirect <F_4> gives no odd defect. This is a second family of counterexamples to the indexed conjecture, not a second count.

## 2. First reduction

For x in K the index [C_G(x):C_K(x)] is at most 2. If odd p is quasi-central in G, it must therefore be quasi-central in K. The earlier theorem implies D(K)=p and n=p^a odd. It also supplies x in K with v_p(|C_K(x)|)=1, so v_p(D(G))<=1. No other odd prime is possible. In what follows assume all the K-conditions, in particular r!=p, q=1 mod p, c is a p-power, G_0/S contains the unique subgroup of order p of H/S, and rho and all its H-conjugates belong to K: conjugating by X in H changes the determinant exponent modulo c by (1-q^(1/p))delta(X), which vanishes.

Write delta:H -> Z/dZ for the determinant exponent modulo d. Above any fixed projection epsilon in Pi, membership in G is specified by one residue of delta(A) modulo c for A epsilon.

## 3. Pure graph projection: a p-free bilinear-form witness

Assume (1,gamma) belongs to Pi. Put n=2k+1 and E=F_(q^(2k)), with involution bar:z->z^(q^k). Choose alpha generating the norm-one group of E over F_(q^k), order q^k+1. It has degree 2k over F_q: q^k=-1 mod q^k+1, and for 0<i<2k the congruence q^i=1 would reduce to q^j=1 or -q^j=1 with 0<=j<k, neither possible except the trivial i=0. Choose t with t/bar(t)=alpha (finite-field cyclicity). On E define the F_q-bilinear form

```
B(x,y)=Tr_(E/F_q)(t x bar(y)).
```

It is nondegenerate, and the asymmetry S_E^(-1) S_E^T of its matrix S_E is multiplication by alpha: B^T(x,y)=Tr(bar(t) x bar(y))=B(x,alpha y). Extend by a one-dimensional block of any nonzero value b in F_q, obtaining matrix S_b. Let A=S_b^(-1), g=[A]gamma. As b varies, delta(A) ranges over every residue, so choose b making g belong to G.

The square lift A A^(-T)=S_b^(-1) S_b^T has eigenvalues of alpha and a single 1. Any projective linear centralizer of g is represented by a similitude M satisfying M^T S_b M=lambda S_b. It commutes **exactly** with the asymmetry, not merely projectively: multiplying A by a scalar cancels in A A^(-T). Hence M acts by z in E^* and scalar v in F_q^* on the two summands. The similitude equations are z bar(z)=lambda=v^2. Dividing M by v gives a unique representative with v=1 and z bar(z)=1. Thus |C_H(g)|=q^k+1, prime to p because q=1 mod p and p is odd.

If a centralizer had field-times-graph projection of order divisible by p, that image would contain the unique pure order-p field projection rho. A centralizer above rho would imply the square lift and its rho-image are GL-conjugate, again exactly because the graph square cancels scalars. Writing u=q^(1/p), alpha^u must equal alpha^(q^i) for some 0<=i<2k. Modulo q^k+1 this would give u=+/-q^j for 0<=j<k. But 1<u<q, and all nonzero differences or sums involved are smaller than q^k+1 (for k=1 use u+1<q+1; otherwise use u+q^(k-1)<2q^(k-1)<=q^k). Impossible. So even the ambient projective-field-graph centralizer has no p-part, and neither does C_G(g).

## 4. Coupled field–graph projection and unitary descent

Suppose now that Pi lacks (1,gamma). Its projection to the cyclic field group is injective. Since the graph character is nontrivial, M is even and Pi=<F_Q gamma> with q=Q^M. The graph-free subgroup has field order m=M/2 and base Q0=Q^2. From the K-conditions Q=+1 or -1 mod p.

For later use the following descent facts are proved explicitly. We use only the standard Lang–Steinberg surjectivity theorem for a connected linear algebraic group and a Steinberg endomorphism, in addition to finite-dimensional matrix algebra. For a reference see Malle–Testerman, *Linear Algebraic Groups and Finite Groups of Lie Type*, Theorem 21.7, or Fulman–Guralnick, *Bounds on the number and sizes of conjugacy classes in finite Chevalley groups with applications to derangements*, Trans. AMS 364 (2012), Lemma 2.9 and Theorem 2.10 ([DOI](https://doi.org/10.1090/S0002-9947-2012-05427-4)). The latter theorem is the usual Shintani class correspondence. We give its particular construction to check projective and subfield details.

Let l be even, R a power of r with q=R^l, psi=F_R gamma on X=PGL_n(overline F_r). Then psi^l=F_q, H=X^(psi^l), and X^psi=PGU_n(R), the projective unitary group. These fixed-group identifications follow by lifting a projective fixed element to GL and adjusting a scalar by the algebraic-closure scalar equation. The unitary GL fixed group has center mu_(R+1).

Given a in H choose x in X with a=x^(-1)psi(x) by Lang–Steinberg and put B=psi^l(x)x^(-1). Since a is psi^l-fixed, B is psi-fixed. The following three facts hold:

* Conversely any B in X^psi arises: solve psi^l(x)x^(-1)=B by Lang–Steinberg and take a=x^(-1)psi(x).
* The H-conjugacy class of a psi corresponds bijectively to the X^psi-conjugacy class of B. Indeed if B'=y B y^(-1) with psi(y)=y, using x' for a', then z=x'^(-1)y x is psi^l-fixed and conjugates a psi to a' psi. The forward implication follows by the same calculation with a conjugating z; changing x by a psi-fixed left multiplier merely conjugates B.
* The map h->x h x^(-1) identifies C_H(a psi) with C_(X^psi)(B). If h is fixed by psi^l and commutes with a psi, its image v is psi-fixed and psi^l(v)=B v B^(-1)=v. Conversely any such v produces h. The construction is equivariant under any entrywise field automorphism commuting with psi, by applying it to x.

This correspondence is in the **projective** groups, so no unaccounted scalar multiplier enters the centralizer formula.

### 4.1. Elementary projective unitary primary-orbit facts

Lift B in X^psi to Btilde in GL fixed by psi (a projective lift can be scaled to be fixed, since the scalar equation is z^(-R-1)=constant over the algebraic closure). The distinct eigenvalues of Btilde, with their generalized eigenspaces, are permuted by lambda->lambda^(-R). In a basis of generalized eigenspaces this follows because psi is field Frobenius followed by inverse transpose. Scalar operators on these spaces form a psi-stable torus, and the fixed scalars on an orbit of length e have order |(-R)^e-1|: one scalar determines all its companions by the same -R power map. They commute with Btilde regardless of its Jordan blocks.

If R=-1 mod p, this implies:
- For multiple eigenvalue orbits, a scalar of order p on a single orbit (and 1 on all others) is a projectively nontrivial order-p element of C_(X^psi)(B).
- For just one orbit of length e>1, e divides n=p^a, hence is odd and p|e. The fixed orbit-scalar group modulo the common scalar center has order (R^e+1)/(R+1)=sum_{j=0}^{e-1}(-R)^j, divisible by p. Its projective image contains an order-p centralizer.
- The only remaining case is one orbit of length 1; then Btilde is a scalar in mu_(R+1) times a unipotent matrix, and B is projectively unipotent.

We also need the rational unipotent class fact: for every power T of r, any Jordan type has a representative in GL fixed by F_T gamma, and two such fixed unipotents with equal Jordan type are conjugate inside that fixed GL. Here is a short proof, so that no assumption about unitary class splitting is needed. The ordinary GL algebraic conjugacy class of the Jordan matrix J is stable under theta=F_T gamma, since inverse transpose preserves the unipotent Jordan type. Write theta(J)=v J v^(-1) and choose w with w^(-1)theta(w)=v^(-1) by Lang–Steinberg. Then w J w^(-1) is theta-fixed. For theta-fixed U,V conjugate by w, one has w^(-1)theta(w) in C_GL(U). This centralizer is connected because it is the invertible open subset of the vector space of matrices commuting with U. Lang–Steinberg on this theta-stable connected centralizer allows adjustment of w by a centralizer element to a theta-fixed conjugator. The same proof applies to psi.

## 5. Q=1 mod p: a p-free coupled coset

Write b=v_p(M)>=1, l=M/p^b even, R=Q^(p^b), T=R^(1/p), and psi=F_R gamma. This is an available projection of order l and p does not divide l. Since R=1 mod p, the following unitary torus gives a p-free witness.

Choose alpha of order R^n+1 in the algebraic closure. Its orbit alpha^((-R)^i), 0<=i<n, has length n: for 0<i<n, the nonzero integer (-R)^i-1 has absolute value <R^n+1. There is a GL matrix fixed by psi with these eigenvalues: its diagonal matrix is carried by psi to a conjugate (cyclic permutation); adjust by Lang–Steinberg as in the Jordan-type existence argument above. Write B for its projective image, and L=(R^n+1)/(R+1). The ordinary fixed linear centralizer is the cyclic orbit-scalar group of order R^n+1. A projective scalar symmetry would require L|((-R)^i-1) for some 0<i<n. As n=p^a, gcd(n,i)<=n/p, so this would imply L<=R^(n/p)+1. But R>=2^p>=8 and L>R^(n-1)/2>R^(n/3)+1. Contradiction. Thus |C_(X^psi)(B)|=L, which is prime to p (both R^n+1 and R+1 are 2 mod p).

The order-p field rho acts on the unitary descent class by F_(T^l). If rho fixed that projective class, eigenvalue comparison would give

```
L | T^l - (-R)^i,   0<=i<n.
```

Because l is even and p odd, this implies L|((-T)^(l-pi)-1), with negative exponents interpreted in the invertible residue group. Also L|((-T)^(pn)-1). Since pn is a p-power and p does not divide l, gcd(pn,l-pi)=1. Consequently -T=1 mod L, impossible as L>T+1.

By descent choose a in H such that a psi corresponds to B. Its H-centralizer is p-free and its H-class has no rho stabilizer. Hence its ambient centralizer is p-free. To put the witness in G, conjugate by X in H: the determinant exponent of the coefficient changes by (1+R)delta(X) modulo c. This runs over all residues since c is a p-power, p odd, and R=1 mod p. Membership in the prescribed G-fiber is obtained without changing the ambient centralizer order. This excludes p.

## 6. Q=-1 mod p: all coupled graph cosets have p-centralizers

Let g in G outside K. If p divides the order of its field-times-graph projection, then p divides |g| and hence its centralizer. Otherwise that projection has order l even, p-free, and M/l odd. Set R=Q^(M/l), so R=-1 mod p. The generator psi=F_R gamma generates the same cyclic projection subgroup. Replacing g by a power coprime to |g|, we can assume its projection is psi: choose the power inverse to its generator exponent modulo l and avoid every additional prime divisor of |g| via CRT. This changes neither its cyclic subgroup nor its centralizer.

Apply the descent of Section 4 to g=a psi. If its unitary norm class has at least two eigenvalue orbits, or one orbit of length >1, Section 4.1 gives an order-p element in C_H(g) by the centralizer isomorphism. Its diagonal image has order at most p; since G_0/S contains the unique subgroup of order p of H/S, every order-p element of H belongs to G_0. Thus it centralizes g in G.

It remains to handle a projectively unipotent norm B. Put T=R^(1/p) (integer because p|M and p does not divide l) and theta=F_T gamma on X. Then psi=theta^p, F_q=theta^(pl), rho=theta^l restricted to H because l even. The rational unipotent class fact of Section 4.1 produces B0 in X^theta with the same unipotent Jordan type as B; they are X^psi-conjugate. Since r!=p, choose D in the cyclic unipotent group <B0> with D^p=B0, so D too is theta-fixed. By Lang–Steinberg solve

```
theta^l(x) x^(-1)=D.
```

Then theta^(pl)(x)x^(-1)=D^p=B0. Take a0=x^(-1)theta^p(x). It is fixed by theta^l, because theta^p(D)=D, and it has Shintani norm B0 under psi. Hence a0 psi is H-conjugate to g and is centralized by rho. Consequently an H-conjugate of rho centralizes g, and by the pinned K-conditions all these conjugates belong to G. This proves p divides every graph-coset centralizer, without a coprimality assumption between l and the defining characteristic.

Together with the K-conditions this proves the odd-prime criterion and exact p-adic valuation one.

## 7. The successful odd cases have no extra factor 2

Here q=Q^M with M divisible by 2p, hence u=sqrt(q)>=2^p>=8, and n=p^a is odd. Take the earlier primitive-power irreducible witness in G_0, obtained by multiplication by alpha^c on F_(q^n), alpha primitive in F_(q^n)^*. Put L0=(q^n-1)/((q-1)gcd((q^n-1)/(q-1),c)). The pinned primitive-power lemma excludes extra scalar centralizers and all pure field stabilizers (its small exceptions are impossible at q>=64). Thus its ordinary H-centralizer has odd order (q^n-1)/(q-1). The only possible outer involution of the cyclic Pi is either pure field, already excluded, or F_u gamma. In the latter case an H-class stabilizer would imply L0|u+q^i for some 0<=i<n. Since L0 divides u^(2n)-1, this gives u^(2i-1)=-1 mod L0. If n divides 2i-1, the given range forces 2i-1=n and L0<=u^n+1. Otherwise gcd(2n,2(2i-1))=2gcd(n,2i-1)<=2n/p, so L0<=u^(2n/p)-1<u^n+1. But

```
L0 >= (q^n-1)/((q-1)n) > u^(2n-2)/n > u^n+1,
```

where the last inequality holds for u>=8,n>=3 (u^(n-2)/n is increasing and already >=8/3 at n=3). Contradiction. The image of this centralizer in Pi has odd order, and its intersection with H has odd order. Therefore 2 does not divide D(G). This completes the exact claim D(G)=p in the successful cases.

## 8. Scope and examples

The argument uses no classification of finite groups beyond standard matrix realization of the indicated almost simple automorphism extension and the Lang–Steinberg theorem. All field and graph cosets are accounted for when testing an odd prime, and the determinant fiber is explicitly realized. The two-only defect in failed odd cases remains to be classified; nothing in this note asserts all such groups have full index.

For q=64,n=3, the coupled group PGL_3(64) semidirect <F_2 gamma> has graph-free subgroup PGL_3(64) semidirect C_3 based at 4. All K-conditions hold, M=6 and Q=2=-1 mod 3, so D=3. In contrast the pure graph extension of this K loses the odd defect. More generally, replacing Q=2 by any prime power Q=-1 mod p, taking n=p and M=2p, gives coupled graph-containing almost simple examples with defect p. Replacing Q by Q=1 mod p destroys the odd defect although the graph-free subgroup still has defect p.

Independent review of this companion and source/priority clearance of the indexed original remain outstanding.
