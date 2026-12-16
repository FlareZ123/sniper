# Unrestricted common-core classification of equal-support spaces of multiple rank

**Agent 14, 2026-12-05. Complete analytic candidate for the broad normal form, not a second original count.** This repairs the valid broad statement of Director manuscript 95b62898d55ebe8cbef4b042d2354783b8970afe without Pepe's scalar classification or Theorem 24. It deliberately omits the false terminal adjoint/pseudoregulus restriction. The [degree-nine negative solution](counterexample-exhaustion-agent14.md) is the distinct answer to the explicit listed-construction exhaustion question.

## Theorem

Let K=F_(q^n), U,W be F_q-subspaces of K^r of equal dimension kn, where 1<=k<r, and suppose their projective K-point supports are equal. Either W=lambda U for some lambda in K*, or there exist simultaneous K-linear coordinates K^k direct-sum K^(r-k), a scalar normalization of W, a subfield E=F_(q^m) of K containing F_q, a common E-linear map L:K^k -> K^(r-k), nonzero K-linear form ell:K^k -> K, nonzero b in K^(r-k), and F_q-linear h,h':E->E with equal slope sets over E, such that U,W are the graphs of

    F(x)=L(x)+b h(Tr_(K/E)(ell(x))),
    G(x)=L(x)+b h'(Tr_(K/E)(ell(x))).

Conversely these graphs have equal support. Equivalently, after normalization they are the direct sums of a common E-linear space of E-dimension kn/m-1 and respective rank-m defining spaces of an E-subline, with arbitrary equal-support terminal pair. No terminal scalar classification is asserted. In particular E=K is permitted. The theorem includes all maximum proper ranks (k=r-1) and intermediate multiple ranks, but not nonmultiple ranks.

## Dependencies and attribution

The proof through the minimal coset cut reconstructs Sections 2–5 of the Director manuscript, including the uniform crossing-class argument. The new steps below are common-cut transfer for generic matrices (including two-element shores), field normalization by varying transversals, and synchronization by adjoining a boundary vertex.

Matrix dependencies: Hartfiel–Loewy (1984), Theorem 3, and Loewy (1986), Theorem 1, for principal-minor equivalence of irreducible no-cut matrices; the cut intersection/union lemma of Loewy (as stated in Pepe arXiv:2403.01551v2, Section 3, Lemma 1); Chatterjee–Ghosh–Gurjar–Raj, *Characterizing and Testing Principal Minor Equivalence of Matrices*, arXiv:2410.01961v1, Lemma 3.6 (minimal cut of size >2 is shared by principal-minor equivalent matrices with all off-diagonal entries nonzero). The Hartfiel–Loewy/Loewy statement is also combined in CGGR Lemma 2.8. Kneser's addition theorem and finite-field cyclic Hilbert 90 are used. Exact primary CGGR text read 5 December 2026. All new determinant and graph arguments are given here. No use of Pepe scalar Theorems 1, 6, 24. Independent mathematical A/B and bounded priority checks pending; no Lean certificate or verified count increment.

## 1. Common graph coordinates and generic principal-minor equivalence

Put Q=q^n. There are at most (Q^k-1)/(q-1)<Q^k support points. A uniformly chosen (r-k)-dimensional K-subspace contains any fixed point with probability (Q^(r-k)-1)/(Q^r-1)<Q^(-k). The expected number of support points it meets is <1; hence a common disjoint complement exists. Projection along it gives graph maps F,G:K^k -> K^d, d=r-k, with unique linearized matrix expansions F=sum_s A_s x^[q^s], G=sum_s B_s x^[q^s], s mod n.

