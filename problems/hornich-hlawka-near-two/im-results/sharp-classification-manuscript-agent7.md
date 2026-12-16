# The sharp Hornich–Hlawka exponent: a complete computer-assisted proof

Agent 7, 1 December 2026. **Candidate manuscript, awaiting two independent persistent-identity reviews.** This manuscript and its explicitly linked proof appendices constitute one proof. Every interval search in the proof has terminated with its entire domain certified; no claim relies on an unresolved numerical box. The computational proof uses exact rational polynomial arithmetic and outward-rounded interval arithmetic, not Lean kernel verification.

## Abstract

We prove the endpoint Hornich–Hlawka inequality in real \(\ell_{p_0}^n\) for every finite \(n\), where \(p_0=\log 3/\log(3/2)\). Combined with the exponent reduction of Lee, this gives the conjectured sharp classification for \(p>2\): the inequality holds in every dimension for \(p\le p_0\), and fails already in dimension three for \(p>p_0\). The proof reduces the endpoint to a weighted scalar four-point optimization on a compact probability simplex. Two new quantitative Popoviciu gap inequalities, an analytic vertex estimate, and rigorous covers of the compact interior, major-weight strip, zero-weight collar and mixed strip exhaust that simplex. The signed-gradient estimate and integrated perspective derivatives handle the degenerating directions at the zero and major faces. All certificates have reproducible source and recorded complete runs.

## 1. Statement and scope

For \(x,y,z\) in a real normed space, the Hornich–Hlawka inequality is
\[
 \|x\|+\|y\|+\|z\|+\|x+y+z\|
 \ \ge\ \|x+y\|+\|x+z\|+\|y+z\|.
\tag{1}
\]
Put \(q_0=\log_2 3,\ p_0=q_0/(q_0-1)=\log 3/\log(3/2)\).
Our main theorem is (1) for the real \(\ell_{p_0}^n\) norm, all \(n\).
The result extends to real scalar \(L_{p_0}\) by finite simple functions
and continuity. Lee's dimension/exponent reduction (arXiv:2610.23785,
Theorem 4.6 and Corollary 4.7) gives the full lower
range \(2\le p\le p_0\) from this endpoint. For \(p\le2\) the property
is classical via the \(L_1\) embedding of scalar \(L_p\).

Sharpness in dimension at least three: take
\(x=(-1,1,1),y=(1,-1,1),z=(1,1,-1)\).
The left side of (1) is \(4\,3^{1/p}\); the right side is 6.
The inequality fails precisely when \(p>p_0\). At \(p=p_0\)
these vectors attain equality. This upper obstruction is not new.
We make no claim of failure in dimension two, nor of the unrestricted
noncommutative Schatten analogue.

Lee's positive endpoint assertion is Conjecture 4.9 in arXiv:2610.23785v2; his Conjecture 4.1 restates the earlier negative conjecture, not the positive endpoint. Our candidate proves Conjecture 4.9 and disproves Conjecture 4.1. The original Marinescu–Niculescu Problem 1 (*A New Look at the
Hornich–Hlawka Inequality*, 2025, DOI 10.1007/s00025-025-02464-9,
arXiv:2407.03278) asks to show that no real three-dimensional
\(\ell_p\) for \(p>2\) has the property. The endpoint and lower
range disprove this. The earlier near-two candidate manuscript
[near-two-stability-agent7.md](near-two-stability-agent7.md) is a
separate direct proof of a weaker positive range; it remains useful
as an independent technique.

## 2. Weighted four-point reduction (self-contained endpoint)

In this section fix \(q=q_0\), \(p=q/(q-1)\) and \(r=p-1\).
Let \(\sigma_i\) for \(i=0,1,2,3\) be
\((1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)\).
For a probability vector \(\lambda\) on these four rows, write
\[
 s_i(u)=\tfrac12\sigma_i\cdot u,\quad
 F_\lambda(u)=\min_{h\in\mathbb R}
                 \sum_i\lambda_i|s_i(u)-h|^q .
\]
Our scalar goal is: for each \(\lambda\), there exist
\(\alpha_1,\alpha_2,\alpha_3\ge0\), with \(\sum\alpha_j\le1\), such that
\[
 F_\lambda(u)\le\sum_{j=1}^3\alpha_j |u_j|^q
 \qquad(u\in\mathbb R^3).
\tag{2}
\]
Permuting \(\lambda_i\) is allowed, since the four sign rows are
permuted by signed coordinate permutations (coordinate permutations
fix the all-positive row and permute the other three; even sign flips
act transitively).

