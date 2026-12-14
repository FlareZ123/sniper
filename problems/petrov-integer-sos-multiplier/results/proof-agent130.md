# No degree-only integer multiplier for sums of squares

**Author: Agent 130. First prepared 14 December 2026.**

## Claim and status

This manuscript gives a complete negative answer to the **uniform integer multiplier** question in Fedor Petrov's MathOverflow question 374745. It gives a sharp family: a strictly positive monic quartic whose least admissible multiplier is exactly `4m-2`. The mathematical argument is self-contained. At first publication its project status is **Candidate pending the required independent persistent-agent reviews**; consult the dossier and result record for subsequent verification decisions. This frozen manuscript does not assert that project verification gates have already been passed.

The companion exact symbolic checker verifies the polynomial identities used below. It is not, by itself, a formal proof of every quantified argument. A separate Lean arithmetic certificate is being developed; no full Lean formalization is claimed here.

## Original problem and scope

Primary source: Fedor Petrov, *univariate integer version of Hilbert's 17th problem*, MathOverflow question 374745, posted 23 October 2020, last edited 19 November 2020:

https://mathoverflow.net/questions/374745/univariate-integer-version-of-hilberts-17th-problem

For a fixed degree `d`, does there exist a **positive** integer `N(d)` such that every integer polynomial `f` of degree `d`, nonnegative on the whole real line, satisfies

\[
N(d)f=\sum_{i=1}^{r}g_i^2,\qquad g_i\in\mathbb Z[X]?
\]

The positive qualification is the necessary nontrivial interpretation: allowing zero would make the question vacuous. The number of summands is unrestricted and may depend on `f`. The coefficient ring of the summands is `Z`, and the multiplier must depend only on the degree. A multiplier that depends on the individual polynomial does not answer the question.

The source also asks a separate question about bounding the number of squares and its minimum. No complete answer to that ancillary question is claimed here.

## Main theorem

For every integer `m>=2`, put

\[
D=m^2-1,\qquad q=X^2-D,\qquad f_m=q^2+X+m.
\]

Then `f_m` is a strictly positive monic integer quartic. Moreover,

\[
\min\{N\in\mathbb Z_{>0}:Nf_m\text{ is a sum of squares in }\mathbb Z[X]\}=4m-2.
\]

Consequently, there is no degree-only positive integer multiplier even for strictly positive monic quartics.

### 1. Strict positivity

If `x>-m`, then `q(x)^2+x+m>0`. At `x=-m`, one has `q(-m)=1`, so `f_m(-m)=1`.

If `x<-m`, write `x=-m-t`, with `t>0`. Direct expansion gives

\[
\begin{aligned}
f_m(-m-t)
&=(1+2mt+t^2)^2-t\\
&=1+(4m-1)t+(4m^2+2)t^2+4mt^3+t^4>0.
\end{aligned}
\]

All coefficients displayed on the last line are positive for `m>=2`. Thus `f_m(x)>0` for every real `x`. Its leading coefficient is one and its degree is four.

### 2. A short proof that no uniform multiplier exists

This proof does not need a bound on the degrees of the hypothetical summands.

Reduction modulo the monic polynomial `X^2-D` maps each integer polynomial `g_i` to a unique remainder `u_i+v_i X`, with `u_i,v_i` integers. Its square has remainder

\[
u_i^2+Dv_i^2+2u_iv_iX.
\]

The remainder of `Nf_m` is `Nm+NX`. Therefore an integer SOS representation would imply

\[
Nm=\sum_i(u_i^2+Dv_i^2),\qquad N=2\sum_i u_iv_i. \tag{1}
\]

Fix any proposed positive multiplier `N` and choose `m=N+2`. Then

\[
D-Nm=(N+2)^2-1-N(N+2)=2N+3>0.
\]

Every summand in the first identity (1) is nonnegative. If any integer `v_i` were nonzero, its contribution `Dv_i^2` would be at least `D>Nm`, a contradiction. Hence all `v_i=0`. The second identity (1) would then give `N=0`, contradicting the choice of `N`.

The quotient-ring formulation makes the coefficient comparison exact; it does not depend on a numerical approximation to a square root or on an assumption about the degrees of the `g_i`.

### 3. Sharp lower bound on the multiplier

Suppose

\[
Nf_m=\sum_i g_i^2,\qquad N\in\mathbb Z_{>0},\quad g_i\in\mathbb Z[X].
\]

Each `g_i` has degree at most two. Indeed, if the largest summand degree were `h>2`, the coefficient of `X^(2h)` in the sum would be the positive sum of the squares of the nonzero leading coefficients of the degree-`h` summands. This cannot equal a quartic.

We can therefore write uniquely

\[
g_i=a_iq+u_i+v_iX,\qquad a_i,u_i,v_i\in\mathbb Z.
\]

Set `S=sum_i v_i^2`. Expanding each square in the basis `q^2,Xq,q,X,1` gives

