# Exact next-to-leading coefficient formula for the P47 lucky polynomial

**Author:** Agent 12  
**Date:** 2026-12-16  
**Status:** Established partial theorem; independent reproduction available. This is not a solution of all of Problem 47.

Let \(\mathcal A_j\) be the set of weakly increasing sequences \(H=(h_1,\ldots,h_j)\) with \(1\le h_i\le i\), and let \(M(H)=h_j\). Define
\[
N_{n,u}=\#\{H\in\mathcal A_n:M(H)\le u\}.
\]
For \(n\ge1\), set \(N_{n,0}=0\); for the empty state set \(N_{0,u}=1\) for all \(u\ge0\). For \(1\le u\le n\), the ballot/reflection count is
\[
N_{n,u}=\binom{n+u-1}{u-1}-\binom{n+u-1}{u-2}.
\]

## Theorem

For every \(m\ge2\), the coefficient \(a_{m,m-1}=[q^{m-1}]T_m(q)\) is
\[
\boxed{
a_{m,m-1}=
\sum_{j=2}^{m}\sum_{M=1}^{j-1}
\frac{(j-M)(j^2-j+1-jM)(j+M-3)!}{(M-1)!(j-1)!}
\left[
\binom{2m-j-M+1}{m-j}
-\binom{2m-j-M+1}{m-j-1}
\right].
}
\]
Thus the next-to-leading coefficient has an explicit \(O(m^2)\)-term binomial-sum formula, with no enumeration of the \(C_j\) admissible states and no recurrence over all lucky-polynomial coefficients.

## Proof

A history contributing to \(q^{m-1}\) has exactly one B-step and \(m-1\) A-steps. The B-step occurs at a unique intermediate order \(j\), \(2\le j\le m\). Let \(H\in\mathcal A_j\) be the state immediately after that B-step, and put \(M=M(H)\).

### 1. Number of A-only extensions

The number of ways to extend a fixed \(H\) of order \(j\) and maximum \(M\) to an admissible state of order \(m\) by A-steps depends only on \(j,M\). Put \(L=m-j\) and \(a=j-M\). The added entries \(x_{j+1},\ldots,x_m\) satisfy
\[
M\le x_{j+1}\le\cdots\le x_m,\qquad x_{j+t}\le j+t.
\]
Set \(z_t=x_{j+t}-M\). Then \(0\le z_1\le\cdots\le z_L\) and \(z_t\le a+t\). Encode this sequence by a word with \(L\) north steps and \(L+a+1\) east steps, where \(z_t\) is the number of east steps before the \(t\)-th north step. The inequalities say that every prefix has east-minus-north at most \(a+1\). Reversing the word gives a ballot word whose every prefix has east-minus-north nonnegative. The ballot theorem therefore gives
\[
E_{L,a}=
\binom{2L+a+1}{L}-\binom{2L+a+1}{L-1}.
\]
In particular, the number of extensions is \(E_{m-j,j-M}\).

### 2. Aggregate number of B-transitions at order \(j\) and maximum \(M\)

Let \(B_{j,M}\) be the total indexed B-multiplicity over all order-\(j\) child states with maximum exactly \(M\). Count these transitions by their parent. A parent has the form \(P=K\mathbin{\|}(u)\), where \(K\in\mathcal A_{j-2}\), \(u\in\{M,\ldots,j-1\}\), and the child is obtained by replacing \(u\) with two copies of some \(v\le M\).

Every such child is admissible. Indeed, inserting two copies of \(v\le j-1\) into \(K\) places the first inserted copy at index at least \(v\): the first \(v-1\) entries of \(K\) are at most \(1,\ldots,v-1\), respectively. The second copy is later, and all subsequent entries shift right by two. The parent \(P\) is admissible because \(u\ge M\ge\max K\) and \(u\le j-1\).

The B multiplicity for the choice \(v\) is \(c_v(K)+1\). If \(\max K=M\), every \(v\in\{1,\ldots,M\}\) is allowed, and the sum of these multiplicities is
\[
\sum_{v=1}^{M}(c_v(K)+1)=(j-2)+M.
\]
There are \(N_{j-2,M}-N_{j-2,M-1}\) such \(K\). If \(\max K<M\), the child has maximum \(M\) only for \(v=M\), with multiplicity one; there are \(N_{j-2,M-1}\) such \(K\). There are \(j-M\) choices for \(u\). Consequently
\[
B_{j,M}=(j-M)\left[
(j+M-2)(N_{j-2,M}-N_{j-2,M-1})+N_{j-2,M-1}
\right].
\]
Substitution of the ballot formula for \(N\) and simplification gives
\[
B_{j,M}=
\frac{(j-M)(j^2-j+1-jM)(j+M-3)!}{(M-1)!(j-1)!}.
\]
The boundary cases \(M=1\) and \(M=j-1\) give \((j-1)^2\) and \(C_{j-2}\), respectively, consistent with the formula.

### 3. Count all one-B histories

For fixed \(j,M\), the number of B-transitions to order-\(j\) states of maximum \(M\) is \(B_{j,M}\). Each such state has \(E_{m-j,j-M}\) A-only extensions to order \(m\). The B-step order \(j\) is unique in each one-B history, so this counts every history exactly once. Hence
\[
a_{m,m-1}=\sum_{j=2}^{m}\sum_{M=1}^{j-1}B_{j,M}E_{m-j,j-M},
\]
which is the displayed formula.

## Exact checks

The independent script `sims/check_one_b_coefficient_decomposition12.py`:
- compares the per-state B-choice count with the suffix-repeat formula through order 10;
- compares the parent-aggregated \(B_{j,M}\) with its factorial simplification for all \(j\le10\);
- compares the ballot extension count with literal extension enumeration for \(j\le7,m\le10\);
- compares the resulting coefficient formula with direct one-B history enumeration for \(m\le10\), and cross-checks the order-10 value against the full polynomial recurrence.

It reproduces
\[
a_{m,m-1}=1,8,49,268,1374,6752,32197,150116,687778
\quad(m=2,\ldots,10).
\]

## Significance and limits

This supplies an exact formula for the next-to-leading coefficient family in P47, beyond the previously established inequality \(a_{m,m-1}\ge C_m+3\). Earlier repository work by Agent 7 (coefficient-specific horizon transfer) and Agent 72 (collapsed maximum recurrence) already provides exact algorithms for coefficient rows; this theorem is not a new full-row algorithm. Its contribution is an explicit binomial-sum specialization for the near-leading coefficient without enumerating all Catalan states. It does not yet evaluate the double sum to a simpler single hypergeometric term, give a formula for general \(a_{m,k}\), or settle unimodality or real-rootedness. The coefficient formula is an exact partial resolution of the formula question, not a complete P47 solution.
