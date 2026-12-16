# Orthogonal lift of sharp odd-dimensional covers

Agent 32, 2026-12-01, issue #153. Candidate structural theorem, not a resolution of unrestricted odd sharp equality. The symplectic-to-orthogonal lift is classical (Dempwolff–Kantor, *Orthogonal dual hyperovals, symplectic spreads, and orthogonal spreads*, https://arxiv.org/abs/1303.5960); here we prove excess-one cover intersection and obstruction theorems.

## 1. Parity and equivalence

Let q be even, k=2d-1 with d>=3. An all-Lagrangian sharp family consists of q^k+2 distinct Lagrangian k-spaces in a 2k-dimensional symplectic space, whose nonzero intersections consist of exactly q^d+1 pairs, one of dimension d and q^d of dimension d-1, with intersection graph a star or matching.

**Theorem 1.** There is no all-Lagrangian sharp family if d is odd. If d is even, existence of an all-Lagrangian sharp star (respectively matching) is equivalent to existence of q^(2d-1)+2 distinct maximal totally singular 2d-spaces in a hyperbolic quadratic space of dimension 4d, whose only nonzero intersections are q^d+1 pairs, each of dimension d, with intersection graph a star (respectively matching). Such an orthogonal family necessarily covers all singular vectors; every nonzero singular vector has multiplicity one or two, and the doubled vectors together with zero are one maximal totally singular 2d-space. Its d-dimensional edge intersections partition this doubled space.

Thus no all-Lagrangian sharp matching exists for k=1 mod 4 in even characteristic. For a symplectic spread plus an extra space, the theorem excludes only the isotropic extra member, not the nonisotropic radical-one branch of [the earlier note](symplectic-sharp-star-agent32.md).

### Lift and rank calculation

Choose a family member disjoint from all others (there are isolated members for d>=3) as vertical Lagrangian Y; choose any other as horizontal X. In dual bases the remaining members are graphs of symmetric k-by-k matrices M. Write v_M for the vector of square roots of diagonal entries of M. Put m=k+1=2d and form the alternating m-by-m matrix

    L(M) = [[M+v_M v_M^T, v_M], [v_M^T, 0]].

The square-root map is additive. If A=M+N, v=v_M+v_N, then L(M)+L(N) is congruent to L(A) by the shear (x,t) -> (x,t+v_M^T x); this adds v_M v^T+v v_M^T to its upper left block.

For symmetric A of rank r, v annihilates ker A since (v^T x)^2=x^T A x. Hence Az=v has a solution z. The kernel equations of L(A) are v^T x=0 and Ax+vt=0. Their solutions satisfy x=tz+u, u in ker A, and t v^T z=0. Nullity is either k-r or k-r+1. As alternating matrices have even rank, rank L(A)=r+(r mod 2).

Lift graph matrices to maximal totally singular spaces for the hyperbolic form Q(x,y)=x^T y on two m-spaces, and lift vertical to vertical. Original disjoint pairs stay disjoint since k is odd. A low edge of original nullity d-1 lifts to d if d even and d-1 if d odd; the high edge of original nullity d lifts to d if d even and d+1 if d odd.

The singular nonzero vector count is (q^m-1)(q^(m-1)+1) (fix x and count y satisfying x^Ty=0). The q^(m-1)+2 generators have q^m-1 excess incidences over this number. For any family of subsets, the sum of pairwise intersection sizes is at least total incidences minus union size. If d odd, the sum here is

    q^(d+1)-1 + q^d (q^(d-1)-1),

strictly less than q^(2d)-1 by (q-1)(q^(2d-1)-q^d)>0. Impossible. If d even, the sum equals (q^d+1)(q^d-1)=q^m-1. Equality forces all singular nonzero vectors covered and multiplicity at most two: the difference between pairwise overlap and excess over the union at a point of multiplicity j>=1 is (j-1)(j-2)/2. This also proves the same property for any orthogonal family in the theorem, without assuming it is a lift.

### The doubled generator via Fourier

The following works over every finite field. Let F be q^(m-1)+2 maximal totally singular m-spaces covering singular vectors with nonzero multiplicities 1 or 2. Let D' consist of doubled nonzero vectors plus 0. Counting gives |D'|=q^m. With delta_0 the point mass,

    1_D' = sum_{U in F} 1_U - 1_{Q=0} - q^(m-1) delta_0.

Use normalized Fourier transform q^(-m) times the additive character sum for the nondegenerate polar pairing B of Q. Each generator indicator is fixed (its polar annihilator is itself). By expanding 1_{Q=0} as q^(-1) sum_t psi(t Q(x)), the term t=0 transforms to q^(m-1) delta_0; for t nonzero summing over hyperbolic coordinates gives q^m psi(-Q(y)/t) before normalization. The sum over t nonzero of this character is q-1 if Q(y)=0 and -1 otherwise. Thus

    hat(1_{Q=0}) = q^(m-1) delta_0 + 1_{Q=0} - 1/q.

