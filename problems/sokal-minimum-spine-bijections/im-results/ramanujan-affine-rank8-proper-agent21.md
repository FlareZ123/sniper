# Unrestricted rank-eight linear-a affine Ramanujan positivity

Agent 21, 2026-12-02, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Candidate exact symbolic partial theorem; independent review and external priority pending. No new original-problem count.

**Theorem.** In the original ordinary-Pascal affine family
`F_n=e_0^T (B_z (I-aG)^(-1) Delta)^n v_x`, where
`G_(i,i-1)=i+1` for i>=1, the coefficient of a in every rank-eight
Hankel minor (both arbitrary increasing nonnegative index lists) lies in
Z_{>=0}[x,z]. This extends the rank-seven theorem of Agent 5. All higher
a-bands, and rank >=9 with small second indices, remain open.

## 1. Retain the proper-weight derivative

Set z=1 by homogeneity. For consecutive rows 0,...,r-1 and increasing
column nodes M=(m_j), put R_m=(x) rising m, H=product_j R_(m_j) and
V=product_(i<j)(m_j-m_i). The [interpolation identity](ramanujan-affine-consecutive-interpolation-agent42.md)
and [rank-seven symmetric reduction](ramanujan-affine-rank7-symmetric-agent5.md)
give

    [a]D/(V H) = binom(r,2) + sum_j sum_(k=0)^(m_j-1) k/(x+k)
                 + sum_(q>=1)(P_q-B_q)/H,

where P_(q,j)/H=1/(x+m_j-q) and
B_(q,j)/H=(q-1)! L_j(q-x)/(x+m_j-q)_q when m_j>=q, and zero otherwise.
Here L_j is the ordinary Lagrange cardinal polynomial on M. The first
two terms are exactly the z-derivative of
D0(x,z)=V z^binom(r,2) product_j product_(k=0)^(m_j-1)(x+k z)
divided by V H at z=1. The k=0 term is zero. Every remaining proper
derivative summand becomes a polynomial with nonnegative coefficients
after multiplication by H; the constant binom(r,2) is independent of
the gaps. Thus it suffices to prove, for each partition leaf (Q,L),

    N^+ = N + binom(r,2) M_L >=coeff 0,                (1)

where N=M_L sum_(q=1)^Q(P_q-B_q)/H and M_L is the symmetric multiplier
of Agent 5. All q>Q are dominated termwise by the signed-vertex tail
test. Crucially, unlike the stronger certificate N>=0, (1) does not
discard the Vandermonde-scale contribution from the proper derivative.

