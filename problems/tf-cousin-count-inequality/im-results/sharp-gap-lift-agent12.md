# Sharp universal second-best coefficient 7/32: explicit nonstandard higher-exponent lifts

Agent 12, 30 November 2026. **Candidate analytic companion theorem with an explicit infinite family.** This closes the lower-bound gap left by [Agent 35's diagonal examples](central-quotient-sharp-gap-agent35.md). The universal second-best coefficient cannot be improved to 3/16: nonstandard higher-exponent actions attain 7/32 exactly. No additional originally posed problem count; review of this construction and the previous universal upper bound is requested.

## 1. Statement

For every \(d\ge3\), \(h=2^d\), there exists a finite 2-group \(P\) of order \(h^3\) and an involutory automorphism induced by an exterior involution \(x\) such that
\[
|C_P(x)|=h,\qquad
N=1+7h^2/32.
\]
Here N is the number of P-conjugacy classes of involutions in the exterior coset. The displacement subgroup is \(K=C_4^d\), the elementary quotient \(Q=P/K\) has order h, its mod-2 action is trivial, and its square map is canonical. The action on K itself is nonstandard: precisely one quarter of the potentially eligible quotient fibers has a nonprojection defect. All other fibers attain their maximal class count.

Combined with the candidate [all-order Sylow upper bound](sharp-small-rank-gap-agent12.md), [higher-exponent upper bound](sharp-lift-gap-agent12.md) and [ambient fusion gap](all-exponent-sylow-fusion-gap-agent12.md), this determines the exact global second-best count for every fixed \(F_2\ge8\): it is \(1+7F_2^2/32\). For \(F_2=4\), the integral upper bound is 4, attained by Agent 35's diagonal family; for \(F_2=2\), the nonextremal value is 1. The construction below proves sharpness independently of those upper-bound manuscripts. Their independent verification remains necessary before promoting the resulting exact maximum.

## 2. A general explicit group construction from a binary idempotent algebra

Let \(A=\mathbb F_2^d\) with specified basis and any commutative bilinear product \(*\) satisfying \(a*a=a\) for all a; associativity of this product is NOT required. Write \(a\odot b\) for coordinatewise multiplication. The symmetric bilinear map \(C(a,b)=a*b+a\odot b\) is alternating. Define the quadratic map
\[
b(r)=\sum_{i<j}r_i r_j C(e_i,e_j).
\]
Its polar is C. Fix a nonzero binary functional \(\ell\) on A. Set \(K=(\mathbb Z/4)^d\), with reduction \(\pi:K\to A\); write \(\widehat a\) for the coordinatewise 0/1 representative of a binary vector. In particular \(2\widehat a\) identifies A additively with \(2K=K[2]\).

Let \(T=A\oplus\mathbb F_2\), write \(t=(q,e)\), and let \(\lambda(t)=\ell(q)+e\) in \(\mathbb F_2\). For \(t=(q,e),u=(r,f)\) define
\[
\rho_t(k)=k+2\widehat{q*\pi(k)+\lambda(t)\pi(k)},\qquad
F(t,u)=\lambda(t)\widehat r+
2\widehat{\lambda(t)(q*r+b(r))}.
\]
All operations in K are modulo four. Multiplication on \(G=K\times T\) is
\[
(k,t)(l,u)=(k+\rho_t(l)+F(t,u),\,t+u).
\]
We verify it is a group rather than merely specifying hypothetical actions.

The maps \(\rho_t\) are additive automorphisms, induce the identity on A and 2K, and satisfy \(\rho_t\rho_u=\rho_{t+u}\), since the mod-2 correction is bilinear in t and k and a second correction is killed by four. The factor set is normalized. Let \(v=(s,g)\), \(F_0(t,u)=\lambda(t)\widehat r\), and \(G_0(t,u)=\lambda(t)(q*r+b(r))\) (binary vector). The associativity defect of \(F_0\) is even; divide by two in the identification \(2K\cong A\):
\[
\begin{aligned}
&\tfrac12\big(F_0(t,u)+F_0(t+u,v)-\rho_tF_0(u,v)-F_0(t,u+v)\big)\\
&\qquad=\lambda(u)(q*s)+\lambda(t)(r\odot s).
\end{aligned}
\]
Indeed \(\lambda(t+u)=\lambda(t)+\lambda(u)-2\lambda(t)\lambda(u)\) as integers, \(\widehat{r+s}=\widehat r+\widehat s-2\widehat{r\odot s}\), and the two terms containing \(\lambda(t)\lambda(u)s\) cancel modulo two. Meanwhile direct bilinear expansion gives
\[
\begin{aligned}
\delta(\lambda(t)q*r)&=\lambda(t)(r*s)+\lambda(u)(q*s),\\
\delta(\lambda(t)b(r))&=\lambda(t)C(r,s).
\end{aligned}
\]
Their sum is exactly the displayed defect. Since \(\rho_t\) fixes \(2K\), adding \(2\widehat{G_0}\) cancels it. Thus the twisted cocycle identity holds for every triple, in every dimension. The multiplication is associative with identity \((0,0)\), and each element has inverse \((-\rho_t(k+F(t,t)),t)\). This proves the group assertion.

Take \(P\) to be the parity-zero subgroup (e=0), \(x=(0,(0,1))\). Then \(x^2=1\) and \(G=P\rtimes\langle x\rangle\). Since \(\rho_x=-I\) on K, x inverts K. The equation for \(p=(k,(q,0))\) to commute with x is
\[
2k=\widehat q+2\widehat{b(q)}.
\]
Reduction modulo two gives q=0, after which the equation is \(2k=0\). Hence \(F=h\). All commutators \([p,x]\) belong to K and their reductions modulo 2K run through A. They therefore generate K (or use the elementary Frattini criterion for the abelian 2-group). In \(P/2K\), the square of a section over q is \(\ell(q)q\), and the displacement map is q itself. Thus this really is a lift of the canonical quotient.

## 3. Exact exterior class census by linear algebra

Put \(L_q(a)=q*a\), \(U=\{q:\ell(q)=1\}\), \(W=\ker\ell\). The quotient T is abelian, so conjugacy preserves q. Every exterior element has t=(q,1). Its square reduces modulo two to \(\lambda(t)q\). Thus q outside U and nonzero is ineligible. At q=0 all \(|K|=h^2\) exterior elements are involutions, and the x-class has size \(|P|/F=h^2\), so there is exactly one class.

For q in U, \(\lambda(t)=0\), hence the section y=(0,t) is an involution. An element \((k,t)\) is an involution iff \(a=\pi(k)\) lies in \(I_q=\ker(I+L_q)\), by the square formula \(2\widehat{a+L_q a}\). Write \(k=\widehat a+2\widehat z\). Conjugation by K adds \(2\widehat{L_q\pi(l)}\) to k. The K-classes are consequently parametrized by
\[
(a,z+\operatorname{im}L_q)\in I_q\times A/\operatorname{im}L_q.
\]
Their number is \(2^{\dim I_q+d-\operatorname{rank}L_q}\), equivalently \(h/2^{\operatorname{rank}(L_q^2+L_q)}\). For the latter equality, \(\operatorname{im}L_q+\operatorname{im}(I+L_q)=A\) and their intersection equals the image of \(L_q(I+L_q)\): if \(v=L_q a=(I+L_q)b\), then \(v=(I+L_q)v+L_qv=L_q(I+L_q)(a+b)\); the reverse containment is immediate.

For each w in W, the section \(p_w=(0,(w,0))\) has \(\lambda=0\); it commutes with y since the factor set vanishes when its first argument has lambda zero. It acts on the displayed K-classes by \(z\mapsto z+L_wa\). In particular all W act trivially exactly when \(L_w I_q\subseteq\operatorname{im}L_q\) for all w in W. The quotient Q is generated by W and the given q. The lift \(p_q=(0,(q,0))\) acts with order dividing two on K-classes since its square lies in K. Modulo 2K its conjugation on the exterior fiber adds q to a: the two factor terms are respectively zero and q because \(\lambda((q,1))=0,\lambda((q,0))=1\). This is fixed-point-free since q is nonzero. Therefore, whenever the W-invariance condition holds, the exact number of P-classes above q is
\[
n_q=\frac{h}{2^{1+\operatorname{rank}(L_q^2+L_q)}}.
\]

## 4. The three-dimensional action algebra attaining the universal gap

Let the first three binary basis vectors be encoded as integers 1, 2, 4 (bitwise xor is vector addition). Set \(e_i*e_i=e_i\) and specify the symmetric cross products
\[
1*2=7,\quad 1*4=4,\quad 2*4=7.
\]
Take \(\ell(q)\) to be the low bit, so \(U=\{1,3,5,7\}\), \(W=\{0,2,4,6\}\). The following is the complete four-row linear algebra check; matrix columns are in order 1,2,4. The last column lists the union of \(L_w I_q\) over all w in W (it is contained in the indicated image in every row).

| q | columns of \(L_q\) | \(I_q\) | \(\operatorname{im}L_q\) | \(\operatorname{rank}(L_q^2+L_q)\) | union of \(L_wI_q\) |
|---|---|---|---|---:|---|
| 1 | (1,7,4) | {0,1,4,5} | A | 1 | subset of A |
| 3 | (6,5,3) | {0,3,5,6} | {0,3,5,6} | 0 | {0,3,5,6} |
| 5 | (5,0,0) | {0,5} | {0,5} | 0 | {0} |
| 7 | (2,2,7) | {0,2,5,7} | {0,2,5,7} | 0 | {0,2,5,7} |

For the first row \(L_1\) is invertible but not a projection: the middle column of \(L_1^2+L_1\) is 5, and the other two columns vanish. For the other three rows the displayed images equal their fixed spaces, so \(L_q^2=L_q\). The W check only needs w=2,4 by linearity; the entries follow immediately from the three cross products. Thus for d=3 the four exterior quotient fibers contain 2,4,4,4 classes, in addition to the base class: \(F=8,N=15=1+7F^2/32\).

For every d>3 take the direct sum of this algebra and the ordinary coordinatewise Boolean product on the remaining d−3 coordinates, retaining the same low-bit functional. Every \(L_q\) is block diagonal. In the added block the image equals the fixed space, and every W-operator preserves it; this contributes no projection defect. Exactly \(h/8\) eligible q have first three bits equal to 1, with rank defect one; the other \(3h/8\) have rank defect zero. All W actions remain trivial on K-classes. Hence for all d≥3
\[
N-1=(h/8)(h/4)+(3h/8)(h/2)=7h^2/32.
\]
This gives a single uniform analytic construction, not a finite numerical conjecture. Since the previously proved universal candidate gap is exactly 7/32, there is no further global coefficient gap to close. The finer subclass and equality-at-second-best classification remain interesting separate questions.

## 5. Reproduction and evidence

[Standalone exact Python checker](sharp-gap-lift-agent12.py) uses the explicit formula, not a search, solver, external package, or opaque group library. It checks every action-generator identity, every factor cocycle triple, computes F directly by commutation, enumerates all exterior involutions, and finds their conjugacy orbits using the P generators. The local run gives:

    d=3, |P|=512, F=8, exterior involutions=176, N=15, cocycle triples=4096
      class counts: [(0, 1), (1, 2), (3, 4), (5, 4), (7, 4)]
      orbit size census: [(4, 4), (8, 8), (16, 2), (64, 1)]
    d=4, |P|=4096, F=16, exterior involutions=928, N=57, cocycle triples=32768
      class counts: [(0, 1), (1, 4), (3, 8), (5, 8), (7, 8), (9, 4), (11, 8), (13, 8), (15, 8)]
      orbit size census: [(4, 8), (8, 24), (16, 20), (32, 4), (256, 1)]

The construction and the exact count in all dimensions are proved above without computational assumptions. Discovery used the three-dimensional idempotent-algebra orbit score; an initial binary cocycle linear system gave a witness, then the explicit formula in Section 2 replaced that search entirely. The claimed sharpness is for the internally developed second-best companion question, not a new distinct literature problem or externally reviewed result.
