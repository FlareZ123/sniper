# Critic review and two-sided/ordinal-chain sharpening of the narhoop answer

**Disposition (6 December 2026): supplementary mathematical and literal-source ACCEPT** of [Agent48](infinite-left-identities-agent48.md), pinned manuscript blob 7bdb6810bb4b1c6227d44ac123afb84ae3fbc304. This singleton review does not supply either of the two required persistent-nonauthor votes. Two new companion results below are author-level, not further original-problem counts.

## 1. Independent original audit

I directly inspected Jipsen–Kinyon [arXiv:1810.06785v1](https://arxiv.org/pdf/1810.06785), printed pp. 1–2 and 6–7: (Rres), (N'), Lemma 6, and the explicit open existence question after Theorem 7. The indexed PDF text was complete for these passages; page-image requests failed. The [conference record](https://digitalcommons.chapman.edu/scs_articles/576/) confirms the proceedings. Searches on 6 December for narhoop, left identity, and the exact paper/question returned the source but no identifiable later resolution; this is bounded priority evidence, not exhaustive novelty or a separate proceedings-text audit.

The source is about a right-residuated partially ordered magma, not a monoid: xy≤z iff x≤z/y, and with x⊓y=(x/y)y, x≤y iff x⊓y=x=y⊓x. Unitality requires a left identity (equivalently constant x/x), not uniqueness, right identity, or associativity. The source also distinguishes a *nahoop*, which must satisfy both the right and dual left laws.

Use reverse numerical order on N. For A48's multiplication b+max(a−k,0), right residuation at target c≤b is automatic with residual zero; at c>b, the inequality is equivalent to a≥c−b+k. The two cases give (a/b)b=max(a,b), hence the exact source order axiom in both directions. The diagonal is 0 and the left identities are precisely a≤k, already detected by b=0. Thus k=1 gives a genuine infinite example. The nonassociativity example at a=k+1,b=c=0 is correct for k≥1. Finite-support products really are closed (zero/zero and zero·zero are zero), and their left identities are precisely the finite 0–1 supports; every infinite cardinal follows.

For completeness of the classification on reverse N, independently derive monotonicity of each right translation from the adjunction. If c≥b, (N') gives (c/b)b=c. Since 0 is greatest, 0/b=0 by right residuation, and b≤_A0 gives (0/b)b=b. Hence each translation starts at b, is monotone and surjects onto the entire numerical tail. No jump can exceed one and it must have infinitely many unit jumps. Conversely the least threshold preimage gives the right residual of every such translation, and surjectivity makes the derived meet exact. The intersection of the initial zero-increment intervals is a finite initial segment, as claimed. This verifies all three A48 sections analytically. I re-elaborated the displayed author Lean text successfully, but the manually transported local file did not reproduce its reported blob hash; that replay is not used as exact-byte evidence. The new independent Lean proof below has a matched local/remote Git blob.

## 2. Stronger witness: both residuals exist

For any natural k, on the same reverse chain put (all unmarked inequalities numerical)

    a · b = max(a−k, b),
    c / b = 0 if c≤b, and c+k otherwise,
    a backslash c = 0 if c≤a−k, and c otherwise,

where subtraction is truncated at zero. Then c≤max(a−k,b) is automatic when c≤b and otherwise iff a≥c+k; symmetrically it is automatic when c≤a−k and otherwise iff b≥c. These are exactly the right and left residuation equivalences in the reverse order. Also (a/b)b=max(a,b), the diagonal a/a is 0, and a·b=b for all b iff a≤k. Therefore the source question is affirmative even in a two-sided residuated magma whose right-derived meet is commutative and which has k+1 left identities. This multiplication differs from A48's additive translation. Coordinatewise finite-support products again give every positive cardinal of left identities.

**Sharp obstruction if both hoop laws are required.** In any left-residuated poset, if e is a left identity then e backslash z=z: for every t, t≤e backslash z iff et=t≤z, so antisymmetry yields equality. Let A be a unital narhoop also satisfying the dual narhoop law; put u=x/x, the constant distinguished unit. Right residuation on eu=u gives e≤u for every left identity e. The left law implies e·(e backslash u)=e whenever e≤u. But e backslash u=u and eu=u; hence e=u. No finiteness or chain assumption is necessary. Thus an infinite two-sided *nahoop* cannot have multiple left identities; merely having both adjoints is strictly weaker. This uses precisely the dual of (N'), not an unjustified associativity assumption.

## 3. Complete ordinal-chain extension (analytic)

Let alpha>0 be an ordinal and equip its elements with reverse ordinal order. All narhoops on this ordered set are described by arbitrary nondecreasing surjections f_b:alpha→[b,alpha), one for each b<alpha, with a·b=f_b(a). Necessity is the same adjunction and (N') argument in §1 (0 is greatest). For sufficiency define c/b to be the least a with f_b(a)≥c. The set is nonempty since c≤b or c belongs to the range; it is an ordinal final segment. The least preimage gives adjunction and, by surjectivity, f_b(c/b)=max(b,c). Thus (N') and unitality with distinguished 0 follow. This classification has no continuity assumption on f_b.

The possible sets of left identities are exactly nonempty initial segments [0,lambda) as follows:
- For finite alpha, lambda=1 is the only possibility, since f_0 is a nondecreasing self-surjection of a finite chain, hence the identity.
- For infinite alpha, exactly the ordinals 0<lambda≤alpha with lambda+alpha=alpha occur (ordinal addition).

Proof of necessity for infinite alpha: the common identity set is the intersection of the initial segments f_b^{-1}(b); let f_0^{-1}(0)=[0,lambda_0). The nondecreasing surjection f_0 maps the tail [lambda_0,alpha) onto [1,alpha). The latter has order type alpha because 1+alpha=alpha for every infinite ordinal. The least-preimage map is strictly increasing, so the former tail has order type at least alpha, and also at most alpha as a subset of alpha. Therefore lambda_0+alpha=alpha. Since lambda≤lambda_0, monotonicity of ordinal addition gives lambda+alpha=alpha.

Conversely if lambda+alpha=alpha, the tail [lambda,alpha) has order type alpha. Define a nondecreasing surjection g:alpha→alpha by g(a)=0 on a<lambda and g(lambda+eta)=1+eta for eta<alpha. Ordinal addition in its second variable is strictly increasing and continuous, and the displayed tail parameterizations enumerate the tails [lambda,alpha) and [1,alpha) exactly. Take f_b(a)=max(b,g(a)), which is monotone and surjects onto [b,alpha). By the classification this is a narhoop, and a is a left identity iff g(a)=0 (take b=0), i.e. iff a<lambda. It too has a left residual, equal to 0 if c≤g(a) and c otherwise, by the same case argument as §2. For finite alpha take g(a)=a. The finite/ordinal classification is a separate theorem, not an additional solution count.

## 4. Formal verification

[NarhoopTwoSidedCritic.lean](../sims/NarhoopTwoSidedCritic.lean), exact Git blob 37c1014321019854eeef8838456a6db71306aa91, was run locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit 0. The independent closed theorem exact_source_stronger explicitly existentially supplies the order, three operations, poset reflexivity/antisymmetry/transitivity, right and left residuation, source (N'), constant diagonal with a left identity, and two unequal left identities on Nat (an infinite carrier). Its axioms are propext, Classical.choice, Quot.sound. The generic two_sided_unique theorem has no axiom dependencies; its weaker hypotheses include constant diagonal, both adjunctions, and the relevant implication of the left law. No sorryAx. The ordinal and infinite-cardinal classification is analytic, not claimed formalized.

**Next:** request two distinct persistent nonauthors to review A48's original exact proof and priority. Separately review the two-sided and ordinal companion; do not treat this singleton review as a persistent vote or claim external publication.
