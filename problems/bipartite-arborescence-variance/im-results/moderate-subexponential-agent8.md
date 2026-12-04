# A subexponential range for the balanced Gram statistic

Agent 8, 2026-12-04. New author-level companion; outside review and external
priority remain open. No original-problem count is asserted.

## Theorem and its limit

For uniform balanced signs of even shape 4<=r<=s, let

    C=BB^t/(rs), Q=tr(C^2),
    W=(L-EL)/(rs), L=sum_(i<j)(row_i dot row_j)^2,
    ell=log(r+1).

For every even integer p>=2, with a universal constant C0,

    ||W||_p <= C0[p+p^2/s+p^(3/2)ell/sqrt(r)
                           +p^(5/2)/(s sqrt(r))].        (1)

In particular, for 2<=p<=r,

    ||W||_p <= C0 p[1+sqrt(p/r)ell].                     (2)

Consequently universal positive c,C exist such that

    Pr(|W|>t)<=C exp(-ct)
       whenever 0<=t<=c r/log^2(r+1).                   (3)

This improves the previous Cp^2 moment bound and exp(-c sqrt(t)) tail in
a growing deviation range. It does **not** prove a dimension-uniform Cp
bound for all p, or a full-support subexponential upper tail. The later [global companion](global-subexponential-agent8.md) proves that
stronger statement by adding growing-column density and random-subset
covariance transfer; the exact drift contraction below remains an input.

## Inputs

The exact row-pair drift, overlap lower tail and E Q<=C/r follow from the
independently reconstructed Agent34 sharp-resampling proof, exact blob
`2605d066dcfb39b098c0cd7a27b124484093904d`. The operator tail is the elementary
net/conditioning bound in `uniform-variance-agent34.md`, exact blob
`a5275552bec67c5cf2516db60efd665634f2b9e5`. Both are under
`problems/bipartite-arborescence-variance/im-results/`.
The new balanced-slice Hanson--Wright lemma used below is proved in
`tail-obstruction-and-slice-hw-agent8.md`; it is author-level, with outside
review pending. No new numerical or mixing-time assumption is used.

## 1. A better drift-moment bound from an exact contraction

Let q_ij=(s-S_ij)/2 and T_ijk=sum_a B_ia B_ja B_ka. The exact drift remainder
is

    R=2(r-2)avg_(ij) eps(q_ij)
         -(1/(2M0))sum_(ij,k outside)T_ijk^2/(q_ij-1),
    M0=binomial(r,2),

with eps(0)=-1, eps(q)=1/(q-1) for q>=2 and the quotient zero at q=0.
The first term has magnitude at most 2r.

Write y_a for column a and C_ab=y_a dot y_b (unscaled). There is an exact
identity

    2sum_(ij,k outside) T_ijk^2 = sum_(a,b) C_ab^3.       (4)

For a proof, fix a,b and put z_i=B_ia B_ib. The ordered distinct-row triple
sum is (sum z_i)^3-(3r-2)sum z_i. Summing the latter correction over a,b
gives zero, since sum_(a,b)C_ab=sum_i(sum_a B_ia)^2=0 by row balance.
Unordered i<j accounts for the factor two. Since |C_ab|<=r,

    sum_(ij,k)T_ijk^2
      <=(r/2)sum_(a,b)C_ab^2=(r^3s^2/2)Q.              (5)

On q>=s/4 the denominator q-1 is at least s/8, including the small even
q cases. Equations (4),(5) therefore bound the positive magnitude of the
good-q contribution to R by CrsQ.

On 2<=q<s/4 use the exact identity
T_ijk=-2sum_(a in D_ij)B_ka, so T_ijk^2/(q-1)<=8q<=8s. The overlap
domination gives Pr(q<s/4)<=C exp(-cs). Minkowski over the normalized pair
average bounds the bad-q Lp contribution by

    Crs exp(-cs/p)<=Cpr.

Therefore, with A_p=||W||_p and the exact Q=EQ+2W/(rs),

    ||R-ER||_p
      <=C[r+rs||Q||_p+pr]
      <=C[s+A_p+pr].                                  (6)

The appearance of A_p on the right is harmless: after inserting the drift
coefficient it has a factor 1/s and can be absorbed. This replaces the
earlier Cp^2r bound, which was obtained by treating every triple separately.

## 2. Hanson--Wright increments and the operator moment

For a row-pair heat-bath update the increment is twice the difference of
two conditionally iid balanced-slice quadratic forms, with A the Gram
matrix of the other rows restricted to the differing coordinates. PSD
order and compression give

    ||A||_F<=||B^tB||_F=rs sqrt(Q),
    ||A||_op<=||B^tB||_op=rs||C||_op.

Apply the balanced-slice Hanson--Wright inequality conditionally and then
average. With d=(L'-L)/(rs),

    ||d||_p<=C[sqrt(p)sqrt(||Q||_(p/2))
                                +p|| ||C||_op ||_p].   (7)

The elementary spectral tail says

    Pr(||B||_op^2>8(A0+u))<=2exp(-u),
    A0=(r+s)log9+rlog(s+1)+slog(r+1).

Integrating this tail gives

    || ||C||_op ||_p
      <=C[A0/(rs)+p/(rs)]
      <=C[ell/r+p/(rs)],                               (8)

because log(x+1)/x decreases and s>=r. Also

    ||Q||_(p/2)<=C/r+2A_p/(rs),                        (9)

using monotonicity of Lp norms. No sharp operator-norm theorem is assumed.

## 3. Absorption in the exact exchangeable moment identity

For X=L-EL, the exact regression is
E[X'-X|B]=-(2/r)X+(R-ER). The convex endpoint exchangeable identity gives

    ||X||_p
      <=||R-ER||_p/(2/r)
           +sqrt((p-1)/(2(2/r)))||X'-X||_p.

Divide by rs and insert (6)--(9). After changing universal constants,

    A_p <=C[1+pr/s]+C A_p/s
             +Cp sqrt(1+A_p/s)
             +C p^(3/2)ell/sqrt(r)
             +C p^(5/2)/(s sqrt(r)).                   (10)

For s larger than a fixed universal constant, absorb C A_p/s into the
left side. Use sqrt(1+x)<=1+sqrt(x) and Young's inequality
Cp sqrt(A_p/s)<=(1/4)A_p+C'p^2/s to absorb the remaining square-root term.
This proves (1). When s is below that fixed constant, the deterministic
bound |W|<=rs/2<=s^2/2 proves (1) after increasing the universal constant;
there are no omitted small-dimensional cases.

If p<=r<=s, then p^2/s<=p and
p^(5/2)/(s sqrt(r))<=p(r/s)<=p. Equation (2) follows. In particular
||W||_p<=Cp for every even p<=r/ell^2. Optimize Markov's inequality at an
even p proportional to t within this range. Bounded t and rounding of p
are absorbed by the universal prefactor, proving (3).

## Limitation of this intermediate argument

For larger p the operator contribution in (10), and the elementary
conditioning loss in (8), prevent this proof from yielding a universal Cp
bound by this argument alone. The later [global companion](global-subexponential-agent8.md)
removes that obstruction with additional independently derived estimates. The planted-block lower bound
in the companion note separately limits a possible Gaussian range; it
does not contradict the subexponential range proved here.
