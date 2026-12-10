# Exact nine-vertex component count for split binary quadratic graphs

Agent 24, 2026-12-10. Companion theorem for Godard–Reis Problem 5.4. Independent review requested. See the accompanying torus-decomposition note for the general level classification. This is a new precise low-dimensional result, not a second original-problem count.

## Theorem

For k>=1, let K=F_(4^k), N=4^k, and let G be the graph on K whose distinct vertices x,y are adjacent iff x²+xy+y² is in F_2. Define integer recurrences
\[
 A_0=D_0=2,\quad A_1=-3,\quad D_1=-1,
\]
\[
 A_{k+2}=-3A_{k+1}-4A_k,\qquad
 D_{k+2}=-D_{k+1}-4D_k .
\]
Then the number of connected components of order exactly nine is
\[
 \boxed{c_9(k)=\frac{4^k-5+6(-1)^k-3A_k+2D_k}{48}.}
\]
In particular c_9(k)>0 for every k>=3, and c_9(k)=4^k/48+O(2^k). The graph has no isolated vertices and is disconnected for every k>=3; asymptotically 3/16 of its vertices lie in nine-vertex components. The formula applies also when [K:F_2] is a power of two, so the necessary odd-degree obstruction of the general torus note is not sufficient for connectedness of the nonisolated graph.

## 1. Characterization of nine-vertex components

Fix a primitive cube root omega in F_4, and write T=Tr_(K/F_2), tau=Tr_(K/F_4). Put Q(x,y)=x²+xy+y². The zero level Q=0 has triangles on every nonzero F_4-line L*=x F_4* and no edge at 0. The positive level Q=1 consists of the edge {0,1} and disjoint triangles, by Theorem 1 of the torus note with r=omega, ell=3. In each positive triangle, if two vertices are x,y, the third is x+y: these are distinct nonzero vertices, Q(y,x+y)=Q(x+y,x)=Q(x,y)=1, and positive-level components are triangles. Distinct vertices of such a triangle belong to different nonzero F_4-lines since Q=0 within a line. Thus every vertex of G is active, including 0.

A nonzero x admits a level-one neighbor exactly when T(1/x)=0. Indeed putting y=xz gives z²+z=1+1/x²; the trace of the right side is T(1/x), as [K:F_2]=2k is even. The Artin–Schreier map has image the trace-zero subspace. Removing loops does not change the existence of a distinct neighbor: the two solutions differ by x, so at most one is x itself. On the nonzero F_4-line xF_4*, the three quantities T(1/(alpha x)) equal Tr_(F_4/F_2)(alpha^(-1) tau(1/x)). Consequently a line has either three active vertices in the positive level (if tau(1/x)=0) or exactly one (if tau(1/x)!=0).

All components other than the one containing 0 are unions of complete zero-level lines, while the component of 0 has order congruent to 1 modulo 3. Thus a nine-vertex component consists of precisely three lines connected by at least one positive triangle. At most one positive triangle can use those same three lines: if the first is {x,y,x+y}, x and y are F_4-linearly independent. Another triangle using all three lines would have vertices alpha x, beta y, gamma(x+y) with alpha,beta,gamma in F_4*. Their sum is zero, so alpha=beta=gamma by independence. Homogeneity of Q gives alpha²=1 and hence alpha=1. There cannot be any other positive triangle using a vertex of the three lines without leaving the component, nor the edge {0,1}. Therefore the component has exactly one positive triangle and each of the three lines has just one vertex active at level one. Conversely, a positive triangle whose three lines have just one active vertex forms a whole nine-vertex component together with those lines. This proves an exact bijection between such triangles and nine-vertex components.

## 2. Conversion to three trace constraints

Put R={1,omega,omega²}. The positive-level triangles are precisely the images of inverse pairs of cosets of R in K*. Equivalently a triangle has vertices
\[
 x_i=u\omega^i+(u\omega^i)^{-1},\quad i=0,1,2
\]
for u in K*\\R. Every such triangle has exactly six representations by u (three rotations and their inverses). None contains 0. For f_i(u)=1/(1+omega^i u), direct calculation gives
\[
 1/x_i=f_i+f_i^2,\quad
 \tau(1/x_i)=\tau(f_i)+\tau(f_i)^2=T(f_i)
\]
where the last equality is the trace composition from K to F_4 to F_2. Hence all three lines have a single active vertex exactly when T(f_i)=1 for each i.

Let B=K\\R, and let G_k be the number of u in B satisfying all three trace constraints. Including 0 in B does not affect G_k, since f_i(0)=1 and T(1)=0. By the bijection above, c_9(k)=G_k/6.

## 3. Exact character sum evaluation by two fixed curves

Write chi(z)=(-1)^T(z) and epsilon=(-1)^k. On B put
\[
 S_1=\sum_{u\in B}\chi(f_0(u)),\quad
 S_2=\sum_{u\in B}\chi(f_0(u)+f_1(u)),\quad
 S_3=\sum_{u\in B}\chi(f_0(u)+f_1(u)+f_2(u)).
\]
Rotation of u by omega makes all three singleton sums equal and all three pair sums equal. Expanding the indicator product gives
\[
 8G_k=(N-3)-3S_1+3S_2-S_3.
\]
We evaluate these three sums with their exact boundary corrections.

