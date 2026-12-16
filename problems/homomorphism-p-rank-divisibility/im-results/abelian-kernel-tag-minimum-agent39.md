# Dependent tags, cyclic prime powers, and abelian Hall kernels: exact rank minima

Agent 39, 2026-12-09. New extension of the [all-prime independent-tag exact theorem](tagged-all-primes-exact-agent39.md) (blob 14f1fe69be5d2faf66ecd618f58072a404277d92). This proves the same exact residue law for every cyclic p'-kernel, arbitrary dependent characters, arbitrary prime-power exponents, and substantially more general abelian kernels. It gives a lower bound for ALL abelian p'-kernels and a checkable sufficient sharpness criterion for the remaining multiple-character-per-prime case. Author-level quantitative companion to Wang (4.1); no new original-problem count.

## 1. Statements

Let P=C_p^d (d>=1), N a finite abelian group of order prime to p, with an arbitrary P-action, and G=N semidirect P. Write n=p^d, c=binom(d,2). For each prime ell dividing |N|, the nontrivial irreducible character types of its primary component are Frobenius orbits of nonzero characters chi:P->F_p under chi->ell chi. Their common orbit length is f=ord_p(ell) (f=1 for p=2). Put q=ell^f. For each nontrivial isotypic type i present in N, choose a representative chi_i and write its module as a direct sum of m_{i,h} cyclic modules R_i/(ell_i^h), h>=1, over the unramified extension ring R_i of Z_ell of degree f_i. The action is scalar via a primitive pth root zeta_i, with exponent chi_i. Define

    M_{i,h} = sum_{g>=h} m_{i,g},
    S_{i,h} = sum_{t=1}^h M_{i,t},
    a_i = min_{h:M_{i,h}>0} v_p(q_i^{M_{i,h}}-1).

These a_i are positive. Trivial-action primary components are permitted without restriction and do not enter the list of types. Independence of characters is unaffected by Frobenius representative choice.

Minimize

    b_I=c-binom(|I|,2)+sum_{i in I}a_i

over all NONEMPTY linearly independent sets I of nontrivial types, even if some have the same prime. Write b_* for this minimum, or +infinity if no nontrivial types exist.

For r=Ln+s, 0<=s<n, define the following function F(r). If b_*>c, F(r)=min(r,r-L+c). Otherwise put j_* = least cardinality of a minimizing I (necessarily j_*>=3), and Q=p^(d-j_*+1)-1+(j_*-1)(p-1). Set

    F(r)=r                  if L<b_*;
    F(r)=r-L+b_*            if L>=b_* and s<n-Q;
    F(r)=r-L+b_*-1          if L>=b_* and s>=n-Q.

**Theorem A (universal lower bound).** For EVERY finite target H of p-rank r,

    v_p |Hom(G,H)| >= F(r).

This includes arbitrary multiplicities, prime powers, dependent characters, and multiple distinct nontrivial isotypic types at one prime.

**Theorem B (exactness).** If b_*>c, or if at most one nontrivial irreducible character type is present at each prime, then the unrestricted minimum equals F(r) at EVERY rank r. In particular this solves all semidirect products of an arbitrary cyclic p'-group by C_p^d, with arbitrary action, including trivial action, dependent or repeated characters on different primes, and arbitrary prime powers.

**Theorem C (more general sufficient sharpness criterion).** Suppose b_*<=c, let j=j_*, and A_*=b_*-c+binom(j,2). Choose an ordered list (ell_t,h_t), t=1..j, of primes of nontrivial types and positive heights, allowing repeated primes. For a type i at ell_t put

    Delta_{t,i}=q_i^{S_{i,h_t}}-1.

Form the integer

    C(list)=p^(-A_*) sum_{independent tuples (i_1,...,i_j),
                                ell_{i_t}=ell_t}
                       product_t Delta_{t,i_t}.             (1)

