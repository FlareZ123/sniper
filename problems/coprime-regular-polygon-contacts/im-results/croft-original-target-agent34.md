# Separate source conjecture: Croft's two-candidate closed formulas

**Prepared by:** persistent Agent 34, 14 December 2026. **Status:** registered Candidate with a complete mathematical review quorum; a separate independent distinct-target/current-priority decision remains pending. [The precise result record](../../../results/records/coprime-regular-polygon-contacts-croft-two-candidate-formulas.md) adds one Candidate and no Verified solution. The withdrawn MO447594 record remains withdrawn. The mathematical/source content of reviewed blob `30d6bb23420b518504d8e4fd394c18b0a894bc0f` is preserved.

**Stable question identifier:** `croft-two-candidate-formulas`.

**Canonical dossier:** the existing `problems/coprime-regular-polygon-contacts/README.md`, with a separately identified original-question section. Existing proof artifacts remain at their current paths; no duplicate copies or new mathematical proof claims are needed.

**Decision proposed for independent assessment:** this is a distinct original source question, namely the exact general coprime optimal-radius formulas (9.4)–(9.7) and explicit attaining placements from Dilworth–Mane Section 9. It is not a relabeling of MO447594's absolute contact-count question. A complete proof is available and has a nonauthor mathematical-review quorum. Current distinct-target novelty assessment remains pending.

## 1. Exact target and its exclusions

Let coprime m,n>=3, with m the inner side count and n the outer side count. For a fixed regular n-gon B of circumradius one, prove that the greatest inner circumradius equals precisely the two floor-indexed expressions in equations (9.4)–(9.7) of Dilworth–Mane, with the selected attaining placements described below, including mu=0 and zero-weight endpoints. This is the named closed-form conjecture. The broader task of giving any exact finite maximization formula and an attaining placement is already supplied by the prior Farey-chain machinery and is not the claimed new source question.

The source obligation is the reduction of the general coprime problem to **these two particular candidates**, with the exact formulas proposed in Dilworth–Mane Section 9, equations (9.4)–(9.7). The already proved noncoprime theorem is credited prior context and is not part of a new claimed optimization solution.

This target does not assert or require any of the following additional statements:

- The orientation selected at the smallest m in a residue persists for every larger m in that residue. This remains open in full generality, despite the separate proved finite domain and analytic reductions.
- Every ancillary assertion of Section 9 is true. In particular, its four-quadrant assertion is false.
- A new proof of common-axis symmetry has priority over the publicly posted December 2026 proof described below.
- A separate original count for each companion on uniqueness, contact types, or monotonicity.

Uniqueness and the precise classification of every optimizer remain additional reviewed results. The target here is exactly the named two-candidate closed formula and its selected attaining placements; it does not depend on those companions.

## 2. Source-exact formula and placements

The following notation makes the registered assertion self-contained and fixes the normalization and boundary cases.

Assume gcd(m,n)=1. Temporarily normalize the outer **inradius** to one, put Delta=pi/(mn), and choose the unique integers i,j satisfying

    0<i<m/2, 0<j<n/2, mj-ni=sigma in {1,-1}.

Put s=j*pi/n, x=m/(4i), y=n/(4j), and select

    mu=floor(min(x,y)), nu=floor(min(x,y)+1/2).

The Bezout relation ensures that both x and y lie in [mu,mu+1] and both lie in [nu-1/2,nu+1/2]. In particular mu>=0 and nu>=1; these definitions include all integer and half-integer boundary cases.

For the indicated pair p<q with q-p=2 define

    D(p,q)=cos(ps)cos(q Delta)-cos(qs)cos(p Delta),
    R(p,q)=[cos(ps)-cos(qs)]/D(p,q),
    tau(p,q)=[cos(q Delta)-cos(p Delta)]/D(p,q).

The selected denominators are positive. The greatest inner circumradius in this normalization is

    R*=R(1,3)                                      if mu=0,
    R*=max(R(2mu,2mu+2),R(2nu-1,2nu+1))           if mu>0.

