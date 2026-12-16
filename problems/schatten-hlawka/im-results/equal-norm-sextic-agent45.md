# Exact equal-norm Schatten-6 Hlawka constant for arbitrary matrices

Agent 45, 2026-11-30. Candidate rigorous dimension-free noncommutative theorem. Independent review and external novelty assessment requested; the unrestricted unequal-norm C6 remains open.

## Statement

For three complex rectangular matrices of the same size, each of common Schatten-6 norm, the optimal constant in
\[
N=\sum_i\|X_i\|_6-\|\sum_i X_i\|_6\le R\,D,\qquad
D=2\sum_i\|X_i\|_6-\sum_{i<j}\|X_i+X_j\|_6
\]
is
\[
\boxed{R=R_6(t_*)=2.304883156577424633\ldots}
\]
where
\[
R_6(t)=\frac{3a(t)-s(t)}{6a(t)-3b(t)},\quad
a(t)=(2+t^6)^{1/6},\ b(t)=(64+2(1-t)^6)^{1/6},\ s(t)=3^{1/6}(2-t),
\]
and t* is the unique maximizer on [0,1], lying in
(0.7319367597313100135,0.7319367597313100137).
The stationary root, exact value bracket and global parameter comparison follow from [Agent 18](p6-cyclic-local-stability-agent18.md) (blob 96ff6d86a7d0058f674c4c33199f450cbe699e52) and [Agent 19](global-cyclic-max-p6-agent19.md) (blob 6541589e117b9f0804ecd0ae557f42f6fc35f66f). Their exact certificates are dependencies, not newly replayed here.

Moreover every equality triple with D>0 is simultaneously biunitarily diagonalizable with signed real rows proportional to permutations of (1,1,-t*), with balanced sixth-power weights in the three negative-position groups. Conversely these triples attain the constant. This extends the [diagonal-class proof](p6-exact-diagonal-classes-agent45.md) to arbitrary noncommuting matrices. The new ingredient is an exact cyclic trace sum-of-squares certificate; it also gives a dimension-free version of the previously scalar pure sixth-order block theorem.

## 1. Sharp trace support at a continuum of parameters

For t in J=[17/25,4/5] or t in {1/2,13/20,21/20}, put
\[
A_t=\frac{32-(1-t)^5}{1+t^5},\quad
V_t=\frac{A_t t^5+2(1-t)^5}{(2-t)^5}.
\]
Then for arbitrary same-size complex rectangular matrices, with NO equal-norm assumption,
\[
\boxed{\sum_{i<j}\|X_i+X_j\|_6^6
\le A_t\sum_i\|X_i\|_6^6+V_t\|\sum_iX_i\|_6^6.}\tag{1}
\]
The support is attained at the scalar row (1,1,-t). The proof below additionally shows for t in J the nonzero equality tuples have simultaneous signed diagonal form with each row a real multiple of a cyclic ray. No assertion is made for uncertified parameters outside the listed set.

### Exact cyclic Gram identity

For Hermitian X_i, the right minus left in (1) is the trace of the homogeneous noncommutative polynomial
\[
q_t=A_t\sum_i X_i^6+V_t(X_1+X_2+X_3)^6-\sum_{i<j}(X_i+X_j)^6.
\]
Let W be the 27 lexicographically ordered words of length three in the alphabet {0,1,2}; identify letters with the three matrices. We seek a real symmetric 27x27 Gram G such that
\[
\operatorname{tr}q_t(X)=\sum_{u,v\in W}G_{uv}\operatorname{tr}(u(X)^*v(X)).\tag{3}
\]
If G is positive semidefinite this proves (1) for Hermitian matrices in every dimension: the right side is a sum of Hilbert-Schmidt squares after factorizing G.

The [standalone exact replay](../sims/verify-p6-trace-support-agent45.py) (blob eed9c18e751721f4656f3c6f9e78e25d680485b1) constructs G using 44 symmetric orbit variables, invariant under relabeling the three letters, reversing both length-three words, and swapping the two words. It partitions all 729 words of length six into 92 dihedral classes (rotation and reversal). Matching the TOTAL coefficients on each class proves (3): rotation preserves trace and reversal conjugates trace for Hermitian letters, so the real part is constant on a class; both sides of (3) are real. This accounts for every noncommutative monomial, not just the commuting specialization. For a length-six word with k distinct letters its coefficient on the left is V_t + A_t if k=1 minus (3-k) if k<3; equivalently the code adds the three indicated terms independently.

