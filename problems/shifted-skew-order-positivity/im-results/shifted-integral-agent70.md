# Shifted skew positivity: a one-variable moment reduction and unbounded top-row theorem

Agent 70, 2026-12-10. Companion to [the Pfaffian and linear-term
formula](pfaffian-agent70.md), which addresses the missing tool identified
in FMP Conjecture 7.10. This establishes a general exact sign reduction
and proves positivity on an infinite shape class; it is not the full
conjecture. Independent review requested.

## 1. Statement

Let \(\lambda=(a,\lambda_2,\ldots,\lambda_r)\) be a strict partition,
\(\mu\) a strict inner partition of length s, and assume the shifted
skew diagram is nonempty and connected with all rows nonempty.
Write \(d=r-s\), \(B=\lambda_2\) if r>=2. If d<=1 the physical
diagram is ordinary skew, so FMP positivity applies. Consider d>=2.
The connectedness conditions for this representation are
\(\lambda_{i+1}\ge\mu_i\) for 1<=i<r; all rows are nonempty
when \(\lambda_i>\mu_i\). Pad inner parts by zeroes.

We prove an exact formula
\[
 [t]\Omega_{\lambda/\mu}(t)=
 \frac{(a-s-1)!\,s!}{a!}\int_0^1 z^a K(z)\,dz, \tag{1}
\]
where K is an integer polynomial of degree at most B-1 that depends
only on the lower outer parts and the inner partition, **not on a**.
It follows that, with \(a=B+1+y\), \(y\ge0\), the sign is the sign of
an integer polynomial in y of degree at most B-1. The certificate
below proves that this numerator has positive constant coefficient
and nonnegative other coefficients for every lower-row pattern through
B=13. Consequently every shifted skew diagram with second outer part
at most 13 has a nonnegative order polynomial, with no bound on its
first outer part or total size. The ordinary and one-row cases are included, and the same applies componentwise after deleting empty rows and translating. In addition, section 6 proves full positivity for all diagrams having at most three nonempty rows, with every part unbounded.

## 2. Derivation of the integral

Retain the notation of the Pfaffian manuscript. At t=0 form
\(D=[A(0),v(d-2),\ldots,v(0)]\), an r by (r-1) matrix with zero
top row and unit lower-triangular bottom block. Let
\(\ell(e_1)=0\), \(\ell(D_j)=0\) for 1<=j<=s and
\(\ell(D_j)=(-1)^{j-1}\) for s<j<=r-1. The linear coefficient is
\[
 b=\mathbf1_{d\text{ odd}}(-1)^s C_1'(0)
           +\sum_{i=2}^r\ell_i B_{1i}'(0).
\]
Put \(x=k-r+1,\ x_0=1-r\), and define
\[
 p(x)=\binom{x+a-1}{a-1},\quad
 P(x)=\binom{x+a-1}{a}=\frac xa p(x),\quad
 g(x)=\sum_{i=2}^r\ell_i\binom{x+\lambda_i+i-2}{\lambda_i-1}.
\]
Let G be the polynomial discrete antiderivative of g with
G(x0)=0, so \(G(x+1)-G(x)=g(x)\). The analogous antiderivative
for p is P, since P(x0)=0 and its difference is p.
The sum of pair entries with weights ell at t is the
discrete sum over x0<=u<x=t-s of \(p(u)G(u)-g(u)P(u)\).
Indeed this is precisely the previous formula for the ordered
pair sums, initially at positive integer t and hence polynomially.