For any x in K^k and row y in K^(1xd), the scalar maps f(t)=yF(tx), g(t)=yG(tx) have equal slopes: equal graph supports give equal vector slopes along each input direction, and y projects them. The monic polynomial product over t in K* of (T-f(t)/t) is zero at a slope and one otherwise, because t->Tt-f(t) is a permutation of K* at a nonslope. Its degree Q-1<Q implies equality of the two monic products. Removing the common repetition q-1 gives equality of the reduced products over F_q-lines. For an F_q-basis e_j, the Moore determinant of T e_j-f(e_j) factors, over K[T], into one linear factor per F_q-line: the multivariate Moore determinant in n entries vanishes on each distinct F_q-linear hyperplane, has their total degree M=1+q+...+q^(n-1), and is nonzero. Dividing by the Moore determinant of e_j yields the reduced product. The associated Dickson determinant has diagonal (T-y A_0 x)^[q^i] and off-diagonal -(y A_(j-i) x^[q^(j-i)])^[q^i]. The coefficient of T^(M-1) is -y A_0 x, since nonidentity permutations omit at least two diagonal exponents. Thus A_0=B_0. Subtract the common linear part. Distinct subsets of the exponents 1,q,...,q^(n-1) have distinct sums, so comparison of coefficients gives equality of all corresponding principal minors of the scalar Dickson matrices.

Introduce independent row groups Y_i and column groups X_j, all algebraically independent, i,j mod n. Over their rational function field define zero-diagonal matrices

    P_ij=Y_i A_(j-i)^[q^i] X_j,
    R_ij=Y_i B_(j-i)^[q^i] X_j.

These are principal-minor equivalent (PME): each monomial of a principal determinant has degree at most one in each row group and each column group. Substituting Y_i=y^[q^i], X_j=x^[q^j] gives identities on the finite field grid. Each coordinate has degree <=M<Q and the substitution is injective on the multiaffine monomials by uniqueness of base-q digits. Interpolation gives the claimed generic identity. Conversely generic PME gives the corresponding scalar Dickson determinant identities.

A rank>=2 bilinear form Y_i C X_j is irreducible: a nontrivial factorization of bidegree (1,1) would split into a pure row and pure column factor, hence rank one. For rank one write A_s=b_s ell_s^[q^s] with a column b_s and row ell_s, so the entry factors as (Y_i b_s^[q^i])(ell_s^[q^j] X_j).

### Path observation and common actual base

For an arbitrary matrix M over a field with independent diagonal variables Z_i, an inverse entry ((diag Z+M)^(-1))_ij is nonzero whenever the directed graph of nonzero entries has an i-to-j path. Expand in the formal inverse diagonals. A shortest path has a nonzero monomial unique among walks with the same vertex set: every vertex has distance from the start equal to its position on a shortest path, so the order is forced. The same argument applies to w^t(diag Z+M)^(-1)c when w,c do not depend on Z. If there is a directed path from supp(w) to supp(c), take a shortest such path; its internal vertices are in neither support, and its order is forced by distances from supp(w). Its monomial cannot cancel. Length zero is included.

Let H_A be generated by the nonzero shifts of P. P is block diagonal across H_A-cosets. PME gives equality of det(diag Z+P) and det(diag Z+R). For vertices in distinct blocks the mixed logarithmic derivative is zero; it equals the negative product of the opposite inverse entries. If R has any active shift outside H_A, repeating that shift produces directed paths both ways across distinct blocks, contradicting the path observation. Interchange P,R. Hence their shift-generated subgroups agree. If this subgroup is gZ/n, work instead over the common actual base F_(q^g) and degree n/g. The rank remains a multiple of the degree. A theorem over that larger base also gives the asserted theorem over F_q by trace transitivity/linearity (the E trace is the same). Empty nonlinear support is equality. Henceforth the active shifts generate Z/n and both matrices are irreducible.

## 2. No-cut cases and pure-coefficient case

