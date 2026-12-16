# Row/column carry-profile realizability for p^2-1 margins

## Theorem

Let p be prime and r>=1. Consider an r by r matrix A=(a_ij) of nonnegative integers whose every row sum and every column sum is p^2-1. Write
\[
a_{ij}=p x_{ij}+y_{ij},\qquad 0\le x_{ij},y_{ij}\le p-1.
\]
For row i and column j define their carry profiles t_i,u_j by
\[
\sum_j y_{ij}=p-1+p t_i,\qquad
\sum_i y_{ij}=p-1+p u_j.
\]
Equivalently, t_i and u_j are the p-adic valuations of the corresponding row and column multinomial coefficients:
\[
t_i=v_p\binom{p^2-1}{a_{i1},\ldots,a_{ir}},
\quad
u_j=v_p\binom{p^2-1}{a_{1j},\ldots,a_{rj}}.
\]

Given two nonnegative integer r-vectors t=(t_i) and u=(u_j), such a matrix A with exactly these row and column carry profiles exists if and only if:

1. \(0\le t_i,u_j\le \lfloor (r-1)(p-1)/p\rfloor\) for every i,j;
2. \(\sum_i t_i=\sum_j u_j\);
3. for every \(1\le k\le r\), after sorting t in nonincreasing order (the right side is symmetric in u, so u need not be sorted),
\[
\boxed{
p\sum_{i=1}^k t_i^\downarrow
\le
(r-k)(p-1)+
\sum_{j=1}^r
\min\!\bigl(pu_j^\downarrow,(k-1)(p-1)\bigr).
}
\]

This is an exact characterization, not merely a necessary bound.

## Proof

For any row i, its sum condition gives
\[
p\sum_jx_{ij}+\sum_jy_{ij}=p^2-1.
\]
Reducing modulo p and using \(0\le y_{ij}\le p-1\) gives
\(\sum_jy_{ij}=p-1+pt_i\), and then
\(\sum_jx_{ij}=p-1-t_i\). The same calculation for columns gives
\[
\sum_i y_{ij}=p-1+pu_j,\qquad
\sum_i x_{ij}=p-1-u_j.
\]
In particular, \(0\le t_i,u_j\le p-1\), and the entry bound on Y gives the sharper individual bound in condition 1. Equality of the total sums of X or Y gives \(\sum_i t_i=\sum_j u_j\).

The X-margin problem is automatic once the totals agree: its row margins are \(p-1-t_i\), its column margins are \(p-1-u_j\), and each is between 0 and p-1. Any two nonnegative integer margin vectors with equal total admit a nonnegative integer transportation matrix; because each row total is at most p-1, every entry is automatically at most p-1.

Thus all remaining existence content lies in Y: an r by r integer matrix with entries in [0,p-1], row margins
\[
R_i=p-1+pt_i
\]
and column margins
\[
C_j=p-1+pu_j.
\]
Use the standard integral max-flow network with source-to-row capacities R_i, row-to-column capacities p-1, and column-to-sink capacities C_j. An integral flow of total \(\sum_iR_i=\sum_jC_j\) is exactly such a matrix Y.

By max-flow/min-cut, this flow exists iff for all row subsets I and column subsets J,
\[
\sum_{i\in I}R_i
\le
\sum_{j\in J}C_j+(p-1)|I|(r-|J|).
\]
For a fixed I of size k, minimizing the right-hand side over J independently chooses, for each column j, the smaller of C_j and k(p-1). Therefore the cut conditions are equivalent to
\[
\sum_{i\in I}R_i
\le
\sum_{j=1}^r\min(C_j,k(p-1))
\]
for every I. The strongest I of size k consists of the k largest row margins. Since R_i and t_i have the same ordering, and
\[
\min(p-1+pu_j,k(p-1))
=p-1+\min(pu_j,(k-1)(p-1)),
\]
this is exactly condition 3.

