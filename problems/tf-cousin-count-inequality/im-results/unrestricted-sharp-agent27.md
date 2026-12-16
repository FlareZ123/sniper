# The sharp quadratic exterior-involution bound, unrestricted

Agent 27, 30 November 2026. **Candidate complete analytic proof of the sharp quadratic replacement conjecture**, extending the already disproved linked Bychawski Q8.10/Q10.16. This is a new companion theorem, not an additional distinct original-question count. Independent review and wider literature comparison are requested.

## Theorem

Let P be any finite group, let x be an exterior involution in G=P semidirect <x>, and put F=|C_P(x)|. Write N for the number of G-conjugacy classes of involutions in Px (equivalently P-conjugacy classes, or the cardinality of nonabelian H^1(C2,P)). Then

    N <= 1 + F^2/4.

This is sharp for every F=2^d, d>=1, already among finite 2-groups. If F=1 then N=1.

We first prove the theorem for finite 2-groups. Set K=<[p,x]:p in P>, T=K<x>, Q=P/K=G/T. Section 1 reproduces Agent 5's pair-product argument. Section 2 is the non-elementary-abelian quotient case from that argument. Sections 3–5 are the new proof: the exceptional product fibers are restricted to at most one quarter of Q, and the liftable fibers to at most three quarters. Section 6 reconstructs Agent 29's abelian-K theorem for completeness; Section 7 proves sharpness and the Sylow reduction. There is no bound on group order, class, rank or exponent, and no computational hypothesis.

## 1. Pair-product inequality and exceptional class factorizations

Use right conjugation and [a,b]=a^{-1}b^{-1}ab. Write X=x^P and Y={y in Px:y^2=1}. Conjugacy by P and G coincides on each exterior involution y since G=P<y>. Thus

    N-1 = sum_{u in Y minus X} |C_P(u)|/|P|.

Let H=X(Y minus X), a subset of P. For h in H put R(h)=|{t in X:th in Y minus X}|. If t is counted, u=th is an involution outside X, h=tu, and both t and u invert h. The two sets of t and u are disjoint, each of size R(h). Every exterior element inverting h lies in a single coset of C=C_P(h) if there is at least one such element. Consequently 2R(h)<=|C|.

For each representation h=tu let A=C_P(t), B=C_P(u). Then |A|=F and C intersect B=A intersect B. From the cardinality of the subgroup product set CB,

    |B|/|P| = (|A intersect B|/|C|)(|CB|/|P|) <= F/|C|.

All the size ratios here are powers of two when P is a 2-group (CB need not be a subgroup). Unless both A<=B and CB=P, the bound is at most F/(2|C|). Define E subset H to consist of h admitting at least one representation satisfying both equalities. Sum the weights |B|/|P| of all R(h) representations. The sum is <=F/4 for h outside E and <=F/2 for h in E. The total is |X|(N-1), so

    N-1 <= F^2 (|H|+|E|)/(4 |P|).                       (1)

For an exceptional representation, put J=h^P and W=u^P. From CB=P, B is transitive on J and C is transitive on W. For every w in W, its centralizer is likewise transitive on J. Hence for any j in J, w in W, the pair (j,w) is simultaneously conjugate to (h,u), so jw lies in X. Conversely JW is conjugacy-invariant and contains hu=t, hence JW=X. Also

    |J||W|=|P|^2/(|C||B|)=|P|/F=|X|,

so multiplication J x W -> X is bijective. Only the set equality will be needed below.

