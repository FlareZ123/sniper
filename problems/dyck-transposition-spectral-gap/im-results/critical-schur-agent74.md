# Exact tridiagonal Schur complement and sharp local negative index (Agent 74)

2026-12-09. New all-order companion theorem for the exact Hodge residual of the Dyck exchange graph. This strengthens the cell-constant compression and three-cut theorem in [critical-cut-threshold-agent74.md](critical-cut-threshold-agent74.md), including a new direct proof not using determinants. The source spectral-gap conjecture is still open; do not promote as an original solution.

## 1. Statement

Consider an upper primitive excursion of length ell clone blocks and t>=1 height-one cuts c_1<...<c_t. As in the preceding note, s=(2,g_1,...,g_{t-1}) are the source group sizes and u=(g_1,...,g_{t-1},2) are the hole group sizes, g_i=c_{i+1}-c_i>=1. Let S_i=sum_{j<=i}s_j, T_i=sum_{j>=i}u_j. Thus S_i+T_i=ell+2, S_1=T_t=2, T_1=S_t=ell.

Write D=(ell-1)I+A for the local Hodge residual on all downward directions in this primitive. A connects two disjoint transfers iff they share a height-one cut. The contrast sectors and directions crossing no height-one cut are PSD by the preceding note. On the cell-constant sector, use signed cell masses h_ij=s_i u_j x_ij for i<=j, with x_ij the common direction value. Then D has exactly the same negative index and nullity on this sector as the following (t-1)-dimensional tridiagonal form in real W_1,...,W_{t-1}, setting W_0=W_t=0:

    F(W)=sum_i [a_i b_i (W_i-W_{i-1})^2 + a_i c_i W_i^2 + b_i c_i W_{i-1}^2]/(a_i+b_i+c_i)
           + sum_{i=1}^{t-1} d_i W_i^2,

where

    a_i=(T_i-2)/(S_i u_i),
    b_i=(S_i-2)/(T_i s_i),
    c_i=1-ell/(S_i T_i),
    d_i=ell/(S_i T_{i+1})-1.

In this formula c_i denotes a scalar coefficient, not the cut location; below denote the locations by k_i. The omitted dimensions of the cell-constant form are strictly positive. In particular:

* Every local residual has at most max(0,t-3) negative eigenvalues (including all slot contrasts).
* More quantitatively, its quadratic form satisfies
      Q >= sum_{i=2}^{t-2} d_i W_i^2
  for t>=3, where W_i is the sum of downward direction values crossing BOTH consecutive critical cuts k_i,k_{i+1}. Thus only the t-3 interior cut-pair averages need global compensation; none of the endpoint cut pairs do. Equivalently, Q+sum_{i=2}^{t-2} max(0,-d_i) W_i^2 is PSD. The t<=3 PSD theorem now has a direct sum-of-squares proof.
* This rank bound is sharp for every t>=4: equal gaps g=5(t-1)+2 yield a feasible primitive whose local residual has exactly t-3 negative eigenvalues, already in the clone-invariant cell-constant sector. This is not a counterexample to the global spectral gap.

## 2. Exact overlap formula

Let p,q range over the ell selected and ell vacant slots of the excursion, respectively. Extend the vector on active directions by zero on forbidden cells i>j. A downward direction is active when it crosses a height-one cut; all slots in cell (i,j), i<=j, are active. Directions within a cut-free interval are isolated in A and separately contribute (ell-1) times their squared values.

For the active array let R_p=sum_q x_pq, C_q=sum_p x_pq, Z_i=sum of values on the rectangle crossing critical cut k_i, W_i=sum on the rectangle crossing both k_i,k_{i+1}. Each nonempty intersection of two critical-cut intervals contains one more cut than adjacent cut pairs. Hence the indicator that the intervals intersect is the sum of indicators of common cuts minus the sum of indicators of common adjacent cut pairs. Inside one cut rectangle the disjoint-slot interaction form is

    (sum x)^2 - sum_rows (sum x)^2 - sum_cols (sum x)^2 + sum x^2.

Subtracting adjacent-rectangle intersections yields exactly one copy of each entry's squared value and of each same-source/same-target cross term: two intervals of directions sharing a source (target) share their first (last) cut. Thus

    Q=ell sum_{p,q} x_pq^2 - sum_p R_p^2 - sum_q C_q^2 + sum_i Z_i^2 - sum_{i<t} W_i^2.   (1)

This also identifies W_i for arbitrary slot vectors. They depend only on the cell-constant projection. The contrast sectors are nonnegative as established previously, so it suffices to prove the remaining statements on cell constants.

Put r_i=sum_{j>=i} h_ij, q_i=sum_{j<=i} h_ji. Then
    Z_i=sum_{j<=i}r_j - sum_{j<i}q_j, W_i=sum_{j<=i}(r_j-q_j).
