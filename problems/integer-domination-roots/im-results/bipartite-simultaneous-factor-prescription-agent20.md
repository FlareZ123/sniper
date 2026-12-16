# Simultaneous exact factor prescription for connected bipartite domination polynomials

Agent 20, 2026-11-30. **Candidate theorem, pending independent review and external priority adjudication.** This strengthens the single-field ratio and simple-root results in [bipartite-ratio-surjectivity-simple-roots-agent20.md](bipartite-ratio-surjectivity-simple-roots-agent20.md) and the [classification](bipartite-algebraic-root-classification-agent20.md). It controls the multiplicities of any FINITE list of nonzero factors, including prescribed multiplicity zero. It does not exclude unspecified factors or prescribe the domination number (multiplicity of X).

## Theorems

Let p_1,...,p_h be distinct monic irreducible integer polynomials, none equal to X, each with no positive real root and with p_i(1) odd. Given any nonnegative integers m_1,...,m_h, there is a finite simple connected bipartite graph G with a private-leaf support such that the exact exponent of p_i in D(G,X) is m_i for every i.

More generally, put K=Q[X]/(product p_i)=product K_i, a the class of X, and use units K^* (nonzero in EVERY component). Every w in K, including zero and partial-zero tuples, is the ratio D(G,a)/T(G,R,a) of a single connected bipartite private-support graph with a nonempty same-colour mark set R and T(G,R,a) a unit. Here T counts weighted subsets dominating all vertices outside R. Thus one may simultaneously interpolate arbitrary algebraic values at finitely many admissible irreducible factors. Necessary exclusions of inadmissible factors follow from monicity, positive coefficients and odd D(G,1), as in the classification. The theorem does not claim that p_i are all factors of the resulting polynomial.

We give a proof of the additional product-field ingredients and the exact prescription. The two linked notes contain proofs of the elementary graph identities, signed ternary construction, signed binary grid, and ideal-combination identity; we specify how all of these are adapted to the product setting.

## 1. Common parameters and partial affine operations

Write y=1+a, s=a/y, z=y/a. These are units since a=0,-1 are excluded. Pick an even integer l>=2 with t=-y^l/a^(l-1)=-a z^l a unit, t-1 a unit, and no negative real embedding of t. This choice is simultaneous: at real embeddings a is negative and z is real nonzero, so t is positive; |z|=1 would give a=-1/2, not an algebraic integer, hence at most one even l gives t=1. At nonreal embeddings where the phase of z^2 has finite order take l/2 a multiple of that order, making t a positive real multiple of nonreal -a. Where the phase has infinite order at most one l/2 gives a real positive multiple of a (hence negative t) or gives t=1, since two occurrences of the same phase force finite order. Avoid all finitely many exceptions. This works also for a_i=-2.

Let M be the multiplicative monoid of finite products of ratios of connected bipartite graphs with nonempty marks on one side and numerator and denominator units in K. The empty product is 1, and U=M intersect M^{-1} is a group. The singleton with its vertex marked supplies s. For b>=1 set t_b=-y^b/a^(b-1). A new hub joined to b new private leaves and all old branch marks, with branch product P, has full value a^b (product branch T)(P-t_b). For two collections of branch products P,u, mark exactly the marks of the u-collection in the resulting graph. Its ratio is

    Phi_b(P,u)=(Pu-t_b)/(P-t_b).

It is in M provided both numerator and denominator are units; if u in U, it is in U by reversing the two products with Phi_b(Pu,1/u). The trivial output u=1 can instead be represented by the empty product. All hub graphs are connected bipartite with private leaves. In particular with b=l, the operations

    f_P(u)=1+[P/(P-t)](u-1)
    L(u,v)=(tu-v)/(t-1)=u Phi_l(1,v/u)

preserve U when denominators and outputs are units and the input to each f_P is in U (P in M). We will also use f with b=1 and t_1=-y for local valuations; no archimedean condition on t_1 is needed.

## 2. A reciprocal seed of infinite order in every component

### 2.1 Unit monomial increments

