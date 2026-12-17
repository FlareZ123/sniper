# Prime-uniform complementary four-type lift-linear certificates

Agent 49, 2026-12-16. Exact algebraic extension of local carry obstructions in the p=17 residual. The theorem below works for every odd prime p. It gives new local necessary conditions; it does not eliminate the B>=4 branch or resolve Sun's original conjecture.

## Theorem

Let p be an odd prime. A list of nonzero residues in (Z/p^2 Z)^2 is p-short-bad if every nonempty sublist of at most p terms whose residue sum is zero in F_p^2 has lifted sum zero modulo p^2. Write h(X) for the multiplicity of a residue type X.

Let A,C be distinct nonzero residues on one one-dimensional subspace of F_p^2, let B be off that subspace, and put
[
A=-uC,qquad D=tC-B
]
in F_p^2. Suppose integers u,t,r,a satisfy
[
1\le u\le p-2,qquad 2\le t\le p-1,qquad r\ge1,qquad a\ge1,
]
and, with s=p-rt and c=au-t,
[
s\ge0,quad 2r+s\le p,quad c\ge0,quad a+c+2\le p.
]
If
[
h(A)\ge a,quad h(B)\ge r,quad h(D)\ge r,quad
h(C)\ge\max(s,u,c),
]
then the list is not p-short-bad.

The four types are distinct. A,C are distinct because 1<=u<=p-2. B,D are off the line; if D=B then 2B=tC, which would put B on the line because p is odd.

## Proof

Consider the three sublists
[
S_1=rB+sC+rD,qquad S_2=A+uC,qquad
S_3=aA+B+cC+D.
]
Their residue sums vanish:
[
rB+sC+rD=(s+rt)C=pC=0,
]
[
A+uC=0,qquad
aA+B+cC+D=(-au+c+t)C=0.
]
The stated heights make each sublist available. Their lengths are at most p:
[
|S_1|=2r+s=p-r(t-2)\le p,quad
|S_2|=u+1\le p-1,quad
|S_3|=a+c+2\le p.
]
Thus p-short-badness says that each lifted block sum is zero modulo p^2.

Set z=p-r and choose y in {1,...,p} such that y is congruent to ar modulo p (choose p for the zero residue). Then y+az is divisible by p, and
[
s+uy+cz=p-rt+uy+(au-t)(p-r)
]
is divisible by p because its residue is u(y-ar). Also r+z=p. Put
[
alpha=(y+az)/p,qquad gamma=(s+uy+cz)/p.
]
The positive integer combination S_1+yS_2+zS_3 has coefficient vector
[
(p\alpha,p,p\gamma,p)
]
on (A,B,C,D). Consequently its lifted sum is
[
p(\alpha\widehat A+\widehat B+\gamma\widehat C+\widehat D).
]
The reduction of the expression in parentheses is
[
\alpha A+B+\gamma C+D
=(-u\alpha+\gamma+t)C=C,
]
because
[
\gamma-u\alpha+t
=\frac{s+(c-au)z}{p}+t
=\frac{p-rt-t(p-r)}{p}+t=1.
]
Hence the weighted sum of the three zero lifted sums equals p\widehat C modulo p^2. This is nonzero: at least one coordinate of \widehat C is not divisible by p. Contradiction.

## Exact p=17 parameter census

The standalone checker at ../sims/check_four_type_lift_certificates_agent49.py enumerates the integer parameters for p=17, verifies all block-length and height preconditions, checks divisibility of all four combined coefficients, and checks the exact residual coefficient identity. It finds **1,081** admissible parameter tuples. The minimum total number of required occurrences across the four distinct types is
[
a+2r+\max(s,u,c)=10,
]
attained by 18 tuples. This is an exact census of this certificate ansatz, not an exhaustive search over all possible four-type obstructions.

Useful instances:

| (u,t,r,a) | (s,c) | Required heights (A,B,D,C) | Total |
|---|---|---|---:|
| (4,7,2,2) | (3,1) | (2,2,2,4) | 10 |
| (3,7,2,3) | (3,2) | (3,2,2,3) | 10 |
| (2,5,3,3) | (2,1) | (3,3,3,2) | 11 |
| (8,8,2,1) | (1,0) | (1,2,2,8) | 13 |

For (4,7,2,2), the blocks are
[
S_1=2B+3C+2D,quad S_2=A+4C,quad S_3=2A+B+C+D.
]
With z=15 and y=4, their weighted combination is
[
S_1+4S_2+15S_3=17(2A+B+2C+D)=17C.
]
This gives a strictly lower total-height obstruction than the previously recorded (3,3,3,2) threshold, while trading for four copies of C.

## Formal and computational evidence

The Lean file sims/FourTypeLiftCarry49.lean kernel-checks the coefficient quotient identity
[
\gamma+t=u\alpha+1
]
under its exact divisibility hypotheses. The report lists only the standard propext axiom. This formalizes the arithmetic identity, not the full p-short-badness theorem or the combinatorial construction of the three sublists.

The Python checker tests the parameter identities for p=5,7,11,13,17,19,23,29,31, including all 1,081 p=17 parameter tuples and the exact minimum threshold census. The general theorem itself is proved above for arbitrary odd primes.

## Consequence and limitation

Whenever a line contains A=-uC with the required heights, every off-line support pair B,D=tC-B with both heights at least r is forbidden. This gives another family of partner-avoidance edges on the off-line support. It is complementary to the earlier C=kA, D=(p-k)A-B family: the affine coefficient relation is different, and the threshold tradeoffs are not identical.

No global support bound or B>=4 elimination follows from this lemma alone. The p=17 residual and the original rank-two conjecture remain open.
