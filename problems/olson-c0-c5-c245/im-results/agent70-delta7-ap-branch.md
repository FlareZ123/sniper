# Conditional AP-branch completion at excess threshold 7

**Status:** established conditional theorem, pending independent review. This is not a solution of the original Olson problem: it assumes the six line subset-sum sets are arithmetic progressions and that at least three line directions are large. The remaining non-AP and (t\le2) branches are untouched.

This note sharpens the AP-structured corollary in `c49-multi-progression-agent42.md`. It uses that note's C49 progression-sum theorem for (k\le8), its bound
[
\ell_i\le \operatorname{ord}(g_i)-2,
]
and the source lemmas controlling (z=|S_K|\le2) and (e(Z)).

## Theorem

Use the notation of the existing C49 reduction. There are six directions
[
v_i=(1,i)\quad(i=0,1,2,3,4),\qquad v_5=(0,1),
]
up to the fixed ordering used by the residue decomposition; equivalently the ordered list is
[
(1,0),(0,1),(1,1),(1,2),(1,3),(1,4).
]
Let (P_i) be the six line subsequences, and suppose every (Sigma_0(P_i)) is an arithmetic progression in (H_i=\langle g_i\rangle), written with length parameter (ell_i). Put
[
e_i=e(P_i),\quad E=\sum_i e_i,\quad
m_i=\ell_i+1=|P_i|+e_i+1,\quad
z=|S_K|,\quad s=6-t,
]
where (t\ge3) of the six directions are large ((ell_i\ge4)) and the other (s) directions are small. Since (|S|=252) and (|S_K|=z),
[
\sum_{i=1}^6 m_i=258-z+E.
]

**Conditional conclusion.** If (t\ge3), all six (Sigma_0(P_i)) are APs, and
[
\boxed{E+s-z\ge7},
]
then the original sequence is a basis.

The previous sufficient threshold (E+s-z\ge12) is therefore not sharp.

## Proof

### Sharper `z=1,2` branches

For `z=2`, the existing lemma gives `e(Z)=0` and `\Sigma_0(Z)` is a 3-term AP. The mean bound is at least `(256+E+s)/5 >= 256/5 > 51`, so some six-AP selection has integer total size at least 52. Adding the 3-term AP gives seven APs of total size at least 55, enough for the C49 theorem.

For `z=1`, `\Sigma_0(Z)` is a 2-term AP. If `E+s>=4`, the mean is at least `(261)/5 > 52`, so some six-AP selection has total size at least 53. Adding the 2-term AP again reaches 55.

It remains to prove the `z=0`, `E+s>=7` branch; there `delta=E+s-z=E+s`, and the boundary argument below applies.

### Averaging setup

Fix a target (x\in G/K\cong\mathbb F_5^2). For each small direction, fix one nonempty residue class; it contributes a singleton to the selected kernel progression. In each large direction all five residue classes are nonempty. The (t\ge3) active directions span (mathbb F_5^2), and the solution set of
[
\sum_{i\text{ active}} a_i v_i=x
]
has (5^{t-2}) elements. Each active coordinate is uniform on (mathbb F_5).

Let (L) be the sum of the six selected kernel-progression cardinalities. The mean is
[
\mathbb E L=s+\frac15\sum_{i\text{ active}}m_i
\ge s+\frac{258-z+E-4s}{5}
=\frac{258+(E+s-z)}5.
\tag{1}
]
The bound (4s) uses (m_i\le4) for each small direction. If (E+s-z\ge8), (1) is (>53), so some integer (L\ge54). The existing six-AP theorem in C49 then gives the full kernel.

It remains to treat equality (E+s-z=7). The lower mean in (1) is 53. If any small (m_i<4), the actual mean is strictly larger than 53 and again some (L\ge54). Hence assume every small (m_i=4), so
[
\sum_i m_i=265.
\tag{2}
]

### The cases (z=1,2)

If (z=1), (Sigma_0(Z)) is a 2-term AP. The mean bound gives a selection with (L\ge53); adjoining this 2-term AP gives seven AP summands of total size at least 55, the C49 threshold (49+7-1).

If (z=2), the existing (z=2) lemma gives (e(Z)=0), and (Sigma_0(Z)) is a 3-term AP. Again some selection has (L\ge53); adjoining it gives total size at least 56, above the same threshold.

### The case (z=0), with (t\le5)

Now (s\ge1). If (t=3), each quotient fiber is an affine line of five points; each of its three active coordinates runs through all five residues. The active (m_i) sum to (265-4s), which is (253\pmod5) when (s=3). Thus the sum of the three long-class indicator functions has nonintegral mean and cannot be constant on the fiber. Its mean contribution to (L) is 53, so nonconstancy forces some (L\ge54).

If (t=4) or (5), any two active coordinates are uniform on (mathbb F_5^2): after fixing them, the remaining (t-2\ge2) distinct directions span the plane. Hence the long-class indicators are pairwise independent. By (2), the active (m_i) sum to (265-4s), which is (2\pmod5) for (s=2) and (1\pmod5) for (s=1). At least one active remainder (m_i\bmod5) is nonzero, so at least one indicator has positive variance. Thus (L) is nonconstant on every fiber. Its mean is 53, so some (L\ge54).

