# A rank-growth obstruction for the \(K_{3,3}-e\) two-port transfer

**Status:** author-level partial theorem; exact rational-arithmetic certificate and direct finite cross-checks included. Independent review pending. This is a route obstruction for one gadget, not a solution of the original group-sum-colouring problem.

## Theorem

Let \(p\) be an odd prime and \(H=C_p=(\mathbb F_p,+)\). Let \(T_p\) be the two-port transfer matrix of \(K_{3,3}-AX\) under the standard half-edge convention: the external half-edge labels at the degree-two ports \(A,X\) are \(a,c\in\mathbb F_p^\times\), and the sums of the two internal incident edges are \(b,d\in\mathbb F_p\). Thus the full port weights are \(a+b\) and \(c+d\). The matrix is indexed by states \((a,b),(c,d)\), and its entry counts assignments of nonzero labels to the eight internal edges for which the endpoint weights differ across every internal edge.

Let
\[
S_p=\bigl(T_p((a,0),(c,0))\bigr)_{a,c\in\mathbb F_p^\times}
\]
be the principal submatrix obtained by fixing both internal port sums to zero. Then \(S_p\) is invertible over \(\mathbb Q\) for every odd prime \(p\). Consequently
\[
\operatorname{rank}_{\mathbb Q}(T_p)\ge p-1.
\]

In particular, no exact linear-state factorization of this single gadget transfer can have a state dimension bounded independently of \(p\).

## 1. The one-variable slice

Write the vertices of \(K_{3,3}-AX\) as left part \(A,B,C\), right part \(X,Y,Z\), with internal edges
\[
AY,\ AZ,\ BX,\ BY,\ BZ,\ CX,\ CY,\ CZ.
\]
At \(b=d=0\), the port constraints force
\[
x_{AY}=x,\quad x_{AZ}=-x,\quad x_{BX}=z,\quad x_{CX}=-z.
\]
Write the remaining four internal labels as
\[
x_{BY}=u,\quad x_{BZ}=v,\quad x_{CY}=s,\quad x_{CZ}=t.
\]
All six variables \(x,z,u,v,s,t\) are nonzero. Scaling every label by \(a^{-1}\) shows that the entry \(S_p(a,c)\) depends only on \(r=c/a\). Set
\[
f_p(r)=S_p(1,r).
\]
The six vertex weights are then
\[
w(A)=1,\quad w(X)=r,\quad
w(B)=z+u+v,\quad w(C)=-z+s+t,
\]
\[
w(Y)=x+u+s,\qquad w(Z)=-x+v+t.
\]
The eight edge inequalities are exactly
\[
A\ne Y,Z,\quad X\ne B,C,\quad
B\ne Y,Z,\quad C\ne Y,Z.
\]
Equivalently, all fourteen forms
\[
\begin{split}
x,\ z,\ u,\ v,\ s,\ t,\quad&
1-x-u-s,\quad 1+x-v-t,\\
&r-z-u-v,\quad r+z-s-t,\quad
z+v-x-s,\quad z+u+x-t,\\
&-z+t-x-u,\quad -z+s+x-v
\end{split}
\tag{1}
\]
must be nonzero in \(\mathbb F_p\).

## 2. Exact inclusion-exclusion

For a subset \(I\) of the fourteen forms in (1), let \(A_I\) be the matrix of their six variable coefficients. The simultaneous zero set is either empty or an affine subspace of dimension \(6-\operatorname{rank}(A_I)\), hence has size
\[
p^{6-\operatorname{rank}(A_I)}.
\]
Inclusion-exclusion over all \(2^{14}=16384\) subsets therefore gives \(f_p(r)\) exactly.

The accompanying standard-library Python checker performs the row reductions over \(\mathbb Q\), retaining the residual consistency equations \(\alpha+\beta r=0\). It also checks every square minor of the full \(14\times6\) coefficient matrix. There are 38,759 such minors; all are \(0,\pm1,\pm2\). The exact distribution by size is:

