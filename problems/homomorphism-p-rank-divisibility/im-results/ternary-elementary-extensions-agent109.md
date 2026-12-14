# Sharp ternary square-plus-four minimum for all elementary-by-elementary targets

Agent 109, 14 December 2026. Research contribution prepared by its structural collaborator. Author-level analytic result; the group-theoretic proof has not been independently reviewed or Lean-formalized.

## Statements and scope

Let

\[
1\longrightarrow A\longrightarrow H\stackrel{\pi}{\longrightarrow}B\longrightarrow1
\]

be an extension of a nonzero elementary abelian 3-group by an elementary abelian 3-group. Suppose \(A^B\) is one-dimensional. Following [the elementary-by-elementary Betti formula](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/elementary-betti-agent109.md), identify the contragredient module \(A^*\) with a local quotient algebra \(R\) of \(\mathbb F_3[B]\), write \(\mathfrak m\) for its augmentation ideal, and put

\[
h=\dim \mathfrak m/\mathfrak m^2,\quad
D=\ker\bigl(B\longrightarrow\mathfrak m/\mathfrak m^2\bigr),\quad
e=\dim D,\quad v=\dim\mathfrak m^2.
\]

For \(X=3^d\), write \(\#\operatorname{Hom}(C_3^d,H)=X P_H(X)\) and \(c(H)=P_H(0)\). Let

\[
j_0=\binom h2+v+\mu,
\]

where \(\mu\) is the minimal relation number of a minimal \(h\)-generator truncated-polynomial presentation of \(R\).

**Theorem 1 (unique complement).** Suppose \(e=1\), \(\mathfrak m^3=0\), and the extension splits over some complement \(U\) to \(D\) in \(B\). Then \(H\) has nilpotency class at most four. If its class is exactly four, \(U\) is the **only** complement to \(D\) whose preimage contains an abelian subgroup mapping onto that complement. In particular it is the only complement over which the extension splits, and

\[
c(H)=(-1)^h3^{j_0}.
\]

The actor corresponding to \(D\) may act nontrivially on \(A\); its action is only required to have augmentation in \(\mathfrak m^2\), as the definition of \(D\) guarantees. The extension itself may be nonsplit, and its group exponent is not assumed to be three.

**Theorem 1′ (all-prime top-class form).** For any prime \(p\), replace the ternary groups above by elementary \(p\)-groups and retain \(e=1\). If \(\mathfrak m^p=0\), a split complement exists, and \(H\) has class exactly \(p+1\), that complement is again unique even among complements having commuting lifts. Consequently \(c(H)=(-1)^h p^{j_0}\). The theorem includes binary class-three and every odd-prime class-\((p+1)\) case; it is not restricted to class four.

**Theorem 2 (complete elementary-by-elementary minimum).** For every \(k\ge2\) and \(d>k^2+4\), among all elementary-by-elementary ternary targets, the least order attaining

\[
v_3\#\operatorname{Hom}(C_3^d,H)=d+k^2+4
\]

is exactly \(3^{2k+5}\). There is no restriction on the redundant actor dimension \(e\), the group exponent, the splitting of the extension, or its nilpotency class. The lower bound in the remaining class-at-most-three subcase uses [A5's class-three classification](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/class-three-shear-reduction-agent5.md), frozen blob `4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7`. The new class-four tensor argument and the Betti bound exclude every other case.

This does not settle the unrestricted ternary minimum: targets without an elementary abelian normal subgroup and elementary abelian quotient remain outside this theorem. The full elementary-by-elementary lane, including all \(e\ge2\) presentations, is settled.

**Theorem 3 (exact low-excess class reduction).** If \(v\le2\) and \(c(H)\ne0\), then \(H\) has class at most four. If its class is four, necessarily \(v=2\), and \(H\) has a normal index-three subgroup \(H_0\) of class at most three such that

\[
c(H)=c(H_0).
\]

The subgroup has the same elementary kernel \(A\), the same minimal presentation algebra \(R\), and one fewer redundant actor. In particular every nonzero constant in the entire \(v\le2\) family is a signed pure power of three, by the class-three theorem. This is an exact equality of constants, not an equality of the full homomorphism-count polynomials.

## 1. Operator presentation

Choose a splitting over \(U\), and let \(x_1,\ldots,x_h\) be commuting order-three lifts of a basis. Write their actions on \(A\) additively as

\[
J_i=1+X_i.
\]

The \(X_i\) commute, every \(X_i^3=0\), and the algebra they generate has cube-zero augmentation ideal. Passing between the module and its contragredient replaces generators by invertible augmentation substitutions, so the conditions \(\mathfrak m^3=0\) and membership in \(\mathfrak m^2\) are unchanged.

Let \(t\) lift a generator of \(D\), with action \(L=1+Y\) on \(A\). Then \(Y\in\mathfrak m^2\). In particular

\[
X_iX_jX_l=0,\qquad X_iY=YX_i=0,\qquad Y^2=0.
\]

Write

\[
t x_i t^{-1}=a_i x_i,\qquad a_i\in A.
\]

Preservation of \([x_i,x_j]=1\) and \(x_i^3=1\) gives respectively

\[
X_i a_j=X_j a_i,\qquad X_i^2 a_i=0.                 \tag{1}
\]

Indeed \(1+J_i+J_i^2=X_i^2\) in characteristic three. Moreover \(t^3\in A\) and conjugation by \(t^3\) fixes every \(x_i\): the three conjugate translation terms sum to \((1+L+L^2)a_i=Y^2a_i=0\). Thus \(t^3\in A^U\).

Define the symmetric, vector-valued trilinear tensor

\[
T_{ijk}=X_jX_k a_i.                                  \tag{2}
\]

Commutativity of the \(X_i\) and the first identity in (1) make this tensor symmetric in all three indices. The second identity gives \(T_{iii}=0\).

Directly taking commutators of the generators \(A,x_1,\ldots,x_h,t\) shows

\[
\gamma_4(H)=\langle T_{ijk}:1\le i,j,k\le h\rangle,
\qquad \gamma_5(H)=1.                                \tag{3}
\]

To check this, \([A,x_i]\subseteq\mathfrak m A\), \([A,t]\subseteq\mathfrak m^2 A\), and \([t,x_i]\) is generated in \(A\) by \(a_i\) and its augmentation translates. Three further actions on \(A\) vanish. Every weight-four surviving commutator is an \(X_jX_k a_i\); terms containing \(Y\) followed or preceded by an \(X_j\), or two \(Y\)'s, vanish. Hence class four is equivalent to \(T\ne0\).

## 2. A second complement forces the top tensor to vanish

Every other complement to \(D\) is the graph of some nonzero \(\lambda=(\lambda_1,\ldots,\lambda_h)\in\mathbb F_3^h\). If it has commuting lifts, those lifts can be written

\[
g_i=b_i x_i t^{\lambda_i},\qquad b_i\in A,
\]

using representatives \(\lambda_i\in\{0,1,2\}\). Set \(S_r(L)=1+L+\cdots+L^{r-1}\), with \(S_0=0\). Comparing the normal forms of \(g_i g_j\) and \(g_jg_i\) yields

\[
(J_iL^{\lambda_i}-1)b_j-(J_jL^{\lambda_j}-1)b_i
=J_jS_{\lambda_j}(L)a_i-J_iS_{\lambda_i}(L)a_j.       \tag{4}
\]

Any central carry from \(t^3\) is the same on the two sides. Apply \(X_kX_l\) to (4). The left side vanishes. On the right every positive-degree part of \(J_i\) and \(L\) vanishes after this application, leaving

\[
\lambda_jT_{ikl}=\lambda_iT_{jkl}\quad
\text{for all }i,j,k,l.                              \tag{5}
\]

Choose \(r\) with \(\lambda_r\ne0\). Equation (5), together with symmetry, first makes \(T_{ikl}\) proportional to \(\lambda_i\), then to \(\lambda_k\), then to \(\lambda_l\). Precisely,

\[
T_{ikl}=\frac{\lambda_i\lambda_k\lambda_l}{\lambda_r^3}T_{rrr}=0.
\]

This contradicts (3) in class four. Thus no second complement even has commuting lifts; root conditions are unnecessary for this obstruction.

In the class-four case the full extension over \(B\) cannot split, since a full splitting would give commuting lifts over every graph complement. The nonsplit \(e=1\) clause of the Betti formula therefore gives \(c(H)=(-1)^h3^{j_0}N\), where \(N\) is the number of split complements. We have proved \(N=1\), completing Theorem 1.

### All-prime proof of Theorem 1′

Let \(p\) be arbitrary and \(\mathfrak m^p=0\). The same presentation gives commuting operators \(X_i\), \(Y\in\mathfrak m^2\), and

\[
X_i a_j=X_j a_i,\qquad X_i^{p-1}a_i=0,
\]

because \(1+J_i+\cdots+J_i^{p-1}=X_i^{p-1}\). Since the \(X_i\) generate the augmentation algebra and \(Y\in\mathfrak m^2\), the \(p\)-fold symmetric tensor

\[
T_{i_1\cdots i_p}=X_{i_2}\cdots X_{i_p}a_{i_1}
\]

spans \(\gamma_{p+1}(H)\), while \(\gamma_{p+2}(H)=1\). Its pure diagonals vanish. For a graph complement with nonzero parameter \(\lambda\), the normal-form identity (4) remains valid, with representatives \(0\le\lambda_i<p\). Applying a product of \(p-1\) of the \(X_i\)'s annihilates its left side and every positive-augmentation term on the right, giving

\[
\lambda_jT_{i,i_2,\ldots,i_p}
=\lambda_iT_{j,i_2,\ldots,i_p}.
\]

Symmetry and a coordinate \(\lambda_r\ne0\) force

\[
T_{i_1\cdots i_p}
=\lambda_{i_1}\cdots\lambda_{i_p}\lambda_r^{-p}T_{r\cdots r}=0,
\]

contradicting class \(p+1\). This proves uniqueness. The same \(e=1\) Betti formula, valid at every prime, gives the constant. No Lazard correspondence, division by factorials, or assumption of exponent \(p\) is used.

## 3. Two extra algebra dimensions force cube-zero augmentation

**Lemma.** For a quotient \(R\) of an elementary ternary group algebra, if \(\dim\mathfrak m^2\le2\), then \(\mathfrak m^3=0\).

Suppose otherwise. Its associated graded algebra has \(H_2=H_3=1\) and no higher positive term, since \(\dim\mathfrak m^2\le2\) and generation in degree one forces \(H_2,H_3\ge1\). Choose bases of the one-dimensional second and third parts. Multiplication in degrees \((1,1)\) is a nonzero symmetric bilinear form \(B\); multiplication in degrees \((1,2)\) is a nonzero linear functional \(\ell\). Associativity says

\[
B(u,v)\ell(w)
\]

is symmetric in all three arguments. Choose \(w_0\) with \(\ell(w_0)=1\). Symmetry forces \(B=b\ell\otimes\ell\) with \(b\ne0\). Hence \(w_0^3\) has nonzero image in degree three. But every augmentation element of an elementary ternary group algebra has cube zero: in characteristic three the cube of a linear combination of group differences is the sum of their cubes, each zero. The same holds in any quotient. Contradiction.

### Cubefree tensors on at most two quadratic dimensions

Let \(V=\mathfrak m/\mathfrak m^2\), and let \(S\subseteq\operatorname{Sym}^2(V^*)\) be the \(v\)-dimensional image dual to multiplication \(\operatorname{Sym}^2(V)\to\mathfrak m^2\), when \(\mathfrak m^3=0\). Consider symmetric trilinear forms whose contractions all lie in \(S\), and whose pure diagonals \(T(x,x,x)\) vanish. Their space has dimension zero when \(v\le1\) and at most one when \(v=2\).

For a proof, a nonzero such tensor cannot have contraction rank one: symmetry would make it a scalar pure cube, contrary to its zero diagonal. Thus a nonzero tensor for \(v=2\) has contraction image exactly \(S\). Its contraction kernel has codimension two; by symmetry the tensor factors through the corresponding two-dimensional quotient \(W\), and every form in \(S\) vanishes on the kernel. Any second tensor with contractions in \(S\) therefore also factors through \(W\). In binary coordinates the zero-diagonal symmetric cubic tensors are exactly the span of the two tensors with entries \(T_{112}=1\) or \(T_{122}=1\). The contractions of these two tensors together span all three dimensions of \(\operatorname{Sym}^2(W^*)\). Thus two independent such tensors cannot both have contractions in the two-dimensional \(S\). This proves the assertion, including the \(v\le1\) case.

### Arbitrarily many redundant actors

Retain \(\mathfrak m^3=0\), but now allow any \(e=\dim D\). Choose a split minimal complement \(U\), which exists whenever the Betti formula has a nonzero value. For each \(d\in D\) choose a lift \(t_d\), write its action \(1+Y_d\) with \(Y_d\in\mathfrak m^2\), and write \(t_dx_it_d^{-1}=a_i(d)x_i\). As before, the tensors

\[
\tau(d)_{ijk}=X_jX_ka_i(d)
\]

are symmetric, have zero pure diagonals, and have every contraction in \(S\). They are independent of the chosen lifts and define a linear map \(\tau:D\to\mathcal T_0(S)\). Indeed changing a lift adds a principal term \(X_i b\), annihilated by two more \(X\)'s; multiplying two lifts adds the two tensors, because \(Y_d\in\mathfrak m^2\).

For completeness, mutual commutators of redundant actors introduce no additional weight-four terms. Write \(w_{rs}=[t_r,t_s]\in A\). Comparing conjugation of \(x_i\) by \(t_rt_s\) and \(t_st_r\) gives, with a choice of commutator sign,

\[
X_iw_{rs}=Y_s a_i(r)-Y_r a_i(s)\in\mathfrak m^2A.
\]

Consequently \(X_jX_iw_{rs}=0\). It follows that

\[
\gamma_4(H)=\langle\tau(d)_{ijk}:d\in D\rangle,
\qquad\gamma_5(H)=1.                                 \tag{6}
\]

Thus \(v\le1\) forces class at most three. If \(v=2\) and the class is four, the preceding tensor lemma shows \(\tau\) is a nonzero map into a one-dimensional space. Set \(D_0=\ker\tau\), of dimension \(e-1\).

Every other complement is a graph \(\Lambda:U\to D\). If it has commuting lifts, apply \(X_kX_l\) to the normal-form commutation equations as in (4). The mutual-actor commutators vanish after this application by (6)'s preceding calculation. The surviving equations are

\[
\tau(\Lambda(x_j))_{ikl}=\tau(\Lambda(x_i))_{jkl}.
\]

Writing \(\tau(d)=\ell(d)T\) for a fixed nonzero tensor \(T\), the rank-one argument in Section 2 forces \(\ell\Lambda=0\). Hence every split complement graph lands in \(D_0\), and there are at most \(3^{h(e-1)}\) such complements.

The associated group \(K_s=C_H(s(U_\Lambda))\cap\pi^{-1}(D)\) also projects into \(D_0\). Indeed if a lift of \(d\) centralizes a lift \(b_ix_it_{\Lambda(x_i)}\), applying \(X_kX_l\) to this equality leaves only \(\tau(d)_{ikl}\): the \(Y_db_i\) terms and the mutual-actor commutator terms vanish. Thus \(\tau(d)=0\). Therefore

\[
|K_s|\le3^e,\qquad
|c(K_s)|\le3^{\lfloor(e-1)/2\rfloor^2}.              \tag{7}
\]

The last bound uses only that \(K_s\) has class at most two and odd prime three: a nonzero constant is the constant of an exponent-three extraspecial root subgroup of order \(3^{2s+1}\), so \(s\le\lfloor(e-1)/2\rfloor\). The cyclic case is \(s=0\).

In fact there is an exact reduction behind these bounds. Define

\[
H_0=\pi^{-1}(U\oplus D_0).
\]

It is a normal subgroup of index three. The action of \(U\) still generates \(R\), so \(H_0\) has the same \(h,v,\mu,j_0\), with redundant actor space \(D_0\). Its top map is the restriction of \(\tau\), hence zero; therefore (6) makes \(H_0\) class at most three. Every split complement in \(H\) lies inside \(U\oplus D_0\), and splitting there is the same in \(H\) and \(H_0\). The preceding centralizer argument also gives \(K_s(H)=K_s(H_0)\) for each such complement. Applying the exact Betti formula to both groups proves \(c(H)=c(H_0)\), completing Theorem 3. This reduction holds at every order, not only at the square-plus-four boundary.

## 4. Complete lower bound in Theorem 2

It is enough to consider \(A^B\) one-dimensional and \(c(H)\ne0\). The exact Betti formula at any \(e\) is

\[
c(H)=(-1)^h3^{j_0}\sum_{U_0\text{ split complement to }D}c(K_s).
\]

There are \(3^{he}\) complements in total. Each \(K_s/Z\) embeds in \(D\), and the class-two root-subgroup argument gives \(|c(K_s)|\le3^{\lfloor e/2\rfloor^2}\). Thus

\[
h^2\le v_3(c(H))
\le j_0+he+\lfloor e/2\rfloor^2
\le h^2+g_3(v)+he+\lfloor e/2\rfloor^2,              \tag{8}
\]

where the preceding Betti theorem supplies

\[
g_3(0),\ldots,g_3(4)=0,0,1,2,3,
\qquad g_3(v)=M(v)=v^{\langle2\rangle}\text{ for }v\ge5.
\]

The first inequality follows because the bracketed sum is a nonzero integer and \(j_0\ge h^2\). The upper bound follows from its absolute magnitude, so it remains valid when different centralizer signs cancel.

Suppose \(|H|\le3^{2k+4}\) and \(v_3(c(H))=k^2+4\). Then \(h\le k\), and

\[
2h+v+e+1\le2k+4.
\]

The case \(h=0\) has \(A\) central of order three and \(H\) of class at most two, and is already excluded by the square-value classification. Put \(q=k-h\ge0\), so \(v+e\le2q+3\).

### All cases with \(v\ge3\)

Here \(h\ge2\), since a quotient of \(\mathbb F_3[x]/(x^3)\) has \(v\le1\). The right side of (8) increases with \(e\), so use its maximum \(e=2q+3-v\).

If \(v=2r+3\), this maximum is \(e=2(q-r)\), with \(q\ge r\), and (8) minus \(k^2\) is bounded by

\[
g_3(2r+3)-2rk+r^2.                                  \tag{9}
\]

For \(r=0\) this is two. For \(r=1\) it is \(8-2k\le2\), because \(h\ge2\) and \(q\ge1\). For \(r\ge2\), use the elementary Macaulay increment bound from the preceding Betti proof,

\[
M(2r+3)<r^2+2r+4,
\]

and \(k=h+q\ge r+1\); then (9) is strictly below four.

If \(v=2r+4\), the maximum is \(e=2(q-r)-1\), with \(q\ge r+1\). The excess in (8) is at most

\[
g_3(2r+4)-(2r+1)h-2(r+1)q+(r+1)^2
\le g_3(2r+4)-r^2-4r-2.                              \tag{10}
\]

For \(r=0\) this is one; for \(r=1\) it is three. For \(r\ge2\), write \(2r+3=\binom{s+1}{2}+t\), \(0\le t\le s\). Then \(s\le r+1\), and a single-step increment of \(M\) is at most \(s+1\le r+2\). Consequently

\[
M(2r+4)<r^2+2r+4+r+2=r^2+3r+6,
\]

so (10) is strictly below \(4-r\le2\). This excludes every \(v\ge3\) case.

### All cases with \(v\le2\)

Section 3 gives \(\mathfrak m^3=0\), hence class at most four once a split minimal complement is chosen. If the class is at most three, A5's complete class-three theorem excludes the target offset through order \(3^{2k+4}\). If the class is four, Section 3 forces \(v=2\), \(e\ge1\), and yields both the complement-count bound and (7). Thus

\[
v_3(c(H))\le j_0+h(e-1)+\lfloor(e-1)/2\rfloor^2.
\]

Since \(j_0\le h^2+1\) and \(e-1\le2q\), this is at most

\[
h^2+1+2hq+q^2=k^2+1<k^2+4.
\]

Every elementary-by-elementary case has now been excluded at all orders through \(3^{2k+4}\). The witness below proves the sharp next order and completes Theorem 2.

## 5. Explicit sharp witness within the same class

Take the \((k+4)\)-dimensional algebra \(R\) with standard basis

\[
1,x_1,\ldots,x_k,x_1^2,x_1x_2,x_2^2,
\]

all other quadratic monomials zero and all cubic monomials zero. Set \(A=R^*\), and let \(U=C_3^k\) act by the transposes of multiplication by \(1+x_i\). These actions have order three and commute. The unique fixed line \(Z\) is generated by the dual of \(1\). Form

\[
H=(A\rtimes U)*_Z C_9,
\]

identifying \(Z\) with the order-three subgroup of \(C_9=\langle t\rangle\). The group has order \(3^{2k+5}\); \(A\) is elementary abelian, \(H/A\cong C_3^{k+1}\), and \(e=1\).

Here \(v=3\). The minimal relation count is \(\mu=\binom{k+1}{2}-1\): there are \(\binom{k+1}{2}-3\) missing quadrics and two in-grid minimal cubic relations \(x_1^2x_2,x_1x_2^2\). Therefore \(j_0=k^2+2\).

There are exactly nine split complements. A graph parameter \(\lambda\) must vanish on coordinates \(i\ge3\), since \(X_i^2=0\) there whereas a lift of \(x_i t^{\lambda_i}\) has cube \(\lambda_i Z+X_i^2b_i\). Every choice of \((\lambda_1,\lambda_2)\) works: take \(b_1=-\lambda_1(x_1^2)^*\), \(b_2=-\lambda_2(x_2^2)^*\), and \(b_i=0\) for \(i\ge3\). Then \(X_i^2b_i=-\lambda_iZ\), and \(X_i b_j=X_jb_i\). These corrected lifts are commuting roots. Thus \(N=3^2\), and

\[
c(H)=(-1)^k3^{k^2+2}3^2=(-1)^k3^{k^2+4}.
\]

This proves sharpness without requiring a classification of the witness. It is the same class-three mechanism as the existing cyclic-height shear witness; it receives no separate discovery count.

## Computational support

The local script [`ternary_redundant_actor109.py`](../sims/ternary_redundant_actor109.py) independently forms the finite cocycle and split-complement linear systems for trivial action of one redundant actor. For all monomial modules with \(h=3\), \(v\le2\), up to variable permutation, it checks 5,096 nonzero cohomology/power parameter choices across seven shapes. The only class-four shape has quadrics \(x^2,xy\); all its 486 class-four cases have offset \(j_0=10\), and no complement-count gain. Its `actor-replay` mode independently solves the full commuting-lift equations for all nine second-order actor actions on that module, without using the top-tensor criterion. These finite checks support the proof but do not replace its arbitrary-dimension, arbitrary-actor argument. The full elementary-by-elementary minimum is proved above; only the unrestricted non-elementary-kernel or non-elementary-quotient targets remain outside the scope.

## Formal proof scope

[`TernaryTensor109.lean`](../sims/TernaryTensor109.lean) encodes the universal symmetric cubic wedge obstruction over the actual field `Fin 3`. The tensor index type is arbitrary. It uses no `sorry`, `native_decide`, or user-declared axiom. Compilation, bundled kernel replay, and the six-declaration standard-axiom audit passed with Lean 4.36.0-rc2 in [run 49337713161](https://github.com/FlareZ123/sniper/actions/runs/49337713161), for exact source blob `a1a3f0b52bffbda14595a64c0b201c548c2cb861`; [machine-readable record](../sims/ternary_tensor109_audit.json). The group presentation, Betti decomposition, Hilbert-function arguments, and their connection to the tensor are analytic; they are not formalized by that file.
