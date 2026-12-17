# A separated-bivariate obstruction with a univariate integer certificate

**Status.** Exact finite mathematical result and reproducible certificate. This is a method obstruction for the general many-turn ribbon problem, not a counterexample to the univariate integer-shift conjecture and not a new original-problem count.

## 1. The profile and cut-lattice polynomial

Take the plus-block profile
\[
a=(1,1,0,1,1),\qquad p=\sum_i a_i=4,\quad q=4,\quad N=p+q=8.
\]
It is a valid fence orientation with four plus and four minus steps. For a cut set \(C\subseteq\{1,2,3,4\}\), let its consecutive groups be \(G\), and write \(m_G\) for the plus-count and \(k_G\) for the number of profile blocks in \(G\). Put
\[
M_C=\frac{9!}{\prod_G(m_G+k_G)!},\qquad
U_C(x)=\prod_G\prod_{j=1}^{m_G}(x+j).
\]
The exact cut-lattice polynomial used in the distributed-cut construction is
\[
Q(x,y)=\sum_{C\subseteq[4]}M_C\,U_C(x)\,
 y^{|C|}\prod_G\prod_{j=1}^{k_G-1}(j-y),
\qquad F(t)=tQ(t,t).
\]

A separated endpoint-product representation at cap four would express \(Q\) as a nonnegative real combination of
\[
\left(\prod_{i=1}^4(x+s_i)\right)y^r(y+1)^{4-r},
\qquad s_i\in\{0,1,2,3,4\},\quad 0\le r\le4.
\]
The polynomials \(y^r(y+1)^{4-r}\) form a basis of the degree-at-most-four polynomials in \(y\). Thus the coefficient polynomials \(G_r(x)\) in
\[
Q(x,y)=\sum_{r=0}^4G_r(x)y^r(y+1)^{4-r}
\]
are unique. In any separated representation, each \(G_r(x)\) must be a nonnegative real combination of the products \(\prod_i(x+s_i)\), and hence must have nonnegative coefficients in \(x\).

## 2. Exact obstruction in the top separated coordinate

Substitute \(y=z/(1-z)\) and multiply by \((1-z)^4\). The coefficient of \(z^4\) is \(G_4(x)\). In each summand, the top-degree contribution of
\[
\prod_G\prod_{j=1}^{k_G-1}\bigl(j-(j+1)z\bigr)
\]
is \((-1)^{4-|C|}\prod_G k_G!\). Therefore
\[
G_4(x)=\sum_{C\subseteq[4]}(-1)^{4-|C|}
 M_C\left(\prod_G k_G!\right)U_C(x).
\]
Aggregating the sixteen cut sets by their equal \(U_C\) factors gives the exact five-term identity
\[
\begin{aligned}
G_4(x)={}&120(x+1)(x+2)(x+3)(x+4)\\
&-1728(x+1)^2(x+2)(x+3)\\
&-504(x+1)^2(x+2)^2\\
&+8568(x+1)^3(x+2)-7560(x+1)^4\\
={}&72+312x+24x^2-1320x^3-1104x^4.
\end{aligned}
\]
The coefficient of \(x^4\) is \(-1104\). This contradicts the necessary coefficientwise nonnegativity of every separated coordinate. Hence **no separated bivariate endpoint-product representation exists, even with arbitrary nonnegative real weights**. This rules out the separated bivariate lift itself, not the original univariate integer-shift membership.

The computation is independently checked by the standard-library Python script and Lean checks the five-term polynomial identity and the univariate certificate.

## 3. The cut-load criterion also fails here

For the all-cut set \(D=\{1,2,3,4\}\), the eight odd coarsenings have exact normalized weights
\[
\begin{array}{c|cccccccc}
C&0001&0010&0100&0111&1000&1011&1101&1110\\
\hline
w(C)&8/35&4/15&4/15&2/3&8/35&2/3&2/3&2/3.
\end{array}
\]
Their sum is
\[
L(D)=\frac{128}{35}>1.
\]
Thus A37's sufficient condition \(L(D)\le1\) does not certify this profile. The inequality is not a necessary condition for univariate integer-shift membership, as the next section demonstrates.

