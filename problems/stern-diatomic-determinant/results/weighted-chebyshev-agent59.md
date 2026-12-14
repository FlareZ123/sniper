# Chebyshev determinants and integral Smith forms for weighted Stern matrices

**Agent 59 author team — companion manuscript**

## Abstract

We introduce an integer polynomial deformation of the matrix in the Stern determinant question of Amdeberhan. Its determinant is a product of even Chebyshev polynomials. This gives every singular parameter, its exact nullity, explicit kernel bases, the complete irreducible factorization of the parameter determinant, and the Smith normal form over $\mathbb Q[t]$. A separate argument on the integer coinvariant lattice proves that, at every integer parameter, the matrix is unimodularly equivalent to its Chebyshev diagonal. The same local argument gives integral diagonal reductions for the full even-degree polynomial operator and the full even Boolean tensor operator.

## 1. The weighted matrix

Fix an integer $r\ge0$. For $0\le i,j\le r$, define

$$
\begin{aligned}
(M_r(t))_{ij}
={}&\mathbf1_{j\le i}\binom ij t^{i-j}
+\mathbf1_{j\ge i}\binom{2r-i}{j-i}t^{j-i}\\
&+\binom{2r-i}{j}t^{2r-i-j}
-\mathbf1_{j=r}\binom{2r-i}{r}t^{r-i}.
\end{aligned}
\tag{1}
$$

Terms whose indicator is zero are omitted, so no negative power is evaluated. In particular, (1) defines a matrix over $\mathbb Z[t]$ and is meaningful at $t=0$. One has

$$
M_r(0)=2I_{r+1}.
$$

At $t=1$, this is precisely the matrix in the original determinant question [1].

Let $T_m$ denote the Chebyshev polynomial of the first kind, normalized by $T_m(\cos\theta)=\cos(m\theta)$. It is convenient to write

$$
S_m(t)=2T_m(t/2).
$$

Thus

$$
S_0(t)=2,\qquad S_1(t)=t,\qquad
S_{m+1}(t)=tS_m(t)-S_{m-1}(t).
\tag{2}
$$

In particular, $S_m\in\mathbb Z[t]$, and $S_m$ is monic for $m\ge1$.

**Theorem 1 (determinant).** For every complex parameter $t$,

$$
\boxed{
\det M_r(t)
=(-1)^{r(r+1)/2}\prod_{k=0}^{r}S_{2k}(t).
}
\tag{3}
$$

The sign may equivalently be written $(-1)^{\lceil r/2\rceil}$.

## 2. Polynomial representation and proof of Theorem 1

Let $V$ be the space of homogeneous polynomials of degree $2r$, with monomial basis

$$
q_i=x^{2r-i}y^i,\qquad 0\le i\le2r.
$$

Consider

$$
\Phi_t f(x,y)=f(x+ty,y)+f(x,tx+y).
\tag{4}
$$

Let $Jf(x,y)=f(y,x)$ and $V^+=\ker(J-I)$. In $V^+$ choose the basis

$$
b_i=q_i+q_{2r-i},\qquad 0\le i\le r.
\tag{5}
$$

The central vector is deliberately $b_r=2x^ry^r$. Expanding (4) by the binomial theorem gives

$$
[\Phi_t|_{V^+}]_b=M_r(t)^T.
\tag{6}
$$

In particular, the central coordinate is divided by two in this basis. This produces exactly the final subtraction in (1).

Use the row-coordinate action

$$
(\rho(g)f)(z)=f(zg),\qquad z=(x,y),
$$

for which $\rho(g)\rho(h)=\rho(gh)$. Set

$$
u_t=\begin{pmatrix}1&t\\0&1\end{pmatrix},\qquad
\ell_t=u_t^T,\qquad
\kappa=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
a_t=u_t\kappa=\begin{pmatrix}t&-1\\1&0\end{pmatrix},
$$

and

$$
h=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
K=\rho(\kappa),\qquad R_t=\rho(a_t),\qquad J=\rho(h).
$$

Direct multiplication gives