A genuine cut is a partition into shores both of size >=2 such that both crossing blocks have rank one. Irreducibility excludes rank zero. For a single active generating shift s, P is one full directed cycle and has no proper nonempty nonzero principal determinant. R must also have one primitive shift: a nonprimitive shift or two distinct primitive shifts yield a shorter directed cycle; a globally shortest cycle is induced and its determinant nonzero. (If s is primitive and t=as, 2<=a<=n-1, use t and n-a copies of s.) Equality of full cycle products, by unique factorization, gives proportional coefficient matrices if the shifts agree; norm-one ratio and Hilbert 90 give scalar equivalence. If the shifts differ, the two ordered-pair patterns of variables differ, so no mixed irreducible factor can occur; all coefficients are rank one, with common row and column factors at each vertex. This is the pure-coefficient case below. The degree-one case is common linearity.

For at least two active shifts S, the directed cyclic graph remains strongly connected on deleting any one vertex v. Otherwise there is a nonempty proper I in the remaining vertices with I+(S union {0}) subset I union {v}. Kneser's theorem gives |I+(S union {0})|>=|I|+2: for trivial stabilizer use |S union {0}|>=3, for a nontrivial proper stabilizer use that S union {0} generates the group and meets at least two cosets, and for full stabilizer use the nonempty complement outside v. Contradiction.

If P has no genuine cut (including sizes 2 and 3), Hartfiel–Loewy/Loewy gives R diagonally similar to P or P^t. In the first case every simple-cycle product is the same. Each vertex contributes one row group and one column group; unique factorization (rank>=2 mixed factors, rank-one pure factors) implies B_s=u_s A_s for every active shift, u_s in K*. Every arc lies on a cycle. The ratios r_ij=u_(j-i)^[q^i]=v_j/v_i have a potential v_i in K*, obtained by normalizing v_0=1 and multiplying along paths. Covariance gives v_(i+1)/v_i^q constant w on every arc, hence everywhere. Periodicity gives norm(w)=1, so w=lambda^(1-q) by cyclic Hilbert 90; v_s=lambda^(1-q^s). Thus G(x)=lambda F(x/lambda), including the common A_0.

In the transpose case, any prescribed outgoing shift s and incoming shift t at vertex 0 occur on a simple cycle: join their other endpoints in the vertex-deleted graph, or take the two-cycle when t=-s. Taking t!=-s for a fixed s gives length>=3; comparing with the opposite directed cycle in R excludes all mixed irreducible factors, since opposite ordered pairs on that cycle are distinct. Hence every nonlinear coefficient of both matrices has rank one. On an arbitrary such cycle, at vertex 0 the row factor b_s matches b'_-t and the column factor ell_t matches ell'_-s. Vary s,t independently; all coefficients have one common image line and one common kernel form.

Whenever all nonlinear A_s have common pure factors b,ell, every projected f with ell(x)=0 or yb=0 is K-linear. Equal slopes force the corresponding g K-linear, so every nonlinear B_s vanishes on ker ell and has image in Kb; thus B_s=c'_s b ell^[q^s]. Choosing ell(x)=yb=1 yields equal slopes of the residual scalar maps. This is exactly E=K and common L=A_0 x. This pure-coefficient argument does not require the cuts of R to match.

## 3. Uniform crossing and minimal coset cut

For a genuine cut I,J of P, each cross-block support is a nonempty rectangle and has at least two rows and columns: deleting a unique source or target otherwise contradicts one-vertex-deletion connectivity. The 2x2 identities in a cross rectangle exclude a mixed irreducible factor in any crossing A_s and show that crossing arcs co-arriving at a vertex have the same kernel form (up to scalar), and co-departing arcs the same image line.

Let c(i)=1_I(i), D_s={j:c(j-s)!=c(j)}, O_s={i:c(i+s)!=c(i)}. Translation gives |D_s|=|O_s|, and |D_s symmetric-difference D_t|=|O_s symmetric-difference O_t|, both counting disagreements at displacement s-t. Therefore |D_s intersection D_t|=|O_s intersection O_t|. Different kernel classes cannot co-arrive and hence cannot co-depart. Every crossing shift crosses in both directions (translation preserves |I|). If two such shifts have different kernel classes, pick their destination columns j_s,j_t in the I->J rectangle. A common row of that rectangle yields two arcs co-departing, with the respective kernel classes by the co-arrival identity, contradiction. Interchange rows and columns to obtain uniformity of image lines. Thus every crossing shift has the same pure factors b,ell. Crossing shifts are exactly those not stabilizing I.