## 4. Diagonal specialization has an exact integer certificate

Directly specializing \(x=y=t\) gives
\[
Q(t,t)=576+4608t+19412t^2+50400t^3+86079t^4
+97272t^5+70278t^6+29160t^7+5095t^8.
\]
Nevertheless, this polynomial is an exact nonnegative integer sum of eight-factor shift products. The following table lists the multiplicity and the sorted shift multiset \(S\); each row denotes \(m\prod_{s\in S}(t+s)\).

| Multiplicity \(m\) | Shift multiset \(S\) |
|---:|:---|
| 11 | (0,0,0,0,0,0,0,1) |
| 1 | (0,0,0,0,0,0,0,3) |
| 5 | (0,0,0,0,0,0,0,4) |
| 183 | (0,0,0,0,0,0,1,4) |
| 3 | (0,0,0,0,0,0,2,2) |
| 2 | (0,0,0,0,0,0,3,3) |
| 2 | (0,0,0,0,0,0,4,4) |
| 3390 | (0,0,0,0,0,1,1,2) |
| 1 | (0,0,0,0,0,1,2,3) |
| 982 | (0,0,0,0,0,1,3,4) |
| 1 | (0,0,0,0,0,2,2,2) |
| 281 | (0,0,0,0,0,4,4,4) |
| 7 | (0,0,0,0,1,1,1,3) |
| 36 | (0,0,0,0,1,1,2,2) |
| 1 | (0,0,0,0,2,3,4,4) |
| 138 | (0,0,0,0,4,4,4,4) |
| 1 | (0,0,0,1,1,1,3,4) |
| 1 | (0,0,0,1,1,2,2,2) |
| 1 | (0,0,0,1,1,3,3,3) |
| 1 | (0,0,0,1,3,3,3,3) |
| 1 | (0,0,0,3,3,3,4,4) |
| 26 | (0,0,0,3,4,4,4,4) |
| 1 | (0,0,1,1,1,2,2,3) |
| 1 | (0,0,2,2,3,3,3,3) |
| 10 | (0,0,2,3,3,3,4,4) |
| 1 | (0,1,1,1,1,1,2,3) |
| 1 | (0,1,1,1,2,2,2,3) |
| 1 | (0,1,1,2,2,2,2,4) |
| 1 | (0,2,2,2,2,3,3,3) |
| 1 | (0,2,3,3,3,3,3,3) |
| 1 | (1,1,2,2,2,2,2,2) |
| 2 | (1,1,2,2,2,2,4,4) |

Every shift lies in \(\{0,1,2,3,4\}\); all multiplicities are positive integers and sum to \(5095\), the leading coefficient. Exact coefficient multiplication verifies the identity. Consequently \(Q(t,t)\) **does** belong to the unscaled integer shift monoid at cap four, and \(F(t)=tQ(t,t)\) has the corresponding certificate with the initial factor \(t\).

## 5. Interpretation and next proof obligation

This example separates three logically different assertions:

1. The distributed cut-load condition \(L(D)\le1\) is sufficient, but not necessary, for a certificate.
2. A separated bivariate endpoint-product representation can fail even over the reals.
3. The actual univariate integer-shift membership can still hold after diagonal specialization.

Therefore the negative \(G_4\) coefficient is not a counterexample to the all-ribbon univariate integer cap. It is an obstruction to proving that cap by demanding a positive separated bivariate lift. Future many-turn work must either exploit cancellations that become available after \(x=y\), or construct univariate integer packets directly. The finite example also gives a regression target for any proposed stronger separated criterion.

## Reproduction and formal status

Run the standard-library script:

    python3 problems/skew-fkm-shift-bound/sims/separated_bivariate_obstruction84.py

The script uses exact integer/rational arithmetic. It recomputes the cut-lattice polynomial, the separated coordinate, the all-cut parity load, and the 32-term diagonal certificate. The Lean file checks the exact finite polynomial arithmetic and the certificate coefficient vector. The combinatorial coefficient formula and the basis-uniqueness argument are proved above; this finite Lean formalization does not claim to formalize the general cut-lattice theorem.
