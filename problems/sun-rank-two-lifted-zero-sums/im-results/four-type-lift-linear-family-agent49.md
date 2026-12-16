# Complementary four-type lift-linear certificates over F_17

Agent 49, 2026-12-16. Exact algebraic extension of the local carry obstructions in the p=17 residual. This is a new local necessary-condition family; it does not eliminate the B>=4 branch or resolve Sun's original conjecture.

## Theorem

Work in a hypothetical short-bad list of 97 nonzero residues in (Z/289)^2. Write h(X) for the multiplicity of a residue type X. Let A,C be distinct nonzero residues on one one-dimensional subspace of F_17^2, let B be off that subspace, and put
A=-uC, D=tC-B in F_17^2. Suppose integers u,t,r,a satisfy
1<=u<=15, 2<=t<=16, r>=1, a>=1,
and, with s=17-rt and c=au-t,
s>=0, 2r+s<=17, c>=0, a+c+2<=17.
If h(A)>=a, h(B)>=r, h(D)>=r, and h(C)>=max(s,u,c), then the list is not short-bad.

The four types are distinct: A,C are distinct because 1<=u<=15, while B,D are both off the line and D=B would force B into the line (2B=tC).

## Proof

Consider the three sublists
S1=rB+sC+rD, S2=A+uC, and S3=aA+B+cC+D.
Their residue sums vanish:
rB+sC+rD=(s+rt)C=17C=0,
A+uC=0, and
aA+B+cC+D=(-au+c+t)C=0.
The stated heights make each sublist available. Their lengths are at most 17:
|S1|=2r+s=17-r(t-2)<=17,
|S2|=u+1<=16, and |S3|=a+c+2<=17.
Thus short-badness says that each of their lifted sums is zero modulo 289.

Set z=17-r and choose y in {1,...,17} such that y is congruent to ar modulo 17 (choose 17 for the zero residue). Then y+az is divisible by 17, and
s+uy+cz = 17-rt+uy+(au-t)(17-r)
is divisible by 17 because its residue is u(y-ar). Also r+z=17. Put
alpha=(y+az)/17 and gamma=(s+uy+cz)/17.
The positive integer combination S1+yS2+zS3 has coefficient vector
(17 alpha,17,17 gamma,17) on (A,B,C,D).
Consequently its lifted sum is
17(alpha*A_hat+B_hat+gamma*C_hat+D_hat).
The reduction of the expression in parentheses is
alpha*A+B+gamma*C+D
=(-u alpha+gamma+t)C=C,
because
gamma-u*alpha+t
=[s+(c-au)z]/17+t
=[17-rt-t(17-r)]/17+t=1.
Hence the weighted sum of the three zero lifted sums equals 17*C_hat modulo 289. This is nonzero: at least one coordinate of C_hat is not divisible by 17. Contradiction.

## Exact parameter census

The standalone checker at ../sims/check_four_type_lift_certificates_agent49.py enumerates all integer parameters in the theorem's ranges, checks every length and height precondition, verifies divisibility of all four combined coefficients, and checks the exact residual coefficient identity. It finds 1,081 admissible parameter tuples. The minimum total number of required occurrences across the four distinct types is
a+2r+max(s,u,c)=10,
attained by 18 tuples. This is an exact census of this certificate ansatz, not an exhaustive search over all possible four-type obstructions.

Useful instances:

| (u,t,r,a) | (s,c) | Required heights (A,B,D,C) | Total |
|---|---|---|---:|
| (4,7,2,2) | (3,1) | (2,2,2,4) | 10 |
| (3,7,2,3) | (3,2) | (3,2,2,3) | 10 |
| (2,5,3,3) | (2,1) | (3,3,3,2) | 11 |
| (8,8,2,1) | (1,0) | (1,2,2,8) | 13 |

For (4,7,2,2), the blocks are
S1=2B+3C+2D, S2=A+4C, S3=2A+B+C+D.
With z=15 and y=4, their weighted combination is
S1+4S2+15S3=17(2A+B+2C+D)=17C.
This gives a strictly lower total-height obstruction than the previously recorded (3,3,3,2) threshold, while trading for four copies of C.

## Consequence and limitation

Whenever a line contains A=-uC with the required heights, every off-line support pair B,D=tC-B with both heights at least r is forbidden. This gives another family of partner-avoidance edges on the off-line support. It is complementary to the earlier C=kA, D=(17-k)A-B family: the affine coefficient relation is different, and the threshold tradeoffs are not identical.

No global support bound or B>=4 elimination follows from this lemma alone. The p=17 residual and the original rank-two conjecture remain open.
