# S6 with (j=2): two-external-variable reduction

**Status:** rigorous reduction for the remaining (k\ge2) case; not a solution of S6.

Let (S=\operatorname{supp}(u)), (d=2k+i+2), and (r=|S|-d\ge0). Suppose
\[
g=v_1v_2,\qquad F=fg\ne0,\qquad Fu^i=0,\qquad gu^d\ne0.
\]

## Reduction

1. If (r\ge2), L1 is injective on every S-component of (F), since (|S|\ge d+2=2(k+2)+i). Hence no counterexample exists.
2. If (r\in\{0,1\}), the outside-support criterion forces (F) to be supported entirely on (S).
3. A nonzero coefficient in (gu^d) supplies a two-element set (C) disjoint from a (d)-subset of (S), with nonzero coefficient in (g). If (C) has one outside variable and one inside variable, some factor has that outside variable, so the repeated-factor D5/L1 criterion applies. Thus a counterexample must have (C=\{z,w\}\) with (z,w\notin S).
4. If either factor has nonzero coefficients on both (z,w), the repeated-factor criterion again applies. Otherwise, after projection onto (S\cup\{z,w\}), swapping and rescaling factors, we have
\[
v'_1=z+p,\qquad v'_2=w+q,
\]
with (p,q\in A_1(S)).

Write the projected (f) as
\[
f'=f_0+z a+w b+zw h,
\]
where (f_0\in A_k(S)), (a,b\in A_{k-1}(S)), and (h\in A_{k-2}(S)). Since (F) is supported on (S), the (z,w,zw) components of (f'(z+p)(w+q)) vanish:
\[
qf_0+pq a=0,\qquad
pf_0+pq b=0,\qquad
f_0+qb+pa+pq h=0.
\]
Let (F_0=pqf_0) be the S-component. Multiplying the first equation by (p) and the second by (q) gives
\[
F_0=-p^2qa=-pq^2b.
\]
Multiplying the third equation by (pq) and substituting these identities gives
\[
F_0-pq^2b-p^2qa+p^2q^2h=0
\quad\Longrightarrow\quad
F_0=p^2q^2h.
\]
Since (F) is supported on (S), this proves
\[
\boxed{fg=p^2q^2h,\qquad h\in A_{k-2}(S).}
\]

## Consequences

- For (k=1), (A_{-1}(S)=0), so (h=0), contradicting (fg\ne0). This gives the complete (k=1,j=2) subcase proved separately in [the theorem note](k1-j2-subcase.md).
- For (k\ge2), every remaining counterexample with (j=2) must reduce to a nonzero (p^2q^2h\in A_{k+2}(S)) satisfying (p^2q^2h\,u^i=0). This is the precise residual obstruction; no claim is made that such an (h) exists.

The projection is legitimate because (F) is already supported on (S), so setting all other outside variables to zero fixes (F) and commutes with multiplication.