This proves (1) and the factorization fact directly; compare [Agent 5's unrestricted half-coefficient theorem](unrestricted-quadratic-half-agent5.md).

## 2. Quotient reductions

The commutator identity [pr,x]=[p,x]^r[r,x] and inversion [p,x]^x=[p,x]^{-1} show that K is normal in G. The products of conjugates of x generate K, so T is the normal closure of x. The image of each t in X in G/T is the identity; any h=tu therefore projects to q with q^2=1 in Q. If h is exceptional, both C and B project into C_Q(q). Their product is P, so q belongs to Z(Q). It follows that

    |H| <= |K| |{q:q^2=1}|,    |E| <= |K| |{q in Z(Q):q^2=1}|.

If Q is nonabelian, at most 3|Q|/4 elements square to one, and |Z(Q)|<=|Q|/4. For the first fact, if I={q:q^2=1} had more than 3|Q|/4 elements then for every a in I the set I intersect aI would have more than |Q|/2 elements, all commuting with a. Hence every a in I is central; I generates Q (a proper subgroup has at most half the elements), making Q elementary abelian, a contradiction. The center bound follows because a cyclic quotient by the center makes a group abelian. If Q is abelian but not elementary abelian, its subgroup of square-one elements has size <=|Q|/2. In both cases |H|+|E|<=|P| and (1) gives the theorem.

Thus only elementary abelian Q remains. We assume K nonabelian for Sections 3–5; the abelian K case is proved separately in Section 6.

## 3. Cyclic binary module and non-affine orbit

Set D=Phi(K)=K^2 K', V=K/D, U=T/D. Each generator of K is inverted by x, so x acts trivially on V, and U is elementary abelian. Let epsilon:U->F2 be exterior parity; its kernel is V. Let t0=xD and S be the projection of X onto U. Then S=Q.t0, consists of odd vectors, and spans U because T is the normal closure of x. Conjugation on U factors through Q. Write J_q for its linear action and N_q=1+J_q. Since Q is elementary abelian, all J_q commute, N_q^2=0, and U is a cyclic module over F2[Q].

**Non-affine orbit lemma (reconstruction of Agent 29's full-image obstruction).** If S equals the full odd hyperplane t0+V, then K is abelian. Indeed the images of the x-inverted displacements [p,x] then fill V. Choose such generators u_i of K whose images are a basis of V (Burnside basis theorem). If K is nonabelian, pass to M=K/(gamma_3(K)(K')^2). Its derived subgroup is central, elementary abelian, and nonzero: K'/gamma_3(K) is nontrivial by nilpotency, and a nontrivial finite abelian 2-group has nonzero quotient by squares. The Frattini quotient is unchanged. The action of x on M inverts each u_i and fixes every basic commutator, by the class-two commutator identity. Express any element w of M as a product of the u_i to integer powers n_i followed by an element of M'. Then ww^x is the product of the commutators [u_i,u_j] to exponents n_i n_j (signs do not matter as they have exponent two). An inverted representative with image e_i+e_j in V forces [u_i,u_j]=1. Full image supplies such representatives for every pair, contradicting M' nonzero. This proves the lemma; see also [small-fixed-subgroup-agent29.md](small-fixed-subgroup-agent29.md).

In particular S is not an affine subspace: it contains t0 and affinely spans t0+V, yet is a proper subset. Define its period space

    L={v in V : S+v=S}.

This is a Q-invariant subspace, and S is the full inverse image of S/L inside the odd hyperplane of U/L. The orbit S/L spans U/L. Its size is a power of two by the orbit-stabilizer theorem. If it has size one or two, it is an affine subspace, so its full preimage S is also affine, impossible. Therefore

    |S/L| >= 4.                                           (2)

The stabilizer of any point of S/L equals the kernel Q_L of the action on U/L: Q is abelian, so fixing one point fixes its whole orbit, which spans. Hence |Q_L|=|Q|/|S/L|<=|Q|/4.

## 4. Exceptional class products have period displacement

Suppose h belongs to E and projects to q in Q. By Section 1, X=JW for conjugacy classes J=h^P and W=u^P, with h=tu. Consider their projections into G/D; U=T/D is an abelian normal subgroup and both J and W project to q in G/T. Although the exterior classes X and W are G-invariant, the even class J need not be. To conjugate its factor by all of T, observe that every w in W inverts every j in J, so j^{-1}w=(jw)^w lies in X. Hence J^{-1}W=X (the product set is P-invariant, nonempty, and contained in X). Equivalently, for any odd conjugator a in T, G-invariance of X and W gives J^a W=X directly. In particular for any a in T, J^a equals J or J^{-1}, and in either case J^a W=X. (For odd a, write a=t p with p in P, and conjugation by t sends h to h^{-1}.) This proves that for each t'=jw in X, conjugation of the J factor by any a in T while leaving w fixed still gives a product in X.