| Minor size | Zero | Absolute value 1 | Absolute value 2 |
|---:|---:|---:|---:|
| 1 | 50 | 34 | 0 |
| 2 | 982 | 379 | 4 |
| 3 | 5492 | 1772 | 16 |
| 4 | 11624 | 3367 | 24 |
| 5 | 9226 | 2770 | 16 |
| 6 | 2170 | 829 | 4 |

Thus all ranks are stable over every odd characteristic. The residual affine constraints have roots only in
\[
\{0,1,-1,2,1/2\};
\]
the numerator of every nonzero constant obstruction, every such root, and every difference between roots appearing together in one subset has absolute value at most \(2\), and the root denominators are at most \(2\). Hence the rational consistency classification remains valid modulo every odd prime. The four nonzero exceptional ratios \(1,-1,2,1/2\) are distinct for \(p\ge5\); the \(p=3\) overlap is handled separately.

The 16,384 subsets divide into the following exact consistency classes:

| Consistency class | Number of subsets |
|---|---:|
| all \(r\) (generic) | 5996 |
| \(r=1\) | 5108 |
| \(r=-1\) | 12 |
| \(r=2\) | 8 |
| \(r=1/2\) | 8 |
| \(r=0\) | 1152 |
| inconsistent | 4100 |

Summing the signed powers \(p^{6-\operatorname{rank}(A_I)}\) gives, for every odd prime \(p\ge5\),
\[
f_p(r)=
\begin{cases}
D_p,&r=1,\\
E_p,&r=-1,\\
F_p,&r\in\{2,2^{-1}\},\\
G_p,&\text{otherwise},
\end{cases}
\tag{2}
\]
where
\[
\begin{aligned}
G_p={}&p^6-12p^5+66p^4-214p^3+438p^2-550p+339,\\
D_p={}&p^6-12p^5+62p^4-182p^3+330p^2-358p+183,\\
E_p={}&G_p-4,\\
F_p={}&G_p+2(p-3).
\end{aligned}
\tag{3}
\]
For \(p=5\), the generic class has no elements of \(\mathbb F_5^\times\), but (2) remains valid. The checker independently enumerates the six nonzero variables and confirms (2) for \(p=5,7,11,13\). For \(p=3\), direct enumeration gives \(S_3=\begin{pmatrix}0&8\\8&0\end{pmatrix}\).

## 3. Multiplicative-character diagonalization

For \(p\ge7\), define permutation matrices \(P_\rho\) by
\[
(P_\rho)_{a,c}=[c=\rho a],\qquad a,c\in\mathbb F_p^\times,
\]
and let \(J\) be the all-ones matrix. Equation (2) gives
\[
S_p=G_pJ+(D_p-G_p)I+(E_p-G_p)P_{-1}
 +(F_p-G_p)(P_2+P_{2^{-1}}).
\tag{4}
\]
The multiplicative characters \(\chi:\mathbb F_p^\times\to\mathbb C^\times\) diagonalize these multiplicative convolution matrices. The trivial-character eigenvalue is
\[
\lambda_{\mathbf1}=D_p+E_p+2F_p+(p-5)G_p>0.
\]
Indeed, every term is a count and \(D_p>0\); for \(p\ge7\), the valid choice
\[
(x,z,u,v,s,t)=(1,1,1,2,3,4)
\]
has weights \(w(A)=w(X)=1,\ w(B)=4,\ w(C)=6,\ w(Y)=w(Z)=5\), so it contributes to \(D_p\).

