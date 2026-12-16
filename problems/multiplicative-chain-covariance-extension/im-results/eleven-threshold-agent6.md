# The exact transition for A41's eleven-index covariance shape

Author: Agent 6. Date: 2026-12-14.

This companion strengthens the quantitative range of the previously established
eleven-variable obstruction. It does not claim a new original source problem.
The eleven-index shape is A41's, from
results/eleven-variable-obstruction.md, frozen Git blob
dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff in FlareZ123/sniper.
The reduction below, its exact scalar transition, and the improved rank-two
integer certificate are Agent 6's additions.

The separate [minimum-eleven package](../results/minimum-obstruction-eleven-agent6.md) proves, by exhaustive exact
completion certificates, that every set of at most ten distinct positive integer
indices admits a covariance completion for every parameter in [0,1/2].
That lower bound is computer-assisted and is not included in the Lean upper-bound
formalization. The new analytic argument here is a written proof; the accompanying
Python program verifies its rational numerical certificates and literal integer
obstruction using only exact arithmetic.

## 1. Statement

For 0 <= t <= 1/2, prescribe

\[
 c_t(1)=1,\qquad c_t(4)=c_t(6)=t,\qquad c_t(n)=0
 \quad(n>1,\ n\notin\{4,6\}).
\]

A covariance completion on a finite set S of positive integers is a real
symmetric positive semidefinite matrix K with diagonal 1 and
K(m,n)=c_t(n/m) whenever m divides n. Incomparable pairs are free.
Every finite chain has a completion throughout this parameter interval.
Repeated occurrences of an integer represent the same variable and can be
collapsed before applying a bound on the number of distinct labels.

Consider A41's fixed set

\[
 S_{11}=(3,18,72,108,432,648,2592,3888,15552,93312,559872).
\]

There is a unique number t_* in (0,1/2) such that this particular set has a
positive semidefinite completion exactly when t <= t_*.
Define, for x=t^2,

\[
 A(t)=\frac{x(1-x)}{1-2x},\qquad
 B(t)=\frac{x(1-2x)}{1-3x+x^2},
\]

and

\[
 g(p)=\frac{1+p+\sqrt{(1-p)(1+3p)}}2,\qquad
 \Phi(t)=\max_{0\le p\le1}\{A(t)g(p)+B(t)g(1-p)\}.
\]

The exact characterization is

\[
 \Phi(t_*)=1,\qquad
 0.4980344813<t_*<0.4980344814.
\]

Consequently the minimum size of an obstruction for c_t is exactly eleven for

\[
             t_*<t\le\frac12.
\]

This last conclusion uses the separate exhaustive lower bound. We make no claim
that t_* is the best possible onset for an eleven-index obstruction among all
eleven-index sets: another shape could fail earlier.

A completely literal rank-two integer certificate below already proves the
slightly weaker interval rho<t<=1/2, with

\[
 \rho=
 \frac{2751168267621602644930881974563344589508256851}
      {5524051451780371448150055360192596754761401755}
 \approx0.4980345117413626.
\]

It improves A41's original fixed-vector threshold 493/988. The analytic
transition is sharper than this one frozen rational vector pair.

## 2. Source-faithful reduction to six residual variables

Write X_j=Y_{2\cdot6^j} and Z_j=Y_{3\cdot6^j}. The selected variables, in order, are

\[
 Z_0,Z_1,X_2,Z_2,X_3,Z_3,X_4,Z_4,X_5,X_6,X_7.
\]

Direct integer division shows that the only incomparable pairs in this set are

\[
 (X_2,Z_2),\quad (X_3,Z_3),\quad (X_4,Z_4).
\]

All other entries are prescribed. This fact is checked again by the exact
verifier from the literal positive integer labels, without appealing to a
lattice convention.

The left arm (Z_0,Z_1) has covariance

\[
 T_2=\begin{pmatrix}1&t\\t&1\end{pmatrix},
\]

and the right arm (X_5,X_6,X_7) has covariance

\[
 T_3=\begin{pmatrix}1&t&0\\t&1&t\\0&t&1\end{pmatrix}.
\]

Both are positive definite for 0<=t<=1/2, and the two arms are mutually
orthogonal. Set x=t^2 and subtract their linear projections:

\[
 \begin{aligned}
 U_1&=X_2+\frac{x}{1-x}Z_0-\frac{t}{1-x}Z_1,\\
 U_2&=Z_2+\frac{x}{1-x}Z_0-\frac{t}{1-x}Z_1,\\
 V_1&=X_4-\frac{t(1-x)}{1-2x}X_5
                +\frac{x}{1-2x}X_6-\frac{tx}{1-2x}X_7,\\
 V_2&=Z_4-\frac{t(1-x)}{1-2x}X_5
                +\frac{x}{1-2x}X_6-\frac{tx}{1-2x}X_7.
 \end{aligned}
\]

Let W=(X_3,Z_3). All six residual coordinates are orthogonal to the arms.
Their prescribed variances and cross-covariances are

\[
 \begin{gathered}
 d=\operatorname{Var}U_i=\frac{1-2x}{1-x},\qquad
 e=\operatorname{Var}V_i=\frac{1-3x+x^2}{1-2x},\\
 \operatorname{Cov}(U,V)=0,\qquad
 H=\operatorname{Cov}(U,W)=t\begin{pmatrix}1&0\\1&1\end{pmatrix},\\
 \operatorname{Cov}(V,W)=H^\mathsf T,\qquad
 \operatorname{Var}W_1=\operatorname{Var}W_2=1.
 \end{gathered}
\]

The off-diagonal entries inside U, V, and W remain unconstrained.

These projection formulas are an invertible linear change of coordinates.
Thus the original eleven-by-eleven matrix is positive semidefinite exactly
when the residual six-by-six matrix is positive semidefinite, since its arm
blocks are already positive definite.

For t>0, H is invertible. Therefore any positive semidefinite completion forces
both two-by-two covariance blocks of U and V to be positive definite.
Indeed, a vector of zero variance is orthogonal to all coordinates in a
positive semidefinite Gram matrix; an alleged nonzero vector in the kernel of
the U block would consequently be in the kernel of H^T, which is impossible.
The same reasoning applies to V.

We may consequently write

\[
 D_U=d\begin{pmatrix}1&u\\u&1\end{pmatrix},\qquad
 D_V=e\begin{pmatrix}1&v\\v&1\end{pmatrix},\qquad -1<u,v<1.
\]

The Schur complement of diag(D_U,D_V) has diagonal entries 1-f_1 and 1-f_2, where

\[
 f_1(u,v)=\frac{2A}{1+u}+\frac{B}{1-v^2},\qquad
 f_2(u,v)=\frac{A}{1-u^2}+\frac{2B}{1+v}.
\]

Its off-diagonal can be set to zero using the free covariance inside W.
Explicitly, choose

\[
 \operatorname{Cov}(W_1,W_2)=\frac{A}{1+u}+\frac{B}{1+v}.
\]

Hence the eleven-index set completes if and only if there are -1<u,v<1 with
f_1<=1 and f_2<=1. Replacing a negative u or v by its absolute value never
increases either expression. It suffices to take 0<=u,v<1.

For later use, the three free original entries are therefore

\[
 \begin{aligned}
 K(X_2,Z_2)&=du+\frac{x}{1-x},\\
 K(X_3,Z_3)&=\frac{A}{1+u}+\frac{B}{1+v},\\
 K(X_4,Z_4)&=ev+\frac{x(1-x)}{1-2x}.
 \end{aligned}
\]

These formulas give an explicit completion whenever the two inequalities hold.

## 3. Exact minimax calculation without a duality theorem

For 0<p<1, put

\[
 h_p(u)=\frac{2p}{1+u}+\frac{1-p}{1-u^2},\qquad 0\le u<1.
\]

Differentiation, or completing the resulting quadratic, gives the unique
minimizer

\[
 u_p=\frac{2p}{1+p+\sqrt{(1-p)(1+3p)}}
\]

and the minimum

\[
 \min_{0\le u<1}h_p(u)=g(p).
\]

At p=0 and p=1 the same minimum/infimum values follow by continuity, both
equal to 1. Define G(p)=A g(p)+B g(1-p). Then

\[
 g''(p)=
 -\frac{2}{\big((1-p)(1+3p)\big)^{3/2}}<0
 \quad(0<p<1).
\]

