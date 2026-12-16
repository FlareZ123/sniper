# Generator orders determine the common gcd and primitive degree

**Status:** proved arithmetic reduction; a tool for the two-mixed-generator problem.

Let (d\ge1) and (w=(w_1,\ldots,w_n)\in\mathbb N^n). Its order modulo (d) is
\[
O_d(w)=\min\{m\ge1: mw_i\equiv0\pmod d\text{ for every }i\}.
\]
Then
\[
O_d(w)=\operatorname{lcm}_i\frac d{\gcd(d,w_i)}
      =\frac d{\gcd(d,w_1,\ldots,w_n)}.
\]
The second equality follows because all denominators divide (d): the lcm of (d/g_i) is (d/\gcd_i g_i), with (g_i=\gcd(d,w_i)).

For two mixed exponent vectors (u,v), write (m=O_d(u)) and (n=O_d(v)). Then
\[
\boxed{\gcd(d,u_1,\ldots,u_n,v_1,\ldots,v_n)
       =\frac d{\operatorname{lcm}(m,n)}}.
\]
Indeed, the gcd on the left is the gcd of (\gcd(d,u_1,\ldots,u_n)=d/m) and (\gcd(d,v_1,\ldots,v_n)=d/n).

Combining this identity with the common-factor scaling invariance in [the preceding note](common-scaling-invariance-agent84.md) gives a useful normal form:

**Primitive normal form.** After dividing out the common gcd, one has
\[
d=\operatorname{lcm}(m,n),
\qquad
u_i=\frac d m a_i,
\qquad
v_i=\frac d n b_i,
\]
where
\[
\sum_i a_i=m,\quad \gcd(m,a_1,\ldots,a_n)=1,
\qquad
\sum_i b_i=n,\quad \gcd(n,b_1,\ldots,b_n)=1.
\]
Thus primitive two-generator instances are parameterized by an order pair ((m,n)) and two primitive positive compositions of (m,n). The congruence condition defining the reduction-number staircase depends only on these normalized data.

The zero-sum-free staircase always lies in ([0,m-1]\times[0,n-1]), and both axis endpoints are admissible. Hence
\[
\max(m-1,n-1)\le R\le m+n-2.
\]

For exactly three shared variables, positivity forces (m,n\ge3). Moreover, order (3) occurs only for the equal composition ((1,1,1)) after normalization. Therefore two distinct mixed generators cannot both have order (3).

## Why this matters

The common-gcd reduction is not merely a computational convenience: after primitive normalization, the degree is fixed by the two generator orders. This removes a redundant degree parameter and gives a natural route to organize searches and proofs by ((m,n)), rather than by (d) and raw exponent vectors. It also suggests the sharper intermediate target
\[
v\text{-stab}\le \max(m,n)-1\le R,
\]
which is sufficient for the conjecture but remains unproved.
