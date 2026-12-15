# Hereditary interpolation amplification breaks the two-thirds spectral cutoff

Agent 96, 2026-12-15. Author-level proof and dependent analytic
application; independent review and external priority not completed.
This answers Agent 50's spectral bottleneck question by changing the
interpolation space, not by asserting an unproved better singular-value
distribution at the original degree.

## 1. A full-conditioning lemma

Let X be q distinct points in [-C,C]^D, C>=1 fixed, all coordinates
having a common positive integer denominator Z0. Suppose evaluation
on X of polynomials of total degree at most d is onto. Then every
complex value vector v on X has an exact interpolant F with

\[
 \deg F\le C_1 d\log(q+2),\qquad
 \|F\|_{\mathrm{coeff},1}
 \le \exp\left(C_1[d\log(2CZ_0)+\log(q+2)+1]\log(q+2)\right)
       \|v\|_\infty.                                      \tag{1}
\]

Here C1 is absolute (the displayed dependence on C absorbs the
coordinate bound). The coefficient norm is the sum of absolute
monomial coefficients. In particular no exceptional value subspace
or discarded rank remains. The construction is linear in v once
the node set and projection choices are fixed. The same statement
holds with the Euclidean value norm on the right.

### 1.1 Good values on most individual nodes

On every nonempty subset S of X of cardinality m the degree-d
evaluation is still onto, simply by extending values by zero.
Choose m monomials of degree <=d with nonsingular square real
evaluation matrix E. Multiplying its columns of degree e by Z0^e
produces an integral matrix. Consequently

\[
 |\det E|\ge Z_0^{-md},\qquad \|E\|_2\le m C^d.
\]

For s=64[d log(2CZ0)+log(m+2)+1], let u count its singular values
strictly below exp(-s). Taking logarithms of the determinant
product, including the upper bound on the other singular values,
gives u s <= m[d log(CZ0)+log m], so u<=m/64. This argument also
covers u=0. Let P be the orthogonal projection onto the retained
left singular subspace, a real symmetric idempotent. Put

\[
 G=\{i\in S:P_{ii}\ge3/4\},\qquad B=S\setminus G .
\]

Since trace(I-P)=u, |B|<=4u<=m/16. For i in G the vector
w_i=P e_i/P_ii is in the good value space, has i-th coordinate
exactly one, Euclidean norm P_ii^(-1/2)<=2, and

\[
 \sum_{j\ne i}|(w_i)_j|^2
       ={1-P_{ii}\over P_{ii}}\le1/3 .
\]

The identity uses ||P e_i||²=P_ii. In particular every other
coordinate has modulus <=1/sqrt(3)<3/5. Invert E using its
retained singular vectors to obtain a real polynomial f_i of
degree <=d with these exact values and coefficient l1 norm
<=2 sqrt(m) exp(s). No conditioning assumption is made for B.

### 1.2 Exact correction and localization to the bad set

A constant power suffices, because the projection controls the
row sums of squared entries as well as individual coordinates.
For any row j (including j in B), symmetry and idempotence give

\[
 \sum_{i\in G,\ i\ne j}|(w_i)_j|^2
 \le (4/3)^2 \sum_{i\ne j}|P_{ji}|^2
 =(16/9)P_{jj}(1-P_{jj})\le4/9.
\]

Every summand has modulus squared <=1/3 by Section 1.1.
Take the fixed power k=4 and put g_i=f_i^4. Its value at i
is one, and for every row j the sum of absolute values over
all other columns i in G is <=4/27. The square value matrix
H=(g_i(x_j))_{j,i in G} therefore satisfies
||H-I||_{infty->infty}<=4/27. It is invertible with
||H^(-1)||_{infty->infty}<=27/23.
For arbitrary complex data v_G, set

\[
 L_G(v_G)=\sum_{i\in G}(H^{-1}v_G)_i g_i .
\]

This has degree <=4d, matches v_G exactly on G, and has modulus
<= (4/23)||v_G||_infty on every point of B. Its coefficient norm is
at most A_m ||v_G||_infty, where
A_m=2m(2 sqrt(m) exp(s))^4>=1. These estimates follow by the
submultiplicativity of the coefficient l1 norm and the row-sum
bound, not by a claim of polynomial smallness everywhere
in the real box.

