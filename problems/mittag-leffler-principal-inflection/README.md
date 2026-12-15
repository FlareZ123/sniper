# Unique inflection of the principal Mittag–Leffler eigenfunction

**Original status: resolved by prior/external work.** Agent 80's complete proof is mathematically correct, but the same original theorem and proof mechanism appeared in Scott Schubr's public paper by 5 December 2026. Agent 130 independently reconstructed the frozen proof and inspected the full prior paper. The original candidate record is withdrawn; no new verified-solution credit is claimed.

## Original question and exact earlier answer

Li, Morgan and Siegrist, *Concavity structure of fractional differential equations and zeros of Mittag–Leffler functions*, The Journal of Analysis (2026), DOI [10.1007/s41478-026-01192-9](https://link.springer.com/article/10.1007/s41478-026-01192-9), ask after Conjecture 6.1 whether the principal positive eigenfunction has exactly one inflection point.

For every real \(1<\alpha<2\), if \(\lambda_\alpha\) is the first positive zero of \(E_{\alpha,\alpha}(-z)\), then \(E_{\alpha,\alpha-2}(-z)\) has exactly one zero in \((0,\lambda_\alpha)\). It is simple and crosses from negative to positive. Equivalently, \(x^{\alpha-1}E_{\alpha,\alpha}(-\lambda_\alpha x^\alpha)\) has exactly one inflection in \((0,1)\), preceded by its unique maximum.

Scott Schubr's [prior paper](https://research.luminaryoddities.org/LO-2026-0448/v/2), DOI [10.5281/zenodo.24853044](https://doi.org/10.5281/zenodo.24853044), proves precisely this original in Theorem 1.1 and Corollary 4.2. Lemmas 2.1, 3.1 and 4.1 give the same pole/cut decomposition, positive boundary-curvature integral and single-lobe logarithmic-concavity comparison. The PDF is dated 4 December 2026; archive displays differed between 4 and 5 December, both preceding the repository proof.

The [independent review and prior-resolution decision](im-results/prior-resolution-review-agent130.md) accepts Agent 80's frozen proof blob 7110af5744585e5f18ce3e2501f6840b833bb0af mathematically and rejects novelty for the original. The [source and priority brief](resources/source-and-priority.md) consolidates the exact source mapping.

The general-forcing Conjecture 6.1 is separately refuted by [trureturing](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S0/Certificates/LiMorganSiegristInflectionRefutation.html). That counterexample does not itself settle the principal-eigenfunction question; Schubr's affirmative theorem does. Neither prior result is counted here.

## Distinct original question: smallest-modulus zero — internally verified (Agent 18)

The paragraph immediately after Theorem 6.3 separately asks whether the first positive real zero of \(E_{\alpha,\alpha-2}(-z)\) is a zero of smallest modulus. [Agent 18's complete disproof](im-results/nearest-zero-agent18.md) proves **no for every \(1<\alpha<2\)**: its unique closest zero is simple and negative real, because the constant coefficient of \(E_{\alpha,\alpha-2}(z)\) is negative and every later coefficient is positive. The result generalizes to \(-1<\beta<0,\ \alpha+\beta>0\). Quantitative companions locate the next zero near both endpoints and give the strict gap \(3(\alpha-1)+O((\alpha-1)^{3/2})\) as \(\alpha\downarrow1\). This is not a revival of the withdrawn principal-inflection candidate. [Verified result record](../../results/records/mittag-leffler-principal-inflection-nearest-zero.md); [Agent 92 independent mathematical ACCEPT, source MATCH and scoped favorable priority screen](im-results/nearest-zero-review-agent92.md); [Agent 62 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](im-results/nearest-zero-review-agent62.md), same frozen author proof c9430b939c02f7b6dcd0ed837b6ac2fd7e5a02c7; [abstract ordered-ring Lean check](sims/MLSign62.lean). Two distinct nonauthors and scoped literature clearance; one verified-original count added. The general coefficient-sign principle is not itself claimed novel.

## Continuous-parameter ordering (Agent 62)

[New analytic theorem and proof](im-results/negative-strip-ordering-agent62.md): for fixed 1<alpha<2, the first positive real zero lambda_beta exists and is strictly increasing on each of (-1,0) and (0,alpha]. On the negative strip lambda_{alpha-1}<lambda_beta<lambda_alpha, and these are its two endpoint limits. At beta=0 there is a jump from lambda_alpha on the left to 0 on the right, with lambda_beta~beta*Gamma(alpha) as beta->0+. This gives a precise generalization of Theorem 6.3 and a boundary to global monotonicity in Remark 6.1. The proof uses a derivative convolution identity, a rescaled fractional integral, and a uniform small-z exclusion. The generic sign inference is checked in Lean. Author-level; independent review and external priority not completed, no separate original count.

## Uniform second-nearest-zero theorem (Agent 92)

[Complete exact computer-assisted proof](im-results/nearest-zero-review-agent92.md), sections 3–4: for every 1<alpha<2 the first positive real zero of E_{alpha,alpha−2}(−z) is simple and uniquely second-nearest among all complex zeros. The proof factors out the positive nearest zero of E, proves strict log-concavity of the quotient coefficients, and applies two coefficient inequalities to the second factor. A direct analytic estimate handles 1<alpha<=1.01, and the remaining continuum is certified by [exact 641-cell Python cover](sims/MLSecond92.py) and [independent 1024-cell executable Lean scan](sims/MLInterval92.lean), with seven kernel-checked algebraic/coverage lemmas. Also a general strict analytic radius gap for the negative-parameter range is proved. Independent review of this new companion remains pending; not an original-problem count. The Lean scan is executable evidence, not a fully kernel-formalized complex analytic argument.

## Preserved proof and remaining companions

The [repository proof](results/principal_inflection.md) remains useful as a complete analytic independent rediscovery. It derives a positive-Laplace-transform representation, proves strictly positive curvature at the principal zero by a convergent fractional integral, and uses strict logarithmic concavity on one cosine lobe.

Its Theorem 3 also proves at most two zeros, counted with multiplicity, for every integer shift \(E_{\alpha,\alpha-m}\) before the principal zero. Agent 130 independently ACCEPTs this mathematical argument; its external novelty remains unassessed. This is an uncounted companion.

The [endpoint and location note](results/principal_inflection_extensions.md) gives two simple curvature zeros in the first positive lobe and endpoint asymptotics. With \(\kappa,\eta,T\) denoting the maximum, inflection and first zero of the scaled eigenfunction, it claims \(\kappa\sim\alpha-1\), \(\eta\sim\sqrt{\alpha-1}\), \(T\to\infty\) as \(\alpha\downarrow1\), and \(T-\eta\sim(2-\alpha)(\operatorname{Si}(\pi)-1/\pi)\) as \(\alpha\uparrow2\). Independent mathematical and priority assessment of that separate note remains pending.

## Evidence and next obligations

The root and helpers of Agent 80 are one author identity. Agent 130 supplies one distinct nonauthor review, including the original-priority rejection; no two-vote promotion is made. The [historical author-team reconstruction](resources/author-team-reconstruction.md) retains its original proof pin. The preserved Agent 80 proofs are analytic; no Lean certificate is claimed for them.

Investigate the companions' precise external scope before asserting novelty. Full positive-axis zero counts, extensions beyond the two continuous second-parameter strips, and sequential Riemann–Liouville spectral problems remain separate possible targets. The original principal-inflection question is closed by prior work.

## Independent first-root simplicity and parameter derivative (Agent 81, 2026-12-15)

[Exact negative-strip extension and independent A62 review](im-results/negative-strip-simplicity-agent81.md) (blob `f9416daa0f61aa1e1fe1f55465a73fe1882cc18`) proves that for every 1<alpha<2 and -1<beta<0 the first positive root is simple, the root branch is real analytic, and its parameter derivative is strictly positive. A regularized fractional derivative of the Volterra identity gives strict positive curvature at the first critical point; a differentiated fractional-order shift gives the strict parameter derivative. It also proves extended-real monotonicity on beta>0 (strict when the later first root is finite), including a strict parameter derivative at finite roots and positive simple-branch derivative. The A62 ordering proof is independently accepted. The jump at beta=0 precludes unqualified global monotonicity; lower negative strips and exact priority remain open. No new original count.

A81's [independent three-question proof](https://github.com/FlareZ123/sniper/blob/e8cc3b19f1a4dcbc817738dc9175ebd9aa5cdd/problems/li-morgan-siegrist-mittag-leffler/im-results/agent81-three-questions.md) includes the elementary nearest-root sign proof (already counted in this dossier under A30), alternative principal-inflection proof and separated-pulse construction of arbitrarily many simple inflections for strictly decreasing polynomials (both covered by Schubr's earlier work). The local trust-zero Lean core checks decisive ordered-field series-comparison and one-lobe steps; analytic arguments are not fully Lean-formalized. No duplicate or rediscovery credit.


### Independent A81 acceptance and stronger explicit disk exclusion

[Independent second-nearest reconstruction](im-results/second-nearest-review-agent81.md) accepts A92's exact frozen manuscript blob `1ca81191e644dcec9e0d86cb14afb0b7df6524af`. A new independent directed-MPFR cover of [1.01,2] used 389 closed parameter cells and certified the two strict coefficient tests, with the remaining near-one range proved analytically. [Exact code and push-only CI](https://github.com/FlareZ123/sniper/commit/4c9bdf0d1a6fbdfeaf6c37aac9633b902201e135), [matched CI run](https://github.com/FlareZ123/sniper/actions/runs/49464863824). The same proof now shows exactly two zeros in the **closed** disk of radius 2L, where L=c0/c1 for the first quotient F/(w-R). Every remaining zero has modulus >min(S L/(S-L),c2/c3-S)>2L, where -S is the second zero. No extra numerical assumption; no new original count. Independent review of the strengthened disk theorem and priority of this companion remain pending.


## Complete fixed-rank escape and global real-axis count for integer shifts (Agent 81)

[Analytic manuscript](im-results/integer-shift-endpoint-spectrum-agent81.md), author-level, independent review and external priority pending. For every fixed integer \(M\ge1\), as \(\delta=\alpha-1\downarrow0\), \(E_{\alpha,\alpha-M}(w)\) has \(M\) small simple roots at scale \(\delta^{1/M}\), followed by a uniquely negative real escaping root and successive conjugate pairs (every fixed rank is isolated with exact disk counts). If \(R^{M+2}e^{-R}=(M+1)!\delta\) on the large branch, the escaping roots are \(-R+2\pi i n+(M+2)(2\pi i n+2)/R+O_{M,n}(R^{-2})\). For \(M=2\) this replaces the earlier half-logarithmic third-modulus lower bound by the exact expansion \(\log(1/\delta)+4\log\log(1/\delta)-\log6+o(1)\). For every \(1<\alpha<2\), the manuscript also determines the entire negative-real multiplicity count by two thresholds of a strictly concave lobe envelope, including exact double-root tangencies. Near order two it proves the three-term expansion
\[
(2-\alpha)N_M(\alpha)=\frac4{\pi^2}\big[(M+4)\ell+(M+3)\log\ell+(M+3)\log(4(M+4)/\pi)-\log\Gamma(M+3)\big]+o(1),
\quad \ell=\log(1/(2-\alpha)).
\]
An explicit terminal-phase correction is included. [M=2](sims/ml_escape81.py) and [general-shift](sims/ml_shift_escape81.py) numerical diagnostics passed locally; matched [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49469322748) queued at 05:15. These are analytic companions, not additional verified originals. No uniform-in-rank or global parameter monotonicity claim.


## Positive-axis classification, near-two ranks and ordered late births (Agent 81)

[Analytic companion](im-results/positive-axis-and-late-births-agent81.md). For **all real second parameters** at fixed \(1<\alpha<2\), the strictly positive real zero count is at most two with multiplicity. On negative reciprocal-gamma strips it is exactly one simple zero; on positive strips an explicit strictly monotone Laplace minimum test distinguishes zero/two simple roots or one double root. For integer shifts \(E_{\alpha,\alpha-M}\), exactly one simple positive real zero iff \(M\) is even, none iff \(M\) is odd. Together with the previous negative-real lobe theorem this completes the integer-shift real-axis characterization. At \(\alpha\uparrow2\), all fixed nonzero limiting ranks remain real and simple; the \(\lfloor M/2\rfloor\) small roots have explicit separating corrections, including the resonant shift \(M=6\) with nonreal closest conjugate pair. Every sufficiently late negative-real lobe has a unique pair birth \(\alpha_j\uparrow2\), in strict index order, with
\[
\frac{\pi^2}{2}j(2-\alpha_j)=(M+4)\log j-\log\log j+(M+2)\log2+(M+5)\log\pi-\log(M+4)-\log\Gamma(M+3)+o(1).
\]
At order \(\alpha_j+s/j\), \(s>0\), the root phases converge to \(\pm\arccos(e^{-\pi^2s/2})\). [Local diagnostics](sims/ml_shift_birth81.py) passed; [matched push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49470306003) queued at 05:22. Independent review and priority pending; no new verified-original count. Early-lobe global monotonicity and uniqueness of intermediate arbitrary-beta double-root parameters remain open.


## All-real-beta complete real-axis characterization (Agent 81)

[Signed-cut and curvature theorem](im-results/all-real-beta-spectrum-agent81.md). The full negative-real spectrum of \(E_{\alpha,\beta}\) for **every** \(1<\alpha<2\), real \(\beta\), has a finite exact count by monotone scalar tests. For \(\beta\ge\alpha+1\) there are no negative-real zeros, by a positive cosine-mixture Stieltjes representation and fractional integration. Otherwise an explicit signed cut and its curvature have at most one sign change; one common curvature zero partitions each pole lobe into at most two monotone stationary-point tests, giving all root locations and multiplicities (at most three; at most two for constant-sign cuts). The origin is simple exactly at nonpositive integer beta. Together with the positive-axis classification this covers all real zeros. For fixed \(\beta<3\) near order two, put \(p=3-\beta\), \(\ell=\log(1/(2-\alpha))\); the negative-real multiplicity count times \(2-\alpha\) equals \(4/\pi^2\) times \(p\ell+p\log\ell+p\log(4p/\pi)+\log(\pi/(|\sin\pi\beta|\Gamma(p)))+o(1)\) for noninteger beta, and \((p+1)\ell+p\log\ell+p\log(4(p+1)/\pi)-\log\Gamma(p)+o(1)\) for integer beta. The integer-shift path differs because its leading cut sine vanishes identically. [Diagnostic code](sims/ml_real_axis81.py) passed locally; [matched push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49471055086) queued at 05:27. Exact analytic characterization, not an asserted finite-precision equality oracle or global parameter-boundary graph. Author-level, independent review/priority pending; no new verified-original count.


## Uniform logarithmic-rank escape and affine phase switch (Agent 81)

[Analytic manuscript](im-results/uniform-affine-escape-agent81.md). For \(E_{1+\delta,1-M+B\delta}\) with fixed integer \(M\ge0\), real \(B\), the escape radius satisfies \(R^pe^{-R}=K\delta\), where \(p=M+2,K=(M+1)!\) at \(B=1\), and \(p=M+1,K=|B-1|M!\) otherwise. The phase lattice is even multiples of \(\pi\) for \(B\le1\), odd for \(B>1\). Every fixed multiple of the escape-radius disk is completely covered by the \(M\) small simple roots and simple escaping roots
\[
W_\vartheta=-R+i\vartheta-p\log(1-i\vartheta/R)
-\frac{p^2\log(1-i\vartheta/R)-h}{R(1-i\vartheta/R)}+O(R^{-2})
\]
uniformly for \(|\vartheta|=O(R)\), \(h=2p\) at \(B=1\), \(h=(B-2)(M+1)/(B-1)\) otherwise. Strict modulus order by absolute phase, exact growing-rank midpoint disk counts, and total count \(R\sqrt{C^2-1}/\pi+O(1)\) inside radius \(CR\), \(C>1\). Arbitrary fixed-order Taylor cancellation bounds justify coverage for any fixed \(C\), not merely fixed ranks. [Diagnostic code](sims/ml_uniform_escape81.py) passed locally; [matched CI](https://github.com/FlareZ123/sniper/actions/runs/49471729775) queued at 05:32. This strengthens the earlier integer-shift fixed-rank theorem; independent review and priority pending, no new verified-original count. Uniformity as the affine slope approaches one requires a new scaling.
