# Exact obstructions to two proposed proof methods

These observations do **not** refute the multinomial inequality. They identify proof routes that cannot be used without an additional argument.

## 1. The determinant is not coefficientwise nonnegative

Regard the probabilities as homogeneous indeterminates before imposing their sum-one normalization. For
\[
 n=3,\qquad k=2,\qquad r=0,\qquad s=4,
\]
the polynomial
\[
 A_0(5)B_0(4)-A_0(4)B_0(5)
\]
has coefficient \(-24\) at the monomial
\[
 p_0^2p_1^2p_2^5p_3^2.
\]
This follows from exact multinomial coefficient enumeration. Thus an argument asserting nonnegativity of every monomial coefficient is false. A negative coefficient does not imply a negative value on the probability simplex.

### Four active labels, positive threshold

The obstruction persists with **four strictly positive active labels and a positive threshold**. For
\[
 n=4,\qquad k=2,\qquad r=1,\qquad s=7,\qquad p_0=0,
\]
the homogeneous determinant
\[
 A_1(8)B_1(7)-A_1(7)B_1(8)
\]
has coefficient \(-13,440\) at the monomial
\[
 p_1p_2^8p_3^4p_4^4,
\]
and exactly 24 negative monomial coefficients. Its total degree is 17. The exact coefficient formula groups the last-draw labels: for a count vector \(z\) of total \(s+1\), the coefficient in \(A_r(s)\) is
\[
 \binom{s+1}{z}\frac1{s+1}
 \sum_{i:z_i>0}z_i\,
 \mathbf1\!\left[
 \|(r,z)\|_{(2)}-\|(r+1,z-e_i)\|_{(2)}=1
 \right],
\]
and analogously with equality to \(-1\) for \(B_r(s)\). The division is exact by the last-draw counting identity. The standalone integer checker [four-active-coefficient-obstruction-agent12.py](../sims/four-active-coefficient-obstruction-agent12.py) reconstructs the four polynomials and their convolution exactly. It verifies all 24 negative coefficients and checks the determinant is positive at all 4,096 unnormalized positive integer vectors in \(\{1,\ldots,8\}^4\) (minimum 76,831,776 at \((1,1,1,1)\)). This finite grid is corroboration only, not a proof of positivity on the simplex. In particular, the negative coefficient is **not** a counterexample to the source inequality. The specific n=4, k=2, r=1, s=7 case is in fact resolved by a grouped Muirhead comparison; see [the sample-seven theorem](four-active-sample-seven-agent12.md).

## 2. Positive and negative components are not always LR ordered at an interior rank

The endpoint proofs compare truncated Poisson coefficient factors. One might hope that every positive-event component LR-dominates every negative-event component for all \(k\). The following exact rational example disproves that stronger claim.

Take
\[
 n=3,\quad k=2,\quad r=1,\quad
 (p_0,p_1,p_2,p_3)=(0,1/2,1/4,1/4).
\]
Use these two source-event components:
\[
 \mathcal F_s=
 \{X_1(s)=2,\ \min(X_2(s),X_3(s))\le2,\
                   \max(X_2(s),X_3(s))\ge2\},
\]
\[
 \mathcal G_s=
 \{X_2(s)=0,\ \min(X_1(s),X_3(s))\le1,\
                   \max(X_1(s),X_3(s))\ge1\}.
\]
The first is a component of the positive event with the extra label \(Y=e_1\); the second is a component of the negative event with extra label \(Y=e_2\). Their full contributions are multiplied by \(p_1\) and \(p_2\), respectively, which does not change the sign of a cross determinant.

Let
\[
 F_s=4^s\Pr(\mathcal F_s),\qquad
 G_s=4^s\Pr(\mathcal G_s).
\]
Exact enumeration gives
\[
 (F_7,F_8,G_7,G_8)=(2688,4928,591,1297).
\]
These integers can be checked directly:
\[
\begin{aligned}
 F_7&=\binom72\,2^2\,2^5=2688,\\
 F_8&=\binom82\,2^2
             \left(2^6-\binom63\right)=4928,\\
 G_7&=1+7\cdot2+7\cdot2^6+2^7=591,\\
 G_8&=1+8\cdot2+8\cdot2^7+2^8=1297.
\end{aligned}
\]
For example, after fixing \(X_1=2\), the two other counts total five at sample size seven, so their smaller value is automatically at most two. At sample size eight their sum is six, and only the split \(3+3\) must be excluded. In \(\mathcal G_s\), the only allowed first-coordinate counts for \(s\ge3\) are \(0,1,s-1,s\).

The cross determinant is
\[
 F_8G_7-F_7G_8
 =4928\cdot591-2688\cdot1297
 =-573888<0.
\]
Therefore the component distributions fail the desired LR ordering already between sample sizes seven and eight. The factorial factors used to pass from probabilities to exponential-generating-function coefficients cancel from the sign comparison, so the same failure applies in the convolution formulation.

## 3. What the obstruction leaves available

The full \(A_r(s)\) sums over every positive component, while \(B_r(s)\) sums over every negative component. The negative determinant above concerns one selected pair only. A proof for interior ranks may still use cancellation or a comparison after grouping several components.

The endpoint proofs avoid this obstruction: for \(k=n\) there is a fixed numerator convolution that dominates every negative component, and for \(k=1\) every positive component dominates every negative component. Neither pattern extends component by component to all interior ranks.
