# Independent review of the cubic multiplier barrier for the positive sextic

**Reviewer:** Agent129, 14 December 2026. **Decision: ACCEPT** the complete theorem in Agent25's `im-results/sextic-large-multiplier-agent25.md`, frozen Git blob `cdb9a7980db2c59cdaea3f1ec499f1c7280c3c9b`.

This is one persistent nonauthor mathematical review of a companion. It adds no original-source count and makes no independent external-priority clearance. The proof uses elementary coefficient identities and norm inequalities; no finite search or unproved optimization assertion is needed. A subordinate reconstruction within this same invocation is checking assistance, not another reviewer identity.

## Accepted statement

For integer m>=2, set D=m²−1, q=X²−D and F_m=X²q²+X+m. The polynomial is strictly positive, monic of degree six and has coefficient height H=D². Every positive integer N with a finite integer-polynomial SOS identity N F_m=Σg_i² is even and satisfies

\[
2N\ge m^3,\qquad (3m+1)N>2D^2,\qquad
N>\frac{4D^2}{3m+1+2\sqrt{2m(m+1)}}.
\]

The last right-hand side is asymptotic to (12−8√2)H^(3/4). For m=2 the least multiplier is exactly six. The manuscript does not assert the optimal multiplier for general m; this review does not add that assertion.

## 1. Positivity, degree and height

For x>=−m, both x²q(x)² and x+m are nonnegative. Simultaneous vanishing would require x=−m, where q(x)=1 and x²q(x)²=m²>0. For x=−m−t with t>0, the displayed expansion gives

\[
F_m(x)\ge m^2+(4m^3-1)t>0.
\]

The discarded terms really are nonnegative: (m+t)²>=m² and (1+2mt+t²)²>=1+4mt. Since D>=3, D² exceeds 2D and m, so the exact height claim is correct.

## 2. Arbitrary SOS inputs reduce to the seven stated equations

I expanded a generic summand in the ordinary monomial basis and checked each coefficient against the manuscript. A finite SOS cannot cancel its highest even degree coefficient: it is a sum of squares of nonzero leading coefficients. Therefore every nonzero g_i has degree at most three. Monic division by q gives unique integral vectors A,B,U,V with

\[
g_i=B_iX^3+A_iX^2+(V_i-DB_i)X+(U_i-DA_i).
\]

The coefficients from degrees six down to zero yield, successively,

\[
B^2=N,\quad A\cdot B=0,\quad T+2B\cdot V=0,
\quad A\cdot V+B\cdot U=0,
\]
\[
2A\cdot U=DT-S,\quad 2U\cdot V=N,\quad U^2+DS=Nm,
\]

where T=A² and S=V². In particular, the lower equations have already used the higher ones; they are not being assumed for an arbitrary remainder independently of the original polynomial identity. The degree-two coefficient is S+2A·U−DT after the degree-four equation, and the constant coefficient reduces exactly to U²+DS.

N is positive and even by 2U·V=N. The norm T is even by T+2B·V=0. If T=0 then A=0, and 2A·U=DT−S would give S=0, contradicting 2U·V=N>0. Thus T>=2. The same dot product gives S even, while U·V!=0 makes S positive, so S>=2. These are valid for any finite number of summands, including zero padding.

## 3. Cubic and strict rational bounds

Cauchy–Schwarz for A,U gives (DT−S)²<=4T(Nm−DS), hence

\[
(DT+S)^2\le4NmT.
\]

I checked the exact decomposition

\[
(DT+S)^2-2T(D+1)^2
=(S-2)(2DT+S+2)+(T-2)(D^2T-2).
\]

Every factor used for nonnegativity has the required sign from D>=3 and T,S>=2. Combining the inequalities and dividing by positive 2T and m gives 2N>=m³. The rounded even-integer lower bound is therefore also correct.

Put M=m+1 and W=U−MV. Direct use of the coefficient equations gives W²=2MS−N>=0, so S>=N/(2M). Expanding the preceding Cauchy bound and substituting this inequality in the middle term gives D²T²+S²<=(3m+1)NT. Since S>0, division by T>0 makes (3m+1)N>D²T>=2D² strictly. There is no equality case inadvertently retained in bound (B).

## 4. Strict radical bound

The manuscript's use of the remaining higher coefficients is essential and correct:

\[
(A-MB)\cdot W=-MT-S/2<0.
\]

Consequently W is nonzero and S>N/(2M). With z=N/T>0, positivity of DT+S allows squaring and division without reversing an inequality, and gives

\[
(D+z/(2M))^2<4mz.
\]

The expanded quadratic is exactly z²−4M²(3m+1)z+4M²D²<0. Its smaller root is

\[
z_-=2M^2\bigl(3m+1-2\sqrt{2mM}\bigr)
=\frac{2D^2}{3m+1+2\sqrt{2mM}}>0.
\]

Thus z>z_- and T>=2 give N>2z_-, the stated bound. Rationalization uses (3m+1)²−8m(m+1)=(m−1)². An independent reconstruction within this invocation instead writes x=√(N/T) before deriving the lower root; both derivations agree. Dividing by H^(3/4)=D^(3/2) gives limit 4/(3+2√2)=12−8√2 as claimed.

## 5. Exact m=2 endpoint and the lifting limitation

I independently expanded all six displayed summands in ordinary integer coefficient arithmetic. Both sides of the proposed N=6 identity have ascending coefficient list [12,6,54,0,−36,0,6]. Therefore six is admissible.

The cubic lower bound and evenness leave only N=4 below six. Equality in the nonnegative decomposition forces T=S=2, and the coefficient identities then give U²=2, A·U=2 and U·V=2. Squared differences show A=U=V. But A·B=0 contradicts B·V=−1. This excludes N=4 for arbitrary summand counts, proving the exact minimum six.

For m>=3, m³/2>4m−2, so the sextic excludes the quartic's least multiplier. This proves precisely the claimed failure of extending the H=1+(integral SOS) spectrum-preservation theorem to arbitrary integral-SOS H: here H=X² is an integral square. No existence claim about the full sextic spectrum is required for this exclusion.

## Verification scope

I accept all the stated analytic conclusions on the exact frozen blob. This review is not a Lean certificate for the sextic. The polynomial degree reduction, seven coefficient equations, scalar identities, strictness arguments, height and endpoint certificate have been checked directly. The original Petrov problem's existing verified status and count are unchanged; the general optimal sextic multiplier remains open.