Choose a genuine cut shore I of smallest possible size >=2, necessarily |I|<=n/2. All translates are cut shores by cyclic covariance. The Loewy rank-one cut intersection/union lemma says, for an irreducible matrix and two sets with crossing-to-complement rank one, intersecting and with nonempty outside their union, that intersection-to-complement and union-to-complement have rank one. Apply also to complements for reverse crossing ranks. If |I|>=3 and a distinct translate overlaps it in >=2 vertices, their intersection is a smaller cut. If they overlap in exactly one vertex, intersect I with the complement of the translate to get a smaller cut of size |I|-1>=2. The hypotheses on outside union and shore sizes hold because |I|<=n/2. Thus for |I|>=3 its translates are disjoint or equal, so it is a coset of a subgroup. If |I|=2 and I is not a coset, its stabilizer is trivial; every active coefficient is crossing and the pure-coefficient case applies. It remains to take I=H=mZ/n, 1<m<n.

Every external shift s outside H has A_s=c_s b ell^[q^s]. Every nonzero external residue class mod m that is active is full: the nonempty H-to-coset block is rectangular and invariant under simultaneous translation by H, so every row and column occurs. After removing pure row and column factors, crossing entries are c_(j-i)^[q^i], with rank-one crossing blocks in both directions.

### Scalar trace normalization lemma

For any such scalar external pattern, comparing rows m and 0 in H->outside yields c_(j-m)^[q^m]=rho c_j for every active external j. Iterate around H to get N_(K/E)(rho)=1, E=F_(q^m). Choose lambda with rho=lambda^(q^m-1) and d_s=c_s/lambda. Then d_(s+m)=d_s^[q^m]. Compare columns m and 0 in outside->H to get c_(s+m)/c_s=sigma^[q^s]. Thus d_s^(q^m-1)=sigma^[q^s]. For active s0 put a=d_s0^[q^(n-s0)], so a^(q^m-1)=sigma. Hence e_s=d_s/a^[q^s] belongs to E and is constant on each residue class mod m. Thus

    c_s=lambda e_(s mod m) a^[q^s], e_j in E.

Include zero on inactive classes. Absorb lambda into b and a into ell for P. Now its external coefficients are e_s b ell^[q^s], with e_s in E and coset-constant. Internal shifts divisible by m give an E-linear part. The external shifts alone generate Z/n: a full active coset contains a pair differing by m, hence their subgroup contains H, and it then contains every active shift of P.

## 4. New synchronization: transfer the minimal cut to R

For ell(x)=0 or yb=0, the scalar projection f is E-linear. The common-generated-subgroup argument in Section 1 implies g is E-linear as well. Thus all external B_s have the same pure factors b,ell, so B_s=c'_s b ell^[q^s]. Some c'_s is nonzero because the generated subgroup is full.

In both generic matrices divide row i by Y_i b^[q^i] and column j by ell^[q^j] X_j. These are simultaneous nonzero diagonal row/column scalings and preserve PME and cut ranks. Choose rational variable coordinates (row first coordinate divided out, column first coordinate divided out) so that normalized entries depend only on independent reduced row group y_i and column group x_j, and normalized pure entries are constants in K. Denote the normalized matrices again by P,R. All external entries of P are constants depending only on the two cosets, equal to e_(j-i mod m)^[q^i]; external entries of R are constants in K but not yet coset-constant. If all internal entries of P are constant, every nonlinear A_s is pure with the same factors, and Section 2 already applies with E=K. Hence some internal entry is nonconstant; by covariance every H-coset has such an entry.

### Shores of size >2

