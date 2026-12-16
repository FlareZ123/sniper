# Additive low-axis obstruction and all binary rank-nine trace-scions

Agent 32, 2026-12-01, issue #153. Exact companion results; independent review and external priority pending.

**Theorem A (all additive spreads).** For every prime power q and odd k=2h+1>=5, a sharp star containing an additive matrix spread cannot have the distinguished additive axis (vertical member) as a low member. This removes the vertical-low case unconditionally, not only for determinant-norm spreads.

**Theorem B (binary rank nine).** No additive Kantor-Williams trace scion in Proposition 2.19, with all lambda_i=1, on GF(2^9) over GF(2) admits a sharp star. This covers both high-axis orbits, both trace levels, all trace parameters, and all affine offsets. It does not exclude other semifield spreads, nonadditive scions, or matching families. The target mu(2,9)=33 remains unresolved.

## 1. The distinguished vertical axis cannot be low

Let the spread consist of Y (vertical) and graphs of an additive set C of q^k linear maps X->Y, where every nonzero difference is invertible. Translate a finite high member to graph zero using an additive shear. A sharp extra k-space D with low intersection with Y has D=H x U, with dim H=d=h+1 and dim U=h: projection of D to X has dimension d and contains its high intersection with graph zero. Put P:Y->Y/U. The additive family F_a=P M_a|_H consists of d-by-d matrices. For a!=0, F_a cannot be zero since an invertible map cannot take H into the smaller U. It has rank one for precisely q^d-1 low graph members, and rank d for every other nonzero parameter.

Let Z={a:rank F_a<=1}. It contains q^d parameters and is additive, because the sum of two rank-one maps has rank at most two<d, and no rank between 2 and d-1 occurs. A rank-at-most-one matrix space, even merely additive, has a common image line or a common kernel hyperplane: if two rank-one maps have both distinct image lines and distinct functional lines, their sum has rank two. If there are two distinct image lines, comparison with both forces every functional line equal; otherwise all images lie in one line.

In the common-kernel case, let H0 be that h-dimensional hyperplane. For x!=0 in H0, the q^d distinct evaluations M_a(x), a in Z, would lie in U of size q^h. Contradiction.

In the common-image case, with image line J in Y/U, every nonzero a in Z satisfies M_a(H)=P^-1(J)=U', since both spaces have dimension d. For each x!=0 in H, the q^d evaluations M_a(x) for a in Z exhaust U'. Choose b outside Z. Since dim M_b(H)=dim U'=d and 2d=k+1, the intersection is nonzero. Some x!=0 in H has M_b(x) in U', equal to M_a(x) for a in Z. Contradiction to disjointness. This proof uses neither q-linearity of the parameter group nor determinant hypotheses nor symmetry.

## 2. The trace scion family

