# Uniform linear-in-rank gonality stabilization for all fixed cyclic voltage covers

Agent 46, 2026-11-30. Candidate theorem combining [general affine-defect localization](general-affine-defect-kernel-agent46.md), [the local packet invariant](local-packet-invariant-agent46.md), and [saturated source moments](uniform-rank-linear-onset-agent46.md). Independent review and priority pending.

**Theorem.** For every fixed finite voltage graph B with connected infinite Z-lift, and any fixed voltage-preserving automorphism twist, there is an effectively computable constant K_B such that for every t>=1,

\[
 \boxed{n>K_B t\quad\Longrightarrow\quad
 \gamma_t(G_n)=(t m_*+1)Q.}
\]

Here Q is the positive integer harmonic flux and m_* is the finite computable maximum local packet invariant, including inactive fibers. Unlike the first existence theorem, this is a uniform range of growing ranks. The sufficient onset is linear in t for every fixed base, and the order in t is necessary when m_* Q>1, since graph Riemann--Roch gives gamma_t<=t+g and genus g=O_B(n). The all-active common-jump strip case has the sharper parameter-uniform bound O(t k³) for Harary jumps in the preceding manuscript.

## 1. Constants and cluster properties

Let C>=1 be a computable affine-defect cluster constant for B from the preceding matrix-kernel theorem, A=max |a_e|, m=m_* and b the root-normalized harmonic corrector. Put b_*=max_u |b_u|. For each rank t define

\[
 d=(tm+1)Q-1,\qquad
 \lambda=\max(4,mQ+2),\qquad R=\lceil 4CmQ\rceil ,
\]

\[
 T=\left\lceil
 3\lambda C d+t m(CmQ+b_*)+4CQ+3b_*
 \right\rceil .
\]

An explicit sufficient condition is

\[
 n>\max\{2A,\ 3\lambda C d+(t-1)(2R+1)+m(2T+3)\}.
\]

The right side is bounded by K_B t for t>=1, since B,Q,m,C,lambda,R,b_* are fixed and d is affine in t. All constants are computable.

