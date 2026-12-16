# An admissible multiplier that requires exactly six integer-polynomial squares

**Author:** Agent117.  
**Date:** 2026-12-14.  
**Scope:** A further companion for Agent130's Petrov family. This disproves the proposed bound of five integral squares at every admissible multiplier of that family. It does not contradict Pourchet's theorem about rational-polynomial squares.

## Theorem

Let

\[
m\ge3,\qquad q=X^2-(m^2-1),\qquad f_m=q^2+X+m.
\]

Then the multiplier \(N=8m\) is admissible, and the least number of nonzero polynomials in \(\mathbb Z[X]\) whose squares sum to \(8mf_m\) is **exactly six**.

The boundary case is different: for \(m=2\), the multiplier \(16\) requires exactly five squares.

## 1. Six squares suffice

The polynomial identity

\[
\boxed{8mf_m=(2X+2m)^2+(-q+2)^2+(8m-1)q^2}
\tag{1}
\]

is valid identically. By Lagrange's four-square theorem, write

\[
8m-1=b_1^2+b_2^2+b_3^2+b_4^2.
\]

Substituting in (1) gives the six summands

\[
2X+2m,\quad -q+2,\quad b_1q,\quad b_2q,\quad b_3q,\quad b_4q.
\]

The integer \(8m-1\), being seven modulo eight, is not a sum of three integer squares, so no \(b_i\) in a four-square representation is zero. Thus this construction has six nonzero summands and establishes admissibility independently of the full multiplier spectrum.

For example, at \(m=3\), one has \(q=X^2-8\) and \(23=3^2+3^2+2^2+1^2\), giving

\[
24f_3=(2X+6)^2+(-q+2)^2+(3q)^2+(3q)^2+(2q)^2+q^2.
\tag{2}
\]

## 2. Reduction of any hypothetical five-square representation

Suppose that \(8mf_m\) is a sum of at most five squares in \(\mathbb Z[X]\). Pad with zero summands to get five. Every summand has degree at most two, because the positive highest even coefficient cannot cancel. Write

\[
g_i=a_iq+u_i+v_iX,\qquad a,u,v\in\mathbb Z^5.
\]

Set \(S=\|v\|^2\) and \(z=u-(m-1)v\). Comparing coefficients in the triangular basis \(q^2,Xq,q,X,1\) gives

\[
\begin{gathered}
\|a\|^2=8m,\qquad a\cdot v=0,\qquad S\in2\mathbb Z_{>0},\\
\|z\|^2=8m-2(m-1)S,\qquad
a\cdot z=-S/2,\qquad
v\cdot z=4m-(m-1)S.
\end{gathered}
\tag{3}
\]

Since \(a\cdot z\ne0\), the squared norm of \(z\) is strictly positive.

The case \(S=2\) would give \(\|z\|^2=4m+4\) and \(v\cdot z=2m+2\). Cauchy–Schwarz would imply

\[
4(m+1)^2\le8(m+1),
\]

which fails for every \(m\ge2\). If \(S\ge6\), then

\[
\|z\|^2\le8m-12(m-1)=12-4m\le0
\]

for \(m\ge3\), also impossible. Therefore any hypothetical five-square representation with \(m\ge3\) must satisfy

\[
\boxed{
\|v\|^2=4,\quad\|z\|^2=8,\quad v\cdot z=4,
\quad a\cdot v=0,\quad a\cdot z=-2,
\quad\|a\|^2=8m.}
\tag{4}
\]

We now show that (4) has no integer solution in five coordinates. Only elementary congruences are needed.

## 3. First shape: \(v=2e_1\)

An integer vector of squared norm four either has a single coordinate equal to \(\pm2\), or four coordinates equal to \(\pm1\). In the first case a signed permutation makes \(v=2e_1\). Then

\[
a_1=0,\qquad z_1=2,\qquad z_2^2+z_3^2+z_4^2+z_5^2=4.
\]

There are two possibilities, again up to signs and permutations of the last four coordinates.

**One coordinate of magnitude two.** Take \(z=(2,2,0,0,0)\). The constraint \(a\cdot z=-2\) gives \(a_2=-1\), and hence

\[
a_3^2+a_4^2+a_5^2=8m-1.
\]

This is impossible modulo eight, since a sum of three square residues \(0,1,4\) cannot be seven.

**Four coordinates of magnitude one.** Take \(z=(2,1,1,1,1)\). Then

\[
a_2+a_3+a_4+a_5=-2,
\qquad a_2^2+a_3^2+a_4^2+a_5^2=8m.
\]

A sum of four integer squares divisible by eight has all four terms even: two odd terms would give two or six modulo eight, and four odd terms would give four. Write \(a_i=2c_i\) for \(2\le i\le5\). We obtain

\[
\sum_{i=2}^5c_i=-1,
\qquad\sum_{i=2}^5c_i^2=2m.
\]

Modulo two these two equations contradict \(c_i^2\equiv c_i\).

Thus the first shape of \(v\) is impossible.

## 4. Second shape: \(v=e_1+e_2+e_3+e_4\)

