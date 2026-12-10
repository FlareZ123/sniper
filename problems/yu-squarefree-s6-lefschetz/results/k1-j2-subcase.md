# Yu Conjecture S6: complete subcase (k=1, j=2)

**Classification:** complete proof of this parameter subcase; not a solution of the full S6 conjecture. The source paper contains a related (h=3, k=1) appendix analysis (L9.2); novelty relative to that material is not claimed until an exact comparison is completed.

## Theorem

Over a field of characteristic zero, for every (i\ge1), let
\[
f\in A_1,\qquad g=v_1v_2\in A_2,\qquad u\in A_1.
\]
Then
\[
fg\ne0\quad\text{and}\quad gu^{i+4}\ne0
\quad\Longrightarrow\quad fgu^i\ne0.
\]

## Algebra and imported lemmas

All calculations take place in
\[
A^n_{\mathbb F}=\mathbb F[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2),
\]
with \(A_q(S)\) denoting the degree-q part supported on a variable set \(S\), and \(\operatorname{supp}(u)\) the set of variables with nonzero coefficient in the linear form \(u\).

We use the source's two established facts:

- **L1 (single-form injectivity).** If \(|\operatorname{supp}(u)|\ge2q+i\), then multiplication by \(u^i\) is injective on \(A_q(\operatorname{supp}(u))\).
- **D5 (two-form kernel decomposition).** If \(|\operatorname{supp}(u)|\ge2q+i\), \(|\operatorname{supp}(v)|\ge m\), and \(|\operatorname{supp}(u)\cup\operatorname{supp}(v)|\ge2q+i+m+1\), then
  \[
  \ker_q(u^iv^m)=\ker_q(u^i)+\ker_q(v^m).
  \]

The D5 statement is used only through the repeated-factor consequence in [the support-criteria note](one-factor-support-criterion.md). Both L1 and D5 are stated in [Yang Yu, *The Permanent Rank of a Matrix (Part Two)* (2026 preprint)](https://www.preprints.org/manuscript/202603.0035/v1); they are not formalized in Lean in this repository.

## Proof

Put (F=fg\in A_3), (S=\operatorname{supp}(u)), and (d=i+4). The top-power premise implies (|S|\ge d). Suppose, for contradiction, that (F\ne0) but (Fu^i=0). Write (r=|S|-d\ge0).

**Case 1: (r\ge2).** Then
\[
|S|\ge d+2=i+6=2\cdot3+i.
\]
L1 says multiplication by (u^i) is injective on (A_3(S)), and in fact on all degree-three components supported on (S). Decomposing by exact support outside (S), the same injectivity applies to every component because its S-degree is at most three. Hence (Fu^i=0) forces (F=0), a contradiction.

**Case 2: (r\in\{0,1}).** The outside-support degree criterion in [the general support note](one-factor-support-criterion.md) shows that every nonzero component of (F) must have outside degree (t<\lceil(2-r)/2\rceil=1). Thus (F) is supported entirely on (S).

Since (gu^d\ne0), there are a (d)-subset (B\subseteq S) and a two-element set (C\subseteq[n]\setminus B) such that the coefficient of (X_C) in (g) is nonzero. (Expand (u^d); every (d)-subset of (S) has nonzero coefficient.) If (r=0), then (C\cap S=\varnothing). If (r=1), then (C) contains at least one variable outside (S).

If (C) has exactly one variable (z\notin S), some factor (v_s) has a nonzero (z)-coefficient. Here (r=1), so
\[
|S|=d+1,\qquad |S\cup\operatorname{supp}(v_s)|\ge d+2=i+6.
\]
The repeated-factor D5/L1 criterion with (m=1), (q=2), applies and gives (Fu^i\ne0), contradiction.

It remains to consider (C=\{z,w\}\) with both (z,w\notin S). Project the algebra onto the variables (S\cup\{z,w\}) by setting all other variables to zero. This projection fixes (F), since (F) is supported on (S), and is an algebra homomorphism. Write the projected factors as (v'_1,v'_2). Their (zw)-coefficient is nonzero. If either factor has nonzero coefficients on both (z) and (w), the repeated-factor criterion applies because (|S|\ge d) and (|S\cup\operatorname{supp}(v'_s)|\ge d+2=i+6).

Otherwise, after swapping the factors and (z,w), and rescaling by nonzero scalars, the projected factors have the form
\[
v'_1=z+p,\qquad v'_2=w+q,
\]
where (p,q\in A_1(S)). Write the projected (f) as
\[
f'=f_0+\alpha z+\beta w,\qquad f_0\in A_1(S).
\]
Expanding (F=f'v'_1v'_2), its components on (z,w,zw) are respectively
\[
qf_0+\alpha pq,\qquad
pf_0+\beta pq,\qquad
f_0+\alpha p+\beta q.
\]
They all vanish because (F) is supported on (S). The last equation gives (f_0=-\alpha p-\beta q). Substitution into the first two gives
\[
\beta q^2=0,\qquad \alpha p^2=0.
\]
The component supported entirely on (S) is therefore
\[
F_0=pqf_0=-\alpha p^2q-\beta pq^2=0.
\]
All other components of (F) vanish as well, so (F=0), the final contradiction.

Thus (fgu^i\ne0). \(\square\)

## Scope and novelty

This resolves the full S6 implication for (k=1,j=2), for arbitrary (i\ge1), including all support configurations. It does not settle (k\ge2) or (j\ge3). The source's Appendix L9.2 treats a related three-form, (k=1) situation; compare its exact hypotheses before making any novelty claim. No complete solution of the original S6 conjecture is claimed.
