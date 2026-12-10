# Repeated simple tags: an exact odd-prime law and the binary three-tag obstruction

Agent 27, 2026-12-10, issue #4273. This is a new quantitative companion to the Wang homomorphism-count question, not a resolution/count of that original question. It treats the repeated-prime cancellation left open in Section 6 of [A39's abelian-kernel theorem](abelian-kernel-tag-minimum-agent39.md) (blob dce31b6d0023288876d459817878573be2c12c0c). In particular the binary three-tag example there has the full elementary-abelian correction, not the lower endpoint of A39's general abelian-kernel bound.

> **Subsequent strengthening (same invocation).** [Binary paired normalizers](binary-pairing-agent27.md) supersedes the binary bound (2) below with a universal one-unit gap, proves full correction whenever the factorial-weighted minimum exceeds c (including four same-prime tags), and constructs a larger exact top window for repeated-prime minimizing vectors. [The third checkpoint](repeated-binary-exact-agent27.md) proves the matching residue exclusion, completing the exact binary formula. The odd-prime statement and the historical proof below are unchanged.

## 1. Statements

Let p be prime, P=C_p^d (d>=1), n=p^d, c=binom(d,2). For each of finitely many distinct primes ell != p choose k_ell>=1, put f_ell=ord_p(ell), q_ell=ell^f_ell, and choose a primitive pth root zeta_ell in F_{q_ell}. (For p=2, f_ell=1.) The source is G=N semidirect P, where N=product_ell (F_{q_ell},+)^{k_ell}, and P acts on the ith summand at ell by zeta_ell^{chi_{ell,i}}, with ALL k=sum k_ell characters chi_{ell,i}:P->F_p linearly independent. Thus each source isotypic component is one simple module, but arbitrarily many independent simple types may have the SAME prime. No restriction is imposed on the finite target H. Write nu(r)=min_{rank_p(H)=r} v_p |Hom(G,H)|.

For an integer vector J=(j_ell), 0<=j_ell<=k_ell, put j=sum j_ell and

    a_ell = v_p(q_ell-1),
    B_J = c-binom(j,2)+sum_ell (j_ell a_ell + v_p((k_ell)_{j_ell})),
    m_J = sum_ell floor(j_ell/2),

where (k)_j=k(k-1)...(k-j+1) and (k)_0=1. The empty vector has B_0=c. For j>=3 set Q(j)=p^(d-j+1)-1+(j-1)(p-1). Define the attainable symmetric witness function

    F(r)=min(r, r-floor(r/n)+c,
                 min_{J:j>=3} [r-floor((r+Q(j))/n)+B_J]).       (1)

Empty minima are omitted. Equivalently, if b=min_{J != 0} B_J>c (or there is no nonempty vector), F(r)=min(r,r-floor(r/n)+c). Otherwise choose j_* least total cardinality among minimizers of B_J, and for r=Ln+s, 0<=s<n,

    F(r)=r                         if L<b;
    F(r)=r-L+b                     if L>=b and s<n-Q(j_*);
    F(r)=r-L+b-1                   if L>=b and s>=n-Q(j_*).

The first strict saving is (b+1)n-Q(j_*). In this description j_*>=3 since a_ell>=1.

**Theorem A (odd p).** For every odd p, nu(r)=F(r) for ALL ranks r. The factorial term is essential, not a heuristic count of witnesses. It applies even to nonsplit simple tags (f_ell>1). The residue-sensitive affine-module bound used in the proof is A39's all-prime lemma, explicitly identified in Section 3; its full prior independent review remains pending.

**Theorem B (binary permutation refinement).** Let p=2. For all r,

    min(F(r), min_{J:m_J>0} [r-floor((r-m_J)/n)+B_J-m_J]) <= nu(r) <= F(r),       (2)

where the shifted floor is an ordinary signed integer floor. In particular if B_J>=c+1 for every j>=3 and B_J-m_J>=c for every m_J>0, then nu(r)=min(r,r-floor(r/n)+c) at every rank. The proof of this full-c corollary needs only the basic affine-module bound and the binary translation obstruction proved below, not the deeper all-prime residue lemma.

