# Squarefree primitive-block exclusion

**Status:** rigorous conditional reduction for the two-orbit abelian case with (G=C_p\times C_q), where (p,q) are distinct odd primes. It does not settle the remaining prime-axis full-block case.

## Statement

Let (Gamma) be a connected undirected graph with two regular (G)-orbits, described by symmetric within-layer connection sets (R,S\subseteq G\setminus\{0\}) and a cross-layer connection set (T\subseteq G). Write
[
H_\chi=
\begin{pmatrix}
\widehat R(\chi)&\widehat T(\chi)\\
\overline{\widehat T(\chi)}&\widehat S(\chi)
\end{pmatrix},\qquad
K=R+S,\quad U=R-S,\quad D=R*S-T*T^{-1}.
]
Assume:

1. every Fourier block (H_\chi) has integer eigenvalues;
2. the first eigenspace (V_1) has rational eigenvalue and its character support generates \(\widehat G\);
3. (V_1) has no primitive character in its support (a primitive character is nontrivial on both (C_p) and (C_q));
4. a full primitive Fourier block is contained in (F_2=V_0\oplus V_1\oplus V_2).

Then (Gamma) admits an equitable grid: the two-layer partition and the orbit partition of an involutory graph automorphism that swaps the layers have singleton intersections.

The conclusion is useful because the support-cover argument already gives a full block in (F_2) in the no-grid branch. Under the assumptions above, that full block cannot be primitive. Thus, for squarefree (pq), the remaining no-grid case is confined to a full block on one of the two prime-order character axes.

## Proof

### 1. Gcd-class data

Because all block eigenvalues are integers, both
[
\operatorname{tr}H_\chi=\widehat K(\chi),\qquad
\det H_\chi=\widehat D(\chi)
]
are rational integers. Their inverse Fourier transforms (K,D) are integer-valued and invariant under the Galois action. Hence they are invariant under multiplication by every unit of (G). For (G=C_p\times C_q), each is constant on the four classes
[
(0,0),\quad (x\ne0,y=0),\quad (x=0,y\ne0),\quad (x\ne0,y\ne0).
]
In particular, (K(0,0)=0), since neither within-layer connection set contains the identity.

The primitive characters form one Galois orbit. Since (V_1) is defined over \(\mathbb Q\), primitive-absence and assumption 4 imply that every primitive block is contained in (V_2). Consequently
[
H_{(a,b)}=\theta I_2\qquad(a\ne0, b\ne0)
]
for the single eigenvalue \(\theta=\theta_2\). In particular,
[
\widehat T(a,b)=0,\qquad \widehat U(a,b)=0,\qquad
\widehat K(a,b)=2\theta
\quad(a,b\ne0).
\tag{1}
]

### 2. Fourier separation

