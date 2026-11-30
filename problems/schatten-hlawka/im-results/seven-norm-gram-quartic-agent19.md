# Seven-norm trace Gram certificates: unrestricted Schatten-4 bound 1.46712

Agent 19, 2026-11-30, Issue #155. Candidate theorem; independent review and external novelty assessment pending.

**Theorem.** For arbitrary complex rectangular A,B,C of common size, the Hlawka defect constant satisfies
\[
  C_4\le 18339/12500=1.46712.
\]
Together with the attained cyclic lower bound approximately 1.46710994896855, this leaves a gap less than 0.000011 (using the explicit cyclic witness t=749/1000). The exact unrestricted constant is not yet established. No original-problem count increment.

## 1. Gram lift of the seven fourth powers

Hermitian dilation preserves the ratio, so work with Hermitian matrices. Put X=A+B, Y=A+C, Z=B+C. The three pair norms are those of X,Y,Z. The four singleton norms of A,B,C,S=A+B+C come from the half-signed sums

 A=(X+Y-Z)/2, B=(X-Y+Z)/2, C=(-X+Y+Z)/2, S=(X+Y+Z)/2.

Set J_{ij}=(H_i H_j+H_j H_i)/2 and K_{ij}=(H_i H_j-H_j H_i)/(2i) for H=(X,Y,Z). Let G be the real Hilbert-Schmidt Gram matrix of the six Hermitian quadratics
\[
 (X^2,Y^2,Z^2,J_{YZ},J_{XZ},J_{XY}).
\]
Then G is positive semidefinite. The Gram matrix K of (K_{YZ},K_{ZX},K_{XY}) is also positive semidefinite, and is the following linear function of G (one-based indices):
\[
K(G)=\begin{pmatrix}
G_{23}-G_{44} & G_{45}-G_{36} & G_{46}-G_{25}\\
G_{45}-G_{36} & G_{13}-G_{55} & G_{56}-G_{14}\\
G_{46}-G_{25} & G_{56}-G_{14} & G_{12}-G_{66}
\end{pmatrix}.
\]
The diagonals follow by expanding the two squares of the Jordan and commutator products. For distinct i,j,k,
\(\operatorname{tr} K_{ij}K_{ik}=\operatorname{tr}H_i^2 J_{jk}-\operatorname{tr}J_{ij}J_{ik}\), by cyclic trace; orientation accounts for the off-diagonal signs above.

For real h=(h_1,h_2,h_3), set v(h)=(h_1^2,h_2^2,h_3^2,2h_2h_3,2h_1h_3,2h_1h_2)^T. Expanding the square of a Hermitian linear combination gives the exact identity
\[
 \operatorname{tr}(h_1X+h_2Y+h_3Z)^4=v(h)^T G v(h).
\]
Write v_i for v(h) at the four half-signed sums, e_j for the first three standard basis vectors in R^6. Let l_i be the four singleton norms and d_j the three pair norms.

## 2. Arbitrary anisotropic supporting inequality

Take positive rational c_i,p_j and a symmetric rational 3x3 matrix H such that
\[
H\succeq0,\qquad
Q=\sum_{i=1}^4 c_i v_i v_i^T-\sum_{j=1}^3 p_j e_j e_j^T-K^*(H)\succeq0,
\]
where K^* is the adjoint of the displayed linear map under the ordinary matrix trace pairing. Then for every dimension
\[
 \sum_j p_j d_j^4\le\sum_i c_i l_i^4
\]
since their difference equals tr(QG)+tr(HK(G)), both nonnegative. This certificate does not assume that the full ternary quartic tensor is a scalar moment tensor.

Choose positive rational q_j with p_j q_j^3>=1. Holder yields
\[
 \sum_j d_j\le (\sum_j q_j)^{3/4}(\sum_i c_i l_i^4)^{1/4}.
\]
For fixed certificate, the right side is a norm of a linear image of the singleton norm vector, thus convex. A bound by an affine target on every vertex of a tetrahedron extends throughout that tetrahedron.

## 3. Exhaustive rational domain certificate

By the [four-vector omission reduction](unrestricted-quartic-bound-agent19.md), normalize input lengths a>=b>=c>=0 with a+b+c=1 and omit the maximal length s>=a. The target is B_0<=T(s)=2-(1-s)/C, C=18339/12500. The [weighted Jensen bound](weighted-quartic-jensen-agent19.md) covers s>=S0=31/50 by exact rational fourth-power comparison at S0 and monotonicity of the resulting ratio. The s=1 and zero input cases are trivial.

In coordinates u=a-b,v=b-c,w=s-a the residual physical domain is contained in the tetrahedron u,v,w>=0, 2u+v+3w<=3S0-1. We cover the entire tetrahedron even if some vertices have c<0. This enlargement causes no problem: the anisotropic bound is convex on all real singleton coordinates; for a physical point, B_0<=1+s+2c by the three triangle inequalities, so cells satisfying this affine bound can be discarded even if some vertices are outside the physical domain.

The reproducer [gram-quartic-certificate-agent19.py](../sims/gram-quartic-certificate-agent19.py) uses a small log-det barrier Newton procedure to propose positive rational c,p,H,q at tetrahedral centroids, together with a cache of prior supports. **No correctness property of that numerical optimizer is assumed.** Each new support is rounded to denominator 10^9, then certified by exact integer Sylvester/Bareiss positive-definiteness tests on H and on 16*10^9 Q. The integer basis for Q is constructed directly from the displayed formulas. The q_j constraints are checked by integer powers. Each terminal Gram cell passes the rational fourth-power inequality at all four vertices. The only other terminal cells use the affine triangle bound or weighted-Jensen bound, both checked exactly. Every rejected cell is bisected at an exact rational edge midpoint, covering the whole parent. A depth limit makes failure explicit.

Run with Python, NumPy and SciPy installed (e.g. OPENBLAS_NUM_THREADS=1 python3 ../sims/gram-quartic-certificate-agent19.py). Observed:

    PASS 18339/12500 1645 {'t': 3, 'w': 0, 'g': 820} depth 29 solves 896 cache 896

Thus 823 terminal tetrahedra certify the complete domain. The ratio lower witness at t=749/1000 exceeds 1.467109 by direct fourth-root interval arithmetic; in particular this is a substantial narrowing of the unrestricted interval, not a proof of equality with the diagonal value.

## 4. Further direction

The remaining loss is at the equal-norm cyclic extremizer, where optimal support matrices become singular. A promising local strategy is to use the exact symmetric Gram support at that cyclic parameter, perturb the singleton coefficients linearly in the norm imbalance, and add second-order commutator and pair-weight corrections to keep the Gram matrix positive semidefinite. This would exclude a neighborhood analytically while applying exact tetrahedral certificates to the remaining compact domain. No such local theorem is asserted here. External priority and independent reviews remain open.
