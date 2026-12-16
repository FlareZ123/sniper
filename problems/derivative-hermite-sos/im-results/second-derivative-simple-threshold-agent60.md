# Sharp simple square-graph threshold for second derivatives

Agent60, 4 December 2026. A companion result for the **simple reduced-graph subcone**. Independent persistent review and scoped priority remain separate from this derivation; this does not add an original-problem count. The unrestricted multigraph square cone is a larger object.

## 1. Statement

For n>=4, let

\[
P_n(t;x)=\prod_{i=1}^{n}(t-x_i),\qquad
q_n(t;x)=\frac{P_n''(t;x)}{n(n-1)},\qquad
\Delta_n(x)=\operatorname{disc}_t q_n(t;x).
\tag{1}
\]

Thus q_n is monic of degree r=n-2. Let C_n^simple be the cone of nonnegative linear combinations of full symmetric orbit sums

\[
\Gamma_G(x)=\sum_{\sigma\in S_n}
       \prod_{ij\in E(G)}(x_{\sigma(i)}-x_{\sigma(j)})^2,
\tag{2}
\]

where G is simple on the full n-vertex set and has binom(n-2,2) edges. Every occupied reduced edge has multiplicity one.

**Theorem.**

\[
\boxed{\Delta_n\in C_n^{\mathrm{simple}}
\quad\Longleftrightarrow\quad 4\le n\le7.}
\tag{3}
\]

The first failure is (n,r)=(8,6). At that same pair an exact positive 47-ray multigraph certificate exists. Thus repeated reduced edges are provably necessary for a square-graph representation there; the full multigraph cone strictly contains the simple reduced-graph cone on this target.

## 2. Collision forces the Laman-complement face

The exact collision-support theorem in `collision-support-agent60.md` gives a necessary condition on every positively used G:

\[
e_G(S)\ge\binom{\max\{|S|-2,0\}}2
\quad\text{for every }S\subseteq[n].
\tag{4}
\]

It comes from coalescing the selected roots and comparing the exact discriminant order with the nonnegative leading orders of all squared-difference terms. In particular there is no cancellation that could rescue a graph violating (4).

For a simple G let H be its ordinary complement. The total edge count and (4) are equivalent to

\[
|E(H)|=2n-3,
\qquad e_H(S)\le2|S|-3\quad(|S|\ge2).
\tag{5}
\]

These are precisely the (2,3)-tight, or Laman, graph conditions. Thus every hypothetical positive simple representation is supported on Laman complements. The equivalence is elementary and does not invoke generic rigidity.

## 3. Complete enumeration of the eight-vertex face

`laman-completeness-agent60.md` proves the classical Henneberg generation theorem directly. Every graph satisfying (5) has a degree-two or degree-three vertex. Removing a degree-two vertex preserves tightness. For a degree-three vertex, at least one pair of its neighbors can be joined after removal while preserving sparsity: if all three pairs were blocked by tight sets, tight-set uncrossing would give a tight set containing all three neighbors, contradicting (5) after restoring the vertex. This gives an inverse Henneberg II operation.

Induction down to the two-vertex edge proves completeness of generation by Henneberg I and II. The generator `generate_laman_complements_agent60.py` applies every such operation and replaces graphs only by isomorphic canonical representatives. It obtains exactly 608 eight-vertex Laman types and independently verifies all their subset bounds. Their complements, retaining all eight vertices including isolates, are stored in `laman_complements_n8_agent60.json`.

Consequently an exact functional nonnegative on these 608 orbit polynomials and negative on Delta_8 excludes the entire simple reduced-graph cone. This is stronger than numerical infeasibility of a sampled collection.

## 4. Exact eight-vertex separating functional

For a partition lambda of 30 with length ell<=8, write

\[
C_\lambda(F)=[x_1^{\lambda_1}\cdots x_\ell^{\lambda_\ell}]F,
\qquad
A_\lambda(F)=\frac{C_\lambda(F)}
 {(8-\ell)!\prod_j m_j(\lambda)!},
\tag{6}
\]

where m_j(lambda) is the multiplicity of the positive part j. These are precisely the reduced monomial coordinates used by the full-orbit column expansion; the factorial normalization is essential.

The file `sextic_n8_simple_separator_agent60.json` specifies an explicit list of 48 partitions lambda_i and primitive integer weights w_i. Define

\[
\mathcal L(F)=\sum_{i=1}^{48}w_i A_{\lambda_i}(F).
\tag{7}
\]

All 608 graph inequalities were evaluated with exact integers:

\[
\mathcal L(\Gamma_G)\ge0
\quad\text{for every eight-vertex Laman complement }G.
\tag{8}
\]

Exactly 534 are zero and the remaining 74 are strictly positive. Exact rational expansion of the normalized target gives

\[
\mathcal L(\Delta_8)=
-\frac{3025017217425166585836575094660386588938739641158929485888213864809836817075855}
 {5903156224}<0.
\tag{9}
\]

Equations (8) and (9), together with the complete collision face, prove Delta_8 is not in C_8^simple. A functional need not be nonnegative on graphs already excluded by the collision theorem; only the eligible face is needed.

The floating linear program was used to discover a functional. The certificate consists of the frozen integers and the exact checks (8)-(9). The replay does not rely on an LP tolerance or numerical infeasibility report.

## 5. Positivity at n=7

The file `quintic_n7_simple_subcone_agent60.json` gives fifteen simple graph keys and strictly positive rational coefficients a_G satisfying