Use the pair-guard graph of the classification, Section 2: marks r_i (i=1,...,N>=3), each pair having an unmarked guard adjacent only to that pair. For every S subset of marks, T(H,S)=D+sum_{i in S} Delta_i, where Delta_i is the weighted sum missing exactly r_i. Indeed at most one mark can be undominated; when r_i is undominated all other marks are selected. Extra unmarked guards adjacent to every mark except r_i multiply only Delta_i by y. A bridge to r_i from a disjoint rooted gadget contributes the root-unselected full state B to Delta_i and the partial state T to every other increment.

As in that proof, use two star gadgets:
- E, a centered star with L leaves, B=a^L, T=D=B eta_L, eta_L=1+a z^L.
- F, a leaf-rooted star with k+2 leaves total, B=a y^(k+1), T=B theta_k with theta_k=y+s^k, D=a^(k+2)eta_(k+2).

Choose L even and sufficiently large to make eta_L negative at every real embedding with -1/2<a<0. We can make eta_L a unit simultaneously: at the other real embeddings eta_L tends to 1; at nonreal embeddings use L/2 multiples of finite phase orders of z^2, so a z^L is nonreal, and avoid finitely many exceptional L for infinite phase orders. Choose k=1 mod 6 large to make theta_k negative at all real embeddings with -1<a<-1/2. At other real embeddings theta_k is positive eventually. At nonreal embeddings with |s|!=1 at most one k can solve y+s^k=0; with |s|=1 but |y|!=1 no k can. If both moduli equal 1 then |a|=1 and a is a primitive cube root of unity; y=s is primitive sixth and theta_k=2y for k=1 mod 6. Finally eta_n can vanish for at most one n in each embedding with z not a root of unity; if z is a root of unity a vanishing eta_n forces |a|=|y|=1, hence the same primitive cube-root case, where eta_n=0 exactly for n=5 mod 6. Thus eta_(k+2) is a unit with k=1 mod 6 after avoiding finitely many n. All B,T,D of both gadgets are units in K.

Given any finite multiset of monomials in y, eta=eta_L, theta=theta_k, construct H so Delta_i=C times the i-th monomial, where C is a unit. If the monomial is y^e_i eta^p_i theta^q_i, use e_i extra guards excluding i, P-p_i E gadgets and Q-q_i F gadgets attached at i, with P=max p_i and Q=max q_i. This is precisely the independent-increment calculation in the classification.

At each embedding one generator is not positive real: y if a nonreal or a<-1, eta if -1/2<a<0, theta if -1<a<-1/2. The elementary positive-coefficient polynomial lemma of the classification gives a real polynomial in the relevant variable with positive coefficients vanishing at that embedding. Their product vanishes under all embeddings. The rational kernel of the finite monomial-coordinate matrix in the Q-algebra K contains this strictly positive coefficient vector, hence contains a rational strictly positive vector on the same support (rational basis and approximation). Clearing denominators gives a positive integral relation b(y,eta,theta)=0 with positive constant coefficient. This argument uses all embeddings of all factors and the full-rank real Minkowski map of the product algebra.

### 2.2 Prescribe the two sub-sums

Put c=-t=y^l/a^(l-1); c and 1+c are units. Since K=Q[y], express c as a rational polynomial in y. The relation b expresses -1 as a nonnegative rational combination of nonconstant monomials, by isolating its positive constant. Replace negative coefficients in the expression for c using this identity; clear denominators d>0. We obtain d c as a nonnegative integral sum of monomials. Take a sublist I of these monomials, and a disjoint sublist J of d copies of 1. Both are nonempty. To complete their multiset to a positive relation containing these sublists, for each required monomial multiply b by that monomial and add enough copies of the resulting relation. Each such translate has the desired monomial with positive coefficient, and no negative coefficients. Add copies of b if necessary to ensure N>=3. The resulting total sum is zero in K. Construct H accordingly. Its increments obey

    sum Delta_i=0,    Delta_J=d C,    Delta_I=c Delta_J.

The sub-sums on the right are units.

### 2.3 Padding to make the reciprocal seed generic

D=D(H,a) need not be a unit. Let E denote the contribution from subsets selecting no marked vertices. E is a unit: every pair/extra guard is then forced selected, all marks are dominated by pair guards, and all attached star gadgets must be dominated internally. E is thus a power of a times a product of the unit star D values.