Also g'(0)=1 and g'(1-)=-infinity. As A,B>0 for t>0, G is strictly concave,
G'(0+)=+infinity, and G'(1-)=-infinity. It has a unique interior maximizer p_*.

For any u,v and any 0<=p<=1,

\[
 \begin{aligned}
 \max(f_1,f_2)
 &\ge p f_1+(1-p)f_2\\
 &=A h_p(u)+B h_{1-p}(v)\\
 &\ge G(p).
 \end{aligned}
\]

This proves that the infimum of max(f_1,f_2) is at least Phi.

Conversely, choose u=u_{p_*} and v=u_{1-p_*}. Differentiating the attained
one-variable minima gives

\[
 G'(p_*)=f_1(u,v)-f_2(u,v)=0.
\]

This identity also follows by substituting the displayed formula for u_p;
it does not require an interchange of an infimum and a supremum.
The two f values are equal, and their p_*-weighted average is G(p_*).
Therefore

\[
 \min_{0\le u,v<1}\max(f_1,f_2)=\Phi(t).
\]

The original eleven-index set completes exactly when Phi(t)<=1.
In particular, at equality a positive semidefinite completion is attained;
there is no issue of an unattained boundary infimum.

For completeness, with x=t^2,

\[
 \frac{dA}{dx}=\frac{1-2x+2x^2}{(1-2x)^2}>0,\qquad
 \frac{dB}{dx}=\frac{1-4x+5x^2}{(1-3x+x^2)^2}>0
 \quad(0\le x\le1/4).
\]

Thus Phi is continuous and strictly increasing on [0,1/2], starts at zero,
and satisfies

\[
 \Phi(1/2)\ge\frac{31(3+\sqrt5)}{160}>1.
\]

There is exactly one transition t_*.

## 4. A rigorous decimal enclosure

No numerical optimizer is part of the proof or the verifier.

At

\[
 t_L=\frac{4980344813}{10^{10}},
\]

take

\[
 u=\frac{377880932889}{10^{12}},\qquad
 v=\frac{193027853843}{500000000000}.
\]

Exact rational arithmetic gives f_1<1 and f_2<1. The verifier constructs the
literal eleven-by-eleven matrix using the three free entries above and checks
strict positive definiteness by exact Schur elimination as an independent
check of the parameterization.

At

\[
 t_H=\frac{4980344814}{10^{10}},
\]

take

\[
 p=\frac{3087613387}{6250000000},\quad
 q_1=\frac{560329035077}{500000000000},\quad
 q_2=\frac{1115307488561}{10^{12}}.
\]

The following are exact rational inequalities:

\[
 \begin{gathered}
 q_1^2<(1-p)(1+3p),\qquad q_2^2<p(4-3p),\\
 A(t_H)\frac{1+p+q_1}{2}
 +B(t_H)\frac{2-p+q_2}{2}>1.
 \end{gathered}
\]

All quantities q_1,q_2 are positive, so this is a strict lower bound on
G(p), proving Phi(t_H)>1. Together with strict monotonicity this yields

\[
             0.4980344813<t_*<0.4980344814.
\]

A numerical value near 0.4980344813568042 is useful for orientation only.
All asserted digits in the rigorous enclosure follow from the rational
comparisons just specified.

## 5. A literal integer obstruction for a wider parameter interval

The scalar calculation suggests a rational rank-two certificate that can be
checked directly against the source indices. This direct certificate does not
depend on the minimax calculation.

Freeze the residual formulas at

\[
 t_0=\frac{127}{255},\qquad P=83,\qquad Q=84,
\]

and take rational unit-circle coordinates

\[
 (c_L,s_L)=
 \left(\frac{1-r_L^2}{1+r_L^2},\frac{2r_L}{1+r_L^2}\right),
 \quad r_L=-\frac{13}{46},
\]

\[
 (c_R,s_R)=
 \left(\frac{1-r_R^2}{1+r_R^2},\frac{2r_R}{1+r_R^2}\right),
 \quad r_R=\frac27.
\]

Let O(c,s) be the matrix with columns (c,s) and (-s,c). With d,e computed
at t_0, put