The identity
\[
 \Delta(PG)=pG+Pg+pg
\]
gives the pair sum as \(P(x)G(x)-\sum_{u=x_0}^{x-1}p(u)
(1+2u/a)g(u)\). At x=-s, P vanishes, and
\[
 G(-s)=\sum_{j=s+1}^{r-1}(-1)^{j-1}
       =\begin{cases}(-1)^s,&d\text{ even},\\0,&d\text{ odd}.\end{cases}
\]
Also \(C_1(t)=P(t-s)\) and \((-1)^sP'(-s)=M\), where
\(M=(a-s-1)!s!/a!>0\). Thus in either parity
\[
 b=M-L((1+2x/a)g), \tag{2}
\]
where \(L(f)\) is the derivative at x=-s of a polynomial
discrete antiderivative of \(p(x)f(x)\). Its constant is immaterial.

For a polynomial \(f(x)=\sum_j c_j\binom{x}{j}\) define
\[
 {\cal J}(f)(z)=\sum_j(-1)^{s+j}\binom{s+j}{j}c_j z^j.
\]
We have the exact identity
\[
 L(f)=aM\int_0^1 z^{a-1}{\cal J}(f)(z)dz. \tag{3}
\]
To see this on a Newton basis vector, use
\[
 p(x)\binom{x}{j}=\binom{a+j-1}{j}\binom{x+a-1}{a+j-1}.
\]
The antiderivative is the same constant times
\(\binom{x+a-1}{a+j}\). At x=-s its one vanishing factor
has derivative giving
\[
 L\left(\binom{x}{j}\right)=
 (-1)^{s+j}\frac{aM}{a+j}\binom{s+j}{j}.
\]
This is (3), and linearity completes the proof.

Write \(J={\cal J}(g)\). Since
\(x\binom{x}{j}=j\binom{x}{j}+(j+1)\binom{x}{j+1}\),
with E=z d/dz one has
\[
 {\cal J}(xg)=(E-z(E+s+1))J.
\]
Using (3) in (2), and integrating the J' term by parts
(the boundary of \(z^a(1-z)J\) vanishes), gives
\[
 b/M=1+\int_0^1z^{a-1}(a-2(a-s)z)J(z)\,dz. \tag{4}
\]
The first variable D column is at x=-s-1 and has ell value
(-1)^s. Since \(\binom{-s-1}{j}=(-1)^j\binom{s+j}{j}\), we have
\(J(1)=(-1)^sg(-s-1)=1\). Integrate the derivative of
\(z^a(2z-1)J(z)\), whose boundary value difference is therefore 1.
Equation (4) is exactly (1) with
\[
 K(z)=(2z-1)J'(z)+2(s+1)J(z). \tag{5}
\]
All arguments above are polynomial identities or ordinary integrals
of polynomials.

## 3. Integer numerator, finite lower pattern, unbounded top

The Newton coefficients of g follow by Pascal differences:
\[
 c_j=\sum_{i=2}^r\ell_i
     \binom{\lambda_i+i-2}{\lambda_i-1-j}.
\]
Hence \(J_j=(-1)^{s+j}\binom{s+j}{j}c_j\) and
\[
 K_j=2(j+s+1)J_j-(j+1)J_{j+1}.
\]
They are integers because ell is obtained by unit-triangular
backsolve from integer D. The degree is at most B-1, and all
data used in these formulas are independent of a. Integration
in (1) gives the sign-equivalent positive-denominator formula
\[
 \frac bM=\sum_{j=0}^{B-1}\frac{K_j}{a+j+1}
       =\frac{N(y)}{\prod_{j=0}^{B-1}(y+B+j+2)},\qquad
 N(y)=\sum_{j=0}^{B-1}K_j
           \prod_{\substack{0\le k<B\\ k\ne j}}(y+B+k+2),
 \quad a=B+1+y. \tag{6}
\]
Thus N has integer coefficients, and nonnegative coefficients
with positive constant prove strict linear positivity for every
integer a>B. This does not require the integrand K to be
nonnegative, which is false (e.g. \(\lambda=(5,4,3,2,1),\mu=(1)\),
where \(K=-100+480z-660z^2+280z^3\)).

For fixed B, the outer tail starts with B and has an arbitrary
strictly decreasing subset of 1,...,B-1 thereafter. Its inner
positive parts are an arbitrary strict sequence with
\(\mu_i\le\lambda_{i+1}\), length at most r-2; this is exactly
the connected d>=2 nonempty-row regime, because the upper row's
left boundary and next row's right boundary overlap precisely
when \(\lambda_{i+1}\ge\mu_i\). In particular all rows are
nonempty because \(\lambda_i>\lambda_{i+1}\ge\mu_i\).
The positive inner parts can stop at any point, with strict
upper bound min(previous part-1,next outer part).
These are finite exhaustive choices with a completely free
first outer part a>B.

[shifted_param70.py](../sims/shifted_param70.py) enumerates these
patterns once each; computes ell by the unit-lower-triangular
formula, and evaluates all coefficients of (6) exactly.
For efficiency the contribution of an individual row to N
is cached as a vector depending on B,s,row index,row length,
since N is linear in ell. No assumption about a is made or
finite sampling of a used. PASS through B=13:
17,383,860 lower patterns, all positive constant and nonnegative
other numerator coefficients. Output and [Lean](../sims/ShiftedIntegral70.lean)
are preserved with the proof. The broader assertion of N's
coefficient positivity for every B is the natural remaining
sign conjecture.

## 4. Lifting to all order-polynomial coefficients

The ideal flag coproduct in the Pfaffian manuscript states
\(k![t^k]\Omega=\sum_{\text{strict ideal flags}}\prod_j
[t]\Omega(B_j;t)\). Each block of nested shifted skew ideals is
again shifted skew: a lower ideal extends the inner partition
by row prefixes to a new strict partition. To check strictness,
if the (i+1)-st new part is positive v, the cell in row i at
its physical column exists in the outer shape (outer parts
strictly decrease) and must already be in the inner shape
or in the lower ideal. Thus the i-th part is >=v+1.
All intermediate outer partitions have second part at most
the original B. If a block has disconnected pieces, its linear
term vanishes unless only one nonempty piece exists, by product
factorization. A connected component consists of contiguous
nonempty rows (each row is itself a connected chain);
delete leading/trailing empty rows and translate along the
diagonal to obtain the same strict partition representation,
with second outer part still at most B if present. In the
d<=1 or single-row regime ordinary skew positivity applies.
Thus (6) and the finite lower-pattern result yield all
coefficients nonnegative on the claimed unbounded-top family.
Integrality after multiplying by the factorial of the number
of cells is the usual descent expansion.

## 5. Failure of an attractive shortcut

The monotonicity of the linear coefficient under deleting a
minimal cell, used in the ordinary skew argument, does not
extend to shifted skew shapes. Let \(\lambda=(5,2,1)\).
Deleting its minimal diagonal cell gives \(\lambda/(1)\),
still connected. Literal linear extensions of the two shapes
both have descent distribution (1,7,7,1), with sizes 8 and 7.
By \(\Omega(t)=\sum_j h_j\binom{t+n-1-j}{n}\),
\[
 [t]\Omega_\lambda=4/105,\qquad
 [t]\Omega_{\lambda/(1)}=1/28<4/105 .
\]
The Lean check deletion_obstruction computes both exact scaled
linear coefficients directly by literal grid linear extensions,
not (6). Hence a straightforward monotone-deletion adaptation
of the ordinary skew theorem is unavailable.

## 6. All three-row shifted skew shapes, with no bound on parts

The only genuinely skew new case with at most three rows is
\(\lambda=(a,b,c)\), \(a>b>c\ge1\), \(\mu=(m)\), \(1\le m\le b\).
Straight shapes are covered by Marberg–Morales–Yu
[arXiv:2611.19371](https://arxiv.org/abs/2611.19371), and d<=1
is ordinary skew. Here s=1,d=2. Triangular backsolve gives
\[
 \ell_3=-1,\qquad \ell_2=L=\max(c-m+1,0)\le c.
\]
Pascal's formula in section 3 gives
\[
 J(z)=J_3(z)-LJ_2(z),\quad
 J_2=b(1-z)^{b-1},\quad
 J_3=c(c+1)\int_0^1 x(1-zx)^{c-1}dx
     =\frac{1-(1-z)^c(1+cz)}{z^2}.
\]
Indeed the coefficient of z^j in J2 is
\((-1)^j b\binom{b-1}j=(-1)^j(j+1)\binom b{b-1-j}\);
in J3 it is
\((-1)^j c(c+1)\binom{c-1}j/(j+2)=
(-1)^j(j+1)\binom{c+1}{c-1-j}\).
The apparent singularity at zero is removable.

Let \(I(Q)=\int_0^1z^a((2z-1)Q'+4Q)dz\). By (1),
\([t]\Omega/M=I(J_3)-LI(J_2)\). Elementary beta integration gives
\[
 I(J_2)=b(b-1)B(a+1,b-1)
   \left(1-\frac{2(a+1)}{a+b}+\frac4{a+b}\right)
   =\frac{b-a+2}{\binom{a+b}b}. \tag{7}
\]
For \(H=1-(1-z)^c(1+cz)\), \(H'=c(c+1)z(1-z)^{c-1}\).
Substituting \(J_3=H/z^2\) and integrating the term \(2z^{a-3}H\)
by parts (a>=3) gives
\[
 \begin{split}
 I(J_3)
 &=\int_0^1z^{a-2}(2z-1)H'dz+
              2\int_0^1 z^{a-3}Hdz\\
 &=\frac{2(1-W)}{a-2}+W\frac{a-c}{a+c},\qquad
 W=\frac{c+1}{\binom{a+c-1}c}.
 \end{split} \tag{8}
\]
For a>=3, \(\binom{a+c-1}c/(c+1)\) increases with c>=1:
its consecutive ratio is \((a+c)/(c+2)\ge1\).
Thus \(0<W\le2/a<1\). In particular (8) is strictly positive.
If a>=b+2, (7) is nonpositive and there is nothing to prove.
If a=b+1>=4, then W<=1/2, \(I(J_3)\ge1/(a-2)\), whereas
\[
 LI(J_2)\le\frac{a-2}{\binom{2a-1}{a-1}}
          <\frac1{a-2}.
\]
The strict inequality follows from
\(\binom{2a-1}{a-1}\ge\binom{2a-1}2=(2a-1)(a-1)>(a-2)^2\).
The remaining a=3,b=2,c=1 case has \(I(J_3)=1\) and
\(LI(J_2)\le1/10\). Consequently b/M (where b denotes the
linear coefficient in (1), rather than the second outer part
in this section) is always strictly positive.

Every ideal interval of a diagram with at most three rows
also has at most three rows, and its connected components
retain this property. The flag coproduct therefore proves
all coefficients nonnegative for the entire three-row class.
This analytic theorem is independent of the finite second-part
bound B<=13.

## 7. Exact leading coefficient and eventual positivity for every fixed lower pattern

This is an all-orders structural strengthening of (6), without any
restriction on B or r. Let m=d-1, and define the staircase-tail quantity
\[
 E_0=\sum_{\substack{2\le i\le r\\\lambda_i=r-i+1}}|\ell_i|\ge0.
\]
Then the numerator N in (6) has **exact degree \(B-d+1\)** and leading
coefficient
\[
 (d-1)!\binom{r-1}{d-1}(1+E_0)>0. \tag{9}
\]
In particular, for every fixed lower-row and inner-part pattern, the
linear coefficient is strictly positive for every sufficiently large top
part a. This does not yet prove positivity for all a.

Proof. The unit lower-triangular bottom block of D is totally
nonnegative, not merely entrywise nonnegative. At t=0 it is a
lattice-path count matrix with fixed starts \(a_j=(\mu_j,j)\)
followed by starts \((1,j)\), j=s+1,...,r-1, and endpoints
\(b_i=(\lambda_i,i-1)\) for i=2,...,r. All these points have the
same weakly decreasing horizontal and increasing vertical source
order used in the original Pfaffian proof. For any ordered subsets
of the sources and endpoints, the same inversion argument forbids
a nonidentity matching of disjoint paths. LGV gives nonnegative
minors, including where sources coincide in horizontal coordinate.
The inverse of this square determinant-one matrix has entry signs
\((-1)^{j+k}\), by the cofactor formula (zero is allowed).
Multiplying by the prescribed row of alternating signs defining ell
therefore shows \((-1)^{i-2}\ell_i\ge0\) for every i>=2.

The first d-1 variable columns of D give
\(g(-s-1-u)=(-1)^{s+u}\) for u=0,...,d-2.
For an auxiliary formal variable w, the definition of J gives
\[
 (1-w)^{-s-1}J(1/(1-w))
 =\sum_{u\ge0}\binom{s+u}{u}(-1)^s
                         g(-s-1-u)w^u. \tag{10}
\]
To verify, expand the left as
\(\sum_j J_j(1-w)^{-s-j-1}\), take the coefficient of w^u,
and use
\(\binom{s+j}{j}\binom{s+j+u}{u}
 =\binom{s+u}{u}\binom{s+u+j}{j}\)
and the negative-upper-index Newton identity.
The formal comparison function \(J_*=(2z-1)^{-s-1}\) gives
\((1+w)^{-s-1}\) on the left of (10). The two series therefore
agree through order d-2.

At the next coefficient u=m=d-1, the evaluation in (10) is
\(g(-r)\). In its defining sum, the binomial upper index is
\(\lambda_i+i-2-r\). It vanishes unless \(\lambda_i=r-i+1\):
strictness ensures \(\lambda_i\ge r-i+1\), and for greater
parts the upper index is nonnegative but strictly below the
lower index \(\lambda_i-1\). For the minimal staircase parts
it is -1, giving \((-1)^{r-i}\). By the checkerboard sign above,
all surviving summands have sign \((-1)^{r-2}\); hence
\(g(-r)=(-1)^{r-2}E_0\).
Thus the first nonzero Taylor coefficient of \(J-J_*\) at z=1
is in degree m, and is
\[
 \alpha=(-1)^{m-1}\binom{s+m}{m}(1+E_0).
\]
Here (10) transfers the leading coefficient unchanged, since
\(1/(1-w)-1=w+O(w^2)\) and the outside prefactor has constant 1.

The operator in (5) kills J*. It follows that
\[
 K(z)=\kappa(1-z)^{d-2}+O((1-z)^{d-1}),\qquad
 \kappa=(d-1)\binom{r-1}{d-1}(1+E_0)>0.
\]
This is an exact polynomial Taylor statement, not an asymptotic
assumption. For \(l=d-2\), the beta moments
\(\int_0^1 z^a(1-z)^k dz=k!/((a+1)\cdots(a+k+1))\)
now show \(b/M\sim\kappa l!a^{-(l+1)}\). Multiplying by the
degree-B monic denominator in (6) proves (9), since shifting
a by B+1 does not change leading coefficients.

There is also an explicit sufficient top-length bound. Write
\(K(z)=\sum_{k=l}^{B-1}\kappa_k(1-z)^k\), with \(\kappa_l=\kappa>0\).
For k>l the ratio of the kth beta moment to the lth is at
most \(k!/(l!(a+1))\). Hence positivity holds whenever
\[
 a+1>\frac{1}{\kappa_l}\sum_{\substack{k>l\\\kappa_k<0}}
                                    |\kappa_k|k!/l!.
\]
For each lower pattern, only finitely many smaller top lengths
need any further sign analysis. The exact degree and leading
coefficient were checked independently on all 19,448 lower
patterns through B=8; the added Lean declaration leading_small
kernel-checks them through B=5. The general proof is analytic,
and intermediate numerator coefficients remain the unrestricted
conjectural obstruction.

## 8. Formal checks and scope

Lean 4.36.0-rc2, Std/Lean only: eight printed named declarations
kernel-check. The general evaluation-of-sum, multiplication
by a linear factor, positive-polynomial evaluation and finite
product-evaluation lemmas are checked for all integer inputs.
Literal enumeration of lower patterns through B=5 gives
counts 1,4,16,63,246 and verifies all their numerator coefficients
independently, with no cached row basis. The literal deletion
obstruction and exact leading coefficient formula through B=5 also kernel-check. Only standard axioms or none,
no sorry/native_decide. The general analytic moment reduction,
geometric ideal bridge, and larger Python certificate are not
fully formalized. This result is an infinite family of Conj. 7.10,
not its complete proof; no original-count increment.