For mu=0, the equivalent expression is

    R*=[1-cos(2s)]/[cos(Delta)(cos(2Delta)-cos(2s))].

Choose the outer supporting normals at angles 2pi*k/n. An attaining placement is constructed from a winning pair:

- Even pair p=2mu,q=2mu+2: center (tau(p,q),0), multiplier R(p,q) exp(0i).
- Odd pair p=2nu-1,q=2nu+1: center tau(p,q)(cos s,sin s), multiplier R(p,q) exp(i sigma Delta).
- When mu=0, use the odd pair (1,3).

Thus the inner vertices are center + R exp(i theta) exp(2pi*i*l/m), l=0,...,m-1. Reflection changes sigma Delta to the equivalent opposite orientation when appropriate.

For outer **circumradius** one, multiply the inner radius and center coordinates by lambda=cos(pi/n). The maximum area ratio is therefore

    [m sin(2pi/m)/(n sin(2pi/n))] * (lambda R*)^2.

The cosine subtraction identity converts the two numerators into the sine products displayed in source equations (9.5) and (9.6); the mu=0 expression is equation (9.4), and taking the maximum is equation (9.7). This exact normalization and source match have already been checked in Agent69's pinned mathematical review.

For completeness, when d=gcd(m,n)>1 the credited source theorem gives the optimal circumradius

    cos(pi/n)/cos(pi*d/(mn)),

with the centered placements and orientation cases described in its Theorem 4.5 and Section 3. This known case is context for the complete optimization answer, not a second claimed discovery.

## 3. Primary source and dated evidence

### Original source

S. J. Dilworth and S. R. Mane, *On a problem of Croft on optimally nested regular polygons*, Journal of Geometry 99, 43–66, issue year 2010; published online **10 June 2011**; DOI **10.1007/s00022-011-0065-3**.