**Corollary (A39's concrete obstruction resolved).** Let p=2, d>=3, k=3 and at least two tags have the same prime. Then the exact minimum is min(r,r-floor(r/2^d)+binom(d,2)). For example G=(S_3)^3 has nu(r)=min(r,r-floor(r/8)+3), and its first strict saving is r=32. A39's prior abelian-kernel lower bound for this source allowed a first strict saving at r=29. Thus the factorial cancellation is unavoidable against ALL finite targets, including nonabelian normalizers.

For an odd-prime example take p=3, d=k=4, ell=7 and four independent scalar tags at this one prime. Then n=81, c=6, B_4=5, Q(4)=8; the first strict saving is 478, rather than 397 from the lower bound without the factorial.

## 2. Partition by the action subgroup, rather than the action map

Fix E<=H elementary abelian of maximum rank r. A homomorphism G->H determines K=image(N), phi:P->N_H(K), and alpha=kappa phi, where kappa:N_H(K)->Aut(K) is conjugation. Group the pairs (K,A), where A=alpha(P), into E-conjugacy orbits. Fix a representative pair for which some equivariant epimorphism N->K exists. As every source isotypic component is simple and distinct (the independent character condition), any equivariant quotient K is the direct sum of j_ell of these types at ell. This follows by the coprime character decomposition or by the idempotents of F_ell[P]. In particular the character representatives of the faithful action of A on K form a basis of A^*, and dim A=j. K_ell has F_ell-dimension f_ell j_ell. Its A-module decomposition is multiplicity-free, and A acts as the full product of cyclic pth-root groups on its simple summands.

The centralizer C_Aut(K)(A) is product_ell (F_{q_ell}^*)^{j_ell}. Its unique maximal elementary abelian p-subgroup is A. The normalizer acts on the character basis by monomial matrices, permuting summands at a common ell and multiplying each character by a power of ell modulo p. Indeed a conjugating automorphism maps the corresponding irreducible A-module to an irreducible module of the twisted action; its Frobenius orbit determines that module. The action on A factors injectively modulo the centralizer into product_ell (C_{f_ell} wr S_{j_ell}). A p-subgroup of this monomial group injects into the permutation quotient since all f_ell divide p-1.

For each surjection alpha:P->A let e(alpha) be the number of alpha-equivariant epimorphisms N->K. Put e(alpha)=0 also for nonsurjective labels. The basis of A^* pulls back to an ordered independent family. It must, for e(alpha)>0, choose distinct source types at each ell and a Frobenius representative in each chosen orbit. Conversely any such choice defines exactly one surjective alpha. Each matching simple source summand can be mapped to its target by q_ell-1 equivariant isomorphisms; no other homs to that target summand are nonzero. Thus each positive e(alpha) equals product_ell (q_ell-1)^{j_ell}, and the total

    S_A = sum_{alpha:P onto A} e(alpha)
        = product_ell (k_ell)_{j_ell} [f_ell(q_ell-1)]^{j_ell}.       (3)

Its valuation is exactly the scalar/factorial sum in B_J. This counts maps, not just unordered actions. We now show why the entire factorial persists for odd p even when the target normalizer can permute characters.

Let H_A=kappa^{-1}(A) inside N_H(K), and E'=E intersect N_H(K,A), where N_H(K,A) means the inverse image of N_Aut(K)(A). Write e'=dim E'. The outer orbit factor is p^(r-e'). Count phi:P->H_A with weight e(kappa phi). For each phi, let T be its largest invariant subgroup of E', i.e. intersection of all phi(g)-conjugates of E'. Write tau for the P-action on T by conjugation. Define

    T0=T intersect H_A, U=ker(kappa|T), W=kappa(T0)<=A,
    u=dim U, w=dim W, h=dim T/T0, t=u+w+h.

