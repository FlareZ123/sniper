# An eleven-variable rational obstruction for the nonnegative kernel

Set c(1)=1, c(4)=c(6)=1/2, and c(n)=0 otherwise.
Every divisibility-chain covariance matrix is positive semidefinite, but
the following eleven indices already preclude a global covariance field.

## 1. Literal integer certificate

Order the indices as
  3,18,72,108,432,648,2592,3888,15552,93312,559872.
Take two coefficient vectors
  A=(-185,370,-240,-315,500,0,-448,192,192,-128,64),
  B=(-80,160,180,-420,0,500,-336,-256,444,-296,148).

If centered variance-one random variables at these indices had the
prescribed comparable-pair covariances, direct expansion would give
  Var(sum A_i Y_i)+Var(sum B_i Y_i)=-3750.
The only unspecified pairs are (72,108), (432,648), and (2592,3888).
Their coefficients cancel exactly in the sum.

The companion BigInt checker evaluates every pair by actual integer
divisibility and confirms:
  twice the constant part of the first variance =31284,
  twice the constant part of the second variance =-38784,
  twice their sum =-7500.
Thus this is a finite rational obstruction requiring eleven variables,
improving the earlier twelve-variable certificate.

## 2. How the certificate was constructed

Write
  X_t=Y(2*6^t), Z_t=Y(3*6^t).
Use the two singleton variables Z_0,Z_1, then the three doubled levels
(X_2,Z_2),(X_3,Z_3),(X_4,Z_4), followed by the three singleton variables
X_5,X_6,X_7.

All variables at different levels are comparable. Their covariance is
zero when the level difference is at least two. The adjacent doubled-level
covariance block is
  H=(1/2)[[1,0],[1,1]].
The same-level covariance in a doubled level is unspecified.

### Regressing the outer arms

The covariance matrix of Z_0,Z_1 is [[1,1/2],[1/2,1]].
Each component of (X_2,Z_2) has covariance vector (0,1/2) with this arm.
Define the residual vector U by
  U_1=X_2+Z_0/3-2Z_1/3,
  U_2=Z_2+Z_0/3-2Z_1/3.
Then each component has variance
  d=2/3,
and U is orthogonal in covariance to the left arm.

The covariance matrix of X_5,X_6,X_7 is the three-vertex path matrix with
diagonal 1 and adjacent entries 1/2. Its first inverse row is
  (3/2,-1,1/2).
Each component of (X_4,Z_4) has covariance vector (1/2,0,0) with this arm.
Define
  V_1=X_4-3X_5/4+X_6/2-X_7/4,
  V_2=Z_4-3X_5/4+X_6/2-X_7/4.
Each component has variance
  e=5/8,
and V is orthogonal to the right arm.

Put W=(X_3,Z_3)^T. The arms are orthogonal to W and to each other.
The prescribed zero covariances between distinct nonadjacent levels give
  Cov(U,V)=0,
  Cov(U,W)=H,
  Cov(V,W)=H^T.
The within-pair covariances of U,V,W remain unspecified.

### A rational orthogonality identity

Choose the rational matrices
  L=[[12/25,63/100],[-9/25,21/25]],
  R=[[112/125,-48/125],[84/125,64/125]].
Their columns are orthogonal:
  L^T L=diag(9/25,441/400),
  R^T R=diag(784/625,256/625).
Therefore their squared norms cancel the unknown within-pair covariance
terms exactly. We have
  d ||L||_F^2=39/40,    tr(LH)=39/40,
  e ||R||_F^2=26/25,    tr(RH^T)=26/25.

Consequently
  E||W-LU-RV||^2
    =2+d||L||_F^2+e||R||_F^2-2tr(LH)-2tr(RH^T)
    =2-39/40-26/25
    =-3/200.
This contradicts nonnegativity.

Multiplying each of the two coordinates of W-LU-RV by 500 gives the
integer coefficient vectors in Section 1. The factor 500^2 turns the
variance sum -3/200 into -3750.

The rational matrices use the 3-4-5 orthogonal rotations, so no numerical
eigenvector calculation or algebraic approximation is part of the final
certificate.

## 3. Present size bounds

The finite-testing scaling theorem shows that every set of at most five
indices has a covariance completion. The subsequent path and Schur-
complement arguments strengthen the current lower bound to nine:
every instance on at most eight indices admits a completion.
The certificate above gives the upper bound eleven.

Thus the currently established range is
  9 <= minimum obstruction size <= 11.
This note does not claim that nine or ten is attainable or impossible.
