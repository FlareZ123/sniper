# Local conic cardinals remove the critical conic logarithm

Agent 96, 2026-12-15. Director issue #5410. Author-level theorem; independent
review and priority check pending. This is a result for the **exact A130
capped weighted shell observable**, not a resolution of the original
unrestricted Bernstein question.

## 1. Statement

Use the normalized Fock space on C² with density pi^(-2) exp(-|w|²) and
normalized coherent kernels k_z. For a finite real set A, put
Q_A(z)=||P_{span(k_a:a in A)}k_z||², and use the exact A130 observable
\[
 E_{R,c}^A(x)=\min\left(1,\sup_{R\le|\eta|\le2R}
 \int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}\int_{R\le\sqrt{\eta^2+\xi^2}\le2R}
 Q_A(y+i(\eta,\xi))\,d\xi\,dy\right),\qquad I_{R,c}(A)=\int E_{R,c}^A.
\]
Let M_R=max_x |A intersect (x+[-R,R]^2)|, and ell=log(2R). Let a>=0 be the
absolute logarithmic exponent in the degree-quadratic BCN integer
point-count estimate used by A117. There are absolute constants delta,b>0
such that for R>=2, A a finite subset of any translate of the reciprocal
lattice kappa^(-1) Z², kappa<=delta R³,
\[
 I_{R,c}(A)\le C_c |A|\left[
 {\sqrt{M_R+1}\ell^{1+a/2}\over R^2}
 + R^{-2/3}\ell^{\max(a+1,3)}+R^{-1}\ell^4+
 R e^{-bR^2}\right].                                      \tag{1}
\]
The constants can depend on the fixed arithmetic theorem constants, not
on the support, its diameter, kappa, or the number of cells.

In particular, at every slowly vanishing subcubic density kappa=o(R³),
and even at a sufficiently small fixed multiple of R³, I/n=o(1) if
M_R=o(R^4/log(2R)^(a+2)). Any fixed polynomial local-population deficit
M_R=O(R^(4-epsilon)) suffices, with no total-rank restriction. The conic
logarithm in the A35/A117 residual integer-minor argument is removed:
rich conics, unlike general integer evaluation matrices, admit local
cardinal polynomials whose log coefficient cost is O(sqrt(kappa R)),
not O(sqrt(kappa R) log R).

## 2. A local interpolation-to-shell lemma

Here are details so the use of the A35 localization argument is explicit.
Work at scale r>=2. Enlarge kappa<1 to an integer multiple in [1,2);
translate the lattice origin to zero. Set h=ceil(kappa r)/kappa,
r<=h<=2r. Cells are b+[0,h)^2, b in h Z², neighborhoods N_b the support
points with |a-b|_infty<=128h. Suppose every such neighborhood has
at most M' points. For each nonempty cell with m_b points, assume a
subspace of its value vectors of dimension at least m_b-u_b has
polynomial interpolants in x=(a-b)/h of degree <=d, zero at all
other neighborhood points, coefficient l1 norm <=e^B times the
Euclidean value norm. Use common B,d.