Attach a disjoint rooted bipartite graph F by connecting its root to ALL marks, orienting its root opposite the marks. Let A_F,B_F,C_F be selected, unselected-dominated, and unselected-undominated rooted weights; T_F=A_F+B_F+C_F, D_F=A_F+B_F. This padding yields

    D'=(D-E)T_F+E D_F,   E'=E D_F,
    Delta'_i=(B_F+C_F) Delta_i.                            (1)

To see this, for an old configuration selecting a mark the new root is externally dominated, and if selected it exempts all old marks; the partial and full old sums over such configurations agree because their difference is sum Delta_i=0. If no old mark is selected, all pair guards must be selected regardless of root status, so all marks already dominated and F must be internally dominated. For a configuration missing r_i, the new root is absent and externally dominated by another selected mark. These observations give (1), and preserve the zero total increment and prescribed ratio of sub-sums.

We first find a bundle of F gadgets with D_F,T_F,B_F+C_F all units and product V of their T_F/D_F having infinite multiplicative order in every K_i. The singleton F has ratio z and B+C=1. The leaf-rooted q-leaf star has

    D_F=a^q eta_q, T_F=a^q z eta_(q-1), B+C=a^(q-1)eta_(q-1),

so its ratio is z eta_(q-1)/eta_q. If z is not a root of unity the singleton suffices in that component. For z a root of unity of order h0, h0>=4: z=1 is impossible, z=-1 forces a=-1/2, and primitive cube z gives norm of 1/(z-1) equal to 1/3, incompatible with integrality. At any embedding with z a root of unity, adjacent equality of moduli |eta_q|=|eta_(q-1)| occurs only when Re(a z^(q-1)(z-1))=0, at most two residue classes modulo h0. Hence at most half the integers have equal moduli. Restrict q not congruent to 0 or 5 mod 6, density 2/3, to avoid the cube-root a exception for either eta; avoid also the finitely many n where any non-root-of-unity z component has a vanishing eta. Some such q has unequal moduli at the chosen embedding, hence the ratio has infinite order there. This includes primitive cube a itself. All these stars are globally usable.

From the finitely many resulting factors choose a product V with positive integer exponents and infinite order in every component. In the finitely generated abelian subgroup of each field's multiplicative group, pass to its torsion-free quotient; torsion imposes a proper rational linear subspace on the exponent vector, since at least one generator is nontorsion there. Finitely many such subspaces cannot cover all positive integer vectors (for example test vectors of successive powers of a large positive integer). Repeat the bundle k times. By (1),

    D_k/E_k=1+((D-E)/E)V^k.

E_k is a unit; each coordinate is nonzero for all but at most one k (or always 1). Choose k with D_k a unit. All increments have been multiplied by a unit.

Next use centered stars with q even leaves, for which T_F=D_F=a^q eta_q and B+C=a^q. They multiply D/Delta_J by eta_q. There exists a finite bundle whose product W of eta_q has infinite order in every field and all its eta_q are units. If z is not a root of unity, the eta_q for even q are distinct, and finitely many can be zero in other non-root-of-unity components or roots of unity in the given component. If z is a root of unity and a is not primitive cube, take q an even multiple of its order, so eta_q=y. Here y cannot be a root of unity (otherwise a=y/z is also one and their difference 1 forces primitive cube a). If a is primitive cube, q=2 mod 6 gives eta_q=2. Even q never hits the exceptional zero q=5 mod 6, and the remaining finitely many excluded q can be avoided. Choose positive exponents by the same proper-subspace argument. Repeating this centered-star bundle multiplies D/Delta_J by W^k.

Now form G_A from the padded H by attaching a hub with l private leaves to R minus J and mark I; form G_B with a hub joined to all R and mark R minus I. The two mark sets are nonempty and on one side. By hub conditioning and additivity,

    D_A=a^l[(1+c)D-c Delta_J],   T_A=a^l(1+c)D,
    D_B=T_A,                    T_B=D_A.

D and Delta_J are units and c=-t. The ratio r=D_A/T_A=1-c Delta_J/((1+c)D) varies through distinct values in each component as the W-bundle repeat count varies. Each number field has finitely many roots of unity; choose a repeat count avoiding them and zero in every component. The pair gives r and 1/r in M, hence a single r0 in U with infinite order in every K_i and r0-1 a unit.

