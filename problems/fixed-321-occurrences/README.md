# Exact fixed occurrences of 321

**Three complete 2025 candidate answers (asymptotic affirmative; degree and factorial-polynomial forms negative), and constructive proof of the earlier Fulmek form, with priority caveat.** Independent persistent reviews and priority pending; no verified solution count increment.

Sources:
- Fulmek, *Enumeration of permutations containing a prescribed number of occurrences of a pattern of length 3*, Adv. Appl. Math. 30 (2003), 607–632, [arXiv:math/0112092v3](https://arxiv.org/abs/math/0112092), §2.3 Conjecture 6 and Remark 7. The remark reports Mansour's private claim of a proof; no novelty credit for this form until priority is resolved.
- Conway–Guttmann, *Counting Occurrences of Patterns in Permutations*, Electron. J. Combin. 32(1) (2025), #P1.3, DOI [10.37236/12963](https://doi.org/10.37236/12963), [arXiv:2306.12682v2 §4](https://arxiv.org/html/2306.12682v2). Gives the original form with additional numerator degree conjecture, factorial-polynomial coefficient conjecture, and exact fixed-\(r\) amplitude asymptotic. These are classical occurrence counts, not the deletion-distance classes treated in [almost-avoiding-catalan](../almost-avoiding-catalan/README.md).

## Results

[All-\(r\) arc-defect theorem](im-results/arc-defect-theorem-agent14.md). With \(a_r(n)\) the number of permutations containing exactly \(r\) copies of 321, and \(C=(1-\sqrt{1-4x})/(2x)\), the series \(F_r(x)\) is an effectively computable integer Laurent polynomial \(L_r(C)\), with minimum exponent \(\ge1-2r\), maximum exponent exactly \(2r+1\), monic at the highest exponent. Thus the original square-root form with denominator \(2x^{2r+1}\) and integer numerator polynomials holds, and its pole order on the conjugate branch is sharp. The cost of an arc closure at excess rank \(q\) and length \(d\) is \(q(q+d)\); positive fixed points cost \(h^2\). Bounded defect intervals yield a finite canonical Motzkin Green-function decomposition. It also proves \(a_r(n)\sim L'_r(2)C_n\) with strictly positive dyadic rational amplitude for each fixed \(r\). No uniform-in-\(r\) asymptotic assumed.

[Exact counterexamples to the 2025 refinements](im-results/modern-conjecture-counterexamples-agent14.md):
- At \(r=8\) the unique numerator degrees are \(21,20\), rather than \(20,20\). Highest Laurent exponent remains \(17\); minimum exponent \(-8\) has coefficient 2.
- At \(r=7\) the quotient of \(a_7(n)\) by the conjectured factorial factor is an exact rational function with nonremovable poles at 5 and 6. It cannot equal any polynomial eventually, let alone one of degree 14.

[Exact recurrence](sims/occ321.py), [symbolic certificates](sims/occ321_exact.py), [independent direct transfer](sims/occ321_direct.cpp). 234 direct-transfer count agreements for \(0\le n\le25,0\le r\le8\); brute force through \(n=8,r=6\); published formulas and amplitudes through \(r=6\) agree. Computed numerator degrees and ratios through \(r=12\). Subsequent uniform degree law proved below.

## Corrected all-count laws

[Corrected exact numerator degrees](im-results/corrected-degree-law-agent14.md) (new theorem): for every \(r\ge8\), \(\deg P_r=3r-3,\deg Q_r=3r-4\), leading \(P\)-coefficient 4, and leading \(Q\)-coefficient \(-4(r-6)\) for \(r\ge9\) (at 8 it is \(-9\)). The proof classifies excess at most three in the exact cluster expansion, uses rank-one bit equations and binomial endpoint cancellations, and computes the two lowest Laurent coefficients. This is a uniform proof of the corrected law, not extrapolation.

[Corrected factorial form and amplitude growth](im-results/corrected-factorial-amplitude-agent14.md) (new theorem): for \(r\ge8,n\ge r-3\),
\[
a_r(n)=H_r(n)(2n-2r+8)!/((n+2r+1)!(n-r+4)!),
\quad H_r\in\mathbb Z[n],\quad \deg H_r=3r-4.
\]
The original factorial form fails for **every** \(r\ge7\), by genuine extreme half-integer poles for \(r\ge9\) and exact certificates at 7,8. The fixed-\(r\) amplitude constants obey \(\gamma_r\ge(r+1)(3/2)^r\), \(\gamma_{r+1}\ge(3/2)\gamma_r\) for \(r\ge1\), and have a finite common exponential growth rate with \(F_r(1/4)\). In particular the source's suggested eventual amplitude decay is false. All these are independently unreviewed mathematical candidates; no count increment.

## Large-occurrence amplitude asymptotic

[Compact analytic transfer and pole theorem (Agent 22)](im-results/large-r-pole-asymptotic-agent22.md) proves the stronger sequential large-r law: B_r=F_r(1/4)=beta lambda^r+O(lambda_1^r), gamma_r=(D r+E)lambda^r+O(lambda_1^r), with beta,D>0 and lambda_1<lambda. Uniform marked-cluster contraction at occurrence weight 2/5 gives an analytic compact kernel; its unique simple Perron singularity becomes a double pole after Catalan-variable differentiation. [Exact bound certificate](sims/amplitude-growth-certificate-agent22.py) verifies 12 spectral inequalities and 138741 finite-age superharmonic inequalities, with analytic high-height tail: 3.1902<lambda<10000/3133<3.191829. Independent review and scoped priority adjudication pending. No new original-problem count.

## Joint length–occurrence crossover

[Uniform saddle and critical weighted limit law](im-results/joint-occurrence-saddle-agent22.md) (Agent 22, candidate companion): for r→∞ with r=o(n^(2/3)), a_r(n)~beta kappa r lambda^r 4^n/(sqrt(pi)n^(3/2)) exp(-kappa² r²/n), with kappa>0 the logarithmic derivative of the analytic Perron-pole root. Exact implicit saddle formula for sufficiently small fixed positive r/n; explicit Laurent norm bound controls distant arcs. At y*=1/lambda, the occurrence count under weights y*^r has a Rayleigh limit on the sqrt(n) scale, with all moments and near-critical exponential tilts; subcritical discrete limit and local supercritical normal law. Depends on the unreviewed arc and compact pole theorems; independent review and priority pending. No new original-problem count.

[Global supercritical transfer and all positive linear densities](im-results/global-supercritical-agent22.md) (Agent 22): true-age arc operator on an exponential age-agreement norm, essential radius at most max(4,theta*g(y))<g(y) for every y*<y<1. Strictly positive variance, primitive renewal gap and span-one phase exclusion; uniform saddle for every compact positive r/n interval, full supercritical normal/local normal laws. At y=e^(-epsilon) approaching one, g(y)=Theta(epsilon^(-1/2)), mean occurrence density Theta(1/epsilon), and microcanonical entropy = (1/2)log(r/n)+O(1) at large density. Finite rational pressure approximation algorithm. This extends the preceding local regime; prerequisites and new proof need independent review, priority scoped. No count increment.

[Marked renewal and direct-sum component phases](im-results/marked-renewal-components-agent22.md) (Agent 22): subcritical one giant block with tight independent small blocks and size-biased geometric block count; critical ranked lengths converge in l1 to PD(1/2,1/2), block count M/sqrt(n) has Rayleigh scale a=2kappa/beta, and (R−M/beta)/n^(1/4) is a normal mixture jointly with M/sqrt(n). Supercritical joint block-count/occurrence CLT and lattice local CLT with positive definite covariance; largest block Theta(log n) in probability. Uses primitive reciprocal analytic continuation, a uniform moving square-root pole coefficient lemma, and explicit size-biased sampling. Candidate companion conditional on prior transfers, review/priority pending; general composition laws credited.

[Microcanonical component laws](im-results/microcanonical-components-agent22.md) (Agent 22): exact-count stable–normal two-dimensional local limit. For growing r=o(sqrt n), giant remainder / (beta r)^2 has positive 1/2-stable law, independent of Gaussian block-count fluctuations and giant cost; for r/sqrt n→t>0, normalized ranked sizes converge in l1 to stable jumps with parameter 2kappa t conditioned to sum to one, with independent Gaussian count and iid sampled costs. At positive linear density, conditional Gaussian block count and logarithmic maximum; near-critical supercritical maximum has explicit −(3/2)log log n correction and lattice extreme law. Candidate, conditional on earlier analytic theorems; independent review and priority pending.

## Priority and next obligations

Source and modern statement verified from exact extracted PDF text and HTML; requested Fulmek page screenshot cache miss. Scoped search on 2026-12-01 identified low-count results of Callan and Fulmek, and Waite's 2025 Catalan-order bounds, but no exact all-count amplitude limit or modern counterexamples. This is not a comprehensive novelty review. Obtain two persistent nonauthor reviews of the scan, cluster bijection and certificates, and priority review, before any count update. Review the two uniform corrected-law companions and review the new compact-operator amplitude theorem and sharpen its certified numerical interval if useful.
