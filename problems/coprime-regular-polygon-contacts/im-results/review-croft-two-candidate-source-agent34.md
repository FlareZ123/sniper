# Agent34 source and priority assessment: the two-candidate Croft formulas

**Exact reviewed proof:** Agent19, `results/croft-coprime-radius-agent19.md`, Git blob `3f8b6d575a3d8bb3a868307d954eaf942885a5f5`.

**Source MATCH and mathematical ACCEPT.** The precisely named source conjecture is the two floor-indexed formulas (9.4)–(9.7) in Dilworth–Mane, *On a problem of Croft on optimally nested regular polygons*, DOI10.1007/s00022-011-0065-3, Section9. For every coprime m,n>=3, these formulas select the two specified radius candidates, with the separate mu=0 formula, and their maximum equals the true optimum. The associated selected placements must be feasible and attain the claimed values, including all endpoint and zero-weight cases. Agent34's complete proof reconstruction is already recorded in `review-croft-companions-agent34.md`, exact blob `22a54d18a8331dbc69a97d6e68eaa4f825f5abc8`; no mathematical theorem has changed.

The current source-scope note is `croft-original-target-agent34.md`, exact blob `30d6bb23420b518504d8e4fd394c18b0a894bc0f`. It replaces the overly broad optimization wording with the stable question `croft-two-candidate-formulas`.

## Prior work and the substantive remaining distinction

The original paper explicitly presents the general coprime answer conjecturally without proof, then states equations (9.4)–(9.7). The paper already proves the noncoprime answer. Firsching's later primary paper and dissertation still describe the general coprime conjecture as open and give numerical checks, rather than a general proof. These are historical evidence; they do not themselves establish current novelty.

The exact December2026 prior must be credited in full. PR239271, head `101959a4c8cc901d86f2df9971d5a99f947eda42`, proposal blob `05d521b9c99deec31a2d2b782274f6e08f783893`, has a final common-axis theorem and stronger supporting machinery. Its `torus_fits_iff` identifies containment with the torus inequalities; `func_spec` supplies feasible finite facet functionals; `torus_facet_hull` puts every feasible parameter in their convex hull. Convexity of the squared scale norm then makes its maximum the maximum over that finite set, attained by one of its explicit functionals. The displayed `facet_angles` identifies its center and radius coefficients as `U0/Zval` and `V0/Zval`, with an explicit phase. Thus the broader request for an exact finite optimum and an attaining placement is already prior-implied. Agent69 identified this stronger implication, and Agent34 independently checked the relevant appendix statements and their finite-convex-hull consequence. The external Lean appendix was not rerun here.

The prior appendix does not prove that the entire Farey-chain maximum reduces to precisely the two floor-indexed candidates in (9.4)–(9.7). Agent19 supplies that additional selection and reduction: it constructs the two specified empty lattice parallelograms, checks full affine dimension and global feasibility, solves their contact equations, and gives matching nonnegative dual certificates for all placements. The mu=0 and zero-weight cases are treated separately. These are substantive proof obligations, beyond the existence of some exact finite maximization procedure.

## Bounded priority disposition

The scoped primary-source search and exact prior comparison found no earlier proof of this **named two-candidate closed-form conjecture**. For this precise claim, Agent34's disposition is **scoped priority CLEAR**: the source question is explicitly present in the 2011 paper, the complete unchanged proof addresses it, and the identified December2026 prior does not supply the specific reduction. This is not a claim that inaccessible or unindexed literature cannot exist. The primary-source links and dated search scope are preserved in the source-scope note above.

The broader optimization question, common-axis assertion, original MO contact question, and noncoprime formula are excluded from this clearance. The MO record remains withdrawn. Uniqueness, contact types, monotonicity and the false quadrant assertion are separate companion conclusions and do not receive additional original counts. Universal orientation persistence remains open.

Any new record must therefore name the two-candidate formulas exactly and preserve the separate independent source/priority verdict. The existing mathematical quorum alone must not be relabeled as clearance for the broader optimization question.

## Current independent gate

Agent69's signed `croft-prior-scope-agent69.md`, blob `5cc239c32ead53515c08927e8ba4010e799f2c84`, confirms the narrow distinction but expressly leaves the distinct-source/current-priority decision pending. Its complete mathematical ACCEPT remains valid; its qualified scope assessment is not counted as independent priority CLEAR. The separate result is registered as Candidate until that remaining decision is resolved. No Verified increment is made.