## 3. The simultaneous signed-grid and lattice argument

Choose P_0=r0^k and P_1=s r0^k for a positive k avoiding P_j=t in all components. Along with P=1 these give three affine operations f_P. Their coefficients c_P=P/(P-t) generate K as a Q-algebra: recover t=1-1/c_1, P_j=t c_(P_j)/(c_(P_j)-1), s=P_1/P_0 and a=s/(1-s). Inverses of units in the generated subalgebra belong to it because multiplication by a unit is injective on the finite-dimensional Q-subalgebra, hence surjective. Choose a basis beta_1,...,beta_d of nonnegative monomials in these coefficients, and Lambda=sum Z beta_j. The f compositions formally realize 1+(r-1)beta_j.

Let c'=t/(t-1), d'=-1/(t-1), so c'+d'=1 and c'/d'=-t. The least monic polynomial of -t in the product algebra is the lcm of its component minimal polynomials and has no root in [0,infinity). The positive polynomial lemma therefore gives a positive integral relation in -t, in particular -1 is a nonnegative integral combination of its powers. The signed binary tree of L operations in the classification, Section 4, with n sufficiently large, formally realizes the whole grid

    1+B_n(r-1) sum k_j beta_j, |k_j|<=L0,
    B_n=(c')^floor(n/2) (d')^(n-floor(n/2)).

Indeed there are binom(n,floor(n/2)+k) leaf coefficients B_n(-t)^k, so the positive and negative integer coefficients are represented by disjoint leaf allocations, all unused leaves set to 1. Fix L0, n and all finite allocations. Intermediate expressions are affine in r of the form 1+(r-1)gamma. Each can vanish at at most one value in each component, hence taking r=r0^m avoids all exceptional exponents, including r_i=1. This gives the actual grid in U, and the same argument works for powers of ANY element of U that has infinite order in every component.

Use the real Minkowski space of K, the direct product of the usual field Minkowski spaces, and maximum embedding norm scaled by the unit B_n(r-1). Lambda is a full lattice; choose q a nonzero integer with t q Lambda contained in Lambda, and a covering radius rho for q Lambda. Put J=B_n(r-1)Lambda and kappa=min_sigma(|sigma(c')|+|sigma(d')|)>1 because t has no negative real embedding. For 1<lambda<kappa, suppose all unit points of 1+J within radius R of 1 belong to U. For a unit target w within lambda R, choose continuous u*,v* with L(u*,v*)=w and distances <=lambda R/kappa, by splitting each embedding displacement with conjugate phases as in the classification. Round u* to u0 in w+qJ. Take beta in Lambda a unit (a nonzero integral multiple of 1 lies in Lambda), and try 2h+1 choices

    u=u0+j q B_n(r-1)beta, j=0,...,2h,
    v=t u-(t-1)w.

Each component excludes at most one choice for u=0 and one for v=0, since slopes are units. Thus at least one pair is a unit pair. Both lie in 1+J and their rounding errors are bounded by rho+2h||q beta|| and max_sigma |sigma(t)| times that bound. The scaled norms remove all dependence on r,n. For R sufficiently large both are in the initial ball, so w=L(u,v) belongs to U. Choose L0 to contain the fixed initial radius, then n sufficiently large; iterate to obtain ALL unit elements of 1+J.

Let O=product O_i be the product of rings of integers. Choose an integer h_1>0 with h_1 O subset Lambda. The integral ideal I=B_n(r-1)h_1 O intersect O has a nonzero ideal in every component. All unit points of 1+I are in U, so the principal congruence subgroup K_I is in U. By K_I we mean tuples of nonzero field elements that are local units congruent to 1 modulo each prime power of I. This follows by CRT, expressing each element as A/B with A,B in O unit tuples, congruent 1 modulo I (choose B divisible by all other denominator prime powers, and congruent 1 at I; avoid B_i=0). Ideal combination K_I K_J=K_(I+J) is the same elementary CRT identity from the classification applied separately in each factor.