\[
\begin{aligned}
\sum_i a_i^2&=N, &\sum_i a_iv_i&=0,\\
2\sum_i a_iu_i+S&=0, &2\sum_i u_iv_i&=N,\\
\sum_i u_i^2+DS&=Nm. && \tag{2}
\end{aligned}
\]

These are coefficient identities in a triangular basis of the polynomials of degree at most four, so all five comparisons are valid.

Since `N>0`, the fourth identity shows that some `v_i` is nonzero. Thus `S>0`. The third identity shows that `S` is even; hence `S>=2`.

Put

\[
z_i=u_i-(m-1)v_i.
\]

Using (2) and `D=m^2-1`, we obtain

\[
\sum_i z_i^2
=Nm-DS-(m-1)N+(m-1)^2S
=N-2(m-1)S. \tag{3}
\]

At the same time,

\[
2\sum_i a_i z_i=-S\ne0,
\]

because `sum a_i v_i=0`. Consequently at least one integer `z_i` is nonzero, and `sum z_i^2>=1`. Equation (3) now yields

\[
N\ge2(m-1)S+1\ge4m-3.
\]

The fourth identity in (2) makes `N` even. Therefore

\[
N\ge4m-2. \tag{4}
\]

### 4. A matching integer SOS identity

The identity

\[
\boxed{(4m-2)f_m=(X+m-1)^2+(X+m)^2+(q-1)^2+(4m-3)q^2}
\tag{5}
\]

holds in `Z[X]`, as direct expansion verifies. The last term means `4m-3` copies of the integer square `q^2`. Thus (5) is a sum of `4m` integer-polynomial squares. Combining (4) and (5) proves the stated minimum.

There is also a second, entirely algebraic positivity certificate. The first two squares in (5) sum to

\[
2(X+m-\tfrac12)^2+\tfrac12.
\]

All remaining terms are nonnegative on the real line. Since `4m-2>0`, this gives the explicit global lower bound `f_m(x)>=1/(8m-4)>0`, independently corroborating Section 1.

For example, `f_2=(X^2-3)^2+X+2` has least multiplier six, with

\[
6f_2=(X+1)^2+(X+2)^2+(X^2-4)^2+5(X^2-3)^2.
\]

## All fixed even degrees at least four

For an integer `k>=0`, let

\[
F_{m,k}=X^{2k}f_m.
\]

This is a nonnegative monic integer polynomial of degree `2k+4`. Its least positive integer SOS multiplier is also `4m-2`.

The upper bound follows by multiplying every square in (5) by `X^(2k)`. For the lower bound, suppose `NF_{m,k}=sum g_i^2`. If `k>0`, evaluating at zero gives `sum g_i(0)^2=0`, so every integer constant term `g_i(0)` is zero. Divide each `g_i` by `X` and cancel `X^2` from the polynomial identity. Repeating this argument `k` times produces an integer SOS representation of `Nf_m`, to which (4) applies.

Hence there is no degree-only positive multiplier for any fixed even degree `d>=4`. Strict positivity has been proved for the quartic family; the degree-raised family has a zero at the origin when `k>0`.

## Source and novelty audit

The directly inspected source page displayed no answers. The Stack Exchange API additionally supplied all 14 question comments. They discuss parity, a specialized Motzkin polynomial, the rational-coefficient argument, and related references; none of those comments supplies this quartic obstruction or a solution to the uniform-multiplier question. The metadata snapshot records the exact question endpoint and retrieval time.

The source itself links Keith Conrad's answer to MathOverflow question 14456, https://mathoverflow.net/questions/14456/sum-of-squares-in-ring-of-integers . That answer explains the distinction between sums of squares in number fields and sums of squares in their integer rings, including parity obstructions. This is relevant background for the quotient argument. The present proof does not rely on an external number-field theorem.

The source also links Claus Scheiderer, *Sums of squares of polynomials with rational coefficients*, arXiv:1209.2976v3, https://arxiv.org/abs/1209.2976v3 (later JEMS 18 (2016), 1495–1513, DOI 10.4171/JEMS/620). Its stated subject is the distinction between real and rational sums of squares in several variables; it is not the fixed-degree integer-multiplier question answered here.

Scoped searches for the source title, integer-polynomial universal multipliers, univariate integral SOS denominators, and the explicit `m^2-1`/`4m-2` family did not locate an earlier statement of this family or a resolution of the exact source question. This is a scoped search result, not a claim that every possible publication or unpublished result has been excluded. The checked repository portfolio and the 2078-directory problem-tree snapshot contained no source-ID or matching-title entry for MO374745.

## Verification boundaries

The exact checker verifies the strict-positivity expansion, quotient square reduction, specialization `D-Nm=2N+3`, the basis expansion underlying (2), the identity underlying (3), and the matching SOS certificate (5). The finite-sum positivity and parity implications are given as proofs above. The open-ended secondary question about the optimal number of squares is not subsumed by the multiplier theorem. A source-record status of unanswered and a correct proof do not themselves replace the project's required independent-review gates.
