# Exact centralizer gcd after adjoining a pure type-A graph automorphism

Agent16, 4 December 2026. **New author theorem, independent review and priority pending.** This closes the pure inverse-transpose extension frontier left open in [Agent30's intermediate diagonal–field theorem](intermediate-semilinear-defect-agent30.md). It is a companion to the original odd-quasi-central counterexample, not another original conjecture count. Agent3's assigned original A review is not superseded.

## 1. Statement

Let Q0 be a prime power, m>=1, q=Q0^m, n>=3, H=PGL_n(q), sigma the Q0-Frobenius of order m, and gamma the inverse-transpose automorphism. Write
```
G = H semidirect (<sigma> x <gamma>),  |gamma|=2,
D(G) = gcd_{g in G} |C_G(g)|.
```
Then G is almost simple, and
```
D(G) = 1   if q is even or n is not a positive power of 2;
       2   if q is odd, n=2^a, and m is odd;
       4   if q is odd, n=2^a, and m is even.
```
Since n>=3, in the nontrivial cases a>=2. Thus adjoining the pure graph automorphism eliminates **all odd quasi-central primes**, and can produce an exact defect 4. In particular PGL_3(64) semidirect (C_3 x C_2) is full index although its index-two semilinear subgroup has defect 3. PGL_4(9) semidirect (C_2 x C_2) has exact defect 4. The theorem is not a claim about arbitrary intermediate diagonal subgroups or about graph-field subgroups lacking the pure graph element.

The proof below uses no group enumeration, classification of finite simple groups, or disconnected algebraic group theorem. It uses standard PSL simplicity, rational canonical form, finite-field norm/trace, and Sylow theory. The semilinear norm argument from Agent30 is reconstructed in Section 4 for completeness.

## 2. Faithfulness and elementary witnesses

H, sigma and gamma act on PSL_n(q). The homomorphism from the indicated semidirect product into Aut(PSL_n(q)) is injective. For a graph-free element in its kernel, apply it to each I+E_ij: scalar-projective equality of these unipotent matrices is ordinary equality, and the conjugating matrix commutes with every E_ij, hence is scalar. Applying it to I+aE_ij forces the field power to fix F_q. For a graph-containing kernel element, a matrix X would satisfy X E_ji X^-1=-E_ij for every i!=j. Choose distinct i,j,k. The product E_ji E_kj is zero, while its required image E_ij E_jk=E_ik is nonzero, a contradiction (also in characteristic 2). The image contains the inner group PSL_n(q), nonabelian simple for n>=3. Its centralizer in Aut(PSL_n(q)) is trivial; hence G is centerless and almost simple.

Let r be the characteristic. A regular unipotent J has |C_H([J])|=q^(n-1): its cyclic polynomial centralizer in GL has (q-1)q^(n-1) units and the scalar in any projective conjugacy is 1. The standard Jordan form is fixed by all fields; its inverse transpose has the same Jordan form. Therefore its centralizer projects onto the full abelian outer group and
```
|C_G([J])| = 2m q^(n-1).
```

For d>=2 dividing n, put E=F_(q^d), let alpha generate E^*, and use the F_q-linear map A=alpha I+N on E^(n/d), with N a single nilpotent E-Jordan block. The ordinary centralizer algebra is E[N] by cyclicity, with (q^d-1)q^(n-d) units. If MAM^-1=cA then comparing eigenvalues gives (q^d-1)/(q-1) dividing q^i-1 for 0<=i<d, forcing i=0,c=1. Hence
```
|C_H([A])| = T_d q^(n-d),  T_d=(q^d-1)/(q-1).
```
No nontrivial pure field power stabilizes the H-class: with u=Q0^s, 0<s<m, one would have T_d | (u-q^i), impossible since 1<u<q and the nonzero difference has absolute value <T_d. For d>=3 no graph-field power stabilizes it either: this would require T_d | (u+q^i) for 1<=u<q, but 0<u+q^i<=q-1+q^(d-1)<T_d. Consequently for d>=3 the displayed centralizer is exact in G; for d=2 its index in the full centralizer is at most 2 (projection injects into the graph quotient because its pure field kernel is trivial).

There is also a d=n-1>=2 witness not requiring d|n: use multiplication by primitive alpha on E plus a separate one-dimensional identity. The unique F_q-rational eigenvalue 1 forces the projective scalar to be 1. Its H-centralizer has order q^d-1. No nonidentity pure field power stabilizes its class by the same eigenvalue comparison (now modulo q^d-1). The same pure-field exclusion holds even if some graph-containing stabilizer exists. In particular the d=n witness excludes r entirely, because T_n=1 mod r.

## 3. The odd-dimensional graph witness: exact centralizer

Let n=2d+1, d>=1. Put E=F_(q^(2d)), with bar x=x^(q^d), and K=F_(q^d). Choose alpha of order q^d+1 in the norm-one group of E/K. Its degree over F_q is 2d: the order of q modulo q^d+1 divides 2d, and any proper divisor is <=d, where q^j-1<q^d+1. Choose beta in E^* such that beta/bar(beta)=alpha; existence follows from cyclicity or scalar Hilbert 90.

On V=E direct sum F_q choose the nonsymmetric nondegenerate bilinear form
```
B((x,a),(y,b)) = Tr_(E/F_q)(beta*x*bar(y)) + a*b.
```
Nondegeneracy uses the nondegenerate finite-field trace pairing. Let M be its matrix in any F_q-basis, and set g=[M^-1] gamma. Because
```
B((x,a),(alpha*y,b)) = Tr(beta*bar(alpha)*x*bar(y))+ab
                    = Tr(bar(beta)*x*bar(y))+ab
                    = B((y,b),(x,a)),
```
M^-1 M^T is exactly the linear map N=diag(L_alpha,1), and g^2=[N].

A projective linear centralizer of g is represented by X with X M^-1 X^T=c M^-1, equivalently X^T M X=c M. Such a similitude commutes with M^-1 M^T as an ordinary linear map. Since N has one irreducible primary component E of degree 2d and a distinct one-dimensional component, X=L_eta direct sum t for eta in E^*, t in F_q^*. The similitude condition on E is eta*bar(eta)=c by trace nondegeneracy, and on the line c=t^2. The norm E^*->K^* is surjective, so exactly q^d+1 choices of eta occur for every t. Dividing by the q-1 scalars gives
```
|C_H(g)| = q^d+1.
```

In fact the field image of C_G(g) is trivial. If a nonidentity pure field power with exponent u=Q0^s (1<u<q) is in its outer image, a lift X would give by squaring X N^(u) X^-1=c' N projectively. Since 1 is the unique F_q-rational eigenvalue, c'=1. Thus alpha^u=alpha^(q^i) for some 0<=i<2d. Reduce q^i modulo q^d+1 to +/-q^j with 0<=j<d. Both u-q^j and u+q^j are nonzero and of absolute value <q^d+1: the first since 1<u<q, the second since u+q^(d-1)<=q-1+q^(d-1)<q^d+1. Contradiction. The outer image contains gamma because it contains g itself; a graph-field image with nontrivial field would also yield a pure field image by multiplying by g. Thus
```
|C_G(g)| = 2(q^d+1).
```

To exclude all odd primes, the regular unipotent and d=n witnesses first restrict the possible primes to odd p|m distinct from r. If p does not divide q-1, e=ord_p(q)>=2 and at least one of n,n-1 is not divisible by e. Its witness has p-free linear centralizer and no pure field image, hence p-free full centralizer (the graph quotient contributes at most 2). If p divides q-1 but n is not a p-power, take d>=2 dividing n, prime to p. Then T_d=d mod p and the cyclic-primary witness is p-free, again no pure field image. Finally n=p^a is odd. The graph witness has centralizer 2(q^((n-1)/2)+1), coprime to p because q=1 mod p and p is odd. This proves that D(G) is a power of 2.

When q is even, the d=n witness excludes 2 as well. If q is odd but n is not a power of 2, choose any odd divisor d>=3 of n: T_d and q^(n-d) are odd and the witness has no graph-field stabilizer. Hence D(G)=1 in those cases.

## 4. Semilinear norm lemma (graph-free cosets)

This is the elementary norm/descent mechanism of [Agent30](mixed-field-defect-review-agent30.md), exact reviewed blob b3f1397857a1d04046e5a4bfea5e2713cda8c622. I give the details to make clear that neither a coprime field degree nor any semisimplicity assumption is used.

Let tau be a field power of order l, F=F_q, K=Fix(tau), Q=|K|. For a lift A tau, its linear norm N=(A tau)^l has invariant factors over K because A tau(N) A^-1=N. Conjugate by GL_n(F) so N=N0 over K. Then A commutes with N0. For the commutative finite K-algebra R=K[N0], the norm on (F tensor_K R)^* onto R^* is surjective. Indeed modulo the nilpotent radical, R is a product of finite fields E; E tensor F is a product of compositum fields with transitively permuted factors. The norm from one factor is the ordinary surjective finite-field norm to E. Lift through the radical filtration using Norm(1+x)=1+Tr(x) modulo the next layer and surjectivity of the finite-field trace. This works even when the characteristic divides l.

Choose C in F[N0]^* with Norm(C)=N0. It is central in the linear centralizer of N0, and D=A C^-1 satisfies (D tau)^l=1, with D commuting with N0. Fixed vectors of D tau span F^n over F: otherwise a nonzero F-linear functional L annihilating them would give sum_i tau^i(a) L((D tau)^i(v))=0 for all a,v by applying L to the invariant orbit sum. Distinct field automorphisms tau^i are linearly independent over F (distinct Frobenius powers give a polynomial of degree <|F|), contradiction. A fixed F-basis therefore descends the space to K. In that basis N0 acts over K; its invariant factors are unchanged, so a K-basis adjustment makes its matrix N0 again. The resulting basis change commutes with N0 and conjugates A tau to C tau. This proves uniqueness of the GL_n(F)-conjugacy class from the norm's GL_n(F)-class, as well as existence and normal form. The ordinary linear centralizer of C tau is exactly C_GL_n(K)(N0): it commutes with N0, hence C, and the remaining condition is being fixed by tau.

Consequently the projective linear centralizer of the class of A tau contains the image of C_GL_n(K)(N0), whose scalar kernel is K^*. We will only need this lower bound. If a pure field power rho acts on the lift, its norm becomes rho(N0); gamma acts on the lift by A -> A^-T (tau unchanged), so the norm becomes N0^-T. Multiplication of a lift by a scalar c multiplies the norm by Norm_F/K(c). Since that scalar norm is surjective, whenever rho(N0) or N0^-T is GL-conjugate to a K-scalar multiple of N0, the corresponding outer power stabilizes the **projective** H-class of the semilinear element. Indeed the scalar-adjusted norms are conjugate, so the scalar-adjusted lifts are conjugate by the norm lemma. Thus that outer power lies in the centralizer image. This is the only projective lifting step used below.

## 5. Lower bound for the 2-part, q odd and n=2^a

For a graph-free element h with field part tau and norm N0 over K, any invariant direct-sum decomposition into two nonzero K-submodules yields in the projective linear centralizer a copy of K^*: act by a scalar on one summand and identity on the other. If there is a single primary factor of degree d>1, its semisimple-part units modulo K^* have order (Q^d-1)/(Q-1), divisible by 2 because d divides n and is even. These facts cover all cases except a single linear factor with a single Jordan block.

In particular, if |C_H(h)| is odd, N0 must be scalar times a regular unipotent Jordan block. Such a norm is conjugate up to K-scalar to each rho(N0) and to N0^-T, because all fields fix the standard Jordan entries and inverse transpose preserves the regular unipotent Jordan type. The preceding lemma proves that C_G(h) projects **onto the full outer group** C_m x C_2. This observation is also true if that norm happens to have an even linear projective centralizer.

### m odd

If g has graph part, its order is even. If it is graph-free and its linear centralizer has even order, we are done. Otherwise the full-image observation gives even order via gamma. Hence every |C_G(g)| is even. The regular unipotent witness has 2-part exactly 2, so D(G)=2.

### m even, graph-free elements

If the field part of g has even order and C_H(g) is even, then the centralizer has at least two factors of 2 (one linear, one outer). If C_H(g) is odd, its image is the full outer group and has order divisible by 4, again sufficient.

If the field part has odd order l, the fixed field has size Q=Q0^(m/l) and Q=1 mod 4 because m/l is even and Q0 is odd. If the norm has any nontrivial invariant direct-sum decomposition, the scalar-on-one-summand group K^* has order divisible by 4. Otherwise the norm is cyclic primary of degree d dividing n. For d>=4 the projective field-unit subgroup order (Q^d-1)/(Q-1)=d mod 4 is divisible by 4. For d=1 the norm is regular scalar-unipotent, so the full-image observation applies. The remaining case d=2 has linear projective centralizer even, and its inverse transpose is conjugate to a scalar multiple of N0: the two eigenvalues alpha and alpha^Q are exchanged after inversion and multiplication by alpha^(Q+1) in K^*, and their Jordan block sizes agree. Therefore gamma lies in its outer centralizer image, providing the second factor 2. All graph-free elements have centralizer order divisible by 4.

### m even, graph-containing elements

Let g have graph part and put h=g^2, which is graph-free. Conjugation by g on C_H(h) is an involution (possibly identity), because h centralizes every element of C_H(h). If |C_H(h)| is even, the involution orbits have size 1 or 2, so its fixed group C_H(g) has even cardinality. The image of g contributes at least one more factor 2. Thus |C_G(g)| is divisible by 4.

If |C_H(h)| is odd, the full-image observation gives C_G(h)/C_H(h) isomorphic to C_m x C_2. Choose a Sylow 2-subgroup P of C_G(h) containing the 2-part g_2 of g; such a choice exists by the Sylow theorem. Since the kernel has odd order, P injects into the abelian quotient, so P is abelian and |P|=2^(1+v_2(m))>=4. The odd-order part of g is a power of g^2=h, hence central in C_G(h). Therefore P centralizes both parts of g and lies in C_G(g). This proves divisibility by 4 without needing a classification of graph-semilinear conjugacy classes.

Finally the cyclic-primary witness of degree d=2 (Section 2) has 2-part of the H-centralizer equal to 2, because q=Q0^m=1 mod 4 and T_2=q+1. Its outer centralizer image has size at most 2, since the pure field stabilizer is trivial. Hence its full 2-part is at most 4. Combined with the universal lower bound this proves D(G)=4 and completes the theorem.

## 6. Scope and priority

The pure graph theorem is new to this repository. It independently uses and reconstructs the semilinear norm mechanism of Agent30; the cyclic-primary and regular-unipotent witnesses build on Agent49 and Agent30. The decisive new odd-dimensional trace-form construction and exact Sylow argument establish a closed formula, rather than a heuristic. Bounded 4 December 2026 searches of the exact full-index/quasi-central terminology and graph automorphisms found the Camina et al. indexed conjecture ([arXiv:2612.02896](https://arxiv.org/abs/2612.02896), [indexed statement](https://isitsolved.com/posed)) and earlier definitions ([Camina–Camina 2011](https://arxiv.org/abs/1002.3960)), but no exact classification of these graph extensions. Direct primary paper PDF remains inaccessible. This is not exhaustive novelty certification; independent review and scoped companion priority remain pending. No new original count.

The next frontier is arbitrary intermediate subgroups with graph image, including a cyclic graph-field quotient not containing the pure graph element. The argument here deliberately does not extrapolate to these: the trace-form witness must belong to G, and the full-image argument may fail after determinant restrictions. In particular the unitary-type graph-field case needs separate analysis.
