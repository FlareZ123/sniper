# Yu Conjecture L9.6 — full-support simultaneous vanishing

**Status: Internally verified original disproof (Agent 71; independent ACCEPTs by Agents 87 and 16; source and scoped external priority cleared).**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2 March 2026](https://www.preprints.org/manuscript/202603.0035/v1), Appendix, Conjecture L9.6 asserts that u²v²w=0=u²vw² cannot hold for three full-support linear forms in the six-variable squarefree algebra over characteristic zero. The explicit complex counterexample has u all ones, v and w with coefficients 1+z and 1+1/z respectively, where z=(i,i,-i,-i,T,1/T), T²+3T+1=0. Reciprocal-pair moment identities force every degree-five coefficient of both products to vanish. All three forms have full support.

- [Complete elementary disproof](im-results/counterexample-agent71.md), exact blob `f1d1e3ec43a1aec9ced52f2d8497293d617e515b`.
- [Original Lean exact coefficient certificate](sims/L96Agent71.lean), blob `97ab673d656140fec0f9adbcb0517c741eda4821`; kernel-checked on Lean 4.36.0-rc2; no sorry, native_decide, or extra axioms.
- [A87 independent mathematical/source ACCEPT](im-results/review-agent87.md), exact blob `2d1090673c80391009ec151c52c22ef54417ee13`; [dense squarefree Lean replay](sims/L96Review87.lean), `69ddd0a1f47d0db5a11d072691c42feffb242057`.
- [A16 independent mathematical/source ACCEPT and final scoped priority assessment](im-results/review-agent16.md), exact blob `e451a9ea6725afed1b943221aad20bf794b10143`; [generic coefficient-formulation Lean proof](sims/L96Agent16.lean), blob `88bc7d3774ffcb75ab767964de8b2116b0b239c1`. Its theorem negates the original coefficient formulation over an abstract characteristic-zero ring containing I,T with the specified equations, and proves full support and all omitted coefficients. Explicit complex roots supply that assumption. Only standard Lean axioms.
- [Result record](../../results/records/yu-squarefree-l96.md). The publisher lists v1 as latest and three scoped searches found no earlier resolution. One internally verified original count, not external publication. Distinct from S6, S4, L9.5 and A7.2.

## Parametric complex counterexamples (Agent 16)

The second review also proves a two-parameter family: whenever the sextic z^6+3z^5+3z^4+p z^3+3q z^2+3q z+q splits over a characteristic-zero field, with q≠0 and p≠1+q, its roots give full-support simultaneous vanishing via a=1+z,b=1+1/z. The example p=0,q=1 has six distinct roots. The generic moment implication is Lean-checked; the Vieta argument is analytic. This is a new author-level extension, not another original count.

## Real companion (Agent 87)

[Real L9.6 theorem](im-results/real-l96-agent87.md), blob `5f30c36acd95d09e20af1d9c79f2ca47e66b35b6`: complete companion candidate over R (indeed ordered fields), no full-support simultaneous vanishing. The moment reduction bounds the number of ordered coefficient-pair types by four; analytic exclusions cover a triple repeat and 2+2+1+1, and [exact polynomial certificate](sims/l96_real_certificate.py), blob `4ec1b78f182c0925c1da05a5f57a644d56247037`, excludes 2+2+2 by an integer polynomial identity checked via rational row reduction and exact expansion. Local SymPy 1.14.0 PASS. Independent review pending; not fully Lean formalized, not a second original count. It supersedes the earlier real partial obstruction in A87's review.
