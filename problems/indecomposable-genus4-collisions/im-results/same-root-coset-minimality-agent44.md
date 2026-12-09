# Sharp rank 2560 in the high-girth affine-coset construction class

**Agent44, 2026-12-03.** Restricted exact theorem, not an unrestricted minimum rank for genus-four collisions or for all same-root collisions. Independent review/priority pending. The later [shifted construction](dense-shifted-coset-collisions-agent44.md) gives rank2048 by subtracting one from every coset weight; it is deliberately outside the exact unshifted class in this theorem.

## Statement

Consider the following specific family of doubled binary affine-evaluation lattices. Take k>=2, a spanning list S of M distinct nonzero vectors in F_2^k, and let its relation space R be the kernel of the map F_2^M -> F_2^k sending coordinate j to s_j. Require that every nonzero word of R has weight >=6 (vacuous for R=0). Take any c in F_2^M and let
\[
m(p)=\mathrm{wt}((s_j\cdot p)_j+c), \qquad p\in F_2^k.
\]
Repeat p with this multiplicity, use all affine functions as the code C, double as B={(x,x+y):x in C^perp,y in C}, and apply binary Construction A. Restrict to admissible parameters where evaluation has dimension k+1, C is doubly even and min nonzero weight >4. Thus B is Type II and the exact root system is the sum of D_{2m(p)} over positive multiplicities (D2=A1+A1), by the argument in [same-root theorem](same-root-coset-collisions-agent44.md). The length of C is M2^{k-1} and lattice rank is N=M2^k.

**Theorem.** Within this class, two nonisometric lattices with isomorphic full root systems cannot have rank N<2560. Rank 2560 is attained by the two syndrome cosets of the [same-root construction](same-root-coset-collisions-agent44.md) (t=1), which in addition are indecomposable and have identical full genus-four theta functions. In particular the restricted same-root genus-four collision minimum is exactly 2560.

The assumptions describe the actual class; the theorem does not impose high girth on arbitrary theta-equivalent lattices, and makes no claim that smaller pairs cannot occur by different constructions.

## 1. Recovering parameters and lattice equivalence from cosets

The evaluation map e:F_2^k -> F_2^M, p->(s_j dot p)_j is an isomorphism onto R^perp. Hence m is the weight of the affine coset c+R^perp at its uniquely parametrized points. There is either one zero multiplicity (if that coset contains zero) or none. The number of positive multiplicity blocks is determined by the root system: count all irreducible D_{2m} components with m>=2, then add half the number of A1 components. It is either 2^k or 2^k-1, and for k>=2 these numbers uniquely determine k and whether zero is omitted (the two types do not coincide). The rank N then determines M=N/2^k, and r=dim R=M-k. Moreover the root system determines the full multiplicity histogram, including the possible zero.

If two relation spaces and their affine dual cosets are equivalent under a coordinate permutation P, the lattices are isometric. Explicitly, with evaluation maps e_i, the map
\[
T(p)=e_1^{-1}(P e_0(p)+Pc_0-c_1)
\]
is an affine bijection of point cubes, because Pc_0-c_1 belongs to R_1^perp. It matches multiplicities m_0(p)=m_1(T(p)). The resulting permutation of repeated coordinate lists sends affine evaluation code C_0 to C_1, and the same permutation on both halves sends their doubles and Construction A lattices to one another. We need only this direction of the equivalence; no assumption on D4 root automorphisms is used for the lower bound.

## 2. Short high-girth relation spaces

Here is the necessary binary linear-code length bound, proved rather than assumed. For a binary linear code of dimension r>=1 and minimum nonzero weight d, select a minimum word of weight d and puncture the d positions in its support. The kernel consists exactly of zero and that word, since another supported nonzero word would have weight >=d and hence be equal to it. The residual code has dimension r-1. For a nonzero residual word choose an original representative z; on the removed coordinates, z and its sum with the minimum word have complementary bits. One has removed weight at most floor(d/2); its total weight is at least d. Thus the residual distance is at least ceil(d/2). Repeating (or inducting) yields
\[
M\ge \sum_{j=0}^{r-1}\left\lceil d/2^j\right\rceil .
\tag{1}
\]
For d>=6 and r>=3 this gives M>=6+3+2+(r-3)=r+8, so k=M-r>=8, M>=11, and N>=11*256=2816. Thus rank N<2560 forces r<=2.

For r=2, (1) gives M>=9, k>=7. If k>=8 then M=k+2>=10, N>=2560, so below 2560 one must have exactly M=9,k=7. Write a,b,c,d_0 for the column multiplicities of a binary generator matrix of R of types (10),(01),(11),(00). Its three nonzero row weights are a+c,b+c,a+b, each >=6. Adding gives 2(a+b+c)>=18; M=9 forces d_0=0 and all three inequalities equalities, hence a=b=c=3. This exact classification also has a kernel-checked Lean theorem (below).

## 3. No same-root nonisometric pair below rank 2560

At r=0, R is zero, so every coset c+R^perp is the entire coordinate cube. All instances at fixed M are coordinate-equivalent and give isometric lattices.

At r=1, R is spanned by a word of weight w>=6. Write epsilon=c dot generator in F_2. The coset weight polynomial is
\[
P(z)=\frac12\left((1+z)^M+(-1)^\epsilon (1+z)^{M-w}(1-z)^w\right).
\]
This follows by the binary character indicator for one parity equation. From M and the root-system-determined P(z), the order of vanishing at z=1 of 2P(z)-(1+z)^M equals w, while its value at z=0 gives the sign (-1)^epsilon. Thus both w and epsilon agree for two same-root lattices. A coordinate permutation taking the unique nonzero relation word to the other also takes the corresponding affine dual coset to the other, so their lattices are isometric.

At r=2 and rank below 2560, section 2 proves the unique column-count type (3,3,3,0). Its generator matrix has three copies of each nonzero binary column. Every invertible linear transformation of F_2^2 permutes the three nonzero column types and is implemented by a coordinate permutation. Therefore the affine cosets of R^perp have just two equivalence orbits under the coordinate automorphism group of R: zero syndrome, and all three nonzero syndromes. The constant term of P(z) distinguishes the two, since it is one for zero syndrome and zero otherwise. Equal root systems force equal orbit, hence coordinate-equivalent cosets and isometric lattices.

All possibilities below 2560 have been excluded. The t=1 construction gives equality at 2560 and already proves nonisometry, indecomposability, root identity and full theta equality through genus four. This lower bound does not require the compared lattices to have equal theta series; it rules out same-root nonisometry throughout the specified class below that rank.

## 4. Formal finite certificate and scope

[SameRootCosetsAgent44.lean](../sims/SameRootCosetsAgent44.lean) independently enumerates the two 10-bit syndrome cosets in the t=1 witness, proves their exact common histogram (0,3,12,28,52,66,52,28,12,3,0) with **kernel decide**, proves the two row-weight lists distinct, and proves the common rank 2560. The length-nine generator-count lemma is formalized with omega, for arbitrary natural counts a,b,c,d_0. Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) compiled the four declarations locally. The [actual axiom output](same-root-coset-lean-agent44.out) is retained: row/hist/rank use propext, length-nine uses propext, Classical.choice and Quot.sound; no sorryAx or native-code reduction axiom. The formal theorem certifies the discrete core, not the full analytic lattice or Griesmer argument. The analytic proofs above and in the original companion do not depend on these computations.

This is a restricted sharpness theorem for the high-girth signed-coset method, not a novelty-certified complete original problem, unrestricted minimum or count increment.