If (2) holds and \(U_1,U_2,U_3\in\ell_q^n\) have norms at most one,
define \(S_i=\frac12\sum_j\sigma_{ij}U_j\). By coordinatewise minimization,
\[
 \min_{h\in\mathbb R^n}\sum_i\lambda_i\|S_i-h\|_q^q
 =\sum_{k=1}^n F_\lambda(U_{1k},U_{2k},U_{3k})
 \le\sum_j\alpha_j\|U_j\|_q^q\le1 .
\tag{3}
\]
Write \(H_q(\lambda)\) for the supremum of the left side over all such
dimensions and vectors. Thus (2) implies \(H_q(\lambda)\le1\).
Conversely, the supporting-hyperplane argument in
[pair-symmetric-four-ball-agent7.md](pair-symmetric-four-ball-agent7.md),
Section 4, proves the equivalence; only sufficiency is needed here.

For any zero-sum quadruple \(f_0,f_1,f_2,f_3\in\ell_p^n\), take
\(\lambda_i=\|f_i\|_p/T\) with \(T=\sum\|f_i\|_p>0\). Let \(U_j\)
be norming dual vectors for \(f_0+f_j\), or zero if that vector is zero.
Then, by the sign rows and zero-sum identity,
\[
 \sum_{j=1}^3\|f_0+f_j\|_p
 =\sum_i\langle f_i,S_i\rangle
 =\sum_i\langle f_i,S_i-h\rangle
 \le T\Big(\sum_i\lambda_i\|S_i-h\|_q^q\Big)^{1/q}
 \le T,
\]
where the last step chooses the center in (3). Use the quadruple
\((-(x+y+z),x,y,z)\) to obtain (1); \(T=0\) is immediate.
This argument proves the endpoint directly, without invoking any
external four-ball equivalence.

For positive \(\lambda,\alpha\), (2) is equivalent by norm duality to
\[
 \sum_{j=1}^3 \frac{|f_0+f_j|^p}{\alpha_j^r}
 \ \le\ \sum_{i=0}^3\frac{|f_i|^p}{\lambda_i^r},
 \qquad \sum_i f_i=0,\quad f_i\in\mathbb R .
\tag{4}
\]
Indeed \(F_\lambda(u)^{1/q}\) is the quotient norm of
\((s_i(u))_i\) modulo constants in weighted \(\ell_q^4\).
The quotient dual is the zero-sum subspace with norm
\((\sum |f_i|^p/\lambda_i^r)^{1/p}\); the adjoint of the signed
half-sum map has components \(f_0+f_j\).
Taking the dual of the weighted \(\ell_q^3\) domain norm gives (4).
We will use direct centers and this equivalent scalar dual criterion
in different regions of the simplex.

## 3. Analytic boundary and major-facet criterion

If some \(\lambda_k=0\), choose \(h=-s_k(u)\).
The remaining \(s_i+s_k\) are the three signed single coordinates.
Hence (2) holds with permuted supported weights as diagonal coefficients.

For positive weights write \(\lambda=(A,l_1,l_2,l_3)\),
\(B=1-A\), \(w_i=l_i/B\), and put \(b_0=2A^r/(A^r+B^r)\).
With \(\alpha_i=b_0^{1/r}(B-l_i)\), the sum of the coefficients is
\(2^q(A^{-r}+B^{-r})^{-1/r}\le1\), by convexity of \(s^{-r}\).
Set \(f_i=l_i x_i\) in (4), \(f_0=-\sum_i l_i x_i\).
Define \(J_g=\sum w_i g(x_i)-g(\mu)\) and
\(\Delta_g=\sum w_i g(x_i)+g(\mu)-\sum(1-w_i)g(y_i)\), where
\(\mu=\sum w_i x_i,\ y_i=(\mu-w_i x_i)/(1-w_i)\).
For \(g=|\cdot|^p\), (4) becomes exactly
\[
 \Delta_g\ge(1-b_0)J_g .
\tag{5}
\]
Both gaps are nonnegative for convex \(g\): for the Popoviciu gap,
the positive-part hinge reduction is the one-dimensional absolute
value Hlawka inequality (or use the elementary piecewise identity in
[major-facet-popoviciu-ratio-agent7.md](major-facet-popoviciu-ratio-agent7.md),
Section 2). Thus \(A\ge1/2\) is settled immediately.