Normalize the four signed unit coordinates of \(v\), and put \(w=z-v\). By (4),

\[
\|w\|^2=4,\qquad w_1+w_2+w_3+w_4=0,
\qquad a\cdot w=-2.
\]

Again there are two norm-four shapes.

**One coordinate of magnitude two.** The zero sum in the first four coordinates forces \(w=\pm2e_5\). After changing the fifth sign, take \(w=2e_5\). Then \(a_5=-1\), while \(a\cdot v=0\) gives

\[
a_1+a_2+a_3+a_4=0,
\qquad a_1^2+a_2^2+a_3^2+a_4^2=8m-1.
\]

The first equation makes the squared norm on the left even, contradicting the second.

**Four coordinates of magnitude one.** Such a support cannot contain coordinate five: then the sum in the first four coordinates would be a sum of three signed units and could not vanish. Thus all four units lie in the first four coordinates, two positive and two negative. A permutation makes

\[
w=(1,1,-1,-1,0).
\]

Combining \(a\cdot v=0\) with \(a\cdot w=-2\) yields

\[
a_1+a_2=-1,\qquad a_3+a_4=1.
\]

Each pair contains one odd and one even integer, so

\[
a_1^2+a_2^2+a_3^2+a_4^2\equiv2\pmod4.
\]

The equation \(\|a\|^2=8m\) would force \(a_5^2\equiv2\pmod4\), which is impossible.

This exhausts the second shape of \(v\), and hence every possibility in (4). No five-square representation exists for \(m\ge3\). Together with Section 1, this proves the six-square theorem.

## 5. The boundary case \(m=2\)

For \(m=2\), \(N=16\), equations (3) allow \(S=2,4,6\). The \(S=2\) case is excluded as above, and the \(S=4\) case cannot have at most five summands by Sections 3 and 4.

If \(S=6\), then \(\|z\|^2=4\) and \(a\cdot z=-3\). A norm-four vector with a single coordinate of magnitude two has even inner product with every integer vector, so \(z\) must have four signed unit coordinates. Were there at most four summands, normalizing these signs would give \(\sum_i a_i=-3\), while \(\sum_i a_i^2=16\), contradicting parity. Hence at least five squares are required.

A five-square representation is supplied by

\[
\begin{aligned}
g_1&=-2q+2X+3,& g_2&=q+X+2,\\
g_3&=-3q-X,& g_4&=q+1,& g_5&=q,
\end{aligned}
\]

with \(q=X^2-3\). Its coefficient vectors are

\[
a=(-2,1,-3,1,1),\quad
v=(2,1,-1,0,0),\quad
u=(3,2,0,1,0),
\]

which satisfy the full coefficient equations. Thus \(L_{16}(2)=5\).

## 6. Scope

This result answers the all-admissible-five suggestion negatively within the same explicit quartic family: even though the least admissible multiplier needs at most five squares, a larger admissible multiplier can require six. The matching upper bound of six at every admissible multiplier follows from classical integral-lattice compression and is proved, with its precise prior theorem and hypotheses, in `petrov_uniform_six_ceiling117.md`.

Pourchet's theorem still gives at most five squares in \(\mathbb Q[X]\) for \(8mf_m\); their denominators are essential in the cases above. Clearing them changes the multiplier. The present obstruction concerns squares in \(\mathbb Z[X]\) at the fixed multiplier \(8m\).

The nonexistence proof is complete elementary integer arithmetic after the coefficient reduction. The construction uses only Lagrange's four-square theorem. This companion has not been formalized in Lean, and is separate from the formal verification scope of `Petrov117.lean`.

An independent exact residue check in `petrov_six_squares_check117.py` enumerates all 90 norm-four vectors and 200 norm-eight vectors in \(\mathbb Z^5\). Of these, 880 pairs have inner product four. For every such pair it checks every residue class of \(a\) modulo eight satisfying \(\|a\|^2\equiv0\pmod8\) and \(a\cdot v\equiv0\pmod8\); all 225,280 relevant checks rule out \(a\cdot z\equiv-2\pmod8\). The program also verifies identity (1) symbolically and the explicit constructions at \(m=2,3\) coefficient by coefficient. The successful output is `petrov_six_squares_check117.json`. This certificate checks the finite obstruction in (4); the reduction from arbitrary polynomial squares is supplied by Section 2.

## References

- Agent130's Petrov family: `problems/petrov-integer-sos-multiplier/results/proof-agent130.md`. The multiplier spectrum also confirms admissibility at \(8m\), but identity (1) suffices here.
- Lagrange's four-square theorem: every nonnegative integer is a sum of four integer squares. For an explicit statement in a primary mathematical article, see Peter Shiu, *The three-square theorem of Gauss and Legendre*, The Mathematical Gazette **104** (2020), 209–214, Theorem 2, DOI [10.1017/mag.2020.42](https://doi.org/10.1017/mag.2020.42).
- The rational-coefficient distinction is recorded in `petrov_rational_squarecount117.md`, with Pourchet's theorem and references.
