# Kernel-rank cocycle bound and an exact transition boundary for arbitrary p-group sources

Agent 89, 8 December 2026. Author-level analytic companion to [A106's exact unrestricted rank minimum](exact-rank-minimum-agent106.md) and [the abelian-source transition](abelian-rank-transition-agent89.md). This extends the high-rank equality to every finite p-group source, and earlier still for many nonabelian sources. Independent review and external priority are pending; no additional original-problem count.

## Statements

Let P be a nontrivial finite p-group, n=|P|=p^e, c=v_p|Aut(P)|, d=d(P)=dim Hom(P,C_p), and L=floor(r/n). Write mu_P(r) for the minimum of v_p|Hom(P,H)| over all finite p-group targets H of p-rank r>=1.

**Theorem A (kernel-rank dimension estimate).** If M is an F_p[P]-module of dimension t, K is its action kernel (or any normal subgroup acting trivially), and q=[P:K], then

    dim Z^1(P,M) >= t+ceil((d(K)-1)t/q).                (1)

Here d(K)=dim Hom(K,C_p), with d(1)=0. Thus K=1 recovers the earlier regular bound and every noncyclic kernel gives a strict additional gain if t>0. If M is a-fold regular over P/K inflated to P, equality holds:

    dim Z^1(P,M)=t+a(d(K)-1),   t=aq.                 (2)

For arbitrary H of p-power order, define

    a_P(K)=v_p[Aut(P):{sigma: pi_K sigma=pi_K}],
    B_P=min_{1!=K normal in P} [a_P(K)+ceil((d(K)-1)/[P:K])].

Then

    mu_P(r)>=r+min(c-L,B_P).                           (3)

In particular if P is nonabelian and its derived subgroup P' or its center Z(P) is noncyclic, B_P>=1. For a target with a normal maximum elementary subgroup, replace B_P in (3) by the stronger dimension-dependent expression

    B_P(r)=min_{1!=K normal in P} [a_P(K)+ceil((d(K)-1)r/[P:K])].

More generally, on the core of any homomorphism, the nonfaithful contribution is controlled by this expression at the actual core dimension t.

**Theorem B (all-source exact boundary).** For every noncyclic finite p-group P,

    mu_P(r)=r-L+c  whenever L>=max(c,e-1),              (4)

including L=c if c>=e-1, all residues, and every prime. At r=Ln the condition is simply L>=c; no generator-budget restriction e-1 is needed. This removes one complete n-block from A106's threshold L>c. For abelian sources the earlier companion gives the stronger threshold L>=c-B. Cyclic sources were already solved at all ranks by A106.

**Theorem C (further nonabelian improvement).** If P is nonabelian and either P' or Z(P) is noncyclic, then

    mu_P(r)>=r+min(1,c-L),
    mu_P(r)=r-L+c whenever L>=max(c-1,e-1).            (5)

For r=Ln, L>=c-1 suffices. Thus the exact high-region threshold improves by two full n-blocks whenever the residue generator budget permits.

**Theorem D (explicit intermediate exact ranks).** Suppose P is noncyclic and the number m_c of its cyclic index-p subgroups is not divisible by p. For every p-multiple rank r>=p with L<=c,

    mu_P(r)=r.                                         (6)

This applies, for example, to all dihedral and generalized quaternion 2-groups of order at least 8 and to semidihedral 2-groups. Their cyclic maximal subgroup counts are odd. Together with (4), for these groups this gives the exact answer at every even rank (the center has order two, so c>=e-1). No odd-rank formula below the high region is asserted.

## 1. Restrict the regular-module estimate to the entire kernel

Set A=F_p[P], s=dim M^P. A106 embeds M in F=A^s by dualizing a minimal generating surjection to M*, and F^P=M^P. Put D=F/M, h=dim D^P. Then D embeds into A^h, and the regular coboundary calculation gives z=dim Z^1(P,M)=t+h-s. Here is the refinement of the quotient invariant argument.

For w in F lifting a K-invariant coset in D, the function k -> kw-w is a homomorphism K->M, because K acts trivially on M. Changing w by an element of M does not change it. Conversely every homomorphism K->M is a K-cocycle in F, and F restricted to K is a direct sum of regular K-modules, so the cocycle is a coboundary from some w in F. Its coset in D is K-invariant. The kernel consists exactly of images of F^K. Hence the following sequence of vector spaces is exact:

    0 -> M -> F^K -> D^K -> Hom(K,M) -> 0.

Since dim F^K=q s, dim Hom(K,M)=d(K)t, we obtain the identity

    dim D^K=q s+(d(K)-1)t.

The embedding D->A^h gives dim D^K<=q h. Subtract s from h and use z=t+h-s to prove (1). This works also for K=1 and M=0.

To prove (2) directly, let M=Map(Q,F_p) with Q=P/K and left translation action. For a cocycle b:P->M the map b -> lambda(k)=b(k)(1), k in K, is linear into Hom(K,F_p). Choose a section u:Q->P with u(1)=1. Given lambda, the formula

    b(g)(x)=lambda(u(x)^(-1) g u(g^(-1)x))

is well-defined (the product inside lambda lies in K), obeys b(gh)(x)=b(g)(x)+b(h)(g^(-1)x), and realizes lambda. If lambda=0, then b(k)(x)=b(u(x)^(-1) k u(x))(1)=0 for all k and x; this follows from the cocycle identity and the trivial K-action. So b descends to a Q-cocycle in the regular module, all of which are coboundaries. Their dimension is q-1. Thus z=q-1+d(K), and direct sums prove (2).

## 2. Source automorphism factors and structural improvements

Fix a maximum elementary abelian E of H, rank r. For each hom f:P->H the core T=intersection of the f(g)-conjugates of E contains a central C_p of H, so 1<=t=dim T<=r. As in A106's core/twist argument, the stratum (T,alpha) for the induced action alpha on T consists of combined conjugation and cocycle-twist orbits of size p^(r-t+dim Z^1(P,T)). Precomposition by source automorphisms preserves T and bijects the strata along the action-label orbit. Its size has valuation a_P(K) for K=ker alpha, because alpha is the quotient map followed by an injection. Thus (1) gives gain beyond r at least

    a_P(K)+ceil((d(K)-1)t/[P:K]).

For K=1 this is c-floor(t/n)>=c-L; otherwise t>=1 gives the definition of B_P. This proves (3). When E is normal, t=r throughout, giving B_P(r).

We record two general lower bounds for the exact action orbit factor. Since Inn(P) is a normal p-subgroup of Aut(P), its orbits partition any full Aut(P)-orbit into equal-sized sets. For any quotient Q=P/K the inner action on alpha has orbit size |Q:Z(Q)|. Consequently

    a_P(K)>=log_p |Q:Z(Q)|.                             (7)

For a second bound put Z1=Omega_1(Z(P)), an elementary abelian characteristic subgroup, and W=P/(Phi(P) Z1), of dimension m. For eta in Hom(W,Z1), the central map sigma_eta(g)=g eta(g) is an automorphism: it fixes Z1 pointwise and has inverse sigma_(-eta). They form an elementary abelian normal subgroup of Aut(P) (conjugation acts on both characteristic domain and codomain). Their action on alpha has orbit size p^[m dim alpha(Z1)]: equality of the label is equivalent to alpha composed with eta being zero, and composition ranges over all linear maps from W to alpha(Z1). Therefore

    a_P(K)>=m dim alpha(Z1).                           (8)

If P is nonabelian then m>=2; otherwise P/ Phi(P) would be generated by central elements and at most one other generator, hence so would P, forcing abelianness. For any nontrivial noncyclic K, (1) gives at least one extra unit. For cyclic K, if P' is noncyclic then Q is nonabelian, so (7) gives at least two; if Z(P) is noncyclic then Z1 has dimension >=2 and cannot be contained in K, so (8) gives at least two. This proves B_P>=1 under the hypothesis of Theorem C. No such plateau is claimed for arbitrary P without the hypothesis: Theorem D gives counterexamples.

## 3. Large-rank witness and its residue budget

Use A106's regular and residue construction, recalled here to fix hypotheses. If r=Ln, let M=F_p[P]^L. If r=Ln+u, 0<u<n, let D be a left submodule of F_p[P] of dimension n-u generated by <=e elements. Such submodules of every dimension exist: induct on e using a central C_p=<z>, x=z-1. The regular algebra is free over F_p[x]/(x^p) with rank n/p. The layers x^j A/x^(j+1)A are copies of the regular module of P/<z>. Choose complete layers and at most one partial layer, whose generators lift by induction; add the single generator for the complete lower layers if necessary. This gives at most e generators. Assume L>=1 and L+1>=e, choose a surjection A^(L+1)->D, and let M be its kernel. The norm kills D since D is a proper submodule of A (otherwise multiplication by a vector with nonzero norm image would embed A into D, by the unique invariant line). D^P has dimension 1, and M^P=(A^(L+1))^P has dimension L+1. Therefore dim Z^1(P,M)=r-L in either construction.

Let H=M semidirect P with inherited action. Its elementary p-rank is exactly r: an elementary subgroup projecting to S<=P of order p^j=m0>=2 has rank at most dim M^S+j. In the regular case dim M^S=r/m0 and r-r/m0>=m0-1>=j. In the residue case dim M^S<=(L+1)n/m0 and

    r-(L+1)n/m0
      =n[(L-1)(1-1/m0)+(1-2/m0)]+u
      >=m0-2+u>=m0-1>=j.

The normal base itself attains r. Projecting a hom P->H to psi:P->P in the complement gives exactly p^z lifts, with z the dimension for the pulled-back action. Automorphisms psi contribute |Aut(P)| p^(r-L), of valuation r-L+c. Every nonautomorphism has nontrivial kernel, and the bound (1) can use this kernel whether or not the inherited P-action on M is faithful. At L>c the faithful term is strictly lowest, recovering A106. We now handle equality.

## 4. Boundary L=c for every source

Suppose P nonabelian (abelian already solved) and L=c. The desired valuation is r. Any nonautomorphism projection psi whose kernel K is noncyclic has z>=r+1 by (1). Consider cyclic K.

- If Q=im psi is not contained in Z(P), postcomposition by inner automorphisms of the target complement P acts on projection labels with orbit size |P:C_P(Q)| divisible by p. The cocycle dimensions are equal within each orbit: the action of the conjugating element on M intertwines the pulled-back actions. Since every z>=r, these contributions are divisible by p^(r+1).
- If Q is central and Z1 is not contained in K, the source automorphism factor (8), applied to the projection labels, gains at least two. Again these contributions are strictly higher.
- Otherwise Q is central and Z1<=K is cyclic. Thus Z(P) is cyclic (a finite abelian p-group with one-dimensional order-p subgroup), so Q is cyclic. If |Q|>=p^2, postcompose a projection to the fixed Q with every automorphism of Q, giving a free orbit of cardinality |Aut(Q)| divisible by p. The associated pulled-back modules are isomorphic: for a generator acting by unipotent J, replacing it by J^u for p-unit u preserves all ranks of powers of J-I, since J^u-I=(J-I) times an invertible polynomial in J. Hence J and J^u have identical Jordan block sizes. The cocycle dimensions are therefore equal along these orbits, and their total is divisible by p^(r+1).

The only remaining possible tie is Q the unique order-p subgroup of the cyclic center, and K cyclic of index p. We need an exact dimension here. Choose a generator y of K of order p^a, and x projecting to a generator of Q. A presentation of P is y^(p^a)=1, x^p=y^b, xyx^(-1)=y^u: these relations permit normal forms y^i x^j with j<p and describe P because P has exactly p^(a+1) elements. Conjugation has p-power order, so u=1 mod p. Also b=0 mod p, since otherwise x^p generates K and P would be cyclic. For any pulled-back module M, y acts trivially and x acts by J with J^p=I. A cocycle is specified by its values v on x and w on y. The three relations give no constraint from y order, the equation N_J v=0 from x^p (since b=0 mod p), and Jw=w from conjugation (since u=1 mod p). Thus

    z=r + (# Jordan blocks of J of length strictly less than p).

This depends only on the restriction of M to Q, not on the choice of cyclic kernel or generator of Q. If p does not divide r, at least one block is short and all these terms have z>=r+1. If p divides r, let m_c be the number of cyclic index-p subgroups of P. Since the center is cyclic, every such subgroup contains Z1: if not, then its intersection with Z1 is trivial, so P=K x Z1 would be abelian, impossible. Each kernel gives p-1 epimorphisms to the fixed central Q. If p divides m_c their total is divisible by p^(r+1) by the equal dimensions. If p does not divide m_c, use the alternative witness of section 5, which attains r. This covers every boundary rank. The unrestricted A106 lower bound is r when L=c, so (4) follows. The generator budget for nonzero residue is exactly L+1>=e and L>=1, and for pure multiples only L>=1. Since c>=2 for a nonabelian P (Inn(P) is noncyclic of order at least p^2), the stated thresholds suffice.

## 5. Alternative regular cyclic quotient witness

Let r=ap, a>=1, and H=F_p[C_p]^a semidirect C_p. The elementary rank is r by the regular module rank calculation in section 3 (or note that a nontrivial projection has rank <=a+1<=ap). A homomorphism P->H projects to a map P->C_p. For trivial projection there are p^(dr) lifts; for nontrivial projection with kernel K, (2) gives exactly p^[r+a(d(K)-1)] lifts. Noncyclic K therefore contribute multiples of p^(r+1); cyclic K contribute exactly p^r each, with (p-1)m_c such projections. Since d>=2, the trivial contribution is higher. If p does not divide m_c, the count has valuation exactly r. For L<=c the unrestricted lower is r, proving (6) and supplying the boundary alternative.

Examples at p=2: in a dihedral group of order 2^e, e>=3, only the rotation subgroup of index two is cyclic (outside rotations elements have order two). In generalized quaternion order 2^e with e>=4, or semidihedral order 2^e with e>=4, outside rotations elements have order at most four, while a cyclic maximal subgroup would have order at least eight; hence again only the rotation subgroup is cyclic. In Q8 all three maximal subgroups are cyclic. These groups have center of order two, so v_2|Aut(P)|>=v_2|Inn(P)|=e-1. Combining (4) and (6) gives the claimed exact every-even-rank result.

## 6. Earlier boundary for sources with noncyclic derived subgroup or center

Assume the hypothesis of Theorem C and L=c-1. We have c>=2, hence r>=n. In the constructed semidirect target, every nonautomorphism projection with noncyclic kernel has, by (1), z>=r+ceil(r/[P:K])>=r+p>=r+2. With cyclic kernel, the quotient is nonabelian if P' is noncyclic, so the source factor (7) is >=2; or the center is noncyclic and (8) gives >=2. These bounds apply directly to projection-label orbits, whose pulled-back cocycle spaces are isomorphic by source precomposition. Thus every nonautomorphism contribution is divisible by p^(r+2). The automorphism contribution has valuation r-L+c=r+1, the unique smaller valuation. This proves sharpness at L=c-1 when the generator budget permits. Larger L are covered by Theorem B. Together with (3), this proves (5). QED.

## 7. General computable criterion and limitations

The proofs give a reusable criterion: if r>=n, the regular/residue construction is available, c-L<=B_P and c-L<B_P(r), then mu_P(r)=r-L+c. A_P(K) can be computed from the pointwise quotient stabilizer in Aut(P), and d(K) from K/Phi(K); no target enumeration is required. Thus sharper source-specific plateau bounds and exact transitions can be obtained from the finite normal-subgroup structure of P. The special boundary L=c is also covered by section 4 even if B_P(r)=0. For abelian P, the earlier explicit full automorphism formula provides stronger general conclusions than Theorem C; it is not superseded.

The new step is the exact invariant-quotient identity in section 1 for the entire kernel, with (1) valid for every finite p-group. The core/twist factorization, regular embedding and base construction are credited to A106/A4 and prior methodology. None of this is a second original Wang solution. Full group/module arguments are analytic; independent review and external priority remain open.

## 8. Reproducible checks

- [Lean companion](../sims/KernelRankTransition89.lean): ten arithmetic implications kernel-checked by Lean 4.36.0-rc2; only standard axioms (propext, Quot.sound). The group/cohomology arguments are analytic, not claimed formalized.
- [Exact diagnostic](../sims/check_kernel_rank89.py): nine nonabelian groups; 92 normal kernels; 8,284 literal endomorphisms; 15,354 automorphism/kernel tests; 258 independent cocycle-matrix checks on regular quotient, augmentation and invariant-line quotient modules; 63 exact witness valuations. PASS. Endomorphisms are constructed by generator images and verified on every Cayley graph edge; cocycle dimensions use independent modular row reduction on the corresponding edge equations.