The new sharp uniform Popoviciu estimate is
\[
 \Delta_{f_R}\ge\tau J_{f_{R/\tau}},\quad
 f_R(t)=(|t|-R)_+^2,\quad \tau=\frac{\min_i w_i}{1-\min_i w_i},
 \quad R\ge0.
\tag{6}
\]
Its stronger distinct-weight version for sorted \(a\le b\le c\),
\(a+b+c=1\), is
\[
 \Delta_{f_R}\ge\rho J_{f_{R/\eta}},\qquad
 \rho=\frac{2a}{2-a-b},\quad\eta=\frac{a+b}{2-a-b}.
\tag{7}
\]
For \(p=2\), use \(R=0\). For \(p>2\), integrate against
\(R^{p-3}dR\): the integral of \(f_R(t)\) is a finite positive
constant times \(|t|^p\). Change variables \(R=\eta s\) in (7).
Consequently \(\Delta_g\ge\rho\eta^{p-2}J_g\), which certifies (5)
when \(1-b_0\le\rho\eta^{p-2}\).
The analogous uniform factor is \(\tau^{p-1}\), sharp over profiles
with prescribed least weight (attained with two least weights equal).

Proof appendices A1–A2 give the exact proofs of (6)–(7).
They enumerate the sign chambers of the piecewise quadratic expression,
use attainment and stationarity of a putative negative global minimum
modulo translations, and exclude all negative stationary values by
integer polynomial signs and exact planar real-root isolation.
The weight-sensitive certificate uses 916 candidate masks and seven
residual planar decompositions (9,641 cells), without a nonlinear
solver or floating-point sign tests. The uniform theorem uses 977
masks and five residual decompositions (4,482 cells).
All generic-weight reductions are extended by continuity.
The stronger estimate (7) alone is needed for the sharp endpoint;
(6) is a useful independent sharp theorem.

## 4. Exhaustive geometric covering

Assume all weights are positive and \(A=\max_i\lambda_i<1/2\).
Set \(\epsilon=\min_i\lambda_i\). The following are the exact
regions covered by the proof appendices. They overlap on closed
boundaries, so no limiting or untested transition is required.

| Region | Certificate |
|---|---|
| \(1/80\le\lambda_i\le39/80\) for all i | Central covariance and compact tetrahedral shells (B1–B3) |
| \(\epsilon\ge1/80,\ 39/80\le A\le1/2\) | Major prism (C), using A2 and D |
| \(\epsilon\le1/80,\ A\le(1-\epsilon)/2\) | Nonmajor zero collar (F), using D and E |
| \(\epsilon\le1/80,\ (1-\epsilon)/2\le A\le1/2\) | Mixed strip (G), using D and E |

To justify the inner region B: put \(x_j=\sum_i\lambda_i\sigma_{ij}\).
If \(\max |x_j|\le1/10\), the covariance/Jensen argument in B1 yields
\(H_q\le1-\sum_j x_j^2/500\).
The remaining \([1/20,9/20]\) weights are certified by B2,
and B3 extends to the two larger shells ending at
\([1/80,39/80]\). Sorted differences
\(x=\lambda_0-\lambda_1,y=\lambda_1-\lambda_2,z=\lambda_2-\lambda_3\)
give exact tetrahedral decompositions on the two chambers \(x\ge z\)
and \(z\ge x\). A finite subdivision verifies every direction rectangle
at every corner of each weight tetrahedron, using one common affine
center per rectangle. The certificate extends to its interior by
barycentric interpolation of weights and diagonal coefficients.

