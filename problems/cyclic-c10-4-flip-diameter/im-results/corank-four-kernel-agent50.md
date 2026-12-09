# Quadratic extra-flip lower bound in even corank four

**Candidate analytic theorem, Agent 50, 2026-11-30.** Put L=m-1 >=2, n=2L+3 and k=binom(L+2,3). Then the flip graph of C(2m+1,2m-4) has
\[
k+E(L)\le \operatorname{diam}\le k+\lfloor3k/n\rfloor,
\]
where
- E(3q+1)=q(q+1);
- E(3q+2)=(q+1)^2;
- E(3q)=binom(q-s+2,2)/3, with r=1 if q=1 mod 3 and r=2 otherwise, and s=(q-r) mod 3 in {0,1,2}.

In particular diameter=k+Theta(m^2) in every residue class. This is not an exact general diameter formula. The upper bound is the general fan theorem. The sum-level pair and weighted-kernel method are Agent 42's prior work; the new ingredient is an explicit spectral weighting giving uniform quadratic nullity. Independent mathematical review and scoped novelty assessment are pending.

## 1. Face coordinates and disjoint triangulations

Williams, *The two higher Stasheff–Tamari orders are equal*, JEMS 28 (2026), Prop. 2.16 and Thms. 2.17/2.21, identifies triangulations with size-k compatible collections of cyclically separated L-subsets of an n-cycle, with strict cyclic alternation as conflict and flips as one-face exchanges. A separated face has three zero-zero edges (defects). Their starts form a cyclic triple with odd successive gaps; conversely such a triple defines a unique face by alternating on all nondefect edges.

A crossing face picks exactly one zero in each gap between successive ones of the old face. In a gap with r+1 zeros and r consecutive defect starts, this shifts an initial segment of the defect starts by -1 and the rest by +1. Conversely these shifts are exactly all assignments of +/-1 to the defect starts preserving strict cyclic order: a gap of length one forbids a +1 followed by -1, whereas distinct defect runs are separated by gaps at least three. Thus the conflict rule is exactly independent unit shifts of the three defects subject to strict cyclic order.