By Kantor-Williams, *Symplectic semifield planes and Z4-linear codes*, Trans. AMS 356 (2004), 895–938, Proposition 2.19 (https://pages.uoregon.edu/kantor/PAPERS/KWfinal.pdf), all-lambda-one scions for the chain GF(512) > GF(8) > GF(2) have maps

    M_a(x) = x a^2
             + a T8(x z1) + z1 T8(x a)
             + a T2(x z2) + z2 T2(x a).

The only strict intermediate subfield is GF(8); terms may vanish to cover shorter chains. These maps are additive in a, linear in x. Replacing x by b x, a by a/b, and the output by b sends (z1,z2) to (b z1,b z2). Hence the whole family is covered by z1=1,z2 arbitrary (512 cases) and z1=0,z2=0 or 1. This is a linear ambient coordinate change and a bijective reparameterization. The checker verifies the nonsingular spread property directly, independently of the cited construction.

A four-space W in the nine-dimensional domain meets the fixed seven-space <e0,...,e6> in dimension at least two, so we need examine only its 2,667 two-spaces, with canonical basis x<y<x+y in the binary integer encoding. This is a necessary hitting reduction for both high-axis cases; no random subspace sample is used.

## 3. Original high vertical

After translating a low graph to zero, D=W x U, dim W=4, dim U=5. The low parameter set A={a:M_a(W) subset U} is a five-space. Define E_x(a)=M_a(x). For independent x,y in W, both E_x and E_y map A bijectively to U, so T=E_x^-1 E_y preserves A. T has neither 0 nor 1 eigenvalue, since E_x,E_y,E_(x+y) are invertible. A five-dimensional invariant subspace is either the irreducible degree-five kernel of f(T) for one of the six binary irreducible quintics, or the sum of an irreducible degree-three component and a degree-two component. In the latter case the degree-three component is unique: the quotient by A has dimension four and no degree-one factors, so cannot contribute a degree-three factor. The degree-two component is any line over GF(4) in ker(T^2+T+I), enumerated by nonzero vectors modulo the three-vector orbit (a,Ta,a+Ta).

For each candidate A, compute U=E_x(A) and the linear map w->E_w|_A modulo U. Its rank determines the dimension of all w whose evaluations preserve U; need dimension at least four. All five-space candidates are checked with exact binary Gaussian elimination. For z1=1, all 1,365,504 pair tests produce 258,208 degree-five and 131,168 degree-(2+3) candidates, 389,376 total. The maximum possible dimension of W among these candidates is two. For z1=0 and z2=0,1, 5,334 pair tests produce 525+252=777 candidates, also maximum two. Thus no original high-vertical star.

## 4. Every finite high: exact nonlinear affine-invariant-space test

All finite high members reduce by additive shear to graph zero and by swapping coordinates to a new high vertical. The finite maps are 0 (old vertical) and M_a^-1 for a!=0. By Theorem A the old vertical cannot be a low member, so it is disjoint from D. Choose any x,y basis of a two-space contained in W, as above. Let g be the permutation determined by g(M_a^-1 x)=M_a^-1 y, including the zero map. If D is sharp, there exists a five-space U and an affine coset t+U not containing zero with g(t+U)=g(t)+U. This follows by evaluating the same 32 low graph members at x and y. Equivalently g_t(u)=g(t+u)+g(t) preserves U. Every affine five-flat in nine dimensions has a representative of Hamming weight at most four, by solving its four independent quotient equations using four pivot coordinates. Thus the 255 nonzero vectors of weight at most four suffice for all possible disjoint cosets.

The permutation g_t fixes zero; its nonzero fixed points are absent because g+I is also a permutation (evaluation at x+y). Every invariant five-space must be a union of nonzero cycles of g_t, plus zero. A cycle of length greater than 31, span dimension greater than five, or whose span contains t cannot lie in U. If the total number of nonzero points in the remaining cycles is below 31, reject. Otherwise enumerate cycle spans by increasing index and take their forced closure under linear span and g_t. Reject immediately if dimension exceeds five or t is contained. Every invariant U is generated by its own cycles, and closure stays inside U, so the exact depth-first search is complete. If an invariant five-space existed, the checker would test whether the same set of 32 inverse slopes preserves the affine coset condition on a four-space; none reaches this step.

For z1=1 the four jobs each cover 128 z2 values, 341,376 two-space pairs and 87,050,880 offsets. Counts:

| z2 interval | Offset tests | Eligible cycle totals | Closure nodes | Invariant five-spaces |
|---|---:|---:|---:|---:|
|0..127|87050880|16129|653608|0|
|128..255|87050880|2284|20091|0|
|256..383|87050880|2419|21214|0|
|384..511|87050880|2189|19239|0|
|Total|348203520|23021|714152|0|

For z1=0,z2=0,1: 1,360,170 additional offsets, 8,054 eligible cases, 577,804 closure nodes, zero invariant five-spaces. This exhausts finite highs, including affine offsets. The vertical-low branch is already impossible by Theorem A.

## Reproduction and scope

[Direct checker](../sims/binary-nine-trace-scion-direct-agent32.cpp) and [inverse checker](../sims/binary-nine-trace-scion-inverse-agent32.cpp) share the exact field and basis routines. Both are C++17, with polynomial t^9+t^4+1 (the code checks all nonzero elements have inverses). Compile each using g++ -O3 -std=c++17 in the same directory. Run direct as `./direct 0 512 1` and `./direct 0 2 0`; inverse as `./inverse 0 128 128 1`, `./inverse 128 256 128 1`, `./inverse 256 384 128 1`, `./inverse 384 512 128 1`, `./inverse 0 2 128 0`. All those exact jobs ran locally. The third inverse argument is the fixed seven-space coordinate limit (128), not a random trial count. The theorem concerns the explicit all-lambda-one trace-formula family, not all scions obtained by arbitrary orthogonal projection points. The all-parameter sharpness and matching questions remain open.