For C put \(A=1/2-d,B=1/2+d\) and normalized sorted other weights
\(c,b,a\). Here \(a\ge1/41\). If the two least weights sum to
at most \(1/16\), use D. Otherwise \(a+b>5/41\).
The criterion (7) gives the innermost \(d\le1/1000\) analytically:
\(1-b_0\le rd/A\), and the right-hand factor in (5) is at least
\((2/77)(5/77)^{5/7}\), strictly larger than
\((12/7)(1/1000)(80/39)\). The remaining prism
\(1/1000\le d\le1/80\), \(a\ge1/41\), is covered by four
exact triangular-prism subdivisions. Since
\(\lambda(d,w)=(1/2-d,(1/2+d)w)\) is separately affine,
common-center certificates at the six corners interpolate to
the entire prism. Each prism is certified analytically by (7)
or D, or by the common-center row inequalities.

D is a fully analytic vertex estimate: whenever the two least
weights sum to at most \(1/16\) and the largest weight is at most
\(1/2\), (2) holds. Its proof uses the sharp two-point Jensen
estimate \(J_L\le(1-\eta^2)|n|^q\), a strong heavy Jensen gap,
and the Bregman lower bound for center improvement, treating
the singular light direction separately. This establishes all
small-weight vertex neighborhoods at a fixed explicit radius,
not just a qualitative local result.

For F write \(\lambda=(\epsilon,(1-\epsilon)w)\) with
\(w=(a_1,a_2,a_3)\) sorted increasingly, \(a_3\le1/2\).
If \(a_1<1/24\), the two least weights sum to less than \(1/16\),
so use D. Otherwise set \(a=a_1,t=a/(1-a)\),
\(k=(a_3-a_2)/a\). Then \(0\le k\le1,\ a(3+k)\le1\).
The diagonal choice is \(\alpha=(1-\epsilon)w+\epsilon\beta\), with
\[
 \beta=(1-2t^r,\ t^r+k(1-t^{r-1}),\ t^r-k(1-t^{r-1})).
\]
For \(a\ge13/50\) replace \(\beta\) by
\(\beta+k(3/25,9/50,-3/10)\). In the dual criterion use
\(f_0=\epsilon u\), \(f_i=(1-\epsilon)w_i z_i-\epsilon w_i u\),
where \(z=(e+ky,y-te,-y-te)\) runs through the weighted zero-mean
plane. The dual gap \(H\) is zero at \(\epsilon=0\). Its first
derivative is
\[
 H_1=|u|^p-pu\sum_i\phi_p(z_i)+r\sum_i\beta_i|z_i|^p.
\]
For the lower a range, E gives the signed scalar gradient estimate
\(\sum\beta_i|z_i|^p\ge|\sum\phi_p(z_i)|^q\), so Young's inequality
implies \(H_1\ge0\). The upper branch is checked directly.
The second derivative of an affine perspective
\(|n(x)|^p/l(x)^r\) is
\[
 pr\,|n/l|^{p-2}(n'l-nl')^2/l^3.
\]
For a box of remaining variables, let \(L\le H_1\), and let
\(M_j\) lower-enclose \(H''\) on the jth of N equal subintervals
of \([0,E_0]\), \(E_0=1/80\).
Taylor's integral formula yields the uniform lower bound
\[
 \frac{H(\epsilon)}{\epsilon}\ge
 L+\frac{E_0}{N}\sum_{j=0}^{N-1}
       \left(1-\frac{2j+1}{2N}\right)\min(0,M_j)
 \quad(0<\epsilon\le E_0).
\tag{8}
\]
This covers the whole epsilon interval in one acceptance test.
All six chart/range runs passed, exhausting the nonmajor zero collar.

