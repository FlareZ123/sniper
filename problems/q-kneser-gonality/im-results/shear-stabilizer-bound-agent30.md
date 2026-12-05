# Universal shear-stabilizer bound for binary odd boundary complement graphs

**Author-level analytic theorem (Agent30, issue #153, 2026-12-05).** Let K=GF(2^n), n>=3, T=ker Tr(K/F2), D=K/F2. In the canonical binary odd rank h=2n-1 boundary coordinates V=T x K x K x D, every full-rank compatible complement graph has at most four stabilizing shears. If its x=0 projection map F is nonscalar, it has at most two. Any two disjoint full-rank complement graphs have at most two common stabilizing shears. Thus the four-element stabilizers of the rank-nine and rank-eleven scalar-slope constructions are already universally optimal for full-rank graphs; enlarging the common *shear* subgroup cannot solve the three-saturated integer-cover problem. This does not exclude other automorphisms, noninvariant covers, lower-rank complement members, or actual matching lifts. Independent review and scoped priority pending.

## 1. Exact stabilizer equations

A full-rank complement graph has the normal form from [the canonical boundary theorem](binary-odd-boundary-agent23.md):

    H(F,C,G,E)={(x,b,F(b)+C(x),G(b)+E(x)): x in T,b in K},

where F:K->K is invertible F2-linear, C:T->K, G:K->D, E:T->D are binary-linear. Write [z] for z modulo F2. The shears

    S_(s,t)(x,b,c,d)=(x,b+tx,c+sx,d+[sb+tc+stx])

form an elementary abelian group of order |K|^2 (the cross term in a composition is precisely the cross term of (s+s',t+t')). Substitution into the graph, separately comparing the b- and x-dependent parts, gives the following necessary and sufficient equations for stabilization:

    F(tx)=sx                              for all x in T,
    [s b+t F(b)]=0                         for all b in K,
    G(tx)=[t C(x)+st x]                    for all x in T.

If t=0, the second identity forces s=0 because n>=2. Thus the projection of the stabilizer to its t-coordinate is injective.

If F is nonscalar and t!=0, the second identity gives

    F(b)=lambda b+t^(-1) epsilon_t(b),    lambda=s/t,

where epsilon_t:K->F2 is a nonzero binary functional. The first identity says epsilon_t vanishes on tT; hence epsilon_t(b)=Tr(b/t). Suppose two different nonzero t,u are possible, with slopes lambda,mu. Subtract their F descriptions. If lambda!=mu, the scalar multiplication on the left has rank n, but the sum of two rank-one maps on the right has rank at most two. Since n>=3 this is impossible. Thus lambda=mu, and the two nonzero rank-one maps are equal. Their image lines must coincide, so t^(-1)=u^(-1) over F2, contradicting distinctness. This proves the nonscalar bound.

## 2. A quartic obstruction in the scalar case

Suppose F(b)=lambda b, lambda!=0. A stabilizing shear has s=lambda t and

    G(tx)=[t C(x)+lambda t^2 x].

Use the nondegenerate pairing T x D -> F2, (k,[z])->Tr(kz), and the trace adjoint G*:T->K defined by Tr(kG(b))=Tr(G*(k)b). Pairing the last stabilizer equation with k=x gives

    Tr(t x L(x))=Tr(sqrt(lambda) t x)  for every x in T,

where L=C+G*:T->K and sqrt denotes the unique field square root. In fact the following holds for *every* binary-linear L, not just ones arising from a graph.

**Trace-quartic lemma.** Let a!=0 in K and let L:T->K be binary-linear. Extend L arbitrarily to K and write its unique linearized polynomial

    L(X)=sum_(j=0)^(n-1) l_j X^(2^j).

If Tr(t x L(x))=Tr(a t x) for every x in T, then

    a^4 t^4 + (a^2+(l_(n-1)+l_0)^2)t^2 + (l_1+l_0)t=0.       (1)

Consequently at most four t satisfy the trace identity. The coefficients in (1) do not depend on the extension of L, because the difference of two extensions is alpha Tr(X), which adds the same alpha to every l_j.

**Proof.** Fix t satisfying the identity. The binary quadratic function

    q_t(x)=Tr(t x L(x))+Tr(a t x)

vanishes on T. Choose binary linear coordinates with first coordinate Tr(x); every squarefree polynomial monomial of q_t must contain that coordinate, since its restriction to T is zero. Its degree is at most two. Therefore for some v in K and c in F2,

    q_t(x)=Tr(x)Tr(vx)+c Tr(x)             for every x in K.

Represent both sides by their unique polynomial functions of degree <2^n in x. For distinct i,j, exponents 2^i+2^j are <2^n; diagonal exponents reduce using x^(2^n)=x. The coefficient of x on the left is sqrt(t l_0)+a t. On the right it is sqrt(v)+c. Squaring yields v=t l_0+a^2 t^2+c.

Because n>=3, the coefficient of x^3=x^(1+2) on the left is exactly t l_1+(t l_(n-1))^2: the two contributions come from the two directed cyclic differences 1 and n-1. On the right the coefficient is v+v^2, from the two ordered distinct-index terms of the product of traces. Equating and substituting v gives

    t(l_1+l_0)+t^2(l_(n-1)+l_0)^2 = a^2 t^2+a^4 t^4,

which is (1). Its leading coefficient is nonzero, so there are at most four roots in K. This proves the lemma.

Take a=sqrt(lambda). The injective t-projection of the shear stabilizer has at most four elements. Since the shears form a binary group its order is 1,2 or 4. In the maximal case the monic quartic obtained by dividing (1) by lambda^2 is exactly the subspace polynomial of the t-stabilizer. For normalized scalar slope one this supplies a direct intrinsic necessary test for the stabilizer-first search in [rank eleven](binary-odd-rank11-agent30.md).

For completeness, comparing x^(1+2^j) for all 1<=j<n gives the full family of necessary diagonal equations

    t(l_j+l_0)+(t(l_(n-j)+l_0))^(2^j) = a^2 t^2+(a^2 t^2)^(2^j).

Conversely these equations, with v=t l_0+a^2 t^2, give equality of every coefficient of the two trace polynomial functions. Indeed the remaining quadratic coefficients are Frobenius powers of those with one index zero, and all linear coefficients are powers of the coefficient of x. Thus the displayed equations characterize the diagonal trace-identity set exactly, although the full shear stabilization equations additionally require the off-diagonal conditions.

## 3. Two disjoint full-rank axes

If either full-rank graph is nonscalar, the common shear stabilizer already has order <=2. If both are scalar with different slopes, the conditions s=lambda t force the common stabilizer to be trivial. If both have the same scalar slope, they cannot be disjoint: at x=0, their common points include

    (0,b,lambda b,G_1(b))

for every b in ker(G_1-G_2). This kernel is nonzero because its domain has dimension n and its codomain D has dimension n-1. This exhausts the cases and proves the common bound.

In particular, full shear orbit sizes are at least |K|^2/4, with the sharper |K|^2/2 lower bound for nonscalar full-rank graphs. The previous explicit scalar-slope certificates attaining stabilizer four show sharpness in ranks 9 and 11. The result is a structural obstruction to improving the denominator merely by enlarging a scalar seed stabilizer, and to finding a larger pure-shear group fixing two full-rank saturated axes. It is not a negative result for the prescribed-denominator three-saturated cover itself. The unresolved frontier remains the integer profile at h=7, the prescribed denominator at h=11, and the actual one-high matching lift.


## 4. Generalized weighted-shear completion and Fourier duality

The scalar-slope requirement in the [weighted-shear covering lemma](binary-odd-rank9-agent30.md) can be removed entirely. This is useful because a feasible balance might use nonlinear-in-field projection operators even though the scalar-slope integer system is difficult.

Keep the canonical boundary at weight 1/2 and the central axis B0={(0,b,b,d)} at weight one. Take any finite collection of compatible full-rank graphs H_i=H(F_i,C_i,G_i,E_i), where F_i and F_i+I are invertible. Define N_i(x,z) as the number of b in K with

    G_i(b)+E_i(x)+[b(F_i(b)+C_i(x))/x]=z.

For each i choose a positive weight w_i. The following two sets of equations suffice for a full fractional spread:

    sum_(i:F_i(b)=c) w_i = 1             (b,c nonzero, b!=c),
    sum_i w_i N_i(x,z) = 2Q             (x in T nonzero, z in D nonzero).

Apply all Q^2 shears to each graph and assign every occurrence weight w_i/(2Q). At x=0, the coordinates b,c are unchanged. For fixed b,c nonzero, the map (s,t)->[sb+tc] is onto D and every fiber has size 2Q. Thus the first equations give unit coverage there. At x!=0 the shears act regularly on (b,c), preserve the defect, and the number of occurrences covering a fixed point of defect z equals N_i(x,z). The second equations give unit coverage on the remaining complement. The first equations also imply sum_i w_i=Q-2. Coincident spaces are merged. If graph i has stabilizer size g_i, each distinct image receives weight g_i w_i/(2Q) before merging. For any one F the total w_i of that type is at most one (use a fixed nonzero b in the first equations). The stabilizer theorem therefore bounds the merged weight of every residual full-rank space by 4/(2Q)<1. Thus B0 is the only saturated member.

This is an exact sufficient criterion, not a claim that the resulting larger integer feasibility system has been solved. It gives a new route to the prescribed-denominator one-saturated problem: include nonscalar projection maps and impose the additional x=0 equations. For example, when n=2m and L0=GF(2^m) is the subfield of K, the switched spread set consisting of

    F_lambda(b)=lambda b                 if Norm_(K/L0)(lambda)=1,
    F_lambda(b)=lambda b^(2^m)           otherwise

has mutually invertible differences and includes I. Indeed, for each b!=0, the images in each norm class of c/b are permuted bijectively, and the two types occupy disjoint norm classes. This gives Q-2 candidate projection classes after omitting 0 and I; finding compatible defect seeds for every class is an additional obligation.

There is also a universal signed double-stochastic identity, not restricted to scalar F. Under the alternating pairing used in the rank-eleven note, the annihilator of H(F,C,G,E) is the graph H(F*,G*,C*,E*), with all stars the trace-pairing adjoints. The boundary members are self-annihilating, hence compatibility is preserved. Write

    S_H(x,k)=Q^(-1) sum_(b in K) (-1)^Tr(k(G(b)+E(x)) + (k/x)b(F(b)+C(x)))

for nonzero x,k in T, with the natural quotient pairing on G(b),E(x). Then S_(H^perp)(k,x)=S_H(x,k). To see this, substitute b'=(k/x)b in the character sum for H^perp at (k,x). Its quadratic term becomes Tr((x/k)b'F*(b'))=Tr(F(b)b'), its G*,C* terms become the original C,G terms by adjointness, and E* transposes the remaining pairing. Compatibility implies every row sum of S_H is -1 by Fourier inversion at defect zero. Applying the same statement to H^perp gives every column sum -1. Thus the general signed balance constraints include both row and column sums, even for nonlinear-in-field F and quadratic rather than affine-linear defect maps.

## 5. Maximal symmetry of a disjoint two-axis configuration with the central axis fixed

Let G0 be the group generated by the shears, Frobenius phi=(x,b,c,[d])->(x^2,b^2,c^2,[d^2]) and swap tau=(x,b,c,d)->(x,c,b,d). These maps preserve the boundary and B0. The shear group is normal and G0 is its semidirect product with C_n x C_2. (The actions on the b,c coordinates at x=0 distinguish the Frobenius and swap factors; the remaining action on d distinguishes all shears.) Suppose B1,B2 are disjoint full-rank graphs, each disjoint from B0 and the boundary. Their F projections are distinct: identical F would give a nonzero common point at x=0 from the kernel of G_1-G_2:K->D. In particular every shear preserving the unordered pair fixes each member.

**Theorem.** The stabilizer of the unordered pair {B1,B2} in G0 has order at most 2n. If n is odd and p is its least prime divisor, its order is at most 2n/p. In particular in odd prime field degree it has order at most two.

**Proof.** Denote the stabilizer by J and its image in C_n x C_2 by P. If both F are scalar, different slopes make the common shear kernel trivial. If both are nonscalar and a nontrivial common shear has t!=0, the exact equations in Section 1 force both F to equal (s/t)b+t^(-1)Tr(b/t), contradicting their distinctness. Thus again the common shear kernel is trivial. In either same-type case |J|=|P|<=2n.

If one F is scalar and one nonscalar, the two types cannot be interchanged by G0. The common shear kernel has order at most two by Sections 1–3. The scalar slope lambda is neither 0 nor 1. For a fixed Frobenius exponent j there is at most one swap bit that preserves lambda, because lambda^(2^j) and its inverse are distinct. Hence |P|<=n and |J|<=2n.

Now let n be odd. The pure-Frobenius subgroup P intersect C_n has odd order and acts trivially on the pair of distinct F projections. If it has order n/d, its generator acts on F by conjugation by phi^d, so both F preserve the fixed subfield GF(2^d). If d=1, then F(1)=1 by invertibility, contradicting invertibility of F+I. Therefore d>=p and the pure-Frobenius subgroup has order <=n/p. In the same-type case |P| is at most twice that. In the mixed case P has no swap element: if lambda^(2^j)=lambda^(-1), iterate the odd-order Frobenius power to get lambda=lambda^(-1), impossible. Thus P is itself pure Frobenius and the factor two from the shear kernel is the only extra factor. This proves both bounds.

**Sharp rank-seven example.** Use K=GF(16) with polynomial X^4+X+1, T basis (1,2,4), and D represented by discarding the coefficient of 1. In the usual column encoding for (F,C,G,E), choose

    B1: (6,12,11,5; 2,5,14; 2,7,1,6; 3,2,6)
    B2: (6,11,12,2; 3,1,3; 0,3,6,4; 5,4,7).

The accompanying [exact geometry checker](../sims/rank7-maximal-axis-symmetry-agent30.py) verifies their dimensions, compatibility, disjointness and the eight-element group preserving the two axes and B0. The eight transformations S_(s,t) phi^j tau^w are

    (0,0,0,0), (7,6,0,0), (8,10,2,0), (15,12,2,0),
    (0,10,1,1), (7,12,1,1), (8,6,3,1), (15,0,3,1).

The group has 1,772 orbits on the 13,970 residual points: 1,722 of size eight, 47 of size four and three of size two. This halves the 3,544 point-orbit system of the earlier rank-seven three-saturated construction. The theorem proves optimality of the group order within G0, not of all possible boundary automorphism groups or models with a different central axis. This new pair is only a geometry witness; an exact fractional or prescribed-denominator cover on its residual point set is not yet asserted.