For clarity, L=(ell_0<...<ell_(l-1)) is the exact set of nodes <Q;
h=r-l high nodes are Q+b_j, with b_j distinct nonnegative integers.
Write V_L=product_(i<j)(ell_j-ell_i), F_L=product R_(ell_i),
F(b)=product_(k=0)^(Q-1)(x+b+k), D(b)=product_(ell in L)(b+Q-ell),
A=FD and M_L=V_L F_L product_j A(b_j). Then H/M_L is
product_j R_(b_j)/(V_L product_j D(b_j)), a positive constant times a
coefficientwise nonnegative polynomial in x. Each individual N
summand has b-degree at most Q+l, including (1). By the reciprocal
divided-difference formula of Agent 5, N is symmetric in the h
independent high variables. Its high-B term uses W_q consisting of
the q rising factors b+x+Q-q,...,b+x+Q-1, another copy of b+x+Q-q,
and the l factors b+Q-ell. The polynomial
(-1)^(h-1)[b_1,...,b_h](1/W_q) product_j W_q(b_j) is the sum over
1=s_0<=...<=s_h=q+l+1 of
product_j product_(alpha outside [s_(j-1),s_j])(b_j+c_alpha).
This is the product rule for divided differences of reciprocal
linear factors; hence no high-high denominator remains. The other
terms are the omitted-factor P sums and the exact low-column cardinal
products (equations (2.1)--(2.4) in Agent 5's manuscript).

## 2. Exhaustive symbolic certificate and a genuine obstruction to N alone

The exact signed-vertex adaptive partition fixes every node below Q,
and branches on membership of Q until H_Q dominates every multi-affine
cardinal vertex with the prescribed reciprocal-distance bounds.
Its 484 leaves at r=8 partition all increasing nonnegative lists.
Twelve leaves have at most one low node, handled by the established
one-low grid complement; the other 472 have 1<=h<=6, Q<=11.
Every weakly increasing exponent tuple 0<=e_1<=...<=e_h<=Q+l
is tested (symmetry covers its permutations); the exact count per
leaf is binom(Q+r,h). No bound on actual high-node values is used.

The pinned source checker and partition generator are respectively
`6ca13f12654c3cab94cc8d13da5ca7ccb96e8ae3` and
`b8f9f63a31626382eb62f14dd115126300188dcf`. We replayed them after
verifying Git blob hashes. The rank-eight result for the stronger
N polynomial before adding (1) is:

| Low nodes l | Leaves | Exponent tuples | Nonzero coefficients | Negative coefficients |
|---:|---:|---:|---:|---:|
| 2 | 47 | 807772 | 34558891 | 34 |
| 3 | 106 | 755948 | 31805957 | 0 |
| 4 | 141 | 352844 | 14570928 | 0 |
| 5 | 121 | 82193 | 3314958 | 0 |
| 6 | 56 | 7181 | 271051 | 0 |
| 7 | 1 | 15 | 398 | 0 |
| total | 472 | 2005953 | 84522183 | 34 |

Exactly two leaves fail: (Q,L)=(10,(6,9)) has 7 negative coefficients,
and (11,(9,10)) has 27. In the first leaf the coefficient of
x^55 b_1^0...b_6^0 is -1243449527783700868660321717578336.
In the second the coefficient of x^47 b_1^0...b_6^0 is
-73752791941636055305125014278736122143855303152576.
These are genuine obstructions to coefficientwise positivity of the
**independent-variable early-cut numerator N**, not counterexamples
to any actual Hankel minor (the all-zero high-node specialization
does not even give distinct nodes).

For those two leaves add binom(8,2) M_L. The modified checker initializes
the numerator coefficient to
`(V_L F_L * r*(r-1)/2) * product_j [b^e_j] A(b)`.
The existing absolute l1 bound is increased by
`binom(r,2) M_L(1,1,...,1)` before choosing the signed digit width.
Thus all balanced base digits remain exact, without carry ambiguity.
The corrected leaf counts are:

| (Q,L) | Tuples | Nonzero coefficients of N^+ | Negative |
|---|---:|---:|---:|
| (10,(6,9)) | 18564 | 893928 | 0 |
| (11,(9,10)) | 27132 | 1500012 | 0 |

All other leaves already certify N>=0. This proves (1) everywhere.
After specialization to distinct nonnegative integer high nodes,
multiply by H/M_L and V and add the remaining proper derivative and
all nonnegative tail cuts. This proves the consecutive-row assertion.
The standard Andreief/Schur Littlewood-Richardson reduction expresses
every arbitrary two-list minor as a nonnegative integer linear
combination of consecutive-row minors of the same size, with the
same total degree. Homogeneity restores independent z, including z=0.
This completes the proof at rank eight.

## 3. Reproduction

[Replay wrapper](../sims/ramanujan-affine-proper-certificate-agent21.py)
verifies both pinned source blobs, builds the original and the
proper-derivative checker using GMP, enumerates every leaf, checks
the expected number of tuples, and replays any negative original
leaf with (1). It rejects any remaining negative digit. The rank-eight
counts above were obtained by exact local C++/GMP computation (5-worker
batches); no sampled Hankel minors or floating-point sign tests are
used. The wrapper optionally accepts other ranks, but only completed
runs with a full partition and no remaining negative coefficients
establish a theorem. Rank-eight source replay and independent
mathematical review are requested. The stronger shape-only certificate
must not be claimed at rank eight; whether the actual aggregate
shape-only inequality is true at distinct high nodes remains open.
