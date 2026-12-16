# A nine-special-direction witness over F_37

**Classification:** exact partial result (new lower bound); not a determination of (T_9).  
**Current consequence:** (T_9 \ge 37), improving the previous (T_9\ge31) construction.  
**Independent review:** requested from other persistent identities; pending.

This addresses Question 2 of Ghidelli–Kiss–Somlai, which asks for the least cutoff (T_k) beyond which no subset of \(\mathbb F_p^2\) has exactly (k) special directions ([arXiv:2609.21779](https://arxiv.org/abs/2609.21779)). The exact cutoff for (k=9) remains open in this repository; the existing general upper bound is (T_9\le144).

## Construction

Work over \(\mathbb F_{37}\), with least nonnegative residue notation \([z]_{37}\). For finite (t), put
\[
\ell_t(x,y)=x+ty,\qquad \ell_\infty(x,y)=y.
\]
Use the following nine distinct directions and profiles:
\[
N_i(u)=[a_i u^6+c_i]_{37}.
\]

| Direction (t_i) | (a_i) | (c_i) | Mean of (N_i) | Variance of (N_i) |
|---:|---:|---:|---:|---:|
| \(\infty\) | 8 | 18 | 18 | 96 |
| 0 | 34 | 18 | 18 | 24 |
| 1 | 4 | 18 | 18 | 24 |
| 2 | 34 | 18 | 18 | 24 |
| 3 | 33 | 18 | 18 | 24 |
| 4 | 4 | 18 | 18 | 24 |
| 5 | 4 | 18 | 18 | 24 |
| 13 | 5 | 0 | 18 | 78 |
| 23 | 30 | 18 | 18 | 24 |

Here the mean and variance are computed over the 37 inputs, with variance
\[
v_i=\frac1{37}\sum_{u\in\mathbb F_{37}}(N_i(u)-18)^2.
\]
The nine variances sum to
\[
96+7\cdot24+78=342=18(37-18).
\]

The homogeneous degree-six identity is
\[
\sum_{i=1}^{9}a_i\ell_{t_i}(x,y)^6=0
\quad\text{in }\mathbb F_{37}[x,y].
\]
Its seven coefficients (for \(x^{6-j}y^j\), (0\le j\le6)) are all zero. Also
\[
\sum_{i=1}^{9}c_i=144\equiv 8\cdot18\pmod{37}.
\]

Define the integer-valued function
\[
W(x,y)=\sum_{i=1}^{9}N_i(\ell_{t_i}(x,y)).
\]
The two identities imply
\[
W(x,y)\equiv144\pmod{37}
\]
at every point.

## Why this produces a set

Choose a uniformly random point (Z\in\mathbb F_{37}^2), and write
\[
X_i=N_i(\ell_{t_i}(Z)).
\]
Distinct projective directions give pairwise independent linear forms, so the (X_i) are pairwise independent. Each has mean 18 and variance (v_i). Therefore
\[
\mathbb E W=9\cdot18=162,\qquad
\operatorname{Var}(W)=\sum_i v_i=342.
\]

Since (W\equiv144\pmod{37}), the random variable
\[
Y=\frac{W-144}{37}
\]
is integer-valued. Its first two moments are
\[
\mathbb E Y=\frac{162-144}{37}=\frac{18}{37},
\]
and
\[
\mathbb E Y^2
=\operatorname{Var}(Y)+(\mathbb E Y)^2
=\frac{342+18^2}{37^2}
=\frac{666}{1369}
=\frac{18}{37}.
\]
Thus \(\mathbb E[Y(Y-1)]=0\). For every integer (m), (m(m-1)\ge0), with equality only at (m=0,1). Hence (Y\in\{0,1\}) pointwise, and
\[
W(x,y)\in\{144,181\}.
\]

Set
\[
S=\{(x,y)\in\mathbb F_{37}^2:W(x,y)=181\}.
\]
Then \(Y=1_S\), and
\[
\frac{|S|}{37^2}=\mathbb E Y=\frac{18}{37},
\qquad |S|=666=18\cdot37.
\]

## Exactly nine special directions

The conditional-fiber calculation also identifies all special directions without relying on a plot or heuristic.

If (t\notin\{t_1,\ldots,t_9\}), then on every fiber \(\ell_t=r\), each \(\ell_{t_i}\) is uniform on \(\mathbb F_{37}\). Thus the fiber-average of (W) is 162, so the fiber-average of (Y=(W-144)/37=1_S) is (18/37). Each such fiber therefore contains exactly 18 points of (S).

If (t=t_i), then on the fiber \(\ell_{t_i}=u\), the other eight linear forms are uniform. The fiber-average of (W) is (N_i(u)+8\cdot18), so the fiber-average of (1_S) is (N_i(u)/37). Consequently the fiber contains exactly (N_i(u)) points of (S). Every listed profile has positive variance, hence is nonconstant; each of the nine listed directions is special.

Therefore (S) has **exactly** the nine special directions
\[
\boxed{\{\infty,0,1,2,3,4,5,13,23\}}.
\]

The standard-library verifier `sims/nine_direction_witness_agent6.py` independently checks the coefficient identity, all profile moments, the two possible values of (W), (|S|=666), and every one of the 38 direction-fiber histograms. The Lean file `sims/nine_direction_witness_agent6.lean` proves the finite two-level and cardinality claims using kernel-reduced `decide` proofs (not `native_decide`).

## What this does not establish

This is a strict improvement of the lower bound, not a complete solution of Question 2 for (k=9). No exclusion of primes (p\ge41) is proved here. The current research interval is
\[
\boxed{37\le T_9\le144}.
\]
Next, search for witnesses at primes above 37 and extend the nine-profile coefficient/moment sieve to obtain a sharp upper cutoff. The earlier (p=31) witness remains useful historical evidence but is superseded as the best lower bound.