For any function (f:C_p\times C_q\to\mathbb C), vanishing of all its primitive Fourier coefficients is equivalent to
[
f(x,y)=f_p(x)+f_q(y).
\tag{2}
]
This follows immediately from Fourier inversion: only the two coordinate axes in the dual group remain. The Boolean-separation step is independently kernel-checked in [\`sims/SquarefreeBoolean.lean\`](../sims/SquarefreeBoolean.lean).

Applying (2) to (T) and (U), write
[
T(x,y)=t(x)+s(y),\qquad U(x,y)=u(x)+v(y).
]
The functions can be chosen with zero mean on their respective factors. Since (T) is Boolean, one of (t,s) is constant: if (t(x_1)\ne t(x_2)), then
(T(x_1,y)-T(x_2,y)) is a fixed nonzero element of ({-1,1}) for every (y), so both rows are constant in (y). After interchanging the factors if necessary, take
[
T(x,y)=t(x).
\tag{3}
]
Since (U) is symmetric under ((x,y)\mapsto(-x,-y)), its zero-mean summands (u,v) are both even.

### 3. The other-coordinate part of (U) vanishes

Convolution gives
[
K*K-U*U=4R*S,
]
and therefore
[
U*U+4T*T^{-1}=K*K-4D.
\tag{4}
]
The right side is unit-invariant. For a nontrivial (b\in C_q), equations (3) and (4) give
[
\widehat{U*U+4T*T^{-1}}(0,b)
=p^2\widehat v(b)^2.
\]
The left side is constant as (b) ranges over (C_q^\times), so
[
\widehat v(b)^2=C
\qquad(b\ne0)
\tag{5}
]
for a rational (C\ge0).

The values \(\widehat v(b)\) are real because (v) is even. They are Galois conjugates as (b) ranges over (C_q^\times). Equation (5) therefore leaves at most two conjugate values, (c) and (-c). Since (C_q^\times) is cyclic, either:

- all nontrivial Fourier coefficients equal (c), or
- their signs form the unique nontrivial character of order two, the quadratic character.

In the first case, Fourier inversion and the zero-mean normalization give
[
v(y)=c\left(\mathbf 1_{y=0}-\frac1q\right).
]
For (y\ne0), the difference (U(x,0)-U(x,y)=c) is an integer of absolute value at most two. Also
[
\sum_{x\in C_p}U(x,y)=-\frac{pc}{q}
]
is an integer. Since (p,q) are coprime and (q\ge3), these facts force (c=0).

In the second case, (v=\alpha\chi_q), where \(\chi_q\) is the quadratic character (extended by zero at zero). For every (x) and every (y\ne0), both (u(x)+\alpha) and (u(x)-\alpha) belong to \(\{-1,0,1\}\). Hence (2\alpha\in\{-2,-1,1,2\}). If \(\alpha=\pm\tfrac12\), then every (u(x)\in\{-\tfrac12,\tfrac12\}), contradicting the zero mean of (u) because (p) is odd. If \(\alpha=\pm1\), then (u=0), and the (q)-axis block has eigenvalue gap
[
|\widehat U(0,b)|=p\,|\widehat{\chi_q}(b)|=p\sqrt q,
]
which is irrational. This contradicts the integer eigenvalues of (H_{(0,b)}). Thus the quadratic case is impossible as well, and
[
U(x,y)=u(x).
\tag{6}
]

### 4. Either a grid exists or primitive-absence fails

The support of (V_1) generates \(\widehat G\). Since it contains no primitive characters, it must contain both nontrivial prime-axis orbits. In particular, for every (b\ne0), the (q)-axis block (H_{(0,b)}) has \(\theta_1\) as an eigenvalue.

If (u=0), then (R=S=K/2), so (R=S) is invariant under every unit multiplier. Let
[
\sigma(x,y)=(-x,y),\qquad
\tau(0,g)=(1,\sigma g),\quad
\tau(1,g)=(0,\sigma g).
]
The map \(\tau\) is an involutory graph automorphism: it preserves within-layer edges because (R=S) is unit-invariant, and it sends each cross difference (t(x)) to (-t(x)), which is precisely the reverse cross connection. Its orbits are (pq) pairs, each meeting each layer once. Together with the two-layer partition, these orbits give an equitable grid.

It remains to show that (u\ne0) is impossible. Since (U(0,0)=0), equation (6) gives (u(0)=0). On the unit class (x\ne0,y\ne0), (K) has a constant value (K_{11}\in\{0,1,2\}). If (u) is nonzero at any (x\ne0), the conditions
[
R(x,y)=\frac{K_{11}+u(x)}2,\qquad
S(x,y)=\frac{K_{11}-u(x)}2
]
being Boolean force (K_{11}=1) and (u(x)\in\{-1,1\}) for every (x\ne0). Applying the same argument on (x\ne0,y=0) gives (K_{10}=1). On (x=0,y\ne0), (u(0)=0), so (K_{01}\in\{0,2\}). Write (K_{01}=\kappa).

For any primitive character ((a,b)), (a,b\ne0), direct summation over the four classes now gives
[
\widehat K(a,b)=-\kappa.
]
For any (q)-axis character ((0,b)), (b\ne0), the same direct summation gives
[
\widehat K(0,b)=-\kappa.
]
By (1), the primitive block is scalar with eigenvalue (-\kappa/2). By (6) and (3), the (q)-axis block is also scalar with that same eigenvalue. But the (q)-axis orbit lies in (V_1), so this eigenvalue must be \(\theta_1\). The primitive characters would then lie in (V_1), contrary to primitive-absence.

Thus (u=0), and the automorphism grid above exists. \(\square\)

## Consequence for the open residual

The support-cover result says that a no-grid graph in this cyclic two-orbit setting must have some full Fourier block in (F_2). For squarefree (pq), the argument above excludes the primitive orbit as the location of that block. Therefore the only remaining full-block locations are the (p)-axis or the (q)-axis. This is a genuine narrowing of the degree-six residual, but it does not yet exclude either axis case.