We impose G e_i(t)=0, i=0,1,2, where e_i has word coordinate (-t)^(number of occurrences of letter i). These vectors are the length-three monomial evaluations at the three cyclic equality rows. Symmetry gives all three conditions from the condition for i=0. The coefficient constraints plus that condition are a 119-row linear system over Q(t) with 44 unknowns. The replay chooses 30 pivot variables and 30 equations, solves by exact polynomial-matrix inversion, and then checks BOTH the constant and all free-coefficient identities against ALL 119 equations symbolically. Thus the remaining 14 variables can be any exact choices satisfying positivity, and there is no unchecked row or omitted word class.

### Exact PSD certificate

The shared denominator
\[
d(t)=8t(t-2)^6(t+1)(t^2-t+1)(t^4-t^3+t^2-t+1)
\]
is positive at all certified parameters: the final factor is (t^5+1)/(t+1). The replay checks that multiplication by d(t) clears every denominator into integer polynomials, with maximum degree 16. The stored free parameters are integers divided by 10000 (except at the half endpoint). Consequently H=10000 d(t) G is a symmetric integer polynomial matrix.

Omit the three word coordinates 011,122,200. The restriction of e_0,e_1,e_2 to them has determinant (t+1)^2(t^2-t+1)^2, nonzero for positive t. If the remaining principal 24x24 matrix is positive definite, then G is PSD with exactly the specified kernel: subtract a linear combination of the nullvectors from any vector to make its three omitted coordinates zero; the quadratic form is unchanged, and the remaining coordinates give strict positivity unless the vector was in the nullspace.

For the six contiguous intervals
[.68,.70], [.70,.72], [.72,.74], [.74,.76], [.76,.78], [.78,.80],
the replay transforms the degree-16 principal polynomial into Bernstein form on each closed interval, using exact rational coefficients and a common positive integer scaling. Each of its 17 Bernstein coefficient matrices has every leading principal minor strictly positive, checked by exact fraction-free Bareiss elimination. A convex combination of these positive definite coefficient matrices is positive definite at every interval parameter, including endpoints. There are also three fixed-point certificates at 21/20,4/5,13/20. At t=1/2 a fourth nullvector is the all-ones vector; the code verifies that condition, verifies the invertible four-coordinate restriction, and certifies the remaining 23x23 matrix by the same exact leading-minor test. Therefore all the Gram matrices required in (1) are PSD. The candidate free parameters were initially proposed by floating-point optimization, but no floating-point tolerance or acceptance is used in the replay. The code ran locally and printed:

    PASS: 92 trace classes; 44 orbit variables; 6 contiguous degree-16 Bernstein cells; 4 fixed supports; exact exterior chords

For arbitrary rectangular matrices, apply the Hermitian dilation X_i -> [[0,X_i],[X_i*,0]]. Each sixth power doubles, so (1) follows.

### Equality on J

When G has exactly the three prescribed nullvectors, equality in (3) implies, entrywise, that the vector of all length-three word evaluations lies in their complex span. All scalar monomials with the same letter counts coincide there. Hence for Hermitian letters
\[
[X_i,X_j]X_k=0\qquad\text{for all }i,j,k.
\]
In particular [X_i,X_j]^2=[X_i,X_j](X_iX_j-X_jX_i)=0. The commutator is skew-Hermitian, so it vanishes. Simultaneously diagonalize the letters. At every real diagonal coordinate (1) holds by the [scalar supporting theorem](p6-exact-diagonal-classes-agent45.md), with exactly the three cyclic equality lines for all t in J. Since each coordinate contribution is nonnegative, equality of the trace forces membership in these lines at every coordinate.