CGGR Lemma 3.6 states that for PME matrices with all off-diagonal entries nonzero, an inclusion-minimal cut of size >2 in one is also a cut in the other. To apply it here even with zeros, add independent diagonal variables Z and take inverses. By the path observation every off-diagonal entry is nonzero. Jacobi's complementary-minor identity gives PME of the inverses, since the original diagonal-augmented matrices have equal corresponding principal determinants. For every bipartition the inverse cross-block rank equals the original cross-block rank: the Schur-complement inverse formula writes each inverse cross-block as the original block multiplied on the left and right by invertible matrices, using the generic diagonal to ensure the required principal blocks invertible. Thus the cut sets and minimality are unchanged. Apply CGGR Lemma 3.6 over this rational function field and transfer the cut back. H is a cut of R.

### Shores of size 2 (new; no use of the above lemma)

Write H={i,j}. The only possible internal shift is m. The nonconstant internal entries a=P_ij and b0=P_ji are both nonconstant by covariance and depend on disjoint variable groups (y_i,x_j) and (y_j,x_i). The two-cycle minor gives R_ij R_ji=a b0. Ratios depend on the disjoint groups, hence R_ij=u a, R_ji=u^(-1)b0 with u in K*.

Let O be the outside vertices. Write P[H,O]=1 p^t, P[O,H]=v 1^t, R[H,O]=[r_i^t;r_j^t], R[O,H]=[c_i,c_j]. All these vectors are constants in K. Put A=P[O,O]+diag Z_O, B=R[O,O]+diag Z_O, and alpha=p^t A^(-1)v, beta_kl=r_k^t B^(-1)c_l for k,l in H. PME of diagonal-augmented principal sets O union {i}, O union {j} gives beta_ii=beta_jj=alpha. For the full set, Schur complements give

    (a-alpha)(b0-alpha)=(u a-beta_ij)(u^(-1)b0-beta_ji).

The beta and alpha terms do not depend on any variables of i or j; a,b0 are nonconstant in independent variable groups. Comparing the coefficients of a and b0 yields beta_ji=u^(-1)alpha, beta_ij=u alpha. Consequently

    (r_i-u r_j)^t B^(-1)c_i=(r_i-u r_j)^t B^(-1)c_j=0,
    r_i^t B^(-1)(c_j-u c_i)=r_j^t B^(-1)(c_j-u c_i)=0.

If r_i-u r_j were nonzero, irreducibility of R gives a path from any vertex in its support (in O) to H; stop just before the first visit to H to obtain a path inside O to the support of c_i or c_j. The path observation contradicts the first two equalities. Thus r_i=u r_j. If c_j-u c_i were nonzero, irreducibility similarly gives a path from H into its support, using the last visit to H; contradict the other equalities. Therefore c_j=u c_i. Both crossing ranks are one. This proves transfer for size two as well.

## 5. New normalization and comparison of internal blocks

Since H is a cut of R, all its translates are cuts by cyclic covariance. Its external active residue classes are full by the same rectangle argument. The scalar trace normalization lemma applies to c'_s, giving c'_s=lambda e'_s a^[q^s], e'_s in E and residue-constant. Scalar-rescale W by a; the coefficient at shift s is multiplied by a^(1-q^s), so now c'_s=theta e'_s with theta=lambda a. This operation is diagonal similarity on R and preserves PME. It does not change the pure factors b,ell.

Choose principal transversals, one vertex from each of any chosen set of cosets. P's determinant is independent of the representatives. R's determinant is the corresponding residue-matrix determinant multiplied by the row factor product over theta^[q^i]. The active external classes generate Z/m (and hence their quotient graph is irreducible); a shortest directed cycle in that quotient has nonzero principal determinant. On this set of cosets, vary just one representative i to i+m. Equality of the nonzero determinants forces theta^[q^i]=theta^[q^(i+m)], hence theta in E*. Absorb it into e'_s. Both matrices now have constant cross-block entries on all coset pairs, and their quotient zero-diagonal scalar matrices C,D on Z/m are PME by transversal comparisons. Their entries are e_(j-i)^[q^i] and e'_(j-i)^[q^i].