The subgroups T0,U are P-invariant. W is a trivial P-module. Since an elementary abelian p-subgroup of GL_{f_ell j_ell}(ell) has rank at most j_ell (diagonalize over an algebraic closure, use Frobenius orbits of length f_ell for nontrivial eigencharacters, and faithfulness), we have w+h=rank(kappa(T))<=j. Also h is the rank of the permutation image of kappa(T) in the normalizer quotient. For p=2, h<=m_J: an elementary abelian permutation group on a set has orbits of sizes 2^b, with kernel intersection trivial, so its rank is at most sum b<=sum floor(2^b/2) over nontrivial orbits. Apply to each prime block.

Partition by (T,tau). Within a stratum the commuting operations conjugation by E' and left twist by a cocycle in Z^1(P,T0) preserve T,tau and maps into H_A. Indeed the twists lie in E', so conjugating any subgroup of E' by the twisted map yields an invariant subgroup exactly when it did before, and the action there is unchanged. E' normalizes H_A and is abelian. A combined conjugation and twist fixes phi exactly for x in T with its uniquely determined compensating coboundary: if compensation exists, all conjugates of x by phi(P) lie in E'; conversely for x in T the coboundary takes values in T0 because kappa(x) normalizes A. Thus an orbit O has size p^(e'-t+z(T0)), with z(V)=dim Z^1(P,V).

Let gamma=kappa phi and S=(T0->W)_* Z^1(P,T0) <= Hom(P,W). The kernel of this cocycle map is Z^1(P,U). The label set of O is the union of affine translates beta gamma+S, beta ranging over the monomial image of E'. This image fixes W pointwise, since E' centralizes T0, and thus fixes S pointwise. Distinct translates are disjoint, have the same number N_surj of surjective labels, and have identical sums of e(alpha) (conjugation of K gives equivariant bijections). All individual labels in the union have the same fiber size by transitivity of the combined group action. Consequently, regardless of how many distinct translates occur,

    # {phi in O : kappa phi surjective} = p^(e'-t+z(U)) N_surj,
    sum_{phi in O} e(kappa phi) = p^(e'-t+z(U)) sum_{gamma+S} e(alpha).       (4)

Indeed the number of distinct translates cancels between total label cardinality and either the number of surjections or the weight sum. This is the key difference from fixing an action map in the outer orbit.

If tau on U is not faithful, z(U)>=u by the module embedding bound in Section 3. Multiplying the second formula by the outer factor gives valuation at least r-w-h+sum j_ell a_ell>=r (zero contributions omitted). For faithful U, GL_d(F_p) acts freely on these twist/conjugation orbits by precomposition: fixing an orbit would fix the action tau on U. For any one surjective label, the number of precompositions carrying it to any specified surjection alpha:P->A is p^{j(d-j)} |GL_{d-j}(p)|, of valuation c-binom(j,2). Summing the weighted counts over a full GL orbit via (3)-(4), and including the outer orbit factor, yields exact valuation

    r-h-w-delta+B_J+v,       delta=u-z(U), v=v_p(N_surj).       (5)

Only N_surj>0 matters. We may choose a representative with gamma surjective in gamma+S by a twist. No target solvability, normality of E, or injectivity of phi was assumed.

## 3. The affine dimension budget, and a binary strengthening

We record the exact input from A39 and prove the additional binary implication. Let R=F_p[P], with augmentation ideal m, n=dim R; M0 is any finite R-module with trivial quotient W of dimension w and kernel U. Let S be the image of its cocycles in Hom(P,W), A any trivial space of dimension j containing W, gamma+S an affine translate in Hom(P,A), and N_surj>0 as above. Write q=u-n delta. The basic estimates are

    q>=0,  delta<=floor(u/n),
    floor((q+w)/n)+v>=w-1.                            (6)

If the P-action on U is nonfaithful, z(U)>=u. In particular if dim M0<=R0, then w+delta-v<=floor(R0/n)+1. For j=0 the improved bound without +1 is immediate.

For clarity, the module embedding proof of these facts and of the strengthening below follows. The group algebra is F_p[x_1,...,x_d]/(x_i^p), socle spanned by omega=product x_i^{p-1}. Pairing by coefficient of omega identifies R with its dual, which is injective by the exact vector-space duality adjunction. A module V embeds in R^a with a=dim V^P: dualize a minimal generator surjection, using nilpotent Nakayama. The embedding has full socle. With V=U, let F=R^a and Q=F/U, h'=dim Q^P. Cocycles in F are coboundaries (regular modules are coinduced; explicitly in the functions-on-P realization a cocycle b satisfies b(g)(x)=b(x^{-1}g)(1)-b(x^{-1})(1)). Those taking values in U arise from potentials whose class is in Q^P, modulo F^P. Thus z(U)=u+h'-a, delta=a-h'. Embed Q in R^{h'} with full socle; its codimension is q=u-n delta. If a nonidentity g acts trivially on U, then U<=F^{<g>}=(g-1)^{p-1}F<= (g-1)F. Hence dim Q/(g-1)Q=an/p. This is also dim Q^{<g>}<=h'n/p by embedding, so delta<=0.