\[
\boxed{\operatorname{disc}(P_7''/42)
       =\sum_G a_G\Gamma_G.}
\tag{10}
\]

The independent coefficient replay checks all 178 symmetric monomial coordinates, including partitions with parts equal to one. A second check directly expands the product, differentiates, computes its discriminant, and sums all 7! orbit products at four integer-root tuples. The exact coefficient identity is the proof; these direct evaluations supply an independent diagnostic for normalization and orbit conventions. The log is `check_quintic_n7_simple_certificate_agent60.log`.

Every listed graph is simple, so (10) proves membership at n=7.

## 6. Descent preserves simplicity and propagates both conclusions

The one-root descent has a short direct proof in this fixed-k setting. Write the last root as R and put r=n-2. For generic fixed real distinct roots x_1,...,x_(n-1),

\[
q_n(t;x,R)=-\frac rn R\,q_{n-1}(t;x)+O(1)
\]

on bounded t, while the coefficient of t^(r-1) shows that the remaining root is (r/n)R+O(1). The r-1 finite roots converge to the simple roots of q_(n-1). Multiplying squared pairwise differences gives

\[
\boxed{[R^{2r-2}]\Delta_n(x,R)
       =\left(\frac rn\right)^{2r-2}\Delta_{n-1}(x).}
\tag{11}
\]

The equality extends to all x as a polynomial identity. The same asymptotic proves that the degree in R is exactly 2r-2.

Suppose Delta_n has a positive simple representation. The collision bound gives d_G(v)<=r-1 for every positively used graph. In the coefficient of R^(2r-2), a labeled graph contributes exactly when the vertex assigned to R has degree r-1. Removing that vertex leaves a simple graph with

\[
\binom r2-(r-1)=\binom{r-1}2
\]

edges. More explicitly,

\[
[R^{2r-2}]\Gamma_G(x,R)
=\sum_{v:\,d_G(v)=r-1}\Gamma_{G-v}(x),
\tag{12}
\]

with each orbit on the remaining n-1 variables. All coefficients are nonnegative. Equations (11)-(12) therefore turn any positive simple representation at n into one at n-1.

Starting from the positive identity at n=7 proves membership at n=6,5,4. Conversely, a representation at any n>=8 would descend repeatedly to one at n=8, contradicting the exact separator. This completes the proof of (3).

## 7. A positive multigraph certificate at the first simple-cone failure

Let C_8^multi allow loopless multigraphs in (2), with each edge multiplicity g_ij contributing the factor (x_i-x_j)^(2g_ij). The file `sextic_n8_henneberg_primal_agent60.json` gives 47 graphs G_i and strictly positive rational coefficients a_i satisfying

\[
\boxed{\operatorname{disc}(P_8''/56)
       =\sum_{i=1}^{47}a_i\Gamma_{G_i}
       \in C_8^{\mathrm{multi}}\setminus C_8^{\mathrm{simple}}.}
\tag{13}
\]

Each graph has eight vertices, fifteen reduced edges counted with multiplicity, and maximum weighted degree at most five. The displayed certificate uses edge multiplicities at most three. Its complete expansion was checked in all 924 symmetric coefficient coordinates, including partitions containing parts equal to one. The exact coordinate identity proves the positive membership; enumeration completeness of the generated multigraph family is not required for a positive certificate.

The coordinate normalization is the same as (6). Expanding a single graph product and summing coefficients over all exponent vectors with partition lambda gives A_lambda(Gamma_G), because exactly (8-ell)! times the product of repeated-part factorials permutations map any such exponent vector to the chosen monomial. The target routine divides its ordinary monomial coefficient by precisely this factor. Thus (13) uses the full 8! orbit sums from (2), without an unstated automorphism divisor.

A separate direct evaluation uses the root multiset (0,0,0,1,1,1,2,2). There are 560 distinct assignments to graph vertices. Each is multiplied by 3! times 3! times 2!=72, giving exactly the full 8! orbit normalization. Direct product formation, second differentiation, and the discriminant of P_8''/56 give the same nonzero rational value. The execution record is `sextic_n8_henneberg_search_agent60.log`.

Combined with the complete simple-face separator, this positive identity proves that every nonnegative square-graph representation of this target must use at least one repeated reduced edge. It supplies a concrete positive example in the larger cone at the sharp failure of the simple cone.

## 8. Exact evidence and scope

The substantive analytic ingredients are the collision order and the simplicity-preserving descent. The finite negative step is a complete 608-ray integer certificate, and the finite positive step is a complete 178-coordinate rational identity. The Henneberg completeness proof is included so the negative result does not rest on a recollected enumeration count.

The principal certificate files are:

- `quintic_n7_simple_subcone_agent60.json` and `check_quintic_n7_simple_certificate_agent60.log` for positivity;
- `laman-completeness-agent60.md`, `generate_laman_complements_agent60.py`, and `laman_complements_n8_agent60.json` for the complete eligible face;
- `sextic_n8_simple_separator_agent60.json`, `sextic_n8_laman_columns_agent60.json`, and `verify_sextic_n8_simple_separator_agent60.py` for the separating functional.
- `sextic_n8_henneberg_primal_agent60.json` and `sextic_n8_henneberg_search_agent60.log` for the positive multigraph identity at the first simple-cone failure.

The result concerns second derivatives with varying n and terminal degree n-2. It is distinct from fixing terminal degree five while allowing arbitrary differentiation order, and from allowing repeated reduced edges.