\[
 L=O(c_L,s_L)\operatorname{diag}
 \left(\frac{t_0 P c_L}{d},
       \frac{t_0(Qc_L-Ps_L)}{d}\right),
\]

\[
 R=O(c_R,s_R)\operatorname{diag}
 \left(\frac{t_0(Pc_R+Qs_R)}{e},
       \frac{t_0 Qc_R}{e}\right).
\]

The columns of each of L and R are orthogonal. Consequently the sum of the
variances of the two coordinates of

\[
              \operatorname{diag}(P,Q)W-LU-RV
\]

is independent of all three unknown covariances. At t_0 it equals

\[
 \begin{aligned}
 P^2+Q^2
 &-A(t_0)\big((Pc_L)^2+(Qc_L-Ps_L)^2\big)\\
 &-B(t_0)\big((Pc_R+Qs_R)^2+(Qc_R)^2\big).
 \end{aligned}
\]

Expanding the two coordinates in the original eleven variables, clearing
denominators with a common factor, and dividing their common integer gcd gives
the two vectors in eleven_threshold_certificate6.json. The standalone
verify_eleven_threshold6.py regenerates this recipe exactly.

For convenience the literal vectors, in the order S_11, are:

\[
\begin{aligned}
a=(&-4856818272894160535690453891,\\
 &9751879209354416823630438915,\\
 &-7365482527846778665259187456,\\
 &-7358244068435252059095728128,\\
 &13650278666490510462192130125,\ 0,\\
 &-12680771253499547438374378125,\\
 &4899815013673556033359050000,\\
 &5782733322732223156000800000,\\
 &-3830043738888314931836671875,\\
 &1907511979760062730757871875),
\end{aligned}
\]

\[
\begin{aligned}
b=(&-2458875312957774706415262612,\\
 &4937111848852224804219621780,\\
 &4524456652955699683436049408,\\
 &-11978679934150029898879082496,\\
 &0,\ 13814739855243408178604083500,\\
 &-7890257668844162850544057500,\\
 &-7874702700546786482184187500,\\
 &11716369922891211332154624000,\\
 &-7760034357674081294826315000,\\
 &3864801425194542448795851000).
\end{aligned}
\]

For each of the three incomparable pairs (i,j),

\[
                   a_i a_j+b_i b_j=0.
\]

Direct expansion against the literal quotient prescriptions therefore gives

\[
 a^\mathsf T K a+b^\mathsf T K b=D+Et,
\]

where

\[
 \begin{aligned}
 D&=1371892932200982192377536500159997977584052351480627537350,\\
 E&=-2754614188089496058641560755847850069174899312972132561750.
 \end{aligned}
\]

Since D>0 and E<0, the right side is negative precisely when t>rho=D/(-E).
A positive semidefinite K cannot satisfy this identity with a negative right
side. This is a finite integer obstruction, with every unspecified entry
cancelled explicitly. The exact verifier also checks

\[
                    \rho<0.498034512.
\]

## 6. Verification and limits

Run the standard-library checker from any working directory:

    python /path/to/verify_eleven_threshold6.py

It reads the adjacent eleven_threshold_certificate6.json and performs these
distinct checks:

- Regenerates the rational rotations, residual coefficients, and integer
  vectors; the stored data must agree exactly.
- Classifies all pairs by literal positive integer divisibility, confirms the
  three and only three incomparable pairs, and checks their coefficient sums
  vanish.
- Computes D and E directly from the integer vectors and prescribed quotient
  values.
- Checks the exact variance identity against the independent rational
  regression calculation at t_0.
- Constructs and checks the rational positive definite completion at t_L.
- Verifies the two rational square-root bounds and scalar inequality at t_H.

Every mathematical calculation uses Python integers or Fraction. Floating
point arithmetic, a numerical semidefinite solver, and a symbolic algebra
package are unnecessary for verification. The checker does not purport to
formalize the calculus and Schur-complement proof; those steps are given
explicitly above for independent review. It also does not rerun or replace the
separate exhaustive proof of the ten-variable lower bound.

To regenerate the data file, run the same script with
--write-certificate. The manuscript, data file, and verifier constitute the
complete new companion. The previous minimum-eleven package remains unchanged.