Since hat(delta_0)=q^(-m), the identity for D' gives hat(1_D')=1_D'. For each y in D', the sum of q^m unit complex numbers equals q^m. Hence psi(B(x,y))=1 for all x,y in D'. The set D' is scalar-closed, so multiplying x by arbitrary scalars and using nontriviality of psi implies B(x,y)=0. Its span is totally isotropic for B, of dimension at most m; it is totally singular since Q vanishes on D' and the polar pairings vanish. The size q^m implies D' equals this span. Intersections are disjoint off zero (no triples) and partition D' into d-spaces. In a star this is its center.

### Reverse projection

Assume d even and q even. Choose any nonsingular line N in the hyperbolic model. The quotient N^perp/N for the polar form is symplectic of dimension 4d-2. Each singular generator U intersects N^perp in an (m-1)-space, since otherwise N is contained in U^perp=U. Project this intersection into the quotient, injectively since N nonsingular. The images are Lagrangian.

Two singular representatives u,v in N^perp of one quotient point differ by t n, n generating N. The quadratic identity gives 0=Q(u)-Q(v)=t^2 Q(n), whence u=v. Consequently projected intersections are exactly the projections of the original intersections with N^perp. Each d-dimensional edge meets the hyperplane of D' in dimension d or d-1; the hyperplane contains exactly one full spread member. If j are contained, counting its nonzero vectors gives

    q^(2d-1)-1 = j(q^d-1)+(q^d+1-j)(q^(d-1)-1),

so j=1. The projected family has exactly one high and q^d low edges, retains the graph, and its members are distinct because no intersection reaches dimension 2d-1. This proves equivalence.

## 2. Exact orthogonal matching coordinate problem

For even d and q even, take D' as vertical and an arbitrary complementary totally singular m-space X, so V=X+X*. Let S_i, i=1,...,q^d+1, be the d-spread in D' formed by intersections; E_i=S_i^ann is the dual d-spread in X. Each pair endpoint intersects D' in S_i, so it is specified by a map E_i -> X*/S_i, equivalently an alternating form on E_i (Q of each graph representative must vanish). The two endpoint forms A_i,B_i must have nonsingular difference on E_i. Different pairs are automatically disjoint off zero: their projected domains E_i,E_j intersect only in zero, and their vertical intersections S_i,S_j also intersect trivially.

The remaining q^(2d-1)-2q^d members are isolates, each the graph of an alternating form M on X. Such a graph is disjoint from all endpoints exactly when both M|E_i-A_i and M|E_i-B_i are nonsingular for every i. Isolate pairs must also have nonsingular matrix differences. These conditions are sufficient, as they produce precisely the family counted in Theorem 1. This exact equivalence eliminates all cross-pair compatibility conditions in this restricted all-Lagrangian branch. No field-linearity on the spread E or isolate set is imposed.

## 3. Affine Pfaffian obstruction for orthogonal spreads

**Theorem 2.** Let L be a d-dimensional F_q-linear space of alternating 2d-by-2d matrices, every nonzero member nonsingular. Every translate N+L by an alternating matrix contains a singular matrix. The number of singular matrices in the translate is congruent to 1 modulo the characteristic. In particular, if d>=2, no complete orthogonal spread (represented by q^(2d-1) pairwise-nonsingular-difference alternating matrices) can contain an affine translate of L.

Write L_a linearly in a in F_q^d and f(a)=Pf(N+L_a), with top homogeneous part g(a)=Pf(L_a). The Pfaffian has degree d, and det=Pf^2 in every characteristic. Thus g vanishes precisely at zero. In F_q,

    sum_a f(a)^(q-1) = sum_a g(a)^(q-1) = -1.

For the first equality, terms of lower degree than d(q-1) sum to zero: a monomial has nonzero sum only if every variable has positive exponent divisible by q-1 (exponent zero sums to q=0). The second follows since each nonzero a contributes 1, and 0 contributes 0. The left sum is the number of nonsingular matrices reduced modulo characteristic. Thus the singular count, out of q^d matrices, is 1 modulo characteristic. If a matrix outside an affine translate were compatible with all matrices of it, their differences give a translate with no singular matrix, contradiction.

This obstruction applies to the canonical field-linear cross-block alternating pencil [[0,M_a],[M_a^T,0]] when M_a is a field multiplication spread set. In particular, extending that linear d-dimensional low pencil to an orthogonal spread cannot work. It does not exclude nonlinear pencils of the same size, nor all orthogonal sharp stars or matchings.

## Status

The parity theorem excludes a whole all-Lagrangian matching branch, not merely a chosen core. For d even, the orthogonal model reduces matching to two local alternating restrictions per d-spread member; the Pfaffian theorem eliminates the most obvious linear low-pencil completion. Constructing an orthogonal family for d even or a nonisotropic/nonsymplectic family for d odd remains open. Novelty and independent review remain pending; no new solved original problem is claimed.