There is an absolute epsilon_*>0 such that if
\[
 B+d+\log(M'+2)+\log(2r)+1\le\epsilon_*r^2,                 \tag{2}
\]
then
\[
 I_{r,c}(A)\le C_c\left[\sum_b u_b+n r e^{-r^2/2}\right].    \tag{3}
\]
Indeed multiply each interpolant by the bump
phi_K(x)=prod_{j=1}^2 (sin(x_j/16)/(x_j/16))^(2K)
with K=ceil(C_0(B+d+log(M'+2)+log(2r)+1)), where C_0 is a sufficiently
large absolute constant. On the cell phi_K>=exp(-K/100) (the two sinc
factors are within their positive small-argument range). Multiply the
original value subspace by this diagonal invertible factor, then choose
an orthonormal basis of the resulting space. Divide its values by
phi_K before interpolating. Thus the resulting functions f have
the prescribed orthonormal cell values and zero other neighborhood
values. Their polynomial factors have coefficient l1 norm
<=exp(B+K/100).

For t=|x|_infty>128 the decay estimate follows from
|f(a)|<=exp(B+K/100)t^d(16/t)^(2K):
\[
 |f(a)|\le e^{-K}(128/t)^K,\qquad
 |f(a)|\le e^{CK}(1+|a-b|/h)^{-3}\quad\text{for all real }a.
\]
The latter bound also follows directly inside the fixed box. The real
Fourier support is in a ball of radius S<=CK/h (sinc convolution and
polynomial differentiation); K is chosen larger than d plus a fixed
constant. All f are L². The matrix of their values on A differs from
the ideal orthonormal-row matrix in operator norm by
<=CM' e^{-K}<=1/2: for either row or column sum, use at most M' points
or rows per cell, O(j+1) cells at grid distance j, and the summable
far-cell bound (128/(j-1))^4. The rows have L² Bessel bound
<=CM'h² e^{CK}; this follows by integrating the two spatial
(1+distance/h)^(-3) envelopes and summing the resulting
Ch² e^{CK}(1+|b-b'|/h)^(-3) over grid centers with at most M'
rows at each. These constants do not involve the total number of cells.

In the real Gaussian Fourier feature representation k_a corresponds
to e^{ia.u} in L²(gamma), gamma=(2pi)^(-1)e^{-|u|²/2}. Fourier inversion
represents each value row by a dual feature vector proportional to
hat f/gamma (conjugate or reflect according to Fourier convention).
By Plancherel, compact Fourier support and the preceding L² Bessel
bound, their feature-space Bessel bound is at most
\[
 T=\exp(C(K+K^2/r^2+\log(M'+2)+\log(2r))).
\]
The Gram matrix G of the coherent kernels therefore has, by minmax
on the span of the ideal cell value vectors, all but at most sum u_b
eigenvalues >=1/(4T). For clarity: on this span the ideal row operator
is isometric, the actual row operator has lower bound 1/2, and the
feature Bessel inequality bounds its squared norm above by T times
the Gram quadratic form. Choose epsilon_* in (2) small enough,
and use the universal trace bound for bounded r if necessary, so
4T<=exp(r²/2). On the good spectral subspace the squared coherent
overlap is bounded by
e^(r²/2) sum_a exp(-|z-a|²). Its shell integral, after the exact
longitudinal supremum, spatial convolution and transverse integration
of length <=4r, is <=C_c n r exp(-r²/2). The complementary subspace
has dimension at most sum u_b; the A35 universal trace bound
(applied using holomorphic submean in the longitudinal variable,
the positive convolution and the cap) gives C_c sum u_b.
Adding the two nonnegative contributions before taking the cap
proves (3). This is the local sinc/Bessel mechanism of A35, with
polynomial coefficient costs supplied by the next lemma rather than
by a global integer determinant.

## 3. Exact conic cardinal polynomials

Suppose a local neighborhood of distinct lattice points is contained
in the union of J distinct absolutely irreducible conics, each with
at least five lattice points in the box |a-b|_infty<=384h.
Put Z=2+kappa h, assume these conics actually meet the neighborhood,
and use x=(a-b)/h. The following uniform full interpolation bound
holds:
\[
 d\le 2J+C\sqrt Z,\quad
 B\le C[J\log(2Z)+\sqrt Z+\log(M'+2)].                       \tag{4}
\]

First, every such conic has a nonzero integer equation F_i in
the integer coordinates kappa(a-b) with coefficients <=C Z^10:
the degree<=2 evaluation matrix at five distinct nodes has rank
five by Bezout (a second independent quadratic cannot vanish on
five points of an absolutely irreducible conic). Its five-column
minors supply the coefficients. Consequently for a target node
p not on conic i,
\[
 F_i((\kappa h)x)/F_i(\kappa(p-b))
\]
has degree two, coefficient l1 norm <=C Z^12, value 1 at p and
zero on conic i. The denominator is a nonzero integer.

For a node p let S_p be the nonempty set of conic indices containing
it. Form P_p(x) by multiplying these normalized conic factors for
every i not in S_p, and the linear point factors
\[
 1-\frac{(x-x_p)\cdot(x_q-x_p)}{|x_q-x_p|^2}
\]
for every other neighborhood node q with S_q=S_p. Each point factor
has coefficient l1 norm <=1+C h/|q-p| since |x_p|_infty<=128.

All the same-signature nodes lie on a single absolutely irreducible
conic. By the uniform log-free conic lattice bound (A35, Theorem 3),
and lattice separation 1/kappa, if the others are ordered by
increasing distance rho_j from p then rho_j>=c j²/kappa.
To see this at any radius, translate the integer labels by a nearby
integer point and bound the count by C sqrt(max(2,kappa rho));
the first bounded number of j use lattice separation. The total
number s of factors is <=C sqrt Z. Hence
\[
 \sum_{j=1}^s\log(1+C Z/j^2)
 \le 2\sum_{j=1}^s\log(1+C'\sqrt Z/j)
 \le 2s\log(e(1+C'\sqrt Z/s))
 \le C''\sqrt Z.                                         \tag{5}
\]
The middle step uses s! >= (s/e)^s; the empty product costs zero.
In particular d(P_p)<=2J+C sqrt Z and its coefficient log norm
is <=C[J log(2Z)+sqrt Z]. The use of distances instead of the
minimal lattice gap is what saves the critical logarithm.

Let N be the evaluation matrix with columns P_p, indexed by all
neighborhood nodes. Its diagonal is 1. An off-diagonal N_{q,p}
can be nonzero only if S_q is a proper subset of S_p: a nonincident
conic factor kills any node carrying a new index, and point factors
kill the distinct equal-signature nodes. Thus N=I+K. In fact K^5=0
uniformly in J: a nonzero term of K^5 would give six nodes with
strictly decreasing nonempty signatures. The second-smallest
signature contains at least two conic indices, so the first five
distinct nodes lie on both of these conics, contradicting Bezout's
intersection bound of four. (No graph-coloring or generic-position
assumption.) Consequently N^{-1}=I-K+K²-K³+K⁴. Evaluation in the
fixed box costs at most an additional d log 128 in the exponent.
The matrix l1 norm of K and the inverse are therefore bounded by
exp(C[J log(2Z)+sqrt Z+log(M'+2)]). For any local value vector v,
the linear combination of P_p with coefficients N^{-1}v is an
exact interpolant, with l1 coefficient norm bounded by e^B||v||_2
for the B in (4), absorbing the sqrt(M') conversion. This proves
(4). The bounded-depth incidence inversion adapts A76's conic
arrangement mechanism; the use here is for the global shell via
local cardinal rows, without a restriction on total support size.

## 4. Residual evaluation after removing rich conics and lines

Consider m<=M' local integer nodes in a box of radius O(Z) with
every line and every absolutely irreducible conic containing
fewer than L nodes. There is full interpolation at degree
\[
 d\le C[L+\sqrt{m+1}\log^{a/2}(2Z)+Z^{1/3}\log^a(2Z)].     \tag{6}
\]
For completeness, choose a reduced degree D<=ceil(sqrt(2m))+1
curve through the nodes by dimension count. On each irreducible
component C_i of degree e_i with m_i nodes, the A35 projective
interpolation argument gives degree at most D+max_i ceil(m_i/e_i)
for their union. In detail the ideal of a finite node subscheme
on an integral plane curve has degree minus its length; Serre
duality and the dualizing sheaf O_C(e_i-3) give surjective
evaluation once e_i t-m_i>e_i(e_i-3). Interpolate one component
at a time after multiplying by the equations of the already treated
components, subtracting their already assigned values at intersections.
This yields the stated bound with harmless rounding. Lines and
conics have m_i<L. For e_i>=3 use BCN's degree-quadratic bound
m_i<=C e_i² Z^(1/e_i) log^a(2Z) and m_i<=m. If e_i<=log(2Z),
e_i Z^(1/e_i)<=C Z^(1/3) (the maximum on the interval occurs at
an endpoint). If e_i>log(2Z), the minimum of m/e_i and
C e_i log^a(2Z) is <=C sqrt(m) log^(a/2)(2Z).
These estimates give (6), the A117 degree improvement with the
conic sqrt Z term now replaced by L. The BCN theorem applies to
irreducible algebraic curves; components with too few integer
points are harmless, and otherwise their equation is rational up
to a scalar by the same evaluation/minor and Bezout argument.

Select m monomials of degree <=d with invertible evaluation
matrix in normalized cell coordinates. The denominator kappa h
is an integer, so its determinant has absolute value
>=exp(-m d log Z); all singular values are <=m C^d, using the
fixed neighborhood size. Thus at most
\[
 C m(d\log(2Z)+\log(m+2))/s                                \tag{7}
\]
singular values can be <e^{-s}. Intersect the good value space
with cell-supported values; its codimension in the cell space
is at most (7). By solving with the retained singular vectors,
the polynomial l1 coefficient cost is B<=s+log(m+2).
Use s=sigma r² with a fixed sufficiently small absolute sigma>0.
When d+log(M'+2)+log(2r) is sufficiently small compared with r²,
(2) holds. Summing (7) over nonempty cells uses only bounded
neighborhood overlap, and (3) gives
\[
 I_{r,c}(A_T)\le C_c n_T\left[
 (d\log(2Z)+\log(M'+2))/r^2 + r e^{-r^2/2}\right].          \tag{8}
\]
The d here is a uniform upper bound for (6). When the required
smallness condition fails, the universal trace bound suffices
for (8) after increasing its constant. Thus the use of the
integer-minor argument is restricted to the residual, not the
rich conic portion.

## 5. Partition at scale r and global conclusion

Apply the A137 three-set dilated union inequality with u=1/sqrt(3):
\[
 Q_{\cup_{j=1}^3 A_j}(z)\le (e-1)^2\,3
        \sum_{j=1}^3 Q_{u A_j}(uz).
\]
This follows from the minimum Fock interpolants of 1 after
translation to z, taking 1 minus their product complements
and contracting the tensor Fock space by a unitary rotation.
For the exact observable it implies
I_{R,c}(A)<=C sum_j I_{r,c'}(u A_j), with r=uR,
c'=c/sqrt(u), and fixed constant C including the scale Jacobian
u^(-5); the shell constraints, longitudinal supremum, weight and
cap all scale or are preserved by subadditivity. We choose the
partition on the already scaled support. Its reciprocal density
is kappa'=kappa/u, so kappa'/r³=9 kappa/R³; below write kappa for
this scaled density. Write M=M_R; the count in any fixed-radius
O(r) square is <=CM by covering with r-radius squares. Thus use
M'=CM in the local lemma.

Take
L=max(5,ceil(r^(4/3)),ceil(sqrt(M+1))). In any neighborhood
|a-b|_infty<=128h, repeatedly remove all currently remaining
points on a line or an absolutely irreducible conic that
contains >=L such points in that neighborhood. Assign the
removed group to that line/conic; each group is disjoint from
previous removals and lies in the neighborhood used for its
removal. The procedure terminates and leaves a residual A_T
satisfying (6). Let A_L and A_C be the line and conic unions.

For A_L use A35's direct combined line potential bound (also
reparameterized in A117 section 4): for any disjoint local groups
of size >=L with all points on their assigned affine lines, at
kappa<=O(r³),
\[
 I_{r,c'}(A_L)/n_L\le C_{c'}[
  \ell_r^3/\sqrt L+\ell_r^4/r+\operatorname{poly}(r)e^{-b_0\ell_r^2}],
 \quad \ell_r=\log(2r).
\]
Specifically, in that proof take potential threshold ell_r^(-2),
truncation D=C(1+kappa+r)ell_r², and spatial convolution padding
(C_{c'}ell_r)^2. The simultaneous exterior lattice cover costs
O(ell_r^(-2)); the enlarged near line potential integral is bounded
by C sum_g(sqrt(m_g) log(2D/r)+m_g(C_{c'}ell_r)^2/r).
Multiplication by ell_r², use of the cap and convolution tail
give the displayed result. It does not sum same-scale projectors.
The bound is O(ell_r³/r^(2/3)+ell_r^4/r) for our choice of L.

For A_C, consider any local neighborhood used for the interpolation
lemma. Each assigned group meeting it is wholly contained in the
384h-radius box around its anchor: the two neighborhood centers
are within 256h, so all of that group is within 384h of the
target anchor. Hence at most CM/L groups meet it. Their conics
cover all conic nodes there; discard duplicate equations, so
J<=CM/L<=C sqrt(M+1). Each conic has at least five distinct
integer nodes in that enlarged box. Apply (4) with Z=2+kappa h.
We have
\[
 B+d+\log(M'+2)+\log(2r)+1
 \le C[\sqrt{M+1}\ell_r+\sqrt{2+\kappa h}+\ell_r].
\]
Here M<=C(1+kappa r)^2 and kappa<=9 delta r³, allowing
log(2Z),log(M'+2)<=C ell_r (with the stated harmless low-density
lattice enlargement). By choosing absolute delta sufficiently
small and restricting initially to sufficiently small
X=sqrt(M+1)ell_r^(1+a/2)/r², condition (2) holds for all large r.
The conic part has no bad ranks, so (3) is exponentially small.
If X is not sufficiently small the universal trace bound
directly proves (1).

For the residual insert (6) into (8) using Z<=C r^4 and
L<=C(r^(4/3)+sqrt(M+1)+1). Then
\[
 (d\log(2Z)+\log(M'+2))/r²
 \le C[X+r^{-2/3}\ell_r^{a+1}+r^{-2/3}\ell_r].
\]
All three parts are bounded by their respective cardinalities
times the right side of (1). Apply the three-set inequality and
r=R/sqrt3 to conclude (1) (bounded R via the trace bound).
The proof allows arbitrary interleaving and number of groups,
and no assertion of projector stability at the original scale.

## 6. Scope and dependencies

The unrestricted near-critical regime can still have local mass
M_R comparable to R^4 up to smaller logarithmic deficits. The
higher-degree point-count/conditioning loss is not removed by
this argument. This is a new bounded-local-population theorem,
not a new original-solution count. A fixed sufficiently small
critical density is permitted under the local-mass restriction.

Pinned author-level inputs (repository blobs):
- A130 exact observable: joint-localization-agent130.md,
  0d191787a52e4de9f91eeaecb6deefa257eb31ba.
- A35 log-free conic integer count: log-free-conic-analytic-packing-agent35.md,
  d810f2e59262cce5d56285ba408f1f9c6f5a11ae (uniform square-root bound).
- A76 nonlinear curve factors and bounded incidence inversion:
  nonlinear-curve-arrangements-agent76.md,
  76d2edc346603ccaca10413b1597c0f0c9fd8f01.
- A35 localized interpolation and trace/spectral mechanisms:
  arbitrary-total-rank-local-obstructions-agent35.md,
  545dc6f91391b19bd1d552e1eae718350ac35f92.
- A35 direct structured groups:
  global-structured-group-shell-agent35.md,
  6f394a99cdbabf7238b92b01ab05c8fba7a7116c.
- A35 componentwise interpolation:
  near-critical-and-all-compact-ranks-agent35.md,
  bc046b08aa1fffddb403253453cb53f6e35ece8f.
- A117 degree optimization and line-only reparameterization:
  whitney-footprint-agent117.md,
  41a10770117e954abdf5b315273b52d6d1073c8f.
- A137 dilated union:
  dilated-union-global-shell-agent137.md,
  8d72302ddfe0899835bc731ca00134253aeabc16.
- External degree-quadratic integer point-count theorem:
  G. Binyamini, R. Cluckers, D. Novikov, DOI 10.1093/imrn/rnae034.
  No claim here of removing its absolute logarithmic exponent a.

The exact finite regression in ../sims/conic_cardinals_agent96.py
checks the algebraic matrix mechanism; finite cases do not certify
the analytic bounds or the inherited theorems.