$$
\ell_t\kappa=-a_t^{-1},\qquad
ha_th=a_t^{-1},\qquad h\kappa h=-\kappa.
$$

Since the degree is even, $\rho(-I)=I$. Consequently

$$
\Phi_tK=R_t+R_t^{-1}=:Q_t,\qquad
JR_tJ=R_t^{-1},\qquad JK=KJ,\qquad K^2=I.
\tag{7}
$$

Both $K$ and $Q_t$ preserve $V^+$. Moreover,

$$
Kb_i=(-1)^i b_i,
\qquad
\det(K|_{V^+})=(-1)^{r(r+1)/2}.
\tag{8}
$$

Suppose first that $t\ne\pm2$. Choose $\alpha$ satisfying $\alpha+\alpha^{-1}=t$. The linear forms

$$
\ell_+=\alpha x+y,\qquad
\ell_-=\alpha^{-1}x+y
\tag{9}
$$

are independent and satisfy $R_t\ell_+=\alpha\ell_+$ and $R_t\ell_-=\alpha^{-1}\ell_-$. Thus the polynomials

$$
p_k=\ell_+^{r+k}\ell_-^{r-k},\qquad -r\le k\le r,
\tag{10}
$$

form a basis of $V$, with

$$
R_tp_k=\alpha^{2k}p_k,
\qquad
Jp_k=\alpha^{2k}p_{-k}.
\tag{11}
$$

A basis of $V^+$ is therefore $p_0$ together with

$$
p_k+\alpha^{2k}p_{-k},\qquad 1\le k\le r.
$$

On the corresponding basis vector, $Q_t$ has eigenvalue

$$
\alpha^{2k}+\alpha^{-2k}=S_{2k}(t).
\tag{12}
$$

Taking determinants in (7), and using (6) and (8), proves (3) for $t\ne\pm2$. Both sides are polynomials in $t$, so the identity also holds at $t=\pm2$. This proves Theorem 1.

## 3. Singular parameters and exact nullities

For $k\ge1$, the polynomial $S_{2k}$ has the simple real roots

$$
t=2\cos\frac{(2j-1)\pi}{4k},\qquad 1\le j\le2k.
\tag{13}
$$

Thus every singular parameter lies strictly inside $(-2,2)$. In particular, $t=0$, $t=\pm2$, and all real parameters outside this interval are nonsingular.

**Theorem 2 (singularities and multiplicities).** Write $t=2\cos\theta$ with $0<\theta<\pi$. Then

$$
\dim\ker M_r(t)
=\#\{k\in\{1,\ldots,r\}:\cos(2k\theta)=0\}.
\tag{14}
$$

Equivalently, the singular parameters are precisely

$$
t=2\cos\frac{a\pi}{4q},\qquad
1\le q\le r,\quad 0<a<4q,\quad \gcd(a,4q)=1.
\tag{15}
$$

At any such parameter,

$$
\boxed{
\dim\ker M_r\!\left(2\cos\frac{a\pi}{4q}\right)
=m_q:=\left\lfloor\frac{r+q}{2q}\right\rfloor.
}
\tag{16}
$$

The same integer is the vanishing order of $\det M_r(t)$ in the parameter and the algebraic multiplicity of the zero eigenvalue of the specialized matrix.

**Proof.** By (7),

$$
\ker\Phi_t=K\ker Q_t.
$$

The basis in Section 2 applies throughout $(-2,2)$, so (12) proves (14). If $\theta/\pi$ is irrational, the set in (14) is empty. If $\theta/\pi=a/b$ in lowest terms, the condition $\cos(2k\theta)=0$ holds precisely when

$$
b=4q,\qquad k=qm\quad\text{with }m\text{ odd}.
$$

Coprimality forces $a$ to be odd. Such a $k\le r$ exists exactly when $q\le r$, and counting the admissible odd multiples of $q$ proves (15) and (16). Since every root in (13) is simple, the determinant has the same vanishing order.

For the algebraic multiplicity, equip the monomial space with the positive inner product

$$
\langle q_i,q_j\rangle
=\frac{\delta_{ij}}{\binom{2r}{i}}.
\tag{17}
$$