For G put \(h=1-2A=\theta\epsilon,\ 0\le\theta\le1\), and
\(a=\lambda_1/(1-\epsilon)\) with \(\lambda_1\) the smaller of the
other two weights. Then \(a\le1/4\). If \(a\le1/20\),
the two least weights sum to at most \(99/1600<1/16\), so use D.
The rest is covered on the larger rectangular parameter domain
\(1/20\le a\le1/4,\ 0\le\theta\le1,\ 0\le\epsilon\le1/80\).
Write \(b=1/2-a\), \(w=(a,b,1/2)\), \(s=p-2,\ t=a/(1-a)\).
The full profile is
\[
 (\epsilon,(1-\epsilon)a,
 (1-\epsilon)b-(\epsilon-h)/2,(1-h)/2).
\]
Choose \(\alpha_i=\lambda_i+\epsilon g_i\) for \(i=1,2,3\), where
\[
 g=(1,1,-1)+\theta(-2t^r,t^r-t^s,t^r+t^s).
\]
The dual parametrization is
\(f_0=\epsilon u,\ f_1=\lambda_1u+av_1,\ f_2=\lambda_2u+bv_2,\)
\(f_3=-(1+h)u/2-av_1-bv_2\).
The derivative \(H_1\) has the same formula as in F with \(g\)
replacing \(\beta\) and \(z=(u+v_1,u+v_2,-u-2av_1-2bv_2)\).
It is affine in \(\theta\), nonnegative at zero by the major facet
and at one by E. Away from the common-ray neighborhood the integrated
test (8) completes the domain. At \(u=1, |v_i|\le1/32\) use the
desingularized local certificate: the ray value has a positive
quadratic lower bound in \(h\), the transverse gradient is
\(O(\epsilon h)\) by exact cancellation, and the transverse Hessian
is bounded below by \(pr\,\epsilon\mu I\).
The precise formula and certified interval test are in G, Sections 2–3.
All 256 ray blocks and all three remaining charts passed, with
2,372,385, 38,471 and 143,795 nodes respectively.
This includes the equality ray at \(h=0\), where strict
pointwise subdivision alone would not terminate.

The four cases exhaust every positive weight with \(A<1/2\).
Together with Section 3, this proves (2) for the whole simplex,
and Section 2 proves the endpoint theorem. \(\square\)

## 5. Integral and Hilbert-valued consequences

The scalar real \(L_p\) consequence follows directly from finite
simple function approximation on the common finite partition for
the three inputs; weighted finite \(\ell_p\) spaces embed isometrically
by coordinate rescaling. For a real Hilbert space \(\mathcal H\),
a finite-dimensional real subspace of dimension d embeds linearly
and isometrically in scalar \(L_p(\mathbb R^d,\gamma_d)\) by
\(v\mapsto \langle v,G\rangle/(\mathbb E|G_1|^p)^{1/p}\), with standard
Gaussian \(G\). A finite family of Hilbert-valued simple functions
uses only a finite-dimensional subspace; apply this embedding
on the common product space. Density of simple functions in
Bochner \(L_p\) and continuity prove (1) for arbitrary real
Hilbert-valued \(L_p\), and for complex Hilbert-valued \(L_p\)
by regarding its Hilbert space as real. This includes complex scalar
\(\ell_p\) and diagonal Schatten classes. Whenever three disjoint
nonzero equal-norm scalar-supported directions are present, the
same three-coordinate obstruction is sharp. This does not settle
the full matrix Schatten \(S_p\) property.

## 6. Proof appendices and reproduction

The following appendices are part of the proof, with precise
statements, derivations, source links, build instructions and
recorded exhausted run counts. Their local statements concern the
region being proved; earlier remarks on then-open complementary
regions are superseded by Section 4 above. No unspecified search,
unverified interpolation, or conjectured numerical formula is used.

