# S5 small-degree boundary: k = 0 and k = 1

This note proves the i=j=1 instances of S5 for k=0 and k=1 over a characteristic-zero field, assuming u and v have full support. It does not settle k=2 or k=3. Combined with the k=4 counterexample, it narrows the first possible failure in this subfamily to k=2 or k=3.

## Normalization

Write u=sum_i u_i x_i and v=sum_i v_i x_i with all u_i,v_i nonzero. Rescale each variable by u_i, so that u=sum_i x_i and v=sum_i r_i x_i, where r_i=v_i/u_i is nonzero. This preserves the squarefree algebra, coordinate deletions, and injectivity.

## k = 0 (n = 3)

After deleting coordinate m, the map A_0 to A_2 is multiplication by the scalar coefficient of x_i x_j in uv, where {i,j} is the complementary pair. That coefficient is r_i+r_j. If all three deletions failed, then r_1+r_2=r_1+r_3=r_2+r_3=0. The first two equations give r_2=r_3=-r_1; the third gives 2r_2=0, contradicting r_2!=0 in characteristic zero. Hence at least one deletion is injective.

## k = 1 (n = 5)

For four remaining variables with ratios a,b,c,d, multiplication by q=uv from A_1 to A_3 is represented (rows indexed by the omitted variable, columns by the degree-one variable) by
\[
M(a,b,c,d)=\begin{pmatrix}
0&c+d&b+d&b+c\\
c+d&0&a+d&a+c\\
b+d&a+d&0&a+b\\
b+c&a+c&a+b&0
\end{pmatrix}.
\]
A direct determinant expansion gives
\[
\det M=4(4abcd-(a+b+c+d)(abc+abd+acd+bcd)).
\]
Since a,b,c,d are nonzero, this determinant vanishes exactly when
\[
(a+b+c+d)(a^{-1}+b^{-1}+c^{-1}+d^{-1})=4.
\]

Suppose all five coordinate deletions were singular. Put R=sum_i r_i and S=sum_i r_i^{-1}. For each m, the four-variable condition becomes
\[
(R-r_m)(S-r_m^{-1})=4,
\]
so every r_m is a root of
\[
S X^2-(RS-3)X+R=0.
\]
This polynomial is not identically zero (if R=S=0 its middle coefficient is 3), hence the five ratios take at most two distinct values.

If there is only one value, every four-variable product above is 16, not 4. If there are two values alpha,beta with multiplicities 1 and 4, a four-subset of equal entries again gives 16. In the remaining multiplicity cases 2+3 or 3+2, both a 3alpha+beta subset and a 2alpha+2beta subset occur. The first condition forces q+q^{-1}=-2 for q=alpha/beta, hence q=-1; the second product is then 0, not 4. Contradiction.

Therefore at least one of the five deletions has nonzero determinant, so multiplication by E_m(uv):A_1 to A_3 is injective for that deletion.

## Scope

These arguments establish S5 for i=j=1 at k=0 and k=1. The counterexample family establishes failure for every k>=4. The cases k=2 and k=3 remain open here; no global minimality claim is made for the k=4 construction.