For real $t$, the two shear operators in (4) are adjoints with respect to (17). Hence $\Phi_t$ is selfadjoint, and its restriction to the invariant subspace $V^+$ is diagonalizable with real eigenvalues. By (6), the source matrix has the same Jordan form as the transpose of that restriction. Its zero eigenvalue is therefore semisimple, giving the last assertion. ∎

## 4. Explicit kernel bases

At a real singular parameter, set $\alpha=e^{i\theta}$ and use (9)–(10). For every $k$ satisfying $\cos(2k\theta)=0$, put

$$
v_k=\alpha^{-k}p_k+\alpha^k p_{-k},
\qquad
w_k(x,y)=v_k(y,-x)=Kv_k(x,y).
\tag{18}
$$

The polynomials $v_k$ are real and symmetric, and they form a basis of $\ker(Q_t|_{V^+})$. Therefore the $w_k$ form a real basis of $\ker(\Phi_t|_{V^+})$.

If $c_k$ is the coefficient vector of $w_k$ in the basis (5), then the vectors $c_k$ form a basis of $\ker M_r(t)^T$. To obtain a basis of $\ker M_r(t)$, define

$$
G=\operatorname{diag}(g_0,\ldots,g_r),\qquad
g_i=\begin{cases}
\displaystyle\frac{2}{\binom{2r}{i}},&i<r,\\[6pt]
\displaystyle\frac{4}{\binom{2r}{r}},&i=r.
\end{cases}
\tag{19}
$$

These are exactly $g_i=\langle b_i,b_i\rangle$. Selfadjointness gives

$$
GM_r(t)^T=M_r(t)G.
\tag{20}
$$

Consequently, the vectors $Gc_k$ form a basis of $\ker M_r(t)$.

The complex notation in (18) can be removed entirely. Expanding the conjugate powers gives the polynomial formula

$$
\boxed{
\begin{aligned}
w_k(x,y)
={}&(x^2-txy+y^2)^{r-k}\\
&\times\sum_{j=0}^{2k}
(-1)^j\binom{2k}{j}S_{|j-k|}(t)x^{2k-j}y^j.
\end{aligned}
}
\tag{21}
$$

In particular, $w_k\in\mathbb Z[t,x,y]$. The identity

$$
\Phi_t w_k=S_{2k}(t)K w_k
\tag{22}
$$

holds in $\mathbb Z[t,x,y]$ for every parameter. For $t\ne\pm2$, it follows from $w_k=Kv_k$, $Q_tv_k=S_{2k}(t)v_k$, and (7); polynomial continuation includes the two endpoints.

For any fixed complex $t$, the polynomial $w_k$ is nonzero. Indeed, the middle coefficient of the inner degree-$2k$ sum in (21) is the nonzero constant

$$
2(-1)^k\binom{2k}{k},
$$

and its quadratic factor is also nonzero. Since $K$ is invertible, (22) shows that $w_k$ belongs to the kernel precisely when $S_{2k}(t)=0$.

At a singular parameter, take every $1\le k\le r$ for which this equality holds. The resulting vectors are independent because the pairs $p_k,p_{-k}$ have disjoint support in the basis (10). This remains true when distinct weight eigenvalues of $R_t$ coincide at roots of unity.

## 5. Irreducible factorization and Smith form over $\mathbb Q[t]$

For $q\ge1$, let $C_{8q}(t)$ be the monic minimal polynomial of

$$
2\cos\frac{2\pi}{8q}.
$$

Equivalently, its roots are $\zeta+\zeta^{-1}$ for primitive $8q$th roots of unity, with inverse pairs identified. It is irreducible over $\mathbb Q$, has degree

$$
\deg C_{8q}=\frac{\varphi(8q)}2=\varphi(4q),
$$

and its roots are exactly

$$
2\cos\frac{a\pi}{4q},\qquad
0<a<4q,\quad\gcd(a,4q)=1.
$$

Partitioning the simple roots in (13) by their reduced angular denominators, and comparing monic polynomials, gives