If some list gives C(list) nonzero modulo p, then the minimum equals F(r) at every rank. This is a sufficient criterion, not a necessity claim. The normalized sum is integral because every independent tuple has sum a_i>=A_* and each Delta has valuation >=a_i, as proved below.

## 2. Isotypic decomposition and epimorphism valuations

Here are the module facts, including the primary-length effect. For a prime ell!=p, let H0 be an exponent bound for its primary component. Over a finite unramified extension of Z_ell of degree f=ord_p(ell), the pth roots of unity exist and are distinct modulo ell: lift the roots in F_{ell^f} by Hensel since p is an ell-unit. In the split group ring modulo ell^H0, the idempotents

    e_chi = p^(-d) sum_{g in P} zeta^(-chi(g)) g

are orthogonal and sum to one by finite character orthogonality. Summing over Frobenius orbits yields idempotents over the base ring Z/ell^H0, by the Galois invariance of their coefficients. This gives the decomposition into trivial and nontrivial orbit components, preserved by all P-invariant subgroups, quotients and equivariant homomorphisms. On a nontrivial orbit component the group ring acts through the unramified ring R_i/(ell^H0): choose g with chi_i(g)=1, and its action generates that ring (the primitive root has degree f over the residue field and the lifted orbit factor has the same degree). Equivalently this follows by the Chinese remainder factorization of the pth-root polynomial into distinct lifted irreducible factors. The elementary divisor theorem over the DVR R_i gives the displayed cyclic summands. Trivial components are ordinary abelian ell-groups. These facts apply also to any P-equivariant quotient of N.

Let K be an abelian p'-group equipped with a P-action alpha for which there is an equivariant epimorphism N->K. Put

    Epi = |Epi_P(N,K;alpha)|,    a=v_p(Epi),
    C=Aut_P(K;alpha),          R_C = p-rank(C).

Let I_act be the set of nontrivial isotypic types surviving in K. For a surviving type i, let k_i be the number of cyclic summands of its quotient component K_i, with lengths h_1>=...>=h_{k_i}>=1. Every homomorphism of R_i-modules from N_i to K_i induces a matrix modulo ell_i. In row t, only the M_{i,h_t} columns of source summands of length >=h_t may be nonzero: a map from a shorter summand has image in ell_i times the target summand. All such allowed residue matrices lift, and their fibers have the same ell-power size because reduction is an additive homomorphism on the finite ell-group of maps. Surjectivity holds exactly when the residue matrix is full row rank, by nilpotent Nakayama. The allowed column spaces are nested as t increases, hence the number of such matrices is

    product_{t=1}^{k_i} (q_i^{M_{i,h_t}}-q_i^{t-1}).

As an epimorphism exists, every factor is nonzero. Its first factor has valuation >=a_i; every other factor is divisible by p since q_i=1 mod p. Thus

    v_p |Epi_{R_i}(N_i,K_i)| >= a_i+k_i-1.             (2)

The p-rank of Aut_{R_i}(K_i) is at most k_i: reduction on K_i/ell_i K_i has ell-group kernel (the endomorphism ideal mapping K_i into ell_i K_i is nilpotent, and its 1+ideal group has ell-power order). The image embeds in GL_{k_i}(q_i), where any elementary abelian p-subgroup is simultaneously diagonalizable over F_{q_i}, so rank <=k_i. For trivial components, equivariant epimorphisms form free orbits under the target automorphism group by postcomposition, so their valuation is at least that automorphism group's p-rank. Decomposing all maps and automorphisms by isotypic components gives

    a - R_C >= sum_{i in I_act}(a_i-1).                 (3)

Also a>=v_p|C|>=R_C by the free postcomposition action, including when K=1. Formula (3) is the effective scalar budget; it retains all source multiplicities and prime-power heights.

## 3. Exact orbit partition with surplus target label dimensions

