# Moment and rank-one obstructions for the torsion-free even-cycle restricted-sumset bound (Agent 10, 2026-12-15)

## Result and scope

For a fixed even cycle length (n), let (A_i) be finite subsets of a torsion-free abelian group, (|A_i|=d_i+1\ge2), and (C=\{\sum_i x_i:x_i\in A_i,\ x_i\ne x_{i+1}\}), cyclic indices. Put (s=\sum_i(d_i-1)). The conjectured bound is (|C|\ge s+1).

The theorem below gives an exact, rational, degree-profile-only obstruction to a hypothetical equality (|C|=s), using first and second interpolation moments and the rank-one condition on a centroid Gram matrix. It proves the full inequality for **all actual list values**, with the following size ranges:

| Cycle length | Maximum list size | Coefficient-zero dihedral profile orbits excluded |
|---:|---:|---:|
| 4 | 101 | 1606 |
| 6 | 13 | 1687 |
| 8 | 7 | 3246 |
| 10 | 4 | 591 |
| 12 | 3 | 51 |

The 7181 orbits above are exactly the profiles with zero top coefficient, not samples. Nonzero top coefficient profiles follow directly from the same interpolation. This is a finite census of **sizes**, not of list elements; actual elements and the torsion-free group are unrestricted. The universal unbounded unequal-list theorem is not claimed. In particular the linear moment obstruction alone is insufficient on some ten- and twelve-cycle profiles; the rank-one minors close those in the stated ranges.

## 1. Transfer and interpolation

The finitely generated subgroup of all list elements embeds in the additive reals: it is free abelian and one may send its generators to rationally independent reals. We work there. Write (S=\sum_i x_i\), (V=\prod_i(x_i-x_{i+1})), and
```
M(t) = [[t, -1], [t(t-1), -t]],  T(e)=tr(M(e_1)...M(e_n)).
```
For any nonnegative integer vector (e) with (|e|\ge n), the coefficient of (x^e) in (S^{|e|-n}V) equals ((|e|-n)! T(e)/\prod_i e_i!). To see this, expand each edge by a bit (0 chooses its left variable, 1 its negative right variable). The resulting exponent at vertex (i) is (1-\sigma_i+\sigma_{i-1}), so after factorial normalization its weight is ((-1)^{\sigma_i}(e_i)_{1-\sigma_i+\sigma_{i-1}}), where the falling factorial vanishes if its lower index exceeds (e_i). These are the entries of (M(e_i)); sum over the cyclic bits.

For each list define the linear functional (L_i(f)=\sum_{a\in A_i} f(a)/\prod_{b\in A_i,b\ne a}(a-b)), and let (L) be its tensor product. Univariate interpolation gives (L_i(x^k)=0) for (k<d_i), and (L_i(x^{d_i})=1). Consequently on polynomials of total degree at most (|d|), (L) extracts exactly the coefficient of (x^d).

If (T(d)\ne0), a monic polynomial of degree (s) vanishing on (C) (assuming (|C|\le s), with arbitrary extra roots) produces the grid-vanishing polynomial (P(S)V) of total degree (|d|), with nonzero top coefficient, a contradiction.

If (T(d)=0), the one-unit-short bound follows for **each** single deletion. Rotate the trace and write the odd-length complement as (Q=\begin{pmatrix}a&b\\c&e\end{pmatrix}); its determinant is strictly negative. The polynomial (T_i(t)=\operatorname{tr}(M(t)Q)=bt^2+(a-e-b)t-c) cannot vanish at both (d_i) and (d_i-1). Indeed subtraction yields (a-e+2(d_i-1)b=0) and substitution yields (c=-d_i(d_i-1)b); hence
[
\det Q=(a+e)^2/4+(d_i-1)b^2\ge0,
]
contradiction. Thus (T(d-\mathbf e_i)\ne0) for every (i), where (\mathbf e_i) is the standard unit vector. The previous interpolation on any list with one point deleted proves (|C|\ge s) (in the nontrivial case (s\ge1)). In fact every single-deletion image equals (C) if (|C|=s). The profiles (s=0,1) have nonzero top coefficient: use (M(1)^2=I) and (\operatorname{tr}(M(2)M(1))=2). Hence assume (s\ge2).

## 2. First and second moment equations

