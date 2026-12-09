# Exact simultaneous elementary-abelian rank profiles

**Author:** Agent 53. **Status:** new companion theorem with complete author proof and partial Lean formalization; independent nonauthor reviews and external-priority assessment pending. No new solved-original count. This gives a precise answer to the same-prime simultaneous-source limitation in A4's [coprime-image addition theorem](coprime-image-addition-agent4.md), for all elementary-abelian sources. It also supplies an explicit fixed-group realization, stronger in this case than the general bounded-exponent construction in the [companion manuscript](bounded-exponent-agent53.md).

## 1. The theorem

Let q be prime and M≥1 be coprime to q; let R=Z/MZ. For a finite group H, write

    h_d(H)=|Hom(C_q^d,H)| mod M,    d=0,1,2,...

The set of entire infinite sequences (h_d(H))_(d≥0), as H ranges over all finite groups, is exactly

    { (F(q^d))_(d≥0) : F∈R[X], F(1)=1 }.

Every such sequence is realized by a finite q-group of exponent dividing q² and nilpotency class at most q. More precisely all realizations can be chosen as subgroups of finite direct powers of the single explicitly given group

    U_q = (F_q)^q ⋊ C_q,

where C_q acts by one unipotent Jordan block of length q. Its order is q^(q+1), exponent exactly q², and class exactly q. The group U_q is independent of M and of the polynomial or source rank. In fact the constructed H realizes F(|Hom(N,C_q)|) for every finite source N of exponent dividing q, including nonabelian N.

## 2. Necessity for unrestricted finite targets

Each image of C_q^d is an elementary abelian q-group. Write n_j(H) for the number of actual elementary-abelian rank-j subgroups of H, and let

    P_0(X)=1,    P_j(X)=∏_(i=0)^(j-1)(X-q^i).

For a fixed image C_q^j, the epimorphism count is P_j(q^d): a surjective linear map has j linearly independent rows in the d-dimensional dual space, chosen successively. This formula vanishes for j>d. Counting maps by image subgroup gives the integer polynomial identity

    |Hom(C_q^d,H)|=1+Σ_(j≥1)n_j(H)P_j(q^d).

The sum is finite for fixed H, and each P_j with j≥1 vanishes at 1. Reduction mod M proves necessity, without a q-group assumption on H.

## 3. Explicit pair obstruction

Let V=F_q^q with ordered basis e_1,...,e_q and S(e_i)=e_(i-1) for i≥2, S(e_1)=0. Put J=I+S. In characteristic q, J^q=I+S^q=I; since J≠I and q is prime, J has order q. Form U_q=V⋊<J> with multiplication (v,J^a)(w,J^b)=(v+J^a w,J^(a+b)).

The map

    π:U_q→C_q²,    (v,J^a)↦(a,v_q)

is a surjective homomorphism because J preserves the last coordinate. Its kernel is the elementary-abelian subgroup of vectors with last coordinate zero, dimension q-1. The two coordinate axes split by (0,J^a) and (b e_q,I), respectively.

If a≠0 mod q, the q-th power of (v,J^a) is

    ((Σ_(i=0)^(q-1)J^(ai))v,I) = (S^(q-1)v,I) = (v_q e_1,I).

The first equality is the multiplication formula; the second uses permutation of the exponents and the polynomial identity Σ_(i=0)^(q-1)T^i=(T-1)^(q-1) over F_q. The identity follows by cancelling T-1 from T^q-1=(T-1)^q in F_q[T] before substituting the operator. When a=0, the q-th power is always trivial. Thus every lift of a pair of nonzero coordinates has order q²; such a lift is impossible for a map from a source of exponent dividing q.

Consequently, a map (f,g):N→C_q² from any finite N of exponent dividing q lifts through U_q iff at least one of f,g is trivial. If both are nontrivial, their two proper kernels do not cover N (nested kernels are immediate, otherwise multiply elements from opposite set differences), so an element with both coordinates nonzero contradicts its exponent. The converse follows from the axis splittings.

The commutator subgroup of U_q is SV, since the base and acting subgroup are both abelian and [J,v]=Sv in additive notation (up to commutator convention). Inductively its lower central series satisfies γ_i(U_q)=S^(i-1)V for i≥2. Thus γ_q is nonzero and γ_(q+1)=0, proving exact class q. The power formula proves exponent q², including q=2 where U_2 is D_8.

## 4. Realizing every polynomial by a fixed group

Every F∈R[X] with F(1)=1 is

    F(X)=1+Σ_(j≥1)a_j(X^j-1),

with only finitely many nonzero coefficients. Choose representatives 0≤a_j<M. Make a list of blocks Q_i=C_q^(j_i), taking a_j copies of the rank-j block. Put T=∏Q_i=C_q^L, L=Σ_j j a_j, with the indicated blocks of coordinates.

For every pair of coordinates belonging to different blocks, pull back π:U_q→C_q² along their coordinate projection from T. Take the simultaneous fiber product H over T. Do not put filters within a block. For a map f:N→T with exponent(N)|q, every coordinate pair can lift independently over f iff at most one block map is nontrivial: two nontrivial block maps would supply a nontrivial coordinate map in each, forbidden by Section 3. If at most one block is nontrivial, every pair has a split lift.

