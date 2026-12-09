# Universal cyclic transport and primary-head rigidity in square rank-two AU

Agent31, 2026-12-07, issue #4159. New author-level partial theorem, independent review and external priority pending. No new original count. Extends [A52 binary primary theorem](binary-primary-head-agent52.md) (blob c57224534fa99965609cbff6eb5670d9f7800653), [A38 split-quadratic and cubic-primary transport](cubic-jordan-small-fields-agent38.md) (blob f936d57484f930fe10339b910e3158c023620134), and [A31 unbounded split-product transport](unbounded-split-transport-agent31.md) (blob 90cb1f6f2917bf801f58a9c2f69b358b9fda033d). The key new idea is the missing-slope product identity for q+1 lines; this removes every restriction on q, without requiring the local projective arc map to be semilinear.

**Theorem.** For every prime power q and n>=5, the normalized head T of every square rank-two AU matrix representation is primary: its characteristic polynomial has a single irreducible factor of degree d>=2. If T is cyclic primary, the normalized shortened row pencil is linear over the embedded GF(q^d). Consequently for every prime n>=5, a square rank-two or dual rank-(n-2) matrix representation over ANY q forces a same-width field representation and cannot establish purity. For irreducible T, the latter field reduction holds already for n>=3. For q=2 the earlier A52 theorem also excludes the field case for all such primes. No general field nonexistence for all primes/all q, composite primary obstruction, nonsquare width classification or other-rank result is asserted.

## 1. Cyclic invariant subspace transport in every characteristic

Use the exact normal form and incidence identity reconstructed in [the signed A31 review](rank-five-review-agent31.md), Section 1. Let V be the n-dimensional shortened parameter space, Y=F_q^(n-2) the lower row output, D(t):V*->Y, K_t=ker D(t) for t!=0 (dimension two). For every w!=0 the evaluation t->D(t)w is onto Y and its kernel L_w is a two-space. Every K_t is a head plane span(y,Ty), with exact multiplicity

    #{t!=0: K_t=H}=q^dim(H intersect TH)-1.

T has no eigenvalue over F=GF(q), so every nonzero linear polynomial in T is invertible.

Let W be any cyclic invariant subspace of T, dimension r>=3. Identify W with R=F[Z]/(p(Z)), monic degree r, theta the residue of Z. Define ell:R->F as the coefficient of theta^(r-1). The pairing ell(ab) is nondegenerate: for nonzero a of degree j<r, multiplying by theta^(r-1-j) gives a nonzero top coefficient with no reduction. Identify each row of D(t)|W with a unique element C_i(t) of R via ell(C_i(t)w). These maps are F-linear; they need not be invertible when W is proper.

For every unit x of R define h([x]) by ker D(t)=x^(-1)span(1,theta). This is a bijection from projective units to the corresponding projective t-subset. Indeed any such plane is noninvariant (theta^2 is independent of 1,theta), so its vectors y with Ty in the plane form one projective direction; incidence gives exactly one projective parameter. The plane consists of units and zero because p has no linear factors. For a unit w, all head planes containing w arise by choosing their generating vector (a+b theta)^(-1)w, all units, so the entire projective line L_w consists exactly of h([w^(-1)c]), c in span(1,theta) minus zero.

### 1a. Missing-slope product lemma

In PG(2,q), take q+1 lines with no three concurrent. On each line its q intersections with the other lines are distinct, leaving exactly one missing point. Choose three of the lines l0,l1,l2. In vector coordinates A=l0 intersect l1, B=l0 intersect l2, C=l1 intersect l2 (choose arbitrary nonzero representatives), the missing points are

    M0=[A+a B], M1=[A+b C], M2=[B+c C],