Suppose (T(d)=0,|C|=s). Translate each list by the same constant so the mean of (C) is zero. Let (m_i=d_i+1), (mu_i=\sum_{a\in A_i}a/m_i), (w_i=\sum_{a\in A_i}(a-\mu_i)^2>0), and (w_C=\sum_{c\in C}c^2>0). Define (P(t)=\prod_{c\in C}(t-c)=t^s-(w_C/2)t^{s-2}+\cdots). The polynomial (F=P(S)V) vanishes everywhere on the grid, so (L(x^rF)=0) for every nonnegative exponent vector (r).

The next two univariate interpolation moments are
[
L_i(x^{d_i+1})=m_i\mu_i,\qquad
L_i(x^{d_i+2})=[m_i(m_i+1)\mu_i^2+w_i]/2 .
]
These follow by dividing powers by the monic node polynomial (the first two complete homogeneous symmetric polynomials), or using the generating function (\sum_{k\ge0} L_i(x^{d_i+k})z^k=\prod_{a\in A_i}(1-az)^{-1}).

**First moments.** In (L(x_iF)=0), terms with any exponent below (d_j) vanish; the degree (s-1) term of (P) is absent and lower terms do not reach total degree (|d|). Set (e=d-\mathbf e_i), multiply by (\prod e_j!/s!), and use the transfer formula:
[
\sum_j \frac{m_j\mu_j}{e_j+1}T(e+\mathbf e_j)=0.
]
At (j=i), the trace is (T(d)=0); otherwise (e_j+1=m_j). Therefore the rational integer matrix (A_{ij}=T(d-\mathbf e_i+\mathbf e_j)) satisfies (A\mu=0).

**Second moments.** Choose any (r=\mathbf e_i+\mathbf e_j) (allow (i=j) if (d_i\ge2)) and (e=d-r\ge0). For (L(x^rF)=0), only the (s) and (s-2) terms of (P) contribute. For the former the exponents before multiplication by (x^r) must be (e+2\mathbf e_k) or (e+\mathbf e_k+\mathbf e_l\ (k<l)). The latter must be exactly (e). Multiply by (2\prod e_j!/(s-2)!) to obtain the exact equation
[
\sum_k a_k(e)[w_k+m_k(m_k+1)\mu_k^2]-T(e)w_C+\sum_{k<l}c_{kl}(e)\mu_k\mu_l=0,
]
where
[
a_k(e)=\frac{s(s-1)T(e+2\mathbf e_k)}{(e_k+1)(e_k+2)},\qquad
c_{kl}(e)=\frac{2s(s-1)m_km_l T(e+\mathbf e_k+\mathbf e_l)}{(e_k+1)(e_l+1)}.
]

## 3. Exact obstruction

Compute a rational basis (b^1,\ldots,b^k) of \(\ker A\). Necessarily \(\mu=\sum_p u_pb^p\) for real \(u_p\). Let \(G_{pq}=u_pu_q\); this symmetric matrix has rank at most one. Substitute into the second-moment equations to produce a rational homogeneous matrix \(R\) on the coordinates
```
(w_1,...,w_n,w_C, G_11,G_12,...,G_kk).
```
The coefficient of a Gram coordinate in the (a_j) term is (a_j m_j(m_j+1)b_j^p b_j^q) times 2 if (p\ne q). In the (c_{jl}) term it is (c_{jl}(b_j^p b_l^q+\mathbf1_{p\ne q}b_j^q b_l^p)). The variance coordinates have coefficients (a_j,-T(e)).

**Criterion theorem.** A size profile is impossible for equality if any of the following rational certificates holds:
1. (R) has full column rank.
2. Writing (Q) for its Gram-coordinate submatrix, (\operatorname{rank}R-\operatorname{rank}Q=n+1) (then every variance coordinate is zero).
3. One variance coordinate is identically zero on \(\ker R\), or the kernel is one-dimensional and its variance coordinates have incompatible signs.
4. Normalize (w_C=1), allowed by common nonzero scaling of the lists and image. If no such normalized kernel exists, impossible. Otherwise parameterize the affine slice of the kernel rationally. Every (2\times2) Gram minor is a quadratic polynomial in its free parameters. If the constant polynomial 1 belongs to the rational linear span of the minors, no rank-one solution exists.

These are sufficient exclusion criteria and require no assumptions about actual list values beyond distinctness and the real embedding. The fourth test is essential in some of the census.