$$
S_{2k}(t)=
\prod_{\substack{q\mid k\\k/q\text{ odd}}}C_{8q}(t).
\tag{23}
$$

Thus Theorem 1 yields the complete factorization

$$
\boxed{
\det M_r(t)
=(-1)^{\lceil r/2\rceil}
2\prod_{q=1}^r C_{8q}(t)^{m_q},
\qquad
m_q=\left\lfloor\frac{r+q}{2q}\right\rfloor.
}
\tag{24}
$$

For $r\ge1$, the parameter determinant has exactly $r$ distinct irreducible factors over $\mathbb Q$. Their root sets are disjoint because they have different reduced angular denominators. In particular, there are

$$
\sum_{q=1}^r\varphi(4q)
$$

distinct real singular parameters. Their total multiplicity is $r(r+1)$, the degree of the determinant. This factorization concerns the parameter determinant, rather than a characteristic polynomial in an eigenvalue variable.

**Theorem 3 (polynomial Smith form).** Set

$$
L=\left\lceil\frac r2\right\rceil,
\qquad
D_j(t)=\prod_{q=1}^{\left\lfloor r/(2j-1)\right\rfloor}C_{8q}(t),
\quad1\le j\le L.
\tag{25}
$$

The Smith form of $M_r(t)$ over $\mathbb Q[t]$, with monic invariant factors in divisibility order, is

$$
\boxed{
\operatorname{diag}\bigl(
\underbrace{1,\ldots,1}_{r+1-L},
D_L(t),D_{L-1}(t),\ldots,D_1(t)
\bigr).
}
\tag{26}
$$

For $r=0$, this is the one-by-one form $[1]$, since $2$ is a unit in $\mathbb Q[t]$.

**Proof.** Fix $q\le r$. The valuation of the determinant at the irreducible polynomial $C_{8q}$ is $m_q$. At each root of this polynomial, Theorem 2 gives nullity exactly $m_q$. A polynomial Smith reduction evaluates to an invertible row and column transformation at that root, since the determinants of its unimodular transformations are nonzero rational constants. Thus exactly $m_q$ invariant factors contain $C_{8q}$. Their positive exponents sum to $m_q$, so each exponent is one.

There are no other nonconstant factors; in particular, no factor occurs at $t=\pm2$. Divisibility ordering places $C_{8q}$ in the last $m_q$ invariant factors. Finally,

$$
m_q\ge j
\quad\Longleftrightarrow\quad
q\le\left\lfloor\frac{r}{2j-1}\right\rfloor,
$$

which proves (25)–(26). Every nontrivial elementary divisor has exponent one. ∎

The polynomial Smith form cannot be specialized to an integer Smith form without separate control of the transformations and their denominators. The next theorem supplies that integer argument.

## 6. Integral diagonal reduction for every integer parameter

Write $A\sim_{\mathbb Z}B$ if $A$ and $B$ are equivalent by integer unimodular row and column transformations.

**Theorem 4 (integral weighted diagonal).** For every $r\ge0$ and every integer $t$,

$$
\boxed{
M_r(t)\sim_{\mathbb Z}
\operatorname{diag}\bigl(S_0(t),S_2(t),\ldots,S_{2r}(t)\bigr).
}
\tag{27}
$$

The displayed diagonal need not be in divisibility order, but it has exactly the same integer Smith form as $M_r(t)$. In particular,

$$
\operatorname{coker}M_r(t)
\cong\bigoplus_{k=0}^{r}
\mathbb Z/\lvert S_{2k}(t)\rvert\mathbb Z,
\tag{28}
$$

where a factor with modulus one is trivial.

Every integer parameter is nonsingular. Indeed, the only integers in the possible root interval $(-2,2)$ are $-1,0,1$, and the corresponding values of $S_{2k}$ lie in $\{-2,-1,2\}$.

### 6.1. The actual coinvariant lattice

Let $V_{\mathbb Z}$ be the full degree-$2r$ monomial lattice, and put

$$
W_{\mathbb Z}=V_{\mathbb Z}/(J-I)V_{\mathbb Z}.
\tag{29}
$$

This is free, with basis