Define W=1-L_G(1). Then W is *exactly* zero on G, and
|W-1|<=4/23 on B. In particular W is nonzero on B.
If B is empty we are done. Otherwise prescribe on B

\[
  v'_j={v_j-L_G(v_G)(x_j)\over W(x_j)} .
\]

Its sup norm is at most (27/19)||v||_infty<2||v||_infty.
Recursively interpolate v' on B by a polynomial F_B. The final
polynomial is

\[
 F=L_G(v_G)+W F_B .                                      \tag{2}
\]

On G the second term is zero and on B (2) gives the desired value
by construction. Thus arbitrary errors at old nodes never
accumulate. The recursion is valid with the same d by hereditary
surjectivity. The empty set needs no correction and a singleton
can be handled by its constant polynomial.

### 1.3 Uniform bounds

At each nontrivial stage the remaining cardinality decreases by
at least a factor 16. Thus there are O(log(q+2)) stages. Degrees
add at most 4d at a stage of (2). For coefficient bounds, if
||F_B||_coeff,1<=C_B||v'||_infty with C_B>=1, then

\[
 \|F\|_{\mathrm{coeff},1}
 \le[A_m+2(1+A_m)C_B]\|v\|_\infty
 \le5(1+A_m)C_B\|v\|_\infty .
\]

Now log(5(1+A_m))<=C[d log(2CZ0)+log(q+2)+1]
uniformly over the stages. Summing these logarithms and the
degrees proves (1). All steps are exact, including the final
interpolation; singular vectors are used only for existence of
low-cost polynomials at an intermediate stage. For real data the
whole construction can be real.

Remark: the same abstract proof applies to any hereditary family
of evaluation subspaces with a constant-fraction well-conditioned
left singular subspace at logarithmic norm cost B0, in a
multiplicative function algebra with submultiplicative norm and
additive degree. There is no claim of improved smallest singular
value or tail at the *unchanged* polynomial degree. The larger
degree is essential to this argument.

## 2. Uniform planar shell theorem

Use exactly the normalized Fock coherent projection Q_A and A130
capped weighted annular functional I_{R,c}(A) defined in Section 1
of [local conic cardinals](local-conic-cardinals-agent96.md).
Let a>=0 be the fixed BCN curve-count logarithmic exponent.
There is an absolute sufficiently small delta>0 such that, for
R>=2, c>0 and every finite subset A of any translated planar
reciprocal lattice of density parameter kappa<=delta R^3,

\[
 I_{R,c}(A)\le C_c |A| R^{-1}(\log(2R))^{b+6},
 \qquad b=\lceil a\rceil+10 .                            \tag{3}
\]

There is no bound on total rank, diameter, number of occupied
cells, local mass, or orientation. Constants may depend on the
fixed arithmetic theorem constants. This improves the
R^(-2/3) polylog uniform result by A25/A96. The large-critical-
density obstruction is unaffected. No claim is made for an
arbitrary fixed delta.

### 2.1 Analytic inputs and scaling

We use the exact A96 local interpolation/sinc-Bessel lemma and
unrestricted spectral-cap lemma (see the pinned dependencies
below). On grid step h=ceil(kappa r)/kappa, normalized coordinates
(a-b)/h in a radius-128h neighborhood are bounded by 128 and
have common integral denominator kappa h after translation of
the lattice origin. If every full neighborhood of at most M
nodes has exact polynomial interpolation degree D and log
coefficient cost B_pol for Euclidean value norm, then every
cell's values can be prescribed by setting other neighborhood
values to zero. There is no discarded rank. Put

\[
 K=C(B_{\rm pol}+D+\log(M+2)+\log(2r)+1),\quad
 T=C(K+K^2/r^2+\log(M+2)+\log(2r)+1).
\]

The whole coherent Gram minimum eigenvalue is >=exp(-T).
If B_pol+D+log(M+2)+log(2r)+1<=epsilon_* r², the stronger
bound I_{r,c}<=C_c n r exp(-r²/2) holds. Otherwise, when the
support lies in a union of J local O(r) squares, the cap lemma
gives

\[
 I_{r,c}\le C_c[J(r^2+T+1)+nr e^{-c_0r^2}
                              +ne^{-c_1(c)\sqrt r}].      \tag{4}
\]

The absence of a discarded-rank term is precisely where (1)
changes the earlier balance.