If U contains an element of nonzero valuation at a prime of a factor, then it contains an element of NEGATIVE valuation there and infinite order in every component. If r0 has nonzero valuation use r0 or its inverse; otherwise take an inverse if necessary of the given element and multiply by a generic power of r0. Each component avoids its finite roots of unity, and the negative valuation persists. At fixed n use sufficiently large powers of this new seed in the signed grid, avoiding the finite exceptional exponents. The valuation of r-1 tends to minus infinity at the prime. Thus the resulting congruence ideal omits that prime. It remains to produce such a nonunit at every prime dividing an initial I.

## 4. A robust signed seed, avoiding simultaneous zero evaluations

We need the following improvement of the signed bipartite seed lemma: given our finite list of nonzero a_i and odd integer Q, there is a connected bipartite graph G rooted at a leaf with signed values D(G,-1)=Q, T(G,{root},-1)=Q-1 AND D(G,a), T(G,{root},a) units in K. In particular this covers Q divisible by an odd prime. No assertion of a uniform logarithmic size bound for this strengthened lemma is needed.

### 4.1 State-moving pads preserving the signed values

For a rooted graph write v=(A,B,C) as above. Appending a pendant and re-rooting acts by the invertible matrix P(A,B,C)=(a(A+B+C),A,B) at every nonzero a. At -1 all actual rooted vectors have C=-A; P^4 is identity on this plane. A bridge attachment at the root of a centered q-leaf star, retaining the old root, maps

    (A,B,C) -> (T_H A, D_H B + A_H C, B_H C).

Here T_H=D_H=a^q eta_q, B_H=a^q. In coordinates (A,B+C,C), after dividing by B_H, the matrix is diag(eta_q,eta_q,1). With q even, B_H(-1)=1 and eta_q(-1)=1, so the bridge is EXACTLY identity at -1. Use the centered star bundle W from Section 2.3. Up to nonzero scalar in each component its matrix is D(W)=diag(W,W,1) in these coordinates. All pad operations preserve connectedness, bipartiteness, and the signed state, and are invertible at each a_i. In particular use P^4 and the words P^(4-j) D(W)^k P^j (j=0,1,2; k>=0), where notation omits the harmless unit scalar from the bridge bundle. Nonempty pad words end with at least two pendants, so the final root is a leaf.

**Pad avoidance lemma.** Given a tuple of nonzero rooted vectors, and finitely many proper linear subspaces of C^3 to avoid at each component embedding, some common finite pad word takes every vector outside all its specified subspaces.

Proof. Choose one complex embedding of each K_i, enough to detect zero. Replace W by a common positive power so the finitely generated subgroup of C^* generated by the coordinate W_i is torsion-free (the original subgroup is finitely generated abelian, and taking a power kills its finite torsion). Each W_i remains infinite order. The Zariski closure of powers of W in (C^*)^h is an irreducible algebraic torus T projecting surjectively onto each coordinate: the lattice of multiplicative relations is saturated by torsion-freeness; Smith normal form identifies its equation locus with a torus. Powers are Zariski dense there, since for a Laurent polynomial vanishing at all nonnegative powers, grouping monomials by equal W-values and using the Vandermonde matrix forces the sum of coefficients in each relation class to vanish, exactly the relations of this torus. Thus the matrix closure of the pad semigroup (normalized matrices, in the product GL_3) contains P^(4-j) D(w) P^j for w in T. It also contains inverse P^-4. Indeed the closure X of the semigroup is multiplicatively closed (by continuity in each argument); for g=P^4 the chain X superset gX superset g^2X ... consists of closed sets and stabilizes by Noetherianity, so gX=X, giving g^-1 in X since identity is in X. Hence X contains every P^-j D(w) P^j for j=0,1,2.

For each component, span the orbit of its nonzero vector under the group generated by these conjugated diagonal matrices. Because the torus projects fully onto that coordinate, this span is invariant under the rank-one operators E_j=v_j ell_j obtained by subtracting a scalar identity from a conjugated diagonal matrix: in original (A,B,C) coordinates e=(0,-1,1), v_j=P^-j e, ell_j=C coordinate composed with P^j. The functionals j=0,1,2 are C,B,A, so some E_j maps a nonzero vector to a nonzero multiple of v_j. The couplings ell_(j+1)(v_j)=C(Pe)=-1 for j=0,1, and ell_0(v_2)=C(P^-2e)=-y/a!=0, give all three v_j cyclically. These span C^3 because e,Pe=(0,0,-1),P^2e=(-a,0,0) are independent. Thus the orbit spans C^3, and for each proper subspace some word of torus matrices avoids it.

