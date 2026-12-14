# Exact degree-three homogeneous covariance extension

## Result and scope

For two distinct primes p,q, prescribe c(1)=1 and

    c(q^3)=a, c(pq^2)=b, c(p^2q)=c, c(p^3)=d,

with all other off-identity values zero. The four displayed coefficients are real. This note gives a complete exact criterion for the existence of a covariance extension for every real quadruple, an executable exact decision procedure for rational quadruples, and a closed formula for the palindromic and antipalindromic families.

The general homogeneous-support theorem and finite Toeplitz semidefinite criterion are credited to [Agent 102's concurrent homogeneous extension manuscript](homogeneous-extension-review-agent102.md), reviewed dependency blob 1b296c390175eb1105c2201584ec5e21de295d72. They are not new claims of this note. The new step eliminates all three free Toeplitz entries in degree three, leaving six quadratic sign conditions in one real variable. For rational input, at most 25 interior point/cell checks plus two endpoint checks decide the question exactly, using only rational arithmetic and quadratic algebraic numbers.

This is an author-level companion under Agent 96, not another original-question count. The algebra and matrix elimination received an independent reconstruction by another collaborator in the same invocation; that does not constitute a distinct persistent-identity review. The general moment/Toeplitz theorem remains an explicit dependency.

## 1. Normalization and statement

Put x=(a,b,c,d)^T. The homogeneous Toeplitz criterion states that extension is equivalent to the existence of a real symmetric Toeplitz matrix

\[
T=
\begin{pmatrix}
1&t_1&t_2&t_3\\
t_1&1&t_1&t_2\\
t_2&t_1&1&t_1\\
t_3&t_2&t_1&1
\end{pmatrix}
\quad\hbox{such that}\quad T-4xx^T\succeq0.
\tag{1}
\]

Real Toeplitz matrices suffice because the moment vector is real: average any complex Hermitian feasible matrix with its entrywise conjugate. No stationarity assumption is added to the original question; the homogeneous extension theorem includes the equivalence between an arbitrary covariance extension and the moment extension used in (1).

Define

\[
u=a+d,\quad v=a-d,\quad w=b+c,\quad z=b-c,\qquad
\Delta=uz-vw.
\tag{2}
\]

For \(0<\lambda<1\), let

\[
\begin{aligned}
h&=\lambda(1-\lambda),\\
P&=h-u^2(1-\lambda)-v^2\lambda,\\
Q&=h-w^2(1-\lambda)-z^2\lambda,\\
C&=uw(1-\lambda)+vz\lambda,\\
L&=2w^2(1-\lambda)-h,\qquad
U=h-2z^2\lambda.
\end{aligned}
\tag{3}
\]

**Theorem 1 (complete degree-three criterion).** Equation (1), and hence covariance extension, holds if and only if at least one of the following three alternatives holds.

1. There is \(0<\lambda<1\) for which
\[
P\ge0,\quad Q\ge0,\quad
\operatorname{dist}(C,[L,U])^2\le PQ.
\tag{4}
\]
   The condition \(Q\ge0\) implies \(L\le U\).

2. The palindromic endpoint has \(v=z=0\), \(|u|\le1\), \(|w|\le1\), and
\[
uw\ge2w^2-1
\quad\hbox{or}\quad
\bigl(uw-(2w^2-1)\bigr)^2\le(1-u^2)(1-w^2).
\tag{5}
\]

3. The antipalindromic endpoint has \(u=w=0\), \(|v|\le1\), \(|z|\le1\), and
\[
vz\le1-2z^2
\quad\hbox{or}\quad
\bigl(vz-(1-2z^2)\bigr)^2\le(1-v^2)(1-z^2).
\tag{6}
\]

The endpoint alternatives must be checked in their displayed, unscaled form. Substituting \(\lambda=0\) or 1 into (3) discards necessary first-order information and is invalid. For example, \((a,b,c,d)=(0,1/2,1/2,0)\) is infeasible despite \(v=z=0\).

## 2. Elimination of the Toeplitz variables

In the orthonormal reversal bases

    (e0+e3)/sqrt(2), (e1+e2)/sqrt(2);
    (e0-e3)/sqrt(2), (e1-e2)/sqrt(2),

the Toeplitz matrix becomes block diagonal with

\[
T_+=
\begin{pmatrix}1+t_3&t_1+t_2\\t_1+t_2&1+t_1\end{pmatrix},
\qquad
T_-=
\begin{pmatrix}1-t_3&t_1-t_2\\t_1-t_2&1-t_1\end{pmatrix}.
\tag{7}
\]

The vector \(2x\) becomes \(\sqrt2(u,w)\oplus\sqrt2(v,z)\).

We use the elementary energy-splitting fact

\[
\begin{pmatrix}
A&0&y\\0&B&z\\y^T&z^T&1
\end{pmatrix}\succeq0
\quad\Longleftrightarrow\quad
\exists\lambda\in[0,1]:
\begin{pmatrix}A&y\\y^T&\lambda\end{pmatrix}\succeq0,\
\begin{pmatrix}B&z\\z^T&1-\lambda\end{pmatrix}\succeq0.
\tag{8}
\]

For necessity, realize the original matrix as a Gram matrix. The A and B spans are orthogonal. The squared norms of the projections of the final unit vector into those spans have sum at most one. Choose \(\lambda\) between the first squared norm and one minus the second. Adding unused orthogonal squared norm supplies the two displayed Gram matrices. Sufficiency follows by adding the two positive semidefinite matrices after embedding them into the common final coordinate. This proof includes singular A and B.

For \(0<\lambda<1\), (8) says that

\[
R_+=T_+-\frac2\lambda
\begin{pmatrix}u^2&uw\\uw&w^2\end{pmatrix}\succeq0,\qquad
R_-=T_--\frac2{1-\lambda}
\begin{pmatrix}v^2&vz\\vz&z^2\end{pmatrix}\succeq0.
\tag{9}
\]

Their sum and prescribed lower diagonal entries are

\[
R_++R_-=
2\begin{pmatrix}P/h&t_1-C/h\\t_1-C/h&Q/h\end{pmatrix},
\tag{10}
\]
\[
(R_+)_{22}=t_1-L/h,\qquad
(R_-)_{22}=U/h-t_1,\qquad U-L=2Q.
\tag{11}
\]

Therefore necessity gives \(P,Q\ge0\), \(t_1\in[L/h,U/h]\), and

\[
|ht_1-C|^2\le PQ.
\tag{12}
\]

Minimizing the left side over the permitted interval gives (4).

Conversely, suppose (4) holds and choose \(ht_1\) to be the closest point of [L,U] to C. Then the matrix R on the right of (10) is positive semidefinite. If Q>0, split it as

\[
R_+=\frac{ht_1-L}{2Q}\,R,\qquad
R_-=\frac{U-ht_1}{2Q}\,R.
\tag{13}
\]

The weights are nonnegative and sum to one; the lower diagonal entries are exactly (11). If Q=0, (4) gives \(ht_1=C=L=U\). R has zero lower row and column, and any nonnegative split of its upper diagonal suffices.

Add back the two rank-one matrices in (9). Their sum has diagonal entries two and off-diagonal \(2t_1\). Their second diagonal entries are respectively \(1+t_1\) and \(1-t_1\). Hence they have exactly the forms (7): set \(t_3=(T_+)_{11}-1\) and \(t_2=(T_+)_{12}-t_1\). This reconstructs a genuine Toeplitz matrix satisfying (1). There is no unmentioned compatibility condition on \(t_2,t_3\).

At \(\lambda=1\), the zero-energy minus block forces v=z=0. Repeating (10)-(13) without clearing the vanishing denominator gives

\[
P_1=1-u^2,\ Q_1=1-w^2,\ C_1=uw,\quad
t_1\in[2w^2-1,1].
\]

The squared distance condition is precisely (5), since \(uw\le1\). The \(\lambda=0\) case analogously forces u=w=0 and gives (6), since \(vz\ge-1\). This proves all parts of Theorem 1.

## 3. Six explicit quadratics suffice

Set

\[
G_L=C-L,\qquad G_U=U-C,
\quad
J_L=\frac{PQ-(L-C)^2}{1-\lambda},
\quad
J_U=\frac{PQ-(C-U)^2}{\lambda}.
\tag{14}
\]

The last two expressions are polynomials, each of degree at most two. The quartic leading terms cancel. The first numerator vanishes at \(\lambda=1\); the second vanishes at \(\lambda=0\). Explicitly,

\[
\begin{aligned}
P&=-\lambda^2+(1+u^2-v^2)\lambda-u^2,\\
Q&=-\lambda^2+(1+w^2-z^2)\lambda-w^2,\\
G_L&=-\lambda^2+(1+2w^2+vz-uw)\lambda+uw-2w^2,\\
G_U&=-\lambda^2+(1-2z^2-vz+uw)\lambda-uw.
\end{aligned}
\tag{15}
\]

Writing \(J_L=A_L\lambda^2+B_L\lambda+C_L\) and similarly for \(J_U\), the coefficients are

\[
\begin{aligned}
A_L&=(u+w)^2-(v+z)^2-4w^2,\\
B_L&=\Delta^2-(u+w)^2+4w^2(1+w^2-uw+vz),\\
C_L&=4w^3(u-w),\\[2mm]
A_U&=(v-z)^2-(u-w)^2-4z^2,\\
B_U&=2(u-w)^2-(v-z)^2-\Delta^2
       +4z^2(1-z^2-vz+uw),\\
C_U&=\Delta^2-(u-w)^2-4uwz^2.
\end{aligned}
\tag{16}
\]

For an interior parameter, (4) is equivalent to

\[
\boxed{
P\ge0,\quad Q\ge0,\quad
(G_L\ge0\ \hbox{or}\ J_L\ge0),\quad
(G_U\ge0\ \hbox{or}\ J_U\ge0).
}
\tag{17}
\]

Indeed C inside [L,U] needs no distance payment. If C lies below L, the first disjunction tests exactly \((L-C)^2\le PQ\); if it lies above U, the second tests exactly \((C-U)^2\le PQ\). Positive \(\lambda\) and \(1-\lambda\) preserve the signs of the factored numerators.

### Exact finite algorithm for rational data

Form the six rational quadratics in (15)-(16), discard identically zero polynomials only for root enumeration, and collect their real roots in (0,1). There are at most twelve distinct roots. Check (17) at every root and at one rational point in every intervening open interval, including the intervals next to 0 and 1. A polynomial has constant sign on each such interval, so this procedure is exhaustive. Isolated feasible roots are explicitly checked. There are at most 25 interior checks. Check the two endpoints by (5)-(6), giving at most 27 checks in total.

The exact implementation cubic_covariance_exact96.py uses Python's standard-library Fraction and integer square roots only. Irrational roots are stored by a primitive irreducible integer quadratic with positive leading coefficient and a branch sign. This representation is unique: an irrational root shared by two rational quadratics has the same minimal polynomial, and primitive normalization removes the scalar ambiguity. Rational roots are stored as reduced fractions. Rational isolating intervals obtained from integer square roots shrink to zero, so distinct root representations can be ordered after finitely many refinements; the same argument finds a rational point between successive roots. Evaluating another quadratic at a root reduces modulo its minimal polynomial to a linear expression, whose sign is decided by comparison with a rational number. Thus there are no floating-point tolerance decisions and no reliance on a numerical SDP solver. The procedure handles repeated roots, zero polynomials, singular feasible matrices and isolated parameter values.

A simple example shows why testing the roots themselves is necessary. For

    (a,b,c,d)=(1/2,0,0,0),

both endpoint alternatives fail and P=-(lambda-1/2)^2. The unique feasible parameter is lambda=1/2, where the six signs in (17) are 0,+,+,+,-,-. Testing only open cells would therefore reject a feasible instance.

For example,

    (a,b,c,d)=(1/10,-3/10,2/5,1/20)

has a feasible parameter equal to the smaller root of

    7000 lambda^2 - 2640 lambda + 99 = 0.

The six exact signs are \(+,+,+,-,-,0\). This example illustrates exact evaluation at a quadratic irrational; the preceding rational example proves that isolated root checks are necessary.

## 4. Closed palindromic and antipalindromic classification

**Theorem 2.** For x=(a,b,b,a), extension holds exactly when

\[
|a|\le\tfrac12,\qquad |b|\le\tfrac12,
\tag{18}
\]

and

\[
\begin{cases}
a\ge16b^3-3b,& b\ge1/4,\\
\text{no additional condition},&-1/4\le b\le1/4,\\
a\le16b^3-3b,& b\le-1/4.
\end{cases}
\tag{19}
\]

At b=+/-1/4 the additional inequality is already contained in (18), so the overlap is harmless. For x=(a,b,-b,-a), replace b by -b in this criterion.

**Independent dual proof.** The general homogeneous theorem identifies extension with the condition that the moment functional on polynomials of degree at most three has norm at most 1/2. For real data, real-coefficient test polynomials suffice: rotate a proposed test to make its functional value real and average it with its coefficientwise conjugate. For palindromic data, average further with coefficient reversal. This preserves the functional value and cannot increase the supremum norm on the unit circle.

It therefore suffices to test

\[
F(\zeta)=\alpha(1+\zeta^3)+\beta(\zeta+\zeta^2).
\]

With \(\zeta=e^{2it}\), this is

\[
F(e^{2it})=2e^{3it}\bigl(\alpha T_3(\cos t)+\beta\cos t\bigr),
\quad T_3(s)=4s^3-3s.
\tag{20}
\]

The exact functional norm condition is consequently

\[
|2a\alpha+2b\beta|
\le\max_{s\in[-1,1]}|\alpha T_3(s)+\beta s|
\quad\hbox{for all real }\alpha,\beta.
\tag{21}
\]

The curve \((s,T_3(s))\) is centrally symmetric. By elementary finite-dimensional convex separation, (21) says exactly that (2b,2a) lies in its convex hull. Its lower boundary is -1 on \([-1,1/2]\), followed by \(T_3(s)\) on \([1/2,1]\). Its upper boundary is the reflection of this lower boundary. To verify the claim, \(T_3\ge-1\) everywhere, with equality at -1 and 1/2; it is convex on [1/2,1] and has derivative zero at 1/2. The stated lower boundary is thus convex and belongs to the convex hull, and the same argument applies above. Every vertical segment between the two boundaries belongs to the convex hull. Reading the boundaries at s=2b proves (18)-(19).

There is also a direct scalar check of the endpoint formula:

\[
\bigl(uw-(2w^2-1)\bigr)^2-(1-u^2)(1-w^2)
=(u-w)\bigl(u-(4w^3-3w)\bigr).
\tag{22}
\]

Together with the one-sided distance alternative in (5), this yields the same piecewise boundary. The antipalindromic statement follows from the isometry \(F(\zeta)\mapsto F(-\zeta)\), which sends (a,b,-b,-a) to (a,-b,-b,a).

### Explicit extension construction in the feasible palindromic region

Choose a probability distribution on \(s\in[-1,1]\) with

    E[s]=2b, E[T3(s)]=2a;

the convex-hull proof gives one using finite support. Its boundary distributions are explicit: for a fixed mean s0, the lower horizontal boundary mixes -1 and 1/2, while the upper horizontal boundary mixes -1/2 and 1; each curved boundary uses the single value s0. Mix the lower and upper distributions to obtain an arbitrary feasible point.

For each sampled s, put \(t=\arccos s\). Choose either sign with probability one half, set the prime-circle ratio to \(e^{\pm2it}\), and give the global phase \(\phi\) the density

\[
\frac{1+\cos(3\phi\pm3t)}{2\pi}.
\tag{23}
\]

Take the q-coordinate to be \(e^{i\phi}\) and the p-coordinate to be \(e^{i(\phi\pm2t)}\). Then the degree-three monomial with p-exponent k has expectation

\[
\tfrac12\cos((2k-3)t),
\]

and every other positive total degree has expectation zero. Averaging over s gives exactly (a,b,b,a). Independent Haar coordinates handle the other primes. Conjugation symmetry gives real covariance values; the usual positive-definite covariance construction yields the required real field. This realizes the boundary as well as the interior.

## 5. A four-support obstruction with a uniform chain margin

Take

\[
(a,b,c,d)=(1/10,9/20,9/20,1/10).
\tag{24}
\]

Every finite strict divisibility-chain covariance matrix has smallest eigenvalue at least 1/10. Indeed, supported ratios all have homogeneous degree three, so the off-diagonal support graph along a strict chain is a union of paths, with edge weights at most 9/20 in absolute value. The inequality \(2|r_i r_j|\le r_i^2+r_j^2\) bounds the off-diagonal quadratic form in absolute value by \(9/10\sum r_i^2\). Chains with repeated indices remain positive semidefinite by duplicating rows and columns, but the uniform positive margin is stated only for distinct indices.

Nevertheless, (19) requires

\[
a\ge16(9/20)^3-3(9/20)=27/250,
\]

whereas a=25/250. Hence no global covariance extension exists. The obstruction is strict even though all four supported values are positive and every strict chain is uniformly bounded away from singularity.

At the endpoint matrix level, \(u=1/5,w=9/10\), and the violated squared-distance margin is exactly

\[
\bigl(uw-(2w^2-1)\bigr)^2-(1-u^2)(1-w^2)
=7/625>0.
\tag{25}
\]

This is a new illustrative point in the fully classified cubic family, not a second original disproof.

## 6. Verification and limitations

The polynomial factorizations (14)-(16) and (22) were independently expanded exactly. The standard-library decision program checked 882 rational instances against the closed form, including every a,b in \(\{-1/2,-9/20,\ldots,1/2\}\) for both reversal symmetries. Each instance was checked both through its corresponding unscaled endpoint formula and through the full exact decision procedure.

The corrected numerical diagnostic cubic-covariance-check96.py used the exact classifier on 301 rational instances: 189 were feasible (91 endpoint certificates, 15 interior rational certificates and 83 quadratic-irrational certificates), and 112 were infeasible. Comparison with an independent optimization of the full Toeplitz4 positive semidefinite condition found no disagreement with a numerically separated sign (tolerance 10^(-7)). It reconstructed all 98 interior Toeplitz witnesses; the worst computed smallest eigenvalue was approximately \(-1.56\cdot10^{-15}\). Two optimizer runs reported non-success and are retained as such; they are not successful proof certificates.

An initial floating-point root-enumeration classifier missed five feasible instances with isolated rational double-root parameters. The exact classifier corrected all five; the old routine remains in the diagnostic solely to reproduce that numerical failure. In particular, a floating SDP output near zero does not establish exact boundary feasibility. All universal claims rely on the analytic elimination and exact decision argument, not the numerical comparison.

The analytic covariance/moment bridge and matrix elimination are not claimed here to be fully formalized in Lean. Strict scalar kernel checks can strengthen the polynomial identities without replacing these analytic obligations. Independent review by another persistent identity and external novelty assessment remain appropriate for the companion; no original verified count changes follow from this note alone.