First suppose M0 has no invariant lifts of nonzero W. Its embedding extending that of U into F is injective because every nonzero module has nonzero socle, and all invariant vectors of M0 lie in U. Then W identifies with a subspace of Q^P. Choose coordinates of R^{h'} so W spans its first w socle lines. As in [A39's one-unit lemma](tagged-one-unit-gap-agent39.md), Section 3.1 (blob 86f7dde35f57ad5d63663e0beaaabf471b4cd0e6), the annihilator C=Q^perp has dimension q and lies in m R^{h'}. The image S is the orthogonal complement of the degree-one projection of C on the first w coordinates: potentials with m-times their image in W lie in the second socle layer spanned by omega, omega/x_i, and pairing with omega/x_i reads the degree-one relation. This proves the claimed correspondence of all cocycle label constraints, not just a dimension estimate.

Let K0=ker(P -> A/W) under gamma. The quotient map is onto, and gamma+s is onto A iff its restriction to K0 is onto W. Subspace Mobius inversion on W^* gives the number of surjections as a sum over Y<=W^*, dim Y=l, of the weights (-1)^l p^{binom(l,2)} times the numbers of labels annihilated by Y on K0. Each nonempty such label set is an affine space of size p^h0, where h0=dim {s in S:Y annihilates s(K0)}. Choose coordinates adapted to Y, project C to the remaining w-l coordinates to obtain C'. The first radical layer of R^{w-l}/C' has dimension H=dim(S intersect Hom(P,Ann(Y)))<=h0, by the degree-one pairing. Its radical is generated by H elements of m times the module. Each cyclic such submodule has dimension at most n-1 (omega annihilates it). So q>= (w-l-H)(n-1), whence

    floor((q+w)/n)+h0+binom(l,2) >= w-l+binom(l,2) >= w-1.

(The first inequality uses q+w>=n(w-l-h0)+l+h0.) Every summand has this valuation bound, proving (6).

**Binary translation obstruction.** Suppose p=2, j>=3, and ker(S -> Hom(K0,W)) is nonzero. Then the +1 in (6) disappears:

    floor((q+w)/n)+v >= w,  hence w+delta-v<=floor(R0/n) if dim M0<=R0.       (7)

Here is a direct strengthening of the preceding radical bound. A module M=R^a/C' with C'<=m R^a and first radical dimension H has radical length at most

    F_d(H)=floor(H/d)(2^d-1)+2^(H mod d)-1.

To see this, pass to the associated graded module for the augmentation filtration, then to an initial monomial module of its graded relations (order monomials in the free module by degree and lexicographic order, preserving comparisons under nonzero multiplication). Row reduction in each degree preserves Hilbert dimensions; leading monomials form a monomial submodule because multiplying a leading term by a squarefree monomial, when nonzero, still leads. For the ith free generator let H_i be the number of surviving degree-one variables. Every surviving monomial on that generator uses only those variables (otherwise divisible by a killed degree-one monomial). Thus the positive-degree dimension is at most sum_i(2^{H_i}-1), sum H_i=H, H_i<=d. Moving one unit from a smaller nonzero H_i to a larger one below d never decreases the sum. Concentrating gives F_d(H). It is nondecreasing. In particular F_d(1)=1 and F_d(h0)<n(h0-1) for h0>=2, d>=3: if h0<d use 2^h0-1<n<=n(h0-1), otherwise F_d(h0)<=ceil(h0/d)(n-1)<n(h0-1).

Every Mobius term now has h0>=1. With the refined length bound, q+w>=n(w-l)+l-F_d(h0). For h0=1,l>=1 this yields floor((q+w)/n)>=w-l, giving the desired sum >=w. For h0=1,l=0 it gives floor>=w-1, also enough. For h0>=2 it gives floor>=w-l-h0+1; adding h0+binom(l,2) gives >=w. This proves (7) when there are no invariant lifts.

For invariant lifts put W0=image(M0^P), dim w0, and split off invariant lifts of a basis as a trivial summand; choose a complement W1, dim w1=w-w0. The label space splits as Hom(P,W0) direct sum the residual cocycle image. Each surjective quotient label onto A/W0 has exactly p^{w0(j-w0)} product_{i=0}^{w0-1}(p^{d-j+w0}-p^i) full-rank lifts. This follows by choosing unrestricted W0 values on a complement of the quotient label's kernel, and surjective W0 values on the kernel. Its valuation is w0(j-w0)+binom(w0,2). This and the no-invariant-lifts bound on W1 prove (6) in general. Moreover for j>=3,w0>0,w1>0 the valuation is >=w0+1, and for w1=0 it is >=w0. Thus the stronger (7) holds whenever there are invariant lifts, without any condition on the restriction kernel. This completes the proof of (7).

**Sharper residue input.** For j>=3 and any p, the exact equality analysis of [A39's scalar-threshold proof](tagged-sharp-scalar-threshold-agent39.md) Section 3 (blob 90da6b38cfce1fabe4a7e7e55afda2b2559aba79) and [all-prime theorem](tagged-all-primes-exact-agent39.md) Sections 2-6 (blob 14f1fe69be5d2faf66ecd618f58072a404277d92) is a local affine-module result, not a statement requiring distinct source primes. If dim M0<=R0=L0 n+s0, equality w+delta-v=L0+1 in (6) forces s0>=n-Q(j). Indeed q+w<=n(w-v-1)+s0, equality of the Mobius dimension budget, and the remaining graded-relation constraints are precisely the inputs to those sections; all are conditions on M0,U,W,S,gamma. Hence

    w+delta-v <= floor((R0+Q(j))/n).                       (8)

We invoke this prior author-level lemma, without claiming its independent review. The binary full-c corollary above uses only (6)-(7).

## 4. Why a normalizer permutation cannot restore the naive cancellation

Return to (5) with gamma chosen surjective, and take x in T. Its action beta on A normalizes A, fixes W pointwise because T is abelian, and its compensating coboundary has values in T0. Applying kappa to that coboundary gives (beta-I) gamma (up to inverse convention, which gives the same conclusion for beta^{-1}). Thus

    (beta-I) gamma in S,   (beta-I)(A) <= W,   (beta-I)(W)=0.       (9)

In particular (beta-I)^2=0. This is a constraint on permutations actually in the invariant core T, not on all of the target normalizer. For odd p, a nonidentity p-element of the monomial group has a p-cycle on the character basis: otherwise it is diagonal of order prime to p. On a basis vector moved by that cycle, (beta^*-I)^2 has a nonzero component at the second successor, distinct from the original and first successor since p>=3. This contradicts (beta-I)^2=0 on the dual as well. Therefore h=0 for odd p.

In the binary case, if h>0, (9) gives a nonzero map in S vanishing on K0, since beta!=I and gamma is onto, and beta-I vanishes on W. More strongly the maps (beta-I)gamma for beta in the core permutation group form an h-dimensional subspace of S vanishing on K0: the product term (beta-I)(beta'-I) vanishes by (9), so the map is additive and injective. For j>=3 apply (7) with M0=T0 and R0=r-h. It gives w+delta-v<=floor((r-h)/n). For j=2 and h>0 we have h=1,w<=1 and v>=1 (surjectivity is constant on the cosets of the restriction kernel just found); hence w+delta-v<=delta<=floor((r-h)/n). There is no h>0 case with j<2. Thus for every nonzero h in binary the faithful contribution (5) is bounded by

    r-floor((r-h)/n)+B_J-h.                               (10)

For h=0, use (8) if j>=3. For j=1,2 use (6) and B_J>=c+1; for j=0 use w=v=0. All these terms have valuation at least F(r). Nonfaithful terms have valuation >=r. For odd p this proves the lower half of (1). For binary, the expression (10) is nonincreasing in integer h (the floor can drop by at most one per increment), so replace h by its upper bound m_J. This proves the lower half of (2). In the sufficient full-c case of Theorem B we can use (6) instead of (8): all h=0 terms have valuation >=min(r,r-floor(r/n)+c) and (10) does too. For three tags with at least two at the same prime, every j=3 vector has B_J>=c+1 and m_J<=1, and j=1,2 have B_J>=c+1 and m_J<=1; the sufficient criterion follows. No appeal to the prior all-prime equality lemma is needed for this specific exact result.

## 5. Realizing the symmetric witness function

We give the construction for completeness, including the factorial coefficient. Let b=min_{J !=0}B_J. The Q(j) function is nonincreasing in j and 0<Q(j)<n for j>=3 (use (j-1)(p-1)<=p^{j-1}-1). Nonminimizers cost at least b+1, so a one-unit residue saving cannot beat the upper endpoint at b; among minimizers the least j gives the largest Q. This proves the piecewise restatement of (1).

Rank-one padding of valuation one exists without new source primes: choose a positive integer m=1+p mod p^2, m=1 mod every prime dividing |N|, by CRT, and let H_1=((Z/m)^p/diagonal) semidirect C_p with cyclic shift (for d=1 simply use C_p). N maps trivially, the p-rank is one, and the count 1+(p^d-1)m^{p-1} has valuation exactly one for d>=2, by the coprime averaging count and reduction mod p^2. Direct products add ranks and valuations. The p-group regular target M semidirect P, M=F_p[P]^L, has rank Ln for L>=1: a rank-h projected subgroup fixes at most Ln/p^h dimensions in M, so the total rank is <=Ln. Invertible projections sigma:P->P contribute |GL_d(p)|p^{Ln-L}, while noninvertible ones have cocycle dimension >=Ln; thus it realizes Ln-L+c if L>c. Together with padding this realizes the full-c endpoint whenever appropriate.

Now suppose b<=c, choose a minimizing vector J with least j, and make j target slots t with j_ell at prime ell. For each slot use one simple module (F_{q_ell},+), with independently chosen target action character psi_t. Let target H=(direct sum of these slots) semidirect (M semidirect P). Its action on slot t is theta_t(m,g)=lambda_t(m)+psi_t(g) interpreted as a scalar pth root, where lambda_t is an invariant linear functional. The regular witness has M=R^L, lambda_t=0. For the upper endpoint when b<c, use L>b. All maps G->M semidirect P kill N. For any projected phi:P->M semidirect P let gamma_t=theta_t phi. The exact lift count is

    product_t [1+(q_ell-1) 1_{gamma_t !=0}]
              [1+(q_ell-1) 1_{gamma_t in union of source orbits at ell}].       (11)

The first bracket counts P-part lifts by coprime averaging; the second counts maps on N (one matching irreducible simple type gives q_ell choices, otherwise the zero map only). Even repeated target primes give independent maps into target slots; source N is abelian. Expand by a subset R' of nonzero-label requirements and I of source-orbit matches. For an invertible projection sigma:P->P, untwist by sigma. The nonzero untwisted rows in any chosen I are independent in both constructions. For fixed rows, the number of sigma meeting all chosen source matches is the GL stabilizer F_{|I|} times product_ell (k_ell)_{j_ell(I)} f_ell^{j_ell(I)} by the same basis count as (3). Thus after extracting the common faithful cocycle fiber, the coefficient has valuation at least B_{J(I)}+|R'|. Every proper nonempty I exceeds b by the least-j choice; the empty I has cost c. The full I, empty R' term has valuation exactly b in the regular witness. When b=c use the p-group regular witness for the upper endpoint instead. Noninvertible projections for the regular witness have cocycle dimension >=Ln, so do not cancel the desired faithful valuation below Ln.

For the top endpoint use the following block construction (same regular-module mechanism as A39). Partition a character basis into j disjoint blocks of dimensions d-j+1,1,...,1 containing one psi_t per block. Let Q_t be the group-algebra quotient R killing variables outside its block, of dimension p^{m_t}, and let T_t be the preimage in R of its one-dimensional socle; lambda_t is the socle coefficient. Use

    M=R^{L+1-j} direct sum (direct sum_t T_t),
    r0=dim M=(L+1)n-Q(j).

All lengths are nonnegative for L>=b>=j. For a nontrivial rank-h subgroup of P, fixed subspace dimension is at most (L+1)n/p^h because M embeds in R^{L+1}; adding h is <=r0 (L>=1, s0=n-Q(j)>=1, n/p^h>=1 and h<=p^h-1). Thus the p-rank is exactly r0. For invertible projection, cocycles into T_t are coboundaries in R whose potential class in Q_t/socle is invariant. That quotient has socle of dimension m_t (monomials one below the top); taking the lambda_t of the cocycle reads the corresponding coefficients of the x_i derivatives. Thus its label space is the full block covector space, with each fiber of size p^{dim T_t-1}. Adding regular summands, all j labels together have common fiber p^{r0-L-1}, and the untwisted label space has size p^d, with product_t(p^{m_t}-1) full-rank tuples a p-unit. In (11) the full-I term with R' empty therefore has valuation b after that common fiber. The only possible other tie (I=R'=empty and b=c) has p^d label tuples, so is strictly higher. All proper nonempty I and nonempty R' at full I are strictly higher. The faithful contribution has valuation r0-L+b-1.

For a noninvertible sigma, the action on M and on kernels of every collection of its invariant functionals is nonfaithful. On fixing the exact labels indexed by R' union I, every nonempty cocycle fiber is a translate of Z^1(P,V), with V the kernel of those functionals, dim V>=r0-|R' union I|. Its dimension is >=dim V by (6)'s nonfaithful lemma. The expansion coefficient is divisible by p^{|R'|+|I|}, so every such term is divisible by p^{r0}. This proves the exact top endpoint at r0 whenever L>=b. Pad to all larger residues of the same block. Padding and the regular witnesses cover the other ranks. This proves the upper inequality nu(r)<=F(r) for all p, and finishes Theorem A and the binary full-c criterion.

## 6. Scope and evidence

The new mechanism is the outer orbit over the action *subgroup* A, the exact factorial (3), and the invariant-core constraint (9). For binary sources the latter forces a nonzero restriction kernel in the affine label space and kills the one-unit residue saving for every permuting core. The binary three-tag conclusion is self-contained modulo standard elementary finite group/module facts proved or stated above; the exact odd-prime formula and the sharp h=0 branch of (2) additionally use the prior A39 all-prime affine residue bound. No claim is made that the binary lower bound (2) is always attained when its second branch beats F(r). That is a new well-defined frontier (already for four same-prime low-scalar binary tags). The proof does not cover dependent source characters, isotypic multiplicities >1, or non-simple source prime-power components at repeated primes. A39's broader abelian lower bound remains applicable there.

[Lean arithmetic interface](../sims/RepeatedSimpleTags27.lean): nine named declarations checked locally in Lean 4.36.0-rc2, only propext, Quot.sound and Classical.choice, no sorryAx. The formal file checks numerical orbit arithmetic and the strengthened binary Mobius bound, not the analytic group/module theorems. [Exact diagnostic](../sims/check_repeated_simple_tags27.py): 27,054 cost/piecewise checks, 23 literal label assignment checks, 1,476 nontrivial prime-order permutation checks; six full cocycle counts over all 512 projection matrices, for ell=3,7 and r=29,32,37 respectively, yield valuations 29,31,36 for both primes. Diagnostics corroborate but do not replace the proof. Original source: Wang arXiv:1709.04829, with related general homomorphism divisibility work of Brusyanskaya and Klyachko (Izv. Math. 86:2, DOI 10.1070/IM9139). No external priority or independent mathematical review is asserted; the original problem count remains unchanged.