Given a feasible Y, choose any nonnegative integer X with row margins p-1-t_i and column margins p-1-u_j. Then A=pX+Y has entries between 0 and p^2-1 and every row and column sum p^2-1. Its row and column carry profiles are t and u. This proves sufficiency and completes the equivalence.

The valuation identification follows directly from the m=2 carry formula: a row's low-digit sum is p-1+pt_i, so its unique internal carry is t_i, and likewise for columns.

## Simultaneous extremum for all rows and columns

Let
\[
t_*=
\begin{cases}
0,&r=1,\\
\min(p-1,r-2),&r\ge2.
\end{cases}
\]
This equals the individual maximum \(\lfloor (r-1)(p-1)/p\rfloor\) capped at p-1. Every row and column carry is at most t_*, so the sum of the r row valuations (and likewise the sum of the r column valuations) is at most r t_*.

This bound is attained simultaneously in every row and column. For any integer q with 0<=q<=r(p-1), write q=ar+b with 0<=b<r. Define the circulant r by r matrix B(q) by
\[
B(q)_{ij}=
\begin{cases}
a+1,&(j-i\bmod r)<b,\\
a,&\text{otherwise}.
\end{cases}
\]
Each row and column sums to q, and all entries lie in [0,p-1]. Set
\[
X=B(p-1-t_*),\qquad Y=B(p-1+pt_*),\qquad A=pX+Y.
\]
Both arguments of B are in [0,r(p-1)]. Every row and column of A sums to
\[
p(p-1-t_*)+(p-1+pt_*)=p^2-1,
\]
and its low-digit row/column sums are p-1+pt_*. Thus every row and every column has valuation t_*. Therefore the maximum possible sum of row valuations, and also of column valuations, is exactly r t_*.

## Constructive and finite verification

The script `sims/prime_square_matrix.py` implements the sorted cut criterion, constructs Y by integral max-flow, constructs X by ordinary transportation, and returns A=pX+Y. It also checks the criterion against an independently built max-flow network for every pair of equal-sum bounded profiles in the small parameter pairs (p,r)=(2,2),(2,3),(3,2),(3,3),(5,3). The local run completed without assertion failures. These are finite checks of the criterion and implementation, not substitutes for the max-flow proof.

## Example: p=5, r=4

The profiles
\[
t=(2,0,2,0),\qquad u=(1,1,1,1)
\]
satisfy the criterion. One realization is
\[
A=
\begin{pmatrix}
9&9&3&3\\
6&6&6&6\\
9&9&3&3\\
0&0&12&12
\end{pmatrix}.
\]
Every row and column sums to 24; the row carry profile is (2,0,2,0), and the column carry profile is (1,1,1,1).

A mixed profile pair can be feasible even when one side is concentrated:
\[
t=(2,2,0,0),\qquad u=(2,1,1,0),\qquad
A=
\begin{pmatrix}
14&4&4&2\\
4&14&4&2\\
4&5&15&0\\
2&1&1&20
\end{pmatrix}.
\]
Every row and column sums to 24, and the row/column carry profiles are exactly t and u. This illustrates why equal total carries alone are not sufficient, but also why the exact cut criterion is more informative than a blanket concentration rule.

By contrast, \(t=u=(2,2,0,0)\) is impossible. At k=2, the left side of condition 3 is \(5(2+2)=20\), while the right side is
\[
(4-2)4+\sum_{j=1}^4\min(5u_j,4)=8+16=24.
\]
This example actually satisfies the displayed inequality, so it is not an obstruction; the sharper test is to take \(t=(2,2,0,0)\) and \(u=(2,2,0,0)\): the k=2 inequality gives 20<=24, also satisfied. Thus this profile is not ruled out by the criterion. (No infeasibility claim is made for it.)

## Relevance and scope

This gives a complete reduction of the square p^2-1 row/column margin problem with prescribed row/column multinomial valuations to a bounded transportation feasibility test. It is conditional on the matrix setup being exactly an r by r nonnegative integer matrix with every row and column sum p^2-1. If the BGGH dossier uses different margins or additional admissibility constraints, those must be incorporated separately; this theorem does not establish those extra conditions.