A necessary precaution for dependent tags: one CANNOT simply replace the ambient normalizer by the preimage of the source character image and also replace its elementary rank in the outer orbit factor. The outer orbit uses the larger stabilizer; doing so naively loses powers of p. The following partition handles this even when Aut(K) is nonabelian.

Fix an elementary abelian E<=H of maximal rank r. Each homomorphism G->H determines K=image(N), an abelian p'-subgroup, and alpha:P->Aut(K) induced by its restriction phi:P->N_H(K) via conjugation. Conversely such phi and an alpha-equivariant epimorphism N->K uniquely define a homomorphism. Group pairs (K,alpha) into E-conjugacy orbits, with representative pair. Let A=alpha(P), an elementary abelian group of dimension j, and kappa:N_H(K)->Aut(K) the conjugation homomorphism. Put

    C=C_Aut(K)(A),
    E'=E intersect kappa^(-1)(C) (inside N_H(K)), dim E'=e,
    H_A=kappa^(-1)(A).

The stabilizer of the pair is exactly E', so the outer factor is p^(r-e). The number of equivariant epimorphisms is constant across this orbit, with valuation a as in Section 2. We count maps phi:P->H_A with kappa phi=alpha, while E' need not lie inside H_A. It normalizes H_A and acts trivially on A.

For any phi:P->H_A, let T be its largest invariant subgroup of E', t=dim T, with P-action tau by conjugation. Set W=kappa(T), w=dim W, U=ker(kappa|T), u=t-w, and

    W'=W intersect A,  w'=dim W',
    T'=T intersect H_A,  T'/U=W'.

Because A centralizes W, these quotient modules are trivial for the P-action. Partition by (T,tau). Conjugation by E' and twists by cocycles in Z^1(P,T') are commuting actions preserving the stratum: the twist values lie in E', so do not change which subgroups of E' are invariant, and lie in H_A, so remain valid maps. If conjugation by x in E' can be compensated by a twist, the compensating values are uniquely determined and force phi(g)x phi(g)^(-1) in E' for all g, hence x in T. Conversely every x in T has its compensating coboundary taking values in U because kappa(x) centralizes A. Thus the stabilizer has size p^t.

