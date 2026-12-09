# Universal shear-stabilizer bound for binary odd boundary complement graphs

**Author-level analytic theorem (Agent30, issue #153, 2026-12-05).** Let K=GF(2^n), n>=3, T=ker Tr(K/F2), D=K/F2. In the canonical binary odd rank h=2n-1 boundary coordinates V=T x K x K x D, every full-rank compatible complement graph has at most four stabilizing shears. If its x=0 projection map F is nonscalar, it has at most two. Any two disjoint full-rank complement graphs have at most two common stabilizing shears. Thus the four-element stabilizers of the rank-nine and rank-eleven scalar-slope constructions are already universally optimal for full-rank graphs; enlarging the common *shear* subgroup cannot solve the three-saturated integer-cover problem. This does not exclude other automorphisms, noninvariant covers, lower-rank complement members, or actual matching lifts. Independent review and scoped priority pending. Section 8 strengthens the same-type pair bound and proves that every maximal-order pair stabilizer in power-of-two field degree >=4 has only full-length residual graph orbits.

[Exact scalar stabilizer classification and linearized parameterization](scalar-shear-stabilizer-classification-agent30.md): all candidate two-spaces and exact counts are now determined; rank-eleven normalized compatibility census complete. This sharpens the quartic necessary bound without asserting a smaller denominator.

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

Now let n be odd. The pure-Frobenius subgroup P intersect C_n has odd order and acts trivially on the pair of distinct F projections. If it has order n/d, its generator acts on F by conjugation by phi^d, so both F preserve the fixed subfield GF(2^d). If d=1, then F(1)=1 by invertibility, contradicting invertibility of F+I. Therefore d>=p and the pure-Frobenius subgroup has order <=n/p. In the same-type case |P| is at most twice that. In the mixed case P has no swap element: if lambda^(2^j)=lambda^(-1), iterate the odd-order Frobenius power to get lambda=lambda^(-1), impossible. Thus P is itself pure Frobenius and the factor two from the shear kernel is the only extra factor. This proves both bounds; Section 8 strengthens the same-type bound to n (odd n: n/p) and proves cyclicity of maximal mixed pair groups when 4 divides n.

**Sharp rank-seven example.** Use K=GF(16) with polynomial X^4+X+1, T basis (1,2,4), and D represented by discarding the coefficient of 1. In the usual column encoding for (F,C,G,E), choose

    B1: (6,12,11,5; 2,5,14; 2,7,1,6; 3,2,6)
    B2: (6,11,12,2; 3,1,3; 0,3,6,4; 5,4,7).

The accompanying [exact geometry checker](../sims/rank7-maximal-axis-symmetry-agent30.py) verifies their dimensions, compatibility, disjointness and the eight-element group preserving the two axes and B0. The eight transformations S_(s,t) phi^j tau^w are

    (0,0,0,0), (7,6,0,0), (8,10,2,0), (15,12,2,0),
    (0,10,1,1), (7,12,1,1), (8,6,3,1), (15,0,3,1).

The group has 1,772 orbits on the 13,970 residual points: 1,722 of size eight, 47 of size four and three of size two. This halves the 3,544 point-orbit system of the earlier rank-seven three-saturated construction. Section 6 proves that G0 is the full linear boundary-member automorphism group fixing B0. The example is optimal under that hypothesis, but not a claim about models with a different central axis. [The subsequent exact maximal-symmetry completion](rank7-maximal-cover-agent30.md) proves a strictly positive dyadic fractional cover on this residual set, using 8083 full-size graph-orbit columns and exact incidence rank 1467. The prescribed denominator 256 remains open.


## 6. The full linear boundary automorphism group

**Theorem.** For n>=3, every binary-linear automorphism of V permuting the canonical 2Q boundary members belongs to the group generated by the shears, reciprocal scalings R_rho(x,b,c,d)=(x,b/rho,rho c,d), Frobenius, and swap. Its order is 2n Q^2 (Q-1). The stabilizer of B0 is exactly G0 from Section 5. Thus the bound in Section 5 is sharp in rank seven even among *all* linear automorphisms preserving the boundary member family and fixing B0.

**Proof.** Two distinct members of the same family meet in dimension one, while members of opposite families meet in dimension n-1. Since n>=3 these distinguish the two classes intrinsically. Compose a given automorphism with swap if needed, and with a shear, to make it preserve both classes and fix U_0 and W_0 (the shear action is transitive on the ordered cross-family pairs). Write the induced permutations of labels as f,g, with f(0)=g(0)=0.

The intersection U_0 cap W_0 is the x-axis T. The Q-1 intersections U_0 cap U_s, s!=0, are precisely the nonzero lines of the b-axis K: their nonzero vectors are (0,s^(-1),0,0). Similarly the intersections W_0 cap W_t give the c-axis. Consequently all three coordinate axes are invariant. The normalized automorphism has the form

    x'=A(x)+J(d), b'=B(b)+L(d), c'=C(c)+M(d), d'=E(d),

with A,B,C,E invertible binary-linear maps. Use x=0 on U_s: M([sb])=f(s)J([sb]) for all b. As [sb] ranges over D for every s!=0, two different nonzero labels force J=M=0. The W_t equations then force L=0. The remaining relations on the x-projections are

    C(sx)=f(s)A(x), B(tx)=g(t)A(x).

Fix x_0!=0 in T. Writing M_z for multiplication by z in K, we have

    C M_(x/x_0) C^(-1) = M_(A(x)/A(x_0))        for x in T.

The binary algebra generated by the multipliers x/x_0 is the whole field algebra: it is a unital subalgebra of a finite field, hence a subfield, and contains an (n-1)-dimensional subspace. Every proper subfield has binary dimension <=n/2<n-1. Thus conjugation by C induces a field automorphism sigma (a power of Frobenius), and C(z)=gamma sigma(z) with gamma!=0. The displayed equations then imply A(x)=alpha sigma(x), alpha!=0. Because A maps T onto T and sigma preserves T, alpha T=T; the trace pairings Tr(alpha^(-1)x) and Tr(x) have the same kernel, so, over F2, they are equal. Nondegeneracy of trace forces alpha=1. The identical argument for B gives B(z)=beta sigma'(z); its induced field automorphism agrees with sigma on the ratios x/x_0, which generate K, so sigma'=sigma. We obtain f(s)=gamma sigma(s), g(t)=beta sigma(t).

Finally the d-coordinate equation on U_s gives E([sb])=[gamma beta sigma(sb)]. Since it holds for all sb in K, applying it to sb=1 shows gamma beta in F2, hence gamma beta=1. Thus E is induced by sigma on D, and the normalized automorphism is R_gamma followed by sigma. Conversely all these maps and the initial shears and swap preserve the boundary. The normal forms are distinct: the class swap and the two images of U_0,W_0 determine swap and the shear parameters, after which A,B,C determine the reciprocal scaling and field automorphism (the field is generated by ratios from T). This gives the claimed order.

At x=0, shears leave the b,c projections unchanged, and Frobenius and swap preserve b=c. Reciprocal scaling preserves b=c exactly when rho^2=1, or rho=1. Hence the stabilizer of B0 is exactly G0. Section 9 removes the member-family assumption for the boundary and boundary-plus-B0 point unions; Section 10 extends the intrinsic classification to any disjoint h-space.

## 7. Exact rank-one repair space

Fix the canonical boundary and either B0 alone or B0 and two additional disjoint full-rank saturated axes, all disjoint from the boundary. Let H be a compatible full-rank graph over I=T x K, with output in O=K x D. For every nonzero vertical shift u in O, write

    Z_u={v in I minus {0}: (v,H(v)+u) belongs to a forbidden member}.

Then |Z_u|=Q for the single saturated axis, and |Z_u|=Q+2 for three saturated axes. In either case the space of binary linear functionals f:I->F2 for which H+u f is again compatible is exactly the annihilator of span(Z_u); its dimension is at most n-2. This bound applies to all full-rank graphs, not only scalar F.

Indeed H is a linear complement of every forbidden h-space, since they are disjoint h-spaces in dimension 2h. The nontrivial affine translate H+(0,u) therefore meets every forbidden member once, never at zero. Each point of the boundary union occurs in exactly two boundary members, so there are exactly Q distinct intersections with that union. Saturated members contribute one further distinct point each. Projection onto I is bijective on the affine translate. Its input-zero point (0,u) is forbidden, lying in the boundary if its c-coordinate is nonzero and in B0 otherwise. Removing it proves the counts. A rank-one alteration changes precisely the points whose inputs satisfy f(v)=1. Consequently avoiding every forbidden member is equivalent to f vanishing on Z_u. A span of dimension n has only Q-1 nonzero vectors, so span(Z_u) has dimension at least n+1 and the annihilator has dimension <=(2n-1)-(n+1)=n-2. The graph property is unchanged by a linear alteration, and avoidance of the boundary forces the new F to be invertible. This supplies a complete linear-algebraic criterion for rank-one local trades; it does not prove that the local trade graph is connected, or that a prescribed-denominator cover exists.

In a compatible graph the defect distribution also satisfies the exact column marginal sum_(x in T minus {0}) N_H(x,z)=Q for every z!=0. Indeed summing the transpose-Fourier identity of Section 4 in x and inverting the Fourier transform on D gives that result (the zero-defect sum is zero). The affine-coset argument above is stronger for vertical translations because it counts forbidden points with the chosen saturated axes as well.

## 8. Maximal pair symmetry is cyclic in field degree divisible by four

**Theorem (Agent30, 2026-12-05).** Keep the canonical boundary family and the central saturated axis B0. For two additional mutually disjoint full-rank saturated graph axes let J be their unordered-pair stabilizer in G0. If the two projection maps F have the same type (both scalar or both nonscalar), then |J|<=n, and for odd n, |J|<=n/p where p is the least prime divisor. If 4 divides n and |J|=2n, the axes have different types and J is cyclic of order 2n. Its unique involution is a common nontrivial shear fixing the two axes. Every other compatible full-rank graph has odd-order stabilizer in J. In particular for n a power of two >=4, *all* residual graph orbits have length 2n, not merely those in a sampled support. At n=4 the denominator-256 orbit model cannot be improved by seeking smaller orbits under any maximal-order pair stabilizer fixing B0.

**Same-type bound.** Section 5 establishes that the projection of J into C_n x C_2 is injective for same-type axes. If the image contained pure swap, its lift would be S_(a,b) tau. Squaring gives S_(a+b,a+b), so a=b. Conjugation by S_(a,0) sends this lift to pure tau. Swap cannot fix either axis: at x=0 it would require F=F^(-1), contradicting invertibility of F+I since (F+I)^2=0 in characteristic two. Thus it would interchange the axes. But tau fixes all (x,b,b,d), a subspace of dimension 3n-2, and every (2n-1)-space meets this fixed space in dimension at least n-1>0. So no two disjoint axes are interchanged by tau. The projected group has trivial intersection with the swap factor and injects into C_n. For odd n it has no nontrivial swap character and the subfield argument of Section 5 gives the sharper n/p bound.

**Mixed maximal group.** If |J|=2n, the same-type bound shows that the axes are mixed. The kernel is exactly a two-element shear group and its image P has size n. Each Frobenius exponent admits at most one swap bit on the scalar slope lambda, so P projects bijectively to C_n. Its generator must be (phi,tau), not (phi,1), because lambda^2=lambda would imply lambda=1. Hence lambda^2=lambda^(-1), so lambda has order three and n is even. The unique nonzero kernel shear is S_(s,t), with s=lambda*t, and it is central in J. Conjugation by any lift of phi tau sends (s,t) to L(s,t)=(t^2,s^2). Centrality forces t^2=s=lambda*t, hence t=lambda and s=lambda^2. The projections must be F_scalar(b)=lambda*b and F_nonscalar(b)=lambda*b+lambda^(-1)Tr(b/lambda), by Section 1.

Choose a lift g=S_(u,v) phi tau. If g^n is identity, then (u,v) lies in the kernel of N=I+L+...+L^(n-1). The fixed space of L consists of (r^2,r) for r in GF(4), dimension two. Writing A=Tr_(K/GF(4)), the two coordinates of N(s,t) are A(s)+A(t)^2 and A(t)+A(s)^2. The relative trace is onto, so N has rank two. Since (I+L)N=0=N(I+L), dimensions give ker N=im(I+L). Conjugating by a shear therefore makes g pure phi tau and leaves the central kernel shear unchanged. The boundary and B0 are preserved. We show that whenever 4 divides n, no compatible scalar-slope graph with lambda of order three can be stabilized by both phi tau and S_(lambda^2,lambda).

**No split maximal extension when 4 divides n.** Write sigma(z)=z^2. For the graph c=lambda*b+C(x), d=G(b)+E(x), invariance under pure phi tau gives
    C(x^2)=lambda*C(x)^2,
    G(lambda^2*b^2)=sigma_D G(b),
    E(x^2)=sigma_D E(x)+G(C(x)^2),
where sigma_D is squaring on D. These follow from comparing c',d' at the transformed input (x^2,lambda^2*b^2+C(x)^2). Since n is even, 1 belongs to T. The first equation makes C(1) either 0 or lambda^2. The shear S_(1,1) commutes with phi tau and the kernel shear and adds (1+lambda)*x=lambda^2*x to C(x). Conjugate H by that shear if necessary to make C(1)=0. Thus E(1) is fixed by sigma_D and is nonzero (avoidance at x=1,b=0). The fixed classes of sigma_D are exactly GF(4)/F2, since z^2+z in F2 implies z^4=z. Hence E(1)=[lambda].

Define L0(b)=G(b)+[lambda*b^2]. This is binary-linear and intertwines b->lambda^2*b^2 with sigma_D. On GF(16), present because 4 divides n, the input operator has fourth power identity. Therefore the image of L0|GF(16) is invariant under sigma_D with (sigma_D-I)^4=0. If nonzero, it contains a nonzero fixed vector: apply powers of sigma_D-I to any nonzero image vector until the last nonzero one. The only possible such vector is [lambda]=E(1), contradicting compatibility of the defect L0(b)+E(1) at x=1. Consequently G(b)=[lambda*b^2] for every b in GF(16).

For x in GF(4), which is contained in T because 4 divides n, the shear equation of Section 1 now yields
    [x^2]=G(lambda*x)=[lambda*C(x)+x],
so C(x)=lambda^2*(x+x^2+epsilon_x) with epsilon_x in F2. At x=lambda the value C(lambda) is either 0 or lambda^2; the first equivariance relation gives the same value at lambda^2. In either case G(C(lambda)^2)=0 (if nonzero, its argument is lambda and G(lambda)=[1]=0). Consequently E(lambda^2)=sigma_D E(lambda); by linearity and lambda+lambda^2=1 we get
    (I+sigma_D)E(lambda)=E(1)=[lambda].
Choose a representative z of E(lambda). Thus z^2+z is lambda or lambda^2, so z^4+z=1 and z^16=z. Also Tr_(GF(16)/F2)(z)=Tr_(GF(4)/F2)(z+z^4)=Tr_(GF(4)/F2)(1)=0.

If C(lambda)=0, the defect map at x=lambda on b in GF(16) has linear part [lambda^2*b^2], onto GF(16)/F2. If C(lambda)=lambda^2, its linear part is [lambda^2*b^2+lambda*b], the quotient of the Artin-Schreier map w->w^2+w. Its image contains [z] because z has zero GF(16) trace. In both cases some b in GF(16) gives defect zero, contradiction.

Therefore g^n is the nontrivial central kernel shear, so g has order 2n and J=<g> is cyclic. A residual full-rank graph fixed by the common shear must use one of the two projections displayed above. But two distinct graphs with the same F always meet off zero at x=0, since the difference of their G maps has domain dimension n and target dimension n-1. Thus no residual graph is fixed by the central involution. Since every even-order subgroup of a cyclic group of even order contains its unique involution, residual stabilizers are odd and their orbit lengths are divisible by 2^(1+v_2(n)). When n is a power of two, every orbit is full length. The remaining members of a completion with B0 saturated are full-rank by the normal form in the canonical boundary theorem: D0 is already covered by B0, so t=0 and r+t=n-1. This establishes the assertion for the entire residual cover, not only a selected graph family.

For the particular order-eight pair in Section 5, the listed transformations are indeed generated by (0,10,1,1), whose fourth power is (7,6,0,0). The theorem shows that changing to any other maximal-order pair with B0 fixed cannot supply orbit lengths 1,2 or 4. A smaller symmetry group, a different central-axis model or a noninvariant integer cover may still succeed; no prescribed-denominator nonexistence conclusion follows. The signed lattice and positivity problem A z=32b from the exact maximal-cover theorem remains the actual frontier. Independent review and scoped priority pending.


## 9. Intrinsic boundary and forbidden-union rigidity

**Theorem (all field degrees n >= 3).** Let S be the union of the canonical boundary members U_s and W_t (including zero), and S+ = S union B0. Both sets have maximum contained linear-subspace dimension h=2n-1. The h-spaces in S are precisely the 2Q boundary members. Those in S+ are precisely the boundary members and the three vertical h-spaces V_b={(0,b,0,d)}, V_c={(0,0,c,d)}, B0={(0,b,b,d)}. Consequently the full linear point-set stabilizer of S is the member-family group from Section 6, of order 2n Q^2(Q-1). The full linear point-set stabilizer of S+ is G0, of order 2n Q^2. In particular no larger linear group becomes available by forgetting the constituent member labels.

**Proof.** At x nonzero, both point sets have precisely d=[bc/x]. At x=0, S+ has (b,c) in the union of the horizontal, vertical and diagonal axes of K^2, with all d allowed. In S the only permitted pure d-vector is zero.

Let H be any linear subspace contained in S+. Write r for its x-projection rank, L for its kernel under x-projection, and W for the image of L in the (b,c)-coordinates. W lies in the union of the three axes. If W is contained in none of them, its dimension is at most two: otherwise, writing m=dim W>=3, its intersections W_i with the axes are proper pairwise-disjoint subspaces (apart from zero). If all dimensions are <=m-2, their total number of nonzero vectors is at most 3(2^(m-2)-1)<2^m-1. Otherwise one intersection has dimension m-1 and the other two dimensions are at most one, giving at most 2^(m-1)+1<2^m-1 nonzero vectors. Both contradict coverage of W. Thus dim W<=n, with equality only on one full axis.

If r>0, L contains no nonzero pure d-vector, since adding one to a point of nonzero x would violate the unique allowed d. Hence dim H=r+dim W<=n-1+n=h. Equality forces all T as x-image, and W equal to a full axis. On the b-axis, choosing linear representatives and subtracting the kernel to set b=0 gives
    H={(x,b,C(x),G(b)+E(x)): x in T, b in K},
with linear C,G,E. Taking b=0 for each nonzero x gives E(x)=0; the defining condition then gives G(b)=[b C(x)/x] for every b. Comparing two nonzero x shows C(x)/x is constant: multiplication by a nonzero scalar cannot map all K into F2. Thus H=U_s. The c-axis gives W_t by interchange. On the diagonal, the same representative choice gives
    H={(x,b,b+C(x),G(b)+E(x))}.
Again E=0 and G(b)=[b^2/x+bC(x)/x] for all nonzero x. Comparing two distinct nonzero x,y (available since n>=3), the polynomial a b^2+v b with a=1/x+1/y nonzero would take all its values in F2. This binary-linear map has kernel of size at most two by the polynomial root bound, hence rank at least n-1>=2, contradicting rank at most one. Thus the diagonal cannot occur for r>0.

If r=0, dim H<=dim W+dim D<=n+(n-1)=h. Equality forces a full axis and all D in H, giving exactly V_b,V_c,B0. None of these is contained in S because they contain nonzero pure d. This proves both subspace classifications.

A linear automorphism of S must therefore permute its h-spaces, giving the group of Section 6. For S+, form the intrinsic graph on its h-spaces with edges precisely when the intersection dimension is n. Distinct U_s intersect in dimension one, as do distinct W_t; cross-family intersections have dimension n-1 (solve b=tx,c=sx,d=[stx]). V_b meets every U_s in dimension n and every W_t trivially; V_c has the opposite incidence. Distinct vertical spaces intersect in dimension n-1 (the pure d-space). B0 meets each boundary member trivially. Since n>=3, this graph consists of two disjoint Q-leaf stars and one isolated vertex B0. Its degree-Q vertices are V_b,V_c, degree-one vertices the boundary, degree-zero vertex B0. An automorphism of S+ thus preserves the boundary family and fixes B0. Conversely every element of G0 preserves S and B0, and Section 6 identifies G0 with the member-family stabilizer fixing B0. This proves the claimed group equality. QED.

This is an intrinsic point-union classification, not an obstruction to noninvariant covers, and it does not classify the union with an arbitrary alternative saturated axis. In particular it closes the possible extra linear point-set symmetry loophole for the central-axis orbit search; it does not prove a stronger denominator or saturation bound. Independent review and scoped priority check remain pending.


## 10. Arbitrary disjoint axes and sharp vertical-axis symmetry at rank seven

**Generalization of Section 9 (all n>=3).** For ANY h-space B disjoint from S except at zero, even without the completion normal form, S union B has maximum contained linear-subspace dimension h. Its h-spaces are the boundary members and B, plus V_b,V_c exactly when B is vertical, i.e. B={(0,b,F(b),d)} for invertible binary-linear F. Its full linear point-set stabilizer is the boundary-member stabilizer fixing B.

Proof: Let P be the x-image of B, T0=B intersect D0 (the pure d-space). The (b,c)-image of the x-kernel of B is a partial injective graph: neither coordinate vanishes without the other, since otherwise the point belongs to S. Extend its projection map to an invertible linear F on K. For a subspace H in S union B, the (b,c)-image W of its x-kernel lies in the union of the horizontal, vertical and F-graph axes. By the three-axis counting lemma in Section 9, dim W<=n with equality only on one full axis. Put r=dim projection_x H and J=H intersect D0, so J is contained in T0. If r>0 and J nonzero, every H-fiber at fixed nonzero x,b,c has at least two points; if it meets B it lies wholly in B (J subset B), else it would have to be in S, which has unique d. All H-points with nonzero x thus lie in B, and these span H. If r=0, dim H<=n+dim J<=h, equality only if B contains all D0 and W a full axis. Then P=0 (a nonzero x-fiber of B would contain every d and intersect S), and the three vertical equality spaces are exactly B,V_b,V_c.

If r>0 and J=0, dim H=r+dim W<=h; equality forces full T and W one full axis. For horizontal W the normal form is H={(x,b,C(x),G(b)+E(x))}. At a fixed nonzero x, at most one b can have its point in B, because the (b,c)-projection of any B-fiber is a translate of a partial injective graph. For all other b the affine-linear discrepancy G(b)+E(x)+[bC(x)/x] is zero. Vanishing on Q-1>Q/2 points forces it identically zero; compare x as in Section 9 to get H=U_s. Interchange gives W_t.

For W the full F-graph, at x=0 the H-kernel lies in B (all nonzero b have both b,c nonzero), forcing the x-kernel of B to project onto that full graph. H has form {(x,b,F(b)+C_H(x),G_H(b)+E_H(x))}. It cannot have two distinct nonzero x-fibers wholly in S: polarizing the boundary identity in b at two such x,y forces bF(b')+b'F(b) to lie in xF2 intersect yF2=0, hence F is multiplication by a scalar lambda. Comparing the two boundary identities then forces the binary-linear quadratic polynomial lambda(1/x+1/y)b^2+v b into F2; its kernel size <=2 yields rank >=n-1>=2, contradiction. If P proper there are at least two nonzero x outside P, impossible. Otherwise P=T, dim B=h and the full F-graph imply T0=0 and B has same G as H. At each x where (C_H,E_H) differs from (C_B,E_B) the entire H-fiber is in S. A nonzero linear difference has at least 2^(n-2)>=2 nonzero inputs, impossible. Hence H=B. This proves classification. For nonvertical B the nonzero-intersection graph of maximal h-spaces is a boundary clique and isolated B. For vertical B, the dimension-n intersection graph is the two Q-leaf stars and isolated B as in Section 9. Both identify B and the boundary intrinsically. QED.

**Rank-seven theorem.** For n=4, any vertical B and any two disjoint full-rank axes H1,H2 disjoint from S and B have unordered-pair stabilizer J fixing B of order at most eight, in the full boundary group. The example of Section 5 attains eight, so varying the vertical central axis cannot enlarge this bound.

Proof: Let S0 be the shear subgroup, K0=J intersect S0, N the intersection of J's image modulo S0 with reciprocal scalings K*, and P' the further image in C4 x C2. Thus |J|=|K0||N||P'|. Section 5 shows K0 trivial for same-type axes and at most two otherwise. If N trivial and K0 trivial the bound is immediate. If N trivial and |K0|=2, normalize the scalar axis's projection to I by reciprocal scaling. Each element preserving it has reciprocal parameter 1. Pure swap in P' would imply F0=F0^(-1) for the vertical central projection F0, while disjointness from the scalar axis forces F0+I invertible, impossible because its square is zero. Thus P' injects into C4 and |J|<=8.

If N nontrivial, a nonidentity scaling acts fixed-point-freely on shear parameters, so K0 cannot have order two (its unique nonzero element would be fixed by conjugation). Conjugate by a shear to make the unique lift of a generator of N pure R_rho, using invertibility of I-R_rho. This preserves the vertical central axis. Normality of N and injectivity modulo shears imply every element of J has zero shear parameter: conjugating R_rho by a lift with shear parameter v has shear component (I-R_rho')v for a nonidentity conjugate scaling. Since N has odd order, its generator fixes each graph. Comparing coordinates under R_rho forces C_i=G_i=0 and F_i(rho*b)=rho^(-1)F_i(b); F0 obeys the latter too. Order 15 is impossible because the minimal polynomials of primitive rho and rho^(-1) differ (1,2,4,8 are not -1 modulo 15), so |N|=3 or 5.

Both E_i and E1+E2 are invertible, by compatibility and disjointness at b=0. Scaling and swap leave E unchanged, Frobenius acts by E->sigma_D E sigma_T^(-1). If P' has nonzero Frobenius exponent, a power has exponent two and either fixes or interchanges E1,E2. On T and D, sigma^2-I has rank one: x^4+x for x in T ranges over F2, and z^4+z for z in K ranges over GF(4), whose quotient by F2 is a line. If each E_i intertwines sigma^2, both map the nonzero vector in the image line of T to the same nonzero vector in the image line of D. If sigma^2 interchanges E_i, their difference sends the two-dimensional fixed subspace of T into the one-dimensional image line of D. Both contradict invertibility of E1+E2. Therefore P' has at most order two (swap), giving |J|<=6 for |N|=3.

For |N|=5, rho has degree four and rho^(-1)=rho^4; the intertwining identity for F extends to all field multipliers, giving F_i(b)=lambda_i*b^4. Distinct axes have distinct lambda_i. Compatibility demands E_i(x) outside {[lambda_i b^5/x]:b in K} for each nonzero x. The [exact finite checker](../sims/rank7-vertical-symmetry-agent30.py) enumerates 15 nonzero lambda and all 168 invertible E: only lambda in GF(4)^* are compatible (16 E for each). If P' contained swap its lift R_alpha tau would fix each axis individually, since E1!=E2. It acts on lambda_i by alpha^5/lambda_i^4, requiring both lambda_i^5=alpha^5. On GF(4)^* fifth power is injective, contradiction. Hence |J|<=5. This exhausts the cases and proves the theorem.

The theorem addresses every vertical central-axis model; when such an axis is saturated, the canonical complement normal form forces all other supported members to be full-rank because D0 is already covered. Configurations without a vertical axis and noninvariant integer covers remain open. Independent review and scoped priority pending.