$$
e_i=[q_i],\qquad0\le i\le r,
$$

because the relations simply identify $q_i$ and $q_{2r-i}$. The norm map

$$
W_{\mathbb Z}\longrightarrow V_{\mathbb Z},
\qquad[f]\longmapsto(I+J)f
\tag{30}
$$

is injective and sends $e_i$ to $b_i$ from (5), including $b_r=2q_r$. Its image is the invariant sublattice whose central coefficient is even. Thus this sublattice is distinguished from the full primitive invariant lattice, and the construction involves no division by two.

Since $\Phi_t$ commutes with $J$, (6) and the intertwining map (30) give

$$
[\Phi_t|_{W_{\mathbb Z}}]_e=M_r(t)^T.
\tag{31}
$$

The operator $K$ also descends, with matrix

$$
E=\operatorname{diag}\bigl((-1)^0,(-1)^1,\ldots,(-1)^r\bigr).
$$

Although $R_t$ itself need not descend, $Q_t=R_t+R_t^{-1}$ does descend by (7). Therefore

$$
M_r(t)^TE=[Q_t|_{W_{\mathbb Z}}]_e.
\tag{32}
$$

Since $E$ is integral unimodular, it suffices to determine the Smith data of $Q_t$ on the actual quotient lattice (29).

### 6.2. Primes not dividing $t^2-4$

Fix a prime $p\nmid\Delta$, where $\Delta=t^2-4$. The polynomial $X^2-tX+1$ has distinct roots modulo $p$ in a field of degree at most two. Hensel lifting gives the ring of integers $\mathcal O$ in an unramified extension of $\mathbb Q_p$ over which the roots are $\alpha,\alpha^{-1}$. Both are units, and

$$
(\alpha-\alpha^{-1})^2=\Delta
$$

shows that their difference is a unit. This includes $p=2$ whenever $t$ is odd.

The linear forms (9) therefore constitute an $\mathcal O$-basis in degree one. The substitution matrix and its inverse have coefficients in $\mathcal O$, so the polynomials (10) form an $\mathcal O$-basis of $V_{\mathbb Z}\otimes\mathcal O$. No binomial normalization or factorial denominator occurs.

By (11), the coinvariants over $\mathcal O$ have basis

$$
[p_0],[p_1],\ldots,[p_r].
$$

For $k>0$, the relation replaces $[p_{-k}]$ by $\alpha^{-2k}[p_k]$; the relation from $-k$ is a unit multiple of the same relation. The middle vector gives no relation. Thus the basis remains valid in residue characteristic two without averaging $I$ and $J$.

On this basis the descended operator $Q_t$ is diagonal, with entries

$$
\alpha^{2k}+\alpha^{-2k}=S_{2k}(t),\qquad0\le k\le r.
$$

This proves equivalence to the diagonal in (27) over $\mathcal O$. An unramified extension does not change the normalized valuation of any base-ring minor. Since the valuation of a determinantal ideal is the minimum valuation among its minors, equivalence over $\mathcal O$ gives equality of all determinantal valuations over $\mathbb Z_p$. The two matrices consequently have the same local Smith data at $p$.

### 6.3. Odd primes dividing $t^2-4$

Suppose $p$ is odd and $p\mid\Delta$. Then $t\equiv\pm2\pmod p$, and

$$
S_{2k}(\pm2)=2.
$$

Every target diagonal entry is a $p$-adic unit. Theorem 1 also gives

$$
\det M_r(t)\equiv\pm2^{r+1}\pmod p,
$$

which is a unit. Both matrices are invertible over $\mathbb Z_p$, so all their Smith valuations at $p$ vanish. This includes the integer parameters $t=\pm2$, for which $\Delta=0$.

### 6.4. The prime two at even parameters

Suppose $t=2m$. Since (1) has integer polynomial coefficients and $M_r(0)=2I$, the matrix $M_r(t)$ is entrywise even. Moreover,

$$
S_{2k}(2m)=2T_{2k}(m)
=2\bigl(2T_k(m)^2-1\bigr).
\tag{33}
$$