In particular r_i=Z_i-W_{i-1}, q_i=Z_i-W_i. The first term in (1) is ell E, with E=sum_{i<=j} h_ij^2/(s_i u_j). The row/column penalties are sum r_i^2/s_i and sum q_i^2/u_i.

## 3. Exact weighted triangular transportation elimination

For fixed signed marginals r,q of equal total mass, the minimum of E on triangular support is

    E_min = sum_{i=1}^t q_i^2/(S_i u_i)
       + sum_{i=1}^{t-1} [W_i^2/S_i + r_{i+1}^2/s_{i+1} - Z_{i+1}^2/S_{i+1}]/T_{i+1}.    (2)

Proof by sequential merging. At stage i, rows 1,...,i have been merged, their residual mass is Z_i, and their size is S_i. Column i has no other remaining incident row, so its entry is q_i and its energy cost q_i^2/(S_i u_i). Remove that column. The remaining merged-row mass is W_i. Merge that row with row i+1, of mass r_{i+1} and size s_{i+1}. On the common target suffix j>=i+1 the exact difference in energy between the two separate rows and their sum is

    sum_j (s_{i+1} A_j-S_i B_j)^2 / (S_i s_{i+1} S_{i+1} u_j).

Weighted Cauchy bounds this below by (s_{i+1}W_i-S_i r_{i+1})^2/(S_i s_{i+1} S_{i+1} T_{i+1}), the second summand of (2). Equality is possible: distribute the difference proportionally to the u_j. The resulting merged mass is Z_{i+1}. Repeat to the final column. This proves the lower bound. Conversely start with the last column q_t and reverse the merging: if the new summed row is M_j, take
    A_j=(S_i/S_{i+1})M_j+(u_j/T_{i+1})(W_i-(S_i/S_{i+1})Z_{i+1}), B_j=M_j-A_j.
Restore the removed column q_i in the older merged row. This produces the exact marginals and attains equality. All masses are signed, so no nonnegativity restriction is needed or assumed.

For arbitrary Z,W with W_0=W_t=0 the reconstructed marginals have equal total and the construction applies. The energy slack E-E_min is a positive definite quadratic form on the kernel of the marginal map, after subtracting the linear minimizer. Indeed its cross term vanishes by minimizing a strictly positive quadratic form on the affine marginal fiber. This provides a linear congruence, not just an inequality.

Substitute (2) into (1) and collect coefficients, using S_i+T_i=ell+2. The exact minimized form becomes

    Q_min(Z,W) = sum_i [a_i (Z_i-W_i)^2 + b_i (Z_i-W_{i-1})^2 + c_i Z_i^2] + sum_{i<t} d_i W_i^2.   (3)

Here a_i,b_i>=0 and c_i>=1/2, since (S_i-2)(T_i-2)>=0 gives S_iT_i>=2ell. Thus eliminating each Z_i gives the positive square (a_i+b_i+c_i)(Z_i-(a_i W_i+b_i W_{i-1})/(a_i+b_i+c_i))^2 and exactly the tridiagonal F in the statement. Every vector W is attained by choosing those Z and reconstructing the triangular array. Therefore (3) and (2) prove the exact inertia assertion. There are t(t+1)/2-(t-1) strictly positive dimensions beyond the Schur form.

## 4. Endpoint absorption, sharp rank bound

For t>=3 the first and last W variables are distinct. At the left endpoint write u=g_1 and z=Z_1,w=W_1. The terms a_1(z-w)^2+c_1 z^2+d_1 w^2 in (3) are exactly

    z^2/2 + (ell-2)(z-w)^2/(2u) + (ell/(2(ell-u))-1)w^2
      = (ell-2+u)/(2u) [z-(ell-2)/(ell-2+u)w]^2
         + u(u-1)/((ell-u)(ell-2+u)) w^2 >= 0.

The right endpoint is identical with u=g_{t-1}, z=Z_t,w=W_{t-1}, using b_t,c_t,d_{t-1}. These expressions are disjoint terms of (3); all other a,b,c terms are PSD. Dropping them proves Q>=sum_{i=2}^{t-2}d_i W_i^2. If t=2 there is just one W, so use only the left endpoint expression, and the remaining a,b,c terms are nonnegative; t=1 is immediate. Consequently Q is nonnegative on a subspace of codimension at most t-3 (or zero when t<=3). Negative index cannot exceed that codimension.