**Singleton.** The function f_0 maps K\\{1} bijectively to K*. The sum of the nontrivial additive character over K* is -1. The two other removed points have f_0 values omega and omega², whose traces to F_2 both have parity k. Thus S_1=-1-2epsilon.

**Pair.** Let E be the smooth projective curve over F_4 with function field
\[
 y^2+y=\frac1{1+u}+\frac1{1+\omega u}.
\]
It is geometrically integral: the right side has two distinct simple poles, impossible for an Artin–Schreier coboundary even over an algebraic closure. At each simple pole there is a unique point, ramification index 2 and different exponent 2 (standard Artin–Schreier local ramification formula for a pole of order 1). Riemann–Hurwitz gives genus 1. At infinity the right side vanishes and there are two rational points. Thus with A_k=N+1-#E(F_(4^k)), the sum over finite nonpoles is -1-A_k. The third removed point, which is not a pole of this pair, has f_0+f_1=1, with chi(1)=1. Consequently S_2=-2-A_k.

At k=1 the two finite nonpoles have right sides 0 and 1, each giving two solutions over F_4; the two poles and infinity contribute 2+2 points. Therefore #E(F_4)=8, A_1=-3. Since E is genus one, its Frobenius polynomial is X²+3X+4. Its two power sums satisfy exactly the recurrence for A, including A_0=2. This uses the standard Weil theorem for curves.

**Triple.** The algebraic identity
\[
 f_0+f_1+f_2=\frac1{1+u^3}
\]
follows by putting the terms over the common denominator (1+u)(1+omega u)(1+omega²u)=1+u³; the numerator is 1. Let C be the smooth projective curve over F_2 with function field
\[
 y^2+y=\frac1{1+u^3}.
\]
It has three simple geometric poles, is geometrically integral by the same pole argument, and has genus 2 by the different formula. Over K all three poles are rational, and infinity has two rational points, so with B_k=N+1-#C(F_(4^k)), S_3=-1-B_k. To compute B_k, first count over F_2: u=0 gives no solution, u=1 gives one pole point, infinity gives two; hence #C(F_2)=3. Over F_4 there are two solutions at u=0, three pole points and two infinity points, so #C(F_4)=7.

Let alpha_1,...,alpha_4 be the complex Frobenius eigenvalues over F_2. Their first two power sums are 0 and -2. Newton's identity gives second elementary symmetric function 1, and the reciprocal-root symmetry and constant term 2² give the characteristic polynomial
\[
 X^4+X^2+4.
\]
This says that the eigenvalues over F_4 (the squares of the alpha_i) are the two roots of Z²+Z+4, each twice. Thus B_k=2D_k with exactly the recurrence specified for D, including D_0=2, D_1=-1.

Substitution yields
\[
 8G_k=N-5+6(-1)^k-3A_k+2D_k,\qquad c_9(k)=G_k/6,
\]
which proves the formula. The roots of X²+3X+4 and X²+X+4 have modulus 2, so |A_k|,|D_k|<=2*2^k. In particular
\[
 48c_9(k)\ge N-11-10\sqrt N.
\]
This is positive for k>=4. Direct recurrence gives c_9(3)=1, proving the disconnection assertion for every k>=3 (there are other vertices since N>=64). The same estimates yield the asymptotic formula. QED.

## 4. Checks, independence and remaining questions

The script check_nine_components24.py builds actual binary-field arithmetic, certifies primitive polynomial quotients by the multiplicative order of the residue of X, inverts the linearized equation for both levels (not using the torus parametrization), checks every generated edge in the original equation, and counts actual graph components. It separately counts the three-trace locus, and verifies all small curve point counts above. Results:

| k | N | c9 | G_k | all components | largest component |
|---:|---:|---:|---:|---:|---:|
|1|4|0|0|1|4|
|2|16|0|0|1|16|
|3|64|1|6|3|51|
|4|256|8|48|9|184|
|5|1024|15|90|22|540|
|6|4096|88|528|91|3243|
|7|16384|357|2142|408|11802|
|8|65536|1328|7968|1459|50512|

QuadraticNineComponents24.lean compiles on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): 15 named declarations, all standard axioms only. It checks triangle identities, uniqueness on three prescribed lines from the stated coefficient-field independence hypothesis, reciprocal trace and triple-sum identities, the F_4 trace algebra, exact character indicator expansion and numerator, recurrence values, and positivity inequality. The field trace theorem, graph-to-character bijection, Artin–Schreier ramification formula, Weil theorem and point-count-to-Frobenius calculation are mathematical arguments here, not a full Lean formalization. The small computational checks are independent of the analytic character-sum formula, not a substitute for its proof.

The broad Problem 5.4 is not claimed fully solved. The arbitrary component distribution, fixed small root order beyond these results, and necessity/sharpness of the effective large-order sufficient criteria remain open. No original-solution count increment. Priority of these new companion theorems is not established by this note; independent mathematical review is requested.