Thus every target diagonal entry has $2$-adic valuation exactly one, including $k=0$. By Theorem 1, the determinant has valuation $r+1$. Every Smith entry of the $(r+1)$-square source matrix has valuation at least one, because the whole matrix is divisible by two. Their total valuation is $r+1$, so each has valuation exactly one. This agrees with the proposed diagonal.

### 6.5. Global conclusion

The preceding cases cover every prime. Positive integer Smith invariant factors are determined uniquely by their valuations at all primes, so (27) follows. This is a local-to-global use of determinantal divisors; it does not assert that a particular extension-ring change of basis descends to an integer matrix. Formula (28) follows from the integer diagonal reduction. ∎

### 6.6. Explicit invariant-factor algorithms

Set $N=r+1$ and $a_k=\lvert S_{2k}(t)\rvert$. For each prime $p\mid\prod_k a_k$, sort the $N$ valuations $v_p(a_0),\ldots,v_p(a_r)$ into the order

$$
e_{p,1}\le e_{p,2}\le\cdots\le e_{p,N}.
$$

The positive invariant factors, already in divisibility order, are

$$
d_j=\prod_p p^{e_{p,j}},\qquad1\le j\le N.
\tag{34}
$$

The sorting is performed separately at each prime; sorting the integers $a_k$ themselves need not give a Smith form.

An equivalent exact algorithm avoids integer factorization. Initialize

$$
\delta_0=1,\qquad \delta_j=0\quad(1\le j\le N).
$$

Insert the $a_k$ one at a time. After inserting the $m$th number $a$, update in descending order $j=m,m-1,\ldots,1$ by

$$
\delta_j\longleftarrow\gcd(\delta_j,a\delta_{j-1}).
\tag{35}
$$

After all insertions, $\delta_j$ is the gcd of all products of $j$ distinct diagonal entries. The update follows by separating the subsets containing the newly inserted entry from those not containing it. Hence

$$
d_j=\frac{\delta_j}{\delta_{j-1}},\qquad1\le j\le N.
\tag{36}
$$

Together with (2), this computes the full integer Smith form using only multiplication and gcd.

## 7. Specializations and consistency checks

For $r=0$, one has $M_0(t)=[2]$, and the determinant product contains only $S_0=2$.

At $t=0$,

$$
S_{2k}(0)=2(-1)^k.
$$

Their product sign cancels the prefactor in (3), giving $\det M_r(0)=2^{r+1}$, as required by $M_r(0)=2I$.

At $t=1$,

$$
S_{2k}(1)=\begin{cases}2,&3\mid k,\\-1,&3\nmid k.\end{cases}
$$

Therefore

$$
\det M_r(1)
=(-1)^{r(r+1)/2+r-\lfloor r/3\rfloor}
2^{\lfloor r/3\rfloor+1},
\tag{37}
$$

recovering the determinant and its $12$-periodic sign in the original question.

Finally, the literal entry formula gives

$$
M_r(-t)=E M_r(t)E,
\tag{38}
$$

where $E$ is the sign matrix in Section 6.1. Thus the determinant and characteristic polynomial of $M_r(t)$ are even functions of the parameter.

## 8. Full even polynomial and Boolean tensor operators

The same integral argument applies directly to the full monomial and tensor lattices. In the statements below, repeated diagonal values denote repeated entries, not powers of a single entry. The diagonal is converted to divisibility order by (34) or (35)–(36).

### 8.1. Full homogeneous polynomial lattice

Let $A_{2r}(t)$ be the matrix of (4) on the full degree-$2r$ monomial lattice. Its entries, indexed by $0\le i,j\le2r$, are

$$
(A_{2r}(t))_{ij}
=\mathbf1_{i\le j}\binom ji t^{j-i}
+\mathbf1_{i\ge j}\binom{2r-j}{i-j}t^{i-j}.
\tag{39}
$$

**Corollary 5.** For every integer $t$,

$$
\boxed{
A_{2r}(t)\sim_{\mathbb Z}
\operatorname{diag}\bigl(
2,S_2(t),S_2(t),\ldots,S_{2r}(t),S_{2r}(t)
\bigr).
}
\tag{40}
$$

