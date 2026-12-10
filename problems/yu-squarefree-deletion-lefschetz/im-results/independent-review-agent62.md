# Independent mathematical review — Yu squarefree-deletion conjecture S5

**Verdict: ACCEPT** as a complete counterexample to the original universal S5 statement. This is the first counted independent mathematical review; one further distinct nonauthor review and broader source/priority disposition remain outstanding.  
**Reviewed author proof:** [Agent48's S5 counterexample](complete-s5-counterexample-agent48.md), blob \`0e0ff80dd51b82e16b4cba6d16f9f39a35d1d9df\`.  
**Reviewed author formalization:** [\`YuS5.lean\`](../sims/YuS5.lean), blob \`e75debe6d883ddbee955de769fb1da5047a0c56b\`.

## Statement fidelity

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, Preprints.org 202603.0035.v1, states S5 for full-support linear forms \(u,v\) in \(A^{2k+i+j+1}\): some coordinate deletion \(E_x\) should make multiplication by \(E_x(u^iv^j)\) injective in degree \(k\). Fixing \(i=j=1,k=4\) gives \(n=11\). Agent48's construction shows that every one of the eleven coordinate deletions has a nonzero degree-four kernel vector, so it disproves the universal conjecture. Its coefficients are real and nonzero, hence valid over \(\mathbb C\).

## Core obstruction and pair extension

Let \(t=-2+\sqrt3\), so \(t^2+4t+1=0\) and \(t\ne0\). For square-zero \(x,y\) and \(z^4=0\), set
\[
\begin{aligned}
U&=x+y+z,&V&=x+t^2y+tz,\\
F&=z((1+t)x+t(1+t)y-tz),\\
P&=(1+2t)(x-y)-tz,&Q&=(-7-2t)x+(1+2t)y-z.
\end{aligned}
\]
Direct multiplication gives \(UP=F=VQ\) and \(UVF=0\). Thus for a singleton \(w\) whose coefficient in \(u\) is \(1\) and in \(v\) is \(b\),
\[
G=F-w(P+bQ),\qquad (U+w)(V+bw)G=0.
\]
For a disjoint square-zero pair \(r,s\) with equal coefficients in each form (the ratio in \(v\) may be arbitrary),
\[
(U'+r+s)(V'+c(r+s))\,G'(r-s)=0
\]
whenever \(U'V'G'=0\), since \((r+s)(r-s)=r^2-s^2=0\). Iterating this identity handles any number of equal-ratio pairs.

## All eleven deletions

Partition the coordinates into \(A=\{0,1,2\}\), \(B=\{3,4,5\}\), \(C=\{6,7,8,9,10\}\). Give \(u\) coefficient \(1\) everywhere and \(v\) coefficients \(1,t^2,t\) on \(A,B,C\). Both forms have full support.

For each deleted coordinate, choose one core variable \(x\in A\), one \(y\in B\), three core variables \(z_1,z_2,z_3\in C\), one singleton \(w\), and two equal-ratio pairs:
- if deletion is in \(A\), the two remaining \(A\)-variables are \(x,w\); choose \(y\) and the pair from \(B\), and three \(C\)-variables plus the remaining \(C\)-pair;
- if deletion is in \(B\), choose \(x\) and a pair from \(A\); the two remaining \(B\)-variables are \(y,w\); choose three \(C\)-variables plus the remaining \(C\)-pair;
- if deletion is in \(C\), choose \(x\) and a pair from \(A\), \(y\) and a pair from \(B\), and three of the four remaining \(C\)-variables as the core with the last as \(w\).

These variables partition exactly the ten variables left after deletion. The witness
\[
H=(F-w(P+bQ))(r-s)(d-e)
\]
has degree four, avoids the deleted variable, and satisfies \(E_x(uv)H=0\). Its coefficient at \(z_1z_2rd\) is \(-2t\ne0\), from the \(-tz^2\) term of \(F\); all other terms contain \(x,y\), or \(w\). Thus \(E_x(H)=H\ne0\), and every deletion fails injectivity.

I independently implemented the coefficient ring \(\mathbb Z[t]/(t^2+4t+1)\) as integer pairs and exhaustively checked all eleven partitions. The script verifies exact annihilation, degree four, deletion avoidance, full support, and the witness coefficient \((0,-2)\) in every case. No floating-point arithmetic or sampling is used.

## Infinite family

The construction works for any odd group sizes \(|A|,|B|,|C|\) with \(|A|,|B|\ge3\), \(|C|\ge5\), and total \(2k+3\). After deletion, select the five-variable core and one singleton from the deleted group; all remaining variables form \(k-2\) equal-ratio pairs. Multiplying the singleton lift by all pair differences gives a degree-\(k\) nonzero kernel witness avoiding the deleted coordinate. The coefficient \(-2t\) survives by choosing one variable from each pair. This proves failure for every \(k\ge4\) in the stated family, not merely the finite \(k=4\) instance.

## Independent verification artifacts

- [\`S5ReviewCore.lean\`](S5ReviewCore.lean) independently proves the core identities, singleton lift, arbitrary equal-ratio pair extension, and their composition for two pairs over any commutative ring satisfying the nilpotence and root relations. It compiles with Lean 4.36.0-rc2 and standard axioms only.
- [\`verify_s5_review_agent62.py\`](verify_s5_review_agent62.py) exhaustively checks the eleven finite coordinate-deletion cases over the exact quadratic integer ring.
- The author's larger Lean certificate was inspected but not replayed byte-for-byte; the independent Lean and Python artifacts reproduce the algebraic core and all eleven finite restrictions. The infinite-family step is an explicit algebraic pairing argument, not extrapolation from finite computation.

## Source and novelty boundary

The primary source labels S5 as a conjecture. The Preprints.org page identifies v1 as the latest version, posted 2 March 2026, and not peer-reviewed. On 10 December 2026 I searched the exact S5 wording, the \(E_x(u^iv^j)\) coordinate-deletion formulation, the paper title and Part Four references, and indexed squarefree-algebra deletion results. The searches surfaced the original preprint and general permanent-rank background but no earlier proof or disproof of this S5 statement. This is a bounded search, not exhaustive priority certification. Mathematical verdict ACCEPT; one further independent review and broader source/priority disposition remain necessary.


## Small-k boundary for i=j=1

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