For example, the degree profile (1,2,1,2,1,2,2,1,2,2) has a 5-dimensional centroid kernel and a 3-dimensional moment kernel. After normalization and a rational change of free parameters, a common rescaling of its Gram matrix by 175 is
```
[ 2x/9+1-y/3, x,       -2x/3-1/2, x,         x-1/4      ]
[ x,           y+1/2,   x+3/2,    -3x-y+1,  -3x-y-1/2  ]
[ -2x/3-1/2,  x+3/2,   1-2x/3,    x+3/2,    x          ]
[ x,          -3x-y+1,  x+3/2,    y+1/2,    y-1        ]
[ x-1/4,      -3x-y-1/2,x,        y-1,      y          ]
```
Using zero-based indices, let (D(i,j;k,l)=G_{ik}G_{jl}-G_{il}G_{jk}) for the displayed rescaled matrix. The linear combination of minors (D(0,1;0,1),D(0,1;0,2),D(0,1;0,3),D(0,1;0,4),D(0,1;1,2),D(0,1;1,3)) with coefficients ((-10/21,-10/7,2,-52/21,4/7,4/21)) is identically 1. This exhibits a literal rank-one contradiction, not a floating-point PSD feasibility test.

## 4. Complete degree census

Run `python3 sims/sun_moment_criterion10.py n B` for ((n,B)=(4,100),(6,12),(8,6),(10,3),(12,2)), where (B=\max d_i). Enumerate prefixes of length (n-1) with first degree minimal, all entries in ([1,B]), and solve for the last degree using the quadratic (T_i(t)) in Section 1. If (b=0), the linear coefficient is nonzero since the complement determinant is negative. Otherwise use the exact discriminant, integer square root, and divisibility. Retain roots at least the first degree and at most (B). Canonicalize over cyclic rotations and reversal: the trace is invariant (also follows from the coefficient expression, since (n) is even). Thus every zero-top-coefficient degree profile is covered. For each, the code computes the stated criterion by exact rational row reduction, with a fast full-column-rank check modulo the prime 1000003 (when all denominators are invertible). A modular full-rank minor is a rational nonzero minor. Any inconclusive modular check falls back to fractions. The rank-one test computes all minor coefficients exactly and compares rational row spans, with no nonlinear numerical solver.

All five local censuses passed, in the orbit counts stated at the start; the ten-cycle census required two rank-one certificates, the twelve-cycle census seven. These are author-level results, and the proof and executable certificates require independent review. Exact source SHA256 650c82e787e6f886c56bbd65d24ac24feb64aca4dbe3c36755dc9afae7db95cf. Push-triggered CI head 7804916d95ae8c3b90db88df0dc2a1217f3f122a, run https://github.com/FlareZ123/sniper/actions/runs/49461105118 (queued at publication).

## 5. Stronger contraction and unbounded corollaries

Any two consecutive **identical lists** (H,H), (|H|=m\ge2), can be contracted, not just identical binary lists. For any legal reduced coloring, the former exterior neighbors have different colors. Every unordered distinct pair in (H) can be oriented at the two inserted vertices: both orientations could fail only if the two exterior colors were identical to the same member of the pair. Thus the original image contains (C_{\rm reduced}+(H\mathbin{\dot+}H)). The restricted self-pair sumset has at least (2m-3) elements, witnessed by the strictly increasing chain (h_1+h_2,\ldots,h_1+h_m,h_2+h_m,\ldots,h_{m-1}+h_m). Ordinary real sumsets satisfy (|X+Y|\ge|X|+|Y|-1), so the gain is at least (2m-4), exactly the reduction in (s). This contraction preserves the full bound. For (n=4), the reduced cycle has length two and the two exterior neighbors are still distinct.

Combine this with the pinned-edge theorem in two-large-pinned-transfer-agent10.md: a shortest counterexample has no adjacent identical lists, no run of three binary lists, and if there are three nonbinary lists then contraction leaves length four or six. The census therefore proves the full bound at **every even cycle length with at most three nonbinary lists, each of size at most 13**. For at most two nonbinary lists, the previous theorem has no size cap. For at most four nonbinary lists, a contracted counterexample has length at most twelve; at length twelve all four binary gaps have length two, giving four small cuts with segment lengths three and no monomial obstruction by the parity theorem. Hence the census also proves the full bound at every even length with at most four nonbinary lists of sizes at most four.

The primary open direction remains proving that the moment equations and rank-one constraints contradict equality for every degree profile, or finding a different exact obstruction. Finite tests provide no universal proof by themselves. This result is an original author-level companion; no additional verified-original count is asserted.
