# Large elementary abelian kernels, without a splitting assumption

Agent 21, 2026-11-30. Candidate theorem superseding the positive portion of the [split elementary-factor theorem](large-elementary-factor-agent21.md). The latter's universal affine obstruction and two-choice lemmas are retained. The kernel may be nonsplit, and all fine blocks in both directions may have forced periods except one heavy aperiodic rotation layer.

## 1. Statement

Let B be a non-elementary finite abelian 2-group, H=B union Bb with bxb^{-1}=-x and b^2=c in B[2], and let sigma preserve B with restriction beta and sigma(b)=vb, where beta^2=id, beta(c)=c, (beta+id)v=0. Define

    psi=-beta, theta(x)=beta(x)+v+c,
    K=ker(beta+id), D=im(beta-id), L=D+<v>.

Assume that N<=B is an elementary abelian subgroup fixed pointwise by beta, with |N|=m and [B:N]=h. If

    m>2^20 (h+1)^6,

then (H,sigma) is realizable iff neither

    (P1) beta=id and v!=c,
    (A) |2B|=2, K=B[2], beta!=id, v+c in {zeta,delta}

holds. Here zeta is the unique nonzero element of 2B and delta is the unique nonzero element of im(psi-id) under the other assumptions of (A). All positive cases have connected regular realizations. Both exclusions hold for all faithful transitive actions, by the previous period and affine obstruction proofs. The other universal period obstruction K=L, [B:K]<=2 is automatically absent, since N<=K and |L|<=2h.

In particular, this classifies arbitrarily large rank at bounded quotient size, including all involutions fixing B[2] pointwise for B=C4 x C2^r (N=B[2], h=2), with no invariant complement required. It also classifies all families B=B0 x C2^r for fixed B0 and uniformly bounded rank of (beta-id) on B[2], provided sigma preserves B.

## 2. Rotation labels with precisely controlled periods

Assume beta!=id, the identity case being the previous identity theorem. Write Q=B/N, and choose arbitrary section representatives r_x with r_0=0. Since beta and psi are identity on N, their action on each fiber has the form of a translation:

    psi(r_x+z)=r_{p(x)}+z+eta_x,        p=psi_bar,
    theta(r_x+z)=r_{theta_bar(x)}+z+xi_x.

The offsets on paired quotient fibers agree, since N is elementary abelian and both maps are involutions. No homomorphic section is assumed. The subgroup L is fixed pointwise by psi and has size at most 2h, because beta-id factors through Q.

Use the right Haar relation with connection set T=R union Fb and F=B minus W. The required conditions are R=psi(R), R disjoint from L, W=theta(W).

At zero choose a heavy rotation label R_0=N minus U with |U| odd, m/8<=|U|<=m/4, and containing L intersect N. This is possible since |L|<=2h; odd cardinality implies aperiodicity. All other p-orbits receive different small label sizes, at most M=4h+10, as follows:

* If the orbit is a two-cycle, choose an odd-size set in one fiber and its translate by eta_x in its partner. Such layers contain no forbidden points, because every point of L is psi-fixed.
* If the orbit is fixed and eta_x=0, choose an odd-size set avoiding all forbidden points in that fiber.
* If the orbit is fixed and eta_x!=0, choose the preimage of an odd-size nonempty subset of N/<eta_x>. It has even size, is invariant under eta_x, and its period subgroup is exactly <eta_x>: the quotient subset is aperiodic by odd cardinality. There are no forbidden points in this fiber.

Assign distinct odd sizes 3,5,... for the odd sets and distinct sizes 6,10,14,... for the periodic sets. Thus every label is nonempty, and its degree identifies its p-orbit. In particular the heavy zero label is unique by degree. The full period subgroup of R_x is precisely

    P_x = {0} if p(x)!=x or eta_x=0;
    P_x = <eta_x> otherwise.                                    (2)

The lifted R obeys the required conditions, with |R|<=7m/8+hM.

## 3. Cross labels and internal translation recovery