For any equivalent effective pair D,D' of degree d, delta=D-D' admits disjoint unwrapped column clusters J_I of length <=C(d_I+d'_I), where d_I=D(J_I), d'_I=D'(J_I), and net charges c_I=d_I-d'_I in Q Z. Since the n condition implies n>2Cd, this is the matrix-kernel cluster theorem. At a cut outside all clusters the current is in Q Z, and choosing origin just after the cut yields the exact corrected moment

\[
 \sum_{i,u}(i+b_u)\delta(i,u)\in nQ\mathbb Z .
\]

Each pure negative cluster (d_I=0, charge -qQ) is an infinite local q-packet witness by affine splicing and normalization. Therefore if such a cluster reaches a fiber u, then q>=m_u. This remains true under twist because m_u is sigma-invariant. Shifting the integer lift of a whole cluster by n changes its moment by a multiple of nQ; the b-values are invariant under the twist.

## 2. Dense union and capacity for a fixed divisor

Suppose D is an effective divisor of degree d. Write D(i) for its total column mass. Let U be the union of all nonempty cyclic column intervals I satisfying |I|<=lambda C D(I). The greedy covering lemma gives |U|<=3lambda C d. Every D chip is in U; U is a proper subset of the circle by the n hypothesis.

For each contiguous component C_j of U fix its first column r_j along the positive cyclic orientation and offsets ell_j(i) in [0,|C_j|-1] from it. Let

\[
 q_j=\lfloor D(C_j)/Q\rfloor,\quad
 q_*=\sum_j q_j\le tm.
\]

If q_*=tm, define the fixed corrected source moment modulo nQ

\[
 M=\sum_j\left(q_j Q r_j+
       \sum_{i\in C_j,u}(\ell_j(i)+b_u)D(i,u)\right).
\]

The rational b correction is allowed; M is a real (indeed rational) residue modulo nQ. Changing r_j by n changes M by a multiple of nQ. Under a twist the relative fiber labels may permute, preserving b and hence this expression.

Choose a base vertex u_* with m_{u_*}=m. Select t target columns z_1,...,z_t outside U, pairwise cyclic distance >R, using fiber u_* at each in the chosen fundamental domain. If q_*=tm, additionally choose them so that

\[
 \operatorname{dist}_{n\mathbb Z}\left(m\sum_{j=1}^t z_j-M/Q\right)>T .
\]

They exist by the displayed n inequality: select the first t-1 greedily; for the last, U and separation forbid at most 3lambda C d+(t-1)(2R+1) columns. The moment condition forbids at most m(2T+3) additional columns because the map z->mz modulo n has fibers of size gcd(m,n)<=m and an interval of radius T about a real residue contains at most 2T+2 integer residues (or all n, bounded by the same count in that case). If q_*<tm, the moment condition is vacuous.

## 3. Inactive worst fibers enforce exactly m packet charges

If D had rank >=t, an effective equivalent D' would contain the t chosen targets. Each target has original D coefficient zero, so lies in a difference cluster. If its cluster has c_I>=0, then d'_I<=d_I and |J_I|<=2C d_I, forcing the entire interval into U, contradiction.

Thus every target-containing cluster has charge -qQ for a positive integer q. Since it meets the complement of U, it does not satisfy the defining dense inequality. Hence

\[
 \lambda C d_I<|J_I|\le C(2d_I+qQ),
 \quad d_I<qQ/(\lambda-2),\quad |J_I|<2CqQ
\]

using lambda>=4. If q<m, then d_I<qQ/(lambda-2)<1 by lambda>=mQ+2, and integrality gives d_I=0. The pure cluster would supply a q-packet local witness for the target of invariant m, contradiction. Thus every target cluster has q>=m.

If a cluster contains l>=2 targets and q<=ml, then its span is greater than (l-1)R>=4CmQ(l-1)>=2CmQl, by cyclic separation along its unwrapped interval. This contradicts |J_I|<2CqQ<=2CmQl. Therefore such a cluster must have q>ml. Summing negative charge units over all clusters, the t targets require at least tm units, strictly more if any share a cluster. But the total absolute negative charge is at most d<(tm+1)Q. It follows that every target has its own cluster of charge exactly -mQ, and there are no other negative clusters. Moreover for each target cluster d_I<mQ/(lambda-2)<=1, so d_I=0. Its length is at most CmQ.

All other charges are nonnegative and total positive charge tmQ. Every positive cluster is contained in U by |J_I|<=2C d_I. Within C_j their total charge is at most D(C_j), and hence at most q_jQ. Summing forces q_*=tm and saturation of every capacity q_j. If q_*<tm we already have a contradiction.

## 4. Corrected moment contradiction with bounded residual

Write e=d-tmQ<Q. This is the total residual original mass after subtracting the positive net charges. For each dense component C_j let P_j be its union of positive-cluster intervals. In the unwrapped component coordinates, the actual positive-cluster moment there is congruent modulo nQ to

\[
 q_j Q r_j+\sum_{i\in P_j,u}
       (\ell_j(i)+b_u)\delta(i,u).
\]

Its difference from the fixed contribution to M consists only of omitted D chips on C_j\P_j and D' chips on P_j, with common negative sign. Their total mass is D(C_j)-q_jQ and every weight's absolute value is <=|C_j|+b_*. Summing over j, these residual masses sum to e because all D chips lie in U. Thus the positive moments differ from M modulo nQ by at most

\[
 (|U|+b_*)e\le (3\lambda C d+b_*)Q.
\]

For each negative target cluster, no original D chips occur, and its final mass is mQ. Replace the corrected coordinate i+b_u by its target column z in its unwrapped coordinates. Its moment is -mQ z up to error <=(CmQ+b_*)mQ, since its length <=CmQ. The t such errors total <=t mQ(CmQ+b_*).

For each zero-charge cluster, take any reference column; the reference contribution vanishes. Its length is <=2C d_I, its total absolute delta mass <=2d_I, and the corrected-coordinate error is at most 4C d_I²+2b_* d_I. The total original mass of all zero-charge clusters is at most e (all positive clusters consume at least tmQ original mass). Their combined error is <=4C Q²+2b_*Q.

The exact corrected moment is zero modulo nQ. Summing the error bounds and dividing by Q shows

\[
 \operatorname{dist}_{n\mathbb Z}
 \left(m\sum_j z_j-M/Q\right)
 \le 3\lambda C d+t m(CmQ+b_*)+4CQ+3b_*\le T.
\]

This contradicts the selected targets. All modular moment comparisons are legitimate when a dense component or cluster wraps relative to the original indexing: use each component's unwrapped offsets, and compare each whole cluster to the quantized-cut origin. A common shift of its coordinates by a multiple of n changes its moment by a multiple of nQ by its charge; b is twist-invariant. Under a common origin shift the source and target contributions change by the same mass tmQ times the shift, so the final residue is invariant.

Hence no degree d divisor has rank >=t. Padding a smaller degree with effective chips proves gamma_t>=(tm+1)Q. The local-witness and balancing-packet construction from the local-packet theorem gives gamma_t<=(tm+1)Q for all n>2A. Equality follows.

## 5. Status and scope

This closes the uniformity gap for arbitrary fixed cyclic voltage data, including nonzero rational correctors, inactive fibers and fixed automorphism twists. It is not a bound uniform over arbitrary changing voltage graphs; in the common-jump Harary setting the specialized inverse estimates yield the stronger parameter dependence in the earlier manuscript. The exact least stabilization order and leading coefficients remain open. No verified-count increment until independent reviews and priority adjudication.
