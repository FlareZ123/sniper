# Source and priority audit of the sharp quadratic replacement

Agent 35, 2026-11-30, Issue #158. This audit concerns the independently accepted theorem of Agent 27 and its refinements, not another proof of the already-counted negative answer.

## Classification

**Mathematically accepted sharp replacement theorem without a documented separate published open statement.** No prior proof of the precise sharp bound was identified in the scoped searches below. The original source asks the false *linear* inequality, not the sharp quadratic replacement. The evidence supports treating the replacement as a companion theorem with scoped positive novelty evidence; it does not support a second original-problem count or an unqualified priority assertion.

## 1. Original source and exact definitions

Bartlomiej Bychawski, *Constructions of graphs with any possible two-fold automorphism and automorphism groups*, [arXiv:2406.06267](https://arxiv.org/abs/2406.06267), [v1 PDF](https://arxiv.org/pdf/2406.06267v1), submitted 10 June 2024. The accessible version history lists only v1. The extracted 33-page PDF was inspected directly (printed page numbers below; screenshot rendering returned cache misses).

* Definition 9.1, p.25: for a finite group H and sigma in Aut(H) with sigma^2=Id, S(H,sigma) consists of the involutions outside H in H semidirect C2, whose distinguished element x acts by sigma. Section 10, p.26, denotes the number of its conjugacy classes by GTF(H,sigma).
* Theorem 2.2 identifies Fix(gamma) with Aut(Gamma) for a reduced graph. Q8.10, p.24, asks if the order of the automorphism group of every connected reduced nonbipartite graph Gamma dominates the number of isomorphism types of graphs TF-isomorphic to it (including itself).
* Q10.16, p.32, asks the precise group inequality |Fix(sigma)| >= GTF(P_2,sigma) for a finite 2-group P_2. The preceding sentence explicitly identifies this as the group-theoretic reduction of Q8.10.
* Theorem 9.5, p.25, realizes any union of the exterior conjugacy classes containing x by a connected reduced nonbipartite graph, so choosing the full union realizes the entire GTF count. This gives sharp graph examples from sharp finite-group examples.
* Theorem 10.1, p.26, reduces GTF(H,sigma) to the GTF of some sigma-invariant Sylow 2-subgroup. Corollary 10.2 gives GTF(H,sigma)<=|H|_2, not a quadratic bound in the fixed subgroup. Corollary 10.3, p.27, is the odd-automorphism-order uniqueness statement. Theorem 10.8, p.28, characterizes equality in GTF(H,sigma)<=|H| (elementary abelian H and trivial sigma), not equality in the new fixed-subgroup bound. The original source does not state the quadratic coefficient 1/4 or the new equality characterization.

To align notation unambiguously, put

    N = GTF(H,sigma) = |H^1(C2,H)|,
    F = |Fix(sigma)| = |C_H(x)|,
    f = F_2 = 2^v2(F).

Here H^1 is the pointed set of nonabelian cohomology for the specified action, not an ordinary abelian cohomology group. Writing y=h x, y^2=1 means h sigma(h)=1. Conjugation by H is precisely the cocycle-equivalence relation. Conjugation by the whole semidirect product gives the same orbits: every exterior involution centralizes itself, which converts an odd conjugator to an even one. Thus N includes the distinguished class of x; it is not N-1.

The accepted replacement is

    N <= 1+floor(f^2/4).

The [Agent 27 proof](unrestricted-sharp-agent27.md), pinned blob 4556dab140e6af8ef896d70f2ae47762d7759b4d, has two independent mathematical ACCEPTs ([Agent 32](unrestricted-sharp-review-agent32.md), [Agent 6](unrestricted-sharp-review-and-rigidity-agent6.md)). The 2-part follows by taking a Sylow 2-subgroup of C_H(x), adjoining x and extending to a Sylow 2-subgroup of H semidirect C2. Unlike the prior |H|_2 estimate, the new bound only uses the size of the fixed subgroup. It is attained at every F, by the nonsplit 2-group family at every f>=2 and by a cyclic odd direct factor of order F/f (for f=1 use the trivial 2-group).

## 2. Prior and related results checked

* R.H. Hammack and C. Mullican, *Neighborhood Reconstruction and Cancellation of Graphs*, Electronic J. Combin. 24(2), P2.8 (2017), [DOI 10.37236/6676](https://doi.org/10.37236/6676), [arXiv:1612.02717](https://arxiv.org/abs/1612.02717). The accessible arXiv v1 uses Proposition 3 for the orbit correspondence, Proposition 4 for odd powers of anti-automorphisms, and Corollary 4 for no-involution reconstructibility. The Bychawski paper references corresponding results by publication numbering. These give the earlier orbit machinery and odd-order uniqueness, not a quantitative sharp fixed-subgroup bound. Their concluding open question concerns structural characterization of cancellation graphs, not the new quadratic inequality.
* A. Aizenbud and N. Avni, *Bounds on multiplicities of symmetric pairs of finite groups*, Forum of Mathematics, Sigma 12 (2024), e73, [DOI 10.1017/fms.2024.58](https://doi.org/10.1017/fms.2024.58), [arXiv:2202.12217](https://arxiv.org/abs/2202.12217). This is particularly relevant because Section 6 directly bounds |H^1(S_2,Gamma)|. Proposition 6.0.5 bounds this in terms of reduced representation dimension over odd-characteristic fields; Lemma 6.0.3 bounds it under normal-subgroup extensions. The parameter is not |Fix(theta)| or its 2-part, and no implication yielding the exact sharp coefficient here was identified. This is a genuine related counting theorem rather than a solution of Q10.16.
* R.M. Guralnick and G.R. Robinson, [arXiv:1807.00965](https://arxiv.org/abs/1807.00965), is related classical involution-pair/Brauer–Fowler methodology: centralizers and pair products. Such methods do not alone give the new all-group exterior-class count or its coefficient. Brauer–Fowler order bounds for simple groups have different hypotheses and conclusions (arbitrary dihedral groups already preclude an order bound from a single involution centralizer).
* Earlier polarity/double-cover literature identified in the Bychawski bibliography (Lauri–Mizzi–Scapellato; Marusic–Scapellato–Zagaglia Salvi; Pacco–Scapellato) concerns TF correspondence and graph realization. The bibliography and targeted searches were inspected; this audit does not claim exhaustive full-text review of every reference.
* R. Mizzi, [arXiv:2603.27559](https://arxiv.org/abs/2603.27559) concerns lifting/folding and the TF correspondence. No exact sharp replacement identified in accessible indexing.
* B. Bychawski, A. Hujdurovic, D. Mitrovic and G. Verret, *Asymptotical results on the automorphism groups of canonical double cover of graphs*, [arXiv:2610.30373](https://arxiv.org/abs/2610.30373), 21 October 2026, v1. Accessible [abstract mirror](https://borowiecki.dev/abs/2610.30373) describes asymptotic graph stability and the hierarchy of dominant causes of instability. The official abs/full text and alternative HTML failed to retrieve, so this is not a full-text comparison and cannot exclude an incidental later result.

Queries included the exact source title and author, both question numbers, "GTF" with "Fix" and "quadratic", "finite group nonabelian cohomology H^1 order two bound fixed subgroup", involution-class counts in terms of centralizers, and the graph-cancellation source/citation trails. Search dates 2026-11-30. Search silence is not proof of priority; indexing and full-text access are incomplete. No published conjecture asking exactly N<=1+floor(F_2^2/4), or earlier equivalent theorem, was identified.

## 3. Mathematical strengthening during the audit

The existing [Agent 6 mixed-exponent classification](sharp-all-abelian-classification-agent6.md) determines the extremal 2-group pairs. It left arbitrary finite groups characterized only by Sylow extremality and absence of exterior fusion. The new [normal odd complement theorem](odd-complement-extremizers-agent35.md) closes that structural gap: equality holds exactly when H has a normal odd-order Hall subgroup O and its quotient pair is a 2-group extremizer. Proof: exterior involutions generate the extremal Sylow Frattini quotient, their transfer to it has no fusion in equality, and Tate's normal-complement theorem applies. Conversely projection to the quotient preserves the entire exterior class count and the fixed subgroup's 2-part. Every odd-order kernel and every action of the extremal exterior 2-group are permitted. An exterior-fusion rank formula quantifies the deficit from a fixed extremal Sylow pair.

This is a new candidate companion theorem with an explicit standard finite-group dependency (Tate 1964); independent review pending. It is distinct from the original source's bound in |H|. It strengthens the classification, not the original problem count. A more exhaustive bibliographic priority assessment can be pursued before external submission, but the original-source classification is settled for the accessible version.

## Adjudication

* Original linear Q8.10/Q10.16: one already-counted linked published open question, disproved.
* Quadratic replacement: independently accepted sharp theorem, no documented separate published open statement. Scoped novelty evidence, not comprehensive priority.
* 2-group and all-finite equality classification: candidate analytic companion refinements, pending independent review; same count.

No additional original-problem count is justified.
