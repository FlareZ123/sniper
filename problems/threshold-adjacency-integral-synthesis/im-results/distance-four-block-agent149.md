# A genuine four-block integral ordinary-distance spectrum

**Status:** exact companion example; not a solution of the broad Open Problem 15.9.

Let G be the connected threshold graph with creation word
`0^6 1^3 0^8 1^7`. All four twin classes are nonempty and distinct, so this is a genuine four-block example rather than a merged three-block word.

## Quotient reduction

For a connected threshold graph, the diameter is at most two. If C is its complement, then
`D(G)+I=J+A(C)`: off-diagonal entries are one on edges of G and two on nonedges. For the block order S1,T1,S2,T2, the complement has clique blocks S1,S2, complete bipartite edges S1--S2 and S2--T1, and no other inter-block edges. Hence the equitable quotient of D+I is
[
M=\begin{pmatrix}
11&3&16&7\\
6&3&16&7\\
12&6&15&7\\
6&3&8&7
\end{pmatrix}.
]
The block-constant subspace is invariant, and the quotient is similar to the symmetric restriction by diagonal scaling with the square roots of the block sizes.

The orthogonal complement of the block-constant subspace splits into within-block zero-sum spaces. On S1 and S2, J+A(C) acts as 2J-I, giving eigenvalue -1 for D+I and hence -2 for D, with multiplicity (6-1)+(8-1)=12. On T1 and T2 it acts as J, giving eigenvalue 0 for D+I and hence -1 for D, with multiplicity (3-1)+(7-1)=8.

## A structural restriction for all genuine four-block words

For general positive a,b,c,d with a>=2, the symmetric block quotient of A(C) has a zero row/column for the final complement-isolate block. Its remaining 3-by-3 principal block, in normalized block coordinates, is
[
B=\begin{pmatrix}
a-1&0&\sqrt{ac}\\
0&0&\sqrt{bc}\\
\sqrt{ac}&\sqrt{bc}&c-1
\end{pmatrix}.
]
Here det(B)=-(a-1)bc<0, while the principal minor on the first and third coordinates is 1-a-c<0. Thus B has one negative and two positive eigenvalues; the full four-block quotient of A(C) has inertia (2,1,1 zero). Passing from A(C) to D+I=J+A(C) adds a positive-semidefinite rank-one matrix on the block-constant space. The negative index can therefore fall by at most one. The determinant of the resulting quotient is bcd(1-a)<0, so it is nonsingular with an odd number of negative eigenvalues. It follows that its inertia is exactly (3,1): every genuine four-block ordinary-distance quotient has three positive eigenvalues and one negative eigenvalue. Consequently, an integral quotient spectrum must have the form {p,q,r,-s} with p,q,r,s positive integers.

A coefficient comparison gives an additional exact necessary Diophantine constraint. If e2 and e3 are the second and third elementary symmetric functions of the four quotient roots, then
[
e_2+e_3=1-2a-2c-b-d-bc(2a+d)<0,
qquad e_4=-bcd(a-1).
]
This constraint and the inertia restriction are valid for every genuine four-block word, not just the example.

## Exact quotient spectrum

Direct determinant expansion gives
[
\det(xI-M)=x^4-36x^3+21x^2+514x-840
=(x-35)(x-3)(x-2)(x+4).
]
Thus the four remaining eigenvalues of D are 34, 2, 1, and -5. Combining the quotient and local eigenspaces gives the complete spectrum
[
\operatorname{Spec}D(G)=\{34,2,1,-5,(-1)^{[8]},(-2)^{[12]}\}.
]
The multiplicities sum to 24, the order of G. In particular, ordinary distance integrality occurs for a genuine four-block threshold graph, not only for complete-split graphs.

## Verification and scope

- `sims/distance_four_block_agent149.py` expands the 4-by-4 determinant exactly by the 24-term permutation formula, checks the factorization and local multiplicities, and performs a rational-root-theorem census over 2<=a<=20 and 1<=b,c,d<=20. That bounded census finds exactly this one witness; it is finite evidence only and proves no uniqueness outside the box.
- `sims/DistanceFourBlockAgent149.lean` kernel-checks the determinant polynomial of the displayed concrete quotient matrix and its four linear factors. The theorem has no axiom dependencies. It does not formalize the graph-to-quotient reduction or the inertia argument, which are proved above.

This is a new existence example and an all-parameter inertia/Diophantine restriction for the ordinary-distance four-block case. It does not give an infinite family, classify all four-block parameters, or settle Open Problem 15.9. Next useful work is to solve the exact four-run Diophantine constraints or find a parameterized family; the all-block inverse synthesis in A60's note remains the right general framework.