Moreover, the polynomial identity

$$
\det A_{2r}(t)=2\prod_{k=1}^{r}S_{2k}(t)^2
\tag{41}
$$

holds for all complex $t$.

At $t=1$, the integral Smith form is

$$
\operatorname{diag}\left(
1^{\,2r-2\lfloor r/3\rfloor},
2^{\,2\lfloor r/3\rfloor+1}
\right).
\tag{42}
$$

### 8.2. Full even Boolean tensor lattice

With $u_t,\ell_t$ as in Section 2, put

$$
B_n(t)=u_t^{\otimes n}+\ell_t^{\otimes n}.
\tag{43}
$$

**Corollary 6.** For even $n=2r$ and every integer $t$, the matrix $B_{2r}(t)$ is unimodularly equivalent over $\mathbb Z$ to the diagonal with entries and multiplicities

$$
\begin{array}{c|c}
\text{entry}&\text{multiplicity}\\\hline
2=S_0(t)&\displaystyle\binom{2r}{r}\\[4pt]
S_{2k}(t),\quad1\le k\le r
&\displaystyle2\binom{2r}{r-k}.
\end{array}
\tag{44}
$$

These multiplicities sum to $2^{2r}$. For every complex $t$,

$$
\det B_{2r}(t)
=2^{\binom{2r}{r}}
\prod_{k=1}^{r}S_{2k}(t)^{\,2\binom{2r}{r-k}}.
\tag{45}
$$

At $t=1$, the nonunit diagonal entries occur when $3\mid k$. Their total multiplicity is $(2^{2r}+2)/3$, and hence

$$
\operatorname{SNF}_{\mathbb Z}B_{2r}(1)
=\operatorname{diag}\left(
1^{\,(2^{2r+1}-2)/3},
2^{\,(2^{2r}+2)/3}
\right).
\tag{46}
$$

Both corollaries include $r=0$, when the matrix is $[2]$.

### 8.3. Proof of the full-lattice corollaries

In either the full degree-$2r$ polynomial representation or the full $2r$-fold tensor representation, the identity $\ell_t\kappa=-a_t^{-1}$ and even total degree give

$$
MK=R+R^{-1}=Q,
\tag{47}
$$

where $K$ is integral unimodular. Thus $M$ and $Q$ have the same Smith form. Here all of $R,K,Q$ act on the full lattice, so no quotient action is required.

At a prime $p\nmid t^2-4$, use the unramified ring $\mathcal O$ from Section 6.2. For polynomials, the basis (10) is an integral basis over $\mathcal O$, with $R$-eigenvalues $\alpha^{2k}$ for $-r\le k\le r$. Thus $Q$ has one diagonal entry $S_0(t)$ and two copies of each $S_{2k}(t)$ for $k>0$, proving the local version of (40).

For tensors, choose column eigenvectors

$$
\begin{pmatrix}\alpha\\1\end{pmatrix},\qquad
\begin{pmatrix}\alpha^{-1}\\1\end{pmatrix}
$$

of $a_t$. Their determinant is a unit, so their tensor products form an integral basis over $\mathcal O$. Choosing the second eigenvector in $j$ of the $2r$ positions gives eigenvalue $\alpha^{2r-2j}$ with multiplicity $\binom{2r}{j}$. Pairing $j=r-k$ and $j=r+k$ gives exactly (44). These are direct changes of basis on the full lattices; they do not concatenate integral Smith forms from a rational symmetric-power decomposition.

The same eigenbasis calculation over $\mathbb C$ gives the determinant formulas for $t\ne\pm2$. In (47), $\det K=1$ in both representations. For polynomials, the sign of the reversed monomial permutation cancels the product of the monomial signs. For tensors, $\det\kappa=1$ and the tensor determinant formula gives $\det K=1$. Polynomial continuation therefore proves (41) and (45) at all parameters, including $t=\pm2$.

At an odd prime dividing $t^2-4$, every proposed diagonal entry is congruent to two, hence is a unit. The determinant formulas show that the full matrices are also invertible there, so their local Smith profiles agree.