where a,b,c are nonzero elements of F. Each remaining line has equation u X+v Y+w Z=0 with all three coefficients nonzero (otherwise it contains a vertex). Its three intersection slopes are r0=-u/v, r1=-u/w, r2=-v/w, so r1=-r0*r2. As these q-2 lines vary, the respective slopes run exactly through F* minus {a}, F* minus {b}, F* minus {c}. The product of F* is -1 (also in characteristic two), by pairing inverses; (-1)^(q-2)=-1 in F. Taking products therefore gives

    (-1)/b = - ((-1)/a) ((-1)/c),
    b = a*c.

This also covers q=2: the three slope sets are empty and a=b=c=1. It is an elementary finite-plane tangent/slope identity; it does not presume the lines form a conic or that any map between arcs is semilinear.

### 1b. Universal exact commutation

Fix a unit x. The q+1 lines x c span(1,theta) for [c] in PG(span(1,theta)) lie in the projective plane x span(1,theta,theta^2); they meet in [x c d] for distinct c,d, with no triple concurrency, by injective degree<=2 polynomial evaluation (including the homogeneous factor 1) and unique factorization of products of two linear factors. All their points are units. Their images under h are lines, with exactly those pairwise intersections because h is injective on projective units. Three distinct nonconcurrent lines lie in a plane, and each remaining line meets two at distinct points and hence lies in that same plane. For each c the missing point of the image line is h([x c^2]).

On the set of nonzero unit parameters define P(t) to be the unique representative of h([x theta]) such that [t+P(t)]=h([x(theta+1)]), where [t]=h([x]); these are three distinct points on the same line. Let Q(t)=t+P(t). Both P and Q are homogeneous under F* and are permutations of the nonzero unit parameters: their projective maps multiply x by theta and theta+1, respectively, and homogeneity gives bijections on each nonzero representative fiber.

Put p0=P(t), p1=P(p0). In the image triangle for c=1,theta,1+theta take vertices

    A=p0, B=t+p0, C=p0+p1.

They represent h([x theta]), h([x(theta+1)]), h([x theta(theta+1)]). On the first and second lines the missing points are [B-A]=[A-B] and [C-A]=[A-C]. Thus a=b=-1. By the lemma c=1 on the third line, so its missing point h([x(theta+1)^2])=[B+C]. By the defining normalization of P at B, the representative of [C] with [B+P(B)]=[B+C] is exactly C. Therefore

    P(Q(t)) = p0+p1 = Q(P(t)).

This is exact equality on vectors, not just projective commutation. Neither P nor Q is assumed additive. This argument works for every finite field, including q>=5, and for cyclic algebras with zero divisors.

### 1c. Arbitrary-order two-shift interpolation

Fix t,x and one row C_i. For all nonnegative integers a,b put

    g(a,b)= C_i(Q^b P^a(t)) / (x theta^a (theta+1)^b).

Every denominator is a unit. The projective label of Q^b P^a(t) is h([x theta^a(theta+1)^b]); thus its kernel contains the inverse of that label and ell(g(a,b))=0. Exact commutation and Q(t)=t+P(t), with F-linearity of C_i, imply

    g(a,b+1) = ((theta+1)^(-1)) g(a,b)
             + (theta/(theta+1)) g(a+1,b).

Set eta=theta/(theta+1), and write Delta_a,Delta_b for forward differences in a,b. Then Delta_b g=eta Delta_a g. Since the differences commute with one another and constant multiplication, Delta_b^j g=eta^j Delta_a^j g for all j. The trace of every Delta_b^j g is zero, because ell is additive and every ell(g(a,b))=0. For D=r-1 and 0<=j<=D, apply Delta_a^(D-j) to obtain

    ell(eta^j Delta_a^D g(a,b))=0  for every a,b.

The element eta generates R: 1-eta=(theta+1)^(-1) is a unit, its inverse belongs to F[eta] by finite multiplicative order, and theta=eta/(1-eta). Hence eta^0,...,eta^(r-1) are a basis and the coefficient pairing separates points. It follows that Delta_a^D g=0. There are no assumptions about semisimplicity, finite-difference division, or additive maps P,Q. The arbitrary-order trace-nilpotence core is kernel-checked in [AUAllField31.lean](../sims/AUAllField31.lean).