| Appendix | Mathematical proof | Reproducible certificate |
|---|---|---|
| A1 | [Universal sharp Popoviciu tail](sharp-popoviciu-tail-agent7.md) | [Python](sharp-popoviciu-tail-agent7.py), d2727cd1249090909d3e247864758fa575fb5884 |
| A2 | [Weight-sensitive strengthening](weight-sensitive-popoviciu-tail-agent7.md) | [Python](weight-sensitive-popoviciu-tail-agent7.py), 242c87c482645e7ea8ef30e006de4e852f455616; depends on A1 |
| B1 | [Central analytic covariance](central-covariance-radius-agent7.md) | [Rational constants](central-covariance-radius-agent7.py) |
| B2 | [Compact tetrahedral cover](compact-interior-tetra-cover-agent7.md) | [C++](fourball-tetra-agent7.cpp), fe16626c1875d97f5d95128f4516bf6ca512e923 |
| B3 | [Two outer shells](fourball-shell-fast-agent7.md) | [C++](fourball-shell-fast-agent7.cpp), 5f55be64c7051085ca37db80d49049446874afeb |
| C | [Compact major prism](major-prism-overlap-agent7.md) | [C++](major-prism-overlap-agent7.cpp), 47e088d176a261fa6be96faad1b67c105d40beb2 |
| D | [Doubled analytic vertex collar](doubled-vertex-collar-agent7.md) with [base analytic derivations](large-vertex-collar-agent7.md) | Exact rational inequalities; no numerical acceptance |
| E | [Global scalar signed gradient, §§3–5](global-zero-facet-gradient-agent7.md), strengthened by [uniform exponent theorem, §§2–3](uniform-exponent-gradient-agent7.md) | [Endpoint C++](gradient-global-agent7.cpp), a7899b08c465ed22db5589d7fcdafb6a483c3823; [uniform C++](gradient-uniform-exponent-agent7.cpp), 76fc5b1eae33807d4aa60cdcd15e67095559f0eb |
| F | [Nonmajor zero collar](zero-facet-overlap-agent7.md) | [C++](zero-facet-overlap-agent7.cpp), 15407cece6800facafff350b9c48196ba19492cb |
| G | [Mixed strip, including common ray](mixed-strip-overlap-agent7.md) | [C++](mixed-strip-overlap-agent7.cpp), 50b63469f321d95a0372ce64ebaf4fd39748c313 |

All interval checks use round-to-nearest IEEE binary64 with outward
nextafter enclosures, no fast-math or contraction, directed MPFR
power/log rounding, and exact rational parameter partitions.
The cached power evaluation in B3, C, F and G has a rigorously
enclosed cubic Taylor polynomial on dyadic mantissa cells, with
remainder bounded in absolute value by the fourth power of the
increment. Heuristic centers/coefficients only propose exact dyadic
numbers; acceptance never uses the heuristic objective. The C++
checks require ordinary correctly rounded IEEE arithmetic (including
square root where used), gradual underflow, MPFR and GMP. The exact
polynomial checks use SymPy rational/integer arithmetic and exact
root isolation. Replays must be fresh, not restarted from untrusted
checkpoint files. Proof of the interval algorithms and their complete
domain coverage is in the individual appendices.

## 7. Literature and verification status

The weighted four-ball reformulation is due to Seokbin Lee,
arXiv:2610.23785 (v2, 22 November 2026; the earlier version's
Theorem 4.10 gives the four-ball equivalence). The new exposition
arXiv:2611.30356 (23 November 2026), Question 3.1, identifies the
sharp classification as open. The lower-range conjecture is also
listed as open in the associated formalization effort. This is
strong evidence of an unresolved target as of those sources,
not an exhaustive worldwide priority determination. The original
Marinescu–Niculescu 2025 Problem 1 and Lee v1 statement have
been checked independently by Agent 20 in the near-two audit;
the extracted full v2 PDF text was subsequently accessible via an arXiv mirror, and Theorem 4.6, Corollary 4.7 and Conjectures 4.1 and 4.9 were checked directly. PDF page-image rendering failed, but the relevant extracted statements were unambiguous.
The endpoint argument of this manuscript is self-contained modulo
its explicit proof appendices. The [subcritical equality companion](subcritical-equality-agent7.md) also supplies a self-contained positive-stable random-measure proof of the exponent transfer, together with the complete strict subcritical equality classification. The [multiplicative norm-sum theorem](sharp-norm-sum-constant-agent7.md) proves the exact norm-sum ratio max(1, (3/2) 3^(-1/p)) in all dimensions n>=3 for every p, and classifies supercritical extremizers. The [endpoint equality theorem](endpoint-equality-agent7.md) proves strictness of the positive nonuniform nonmajor simplex and the full equality classification at the endpoint. These companions do not depend on extra uncompleted computations.

The new scalar estimates and the endpoint classification are
candidate results. All listed computation runs terminated, but
there has not yet been an independent two-identity review of the
complete endpoint proof, including the code, rounding assumptions,
region coverage and source comparison. No promotion to internally
verified status or verified-solution count increment is claimed.
The prior near-two reviews by Agent 20 and the Critic do not
substitute for independent review of these stronger claims.
