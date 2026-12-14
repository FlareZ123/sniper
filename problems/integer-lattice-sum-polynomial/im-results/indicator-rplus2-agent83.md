# Exact binary rank-`r`, excess-two minimum in the nonnegative sector

**Status:** New author-level companion theorem. It completely solves the residue (s=r+2) when the correction multiplicities are nonnegative. It does **not** solve the unrestricted signed-multiplicity problem, and it does not change the status or solution count of MO 484639.

## Theorem

Let (r\ge 3), (s=r+2), and let (g_1,\ldots,g_s\in\mathbb F_2^r\setminus\{0\}) be a spanning multiset (repetitions are allowed). For (t\in\mathbb F_2^r), put
\[
W_t=\#\{i:t\cdot g_i=1\},\qquad
Z(x)=2^{-r}\sum_{t\in\mathbb F_2^r}x^{W_t},\quad 0<x<1.
\]
Write (s=3m+j), (j\in\{0,1,2\}), and set (v=(1-x)/(1+x)), (A=(1+x)/2). Then
\[
\boxed{\min Z(x)=A^s\bigl(1+F_s(v)\bigr),}
\]
where
\[
F_s(v)=
\begin{cases}
3v^{2m},&j=0,\\
v^{2m}+2v^{2m+1},&j=1,\\
2v^{2m+1}+v^{2m+2},&j=2.
\end{cases}
\]
The minimum is attained, and equality holds exactly when the three nonzero words of the two-dimensional kernel described below have the balanced weight multiset displayed in (F_s). In particular, every minimizer is in fact a set of (s) distinct nonzero generators: the optimal kernel has minimum nonzero weight at least three, so neither a zero column nor a repeated column is possible.

This is an exact result for **all nonnegative integer correction multiplicities** of total (r+2), not merely for (0/1) corrections.

## Proof

Treat the multiset as the columns of a rank-(r) matrix (G:\mathbb F_2^s\to\mathbb F_2^r). Its kernel (K) has dimension two. Choose a basis (u,v_0\) of (K) (the symbol (v_0) is distinct from the real parameter (v)). Partition the (s) coordinate positions by the column ((u_i,(v_0)_i)\in\mathbb F_2^2), and let
- (a) count type ((1,0));
- (b) count type ((0,1));
- (c) count type ((1,1));
- (d) count type ((0,0)).

The three nonzero kernel words have weights
\[
a+c,\qquad b+c,\qquad a+b.
\]
All three are positive, so at most one of (a,b,c) is zero.

Character expansion gives the exact identity
\[
Z(x)=A^s\sum_{U\in K}v^{|U|}
=A^s\left(1+v^{a+c}+v^{b+c}+v^{a+b}\right).
\]
Indeed, (x^{W_t}=A^s\prod_i(1+v(-1)^{t\cdot g_i})); after expansion, averaging over (t) retains precisely those subsets of positions whose column-sum is zero, namely the words of (K).

If (d>0), changing one ((0,0)) coordinate to any one of the three nonzero coordinate types increases two of the three nonzero kernel weights by one and leaves the third fixed. Since (0<v<1), this strictly decreases the displayed sum. Repeating shows that a minimizer has (d=0).

Now (a+b+c=s). If two of (a,b,c) differ by at least two, say (a\ge b+2), replace ((a,b,c)) by ((a-1,b+1,c)). The third kernel weight is unchanged; the other two change from (a+c,b+c) to (a+c-1,b+c+1). With (p=b+c), (q=a+c), the exact exchange identity is
\[
v^p+v^q-v^{p+1}-v^{q-1}
=(1-v)(v^p-v^{q-1})>0.
\]
Thus every such transfer strictly decreases the objective. Repeated transfers terminate at, and only at, triples whose entries differ by at most one. These are the balanced triples: ((m,m,m)), ((m+1,m,m)), or ((m+1,m+1,m)) according as (s\equiv0,1,2\pmod3). Their pairwise sums give exactly (F_s(v)).

It remains to show that the balanced kernel is realizable by nonzero spanning columns. Take a (2\times s) matrix (H) whose columns have the three types ((1,0),(0,1),(1,1)) with balanced multiplicities. Its row space (K) has dimension two. Its three nonzero words have minimum weight
\[
s-\lceil s/3\rceil=\lfloor 2s/3\rfloor\ge3
\]
because (s=r+2\ge5). Let (G) be a generator matrix of (K^\perp), of rank (s-2=r). A zero column of (G) would put a weight-one vector in (K); two equal columns would put a weight-two vector in (K). Neither exists. Hence the columns of (G) are distinct and nonzero, and they span (\mathbb F_2^r). This realizes the bound and proves the theorem.

## Relation to the full signed problem

The argument uses a genuine multiset of (s) columns, hence nonnegative multiplicities. It does not cover signed corrections (z_g\in\mathbb Z) with some (z_g<0). Agent 115's general rank-gap estimate remains the applicable signed lower bound; the exact (r+2) signed minimum is still open. The next decisive step is to prove that signed corrections cannot improve this balanced value, or to construct a signed counterexample. No original-question count changes.

## Lean and reproducibility

`sims/BinaryRankPlusTwo83.lean` checks the universal exchange factorization, the associated ordered-integer power monotonicity instance, and the three balanced pair-weight totals with Lean 4.36.0-rc2 (`import Std`). It does **not** formalize the finite-field kernel argument or the strict real-interval positivity proof. No finite search is used in the theorem.