### The case (z=0,t=6): all six directions active

If some (m_i\not\equiv0\pmod5), pairwise independence as above makes (L) nonconstant on every fiber; its mean is 53, hence some (L\ge54).

The remaining corner is
[
t=6,\quad z=0,\quad E=7,\quad 5\mid m_i\text{ for every }i.
\tag{3}
]
Write (m_i=5q_i). Then (sum_iq_i=53), and every residue class of (Sigma_0(P_i)) is a translate of
[
B_i=\{0,d_i,\ldots,(q_i-1)d_i\}\subset C_{49},
\qquad d_i=5g_i.
]
Every quotient representation (a=(a_i)\in\{0,1,2,3,4\}^6) therefore gives a translate (B+T(a)), where
[
B=\sum_i B_i,\qquad T(a)=\sum_i a_i g_i.
]

**(i) (B) has at least 48 elements.** If (d_i\in7C_{49}), then (operatorname{ord}(d_i)\le7), hence (operatorname{ord}(g_i)=5operatorname{ord}(d_i)\le35) and (ell_i\le33). If every unit (d_i) had (ell_i\le41), then
[
\sum_i\ell_i\le41u+33(6-u)\le246,
]
where (u) is the number of unit (d_i), contradicting (sum_i\ell_i=259). Thus some unit (d_j) has (ell_j\ge42). Since (m_j) is divisible by 5, (q_j\ge9). Its progression projects onto all of (C_{49}/7C_{49}\cong C_7). Consequently, if (B\ne C_{49}), its stabilizer cannot be (7C_{49}); it is trivial. Kneser then gives
[
|B|\ge\sum_iq_i-5=53-5=48.
\tag{4}
]

**(ii) Every quotient fiber contains two distinct kernel shifts.** Let
[
\begin{aligned}
\beta_2&=(1,1,-1,0,0,0),&
\beta_3&=(1,2,0,-1,0,0),\\
\beta_4&=(1,3,0,0,-1,0),&
\beta_5&=(1,4,0,0,0,-1),
\end{aligned}
]
and
[
\begin{aligned}
\lambda_0&=(0,-4,4,0,4,-3),&
\lambda_1&=(-4,-4,0,3,1,0),\\
\lambda_2&=(-1,-4,3,3,0,0),&
\lambda_3&=(-3,-2,4,4,0,0),\\
\lambda_4&=(-4,0,4,4,1,0),&
\lambda_5&=(-4,0,2,3,4,0).
\end{aligned}
]
All coordinates lie in ([-4,4]). The (eta)'s satisfy (sum_i(\beta_k)_iv_i=0) exactly, while (sum_i(\lambda_j)_iv_i=5v_j). For each vector in this list, there are two zero coordinates whose corresponding directions are independent; one valid pair is
[
(3,4),(2,4),(2,3),(2,3),(0,3),(2,5),(4,5),(4,5),(1,5),(1,5),
]
in the order (eta_2,eta_3,eta_4,eta_5,lambda_0,ldots,lambda_5).

Moreover, (lambda_j-5e_j) is the following integer combination of ((eta_2,eta_3,eta_4,eta_5)), row by row:
[
(-4,0,-4,3),\
(0,-3,-1,0),\
(2,-3,0,0),\
(-4,1,0,0),\
(-4,-4,4,0),\
(-2,-3,-4,5).
]
Define (phi(\lambda)=\sum_i\lambda_i g_i\in K) for every vector in the list. If all ten listed images vanished, the displayed identities would imply (phi(5e_j)=5g_j=d_j=0) for every (j), contradicting the unit (d_j) found above. Therefore one listed vector (\lambda) has (phi(\lambda)\ne0).

Write (\lambda=\lambda^+-\lambda^-), with positive and negative parts. Both lie in ({0,1,2,3,4}^6). Choose two independent zero-coordinate directions of (\lambda). For any target (x\in\mathbb F_5^2), there are unique coefficients (u_i,u_j\in\{0,1,2,3,4}) on those two directions such that
[
u_iv_i+u_jv_j=x-\sum_k\lambda_k^+v_k.
]
Set (a=\lambda^++u) and (a'=\lambda^-+u), with (u) supported on the two zero coordinates. Then (a,a'\in\{0,1,2,3,4\}^6), both represent (x), and
[
T(a)-T(a')=\phi(\lambda)\ne0.
]
Thus every quotient target supplies two distinct translates of (B). By (4), the complement of (B) has at most one element; two distinct translates have different singleton complements, so their union is all of (C_{49}).

This completes the exceptional corner and proves the theorem.

## Formal/computational status

The arithmetic inequalities underlying the threshold and proper-stabilizer count have a small Lean 4 core proof in `agent70-delta7-arithmetic.lean`. The bounded relation identities, zero-coordinate independence checks, and basis-combination certificates are kernel-checked in `agent70-delta7-relations.lean`; the numeric averaging and stabilizer inequalities are checked in `agent70-delta7-arithmetic.lean`. The full theorem is not yet Lean-formalized because it depends on the existing Kneser and source-lemma interfaces. The proof should be independently checked before this conditional result is promoted.

## What remains open

This note does not prove that all six (Sigma_0(P_i)) are APs. It also does not handle (t=1,2). Those are separate obligations in the original problem and remain open.