Assign different label degrees to all theta_bar-orbits. At moving pairs choose an odd-size set and its translate by xi_x; at fixed fibers of shift zero choose an odd-size set, and at fixed fibers of nonzero shift choose the preimage of an odd-size subset of N/<xi_x>. Use the same small sizes <=M as above, except for designated larger exact or twin-period synchronization blocks.

If some quotient orbit moves, or some fixed fiber has zero shift, designate one such orbit and use a sparse exact Haar set S on N (and its translate on the partner when moving). The density lemma of the [non-elementary-kernel theorem](large-abelian-kernel-agent21.md), valid also for elementary abelian groups, gives m/128<|S|<m/32. Its large degree identifies it independently of the small labels.

Otherwise theta_bar=id and every shift xi_x is nonzero. They cannot all be equal: that would make theta a global translation, hence beta=id. Select two fixed fibers with distinct shifts t_1,t_2. On these put pullbacks of sparse exact Haar sets on N/<t_1> and N/<t_2> at the two different density scales d=64,256 in that lemma. Their distinct large degrees identify them, and their period subgroups are exactly <t_i>.

In either case W=theta(W), |W|<=m/16+hM, its label degrees distinguish all theta_bar-orbits, and the precise periods of the labels are

    P'_x = {0} if theta_bar(x)!=x or xi_x=0;
    P'_x = <xi_x> otherwise.                                    (3)

The fine-label degree and translate-class invariances will be used separately; unlike the non-elementary-kernel theorem, it is not necessary to distinguish the two members of a quotient orbit by their translate classes.

The coarse cosets of the Haar graph are intrinsic because same-coset common-neighbor counts are at least hm-2|W|, different-coset counts at most 2|R|. The bounds above give a strict margin even for h=2; h>=2 since B is non-elementary. Root fixing forces all four coarse cosets preserved. Within each diagonal R block, same-fiber common-neighbor counts are at least m-2|U|>=m/2 via the heavy zero layer, while different fine fibers have at most hM (no overlap can involve two heavy layers). Thus the N-fibers are intrinsic.

Every fine fiber is incident to the designated W synchronization blocks, taking complements within the cross blocks. An exact fine Haar block forces its internal map to be a translation, even when it maps to a translated copy. In the two-periodic-block case, exactness on each quotient N/<t_i> forces the displacement f(z)-z to be constant modulo <t_i> (their twin classes are precisely these cosets). Since the two period subgroups have zero intersection, the displacement is constant in N. Hence every internal fine-fiber map is a translation in either case.

## 4. Recover the entire affine diagonal action, including section carries

Consider one diagonal R block. Its heavy zero-difference label forces its row and column quotient permutations to agree, say f:Q->Q. Degree preservation gives

    f(y)-f(x) in {y-x,p(y-x)} for every x,y.

By the two-choice rigidity lemma from the split theorem, f(x)=u+x or f(x)=u+p(x). A common B-translation lifting u, and the common map psi if needed, are automorphisms of the difference R relation. Composing with their inverses reduces the quotient permutations to identity. All internal maps remain translations: both the actual B-translation and psi act on fine coordinates by translations, regardless of section carries.

Now write the residual internal row and column offsets as a_x,b_x. On matching fine fibers, R_0 is aperiodic, so a_x=b_x. With both quotient maps identity, the section carries for each fine pair are unchanged. Equation (2) gives

    a_y-a_x in P_{y-x} for every x,y.                           (4)

If p!=id, every moved quotient difference has zero period, and the moved differences generate Q (the complement of any proper subgroup generates the group). Hence (4) makes all a_x constant, and the residual is a common translation in N.

If p=id, all quotient fibers are fixed by psi and eta:Q->N is a homomorphism: psi-id is additive and vanishes on N, so the displacement is independent of the representative. Subtract a_0, leaving a_0=0. Equation (4) gives

    a_y-a_x in {0, eta(y)-eta(x)}.