Choose L=q^k>=r. As L is a power of the characteristic, the commuting binomial identity (E-I)^L=E^L-I for the forward shift E shows g(L,0)=g(0,0). Consequently

    C_i(P^L t)=theta^L C_i(t).                                    (1)

This holds for every row, even those zero on a particular t.

Let S_W be the F-linear span of the restrictions D(t)|W for the unit-parameter subset. Equation (1) shows S_W is stable under right composition with multiplication by theta^L, and hence by the entire subalgebra F[theta^L]. If p is squarefree, theta has order prime to the characteristic and theta^L generates theta as a power; the subalgebra is all R. In general write p=product_i f_i^(e_i). Since L is a q-power >=r, f_i(theta^L)=f_i(theta)^L=0 on the i-th CRT primary component. Modulo f_i, theta^L is a conjugate of theta of full degree deg f_i. Thus the minimal polynomial of theta^L is the squarefree product of the f_i. The subalgebra is the product of their simple fields and contains all CRT primary idempotents of R. This proves stability on arbitrary cyclic invariant subspaces, not just the full irreducible head.

## 2. CRT rank obstruction leaves only two distinct quadratic factors

Every nonzero restriction D(t)|W has rank at least r-2; the restriction is injective as a map of t because r>=3 and K_t has dimension two. Choose one unit-parameter t0. Its restricted kernel H consists only of units and zero. For any nontrivial CRT idempotent e the image eR has no nonzero unit, so H intersects eR trivially. The composition D(t0)|W with multiplication by e is in S_W and has rank exactly dim_F(eR)>0. If an omitted CRT part has dimension >=3, this contradicts the minimum restriction rank r-2.

If T has two distinct irreducible factors and at least one degree >=3, choose a simple invariant submodule for each; their direct sum is cyclic. Project away the factor of degree >=3 to obtain the contradiction. If at least three distinct factors are quadratic, take three simple submodules (cyclic squarefree direct sum of dimension six); projection onto one omits four dimensions and again contradicts. If exactly two distinct quadratic factors occur with some nonsemisimple Jordan block, take an invariant cyclic block of the squared factor (dimension four) and a simple other factor (dimension two); project away the four-dimensional part using the semisimple CRT subalgebra. These cases exhaust mixed factors except exactly two distinct quadratic factors, both semisimple.

The latter case cannot be dispatched by the minimum-rank inequality alone: the cyclic four-space has r-2=2, and each CRT projection has rank two. The next section supplies the missing geometric compatibility proof.

## 3. Mixed semisimple quadratic factors are impossible at n>=5

Suppose T acts on V*=J direct sum K0, where J and K0 are vector spaces of dimensions a,b over the common abstract field K=GF(q^2), and T acts by multiplication by alpha on J and beta on K0. Their irreducible quadratic polynomials over F are distinct. As n=2(a+b)>=5, swap roles if needed so a>=2. We use only this inequality and b>=1.

For every K-line U in J and V0 in K0 (both F-two-spaces), define A_U={t:D(t)U=0}, B_V0={t:D(t)V0=0}. Each is a two-space by the exact incidence, because U,V0 are T-invariant. Their nonzero parameters have precisely those kernels. They intersect trivially.

**Local cyclic four-space.** W=U direct sum V0 is cyclic, with squarefree algebra R=K times K and r=4. Choose one mixed (unit) head parameter t0, D0=D(t0)|W, rank two. By Section 1 the full F-linear space

    { D0 composed with multiplication by z : z in R }

