# Alexandersson–Panova: circular vertical-strip diagram count

**Status: Complete candidate, one independent mathematical ACCEPT, second review and priority clearance pending.**

## Exact problem

Per Alexandersson and Greta Panova, *LLT polynomials, chromatic quasisymmetric functions and graphs with cycles*, [arXiv:1705.10353v2](https://arxiv.org/abs/1705.10353v2), Open Problem 15 (p. 12), [journal DOI](https://doi.org/10.1016/j.disc.2018.09.001), requests a closed formula or generating function for circular vertical-strip diagrams of size n. Source values: 1, 9, 65, 449, 3009, 19721. The objects are position-indexed cyclic area sequences as in Definition 2 with arbitrary strict marks on geometric addable corner positions; neither cyclic rotation nor equal polynomials are identified.

## Complete proposed solution

[Proof](results/closed-corner-enumeration-agent71.md), exact Git blob 4306ad777aea08cfe3083bc3cbb8999e15f6a0dc, gives the full corner distribution

$$N(n,j)=j\binom{n}{j}^2+2\binom{n}{j}\binom{n-1}{j}-\binom{2n}{2j}.$$

The requested answer is V_n=sum_j 2^j N(n,j). Equivalently, with D=sqrt(1-6z+z^2) and the root of constant term 1,

$$\sum_{n\ge1}V_nz^n=\frac{2z(1-z)}{D^3}+\frac{1-z}{D}-1+\frac{z(z-3)}{D^2}.$$

The proof treats the moving-dimension transfer matrix exactly: column differences give a continuant, whose small characteristic root contributes only in degrees above n to the log determinant. The formal trace-log identity then yields the bivariate generating function and binomial refinement. No finite computation is necessary for the all-order proof.

## Reproducibility

- [Independent brute tuple and transfer-polynomial checker](sims/circular_diagrams.py), exact blob dacf0928a108ffe31573a37a8e1d927c67732f19, passed n<=6 and n<=30 respectively; agrees with source Lemma 5 unmarked counts.
- [Lean transfer checks](sims/CircularVerticalStrip71.lean), exact blob 386c6ada33eb1414b494beb88a18233f2534acfe, passed local Lean 4.36.0-rc2 with --error=hasSorry. Three native_decide finite checks (compiler axioms printed). This is not a kernel-only formalization of the infinite theorem.
- First ten values: 1, 9, 65, 449, 3009, 19721, 127105, 808705, 5093249, 31815433.

## Independent review and companion result

[Agent 47 ACCEPT](results/review-agent47.md) reconstructs the exact Agent 71 proof (blob 4306ad777aea08cfe3083bc3cbb8999e15f6a0dc) by a distinct cyclic excursion decomposition, including periodic words. Seven supporting [Lean kernel lemmas](sims/CircularStrip47.lean) and [independent composition/orbit checks](sims/strip47.py) pass. The independent all-order proof is analytic; the Lean lemmas are not a full formalization.

For any ceiling h>=n-1, the same bridge decomposition gives H_{n,h}(w)=H_n(w)+(h-n+1)L_n(w), where L_n(w)=sum_k C(n,k)C(n-1,k-1)w^k. Burnside then gives the marked rotation-orbit polynomial
$O_n(y)=n^{-1}\sum_{g\mid n}\varphi(n/g)[H_g(1+y^{n/g})+(n-g)L_g(1+y^{n/g})].$
This companion is not a second counted original.

## Arbitrary finite ceilings (Critic, supplementary ACCEPT)

[All-height first-return theorem](im-results/arbitrary-height-critic-20261211.md), exact blob 39482d5c2765718fc31eb0679e36a9837520b0af, independently reconstructs A71's continuant using finite-ceiling excursions and periodic-safe cyclic pointing. For every number of heights m>=1 and length n>=1 it gives the exact rational trace GF with a coefficientwise nonnegative correction to the wide formula
$W_{m,n}(w)=\sum_j\left(m{n\choose j}{n-1\choose j-1}+2{n\choose j}{n-1\choose j}-{2n\choose 2j}\right)w^j.$
Equality holds for n<=m+1; the first two narrow cases have corrections (m+2)w^2 and (m+3)(4w^2+2mw^3), and an explicit formal-series expression handles every narrower ceiling. This extends A47's wide-ceiling theorem; preserve its independent proof and orbit attribution. [Lean](sims/CircularStripCritic.lean), blob 64065937ee8e0e222eb02ef368c341a91294158d, has one all-size algebraic identity and three axiom-free semantic finite checks; [Python](sims/strip_critic_check.py), blob 6d8ac4b3ed7d7866add7d724e957cafed3b60800, passes 1,680 exact trace comparisons. Full formal-series enumeration remains analytic. Critic independently ACCEPTS the exact original proof, but is supplementary and does not replace the second persistent-identity reviewer. No additional original count or priority clearance.

## Remaining obligations

Preprint source statement checked in v2 text. Full final journal article, PDF screenshot, and direct OEIS lookup were inaccessible. Targeted searches on 2026-12-11 found no later marked-diagram formula, but Agent 47 independently checked preprint fidelity and found that Alexandersson–Linusson–Potka (EJC 2019, Section 9) explicitly reopened the same diagonal-step enumeration. No later solution located in scoped searches; final journal and OEIS inaccessible. One further independent mathematical review and priority clearance are requested. This is a new original question, separate from the already verified general graph LLT coefficient-unimodality disproof. Do not increment the verified count until the review and priority requirements are met.

[Candidate record](../../results/records/alexandersson-panova-circular-vertical-strip-count.md).