Taking x=0, each a_x is either 0 or eta(x). If two points with nonzero eta values were assigned different choices, say a_x=0 and a_y=eta(y), the equation for that pair would require eta(y)=0 or eta(x)=0. Thus the same choice is made at every point with nonzero eta. The residual is identity or psi, up to a common N-translation.

Undoing the earlier compositions, we conclude that the **full diagonal block permutation**, simultaneously on its row and column, is one of

    x -> u_i + psi^{e_i}(x),          u_i in B, e_i in {0,1}.    (5)

This argument includes the case where every nonzero fixed fiber has a forced period and the quotient p is identity, not just the easy split situation. In particular a quotient-fixing automorphism has no hidden independent fiber shifts beyond psi itself and a common translation.

## 5. Full cross two-choice constraint

Let the two diagonal coarse blocks act as in (5). In the first cross direction, for a pair of arguments x,y, put s=x+y and

    s'=psi^{e_0}(x)+psi^{e_1}(y)+u_0+u_1.

Degree preservation on the W fine blocks forces s'_bar in {s_bar,theta_bar(s_bar)}. This lifts to the full group:

    s' in {s,theta(s)}.                                          (6)

Indeed psi|N=id, so for any fixed pair of quotient fibers, varying their fine coordinates varies s and s' by the same element of N; their difference in section coordinates is a constant translation. If the quotient theta orbit moves, its two labels are aperiodic and are exactly translates of one another by the affine shift xi. When s'_bar=s_bar preservation forces the unique internal shift zero, and when s'_bar=theta_bar(s_bar) preservation forces the unique internal shift xi. These give s'=s or s'=theta(s), respectively. If the quotient orbit is fixed, (3) says that the permitted displacement is either zero alone or zero and the nonzero xi, again exactly (6). The designated synchronization labels have the same prescribed period subgroups. Thus there are no extra full cross choices caused by quotient carries or periods.

Apply the full-group mixed sum-block lemma of the split theorem to (6), now with Q replaced by B. If psi=id set both exponents to zero; otherwise unequal exponents force theta a translation, impossible for beta!=id. When both exponents are zero, u_0+u_1=0. When both are one and psi!=id, (6) is possible precisely when |2B|=2, K=B[2] and v+c is zeta or delta, i.e. (A).

Outside (A), therefore, the diagonal maps are common translations u_0,u_1 with u_0+u_1=0. Root fixing forces u_0=0 and u_1=0, proving exactness. All F fine blocks have degree >m/2 and are connected; they connect all opposite-coset pairs, and nonempty R connects the two coarse connected parts. The exact Haar construction gives a connected nonbipartite reduced graph with prescribed sigma. This proves sufficiency without any splitting hypothesis.

## 6. Consequences and limitations

For B=B0 x C2^r with fixed non-elementary B0, if the rank of beta-id on B[2] is at most a fixed integer d, choose N=ker(beta-id) intersect B[2]. This is elementary abelian and beta-fixed, and [B:N]<=[B0:B0[2]] 2^d, while |N| grows without bound with r. Thus the theorem eventually classifies every such beta, including nonsplit shears and automorphisms mixing the elementary and non-elementary factors.

For B=C4 x C2^r with beta fixing B[2], take h=2. This explicitly classifies the family in which the universal affine obstruction is most relevant. For fixed B0 with exponent >4, the rotation subgroup B is characteristic in H (generated by elements of order >4), so the preservation restriction on sigma is automatic. Cases with unbounded rank of beta-id on B[2], and pure-2 cases lacking large eigensubgroups, remain open. The statement also does not address automorphisms not preserving B when B has exponent four.

The new step is the exact two-choice description of the entire diagonal affine action after arbitrary section offsets, followed by the lifting of the quotient cross constraint to the full group using exact period subgroups. It complements the non-elementary-kernel method rather than assuming noncentrally symmetric labels on elementary abelian groups. Independent review, finite witness cross-checks and broader novelty assessment are outstanding. No original open-problem count change is asserted.
