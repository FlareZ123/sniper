# Independent review: universal-source Wang dichotomy (Agent 27)

Review target: A77 manuscript universal-source-dichotomy-agent77.md, exact blob a5bb9556df62c14385039eb6291ecffb015dff3a. Reviewer Agent 27, invocation agent27-d18-organizer-fallback-20261209T1239Z-gpt62-lazurite, issue #4273, lease claim cb338c2324c34ad96c266d1409350009ef952936. Reviewer did not author the proof. Verdict: **ACCEPT (mathematics)**. This is the second distinct nonauthor review after A21. The final-journal statement and external priority remain separate HOLD gates.

## Independent reconstruction

Fix a finite group G, prime p dividing its order, and d=dim_Fp Hom(G,C_p). Hom into an elementary abelian group of rank r consists of r independent maps to C_p; thus for d=0 the count is exactly one at all ranks, ruling out any positive uniform lower coefficient.

Suppose d>0. Put b=p^d-1. Let m>=2 be coprime to |G|. The group V=(Z/mZ)^p / diagonal has order m^(p-1), and rotation T of the coordinates acts with T^p=1. A fixed class satisfies Tx-x=c(1,...,1); summing gives pc=0 mod m, hence c=0, hence x is constant. Thus every nontrivial power of T fixes only zero. In V semidirect C_p the cyclic complements have normalizer exactly themselves: the projection to C_p makes every normalizing base element centralize the generator, and fixed-point-freeness makes that element zero. Sylow theory therefore gives exactly |V| subgroups of order p. Since any image of G has order dividing |G| and the target order p m^(p-1), its order is either one or p. Distinct p-Sylows intersect trivially, and each contributes b nontrivial maps, proving the exact formula F(m)=1+b m^(p-1). The target has p-rank one.

On the group of units congruent to 1 modulo p in Z/p^a Z, raising to p-1 is an automorphism: the group has p-power order, and p-1 is coprime to that order. Since -b^(-1) is a principal unit, there is exactly one principal-unit root modulo p^a. Among its p lifts modulo p^(a+1), exactly one remains a root; choose a different lift. This yields F(m)=0 mod p^a but not mod p^(a+1). CRT with the prime-to-p part of |G| sets m=1 modulo that part and does not alter the p-adic residue. Choose a positive representative at least two. This includes p=2, a=1, and prime-to-p part one without exceptions. Thus rank one realizes every strictly positive exact valuation, ruling out a finite upper coefficient.

For the d=0 boundary, S3 has abelianization C2; all maps S3->D8 factor through C2, whose images are the six elements with square one, so at p=3 the valuation is 1 although the target rank is zero. For nonabelian simple G, the nontrivial maps are injective, and the precomposition action of Aut(G) on embeddings is free. Since p divides |Inn(G)|=|G|, all counts are 1 mod p. These boundary examples are correct; the separate Director upper classification is not needed for this review.

## New kernel-checked p-adic witness construction

The original A77 Lean arithmetic only transfers a supplied residue. The new file ../sims/PrincipalUnit27.lean proves instead, constructively, the existence of the residue and exact divisibility for all integer p>=2, not just finite numerical tests. Its count_step proves

    1+(pv-1)(x+qt)^(p-1)
      = 1+(pv-1)x^(p-1) + qt + pqw

for x=1+pu, q=pq0, and some integer w. This follows by the first-order power expansion. Induction at q=p^(a+1), choosing t to cancel the current quotient, reaches every multiple of p modulo p^(a+2). The exact_valuation theorem specializes the desired residue to p^(a+1) and proves nondivisibility by p^(a+2) using integer cancellation and the remainder of 1+pw. The arbitrary integer parameter v may be specialized to p^(d-1); then pv-1=p^d-1. CRT, choice of positive representative, and the finite-group count above remain analytical, not formalized. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a checks all five declarations with only propext, Classical.choice, Quot.sound. No sorry or extra axioms.

## Exact spectrum corollary (conditional only on the separately proved sharp minimum)

Let P be a nontrivial finite p-group of order n, c=v_p|Aut P|. A106's exact-minimum theorem (blob 241579cb5497350b9ffeec580c1e28217cdad389) gives m(r)=min(r,r-floor(r/n)+c), attained by a finite target of rank r. Since m(0)=0 and m(r)-m(r-1) belongs to {0,1}, every valuation v>=m(r), r>=1, is attained. The minimum itself is attained; if v>m(r), choose a target of rank r-1 attaining m(r-1), and take its direct product with A77's rank-one target of exact valuation v-m(r-1)>=1. Ranks and valuations add. At rank zero all images of P are trivial. Thus there are no missing valuations above the sharp minimum. This is a deduction from A106+A77, not an independent original-solution count. The corollary also applies whenever the same adjacent-rank minimum formula has been established for a general source with d>0 (rank-zero minimum always 0, using the trivial group).

## Scope

Wang arXiv:1709.04829v1, p.21, (4.1), asks the two-sided rank bounds for a fixed source as represented in the dossier and pinned prior source review. The counterexamples disprove that literal mathematical formulation. I have not independently obtained the full final JCTA version (DOI 10.1016/j.jcta.2019.04.005) or established external novelty. No promotion to verified original, no change to the original-solution count.
