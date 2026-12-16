# Small weighted edges in Defant's Narayana-sum question

**Status.** This note proves only the subclasses stated below. It does not settle
Question 9.4 for arbitrary weighted trees, and it is not an original-problem
completion claim. The computations described at the end are discovery tools,
not evidence replacing a proof.

## 1. Source and exact target

Colin Defant, *Log-Concavity in Narayana Transforms and Stack-Sorting Fibers*,
arXiv:2611.13479v2 (9 December 2026), Section 9.3, Question 9.4:
<https://arxiv.org/html/2611.13479v2#S9.SS3>.

For a tree T on [r], positive integers a_v, and positive integer edge weights
m_e, the question concerns

\[
 P=\mathbf a+\sum_{e\in E(T)}m_e\Delta_e,
 \qquad
 Z_P(x)=\sum_{\mathbf q\in P\cap\mathbb Z^r}
               \prod_{v=1}^r N_{q_v}(x),
\]

where

\[
 N_q(x)=\sum_{j=1}^q\frac1q\binom qj\binom q{j-1}x^j.
\]

The source proves real-rootedness for unit edge weights. Its Theorem 1.4 says
that the transform replacing each monomial z^d by the product of shifted
Narayana polynomials N_{d_v+1}(x)/x takes homogeneous real-stable polynomials
with nonnegative coefficients to real-rooted polynomials.

## 2. A proved weighted subclass

**Theorem.** For a tree consisting of a single edge, the polynomial in
Question 9.4 is real-rooted in each of the following cases:

1. the edge has weight 2 and the two translation coordinates are equal;
2. the edge has weight 3 and the two translation coordinates are equal;
3. the edge has weight 2 and the two translation coordinates differ by 1.

Consequently these polynomials have log-concave coefficient sequences.
The same conclusion holds for a forest each of whose nontrivial components
satisfies one of these conditions, with arbitrary positive translations on
isolated vertices.

**Proof by stable input.** Write \(\widetilde N_j=N_{j+1}/x\), and let \(d\ge0\).
For the three cases, respectively, division by x^2 gives

\[
\begin{aligned}
 S_2(d,d)
  &=2\widetilde N_d\widetilde N_{d+2}
      +\widetilde N_{d+1}^2,\\
 S_3(d,d)
  &=2\widetilde N_d\widetilde N_{d+3}
      +2\widetilde N_{d+1}\widetilde N_{d+2},\\
 S_2(d,d+1)
  &=\widetilde N_d\widetilde N_{d+3}
      +2\widetilde N_{d+1}\widetilde N_{d+2}.
\end{aligned}
\]

Here the arguments of S are a_v-1, not a_v. These are precisely the
Narayana transforms of

\[
\begin{aligned}
 F_2&=z_1^d z_2^{d+1}(z_1+2z_2),\\
 F_3&=2z_1^d z_2^{d+2}(z_1+z_2),\\
 F_{2,\mathrm{adj}}&=z_1^d z_2^{d+2}(2z_1+z_2).
\end{aligned}
\]

Each displayed input is homogeneous and real-stable, with nonnegative
coefficients. The source's Theorem 1.4 applies. Multiplication by x^2 preserves
real-rootedness. All coefficients are nonnegative, so Newton's inequalities
imply log-concavity. For a forest the lattice-point sum factors over connected
components, and a product of the displayed real-rooted polynomials remains
real-rooted. Isolated vertices contribute individual Narayana polynomials.
\(\square\)

The equal-translation weight-2 and weight-3 statements also tolerate arbitrary
nonnegative weights on the individual edge allocations, provided not all are
zero. For weight 2, the endpoint allocation weights combine into one positive
coefficient and the middle allocation has the other coefficient. For weight 3,
the two endpoint weights combine and the two inner weights combine. In each
case the same proof uses a nonnegative linear factor in place of the displayed
one.

## 3. The ratio mechanism behind the folding

Define the signed Appell polynomials

\[
 \eta_n(t)=\sum_{j=0}^{\lfloor n/2\rfloor}
     (-1)^j C_j\binom n{2j}t^{n-2j},
 \qquad C_j=\frac1{j+1}\binom{2j}j.
\]