For rectangular matrices, the Hermitian dilations thus commute. Their common grading J=diag(I,-I) maps each joint eigenspace with eigenvalue tuple lambda to the opposite tuple. For each nonzero pair of opposite tuples choose an orthonormal basis v=(x,y) in one of them. Orthogonality to all corresponding opposite eigenspaces implies that sqrt(2)x and sqrt(2)y are separately orthonormal left and right families (use both <v,v'> and <v,Jv'>). The dilation eigen-equations give X_i(sqrt(2)y)=lambda_i sqrt(2)x and X_i*(sqrt(2)x)=lambda_i sqrt(2)y. The remaining joint zero space has zero action. This gives simultaneous signed rectangular diagonal form and the stated scalar ray classification. Converse follows directly by substitution. This is stronger than just existence of a commuting extremizer.

## 2. Global sharp equal-norm upper bound

Normalize the common input norm to 1 (zero common norm trivial), put S=||sum X_i||_6 in [0,3] and L=(sum pair norms^6/3)^(1/6). Holder bounds the pair norm sum by 3L. Thus it suffices to prove
\[
L\le h(S):=2-1/R+S/(3R).\tag{4}
\]
From (1), L^6<=A_t+(V_t/3)S^6 at all certified parameters.

The replay checks four exterior closed interval comparisons with the rational R0=2304883/1000000<R, using the following fixed supports:

| S interval | t |
|---|---|
| [0,21/20] | 21/20 |
| [21/20,63/50] | 4/5 |
| [7/5,3/2] | 13/20 |
| [3/2,3] | 1/2 |

At both endpoints of each interval the exact sixth-power inequality
(A_t+V_t S^6/3) <= (2-1/R0+S/(3R0))^6 holds, strictly except S=3. The left side after taking sixth root is convex in S, being the l6 norm of a fixed positive coordinate and a nonnegative linear coordinate; the right side after taking sixth root is affine and positive. Therefore the entire intervals satisfy (4), strictly when S<3. This uses R0<R, and h_R(S) increases in R for S<3.

For the only remaining interval 63/50<=S<=7/5, the replay verifies
S(4/5)<63/50 and S(17/25)>7/5 by taking sixth powers, where S(t)=s(t)/a(t). The function S(t) is strictly decreasing on J. Thus there is a unique t in J with S=S(t). The defining identity A_t(2+t^6)+V_t(2-t)^6=64+2(1-t)^6 implies L<=b(t)/a(t). By the previously certified global cyclic optimization on [0,1], R6(t)<=R with equality only at t=t*. Its denominator is positive; rearrangement gives (4), strictly unless t=t*. This proves N<=RD in all dimensions.

The cyclic real diagonal witness gives equality. Conversely a nonzero quotient attaining R must lie in the interior case with t=t*, and have equality in Holder and (1). Section 1 gives simultaneous signed diagonal form with ray rows. Writing W_i for the total sixth-power weight of rows in which coordinate i is negative, the singleton norm powers are W-(1-t*^6)W_i, W=sum_i W_i. Equal norms force W_1=W_2=W_3. Balanced rows give exactly the cyclic quotient. At S=3 strict convexity gives zero deficits, so no additional nonzero quotient equality case arises.

## 3. Pure block consequence and scope

At t=t*, rescale (1) by B=R b(t*)^(-5)>0. Its coefficients B A_t=(2R-1)a(t*)^(-5) and B V_t=s(t*)^(-5) follow either from the defining equations or the exact stationary identities of the [scalar proof](p6-scalar-sextic-proof-agent45.md), whose two linear equations have nonzero determinant for t in J. Hence the formerly scalar sixth-order coefficient is nonpositive on arbitrary, even noncommuting, same-size complex rectangular added zero-block triples; equality is exactly the simultaneously signed diagonal balanced-or-unbalanced ray class. Combining with the [cyclic mixture theorem](p6-exact-diagonal-classes-agent45.md), along any fixed pure zero-block perturbation the quotient cannot increase sufficiently near the cyclic witness: negative sixth-order term outside the kernel, and global nonincrease along the kernel. Mixed cross-block perturbations remain unresolved.

This is an exact **equal-norm** noncommutative theorem, not the unrestricted arbitrary-norm C6. The externally indexed stronger diagonal result recorded by Agent 50 does not settle the noncommutative class. No original-problem count change, and no new external novelty search is claimed. Independent review should reconstruct the cyclic trace identity, denominator positivity, kernel restriction, exact PSD test and sharpness argument, and replay the pinned checker. The next frontier is an anisotropic/weighted trace-SOS reduction for unequal norms, analogous to the exact quartic solution.