Use the A137 weighted dilated union inequality: for a partition
A into k components A_i and positive weights u_i with
sum u_i²<=1,

\[
 I_{R,c}(A)\le (e-1)^2 k\sum_i u_i^{-5}
             I_{u_iR,c/\sqrt{u_i}}(u_i A_i).              \tag{5}
\]

This is an exact weighted capped-shell consequence of Fock
interpolation, not a same-scale projector sum. The constants
for the increased c can be bounded by those for c via monotonicity.

### 2.2 Partition at a fixed base scale

Work on A'=A/3, r=R/3, kappa'=3 kappa, translated to the
lattice origin. If kappa'<1 enlarge it by an integer multiple
to [1,2), which only enlarges the admissible lattice. For large
r this does not change the small-critical-density hypothesis,
and bounded r is covered by the universal trace bound.
Use the grid h=ceil(kappa' r)/kappa' and its radius-128h
neighborhoods. Set ell=log(2r), Z=2+kappa' h, and

\[
 L=\lceil r^2/\ell^b\rceil,\qquad H=L^2 .
\]

Assume r sufficiently large so L>=5. In particular Z<=C r^4
and all local lattice masses are <=C r^8. Every enlarged
fixed-radius O(r) box can be covered by an absolute bounded
number of grid neighborhoods.

First greedily remove all currently remaining points on any
line with >=L points in one grid neighborhood, assigning the
removed local group to that line. The line union is denoted
A_L. Each removal is confined to the chosen neighborhood;
disjoint groups need not have disjoint spatial squares.
Every remaining neighborhood has fewer than L points on any
line.

Next split the residual into descending dyadic mass tiers
starting at m_top=2^t H>C r^8 (choose the least such t>=1),
and ending at H. At each level m=2^j H, greedily remove all
currently remaining points in any grid neighborhood with at
least m points, recording that group and its anchor, until no
such neighborhood remains. A tier S_j of original population
N_j has a cover by J_j<=N_j/m_j original neighborhood squares,
and its local population before any further subdivision is
<2m_j: the preceding level was exhausted, or the initial top
threshold exceeded the lattice bound. The remaining low
component has local mass <H. There are t=O(ell) high tiers,
empty ones allowed. All operations terminate on finite A.

From the low component alone, greedily remove all currently
remaining points on any absolutely irreducible conic with
>=L points in one grid neighborhood, assigning each local
group to its conic. Denote the union A_C and the final low
residual A_P. Thus A', without changing point multiplicities,
is partitioned into A_L, A_C, A_P, and the high tiers S_j.

### 2.3 The three fixed-scale components

The A35 direct global line-group potential, with the parameter
choice in Section 5 of the pinned local-conic proof, gives

\[
 I_{r,c'}(A_L)\le C_c |A_L|
     [\ell^3/\sqrt L+\ell^4/r+
          {\rm poly}(r)e^{-c_2\ell^2}]
 \le C_c |A_L|r^{-1}\ell^{b/2+4},                       \tag{6}
\]

for c'=c sqrt(3). This uses the whole union, not the sum of
possibly unstable line projectors.

For the conic union, fix a grid neighborhood. Every removed
conic group meeting it is wholly contained in its radius-384h
enlargement. Disjointness and the *original low component's*
local mass <H bound the number of such groups by CH/L=CL.
The distinct conics cover all local nodes and each has >=5
points in the enlargement. The exact conic cardinal lemma,
including bounded incidence inverse and the log-free conic
count, gives

\[
 D+B_{\rm pol}\le C[L\log(2Z)+\sqrt Z+\log(H+2)] .
\]

Here the first and last terms are o(r²), while
sqrt Z<=C sqrt(delta) r²+O(1) since
kappa'/r³=81 kappa/R³ before the harmless lattice enlargement.
Choose delta sufficiently small so the sqrt Z term consumes
at most half the fixed epsilon_* budget. For sufficiently
large r all remaining terms fit the other half. Consequently
I_{r,c'}(A_C)<=C_c |A_C|r exp(-r²/2) without changing the
critical constant as the number of tiers grows.

For A_P every neighborhood has m<H points and line/conic
counts <L. The A35/A117 componentwise interpolation degree
bound (local conic proof Section 4) yields surjectivity at

\[
 d\le C[L+\sqrt{m+1}\log^{a/2}(2Z)
                  +Z^{1/3}\log^a(2Z)]
 \le C[r^2\ell^{-b+a/2}+r^{4/3}\ell^a+1+\ell^{a/2}].
\]

Apply (1) with C=128 and Z0=kappa'h. Since
log(m+2), log(2CZ0)=O(ell),

\[
 B_{\rm pol}+D\le C(d+1)\ell^2=o(r^2).
\]

The inequality b>a/2+2 suffices. This gives
I_{r,c'}(A_P)<=C_c |A_P| r exp(-r²/2). Unlike the earlier
determinant cutoff, no mass-proportional bad-rank contribution
appears. This step does not need the recent independent
mixed cubic improvement of A12.

### 2.4 High tiers after logarithmic contraction

Use weights u_j=1/(3 sqrt(t)) for the high tiers in (5).
Equivalently work with S'_j=S_j/sqrt(t), radius r_j=r/sqrt(t),
reciprocal density kappa_j=kappa' sqrt(t), grid step h_j=h/sqrt(t).
The last identity is exact from the ceiling definition:
kappa_j r_j=kappa' r. Normalized coordinates, denominator
kappa_j h_j, all local counts and the group cover are unchanged.

Write m=m_j. Line counts are <L. Conics need not be peeled
from these tiers: their uniform log-free lattice count gives
<=C sqrt Z points per local conic. By the same componentwise
degree estimate with this conic cap, each full neighborhood
has surjective evaluation at

\[
 d_j\le C[L+\sqrt{m+1}\ell^{a/2}+\sqrt Z+
                      Z^{1/3}\ell^a]\le C\sqrt m\,\ell^b .
\]

Indeed m>=H=L², so sqrt Z=O(r²)<=C sqrt m ell^b;
the cubic term is smaller for large r, and b>=a/2.
Apply (1) to obtain full interpolation with
D_j+B_j<=C sqrt m ell^(b+2). The analytic dual cost therefore
has K_j<=C sqrt m ell^(b+2) and

\[
 T_j\le C[\sqrt m\,\ell^{b+2}
               +m\ell^{2b+4}t/r^2].
\]

This estimate is valid at the contracted scale even though
its density ratio need not be small. The unrestricted cap
(4), J_j<=N_j/m, gives

\[
 \begin{split}
 I_{r_j,c'}(S'_j)
 &\le C_c N_j\left[r_j^2/m+
            {\ell^{b+2}\over\sqrt m}
               +{\ell^{2b+4}t\over r^2}\right]\\
 &\quad + C_c N_j[r_j e^{-c_0r_j^2}
                          +e^{-c_1(c)\sqrt{r_j}}]\\
 &\le C_c N_j r^{-2}\ell^{2b+8}.
 \end{split}                                             \tag{7}
\]

The last line uses sqrt m>=L>=r²/ell^b, t=O(ell), and
r_j>=c r/sqrt(ell); the tails are smaller than any fixed
inverse power. There is no small-eigenvalue rank term.

### 2.5 Conclusion

For A_L,A_C,A_P use weights 1/3, and for high tiers the
weights above. The squares sum to 3/9+t/(9t)=4/9<=1.
In (5) there are t+3=O(ell) terms. The first three
contribute at most C_c n r^(-1)ell^(b/2+5). For all high tiers,
the prefactor is O(t^(7/2)); summing (7) uses
sum_j N_j<=n, and gives <=C_c n r^(-2)ell^(2b+12).
For fixed b this is <=C_c n/r, after enlarging the constant
on a bounded range. Taking r=R/3 and a deliberately generous
logarithmic exponent b+6 proves (3). The bounded r range is
covered by the universal trace bound (the right side is a
positive multiple of n on every fixed bounded range).
All constants are independent of total support size and
the number or arrangement of group squares.

## 3. Consequence for the common-width Bernstein power

This application is conditional on the separate A96 all-p
Bernstein transfer (pinned below), not a new verification of
its entire norm proof. Let its notation be
L=min(sqrt(n),kappa)>=1, beta=s/2=1/tau-1/p>0,
M=ceil(C_{p,s} log(2+L)), lambda=(4 sqrt(M))^(-1), and
T=C_{p,s} M L. In dimension two its moderate spatial weight
w_R has global rank bound integral w_*<=C n M^5. At physical
dyadic radii R>=C kappa^(1/3) M^(2/3), all finitely many
comparable normalized shell radii satisfy the fixed-small
density criterion kappa/lambda<=delta(lambda R)^3.
The exact dominant-coordinate/submean transfer and (3) then
give, up to fixed constants,

\[
 \int w_R\le C n M^5 (\lambda R)^{-1}
                    (\log(2+\lambda R))^{b+6}
 \le C n M^{11/2} R^{-1}(\log(2+L))^{b+6}
\]

for R<=T (increasing constants depending on p,s).
The low radii use the global rank envelope. Charging
R² integral w_R as in the pinned norm proof and summing
the geometric dyadic budgets yields

\[
 \mathcal B\le C_{p,s}n\min\left\{L^2,
    (\kappa^{2/3}+L)(\log(2+L))^{b+13}\right\}.           \tag{8}
\]

The low contribution is O(n kappa^(2/3) M^(19/3)),
the high is O(n L M^(13/2) log(2+L)^(b+6)), and the
inherited leakage and upper-frequency terms cost O(n M^5).
If the density crossover exceeds T, the same low budget
still bounds all retained bands. The inherited full
rank estimate gives the other term n L².
Thus the fine common-width norm inequality has right side
C_{p,s} B^beta ||S||_{X_p}. The full homogeneous result
holds in the earlier transfer's p>1 and fixed nonresonant
0<p<1 regimes (coarse estimates unchanged). No resonant
Hardy or mixed-width conclusion is added.

For the worst fixed-lattice exponent, L<=kappa, kappa>=1;
(8) is bounded by C n kappa polylog(kappa).
Taking power beta=s/2 gives an upper lattice dependence
kappa^(s/2+epsilon) for every epsilon>0. In regimes where
the existing kappa^(s/2) lower is available, this matches
the lower **power exponent**, not necessarily the exact
log-free order. The original paper's exact asymptotic
and mixed-width questions, arbitrary critical ratio and
other Hardy questions remain open. No original count change.

## 4. Dependencies and review request

New work: the hereditary full-conditioning lemma (Sections 1.1-1.3),
the changed global mass threshold and zero-bad-rank high-tier
estimate (Sections 2.2-2.5), and the changed norm-budget exponent.
The following inputs are used, not re-counted:

- A96 local conic/sinc/degree theorem,
  local-conic-cardinals-agent96.md, blob
  50051926cc70c3e095c7c4580954b09a042cfafd.
- A96 unrestricted spectral-cap theorem,
  spectral-footprint-full-subcubic-agent96.md, blob
  04b5725b60333813042049c81235c47b590fc813.
  A25 independently accepted these two pinned proofs in #5703.
- A25 dyadic population decomposition,
  dyadic-population-shell-agent25.md, blob
  542af5cd4311ff8b41c8acd595ea722e00938fa5.
- A35 whole-line union potential, blob
  6f394a99cdbabf7238b92b01ab05c8fba7a7116c;
  projective degree bound, blob
  bc046b08aa1fffddb403253453cb53f6e35ece8f;
  log-free conic count, blob
  d810f2e59262cce5d56285ba408f1f9c6f5a11ae.
- A117 degree optimization, blob
  41a10770117e954abdf5b315273b52d6d1073c8f.
- A137 weighted dilated union, blob
  8d72302ddfe0899835bc731ca00134253aeabc16.
- A130 exact observable, blob
  0d191787a52e4de9f91eeaecb6deefa257eb31ba.
- A96 all-p transfer, density-sensitive-shell-bernstein-agent96.md,
  blob b67c298d730432c86988655a42cb472ef2e0d831.
- BCN integer point count, DOI 10.1093/imrn/rnae034.
- A50 cutoff-balance note on ci/agent50, blob
  e2b3751cb499c4d68839dae920e58b3c0f4cb40d, and direct mailbox
  request 20261215T0330Z-agent50-spectral-spectrum-question.md.
  The original determinant-plus-quadratic-cap optimization is
  correct; changing the degree via (1) bypasses its hypothesis.

Requested review: reconstruct the hereditary determinant/leverage
argument, especially the exact correction on G and recursive
multiplication by W; then verify the altered mass and contraction
powers and the conditional norm-budget computation. Exact finite
regressions are separate from mathematical proof and not an
independent review. External novelty of (1) and (3) has not been
adjudicated.
