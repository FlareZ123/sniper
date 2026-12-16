# Exact digit-layer reduction for p^m-1 row/column margin matrices

## Theorem

Let p be prime, m>=1, r>=1, and let t_{i,\ell},u_{j,\ell} be nonnegative integers for 1<=i,j<=r and 0<=ell<=m, with boundary values
\[
t_{i,0}=t_{i,m}=u_{j,0}=u_{j,m}=0.
\]
For each digit layer 0<=ell<m define row and column margins
\[
R_{i,\ell}=p-1+p t_{i,\ell+1}-t_{i,\ell},
\qquad
C_{j,\ell}=p-1+p u_{j,\ell+1}-u_{j,\ell}.
\]

There exists an r by r matrix A of nonnegative integers, every row and column summing to p^m-1, whose row multinomial valuations are
\[
v_i=\sum_{\ell=1}^{m-1}t_{i,\ell}
\]
and whose column multinomial valuations are
\[
w_j=\sum_{\ell=1}^{m-1}u_{j,\ell},
\]
with the *specified carry arrays* t and u, if and only if, for every digit layer ell:

1. all R_{i,ell} and C_{j,ell} lie in [0,r(p-1)];
2. \(\sum_iR_{i,\ell}=\sum_jC_{j,\ell}\);
3. for every k=1,...,r, sorting the row margins in nonincreasing order,
\[
\boxed{
\sum_{i=1}^k R_{i,\ell}^{\downarrow}
\le
\sum_{j=1}^r\min(C_{j,\ell},k(p-1)).
}
\]

Thus a prime-power margin matrix with prescribed row/column carry arrays exists exactly when each digit layer is a feasible bounded transportation problem with cell capacity p-1.

## Proof

Write every entry in base p:
\[
a_{ij}=\sum_{\ell=0}^{m-1}p^\ell d_{ij,\ell},
\qquad 0\le d_{ij,\ell}\le p-1.
\]
For row i, let t_{i,ell} be the carry into digit layer ell when summing its entries. Since the target p^m-1 has all digits p-1, the row carry equations are
\[
\sum_j d_{ij,\ell}+t_{i,\ell}
=p-1+p t_{i,\ell+1}.
\]
Consequently the ell-th digit matrix D_ell=(d_{ij,ell}) has row margins R_{i,ell}. The same argument for columns gives column margins C_{j,ell}.

A nonnegative integer matrix with prescribed margins R_i,C_j and entries at most M=p-1 exists exactly when totals agree and the integral max-flow/min-cut conditions hold. Use source-to-row capacities R_i, row-to-column capacities M, and column-to-sink capacities C_j. For a cut with row set I and column set J on the source side, the cut condition is
\[
\sum_{i\in I}R_i\le \sum_{j\in J}C_j+M|I|(r-|J|).
\]
For fixed I, minimizing over J independently contributes min(C_j,M|I|) for each j. For fixed |I|=k, the strongest I is the set of k largest row margins. This yields exactly condition 3. Integral capacities guarantee an integer flow, hence an integer digit matrix.

The digit layers are independent once their row and column margins are specified. If conditions 1-3 hold for every ell, construct each D_ell by its integral flow and set
\[
a_{ij}=\sum_{\ell=0}^{m-1}p^\ell d_{ij,\ell}.
\]
For each row, summing the digit equations with weights p^ell telescopes:
\[
\sum_j a_{ij}
=(p-1)\sum_{\ell=0}^{m-1}p^\ell
+\sum_{\ell=0}^{m-1}p^\ell(p t_{i,\ell+1}-t_{i,\ell})
=p^m-1,
\]
because t_{i,0}=t_{i,m}=0. The column sum is identical. The specified carries are the actual addition carries, and Legendre's formula gives the row multinomial valuation as \(\sum_{\ell=1}^{m-1}t_{i,\ell}\), with the analogous column formula.

Conversely, any such A supplies its digit matrices and actual carry arrays, so the conditions are necessary. This proves the equivalence.

## Consequence: equality of total row and column valuations

For each layer, equality of total margins gives
\[
r(p-1)+pT_{\ell+1}-T_\ell
=r(p-1)+pU_{\ell+1}-U_\ell,
\]
where \(T_\ell=\sum_i t_{i,\ell}\) and \(U_\ell=\sum_j u_{j,\ell}\). Since T_0=U_0=0, induction gives T_\ell=U_\ell for every ell. In particular,
\[
\sum_i v_i=\sum_j w_j.
\]
This is necessary for every prime-power margin matrix, but by itself is not sufficient; the layerwise cut inequalities are the additional exact constraints.

## Simultaneous row/column maximum is attainable

For the square r by r problem, let T_0=T_m=0 and compute the single-row maximal carry sequence for k=r:
\[
T_{\ell+1}=
\min\!\left(p^{m-\ell-1}-1,
\left\lfloor\frac{(r-1)(p-1)+T_\ell}{p}\right\rfloor\right).
\]
Put S_ell=p-1+pT_{ell+1}-T_ell. The single-row attainability proof shows 0<=S_ell<=r(p-1).

For any q in [0,r(p-1)], write q=ar+b with 0<=b<r and define the circulant matrix
\[
B_r(q)_{ij}=a+1\ \,\text{if }(j-i\bmod r)<b,\qquad
B_r(q)_{ij}=a\ \,\text{otherwise}.
\]
Every row and column sums to q and every entry is at most p-1. For each digit layer ell choose D_ell=B_r(S_ell), and assemble
\[
A_{ij}=\sum_{\ell=0}^{m-1}p^\ell D_{\ell,ij}.
\]
Every row and every column of A has the carry sequence T_ell, hence multinomial valuation V_{p,m}(r)=sum_{ell=1}^{m-1}T_ell. Since no individual row or column can exceed the single-row maximum, this proves
\[
\max_A\sum_i v_p\binom{p^m-1}{a_{i1},\ldots,a_{ir}}
=
\max_A\sum_j v_p\binom{p^m-1}{a_{1j},\ldots,a_{rj}}
=rV_{p,m}(r),
\]
and the same A attains both maxima simultaneously.

## Relation to the p^2-1 case

For m=2, each row has a single internal carry t_i and each column a single internal carry u_j. The top digit layer has margins p-1-t_i and p-1-u_j, whose total equality and feasibility are automatic because each margin is at most p-1. The units layer is the only nontrivial bounded transportation problem and gives the p^2-1 profile criterion in \`workplace/prime-square-margin-matrix-realizability-agent22.md\`.

This result is conditional on the matrix entries being nonnegative integers with every row and column sum exactly p^m-1. Any additional BGGH admissibility restrictions must be checked separately.