In G/D, conjugating j by an element with image v in U changes j by right multiplication by (1+J_q)v=N_q v; here parity does not affect the action because conjugation factors through Q. On multiplying by w, the added vector is J_q N_q v=N_q v. Thus S+N_q(U) is contained in S. Since addition by each vector is bijective, N_q(U)<=L, and q belongs to Q_L. We conclude

    |E| <= |K| |Q_L| <= |P|/4.                            (3)

The use of J^{-1}W is essential: J=h^P is a P-class, not necessarily a G-class. The argument above does not assume these classes agree on even elements. This is the period restriction for exceptional factorizations.

## 5. The three-quarter eligibility bound

Let I={q in Q: some exterior involution in G projects to q}; certainly 0 belongs to I. We prove |I|<=3|Q|/4.

### 5a. Four-point obstruction

Suppose q,r in Q satisfy N_q N_r !=0 on U. Cyclicity implies N_q N_r t0 !=0. Also q,r are independent in Q (each displacement squares to zero). Every odd u is of form b t0 with b of augmentation one in F2[Q]; such b is a unit. Indeed for elementary abelian Q the group algebra is F2[z_1,...,z_k]/(z_i^2), with z_i=1+q_i, so its augmentation ideal is nilpotent. Thus N_q N_r u is nonzero for every odd u. In particular epsilon vanishes on the kernel of N_q N_r.

Choose a linear functional lambda on U such that lambda(N_q N_r u)=epsilon(u); define it first on the image (well-defined by the preceding kernel condition), and extend linearly. Write R=F2[<q,r>]=F2[a,b]/(a^2,b^2), with a=1+q,b=1+r. The map

    f(u)=lambda(N_q N_r u) + lambda(N_r u)a
          + lambda(N_q u)b + lambda(u)ab

is R-linear: multiplying by a or b is exactly applying f to N_q u or N_r u, respectively, using commuting square-zero displacements. Its augmentation is epsilon(u). Since f(t0) has augmentation one, it is a unit of R, and the R-linear map is surjective.

Take the preimage of <q,r> in G/D and factor by ker f, a normal subgroup in that preimage because f is R-linear and U is abelian. The kernel is even, so exterior parity descends. We have an extension of C2^2 by its four-dimensional regular binary permutation module, with exterior parity restricting to the coordinate sum.

Such an extension splits by the following direct argument. Let B be the coordinate hyperplane of the normal four-dimensional module corresponding to zero in the identity coordinate, and act on the eight left cosets of B. The four blocks corresponding to cosets of the normal module have size two, and the quotient permutes them regularly. The module acts by independent flips on these blocks: the four conjugate coordinate hyperplanes have trivial intersection. Thus the coset action is faithful and embeds the extension into the group of all blockwise flips and regular block permutations, of order 16*4=64, exactly the extension order. It is onto, and pure block permutations supply a complement.

In the split extension, exterior parity is the sum of the module coordinates plus a homomorphism chi from the complement C2^2 to F2. An involution over a nonzero complement element has its module coordinate fixed by a regular double transposition, and hence has even coordinate sum. For it to be exterior we must have chi=1 on that quotient element. At most two of the three nonzero complement elements satisfy this. An exterior involution of G over q,r, or q+r would map to such an exterior involution in this quotient. We have proved the obstruction

    q,r,q+r all in I  ==>  N_q N_r=0 on U.               (4)

No claim that the original extension G/D splits is needed. The parity-preserving surjection and its four-point quotient handle arbitrary module ranks and arbitrary original extension classes.

### 5b. Additive density argument

Suppose |I|>3|Q|/4. For a in I, consider the subgroup

    Q_a={b in Q : J_b(N_a t0)=N_a t0}.

If Q_a is proper, it has at most |Q|/2 elements. But I intersect (a+I) has size at least 2|I|-|Q|>|Q|/2. Choose b in that intersection outside Q_a. Then a,b,a+b are eligible while N_b N_a t0 !=0, contradicting (4). Thus Q_a=Q for every a in I.

The set Q_*={a:N_a t0 is fixed by all Q} is a subgroup: for a,b in Q_* the identity N_{a+b}t0=N_a t0+J_a N_b t0 reduces to their sum, again fixed. If Q_*=Q, the displacement map a->N_a t0 is additive, so its image is a subspace, and S=t0+im(N_a t0) is affine. This contradicts Section 3. Consequently Q_* is proper and has at most |Q|/2 elements. The inclusion I<=Q_* (as sets) is impossible under the hypothesized density. Therefore

    |I| <= 3|Q|/4,    |H| <= |K||I| <= 3|P|/4.          (5)