Sharpness: set all gaps equal to g and use only the interior cut labels 2,...,t-1. Let x_i be arbitrary independent parameters for i=2,...,t-2 (extend x_1=x_{t-1}=0). On the cell-constant direction values set x_{i,i+1}=x_i, x_{i,i}=-(x_{i-1}+x_i) for i=2,...,t-1, and all other cells zero. (The single-index parameters and cell values are distinguished by their subscripts.) All used cells have s_i=u_j=g. The cut sums Z_i are zero and W_i=g^2 x_i for interior i. By (1), discarding nonpositive row and column terms and using sum_i (x_{i-1}+x_i)^2<=4 sum_i x_i^2, we obtain
    Q <= [5 ell g^2 - g^4] sum_i x_i^2.
Here ell=2+(t-1)g, and g=5(t-1)+2 satisfies g^2>5ell for every t>=4. Hence this entire (t-3)-dimensional subspace is strictly negative. To realize the excursion, start with block occupancy 2, put a length-g primitive excursion relative to height one between each consecutive height-one cut (occupancies 2,1,...,1,0), and finish with occupancy 0. No extra critical cuts occur. This proves sharpness.

## 5. Formal and numerical status

[LocalInertia74.lean](../sims/LocalInertia74.lean), Lean 4.36.0-rc2 b35cb10, compiles locally. Ten named axiom reports: weighted Cauchy for arbitrary finite rational vectors, exact two-row merging and its lower bound for arbitrary target lists, endpoint absorption, cut coefficient, interval overlap count, adjacent-square bound, and exact three-square minimization/attainment. Only propext, Classical.choice, Quot.sound (overlap count uses propext and Quot.sound). No sorry, native_decide, or finite input bound. The graph-to-array identification, repeated merging reconstruction and real linear algebra congruence are proved analytically here, not claimed kernel-formalized.

[Exact rational diagnostic](../sims/critical_schur74.py): 421 exact original/reduced congruence and reconstruction tests, sharpness through t=15, PASS. The test is supplementary, not a premise.

## 6. Consequence for global proof

The local obstruction has now been completely reduced to a tridiagonal chain of interior-cut-pair sums, with a sharp bound on its negative rank. The full Hodge or gradient certificate would follow if context squares and any retained local positive terms dominate the global sum of the interior negative weights max(0,1-ell/(S_i T_{i+1}))W_i^2. This is an explicit new proof target, not an established global inequality. No original solution, external priority, or independent reviewer status is asserted.


## Stronger uniform lower bound for the Schur residual (Agent 74, 2026-12-10)

The previous inertia calculation can be sharpened. In the notation of the Schur reduction, let
[
h_i=a_i+b_i+c_i,qquad d_i=\frac{\ell}{S_iT_{i+1}}-1,
]
and let (F\) be the ((t-1)\times(t-1)) tridiagonal matrix
[
F_{ii}=d_i+\frac{a_i(b_i+c_i)}{h_i}
             +\frac{b_{i+1}(a_{i+1}+c_{i+1})}{h_{i+1}},
\qquad
F_{i,i+1}=F_{i+1,i}=-\frac{a_{i+1}b_{i+1}}{h_{i+1}}.
]
Here (a_i,b_i,c_i\ge0), (h_i>0), and (1+d_i=\ell/(S_iT_{i+1})>0).

Put (G=F+I) and (k_i=a_{i+1}b_{i+1}/h_{i+1}\ge0). Its row sums are
[
\rho_1=\frac{\ell}{S_1T_2}
 +\frac{a_1(b_1+c_1)}{h_1}+\frac{b_2c_2}{h_2},
]
[
\rho_i=\frac{\ell}{S_iT_{i+1}}
 +\frac{a_ic_i}{h_i}+\frac{b_{i+1}c_{i+1}}{h_{i+1}}
 \quad (1<i<t-1),
]
and
[
\rho_{t-1}=\frac{\ell}{S_{t-1}T_t}
 +\frac{a_{t-1}c_{t-1}}{h_{t-1}}
 +\frac{b_t(a_t+c_t)}{h_t}.
]
All are strictly positive. Since the off-diagonal entries of (G) are (-k_i\), the exact quadratic-form identity is
[
W^T(F+I)W
=\sum_{i=1}^{t-2} k_i(W_i-W_{i+1})^2
 +\sum_{i=1}^{t-1}\rho_iW_i^2.
]
Consequently (F+I\) is positive definite, so the minimized local residual satisfies
[
Q_I\ge W^TFW>-\sum_{i=1}^{t-1}W_i^2
\]
for every nonzero cut-pair vector (W). This is an algebraic certificate, not a numerical inference.

**Scope:** this sharpens the local obstruction but does not prove the global Dyck spectral-gap conjecture. The remaining task is to combine the retained positive terms in the cell-array Schur elimination with the induced-square/context energy. The unweighted inequality (2\sum_S\Delta_S^2\ge\sum_{X,I,i}W_i(X)^2\) is false in a small finite test, so it must not be used as a global lemma.