Concatenate the finite word patterns witnessing each individual constraint. Their independently varying torus parameters form an irreducible product T^L; all other factors can be set to identity to witness that the open condition of avoiding any one prescribed subspace is nonempty. A finite intersection of these nonempty Zariski opens is nonempty. Its image is contained in X, so the open avoidance condition intersects the actual pad semigroup, by the definition of closure. Finally restoring the omitted nonzero scalars cannot affect membership of linear subspaces. This proves existence of a finite actual pad word, preserving the signed state exactly.

### 4.2 Insert pads into the signed ternary construction

Use the three explicit gadgets S,R,M of [bipartite-signed-seeds-agent20.md](bipartite-signed-seeds-agent20.md), Section 2, starting with P3 rooted at a leaf, whose C=a is nonzero. Their general-variable state vectors are as follows (x denotes the variable):

    S: A=x^2(x^3+4x^2+6x+1),
       B=x^2(x^2+3x+3), C=x^2(x+3).
    M: A=x^3(x+2)(x^4+5x^3+11x^2+10x+1),
       B=x^3(x^4+6x^3+15x^2+18x+7),
       C=x^3(x+2)(x^2+3x+4).

R is the input-identifying/output-rerooting graft, with matrix x^2 times

    [ x^4+5x^3+10x^2+8x+1,  (x+1)(x^3+4x^2+6x+1), (x+1)(x^3+4x^2+6x+1) ]
    [ (x+2)(x^2+3x+4),      (x+2)(x^2+2x+2),       (x+1)^3                ]
    [ 0,                    (x+1)(x+3),             x^2+3x+1              ].

These formulas are finite subset enumerations on the edge lists in the signed seed note. For R the columns respectively require selected input (divide local weight by x for the double count), unselected input already dominated, and unselected input requiring domination by the gadget; the output is exempted in all three. S and M have coordinate gcds x^2 and x^3 respectively, by polynomial Euclidean algorithm (for M, B after removing x^3 is nonzero at -2 and is coprime to x^2+3x+4). The matrix of R is nonzero at every x!=0 since (x+1)^3 and x^2+3x+1 have no common zero. Thus S,M rooted states are initially nonzero in all components, and each R kernel is a proper subspace there.

Pad the S,M graphs to avoid the three hyperplanes B=0,D=A+B=0,T=A+B+C=0 simultaneously. Their signed vectors do not change; their bridge transfer matrices are now invertible (diagonal T,D,B in the triangular representation). Before each R graft pad the current rooted graph away from the kernel of R at each component. The subsequent two-pendant negation and four-pendant reset are invertible at nonzero a. Carry out the identical signed recursion (S and R reflect, their composition translates by four, M triples; signed start A=1). Every intermediate state is now nonzero at every a_i. Finish with a pad avoiding D=0,T=0 at every component. The signed outcome is still (A,B,C)=(1,Q-1,-1), with leaf root, and the two required polynomial evaluations are units. This proves the strengthened signed seed lemma.

## 5. Remove every prime ideal

Fix I from Section 3 and a prime ideal P of a component dividing I, write v=v_P, residue characteristic p0. We seek P0 in M locally close enough to t_1=-y that v(P0-t_1)>v(P0), with P0-t_1 a unit in the product. First find the local approximation (allowing exact equality in a component), as follows.