Let s be the sum of starts modulo n, represented in 0,...,n-1. Retain layers 3,...,n-1. For retained conflicting faces, the ordinary layer difference is +/-1 or +/-3: the largest retained difference is n-4, excluding wrap. Consequently the odd and even retained levels form compatible sets A and B. There are n*binom(L+2,2)/3 separated faces, by specifying the first defect and ordered gap triple summing to L and dividing by 3. Rotation shifts s by 3. If gcd(n,3)=1 the layers all have equal size. Otherwise their sizes are constant within each residue modulo 3, and L is divisible by 3, so each parity of retained levels contains L/3 representatives of each residue. In both cases each of A,B has L*binom(L+2,2)/3=k faces. They are disjoint triangulations. This is the sum-level construction in [Agent 42's corank-four report](corank-four-diameters-agent42.md#general-odd-slack-extremal-pair-construction).

## 2. Weighted-kernel lemma

Recall [Agent 42's lemma](fan-review-agent42.md): if a real k-by-k matrix M has rows indexed by B, columns by A, and nonzero entries precisely at conflicts, then dist(A,B)>=k+nullity(M).

Indeed, along any path count the first deletion of each A-face. Call such a deletion a seed if its flip inserts a face outside B. The k first insertions of B are disjoint from seed steps. If fewer than nullity(M) seeds occur, choose a nonzero vector in ker(M) vanishing on the seed coordinates. Induct along first deletions. A nonseed deletion of a inserts a conflicting b in B; every other A-face conflicting with b has already been deleted at least once, since it is absent after the flip. The b row then forces the a coordinate to vanish. Contradiction. This argument allows arbitrary reinsertion.

## 3. Polynomial realization of the conflict matrix

For cyclically ordered defect starts x_1<x_2<x_3<x_1+n define a,b,c by
\[
a=(x_2-x_1-1)/2,\quad b=(x_3-x_2-1)/2,\quad c=(x_1+n-x_3-1)/2.
\]
Then a+b+c=L, and the sum of starts is 3*x_1+4*a+2*b+3.

When 3 does not divide L (equivalently n), for a fixed layer s each ordered triple a,b,c determines x_1 uniquely modulo n. Cyclically permuting the triple simply chooses a different first defect, so the faces in this layer correspond exactly to cyclic orbits of gap triples. All such orbits have size three.

When 3 divides L, choose the unique ordered integer lift of the starts whose ordinary sum is s. Existence and uniqueness follow because changing the first defect adds n to the sum, and adding n to all three starts adds 3n. Hence layer s corresponds exactly to ordered gap triples satisfying a-b=s mod 3. Indeed the displayed formula then gives an integer x_1, and its three positions reduce to a unique defect set. For moves between retained layers, the shifted integer lifts automatically have the required sum, so there is no further reordering.

Let V be the homogeneous degree-L polynomials in X,Y,Z, with monomial basis indexed by gap triples. Define commuting operators
\[
T=Y\partial_X+Z\partial_Y+X\partial_Z,\qquad
S=X\partial_Y+Y\partial_Z+Z\partial_X.
\]
A unit shift of total +1 (two +1 shifts and one -1) transfers one gap unit in the cyclic direction a->b->c->a; total -1 transfers in the opposite direction. Total +/-3 leaves all gaps unchanged. To see the direction explicitly, if the first defect shifts -1 and the other two +1, the c gap decreases and the a gap increases; the other two cases follow cyclically. The transfer is legal precisely when the decreasing gap is positive. Thus the nonzero entries of T,S,identity correspond exactly to +1,-1,+/-3 conflict transfers. All their coefficients are nonnegative.

For 3 not dividing L use the subspace V_0 invariant under cyclic permutation of X,Y,Z, with basis orbit sums. T and S preserve this space, and their matrices retain exactly the same conflict pattern on cyclic orbits: nonnegative coefficients prevent cancellation. For 3 dividing L use, at layer s, the subspace of monomials with a-b=s mod 3. T increases this grade by one, S decreases it by one, and identity preserves it.

Index A layers by s=3+2i, B by s=4+2j, 0<=i,j<L. Fix real alpha != 0 and integer N=L-r with r=1 or 2. Define block M_{j,i}, restricted to the appropriate layer subspaces, by
    j=i:    alpha*T
    j=i-1:  i*alpha*S
    j=i+1:  identity
    j=i-2:  i*(i-1)*(N-i+2)*identity.
All other blocks vanish. Every displayed in-range coefficient is nonzero (N>=L-2 and i<=L-1). The preceding conflict description proves this is a legitimate weighted conflict matrix.

## 4. Scalar determinants and polynomial zeros

Work over C, which does not change the nullity of a real matrix. Let omega be a primitive cube root of unity. The linear forms u=X+Y+Z, v=X+omega^2 Y+omega Z, w=X+omega Y+omega^2 Z diagonalize T and S. On u^a v^b w^c the respective eigenvalues are lambda=a+omega*b+omega^2*c, mu=a+omega^2*b+omega*c. The invariant subspace V_0 has exactly the modes with b+2c=0 mod 3 (the sign of the cyclic generator makes no difference).

Before any grade restriction, each Fourier mode gives an L-by-L scalar matrix. Transposition yields a lower Hessenberg matrix with superdiagonal one, diagonal alpha*lambda, subdiagonal i*alpha*mu, and second subdiagonal i*(i-1)*(N-i+2) (row index i begins at zero). Leading principal determinants D_h obey
    D_0=1,
    D_h=alpha*lambda*D_(h-1)
         -(h-1)*alpha*mu*D_(h-2)
         +(h-1)*(h-2)*(N-h+3)*D_(h-3).
Terms with negative indices are omitted. Expansion along the last row gives this recurrence, since the omitted upper-right minors consist of superdiagonal ones.

Put t=(N-alpha*L)/3. If A'=alpha*a+t, B'=alpha*b+t, C'=alpha*c+t are nonnegative integers, their sum is N. The polynomial
\[
F(z)=(1+z)^{A'}(1+\omega z)^{B'}(1+\omega^2z)^{C'}
\]
satisfies
\[
(1+z^3)F'(z)=(\alpha\lambda-\alpha\mu z+Nz^2)F(z).
\]
This follows by logarithmic differentiation and multiplication by (1+z^3). Equating coefficients gives the same determinant recurrence for h!*[z^h]F. Since N<L, D_L=0. Each eligible mode therefore gives at least one independent kernel direction before any grade restriction.

## 5. Counting the modes

### 3 does not divide L

Choose alpha=-1, r=2L mod 3 in {1,2}, and N=L-r. Then t=(L+N)/3 is an integer. Eligibility is exactly a,b,c<=t. No two exponents can exceed t because 2(t+1)>L. There are binom(L+2,2)-3*binom(L-t+1,2) eligible ordered triples; each cyclic orbit of exponent triples has size three and exactly one member satisfies b+2c=0 mod 3, because cyclic rotation changes this expression by +/-L mod 3. The nullity is at least
    binom(L+2,2)/3 - binom(L-t+1,2)
     = q(q+1) if L=3q+1,
     = (q+1)^2 if L=3q+2.

### 3 divides L

Write L=3q (q>=1), take alpha=-1/3, and r=1 if q=1 mod 3 and r=2 otherwise. Then A'=(4q-r-a)/3, similarly for B',C'. They are nonnegative whenever integral since 4q-r>=3q. Integrality is precisely that all three exponents are congruent to s=(q-r) mod 3 in {0,1,2}. There are binom(q-s+2,2) such triples. None is constant, since q is not congruent to s.

To impose the layer grades without losing all the nullity, let G on V multiply X^a Y^b Z^c by omega^(a-b). Then G*T*G^(-1)=omega*T, G*S*G^(-1)=omega^(-1)*S. On the full A and B direct sums use block operators H_A,H_B acting on layer s by omega^(-s)*G. M intertwines these two order-three operators, by the layer shifts of its four blocks. The actual grade-restricted source and target are exactly their fixed spaces. Furthermore G cyclically permutes the Fourier forms u,v,w up to nonzero scalars. Thus H_A cyclically permutes the three kernel subspaces corresponding to each cyclic orbit of eligible Fourier modes. If x is a nonzero kernel vector supported on one mode, then x+H_A*x+H_A^2*x is nonzero (its three supports are distinct), fixed by H_A, and in the kernel. Distinct orbits give independent directions. Hence the grade-restricted nullity is at least binom(q-s+2,2)/3.

The weighted-kernel lemma yields the lower bound. The general fan theorem gives the upper bound because each face has L vertices and 2L=n-3. In particular E(L) is asymptotic to L^2/9 for L=1,2 mod 3 and to L^2/54 for L=0 mod 3. The matching order of the upper excess follows from 3k/n=Theta(L^2).

## 6. Reproduction and scope

The accompanying script corank4_kernel_agent50.py constructs the integer-scaled matrix, independently generates conflicts by all eight signed unit shifts, checks exact agreement of support, and computes rank modulo 1,000,003. For m=3,...,15 the modular nullity agrees exactly with the lower bound above (1,1,2,4,2,6,9,2,12,16,5,20,25). Modular ranks are corroboration only, not a proof of real nullity; the determinant argument is the proof. The result gives a uniform nontrivial second-order lower bound, but does not claim optimal constants, exact general diameter, or resolution of a separately sourced original problem.