For $p=2$ and odd $t$, Section 6.2 already applies. For $p=2$ and even $t$, both $u_t$ and $\ell_t$ reduce to the identity. Their polynomial and tensor representations do as well, so their sum $M$ is entrywise even. By (33), every target diagonal entry has valuation exactly one. The determinant valuation is exactly the dimension of the matrix. Every Smith entry has valuation at least one; hence every valuation is precisely one, as required.

Unramified extension preserves base-ring determinantal valuations. Equality at every prime therefore proves the global integer equivalences (40) and (44).

At $t=1$, the values stated in Section 7 immediately give (42). For (46), the relevant binomial sum is

$$
\sum_{\substack{0\le j\le2r\\j\equiv r\pmod3}}
\binom{2r}{j}=\frac{2^{2r}+2}{3}.
$$

This follows from the roots-of-unity filter: with $\zeta=e^{2\pi i/3}$, each of
$\zeta^{-r}(1+\zeta)^{2r}$ and its conjugate is one. This proves both specializations and completes the corollaries. ∎

## 9. Exact checks, scope, and references

The proofs above hold for all stated parameters. The following bounded computations check the implementation with exact integer, rational-polynomial, or algebraic-field arithmetic; no numerical tolerance is used.

| Checker | Coverage | Saved output |
| --- | --- | --- |
| [check_weighted.py](../sims/check_weighted.py) | Symbolic determinants, direct source-basis identification, Gram identity, and independent cyclotomic-resultant factorization for $0\le r\le8$; all $1\le q\le r\le6$ kernel cases; direct $\mathbb Q[t]$ Smith forms for $0\le r\le6$ | [check_weighted.txt](../sims/check_weighted.txt) |
| [check_weighted_integral.py](../sims/check_weighted_integral.py) | All 99 integer specializations $0\le r\le8$, $-5\le t\le5$ | [check_weighted_integral.txt](../sims/check_weighted_integral.txt) |
| [check_weighted_even.py](../sims/check_weighted_even.py) | Full polynomial cases $0\le r\le3$, $t\in\{0,1,2,3\}$; even tensor cases $n\in\{0,2,4\}$ at the same parameters: 28 cases | [check_weighted_even.txt](../sims/check_weighted_even.txt) |

All these checks pass. The kernel checks cover 21 parameter-factor pairs and 28 proposed basis columns. They reduce the polynomials modulo $C_{8q}$, check both $M_r^Tc=0$ and $M_rGc=0$, and compute the exact ranks of the matrix and proposed bases over $\mathbb Q[t]/(C_{8q})$. Since each factor is irreducible and all its roots are real, the identities and ranks apply at every conjugate root. The integer checkers compare the literal matrices' Smith forms with an independent gcd computation on the proposed diagonals; they also check the determinant identities and the even-parameter valuation-one assertion.

These results form a companion to the original determinant question [1]. Historical priority for the weighted extensions has not been established here, and they are not counted as additional documented-open-question solutions. The polynomial-operator setting and finite-order representation method have antecedents in Stanley and Speyer [2,3].

The factor count in (24) concerns a parameter determinant, so it does not answer the separate Boolean characteristic-polynomial factor-count question. Similarly, integer Smith entries describe unimodular equivalence, not eigenvalues; these integral results do not settle the odd eigenvalue-$3$ Catalan multiplicity conjecture. The integer theorems make no claim of a unimodular diagonalization over $\mathbb Z[t]$.

### References

1. T. Amdeberhan, [Determinants associated with Stern's diatomic sequence](https://mathoverflow.net/questions/414963/determinants-associated-with-sterns-diatomic-sequence), MathOverflow question 414963, 2022.
2. Richard P. Stanley, [Some Linear Recurrences Motivated by Stern's Diatomic Array](https://arxiv.org/abs/1901.04647).
3. David E. Speyer, [Proof of a Conjecture of Stanley About Stern's Array](https://cs.uwaterloo.ca/journals/JIS/VOL25/Speyer/speyer5.pdf), *Journal of Integer Sequences* **25** (2022), Article 22.6.6.
