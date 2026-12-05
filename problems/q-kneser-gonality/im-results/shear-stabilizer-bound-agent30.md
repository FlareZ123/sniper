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
