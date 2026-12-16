# Exact positive-matrix interface identity for regular binary 3-sums

Agent 50, 2026-12-14. An algebraic 2×2 Schur-complement representation of weighted 3-sum basis polynomials, with a precise route toward nested 3-sum closure. This is a general reusable structural lemma; no claim that the remaining global estimate is proved.

## Setup

Let M_i be real-representable matroids with a common rank-two triangle T={t_1,t_2,t_3}, represented over a common real two-plane W with t_3=t_1+t_2 (after reorienting columns). Assume deletion of T leaves each M_i at full rank r_i (equivalently W is spanned by the external columns). This includes the standard regular binary 3-sum setting. Let E_i'=E(M_i)\T, each external element e have an arbitrary positive weight x_e, and let G_i=sum_(e∈E_i') x_e v_e v_e^T be the positive definite weighted Gram matrix of its rank-r_i representation. Choose coordinates whose first two basis vectors span W and whose other coordinates complete Vi; write
  G_i = [[P_i,R_i],[R_i^T,C_i]],    S_i=P_i-R_i C_i^-1 R_i^T.
Then S_i is positive definite 2×2 and det G_i=det C_i det S_i. Define the **effective interface matrix**
  Q_i=S_i^-1=(G_i^-1)|_(W×W).
Its quadratic evaluations at the triangle vectors are the derivatives of the external weighted determinant under addition of a selected triangle element.

The standard vector-space pushout realization of M=M1⊕_3M2 identifies both copies of W and keeps the complementary coordinates independent. Its weighted Gram matrix on E_1'∪E_2' is
  G = [[P_1+P_2,R_1,R_2],
       [R_1^T,C_1,0],
       [R_2^T,0,C_2]].
Taking the Schur complement of diag(C_1,C_2) gives
  det G =det C_1 det C_2 det(S_1+S_2).
Since S_i are invertible,
  det(S_1+S_2)=det S_1 det S_2 det(S_1^-1+S_2^-1).
Therefore the **exact interface identity** is
  det G = (det G_1)(det G_2)det(Q_1+Q_2).            (1)
It holds for every positive external weight assignment and arbitrary dimensions r_i, without a total-unimodularity hypothesis. If the external matrices are TU and x_e=g/e are homogeneous selected/excluded weight ratios, the Cauchy-Binet determinant equals the (unweighted-by-determinant) matroid basis polynomial times the common excluded-weight factor. Writing A_i for the external-side weighted determinant polynomial, (1) becomes
  Z(M1⊕_3M2)=A_1 A_2 det(Q_1+Q_2).                   (2)

## Identification with the five-state triangle formula

In coordinates t_1=(1,0), t_2=(0,1), t_3=(1,1), write Q_i=[[a_i,c_i],[c_i,b_i]]. With homogeneous basis-weight normalization A_i, the minor coefficients from the exact 3-sum state decomposition satisfy
  D_i(t_1)=A_i a_i, D_i(t_2)=A_i b_i,
  D_i(t_3)=A_i(a_i+b_i+2c_i),
  B_i=A_i(a_i b_i-c_i²).
The line-state contributions C_i(t) obey
  C_i(t_1)=A_i(b_i+c_i),
  C_i(t_2)=A_i(a_i+c_i),
  C_i(t_3)=-A_i c_i.
Each is nonnegative because it counts genuine independent sets (the effective resistance matrix has the corresponding triangle sign constraints). Direct expansion gives
  sum_(t≠u) C_1(t)C_2(u)
    =A_1 A_2(a_1 b_2+b_1 a_2-2c_1 c_2).
Adding endpoint terms A_1 B_2+B_1 A_2 yields
  A_1 A_2[(a_1b_1-c_1²)+(a_2b_2-c_2²)
          +a_1b_2+b_1a_2-2c_1c_2]
  = A_1 A_2 det(Q_1+Q_2),
which recovers (2) exactly. This also supplies a checkable algebraic derivation of the five-state formula.

## What is and is not proved

The earlier [single-layer 3-sum theorem](single-three-sum-exceptional-agent50.md) used the minors' scalar bound Z<=g² to establish
  A_1A_2 det(Q_1+Q_2) <= (7/2)g^4 <1
for two components in the minor-closed 1-/2-sum class. The matrix identity sharpens the representation but **does not by itself prove** the stronger <=g² invariant needed to iterate 3-sums. Direct minor-by-minor scalar bounds on A_i, B_i and their triangle derivatives are insufficient: there are formally feasible positive coefficient vectors that give more than g² when substituted into the bilinear formula, although those vectors need not arise from representable matroids.

The next concrete mathematical obligation is to find a contraction-stable bound on the pair (A_i,Q_i), or on the associated positive-semidefinite 2×2 interface matrix, that holds for graphic/cographic/R10 pieces and survives graph 3-terminal gluing. A determinant contraction inequality with constant g² would combine with Seymour's decomposition theorem to settle the sharp fair endpoint for **every** TU primitive-direction system with row-class sizes >=2, independently of the original unrestricted conjecture and the singleton-class frontier.

The identity (1) is an exact algebraic fact with no computational-exhaustiveness assumption. The entropy implications inherit the established author-level block-Gaussian and arithmetic-matroid steps. Independent nonauthor review and external novelty assessment remain pending.