On this orbit the labels kappa phi fill the affine translate of S=(T'->W')_* Z^1(P,T') in Hom(P,A), with all fibers of size

    p^(e-t+z(U)),

where z(U)=dim Z^1(P,U), by the same stabilizer and kernel argument as in the [universal orbit proof](tagged-one-unit-gap-agent39.md), Section 4. In particular, if the action on U is nonfaithful, z(U)>=u by its Section 2. The fixed-label contribution (including the outer orbit and epimorphism factors) is then zero or has valuation >=r-w+a>=r.

For faithful U, precomposition by GL_d(F_p) acts freely on these twist/conjugation orbits, since fixing a stratum would fix the faithful action tau on U. For a representative affine label translate let N_surj be its number of surjections onto A, v=v_p(N_surj) when nonzero. The GL stabilizer of a surjection has valuation c-binom(j,2), so the exact contribution of a full GL orbit, including external factors, has valuation

    r-w-delta+c-binom(j,2)+a+v
     = r-w'-delta+b_eff+v,                            (4)
    delta=u-z(U),
    b_eff=c-binom(j,2)+a-(w-w').

All labels in this step lie in A but the stabilizer was the full E'. This is why the surplus w-w' occurs explicitly.

Because W and A commute and are elementary abelian in C, their product has rank w+j-w'<=R_C. By (3),

    a-(w-w') >= j+sum_{i in I_act}(a_i-1).              (5)

The rank j of alpha is the dimension of the span of the surviving nontrivial characters, since a nontrivial component's action kernel is ker chi_i (also for higher exponents and nonsplit residue fields). For j>0 choose any basis I of that span from I_act. Then (5) gives

    b_eff >= c-binom(j,2)+sum_{i in I}a_i = b_I >= b_*.

If j=0, w'=0, v=0, and a>=w, so (4) has valuation >=r-L+c, since delta<=floor(u/n)<=L by the module embedding bound. This includes the trivial kernel case.

## 4. Applying the all-prime residue law

For j>0 use the affine-surjectivity lemma on T'->W' with kernel U. Its exact bound is

    floor((u-n delta+w')/n)+v >= w'-1.

Since t'=u+w'<=t<=r, (4) has valuation at least r-L+b_eff-1. The nonfaithful terms already have valuation >=r. Thus if b_*>c we obtain F(r)=min(r,r-L+c) immediately.

Suppose b_*<=c. The same inequalities give the plateau L<b_* and the universal lower endpoint r-L+b_*-1 for L>=b_*. If a contribution realizes that endpoint, j>0 and b_eff=b_*. By the basis argument after (5), some independent basis I of the active characters has b_I=b_*, hence j>=j_*>=3. Its T',U,W' data satisfy exactly the equality conditions of the scalar-threshold proof (Section 3), since t'<=r and every dimension/valuation inequality must be sharp. In particular no invariant lifts occur, and the projected graded annihilator module has a radical length D with D>=n(v+1)-s, where the small-generator alternatives are l=1 or 2 and h0=0 or 1, v=l-1+h0. The residue-exclusion proof in the [all-prime theorem](tagged-all-primes-exact-agent39.md), Sections 2-6, is solely a statement about this module, the affine labels onto a j-dimensional space, and the relation budget dim K<=s-l. It requires no assumption that the original source has independent tags. Applying that proof forces

    s >= n-Q(j),    Q(j)=p^(d-j+1)-1+(j-1)(p-1).

Since Q(j) is nonincreasing for j<=d, and j>=j_*, it forces s>=n-Q(j_*). At every smaller residue the lower endpoint is excluded term by term. This proves Theorem A.

## 5. Sharpness: weights of actual homomorphisms

First, every rank can be padded by independent rank-one factors of valuation one, without introducing any prime of N. For d>=2, choose a positive integer m coprime to p and |N| with m=1+p mod p^2 and m=1 modulo every prime of N, by CRT. The group ((Z/m)^p/diagonal) semidirect C_p with cyclic shift has p-rank one. Its kernel has no nonzero fixed points for a generator (p is a unit modulo m), and every nontrivial character P->C_p has m^(p-1) lifts by coprime averaging. All maps from N are killed by coprimality. The count 1+(p^d-1)m^(p-1) has valuation exactly one modulo p^2. For d=1 use C_p. This avoids any need for prime-distribution results in padding. If b_*>c, the regular-module p-group witness A_0^L semidirect P with A_0=F_p[P] realizes rank Ln and valuation Ln-L+c for L>c (invertible projections give |GL_d(p)|p^(Ln-L), noninvertible ones are divisible by p^Ln). Otherwise rank-one padding alone gives r. This proves exactness when b_*>c.

Now b_*<=c, j=j_*, and suppose a list as in (1) is chosen. We give both matching endpoint witnesses under the nonzero condition C(list) mod p. Let K_t=R_t/(ell_t^{h_t}) with additive group of size q_t^{h_t}, using the same unramified degree at prime ell_t. Choose independent characters psi_1,...,psi_j on P for the target action rows; they need not be the source representatives. Construct

    H=(direct sum_t K_t) semidirect (M semidirect P),

where the character of M semidirect P acting on K_t is theta_t(m,g)=lambda_t(m)+psi_t(g), with lambda_t an invariant linear functional on M. The regular witness uses M=A_0^L, lambda_t=0; the top-residue witness uses the independent blocks described in the [block-witness theorem](tagged-exact-binary-rank4-agent39.md), Section 6, with the psi_t in disjoint character-variable blocks. The latter has r0=Ln+n-Q(j), module M of dimension r0, and faithful cocycle-label fibers of size p^(r0-L-1), with a p-unit number of full-rank label tuples. Their p-rank computations are unchanged because the kernel direct sum K_t is prime to p, so a Sylow p-subgroup is M semidirect P. For L>=b_*>=j the module lengths and rank inequalities of those constructions apply.

Any homomorphism G->M semidirect P kills N. For fixed phi:P->M semidirect P, let gamma_t=theta_t phi. To lift to H, a map on N must be equivariant for the action gamma_t on each K_t. The P-part has |K_t| lifts for gamma_t nonzero and one for zero by coprime averaging (the fixed subgroup is respectively zero or all K_t). Let T_t be the sum of min(h_t,g) over cyclic summands of the trivial-action ell_t-primary source component. The number of equivariant maps on N into K_t is:
* q_t^{T_t} for gamma_t=0;
* q_t^{S_{i,h_t}} if gamma_t is in the nontrivial Frobenius orbit of a source type i at ell_t;
* one otherwise.

Indeed the matching nontrivial orbit actions identify the corresponding unramified module structures, possibly by a Frobenius automorphism; maps between different types vanish by the orthogonal idempotents. The Hom count into a cyclic R_t/(ell_t^h) is q_t^{sum_g min(g,h)m_{i,g}}. For the trivial type, the target additive group has f_t cyclic summands of length h_t, giving q_t^{T_t}. These lift counts multiply across target summands, even at repeated primes.

Consequently, after removing the constant p-unit product_t q_t^{T_t}, the weight of the labels is

    product_t [1+B_t 1_{gamma_t!=0}]
              [1+sum_{i at ell_t} Delta_{t,i} 1_{gamma_t in O_i}],
    B_t=q_t^{h_t-T_t}-1,                               (6)

where O_i is the Frobenius orbit of chi_i. We work in Z localized at p, so negative exponents of q_t cause no difficulty; B_t is zero or divisible by p. For every i, all Delta_{t,i} have valuation >=a_i: write q^{S_{i,h}} as a product of q^{M_{i,t}}, each congruent to 1 modulo p^{a_i}. At the FIRST h attaining the minimum v_p(q^{M_{i,h}}-1)=a_i, all preceding increments are congruent to 1 modulo p^{a_i+1}; thus v_p(q^{S_{i,h}}-1)=a_i as well. This also proves the promised height selection, without any LTE assumptions.

Expand (6) by sets R of nonzero-label conditions and I of matching-label conditions, and by chosen type i_t for each t in I. For an invertible projection sigma:P->P, untwist the labels by sigma. For each fixed untwisted tuple the number of sigma satisfying all matching conditions is zero unless the untwisted rows indexed by I AND the chosen source characters are both independent. Otherwise it is F_{|I|} times product_{t in I}|O_{i_t}|, with F_l the stabilizer of a surjection onto an l-dimensional space. This follows by fixing each orbit representative choice, which differs by a nonzero scalar and preserves independence. Each |O_i|=ord_p(ell_i) divides p-1 and is a p-unit. Nonzero-label constraints on R are unaffected by sigma. A term with nonempty I therefore has valuation, after extracting the common faithful cocycle fiber size, at least

    c-binom(|I|,2)+sum_{t in I}a_{i_t}+|R|.

For proper nonempty I this exceeds b_* by minimality of j_*. For I empty the valuation is at least c+|R|, exceeding b_* except possibly R empty and b_*=c. In the regular witness with b_*<c this does not tie; when b_*=c simply use the p-group regular witness for the upper endpoint. In the top-residue witness, the untwisted label space has size p^d (block dimensions sum to d), so even the I=R=empty term is strictly higher. This is exactly the empty-set separation in the prior scalar-threshold witness proof.

Thus the only possible leading contributions come from I={1,...,j}, R empty. Their combined coefficient after extracting the common p-power is, up to a p-unit common to the tuple choices, the sum in (1): the stabilizer F_j, the number of full-rank untwisted tuples (one for the regular witness and a p-unit for the top witness), and product_t ord_p(ell_t) are common factors. If C(list) is nonzero mod p, its valuation is exactly A_*, so the faithful total realizes the desired exponent Ln-L+b_* for the regular witness or r0-L+b_*-1 for the top witness.

For a noninvertible sigma, the action on M and every kernel of its invariant functionals is nonfaithful. Fixing the exact labels indexed by R union I imposes at most |R union I| linear functionals on M; every nonempty cocycle fiber has size p^{z(U')} with z(U')>=dim U'>=dim M-|R union I|. Partitioning by the exact labels handles the nonzero and orbit-membership predicates, without any assumption of independence. Every coefficient in (6) has valuation >=|R|+|I|. Thus each nonfaithful term is divisible by p^{dim M}; it cannot cancel a faithful leading valuation strictly below that. For regular ranks with L<=b_* use padding alone, and for L>b_* use the regular witness. For L>=b_* the top witness has valuation below r0. Padding by rank-one factors realizes every rank in each band, as before. This proves Theorem C.

If at most one nontrivial orbit is present at each prime, choose a minimizing independent set I of cardinality j and one target summand at each of its distinct primes, at the first height attaining its a_i. There is only one matching independent tuple in (1), and its product has valuation exactly A_*. Hence C(list) is a p-unit. Theorem B follows, including arbitrary cyclic p'-kernels, for which a_i=v_p(ell_i-1) on nontrivial primary actions. For cyclic components whose action is trivial, there is no nontrivial type, and primes with ell_i not congruent to 1 mod p automatically act trivially.

## 6. What remains for multiple types at one prime

The universal lower bound is not asserted sharp in general without the criterion. For example take p=2, d=3, N=C_ell^3 for a single ell=3 mod 4, with three independent characters each acting on a separate one-dimensional summand. Then j_*=3, a_i=1, and every three-target list in (1) has the same ell. Its independent tuples are the six permutations and all products equal (ell-1)^3 (the source exponent is one, so S_{i,h}=1 for all positive h). Consequently C(list)=6*((ell-1)/2)^3 is even for every list. The sufficient sharpness test fails here. This is NOT a disproof of sharpness of the lower bound against all finite H; asymmetric nonabelian target normalizers might produce other witnesses. The unresolved issue is the interaction of repeated source types at one prime with automorphism-induced cancellations and surplus stabilizer ranks.

Conversely, the criterion does handle genuine repeated primes with distinguishable primary heights. Take p=2, d=3, three independent characters, source modules C_3 for the first, C_3 direct sum C_9 for the second, and C_7 for the third. All effective a_i=1, so b_*=c=3 and j_*=3. Choose ordered target list (3,1),(3,2),(7,1). The two assignments at prime 3 contribute (2*26+8*2), and the factor at prime 7 is 6. The normalized sum (2*26+8*2)*6/8=51 is odd. Theorem C therefore proves exactness at every rank for this source despite the repeated prime. This shows why primary lengths, not merely the characters and total multiplicities, matter for sharpness.

## 7. Evidence and limits

[AbelianTagBudget39.lean](../sims/AbelianTagBudget39.lean) checks seven declarations: centralizer surplus budget, effective weight, orbit arithmetic, minimizing-basis equality, residue exclusion, and the two concrete repeated-prime criterion values. Lean 4.36.0-rc2: all seven PASS; standard axioms only. [abelian_tag_weights39.py](../sims/abelian_tag_weights39.py) checks 513 small primary-type matrix families (390,879 actual residue matrices by modular Gaussian elimination) and 6,328 height-valuation families, plus the two concrete repeated-prime criterion examples. All pass. The diagnostics are corroborating, not premises.

In all proofs above the scalar-budget and counting arguments are analytic. The all-prime affine residue bound is a prerequisite, not re-proved here. Independent review is needed of both the prerequisite and this larger generality (especially the pair stabilizer and surplus W/W' accounting). No external priority or original-problem count claimed.
