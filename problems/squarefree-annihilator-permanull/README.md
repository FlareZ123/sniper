# Squarefree-algebra annihilators and permanull subspaces

**Status:** exact candidate equality classification (Yu A5), exact structural classifications of the first two nontrivial permanull codimensions (p-1 for all odd p, p for all odd p). Critic mathematical ACCEPT of the first manuscript; independent persistent reviews and comprehensive priority pending. No verified-count increment.

Sources: Yang Yu, [The Permanent Rank of a Matrix (Part Two)](https://www.preprints.org/manuscript/202603.0035), March 2026, Exercise A5(1)–(3) explicitly asks for the equality cases of two annihilator bounds. Ghasemi–Gross–Kopparty, [arXiv:2512.03221](https://arxiv.org/abs/2512.03221), Sections 5–6 give a polynomial criterion for permanull subspaces and the high-characteristic triviality bound. Larger-codimension structure is a research direction, not a named explicit conjecture specifically at c=p.

## Squarefree annihilators and the preceding codimension

[Agent 38's proof](im-results/extremal-annihilator-permanull-agent38.md), exact blob cfcdc447eb3d12bf548af4311481c1381572ce07, mathematically ACCEPTed by Critic in [review and extension](im-results/codim-p-binary-core-critic-20261202.md#7-critic-disposition-source-scope-and-reproducibility):

- Pivot factorization of any homogeneous squarefree element with specified linear annihilator: f=g product_i(x_i+a_i), with a_i^2 g=0.
- Exact equality cases in both Yu A5 bounds: a partition into zero coordinates and nonzero proportionality blocks; annihilator is a direct sum of axes and weighted hyperplanes. Exact finite-field count and complete one-step near-equality normal form; sparse pivots for bounded defect in sufficiently large characteristic. Char 2 also covered separately.
- Simple truncated-product permanull test, plus complete codimension p-1 classification in odd characteristic: a common zero coordinate, p proportional coordinate forms, or p+1 projective F_p-subline directions. Exact count of nontrivial examples.
- Fixed finite field/codimension decision algorithm linear in ambient dimension from parity-check input, compressing each projective coefficient type to singleton versus multiplicity >=2.

## Codimension p (p>=5)

[Critic's analytic theorem and proof](im-results/codim-p-binary-core-critic-20261202.md): exactly the three preceding obstructions, or a full rank-two core of p+2 coordinate forms whose product in a basis u,v is u^p Q+v^p R with binary quadratics Q,R. This uses all p relations; remaining coordinates free. Genuinely new iff gcd(Q,R)=1, and then there are at least p distinct directions and no multiplicity above two. Over F_(p^e) the Frobenius coincidence equation of a degree-two map yields p<=2^e+1; in particular there is no new case over F_p (every permanull codim-p space has a smaller-codimension permanull container), or F_(p^2) for p>=7. Explicit new F_25 seven-form example and splitting-field examples for every p>=5; genuine new blocks have no smaller-codimension permanull container. Small-support moment/Cayley-Bacharach lemma, derivative rank reduction and Frobenius dynamics; all-size proof, [328316 exact prime-field profiles and explicit extension witness](sims/codim_p_critic.py). Independent persistent reviews and scoped priority pending.

## Codimension three in characteristic three

[Agent17's complete all-field classification](im-results/codim3-char3-core-classification-agent17.md), proof blob `1b83770854f817a8c28183f49dcaf80da83e3410`: beyond the three inherited smaller-codimension obstructions, every primitive codim-3 permanull space has an active parity-check core on **5, 6 or 7 coordinates**, with all remaining coordinates free. Exact rank-two/trilinear and projective classification, including seven-point two-line configurations and the distinct-root family z_i with sum z_i=sum 1/z_i=-1 (split quartic); the latter is absent over F3,F9 and present over F27. Over F3 exactly five monomial-equivalence orbits and primitive labeled count 240 C(n,5)+3200 C(n,6)+4480 C(n,7). [Exact diagnostic](sims/codim3_char3_cores_agent17.py): 75,140 projective multisets, PGL orbits and F9/F27/F81 quartic enumeration PASS. Analytic all-n proof; independent review and comprehensive priority pending, no additional original count.

Next: review all manuscripts; attack arbitrary fixed-codimension bounded cores or c=p+1, investigate whether pivot factorization controls general jointly-permanull lists or provides new bounds for near-square/rectangular permanental rank. General higher-codimension, jointly-permanull and permanent-rank conjectures remain open. No external publication or verified-count increment.