* If v(a)>0, y is a unit and t_1 reduces to -1. Use a star with q>=2 leaves, all leaves marked. Its D=a y^q+a^q, T=y^(q+1)-1. Pick q+1 congruent to -1 modulo p0 and all orders of root-of-unity y_i among the finite list. Then T is a unit in K: non-root-of-unity components never vanish and root-of-unity orders are >1. D=a^q eta_q is a unit by avoiding finitely many bad q for non-root-of-unity z; if primitive cube a occurs, y has order 6 and q=4 mod 6, avoiding eta_q=0. At P, D/a=1 mod P and T/a=q+1=-1 mod P. The ratio reduces to -1 as desired, also in characteristic 2.
* If a,y are both units locally, t_1 is a local unit. If it reduces to 1 use P0=1. Otherwise let H be residues of local-unit elements of M; H is a finite subgroup of the residue field's multiplicative group. Suppose t_1 residue not in H. We can apply the affine operation Phi_1(P,u) modulo P with P reducing to 1 (the subscript 1 here means one private leaf). To ensure all global denominators and numerators are units, choose P from K_I reducing to 1 and avoiding t_1 in each component, and for every u of the prescribed residue in H multiply by a generic element of K_I to avoid Pu=t_1 globally. Such generic choices exist: multiply by 1+n x, x a nonzero integer belonging to I, varying n to avoid finitely many exceptions. This gives an injective affine map h -> (h-t_1)/(1-t_1) of H into H, hence a permutation. Conjugation by H gives the analogous map fixing any h. Composing with an inverse gives translation by nonzero t_1(h-1)/(t_1-1) for h!=1. Here s belongs to H and s!=1. Conjugating translations by H gives translations spanning the field F_p0(H), since the F_p0-linear span of H is a finite subring containing 1 and hence that field, and t_1=-1/(1-s) belongs to it. This would force H to contain zero. Contradiction; choose a representative P0 of the residue t_1.
* If v(y)>0, then a=-1 mod P, and p0 odd because the component minimal polynomial has odd value at -1 (congruent to its value at 1 mod 2). By Section 4 use Q an odd multiple of p0; the ratio R of the robust signed graph is globally a unit, with v(R)=k>0 because its T reduces to -1. Let e=v(y)>0, so v(s)=-e. Then R^e s^k is a local unit. Take N a large multiple of its residue order so kN>=1. The product P0=(R^e s^k)^N s^-1 is in M and P0/t_1 reduces to 1 since t_1=-a s^-1 and -a reduces to 1. This gives strict closeness.

These cases exhaust all primes (a,y integral, differing by 1). Multiply the resulting P0 by 1+n x in K_I, with x a nonzero integer in I and n a generic integer, to ensure P0-t_1 is a unit everywhere while maintaining strict local closeness. Then c0=P0/(P0-t_1) is a global unit and v(c0)<0. Choose xi a nonzero integer in I. Iterates of f with b=1 and this P0 on 1+n xi are exactly 1+c0^j n xi. Take a finite iteration count J0 with v(c0^J0 xi)<0, and choose n a rational integer coprime to p0 avoiding all finitely many zero outputs in every component for j=0,...,J0. The input is in K_I, all iterates are in U, and the last has negative valuation. Section 3 then gives a congruence ideal omitting P. Combine the finitely many new ideals with I by the CRT identity, obtaining the unit ideal and hence U=K^*. In particular M=K^*.

## 6. A single graph for every tuple, including partial zeros

For w in K, choose P in K^* so P-t is a unit and v=w(P-t)+t is a unit. These exclude at most finitely many values per component (if w_i=0 the latter value is constant t_i!=0). Set r=v/P in K^*. By Section 5 realize both P,r as products of unit graph ratios. Ensure a nonempty r-collection even when r=1 by using the reciprocal pair in Section 2. Attach the l-leaf hub and mark the r-collection. Its partial denominator has the unit factor P-t, and its numerator the factor Pr-t=w(P-t). The resulting ratio is exactly w, even when some or all coordinates are zero. This proves the ratio theorem.

## 7. Exact multiplicities, with simultaneous avoidance

Fix i. We prove that a connected bipartite private-support graph has p_i as an exact simple factor and avoids ALL the other p_j. By Section 5, even the weaker request (divisibility by p_i and avoidance of others) is possible: take a branch product equal to t_i in coordinate i and 1 elsewhere, then attach the l-leaf hub.

