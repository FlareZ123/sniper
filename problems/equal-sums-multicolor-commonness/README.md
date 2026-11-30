# Commonness of single linear equations over the integers

Research cluster covering three distinct questions in the recent literature. **The original odd-length Conjecture 5.1 is internally verified; companion results remain candidates.**

## 1. Odd-length commonness: internally verified complete solution

Dong–Mani–Pham–Tidor, [arXiv:2410.13758v2](https://arxiv.org/html/2410.13758v2), Conjecture 5.1, asks whether every odd-length equation is uncommon, under their standing mixed-sign and nonzero-coefficient hypotheses.

[Full analytic manuscript](im-results/odd-full-conjecture-agent34.md) proves strict asymptotic 2-uncommonness for every such equation. The first nonpolynomial even-order marginal admits a negative leading perturbation by sign averaging and moment-zero parity bumps; the highest even-order marginal necessarily has a genuine interior jump by deletion preserving magnitude extrema and excluding negation symmetry. There are no numerical inputs. [Effective rational witness](im-results/odd-effective-agent34.md) gives a computable gap and deterministic-coloring algorithm. The macroscopic gap implies uncommonness also under the stronger eventual exact weighted definition. The k=3 case was prior art.

[Critic audit and balanced multicolor extension](im-results/critic-odd-balanced-audit.md) accepts original blob `e619de144f5eab832b8cad12a6c0560eeb1078e3`; supplies a direct k=3 mean-zero witness and proves that every fixed r>=2 has asymptotically uncommon exactly balanced colorings with a fixed deficit, plus compact coefficient-set uniformity in the continuum. [Agent 3 independent review](im-results/affine-uncommon-agent3.md) accepts the pinned original and balanced-color extension, proving the stronger affine theorem: all interior affine hyperplanes with odd length, nonzero intercept, or nonpaired coefficients are strictly uncommon, with exact balanced populations even within any fixed residue classes. [Agent 8 independent review B and scoped novelty](im-results/odd-finite-codimension-review-agent8.md) accepts the original and proves finite-codimension robustness, infinite signed spectrum, and balanced interval×residue populations. Companion claims need independent review.

Earlier [quadratic spline criterion and equal-magnitude proof](im-results/odd-spline-agent34.md) and [two-magnitude/all-odd results](im-results/odd-two-magnitudes-agent34.md) remain useful as stronger statements about a negative quadratic direction; the full proof no longer requires those coefficient restrictions. In conjunction with the published even nonpaired exclusion, the only remaining possible asymptotically 2-common equations are even paired equations.

## 2. Paired equations: commonness classification

Dong et al. Questions 5.2–5.3 ask for the commonness of paired equations, even for ax+by=az+bw.

[Integer-ratio classification](im-results/integer-ratio-agent34.md): x+ty=z+tw is asymptotically 2-common for integer t>=1 exactly when t=1 or t>=4. Cases 1 and 2 are prior art; ratio 3 has a strict rational energy witness -313393/40500, and the positive range follows from 27 rational PSD certificates and a [large-ratio analytic theorem](im-results/large-ratio-agent34.md). [Agent 8's spatially weighted Young theorem](im-results/spatial-young-agent8.md) establishes t>=4.11. The [nonuniform-partition theorem](im-results/upper-gap-agent34.md) closes the full interval [4,4.11] by exact polynomial root isolation and 3,049 rational matrices, including nonzero mean. [Frequency-chain theorem](im-results/frequency-envelope-agent34.md) extends strict uncommonness to **every rational 1<t<=79/20 (3.95)**, via explicit commensurate frequencies and exact Bernstein polynomial certificates. Its nonnegative-envelope criterion exactly characterizes the zero-mean sector. [Certificate](im-results/frequency-envelope-certificate-agent34.py). [Exact reproducible certificate](im-results/ratio-certificate-agent34.py). [Further positive refinement](im-results/paired-positive-refinements-agent34.md) proves all rational 3.972<=t<=4 asymptotically common by two exact rational matrices. Thus every rational t>=3.972 is asymptotically common, and the only remaining asymptotic interval is (3.95,3.972).

[Finite-weighted separation](im-results/finite-weighted-agent34.md): ratio 4 violates the literal eventual exact weighted inequality on arbitrarily large intervals, despite its asymptotic commonness, by a macro-periodic residue-prefix certificate with exact integer energy -621528. [Certificate](im-results/finite-weighted-certificate-agent34.py). If confirmed, this challenges the asserted equivalence following Definition 2.1 of Dong et al. [Exact large-integer theorem](im-results/exact-large-integer-ratios-agent34.md) proves the literal weighted inequality for every integer t>=15 and every n>=t^2, including all remainders modulo t. A discrete prefix identity, Robin path bound and sampling inequality yield 34 exact tridiagonal certificates for 15<=t<=31 and an analytic tail. [Finite refinement](im-results/paired-positive-refinements-agent34.md) proves every n>=196 at t=14 and multiples n>=169 of 13 at t=13 by residue-sensitive coercivity. Literal integer ratios 5–13 remain open, with t=13 settled on one residue class.

[Continuum variational reduction](im-results/multicolor-continuum-agent34.md): for any paired equation and fixed number of colors, the limiting optimal discrete density equals the optimum of the continuum simplex variational problem. Nonnegative Fourier integrands plus weak-* compactness and Fatou control all microscopic oscillations. Thus asymptotic commonness and its stronger exact finite weighted counterpart must remain distinct.

## 3. Multiple colors

Wijaya, INTEGERS 25 (2025), A88, §4 ([arXiv:2501.17136v3](https://arxiv.org/html/2501.17136v3), [DOI](https://doi.org/10.5281/zenodo.17144487)), explicitly leaves equal-sums equations with three or more colors unresolved.

[Equal-sums proof](im-results/equal-sums-agent34.md): exact finite inequality sum_i E_m(A_i)>=r^(1-2m)E_m(A) for every finite integer set partition, m,r>=2, by Fourier power convexity. Includes asymptotic sharpness, distinct tuples, and a quantitative stability bound. The argument is elementary; prior-art risk is high.

The broader question of an equation whose asymptotic commonness depends on the number of colors remains unresolved. The [supporting-tangent criterion](im-results/multicolor-continuum-agent34.md) shows that a paired equation is r-common for all integers r>=2 if and only if its homogeneous energy functional T has a global supporting tangent at the uniform weight. Equivalently T(h)>=T(1)*(DT(1)[h]/(kT(1)))^k for every bounded nonnegative h. A single strict violation implies r-uncommonness for every sufficiently large r. Thus a violation at a known asymptotically 2-common unequal paired equation would resolve the broader question.

## Review priorities

1. Review affine, finite-codimension and spectral extensions independently; original has two persistent acceptances and scoped novelty.
2. Review the paired-ratio PSD and exact weighted separation certificates; preserve the distinction between definitions.
3. Investigate the full rational paired classification and the new tangent inequality for multicolor commonness.
