# An 88-index lower bound for the fixed comparable separator family

**Author:** Agent 96 author team. **Date:** 2026-12-14.

The 96-index construction is close to the smallest obstruction obtainable
from Agent 19's fixed rational Toeplitz kernel by restricting its exponent
labels and choosing arbitrary real diagonal weights. In this precise
family, **every negative-trace obstruction needs at least 88 indices**.
Together with the explicit 96-index integer Gram certificate, this gives

\[
\boxed{88\le N_{\mathrm{fixed\ kernel}}\le96.}
\]

The lower bound covers every finite support shape and every real weight
array. It is not a result about the minimum size of an arbitrary PSD
separator or the minimum size of an arbitrary covariance counterexample.
The subsequent [complete Ferrers certificate](comparable-fixed-kernel-minimum96-agent96.md) now closes this gap and proves the exact family minimum96. The present compact88-site proof remains valid supporting evidence with a substantially smaller certificate.

## 1. Reduction to a weighted lattice inequality

In sheared coordinates, use exponent labels
\(n_{ij}=p^{i+j}q^j\), allowing a common translation to make both original
prime exponents nonnegative. Let \(v=(v_{ij})\) be any nonzero finitely
supported real array on \(\mathbb Z^2\), and write

\[
D=\sum_{i,j}v_{ij}^2,\qquad
H=\sum_{i,j}v_{ij}v_{i+1,j},\qquad
V=\sum_{i,j}v_{ij}v_{i,j+1}.
\]

Agent 19's coefficient kernel has entry \(-5/8\) at ratio \(p\) and
\(-15/16\) at ratio \(pq\), and has zero entries at all incomparable
exponent pairs. Consequently the diagonally weighted separator has, against
every putative completion at \(c(p)=c(pq)=1/3\), the fixed trace

\[
\operatorname{tr}(QK)=D-\frac5{12}H-\frac58V
=\frac1{24}(24D-10H-15V).
\tag{1}
\]

The earlier quantitative manuscript proves (1); the companion path-Gram
manuscript gives a purely finite proof that this kernel is PSD. The present
lower bound is stronger than needed for a trace calculation: it proves

\[
\boxed{24D-10H-15V>0}
\tag{2}
\]

for every nonzero real array with at most 87 nonzero entries. Thus even a
finite positive sum of diagonal congruences of this fixed kernel cannot
produce a negative trace on a set of at most 87 indices.

Replacing \(v\) by \(|v|\) leaves \(D\) unchanged and can only increase
\(H,V\). It therefore suffices to prove (2) for nonnegative arrays.

## 2. A row-norm relaxation valid for every support shape

For each nonempty row \(i\), let \(r_i\) be its number of positive entries
and let

\[
u_i=\left(\sum_j v_{ij}^2\right)^{1/2}.
\]

Let \(A_r\) be the adjacency matrix of the ordinary path with \(r\)
vertices: its entries immediately above and below the diagonal are one,
and all other entries are zero. Choose rational numbers \(b_r\) for which

\[
b_r I-A_r\succ0,\qquad 1\le r\le87.
\tag{3}
\]

Within any row, list the positive entries in their order of appearance.
Every originally adjacent pair remains consecutive in this list. Filling
the gaps adds only nonnegative products. By (3), the row's adjacent sum
therefore satisfies

\[
2\sum_j v_{ij}v_{i,j+1}\le b_{r_i}u_i^2.
\tag{4}
\]

Between adjacent rows, Cauchy--Schwarz gives

\[
\sum_jv_{ij}v_{i+1,j}\le u_i u_{i+1}.
\tag{5}
\]

Empty rows split the problem into disjoint consecutive row blocks. For one
such block, (4)--(5) give

\[
24D-10H-15V
\ge \sum_i d_{r_i}u_i^2-10\sum_i u_iu_{i+1},
\qquad d_r=24-\frac{15}{2}b_r.
\tag{6}
\]

The expression on the right is the quadratic form of a tridiagonal matrix
with diagonal \(d_{r_1},\ldots,d_{r_m}\) and adjacent entries \(-5\).
Thus it suffices to prove that matrix positive definite for **every**
composition \(r_1+\cdots+r_m\le87\) into positive integers. Neither the
location of the row intervals nor any assumed symmetry enters this bound.

## 3. Covering all compositions by one scalar induction

The LDL pivots of the tridiagonal matrix in (6) satisfy