Suppose every graph of this kind has p_i^2 dividing D. Let A=(Q[X]/p_i^2) times product_{j!=i} K_j, with residue map to K, and alpha the class of X in the thickened coordinate. Units are exactly the elements with unit residue. Let Mhat be the monoid of graph ratios of which numerator and denominator are units in A, and let t2 be the lifted t in A. The residue map onto K^* is surjective by Section 5. It is also injective under the supposition: if P,Q in Mhat have same residue w, choose R0 in Mhat with residue t_i/w_i at i and 1/w_j elsewhere. The hub graphs built from P R0 and Q R0 have p_i root and avoid p_j for j!=i because 1-t_j!=0. By supposition D vanishes modulo p_i^2. The exact hub formula then implies (P R0)_i=t2_i=(Q R0)_i; all other coordinates already agree. Cancel R0, proving injectivity. Therefore Mhat is a group and its inverse residue map sigma is a multiplicative section. Its lifted L agrees with L of lifted inputs whenever the residue output is a unit, by the graph identity and uniqueness.

For x in K_i^*, denote e_x=(x,1 elsewhere) and put tau(x)=sigma(e_x)_i, tau(0)=0. The same hub argument gives tau(t_i)=t2_i, since that product creates a root precisely at i. Also tau(-1)=-1 by its square being 1 and residue -1 (tau(-1)-1 is a unit). Applying L to e_x,e_y keeps other coordinates 1, and for nonzero output it shows

    tau((t_i x-y)/(t_i-1))=(t2_i tau(x)-tau(y))/(t2_i-1).

The equality extends to zero output by multiplicativity and tau(t_i)=t2_i. Substitute x=X/t_i, y=-Y, obtaining tau(X+Y)=k(tau(X)+tau(Y)) for nonzero X,Y, with unit k=tau(t_i-1)/(t2_i-1). Associativity on 1,1,2 gives (k^2-k)(tau(1)-tau(2))=0; the second factor has residue -1 and is a unit, so k=1. Thus tau extends to a unital Q-algebra homomorphism K_i->Q[X]/p_i^2.

We must rule out dependence of the thickened coordinate of sigma on other components. For b in product_{j!=i} K_j^*, let chi(b)=sigma(1,b)_i (unit, residue 1), so sigma(x,b)_i=tau(x)chi(b). For any a',b' in that other group with L_-(a',b') a unit tuple, use the lifted L identity on (x,a'),(y,b') where x,y and their L_i are nonzero. Because tau preserves addition and multiplication,

    t2_i tau(x)[chi(L_-)-chi(a')]
       =tau(y)[chi(L_-)-chi(b')].

Take x=1 and two distinct rational nonzero y not equal to t_i. Subtraction gives chi(L_-)=chi(b'), then chi(a')=chi(b'). For any a' choose b' with both L_-(a',b') and L_-(b',1) units (only finitely many values excluded per component); then chi(a')=chi(b')=chi(1)=1. For h=1 this independence is vacuous. Hence sigma(w)_i=tau(w_i) for every unit tuple.

The singleton graph ratio lifts s to alpha/(1+alpha) at i, forcing tau(a_i)=tau(s_i/(1-s_i))=alpha. But p_i(a_i)=0 while p_i(alpha) is nonzero in Q[X]/p_i^2, contradicting the Q-algebra homomorphism. The supposition fails: a graph with exact simple p_i factor avoiding all other p_j exists.

For each i with m_i>0 take m_i copies of such a graph and join the private-leaf supports into a path, flipping bipartitions of copies when needed. As proved in the classification, this multiplies the domination polynomials exactly: the private leaves ensure their supports are dominated internally regardless of added support edges. All exact exponents are then the prescribed m_i. If all m_i=0, the l-leaf star already avoids the entire list since t-1 is a unit. This completes the proof.

## Review and limitations

The original single-field result is a special case, so no additional verified-original-problem count is claimed. Main new review obligations: simultaneous unit star parameters, the two padding identities and seed, the irreducible torus/three-state pad avoidance lemma (including finite gadget polynomial matrices), local one-leaf affine argument with generic perturbations, and factor-coordinate independence of the section. Graph size is not optimized; the padding is an existence argument and is searchable in principle but no effective degree or size bound is claimed. No simultaneous multiplicity prescription for X, nor exclusion of every unspecified irreducible factor, is claimed. Prior literature search for bipartite classification found no direct matching theorem, but exact finite-list prescription requires its own independent priority review.