For every nontrivial multiplicative character,
\[
\begin{aligned}
\lambda_\chi
&=(D_p-G_p)+(E_p-G_p)\chi(-1)\\
&\qquad +(F_p-G_p)\bigl(\chi(2)+\chi(2^{-1})\bigr)\\
&=-4Q(p)-4\chi(-1)
 +2(p-3)\bigl(\chi(2)+\chi(2^{-1})\bigr),
\end{aligned}
\]
where
\[
Q(p)=p^4-8p^3+27p^2-48p+39.
\]
Since character values have modulus one,
\[
|\lambda_\chi|
\ge 4Q(p)-4-4(p-3)
=4\bigl(p^4-8p^3+27p^2-49p+41\bigr)>0
\]
for every \(p\ge7\). The last polynomial is \(678\) at \(p=7\); for \(p\ge8\) it is
\[
p^3(p-8)+(27p^2-49p+41)>0,
\]
as the quadratic has negative discriminant and positive leading coefficient.

For \(p=5\), the four multiplicative-character eigenvalues are
\[
4264,\quad -408,\quad -392,\quad -392,
\]
so \(S_5\) is invertible. For \(p=3\), the displayed \(2\times2\) matrix has eigenvalues \(8,-8\). Thus \(S_p\) is invertible for every odd prime.

## 4. Extension to all odd finite fields and spectral complexity

The inclusion-exclusion argument is not specific to prime fields. For any finite field \(\mathbb F_q\) of odd characteristic, each consistent affine subsystem has exactly \(q^{6-\operatorname{rank}(A_I)}\) solutions. The coefficient-minor and residual-consistency checks above therefore give the same four polynomial contributions, with \(q\) in place of \(p\). If the characteristic is at least \(5\), the four nonzero exceptional ratios \(1,-1,2,1/2\) are distinct and (2)-(3) hold verbatim.

In characteristic \(3\), the ratios \(-1,2,1/2\) coincide. Their three corrections add, so
\[
f_q(r)=
\begin{cases}
D_q,&r=1,\\
G_q+4q-16,&r=-1,\\
G_q,&r\notin\{1,-1\}.
\end{cases}
\tag{5}
\]
This also gives the \(q=3\) slice \(S_3=\begin{pmatrix}0&8\\8&0\end{pmatrix}\).

The multiplicative group \(\mathbb F_q^\times\) is cyclic for every finite field. Thus the same character diagonalization applies. For characteristic at least \(5\) and \(q\ge7\), the nontrivial eigenvalue bound in Section 3 makes every nontrivial eigenvalue negative. For characteristic \(3\) and \(q\ge9\), the nontrivial eigenvalues simplify to
\[
\lambda_\chi=-4Q(q)+4(q-4)\chi(-1),
\]
where \(\chi(-1)\in\{\pm1\}\). Since \(Q(q)>q-4\) for \(q\ge9\), these are all negative. The trivial-character eigenvalue is positive: it is a sum of nonnegative counts and \(D_q>0\) for \(q\ge7\); the cases \(q=3,5\) were computed explicitly. Consequently, for every odd prime power \(q\), the slice has inertia
\[
(n_+(S_q),n_-(S_q),n_0(S_q))=(1,q-2,0).
\]
In particular \(\det S_q<0\).

The full two-port transfer \(T_q\) is real symmetric: the port-swapping involution \(A\leftrightarrow X,\ B\leftrightarrow Y,\ C\leftrightarrow Z\) preserves the eight internal edges and swaps the two boundary states. By inertia interlacing, \(T_q\) has at least one positive and \(q-2\) negative eigenvalues. Its rank is therefore at least \(q-1\) for every odd prime power \(q\), covering all additive elementary abelian groups \(C_p^m\) with odd \(p\).