They have simple real zeros and satisfy \(\eta_n'=n\eta_{n-1}\).
Hence consecutive members strictly interlace. The rational function
\(R_n=\eta_{n+1}/\eta_n\) maps the upper half-plane into itself: its partial
fraction expansion has the form

\[
 R_n(t)=t-\sum_j\frac{c_j}{t-\rho_j},\qquad c_j>0,
\]

with an empty sum for n=0. Thus, for any nonnegative A,B not both zero,

\[
 A\eta_j\eta_{k+1}+B\eta_{j+1}\eta_k
  =\eta_j\eta_k(A R_k+B R_j)
\]

has no zero in the upper half-plane, and therefore is real-rooted. This is
also an immediate instance of the source's stable-input theorem.

The single-edge signed polynomials in the theorem become

\[
\begin{aligned}
 H_2(d,d)&=\eta_d\eta_{d+1}(2R_{d+1}+R_d),\\
 H_3(d,d)&=2\eta_d\eta_{d+2}(R_{d+2}+R_d),\\
 H_2(d,d+1)&=\eta_d\eta_{d+2}(R_{d+2}+2R_d).
\end{aligned}
\]

This explains exactly why these particular allocation sums can be folded to
one stable linear factor. A weight-4 edge with equal translations already
leaves three distinct products, so this argument does not resolve that case.

## 4. Arbitrary translations for a weight-2 edge

The equal-translation restriction can in fact be removed when the edge weight
is 2.

**Theorem.** For arbitrary integers a,b>=0 and arbitrary nonnegative
c_0,c_1,c_2 not all zero, the polynomial

\[
 \sum_{k=0}^2 c_k N_{a+k+1}(x)N_{b+3-k}(x)
\]

is real-rooted. In particular, Question 9.4 has an affirmative answer for a
single edge of weight 2, with arbitrary positive translations.

**Proof.** The signed Appell sequence satisfies

\[
 \eta_{n+2}=A_n t\eta_{n+1}-B_n(t^2+4)\eta_n,
 \qquad
 A_n=\frac{2n+5}{n+4},\quad B_n=\frac{n+1}{n+4}.
\]

This follows by comparing coefficients in the defining sum (or from the
Gegenbauer recurrence). Since A_n-B_n=1, the partial fraction formula for R_n
from Section 3 gives

\[
 \frac{\eta_{n+2}(t)}{t\eta_n(t)}
 =A_nR_n(t)-B_nt-\frac{4B_n}{t}
 =t-A_n\sum_j\frac{c_j}{t-\rho_j}-\frac{4B_n}{t}.
\]

This is again a rational function mapping the upper half-plane into itself.
Consequently t eta_n weakly interlaces eta_{n+2}. The assertion includes
multiplicities and shared zeros; one may cancel common factors first and
then reinsert their real zeros.

Now set

\[
 P_0=\eta_a\eta_{b+2},\qquad
 P_1=\eta_{a+1}\eta_{b+1},\qquad
 P_2=\eta_{a+2}\eta_b.
\]

Every pair has a common interlacer of degree a+b+1:

\[
\begin{array}{c|c|c}
\text{pair}&\text{common interlacer }I&\text{ratios to }I\\\hline
 P_0,P_1&\eta_a\eta_{b+1}&R_{b+1},\ R_a\\
 P_1,P_2&\eta_{a+1}\eta_b&R_b,\ R_{a+1}\\
 P_0,P_2&t\eta_a\eta_b&
      \eta_{b+2}/(t\eta_b),\ \eta_{a+2}/(t\eta_a).
\end{array}
\]

Each ratio in the last column is Herglotz by the preceding argument.

Here is the elementary common-interlacer principle needed to combine all
three polynomials. If monic real-rooted polynomials P_i of the same degree d
have pairwise common interlacers, write their ordered roots as
lambda_{i,1}<=...<=lambda_{i,d}. For each j, the intervals
[lambda_{i,j},lambda_{i,j+1}] intersect pairwise. Intervals on the real line
have the pairwise-intersection property, so

\[
 \max_i\lambda_{i,j}\le\min_i\lambda_{i,j+1}.
\]

Choosing mu_j=max_i lambda_{i,j} produces an ordered set of d-1 zeros for a
common interlacer I of the entire family. Each P_i/I is Herglotz, including
the case of shared zeros. A nonzero nonnegative linear combination of these
ratios is Herglotz as well. Hence every nonzero nonnegative combination of
the P_i has no nonreal zero.

Applying this principle proves real-rootedness of
c_0 P_0+c_1 P_1+c_2 P_2. The gamma substitution from the next section converts
this signed Appell statement into the stated Narayana statement. Square
roots arising from the substitution are only a way of expressing a polynomial
identity; the argument does not make an analytic branch choice. \(\square\)

This theorem does **not** by itself justify gluing several weight-2 edges.
The required common-interlacing property for partially summed rooted-subtree
messages has not been proved here.

## 5. Exact lattice-point parameterization for every weighted forest

Orient each edge only to name its two ends. An allocation on e={u,v} chooses
an integer k_e in {0,...,m_e}, contributing k_e to u and m_e-k_e to v.

**Lemma.** For a forest, allocations are in bijection with the lattice points
of P.

**Proof.** Each allocation gives a lattice point. Conversely, choose a leaf v.
In any real Minkowski-sum representation of q, the quantity q_v-a_v comes
entirely from the unique incident edge e. Since q_v-a_v is an integer in
[0,m_e], the allocation on that edge is forced and integral. Subtract its
contribution at the neighbor, delete the leaf, and continue. The empty-edge
case is immediate. The same induction proves uniqueness. \(\square\)

Let d_v=a_v-1 and D=\(\sum_v d_v+\sum_e m_e\). Put

\[
 Q_d(y)=\sum_{j=0}^{\lfloor d/2\rfloor} C_j\binom d{2j}y^j.
\]

The standard gamma expansion of a Narayana polynomial is

\[
 N_{d+1}(x)=x(1+x)^d Q_d\!\left(\frac{x}{(1+x)^2}\right).
\]

Writing I_v for the total allocation into v, we obtain the exact polynomial
identity

\[
\begin{split}
 G(y)&=\sum_{\text{allocations}}\prod_v Q_{d_v+I_v}(y),\\
 Z_P(x)&=x^r(1+x)^D G\!\left(\frac{x}{(1+x)^2}\right).
\end{split}
\]

The associated signed polynomial is

\[
 H(t)=\sum_{\text{allocations}}\prod_v\eta_{d_v+I_v}(t)
      =t^D G(-t^{-2}),
\]

where the right-hand side is a polynomial because deg G<=floor(D/2).
The nonzero zeros of H are real exactly when all zeros of G are negative;
any remaining zeros of H occur at 0. This supplies the signed-Appell to
Narayana conversion used in Section 4.

The degree of G is at most floor(D/2). Real-rootedness of Z_P is equivalent
to real-rootedness of G. In that case all zeros of G are negative, because
its coefficients are nonnegative and its constant coefficient is positive.
For completeness, a negative zero y=-c yields the quadratic
\((1+x)^2+x/c\), whose two zeros are real and negative; conversely a nonreal
y-zero produces nonreal x-zeros, since x/(1+x)^2 is real for real x.
The remaining factors are powers of x and 1+x.

## 6. Exact dynamic program

Root a component at any vertex. Let F_v(p;y) denote the gamma contribution
of the subtree rooted at v when its parent edge allocates p units into v.
For a child c attached by an edge of weight m, if k units go to v then
m-k go to c. First form

\[
 B_v(s;y)=\sum_{\substack{0\le k_c\le m_{vc}\\\sum_c k_c=s}}
             \prod_{c\text{ child of }v}F_c(m_{vc}-k_c;y).
\]

Then

\[
 F_v(p;y)=\sum_s B_v(s;y)Q_{d_v+p+s}(y).
\]

The component polynomial is F_root(0;y). All operations use integer
polynomial arithmetic. The implementation is [weighted_tree_search.py](../sims/weighted_tree_search.py); `gamma_tree(edges,d)` is the reusable exact routine for a connected tree. Multiply component polynomials for a forest.

For a discovery computation, a negative Newton inequality is an immediate
exact obstruction to real-rootedness. [hermite_check.py](../sims/hermite_check.py) additionally computes
leading principal determinants of the Hermite matrix using integral Newton
sums for scaled reciprocal roots. A negative determinant is another exact
obstruction. Neither a positive truncated list of these inequalities nor
floating-point real-root estimates prove the full conjecture.

## 7. Limits and research direction

For m>=2, the edge polynomial
\(h_m(z_u,z_v)=\sum_{k=0}^m z_u^kz_v^{m-k}\) is not real-stable. Thus the
unit-edge proof cannot simply be repeated. The positive integral identity

\[
 h_m(u,v)=(m+1)\int_0^1(su+(1-s)v)^m\,ds
\]

does not repair this: positive averages of stable polynomials need not be
stable. Likewise, a successful finite search cannot supply the missing
closure theorem.

For stable numerical exploration, the exact change of coordinates

\[
 \eta_n(t)=(t^2+4)^{n/2}
 p_n\!\left(\frac{t}{\sqrt{t^2+4}}\right),
 \qquad p_n(w)=\frac{C_n^{(3/2)}(w)}{\binom{n+2}{2}}
\]

reduces the evaluation to the recurrence

\[
 p_0=1,\quad p_1=w,\quad
 (n+3)p_{n+1}=(2n+3)wp_n-np_{n-1}.
\]

This avoids high-degree monomial root finding, although cancellations can
still require arbitrary precision. No computation in this note has produced
a certified counterexample to Question 9.4.