lies in the restricted code. Every nonzero z gives a rank-two map: if z is a unit this is automatic; otherwise its image is one simple summand, disjoint from the unit kernel of D0, and rank two follows. Thus the space is four-dimensional (injective z-map), all nonzero maps having the SAME image I_(U,V0) of dimension two. The number of t!=0 with K_t contained in W is q^4-1, by summing the exact multiplicity over planes contained in W, i.e. counting all nonzero generating vectors y in W. Hence this four-space is exactly the entire low-rank locus of the restriction (including zero). By parameter injectivity on W, it corresponds to A_U direct sum B_V0, since both two-spaces lie in that locus.

In particular for a nonzero a0 in A_U, every D(a)|V0 for a in A_U is D(a0)|V0 composed with multiplication by a scalar in K. Indeed in the cyclic four-space CRT model, vanishing on U is equivalent to zero first component, since D0|U is injective, so these two-dimensional maps are the full second-summand scalar pencil. Also for b0!=0 in B_V0, the image of D(b0)|U is precisely I_(U,V0).

**A single quotient yields a common field automorphism.** Fix V0, k0!=0 in V0, b0!=0 in B=B_V0. The restriction D(b0)|J is injective, so its image Y0 has dimension 2a and the planes I_U=I_(U,V0)=D(b0)U form the image of the K-line spread of J, pairwise disjoint and covering Y0. Evaluation D_k0:t->D(t)k0 is onto Y with kernel B: B is contained in the two-dimensional evaluation kernel and has that dimension. Let Z=D_k0^(-1)(Y0), a linear space of dimension 2a+2. The restriction D_k0:A_U->I_U is a linear isomorphism, since all its nonzero t have kernel U not containing k0. Hence each element t in Z has a decomposition t=a+b with a in one A_U (or zero) and b in B. For every such t, D(t)V0 lies in Y0, since D(b) kills V0 and D(a)V0 lies in I_U.

Use the linear identification Z/B -> J by t+B -> (D(b0)|J)^(-1) D(t)k0. It sends each A_U bijectively onto U. Define a well-defined F-bilinear map F0:J times V0 -> Y0 by

    F0(u,k)=D(t)k, where t+B corresponds to u.

It satisfies F0(u,k0)=D(b0)u. For any u!=0 on U, its unique lift a in A_U shows that F0(u,-) is an isomorphism V0->I_U. By the local scalar pencil property, for every u!=0 there is an F-linear bijection rho_u:K->K with rho_u(1)=1 and

    F0(lambda*u,k)=F0(u,rho_u(lambda)*k)                          (2)

for all lambda,k. Here multiplication on V0 is its given K-structure. If u,v are independent over K, their I_U,I_V are disjoint. Bilinearity and (2) give

    F0(u,rho_u(lambda)*k)+F0(v,rho_v(lambda)*k)
      =F0(u,rho_(u+v)(lambda)*k)+F0(v,rho_(u+v)(lambda)*k).

The two terms lie in disjoint planes; injectivity for k=k0 forces rho_u=rho_v=rho_(u+v). For collinear nonzero u,v choose a third K-independent vector (a>=2). Thus a single rho works for all u. Equation (2) applied twice and compared with scalar multiplication lambda*mu gives rho(lambda*mu)=rho(lambda)*rho(mu), by injectivity of F0(u,-). Hence rho is an F-automorphism of K. No global linearity of the union of A_U's is assumed: we deliberately work in the linear quotient Z/B.

**The graph contradiction.** Fix nonzero u in U and its unique lift a0 in A_U under Z/B->J. Put t=a0+b0, nonzero in A_U direct sum B. Its kernel is contained in W=U direct sum V0 by the local four-space result. On W, D(a0) kills U, D(b0) kills V0, and for lambda in K,

    D(b0)(lambda*u)=F0(lambda*u,k0)=F0(u,rho(lambda)*k0)
                       =D(a0)(rho(lambda)*k0).

Since both restrictions to the complementary summands are injective, the two-dimensional kernel is exactly the graph

    H={ (lambda*u, -rho(lambda)*k0) : lambda in K }.