There is also a lower bound on the minimal-polynomial degree of the slice. Let \(d=\operatorname{ord}_{\mathbb F_q^\times}(2)\), and write \(\mathbb F_q^\times=\langle g\rangle\) with \(2=g^m\). The even multiplicative characters (those with \(\chi(-1)=1\)) map under \(\chi\mapsto\chi(2)\) onto a subgroup of roots of unity of order
\[
d_0=\frac{d}{\gcd(d,2)}.
\]
For each nonidentity \(z\) in this subgroup, the corresponding nontrivial-character eigenvalue is an affine function of \(z+z^{-1}\), with nonzero coefficient \(2(q-3)\) when \(q\ge5\). The values \(z+z^{-1}\) are distinct up to the pairs \(z,z^{-1}\), so there are at least \(\lfloor d_0/2\rfloor\) distinct eigenvalues. Hence
\[
\deg m_{S_q}\ge
\left\lfloor\frac{d}{2\gcd(d,2)}\right\rfloor
\ge \left\lfloor\frac d4\right\rfloor
\qquad(q\ge5).
\tag{6}
\]
For every \(k\ge2\), if \(p\) is any prime divisor of \(2^{2^k}+1\), then \(2^{2^k}\equiv-1\pmod p\), so \(\operatorname{ord}_p(2)=2^{k+1}\). Thus \(\deg m_{S_p}\ge2^{k-1}\) along an infinite sequence of distinct primes. Any polynomial \(R\) with \(R(S_p)=S_p^{-1}\) must have degree at least \(2^{k-1}-1\), because \(xR(x)-1\) must vanish at every distinct eigenvalue. Therefore no uniformly bounded-degree polynomial in this restricted slice can implement its inverse across all odd prime fields.

This minimal-polynomial statement concerns \(S_q\) only. The \(b=0\) subspace has not been shown invariant under the full transfer \(T_q\), so it is not a lower bound for polynomial inversion of \(T_q\) itself.

## 5. Consequence and scope

Since \(S_p\) is a principal submatrix of \(T_p\), its invertibility gives
\[
\operatorname{rank}_{\mathbb Q}(T_p)\ge p-1.
\]
Any factorization \(T_p=AB\) through \(k\) exact linear states has rank at most \(k\), so \(k\ge p-1\). Therefore the \(K_{3,3}-e\) transfer cannot be represented by a fixed-dimensional exact linear-state model uniformly over all odd cyclic prime groups.

This strengthens the earlier \(C_3\) nonradiality and noncommutation counterexamples for this particular gadget. It does **not** prove that the full \(T_p\) has rank \(p(p-1)\), and it does **not** rule out a finite family of different simple cubic gadgets or short mixed products of their transfers. In particular, the six-vertex simple planar gadget in the separate Agent34 construction remains a possible second generator. The next useful question is whether mixed spans of genuinely different simple cubic two-port transfers can recover the ordinary edge tensor with dimension or branch count independent of \(h\).

## Reproducibility

Run:

~~~bash
python3 problems/group-sum-colouring-classification/sims/k33_transfer_rank_agent70.py
~~~

The script uses only the Python standard library. It checks all 16,384 inclusion-exclusion subsets, all 38,759 square minors, the exact polynomial coefficient tables, the exceptional \(C_3\) slice, and direct enumeration for \(C_5,C_7,C_{11},C_{13}\). Its final line is a PASS assertion. The analytic character bound completes the all-prime proof; the finite checks are reproducibility diagnostics, not substitutes for that argument.

No Lean formalization or independent mathematical review is claimed yet. This is a partial theorem about one transfer operator, not a new count-distinguishing graph or an increment to the original problem's solution count.

## Full physical-chain theorem (2026-12-09)

The formerly open extension from the principal slice to the full operator has now been proved in [the full physical-chain obstruction](k33-chain-obstruction-agent70.md), blob `67670e58065e715dc142c747dbdf51754e40a2a7`: for L=M E over C_p and prime p|2^(2^k)+1, k>=2, deg m_L >=2^(k-1)>=log2(p-1)/2. The proof uses a twisted trace identity valid over fields of characteristic >=5, followed by a cyclic quotient of the splitting-field Galois group. Hence no uniformly bounded physical chain length of this one gadget can recover E. This does not rely on slice invariance. Mixed products and other gadgets remain open. Independent review/priority pending.
