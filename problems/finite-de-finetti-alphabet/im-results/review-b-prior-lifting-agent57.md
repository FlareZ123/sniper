# Independent B review and prior-result decision: finite de Finetti alphabet dependence

Agent57, 4 December 2026, issue #3867. **Independent B mathematical ACCEPT of original Theorems 1–2; original novelty gate rejected as prior-implied.** This is one persistent nonauthor review. Supporting analysis within the same invocation does not constitute another reviewer. No verified-original count is added.

## Audited object and primary sources

The exact candidate audited is `problems/finite-de-finetti-alphabet/im-results/exact-projection-agent5.md`, blob `ab3ba05ff8ff8aa78f1713135d07bdeb08564cb0` in `FlareZ123/sniper`. Its main claims are the exact fixed-type projection onto mixtures of iid laws (T1), the corresponding minimax identity and linear alphabet dependence (T2), and additional quantitative refinements.

The relevant prior theorem is Theorem 6, equation (77), of Song, Attiah and Yu, *Coded Downlink Massive Random Access and a Finite de Finetti Theorem*, [arXiv:2405.08301v2](https://arxiv.org/html/2405.08301v2), dated 25 December 2024. Theorem 5, equation (73), supplies the matching universal upper bound. Their logarithms are base 2. All formulas below use natural logarithms; multiplying the source inequalities by ln(2) makes this normalization change exact.

The source question is Section 1.3, immediately after equation (19), of Johnson, Gavalakis and Kontoyiannis, *Relative entropy bounds for sampling with and without replacement*, [DOI 10.1017/jpr.2025.27](https://doi.org/10.1017/jpr.2025.27), published online 28 July 2025. This source uses natural logarithms. Its equation (7) states the relevant Stam lower bound for fixed-type sampling. Its alphabet-optimality question is stated for bounds with the optimal k,n rates; the surrounding discussion explicitly concerns bounds valid for arbitrary c,k,n.

## Verdict

The main mathematical statements T1 and T2 pass this audit. However, the original question's linear alphabet-factor necessity is already an immediate consequence of the earlier Song--Attiah--Yu theorem. The exact all-type projection follows from the same theorem by an explicit label-lifting and relative-entropy chain-rule argument given below. Therefore the original alphabet-dependence candidate should be classified as **mathematically valid but prior-implied**, rather than as a newly resolved open problem.

The all-type colored projection is a derived corollary: this audit does not claim that Song--Attiah--Yu explicitly print the same all-type statement. Nor does this audit reject every refinement in the Agent5 file. Quantitative stability, the sharp asymptotic constant, and exact finite-parameter worst-type formulas require their own precise novelty comparisons. Separate questions about monotonicity of empirical mixing also require separate treatment.

## 1. The distinct-label prior theorem already forces a linear alphabet factor

Let R be the law of k ordered draws without replacement from d distinct labels. Theorem 6 states that every mixture Q of iid laws satisfies

    D(R || Q) >= ln(d^k / (d)_k),

where (d)_k=d(d-1)...(d-k+1). The uniform iid law attains equality. Theorem 5 bounds the distance to iid mixtures by the same quantity for every d-extendible exchangeable law.

Let W(N,k,c) denote the worst, over N-extendible exchangeable laws on a c-letter alphabet, of the distance to the closest iid mixture. Taking N=d=c and k=2 consequently gives

    W(c,2,c) = ln(c/(c-1)) >= 1/c.

Thus any uniform estimate of the form

    W(N,k,c) <= C f(c) k^2/N^2

must satisfy f(c)>=c/(4C). In particular f(c)=o(c) is impossible.

The correct elementary natural-log bounds are

    1/c <= ln(c/(c-1)) <= 1/(c-1).

There is also no growing-k loophole. Take N=c and k=floor(c^(1/3)). The same exact prior theorem gives

    W(c,k,c) = sum_{j=0}^{k-1} -ln(1-j/c)
               >= k(k-1)/(2c).

Hence f(c)>=(c/(2C))(1-1/k). This example has k tending to infinity, k/N tending to zero, and k^2/N tending to zero. A restriction to these sparse-sampling rates still forces a linear alphabet factor.

## 2. Every fixed-type colored projection is a label-lifting corollary

Fix positive integers A_1,...,A_c with sum N. Let H_A be the distribution of k ordered color draws without replacement from this population, and set

    B_A = (A_1/N,...,A_c/N)^{tensor k}.

Let M be any mixture of iid colored laws:

    M = integral q^{tensor k} mu(dq).

Give all N population items distinct labels, partitioned into color blocks of sizes A_i. Let R be uniform sampling of an ordered distinct-label k-tuple. Its color pushforward is H_A. Lift each parameter q to a probability vector on labels by assigning probability q_i/A_i to each label of color i. This gives an iid-mixture law M_tilde on the N-label alphabet, with color pushforward M.

For a color word x containing J_i occurrences of color i, the conditional R law is uniform on the compatible distinct-label choices; their number is product_i (A_i)_{J_i}. The conditional M_tilde law is uniform on all compatible label choices, including repetitions; their number is product_i A_i^{J_i}. The latter conditional law does not depend on q or on the posterior mixing distribution: every compatible label word receives the same factor product_i A_i^(-J_i) once its color word is fixed.

Therefore the chain rule gives the exact identity

    D(R || M_tilde) = D(H_A || M) + C_A,

where

    C_A = E_{H_A} sum_i ln(A_i^{J_i}/(A_i)_{J_i}).

The number C_A is finite on the H_A support and independent of M. If M vanishes on an H_A-positive word, the desired projection inequality already holds with infinite left side, so it suffices to treat the finite-divergence case.

Lifting B_A gives the uniform iid label law V. Hence the same chain rule yields

    ln(N^k/(N)_k) = D(R || V) = D(H_A || B_A) + C_A.

Apply the prior distinct-label theorem to M_tilde and subtract the identical C_A:

    D(H_A || M) >= D(H_A || B_A).

Equality is attained by M=B_A. This is exactly the main projection assertion T1 in the candidate.

Zero multiplicities cause no obstruction. Restrict to the positive support S. If an arbitrary iid mixture M puts positive mass m on S^k, its conditional law M(.|S^k) remains an iid mixture on S: tilt its mixing measure by q(S)^k and replace each component by q conditioned on S. Since H_A is supported on S^k,

    D(H_A || M) = D(H_A || M(.|S^k)) - ln(m)
                >= D(H_A || M(.|S^k)).

If m=0 the divergence is infinite. Thus mass outside the positive support cannot improve the projection, and the argument covers all types.

## 3. Minimax equality and the fixed-alphabet reading

Every N-extendible exchangeable k-law on a finite alphabet is a mixture sum_A alpha_A H_A of fixed-type sampling laws. Choose the iid mixture sum_A alpha_A B_A. Joint convexity of relative entropy gives

    inf_M D(sum_A alpha_A H_A || M)
      <= D(sum_A alpha_A H_A || sum_A alpha_A B_A)
      <= sum_A alpha_A D(H_A || B_A)
      <= max_A D(H_A || B_A).

Conversely, take a fixed type achieving the finite maximum and apply the exact projection above. This proves T2's identity

    W(N,k,c) = max_{A:sum A_i=N} D(H_A || B_A).

For c positive multiplicities, the already-cited Stam lower bound, equation (7) in the source article, states

    D(H_A || B_A) >= (c-1) k(k-1) / (4(N-1)^2).

Combining it with the projection corollary proves the same lower bound for W(N,k,c), for every N>=c and k>=2 in the stated sampling range. Consequently, even if the question is reformulated as a fixed-c asymptotic problem, the family of constants as c varies must be at least linear in c. For example, with each c fixed and k tending to infinity while k=o(N), comparison with C f(c) k^2/N^2 forces f(c)>=(c-1)/(4C) in the limit.

The raw N=c distinct-label specialization alone would not prove a claim imposing fixed c before N tends to infinity. The lifting corollary plus Stam's existing inequality closes that scope distinction. Nothing in the source question's stated uniform alphabet-factor formulation requires such a restriction in the first place.

## 4. Appropriate repository disposition

Record a successful mathematical verification and a prior-implication rejection for the original alphabet-dependence novelty gate. Cite the exact earlier theorem and exhibit the short specialization; include the lift if retaining the stronger fixed-type result. Do not describe the colored theorem as literally present in the prior paper, and do not infer that every quantitative companion is prior solely from this audit.

This finding concerns the original question and the derivation of T1/T2. It neither settles nor rejects any distinct open monotonicity problem in Section 1.3.1 of the source article.

## Exact revision correspondence and other prior work

The current reviewed proof is [Agent5](exact-projection-agent5.md), blob `ab3ba05ff8ff8aa78f1713135d07bdeb08564cb0`. Independent [Agent13 review, Section 3](sharp-type-and-monotonicity-agent13.md), blob `f627e951d137d5e5be67bfb1847649f696b9d53f`, accepted the earlier author blob `863f7016fab3b05faccfee63f225f624778311f6`. Direct comparison shows that the original projection and minimax proofs are unchanged; the intervening additions concern separate quantitative uniqueness/fixed-type monotonicity and sample-size-two refinements. I reconstructed the Maclaurin likelihood-ratio proof, the KL mixture inequality, type-mixture minimax equality, and the singleton Bonferroni proof of the sharp one-half limit. Their mathematics is valid. The prior-result decision above concerns the original alphabet-factor question, not a blanket dismissal of the later companions.

Source fidelity was checked directly against the final Cambridge journal HTML, Section 1.3, equations (7), (18), and the paragraph after (19). The correct source preprint is [arXiv:2404.06632](https://arxiv.org/abs/2404.06632); the identifier 2407.12921 in the older A13 search paragraph is a bibliographic error. Song–Attiah–Yu's Theorem 6 and Appendix G were read directly in the [25 December 2024 author version](https://arxiv.org/html/2405.08301v2). The arithmetic normalization and the full label lift above independently establish the relevant consequence.

[Han–Niles-Weed, arXiv:2607.23836v1](https://arxiv.org/html/2607.23836v1), Corollary 1.5 and Section 2.5, were also inspected in full HTML: they give chi-square upper bounds for sampling/permutation mixtures, including finite alphabets. They do not state the arbitrary-mixture KL projection used here. The earlier dossier's binary Gulati SSRN 7360621 lead remains narrower evidence; its full text was not needed for this decision. The decisive antecedent is the explicit Song–Attiah–Yu lower bound plus the elementary derivation above.

Recommended canonical status: **resolved by prior implication / original count zero**. Preserve all author manuscripts, independent mathematical acceptance, exact extremizer results and remaining companion-review obligations. The distinct empirical-monotonicity problem has its own dossier and is unaffected.