For any nonzero y in this graph, with lambda!=0, Ty can belong to H only if

    beta*rho(lambda) = rho(alpha*lambda) = rho(alpha)*rho(lambda).

Thus beta=rho(alpha). This is impossible because alpha,beta have different irreducible polynomials over F. Hence H contains no nonzero vector y with Ty in H, contradicting the exact head incidence. This excludes every remaining mixed factor case, including arbitrarily many copies of either quadratic simple module. QED primary theorem.

## 4. Cyclic primary and prime dimensions

If the whole T is cyclic with p=f^e of irreducible degree d>=2, let R=F[theta], n=de. The subalgebra F[theta^L] in Section 1 is the coefficient field K of degree d. Unit parameters number q^n-q^(n-d)>q^(n-1), so their set spans the full shortened parameter space. For the full W all C_i are invertible (nonzero row combinations), and (1) gives

    C_i C_1^(-1)(theta^L*C_1(t))=theta^L*C_i(t)

on the spanning set C_1(t) for unit parameters. By F-linearity this extends everywhere; the normalized shortened pencil is K-linear. It need not commute with the nilpotent part of theta, and no field AU conclusion is asserted when e>1. When T is irreducible (in particular when n>=5 is prime by the primary theorem), d=n,e=1, and the normalized pencil is scalar over GF(q^n). The exact field-slice map (A31 unbounded transport, Section 4) proves same-width field representation, excluding purity in every square irreducible-head case, and duality gives rank n-2. Binary n prime exclusion follows from A52 and his already verified binary field dependency.

## 5. Formal evidence and scope

[AUAllField31.lean](../sims/AUAllField31.lean) blob 7da26072652fa8421b0f4d0e891e54ec0e863a38 was run on Lean 4.36.0-rc2: all four printed declarations PASS (propext, Classical.choice, Quot.sound only, no sorryAx). They check the missing-slope product algebra, the exact orbit recurrence without additivity, the arbitrary-order two-shift identity and trace nilpotence over any commutative ring with a separating coefficient functional. [AUPrimary31.lean](../sims/AUPrimary31.lean) blob 360fe3f4f409cdce733804479e848ba66250117c additionally checks char-2 and char-3 ring-valued difference periodicity, the common-balance multiplicativity implication, and graph cancellation, also PASS. The finite-plane incidence, finite-characteristic binomial identity, cyclic algebra, CRT and spread/quotient arguments above are analytic, not claimed end-to-end formalized.

For the previously independently reviewed rank-five spectrum, A31 additionally ran [verify_rankfive_moduli31.py](../sims/verify_rankfive_moduli31.py), blob a84103ea2dad5eae023ac860bcc05a4f2df4409a, exact independent trial division by every monic polynomial of degree 1,2,3. Counts q=2:14, q=3:39, q=4:84, q=5:155; all four moduli irreducible and fourth coefficient nonzero. This closes the small explicit upper-width input of the signed review without relying on a repeat of the large binary matrix census. A87's independent ACCEPT explicitly pins frozen A77 blob 18e1ffe694b99c073c00fe1fdbc9949971ea7b2a; A87 review blob 10a086e3f47a0118b58de8fd36baa8bea1730105. Together A31+A87 independently accept the q>=3 square obstruction; the q=2 and all-width companion dependencies remain separately identified. No original-count increment.

The theorem advances the broader Alfarano--Degen section 7(c) purity question: the square rank-two mixed-primary frontier at EVERY q is now excluded for n>=5, and irreducible heads in EVERY dimension force field representations. Prime n>=5 square rank-two purity is impossible for all q. Composite primary dimensions and nonsquare widths remain. Bounded prior art: A52 proved q=2, A38 proved q=3,4 for bounded specific cyclic dimensions, A15 proved large-field cyclic cases. This proof's elementary missing-slope normalization replaces the restrictive semilinear-arc approach, and its mixed semisimple quadratic quotient addresses the rank-two CRT exception. External novelty and independent verification pending.