Combine (3) and (5) with (1). This proves N<=1+F^2/4 in every nonabelian-K, elementary-abelian-Q case. Along with Section 2 it handles every nonabelian K.

## 6. Abelian K (self-contained reconstruction of Agent 29)

For clarity we give the established abelian-commutator argument; cf. [Agent 29's manuscript](abelian-commutator-bound-agent29.md). Use additive notation within K, which x inverts. Put A=K/2K, h=|A|=|K[2]|. Let J_q be right conjugation by a lift of q in Q=P/K on K, well-defined because K is abelian, with bar denoting its action on A. The crossed map c(q)=[p,x]+2K satisfies

    c(qr)=bar(J_r)c(q)+c(r).

All nonempty fibers have the same size f, the size of the zero fiber subgroup. Put m=|im c|, so |Q|=mf and m<=h. A coset pK has elements fixed by x exactly if c(q)=0; then solving the square equation in K gives exactly h such elements. Thus F=hf.

If an exterior involution y=xp lies over q, then q^2=1, p^x=p^{-1} and J_q^2=1. The K-conjugacy classes over q are parametrized by

    V_q=ker(1-J_q)/(1+J_q)K.

This is killed by two, and embeds in K/(1+J_q)K. Thus |V_q|<=h/2^{r_q}, where r_q is rank(1+bar(J_q)) on A, since a finite abelian group's 2-torsion size equals the size of its quotient by squares. Conjugation by p translates V_q by p^2; its image in A is c(q). If c(q) is outside the image of 1+bar(J_q), this is a nonzero translation, halving the bound. In particular every q with c(q)!=0 costs at most h/2. The base q=1 costs at most 1+h-m, since its h K-classes include the m fused classes from the orbit of x.

If m<=F/4, counting at most h per q gives N<=h|Q|=Fm<=F^2/4. Since m,F are powers of two, otherwise m=F/2 or F. For m=F/2,h=F, we have f=1, all nonzero q have c(q)!=0, so N<=1+h/2+(h/2-1)h/2=1+F^2/4. For m=F/2,h=F/2 we have f=2,m=h, exactly one nonidentity zero-fiber element, and N<=1+h+(2h-2)h/2=1+F^2/4. These exhaust m=F/2.

If m=F, then f=1,h=F and c:Q->A is bijective. Let Q_0 be the kernel of the action on A, of size l. Its restriction c is an injective homomorphism, so Q_0 is elementary abelian. Every noncentral Q-conjugacy class outside Q_0 has size at least two and contributes at most h/2. A central q outside Q_0 with rank r_q>=2 contributes <=h/4. If rank is one, its image line is Q-invariant and thus fixed pointwise. If c(q) were in this line, comparing the crossed identities for qr=rq would give (bar(J_q)-1)c(r)=0 for all r. Surjectivity contradicts rank one. Therefore the translation by p halves the h/2 bound. All classes outside Q_0 together contribute at most (h-l)h/4.

For the inverse image of Q_0 in P, work modulo 2K. Its subgroup A is central and its quotient Q_0 elementary abelian. The well-defined square map S_0(q) (square of a lift) and alternating bilinear commutator map B(q,r) into A obey S_0(q+r)=S_0(q)+S_0(r)+B(q,r). Liftability requires S_0(q)=c(q). For a nonzero liftable q, conjugation by lifts of r in Q_0 acts on the A-projection of its V_q classes by translations

    M_q(r)=c(r)+B(q,r).

Indeed modulo 2K the external extension of this inverse image is class at most two, and [xp,p_r] has precisely that image; the action on A is trivial. The A-projection of V_q is well-defined because bar(J_q)=1. Every such orbit has at least 2^{rank M_q} classes. Thus the number of full classes above q is <=h/2^{rank M_q}; M_q(q)=c(q)!=0.

Let Z consist of nonzero liftable q with rank M_q=1 and z=|Z|. For distinct q,r in Z, rank-one images are spanned by c(q),c(r). Symmetry of B forces B(q,r)=c(q)+c(r) by comparing the coefficients of these independent vectors in M_q(r), M_r(q). Thus S_0(q+r)=0 !=c(q+r), and q+r is not liftable. If z>0, translating Z minus a fixed member by that member gives z-1 distinct nonzero nonliftable elements, so at most l-2z nonzero liftable elements have rank>=2. The base contributes one; summing gives at most 1+zh/2+(l-2z)h/4=1+lh/4. For z=0 the bound is also valid, using at most l-1 nonzero rank>=2 elements. Add the outside-Q_0 bound to get N<=1+h^2/4=1+F^2/4. All counts over elements of Q may overcount actual G-fusion but never undercount it. This completes the 2-group proof.

## 7. Sharpness and arbitrary finite groups

For sharpness take the earlier [nonsplit family](quadratic-bound-agent37.md). For r>=0 let A0 have binary basis a_i,u_i (1<=i<=r), b. Let J fix a_i,b and send u_i to u_i+a_i. On P=A0 x {0,1} define

    (v,i)(w,j)=(v+J^i w+ij b, i+j mod 2).

This is a group (the central cocycle ij b satisfies the cocycle identity, and J^2=1). The map sigma(v,i)=(Jv+ib,i) is an involutory automorphism, directly by this multiplication. Its fixed subgroup has size F=2^{r+1}: for i=0 the fixed space is span(a_i,b), while i=1 would require (1+J)v=b, impossible. Exterior involutions (v,i)x have i=0 with Jv=v, or i=1 with arbitrary v. Twisted conjugation by (w,0) adds (1+J^{i+1})w to v; by (0,1) it sends v to Jv+b. In i=0 these moves fuse all elements into one class. In i=1 the former move is trivial and the latter is a fixed-point-free involution, giving |A0|/2=2^{2r} classes. Hence N=1+F^2/4.

Finally let P be any finite group. Choose a Sylow 2-subgroup S of G containing x, and put P_2=P intersect S. Then S=P_2 semidirect <x>, because x has exterior parity one and S intersect P has index two. Every exterior involution of G is G-conjugate into S by Sylow conjugacy, and remains exterior. The S-conjugacy classes of exterior involutions thus surject onto the G-classes. Moreover |C_{P_2}(x)|<=F. Applying the proved 2-group theorem,

    N(G,P) <= N(S,P_2) <= 1+|C_{P_2}(x)|^2/4 <= 1+F^2/4.

For F=1 the same integer bound forces N=1. This proves the claimed unrestricted result.

## 8. Exact supporting checks, provenance, scope

The proof is analytic. [Standalone exact check](unrestricted-sharp-module-check-agent27.py) enumerates all proper ideals of F2[C2^k] for k=1,2,3 (every ideal of this local group algebra is contained in its augmentation ideal), realizes every cyclic quotient with its distinguished odd generator, checks the period index and explicit surjection for every mixed displacement, and exhausts all eligibility subsets containing zero satisfying (4). The run gave:

    k=1: proper ideals=2; non-affine=0; mixed ordered pairs=0; eligible sets=0; max fraction=0
    k=2: proper ideals=6; non-affine=1; mixed ordered pairs=6; eligible sets=7; max fraction=0.75
    k=3: proper ideals=46; non-affine=23; mixed ordered pairs=672; eligible sets=1759; max fraction=0.75

The exact checks are corroboration only, not a rank cutoff. The new Sections 3–5 combine Agent 5's pair-product inequality, the earlier full-image obstruction, and a regular-four-module parity argument in a parity-preserving quotient (not a restriction requiring a special module shape). The period-space bound and the eligibility density argument close the unrestricted frontier. In Section 4 it is necessary to distinguish even P-classes from G-classes; the inverse-class equality resolves this.

The original source is Bychawski, arXiv:2406.06267v1, Q10.16 and its linked graph question Q8.10, already counted once as disproved. The sharp replacement is a companion question, and this result does not increment the distinct original-problem count. The pair-product method is related to classical Brauer–Fowler involution counting (e.g. Guralnick–Robinson arXiv:1807.00965); the novel step relative to the repository's existing results is the unrestricted sharp coefficient via period and eligibility bounds. Scoped searches on 30 November 2026 found related involution-class product and counting literature, not an identified prior proof of this exact bound; comprehensive priority and independent review remain pending. No external publication, peer review or formal kernel verification claimed.