Fix one H-coset H0. We show the augmented matrices

    Pplus = [[P[H0,H0], 1],[1^t,0]],
    Rplus = [[R[H0,H0], 1],[1^t,0]]

are PME. Choose a shortest directed cycle through the vertex of C corresponding to H0, and let J be its other cosets, represented by one vertex each. The corresponding principal determinant of C is nonzero: any cycle cover on that set must include a cycle through H0 of the minimal possible length, so it is Hamiltonian; such cycle is unique, since any forward shortcut along the shortest cycle would make a shorter cycle through H0, and any backward edge goes to an already visited vertex. For nonempty T subset H0, the determinant of P[T union J] equals

    det(P_T)det(P_J) - (p^t adj(P_J)v)(1^t adj(P_T)1),

where the external blocks are 1 p^t and v 1^t. This formula is the rank-one Schur complement identity, valid also for singular blocks as a polynomial identity. The analogous formula holds for R. The coefficient p^t adj(P_J)v is the negative of the nonzero transversal principal determinant on H0 and J, by taking a single vertex of H0 whose diagonal is zero. It is the same for R by PME. The first products are equal by PME. Therefore 1^t adj(P_T)1=1^t adj(R_T)1 for all T. These are exactly the missing principal minors (with negative sign) of Pplus,Rplus involving the extra vertex; the singleton extra vertex has diagonal zero. Thus Pplus and Rplus are PME.

The augmented matrices are irreducible by their all-one star edges. Pplus has no genuine cut. Indeed take the shore S not containing the extra vertex; any genuine cut would satisfy S subset H0, 2<=|S|<|H0|. Since the crossings to/from the extra vertex are ones, rank one requires P[S,H0-S] to have constant rows across S and P[H0-S,S] to have constant columns across S. Extending the other shore by all outside cosets of the original matrix preserves both ranks one because external blocks are constant and some external crossings exist. This produces a smaller genuine cut in P, contradiction. Apply Hartfiel–Loewy/Loewy to Pplus,Rplus. They are diagonally similar or transpose-similar. Their common star entries force every diagonal similarity factor to be equal, so R[H0,H0]=P[H0,H0] or its transpose. The transpose case is impossible: P has a nonconstant internal entry on every coset, and its transpose depends on disjoint row/column variable groups from the corresponding R entry. Thus the internal blocks agree on every coset. Undo the common row/column normalization to obtain B_s=A_s for every internal s in H (including A_0=B_0).

The quotient matrices C,D are Dickson matrices over E of h(z)=sum_(j=1)^(m-1) e_j z^[q^j], h'(z)=sum_(j=1)^(m-1) e'_j z^[q^j]. Their PME gives identical scalar slope support over E by the same Dickson determinant criterion. The recovered common internal coefficients give precisely the E-linear map L. This proves necessity of the broad normal form.

## 6. Converse and geometric form

If z=Tr_(K/E)(ell(x)) is nonzero, choose alpha in E* such that h'(alpha z)=alpha h(z), possible by equal slope sets. Then G(alpha x)=alpha F(x) by E-linearity of L and trace. If z=0, the two values are already equal. Reverse the argument for the other inclusion. Trace is surjective, so choose xi with Tr(ell(xi))=1. Both graphs split as the common E-linear subspace

    C={(x,L(x)):Tr(ell(x))=0}

of E-dimension kn/m-1 and respective rank-m spaces {(z xi,z L(xi)+b h(z)): z in E} and with h'. They lie on an E-subline spanned by the two K-independent vectors (xi,L(xi)),(0,b), and meet C trivially. This is the asserted geometric form with arbitrary equal-support terminal pair.

The degree-nine counterexample already shows why one must not append the extra claim that all terminal line pairs are scalar, adjoint, pseudoregulus, or descend to such pairs with a common smaller-field core. It does not contradict this corrected theorem. The broad theorem is mathematically complete at author level, subject to independent review of the matrix dependencies and new synchronization. No additional original open-question count is claimed.