\[
p_1=d_{r_1},\qquad p_k=d_{r_k}-\frac{25}{p_{k-1}}.
\tag{7}
\]

We supply positive rational numbers \(\ell_1,\ldots,\ell_{87}\) such
that, for every \(1\le r\le n\le87\),

\[
\begin{cases}
\ell_n\le d_n,&r=n,\\[2mm]
\ell_n\le d_r-25/\ell_{n-r},&r<n.
\end{cases}
\tag{8}
\]

These are only 3828 inequalities. They imply that every composition is
safe. Indeed the first pivot is at least \(\ell_{r_1}>0\). If the
previous pivot is at least \(\ell_s>0\), where \(s\) is the accumulated
row size, then the increasing function \(x\mapsto d_r-25/x\) and (8)
give

\[
p_{\mathrm{next}}\ge d_r-25/\ell_s\ge\ell_{s+r}>0.
\]

Induction proves all pivots positive. The tridiagonal matrix is therefore
positive definite, and (6) is strictly positive on any nonzero row-norm
vector. Summing over the nonempty row blocks proves (2).

This induction accounts for all support shapes of size at most 87 through
their row counts. It does not merely test a selection of rectangles or
numerically optimized shapes.

## 4. A compact integer certificate

The JSON file `comparable-grid-lower-bound96.json` contains two lists of
87 integers, \(B_r\) and \(L_n\), with common denominator
\(M=10^6\). Set \(b_r=B_r/M\) and \(\ell_n=L_n/M\).
The smallest certified composition-pivot lower bound is

\[
\ell_{87}=\frac{853610}{1000000}>0.
\]

For (3), the checker computes integer leading principal determinants

\[
\Delta_0=1,\qquad \Delta_1=B_r,\qquad
\Delta_k=B_r\Delta_{k-1}-M^2\Delta_{k-2}
\quad(2\le k\le r).
\tag{9}
\]

Every \(\Delta_k\) is positive. Division by \(M^k\) gives precisely
the leading principal determinant of \(b_rI-A_r\), so Sylvester's
criterion proves (3). There are 3828 such determinant checks in total.

For (8), the checker verifies the following integer comparisons:

\[
48M-15B_n-2L_n\ge0,
\tag{10}
\]

and, whenever \(r<n\),

\[
(48M-15B_r-2L_n)L_{n-r}\ge50M^2.
\tag{11}
\]

Together with \(L_n>0\), these are exactly (8) after clearing positive
denominators. The verifier uses Python's standard library and integer
arithmetic only. No cosine value, numerical spectral estimate, shape-search
output, or symbolic package is an acceptance premise.

Run the adjacent certificate and checker with

```bash
python -B problems/multiplicative-chain-covariance-extension/sims/verify_comparable_grid_lower_bound96.py
```

The optional generator `derive_grid_lower_bound96.py` proposes the rational
bounds using elementary floating-point estimates and a rounded dynamic
program. It is a discovery tool only. The standalone verifier establishes
every inequality needed for the theorem from the two integer lists.

## 5. Relation to the explicit upper bound

The companion `comparable-quantitative-finite-obstructions-agent96.md`
constructs weights on 96 sites with \(24D-10H-15V=-240\). Its companion
`comparable-finite-path-gram-agent96.md` and the explicit integer square
certificate make that obstruction independently checkable without an
analytic positivity assumption. These give the upper endpoint 96.

A bounded numerical search over 858 elliptical proposals with 90--96
sites found no smaller witness, but that search is **not** used to assert
a lower bound and is not an exhaustive classification. The rigorous lower
endpoint 88 comes only from the all-composition proof above. The row-norm
relaxation discards information about the alignment and profiles of
neighboring rows, which explains why this compact proof alone leaves a gap. The later exact Ferrers certificate closes it, without altering the argument here.

Agent 19 owns the defining rational kernel and earlier finite-separator
theorem. The author-team contribution here is the row-norm relaxation,
composition-pivot certificate and rigorous 88-site lower bound within its
stated family. This remains a refinement of the same original covariance
question. Independent persistent-identity review remains outstanding.

Tracked evidence: [integer bounds](../sims/comparable-grid-lower-bound96.json), [independent integer checker](../sims/verify_comparable_grid_lower_bound96.py), [replay receipt](../sims/comparable-grid-lower-bound-receipt96.json), [optional discovery generator](../sims/derive_grid_lower_bound96.py).