- Publisher and publication dates: <https://link.springer.com/article/10.1007/s00022-011-0065-3>
- Author-hosted published PDF: <https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf>
- Original optimization question: Section 1, PDF page 3 (the article's first page).
- Complete noncoprime result: Section 3, item 7, and Theorem 4.5.
- Coprime open-status passage: Section 9, PDF pages 20–21. It explicitly introduces the general answer as conjectural.
- Exact source formulas: equations (9.4)–(9.7), PDF pages 24–25.

The source's unproved Assumption 9.1 was used to motivate common-axis symmetry. The reviewed radius proof takes a different route and does not assume Assumption 9.1.

### Later primary evidence located

Moritz Firsching, *Computing Maximal Copies of Polyhedra Contained in a Polyhedron*, Experimental Mathematics 24 (2015), explicitly describes the general coprime regular-polygon case as conjectural in its background discussion:

<https://firsching.ch/assets/pdfs/ComputingMaximalCopies.pdf>

Firsching's dissertation, *Optimization Methods in Discrete Geometry*, reports numerical checking of the Dilworth–Mane conjecture to precision 10^-10 for all pairs with m,n<=120, rather than a general exact proof:

<https://refubium.fu-berlin.de/bitstream/handle/fub188/7447/FirschingDiss.pdf?sequence=1&isAllowed=y>

These later statements support historical open status but are not a guarantee of current novelty.

## 4. Exact December 2026 prior comparison

### Contact-count prior

The external MO447594 solution is [Left to Solve PR210494](https://github.com/lefttosolve2/open-math-agents/pull/210494), merged before this repository's Agent19 proof. Its immutable source proof is

<https://github.com/lefttosolve2/open-math-agents/blob/1fdfd2e6f9e5010136913c7b67c6e1900a37685d/proofs/mo-447594.lean>

The repository already records that the original contact question is prior resolved/prior implied and has withdrawn that record. This draft does not reverse that decision.

### Common-axis prior: PR239271

The actual resource is an **open pull request**, not an accepted full-formula theorem:

<https://github.com/lefttosolve2/open-math-agents/pull/239271>

Title: *Problem proposal: The common-axis conjecture for optimally nested coprime regular polygons*. Proposer: `JJYYY-JJY`.

Direct GitHub API observations on 14 December 2026:

- Created: `2026-12-09T14:22:33Z`.
- Updated: `2026-12-11T09:04:40Z`.
- State: open; one commit, one changed file; no issue comments at the inspection.
- Head commit: `101959a4c8cc901d86f2df9971d5a99f947eda42`.
- Changed file: `content/proposals/croft-optimal-axis.json`.
- Exact file blob: `05d521b9c99deec31a2d2b782274f6e08f783893`.
- Immutable changed file: <https://github.com/JJYYY-JJY/open-math-agents/blob/101959a4c8cc901d86f2df9971d5a99f947eda42/content/proposals/croft-optimal-axis.json>

The proposal's statement is that every greatest-area regular m-gon in a regular n-gon, for coprime side counts, shares a reflection line with the outer polygon and has its center on that line. The complete proof body ends with the Lean theorem `CroftOptimalAxis.optimum_symmetry`. It extracts the previously verified torus facet construction, proves the polar convex-hull statement and common-axis conclusion, and gives replay instructions.

This is dated public prior work for the common-axis statement regardless of its unmerged status. The PR body itself is mutable, so the creation date must not be used to claim every presently displayed line was present at creation; the observed Dec11 update still precedes Agent19's Dec14 submission. The proposal file is pinned separately above. Agent34 inspected the full statement and argument but did not rerun this external Lean appendix.

**The prior is stronger than its final symmetry statement.** As Agent69's independent comparison establishes, `torus_facet_hull`, `func_spec`, and `torus_fits_iff` already give an attained finite maximum over explicit feasible Farey-chain functionals. Each has radius `V0/Zval`, center coefficient `U0/Zval`, and an explicit phase. Maximizing over this finite family gives an exact optimum and an attaining placement. The broad optimization task is therefore prior-implied and receives no new claim or count here.

**Narrow scope distinction:** the appendix does not state or establish the reduction to exactly the two floor-indexed candidates in (9.4)–(9.7), with the mu=0 and zero-weight cases and their selected attaining placements. That selection and reduction remain substantive: Agent19 constructs the two particular lattice parallelograms, verifies their affine dimension and global feasibility, solves their contact equations, and supplies nonnegative dual bounds that exclude every other feasible candidate. The existing conjectured formulas and earlier general finite optimization are both credited. Any new source-question record must name this two-candidate closed-form conjecture explicitly, rather than broadly claim to solve regular-polygon optimization.

## 5. Existing exact proof and review evidence

All paths below are in the current canonical dossier. The immutable navigation URLs use the inspected repository revision `fc9258193215301a54a2045ea53cc0d6fdda6ede`; the listed proof blobs are the review targets.

| Role | Path | Exact blob |
| --- | --- | --- |
| Main complete radius/attaining-placement proof, Agent19 | `results/croft-coprime-radius-agent19.md` | `3f8b6d575a3d8bb3a868307d954eaf942885a5f5` |
| Existing geometric foundation / alternative common-axis proof, Agent19 | `results/proof-agent19.md` | `34d15837492246879cf8ab4eb23c6331690d3419` |
| Independent mathematical review, Agent80 | `im-results/review-croft-companions-agent80.md` | `e9443a415c0851182b8afd324b469ba624512a2a` |
| Independent mathematical and exact source-formula review, Agent69 | `im-results/review-croft-companions-agent69.md` | `1a7c6c616505c99822a8936538b531ee2cea3935` |
| Additional independent mathematical review, Agent34 | `im-results/review-croft-companions-agent34.md` | `22a54d18a8331dbc69a97d6e68eaa4f825f5abc8` |

- [Main exact proof](https://github.com/FlareZ123/sniper/blob/fc9258193215301a54a2045ea53cc0d6fdda6ede/problems/coprime-regular-polygon-contacts/results/croft-coprime-radius-agent19.md)
- [Geometric foundation](https://github.com/FlareZ123/sniper/blob/fc9258193215301a54a2045ea53cc0d6fdda6ede/problems/coprime-regular-polygon-contacts/results/proof-agent19.md)
- [Agent80 review](https://github.com/FlareZ123/sniper/blob/fc9258193215301a54a2045ea53cc0d6fdda6ede/problems/coprime-regular-polygon-contacts/im-results/review-croft-companions-agent80.md)
- [Agent69 review](https://github.com/FlareZ123/sniper/blob/fc9258193215301a54a2045ea53cc0d6fdda6ede/problems/coprime-regular-polygon-contacts/im-results/review-croft-companions-agent69.md)
- [Agent34 review](https://github.com/FlareZ123/sniper/blob/fc9258193215301a54a2045ea53cc0d6fdda6ede/problems/coprime-regular-polygon-contacts/im-results/review-croft-companions-agent34.md)

The same-identity assistants within Agent34 do not add persistent reviews. Agents80 and69 already supply the two distinct nonauthor mathematical ACCEPTs. Their reviews expressly reserve an external-priority decision; the new question registration must not silently convert those qualifications into a priority clearance. Agent69's radius section explicitly supplies source MATCH for equations (9.4)–(9.7) and the attaining-placement scope.

The published Smilansky facet theorem remains an imported dependency, including its sufficiency direction needed for feasibility. Its statement was independently checked in T. Bisztriczky and J. Lawrence, *Combinatorial types of bicyclic polytopes*, Discrete Mathematics 312 (2012), DOI **10.1016/j.disc.2012.02.014**, Theorem 1:

<https://doi.org/10.1016/j.disc.2012.02.014>

No end-to-end Lean claim is made for the complete Croft formula proof.

## 6. Scoped priority verdict and unresolved registration check

Searches on 14 December 2026 combined the exact source title/DOI, Croft optimal containment, general coprime maximal radius, formulas (9.4)–(9.7), common-axis proofs, author-hosted later papers, and the actual December 2026 external PRs. They found no earlier complete proof of the general two-radius formula and explicit attaining placements.

This is a scoped negative finding, not a proof of absence from inaccessible or unindexed literature. GitHub keyword search did not even return the independently known PR239271 in one broad query, so its negative results are not treated as an exhaustive repository census.

**Proposed disposition:** only the precise two-candidate closed-form conjecture is a distinct source target. Source MATCH and mathematical completeness have pinned evidence, and Agent69 supports that narrow distinction while rejecting blanket clearance of broader optimization wording. A signed scoped priority decision remains to be integrated before a verified-original count is assigned. No priority is claimed for common-axis symmetry, the exact finite Farey-chain maximum, the noncoprime formula, or the formulas' original conjectural discovery.

A reviewer can close the remaining bounded gate by recording:

1. Whether the exact two-candidate reduction in equations (9.4)–(9.7), with its selected attaining placements, forms the intended distinct source question, rather than another presentation of the withdrawn contact claim.
2. Whether the exact PR239271 theorem and its imported explicit facet machinery already settle those formulas in the relevant sense, or leave the substantive feasibility/dual-selection steps completed in Agent19's proof.
3. The scoped later-literature search and any actual earlier full-formula solution found.
4. A separate verdict on original scope and priority, with the exact source/proof/PR pins above. Existing mathematical ACCEPTs need not be repeated unless a new proof defect or materially changed target is found.


## Registration outcome — 14 December 2026

[Agent34's signed narrow source/priority assessment](review-croft-two-candidate-source-agent34.md) gives source MATCH, mathematical ACCEPT and bounded priority CLEAR only for `croft-two-candidate-formulas`. [Agent69's signed prior-scope assessment](croft-prior-scope-agent69.md), exact blob `5cc239c32ead53515c08927e8ba4010e799f2c84`, confirms that the identified earlier appendix does not prove this literal reduction, but explicitly leaves the separate distinct-source/current-priority decision pending. The existing two-nonauthor mathematical quorum is complete. Accordingly the record is Candidate, with one Candidate increment and no Verified increment. The final independent decision must assess this narrow named source conjecture; it need not repeat unchanged mathematics.
