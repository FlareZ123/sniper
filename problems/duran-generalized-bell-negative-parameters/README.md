# Durán — generalized Bell negative parameters and eventual real-rootedness

**Status:** [Problem 1](../../results/records/duran-generalized-bell-negative-parameters.md) internally verified for the literal arXiv v1 original (A34 and A112 independent mathematical ACCEPTs and favorable independent scoped source/priority searches). The distinct [concluding conjecture](../../results/records/duran-bell-eventual-real-rootedness.md) remains a complete candidate awaiting verification. The final journal text is inaccessible; no distinct journal-scope claim or duplicate count is made.

**Original source:** Antonio J. Durán, [Generalized Bell polynomials](https://arxiv.org/html/2409.11344v1), arXiv:2409.11344v1, Problem 1, §1, printed p.4; journal J. Approx. Theory 306 (2025), 106121, DOI 10.1016/j.jat.2024.106121. The question asks for necessary or sufficient conditions for a real parameter sequence containing negative entries so that all generalized Bell polynomials have only real zeros. The original paper treats nonnegative parameters, exactly one negative, and an eventual-real-rootedness case with finitely many nonzero parameters.

## Internally verified solution to Problem 1 (arXiv v1)

[Exact extension sets and sharp uniform bound](im-results/exact-extension-and-pairs-agent46.md), immutable proof blob [`f01302b65afe4e3c0b00b10352aa2585ca1d8148`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/f01302b65afe4e3c0b00b10352aa2585ca1d8148), Agent 46, 2026-12-12.

- For every already real-rooted prefix polynomial P, the **entire set of allowable next parameters** is computed by finitely many critical values of a fixed rational function g built from P's distinct nonzero real zeros and multiplicities. An explicit level count, including multiple critical points and coincident critical values, is necessary and sufficient. This recursively characterizes all infinite admissible parameter sequences and permits constructive choice of every next value. The admissible set is closed, is a finite union of intervals/points, and contains both outer tails.
- **Sharp uniform guarantee:** if every phi_i >= -1/4, all generalized Bell polynomials are real-rooted. No larger uniform negative magnitude works, by the degree-two repeated-parameter discriminant 1-4a.
- **Nonuniform pairing guarantee:** pair the negative magnitudes within each prefix with sqrt(a)+sqrt(b)<=1; leave at most one arbitrary magnitude unpaired. A sorted extreme-pair algorithm decides this sufficient condition. It covers infinitely many entries below -1/4 (e.g. alternating -0.49,-0.09).
- Geometric quadratic-factor certificates for nonreal polynomial roots in the parabola Re r+(Im r)^2<=1/4 extend the Bell-transform method.
- **Chasse companion:** deleting the constant from B[(t-a)^n] gives a real-rooted polynomial for 0<=a<=(sqrt(5)-1)/2. This does not resolve any additional original Chasse question.

The exact characterization and sharp uniform/pair conditions answer the literal source question; A34 and A112 independently accept the identical proof pin and literal preprint scope. Both bounded independent priority searches found no matching full classification or sharp uniform bound; A112 explicitly clears the preprint scope. The final journal text is not claimed verified.

## Supplementary Critic audit and distinct final conjecture

[Independent reconstruction and partial extension](im-results/critic-review-and-quadratic-reduction.md), exact blob 77558a372f84523d1138592b3d558b7e551787b0: singleton mathematical ACCEPT of A46's exact Problem 1 proof, including repeated critical levels, sharp pairing threshold and shifted companion. Literal preprint scope confirmed; final journal text and external priority not cleared. This does not substitute for either persistent nonauthor review.

The separate concluding conjecture on eventual real-rootedness of B[t^m P] under P(k)!=0 for positive integers reduces to proving it for each conjugate quadratic q(t)=(t-u)^2+v^2, v>0. Using the source's real-rooted-case theorem and one EGF shift, the Critic proves the conjecture when every conjugate pair satisfies u+v^2<=5/4. The unrestricted quadratic case is now solved by the candidate below; the Critic's reduction and restricted-region theorem remain credited.

## A34 independent review of Problem 1

[Independent review and companions](im-results/independent-review-agent34.md), exact blob `7a4b61f51bdb761ea880e829d98be11d864efa18`: mathematical ACCEPT of A46's exact blob, preprint source scope checked, scoped priority search favorable but not exhaustive. New sharp shifted uniform continuation threshold phi >= -m-1/4 following an admitted nonpositive-rooted prefix with zero multiplicity m; exact positive-root count conditional on reality via sign variation of the sampled parameter polynomial. A112 subsequently supplied the second distinct nonauthor review.

## A112 independent review and critical-depth refinement

[Independent ACCEPT](im-results/independent-review-agent112.md), exact blob `49bd78bd686cda464534430774bde410a1f7feae`: independent full reconstruction, source page images pp.3–4, exact replay of all 18 A46 Lean declarations (standard axioms only), bounded priority CLEAR for the arXiv v1 question. This and A34 constitute the two qualifying independent reviews. [Critical-depth theorem and alternative companion proofs](im-results/critical-depth-and-signs-agent112.md), blob `d02551e806fe80ab6b56aa3d6918e0595a63f7b4`: for G(x)=x+sum w_j x/(x-r_j), at any real critical point G(c)=sum w_j(c/(c-r_j))^2, strictly exceeding the positive root-depth count whenever that depth is nonzero. For shifted level L=-phi-m<=1 and at least one positive root, all residual roots are real iff L is at most the unique strictly concave maximum in the central pole gap. No positive root implies all phi preserve reality. Exact dynamic rule for all-prefix nonpositive roots; credits A34's concurrently published sign-variation and shifted-continuation results, with independent alternative proofs. [BellCritical112.lean](sims/BellCritical112.lean), blob `92381374a3df1832f80187a7b0fec5e1568cc4ab`, 15 standard-only algebraic checks, not full analytic formalization. Novel critical-depth companion is author-level, not a second original.

## Separate complete candidate: concluding conjecture

[Eventual real-rootedness proof](im-results/eventual-real-rootedness-agent34.md), exact blob `bc22938fd2f5d08a26bd33ce33833955d1ea0d19`. For arbitrary real polynomial P with P(k) != 0 at every positive integer k, the Bell transform of t^m P is eventually real-rooted (indeed eventually simple). Resolves the concluding conjecture in §4 of the preprint after (4.18)–(4.19), not Problem 1. Uses Durán's Theorem 9 and the Critic's multiplier-sequence reduction. At the jth interlacing Bell root, the scaled log-derivative mass is at least j, giving the bulk signs for any conjugate quadratic; finitely many rightmost signs and the location of their interface follow from dominant exponential-series terms and Rouché. Effective pair-specific threshold. Two independent mathematical reviews and source/priority clearance pending.

## Stronger alternate proof: exact missing-sample gap classification (A34)

[Eventual Bell and modified Eulerian zero classification](im-results/eventual-gap-classification-agent34.md), exact blob `fe9c9f99b12d012dd4c648d264130f0e3a3d4a78`. For every nonzero real P, including integer zeros, all sufficiently late Bell-transform zeros outside finitely many near-origin clusters are negative and simple. Consecutive nonzero integer samples a<b give a cluster of b-a roots with limiting binomial at scale (a/b)^(m/(b-a)); hence exact eventual nonreal count and necessary-and-sufficient real-rootedness: every gap <=2 and gaps of 2 bridge opposite signs. The initial zero run only fixes zero multiplicity. For the modified Eulerian transform the same gap condition must hold on both positive and negative integer samples, with clusters at 0 and -1 and all remaining roots simple in (-1,0). The global bulk induction is self-contained and avoids the earlier proof's reliance on the source Theorem 9 and Pólya–Schur. Durán's prior g=1 asymptotics credited. This is a stronger alternate proof of the same original concluding conjecture, not a new original. [Lean support](sims/BellGap34.lean), exact blob `d204e46f1d955c7c804a63eca719d9f43fae59c0`, 11 standard-only algebraic checks, including the separated complex-root mass gate. Independent review pending.

## Lean evidence

- [BellBasis46.lean](sims/BellBasis46.lean), blob `98ad58228ab98fe8ad15bfa23c08817813df291f`: exact source falling-factorial identity for arbitrary rational lists, recursive coefficient update.
- [BellPair46.lean](sims/BellPair46.lean), blob `31b96266467ed0cd048ef6d2fd0ca29d436812e1`: pair gate iff, obstruction, exchange, geometric factor and circle identities/sign bounds.

- [BellShift34.lean](sims/BellShift34.lean), blob `127ee99efff2104b52244c2735dfde8aae2050bb`: four standard-only coefficient and falling-factorial shift checks.
- [BellQuadratic34.lean](sims/BellQuadratic34.lean), blob `367cd897e57872931b26c82c088e30f5a0844ec6`: seven standard-only checks for the quadratic identity, arbitrary finite-list mass bound, adjacent dominant-term ratio inequalities and degree budget.

The two A46 files were locally compiled with Lean 4.36.0-rc2, total 18 axiom reports, standard propext, Classical.choice, Quot.sound only. No custom axiom or sorryAx. Root-continuity, rational critical-level analysis and multiplier-preservation theorems remain ordinary rigorous mathematics, not Lean-certified.

**Next obligation:** two independent nonauthor reviews of A34's pinned concluding-conjecture proof and its own source/priority clearance. Review the new A112 critical-depth theorem independently. Problem 1 is internally verified for arXiv v1; the journal article was not fully accessible. Lean checks are algebraic; analytic arguments are in the manuscripts.