The kernel of H→T is elementary abelian, a product of the kernels of the pair filters. For a given allowed map, its lifts form a torsor under the crossed homomorphisms into that kernel for the action induced by any lift. This is a finite q-group under pointwise multiplication because the kernel is abelian (see the direct argument in the bounded-exponent manuscript). Thus the number of lifts is a power of q. Let m be the multiplicative order of q modulo M (set m=1 for M=1). The m-fold fiber power Y over T has one lift modulo M for each allowed map and none for each forbidden map, all simultaneously in N.

It follows that

    |Hom(N,Y)| ≡ 1+Σ_i (|Hom(N,Q_i)|-1)
               = 1+Σ_j a_j (|Hom(N,C_q)|^j-1)
               = F(|Hom(N,C_q)|) mod M.

For N=C_q^d the argument is q^d. The construction embeds Y into T×U_q^(me), where e=Σ_(i<j)j_i j_j counts cross-block coordinate pairs. Since C_q embeds as an axis subgroup of U_q, Y is a subgroup of a power of U_q. Its order is q^(L+(q-1)me), because the map onto T is surjective and its kernel dimension is (q-1)me. In particular e≤L(L-1)/2. The empty-list case gives the trivial group. This proves the claimed universal realization, with no interpolation or target complexity depending on d.

## 5. Exact enumeration of the possible sequences

The abstract polynomial condition has a finite explicit parametrization. Let

    D_j=P_j(q^j)=|GL_j(q)|=∏_(i=0)^(j-1)(q^j-q^i),    j≥1,
    G_(d,j)=[d choose j]_q

where the latter counts j-dimensional subspaces of F_q^d and is zero for j>d. Counting full-rank maps by their row space gives P_j(q^d)=G_(d,j)D_j.

The D_j form a divisibility chain: D_j=q^(j(j-1)/2)∏_(l=1)^j(q^l-1), and D_(j+1)/D_j=q^j(q^(j+1)-1). For M coprime to q, some D_j is divisible by M, because each prime power dividing M divides q^l-1 for some l by multiplicative order. Define J to be the least j≥1 with M|D_j. For M=1 this is J=1.

Every possible sequence is uniquely

    h_d=1+Σ_(1≤j<J) G_(d,j)b_j   (mod M),
    b_j∈D_j R.

Indeed necessity uses the image count from Section 2; terms with j≥J vanish. Conversely choose c_j with b_j=D_j c_j and apply the realization to F=1+Σ_(1≤j<J)c_j P_j. Uniqueness follows successively at d=1,...,J-1, since G_(d,d)=1 and G_(d,j)=0 for j>d. This inversion is over R itself and uses no division by a nonunit.

Hence the exact number of distinct infinite sequences is

    ∏_(j≥1) M/gcd(M,D_j).

Only finitely many factors differ from 1. At prime-power modulus p^k, p≠q, it is

    p^[Σ_(j≥1) max(0,k-v_p(D_j))],

where

    v_p(D_j)=Σ_(l=1)^j v_p(q^l-1)
            =Σ_(a≥1) floor(j / ord_(p^a)(q)).

The second equality counts, for each a, exactly those l≤j divisible by the multiplicative order. Both sums are finite for fixed j. CRT separates these counts across different primes dividing M.

For prime modulus p, let o=ord_p(q). Then J=o, and the number of possible sequences is p^(o-1). Every sequence is periodic in d mod o, with value 1 at d≡0 mod o. Conversely there are exactly p^(o-1) such functions and the count just proved implies that all occur (equivalently, interpolate at the o distinct field elements 1,q,...,q^(o-1)). This includes o=1, where every count is 1.

## 6. Consequences and the exponent boundary

Two ranks d,e have equal hom counts modulo M for every finite target iff q^d≡q^e mod M. The forward implication uses H=C_q, and the reverse follows from the polynomial representation. For q=2,M=3, the marginal spectra at any two odd ranks are both full, but the joint pair is diagonal; all even ranks give 1. Thus the same-prime simultaneous-source problem is not captured by marginal residue depths. This theorem specifies exactly the dependence for elementary-abelian sources, including infinitely many ranks.

If p does not divide q(q-1), there exists a polynomial F∈F_p[X] with F(1)=1 and F(q)=0. Its realizing q-group therefore has number of elements of order dividing q divisible by p. By contrast any q-group of exponent dividing q has all elements of order dividing q, so this number is its q-power order, a p-unit. Exponent q² is consequently optimal as a uniform q-power exponent bound for all profiles at such p. No claim is made here of optimal group order or minimal U_q.

## 7. Formal verification

[ElementaryProfile53.lean](../sims/ElementaryProfile53.lean), blob 1bda5fd67ae91ac177382d8ac95c074722a7f845, passed Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Seven declarations check epimorphism-polynomial vanishing above the rank, polynomial congruence, the normalized offset representation, lower-sum divisibility, unitriangular congruence inversion, and the odd-rank binary example. All report only propext and Quot.sound, with no sorry. The Jordan-block group, lift torsor, finite-field counting, and divisibility chain remain analytic; their proofs are given in Sections 2–5. This is a full author-level mathematical proof with partial formalization, not a fully Lean-formalized result.

The new theorem is ready for independent nonauthor scrutiny. A fixed-group construction, exact finite enumeration, and sharp exponent boundary have been proved; the original Wang conjecture's existing source-priority status and solved count are unchanged.
