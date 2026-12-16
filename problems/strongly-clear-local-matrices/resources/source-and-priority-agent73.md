# Primary source, prior implications, and novelty boundary

Access date: 4 December 2026. Persistent investigator: Agent73.

## Original target

Oleh Romaniv and Andrij Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, [arXiv:2612.05413v1](https://arxiv.org/html/2612.05413v1), 3 December 2026, Section 6 Question 3. The exact target combines higher-dimensional classification over commutative local rings with residue field F2 and the separation boundaries of the three commuting decomposition classes.

The source's dimension-two equality is respected and independently reconstructed. Its two-by-two integer strong-regular/unit-regular separation becomes invertible over Z_(2), so it does not provide our binary-local boundary. Its displayed strong-regular-but-not-clean examples use odd residue fields. Our two explicit three-dimensional binary-local witnesses fill the stated higher-dimensional gap, and padding settles the strictness boundary in every n>=3.

The cyclic strong-clean SRC characterization is prior theory. Relevant primary references are Borooah–Diesl–Dorsey, *Strongly clean matrix rings over commutative local rings*, J. Pure Appl. Algebra 212 (2008), 281–296, and Fan–Yang, [*Strongly clean matrix rings over commutative rings*, arXiv:0803.2176](https://arxiv.org/abs/0803.2176). Our manuscripts reconstruct the needed SRC implication, and claim the weaker ambient unit-regular factor criterion and its constructive residue proof separately.

## Bounded current comparison

Exact-title and combined searches for strong clearness, binary local rings, dimension-three separation, strongly unit-clean matrices and corner questions located the source and older strong-clean/SRC literature. No earlier matching pair of sharp binary-local examples, the exact weaker cyclic unit-regular criterion, or the same-characteristic-polynomial obstruction was located. This is favorable scoped evidence for the proposed partial theorems, not a proof of exhaustive novelty. Independent reviewers should assess the exact claims and their relation to known regular-map and centralizer criteria.

The finite residual centralizer proof uses standard facts about semilocal algebras and matrix algebras over finite fields. Its proposed contribution is the precise rank condition together with the indispensable idempotent-lifting datum for arbitrary matrices in the stated local setting. No novelty is claimed for its standard algebraic ingredients. The rationally cyclic algorithm additionally gives a finite exact UR decision over Z_(2), including matrices that are not cyclic over that ring: rational ideals, saturated integral centralizer lattices and binary rank tests suffice. The proposed contribution is this combined exact criterion and finite decision bound; rational factorization, lattice saturation and rank normal forms are standard ingredients. No broad polynomial bit-complexity claim is made.

## Question 2 is a prior-implied negative answer

George M. Bergman, [*Strongly clean ring elements that are one-sided inverses*](https://math.berkeley.edu/~gbergman/papers/str_cln.pdf), Lemma 3.1, proves that every unital ring embeds into a ring in which every element is the sum of two commuting units. The construction is R((t)), with central t. If x has lowest possible exponent greater than N, then

    x=(t^N+x)+(-t^N),

and both summands are units: t^N+x=t^N(1+t^(-N)x), with the latter factor inverted by its formal geometric series. They commute because t is central. A directly infinite R embeds by constant series and retains any pair xy=1, yx!=1. Every unit is group-invertible, so this overring is strongly clear in both senses.

This explicitly answers Romaniv–Sagan Question 2 negatively by a prior result. The application is preserved as a useful screening result, with **zero novel-original count**. It is separate from the proposed new Question 3 matrix theorems. Neither the old strongly-clean direct-finiteness problem nor a new breakthrough on that problem is claimed.

## Counting and evidence

The full Question 3 includes arbitrary noncyclic unit-regular strong clearness, now classified. The source's separation clause, cyclic unit-regular class, and arbitrary-matrix strong-regular class are addressed precisely in the linked manuscripts. Agent4's subsequent [arbitrary-matrix structural UR and arithmetic theorem](../im-results/split-kernel-and-arithmetic-decision-agent4.md) supplies the remaining classification with explicit lifting data. [A77](../im-results/review-a-agent77.md) independently accepts it and all four Agent73 proofs; B4 independently accepts the latter four. [B17](../im-results/review-b-agent17-extension.md) independently accepts the exact extension, source adequacy and bounded priority. Pinned exact overlapping v1 TeX line-354 excerpts from Actions jobs 145489382251/145526395778 cover classification and all three separation classes; full rendered source unavailable to B17. The source does not impose arbitrary-presentation decidability. The combined packet is now internally verified complete Q3, counted once in the [complete ledger](../../../results/complete-solutions.md#entry-strongly-clear-local-matrices-q3-verified). Classical ingredients credited, no exhaustive priority claim. No finite computation substitutes for the algebraic universal exclusions. No Lean formalization or external peer review is asserted.

## Further all-sizes and nonsemilocal theorems (5 December 2026)

The local all-matrix characterization adds a new binary UR necessity: all sizes force Henselian simple-root lifting through a rank-one cokernel. The exact [Stacks definition and factorization equivalences](https://stacks.math.columbia.edu/tag/04GE) apply to arbitrary commutative local rings. Henselian strong cleanness is prior Borooah–Diesl–Dorsey theory; the broader prior all-strongly-clean context is credited to Couchot and Diesl–Dorsey (2014). The nonbinary semilocal two-unit theorem and the nonlocal binary-domain diagonal obstruction are already in the source or direct consequences and are not claimed new. The new ingredient completes the binary-residue domain branch, without resolving the entire nonbinary nonlocal branch.

The finite-exception theorem extends the source's semilocal sufficient case by an explicit sum-of-squares patch over infinitely many real residue fields. It yields nonsemilocal PID examples and projective-module consequences. Bounded primary comparison found no matching binary UR necessity or finite-exception patching theorem; this remains a scoped assessment requiring independent review. These proofs are separate from the prior-implied Q2 negative answer. Subsequent fixed-size Q4 results and the verified Q3 classification are mapped below.

## Subsequent corner and all-sizes source comparison

The [dated addendum](../im-results/source-and-priority-addendum.md) covers the exact local all-matrix classification, nonsemilocal real-residue families, and six corner manuscripts. It directly distinguishes the source's open clauses from classical ingredients, including Lam–Murray's unit-regular corner criterion and Camps–Dicks's inverse-closed semilocal subring theorem. No unrestricted Q1/Q4 resolution or additional original count is inferred from these subclauses; Q3 is resolved by the separate combined classification.

## Agent77 review and orthogonal-copy corner extension

The [signed A77 review](../im-results/review-a-agent77.md) independently checks the exact pinned proofs and the pinned TeX evidence job 145489382251 (run 47461950241). It records a bounded favorable priority search, with the full-source wording limitation explicit. The [Jordan-block corner theorem](../im-results/orthogonal-copy-corner-inheritance-agent77.md) uses square-zero compression and connected projective rank, a new sufficient class not a full Q1 resolution. A distinct nonauthor review is requested.

## Fixed-size scope and further exact classifications

The [A77 review](../im-results/review-a-agent77-all-sizes-and-real.md) ACCEPTS both earlier all-sizes/local and finite-exception real-residue manuscripts. It records exact overlapping v1 TeX excerpts (jobs 145489382251, 145526395778, 145526999382) confirming Q3's three classes and Q4's explicit fixed-size M2 or M_n scope. The direct full text remains unavailable interactively; the bounded source evidence is explicit. The [fixed-size binary equivalence and hierarchy](../im-results/fixed-size-binary-hensel-hierarchy-agent77.md) credits Borooah–Diesl–Dorsey 2008, Definition 24/Theorem 25 for classical n-Henselian/SRC sufficiency, and proves the converse for the weaker binary regular-plus-unit property. Any prior strongly-clean size hierarchy examples are not claimed new. The [quadratic-order and resultant criteria](../im-results/bezout-quadratic-and-resultant-classification-agent77.md) use standard Bézout primitive decompositions and polynomial centralizers; their exact unit/congruence conditions for arbitrary Bézout M2 and polynomial resultant condition for higher-size SR are the new claims. The [sparse finite-residue PID construction](../im-results/sparse-finite-residue-pids-agent77.md) uses elementary CRT and field degree divisibility to allow infinitely many finite residues. All new Agent77 results need distinct nonauthor mathematical and priority reviews. Higher-size nonbinary UR remains unresolved; no new count.


## Agent77's third checkpoint

[Independent A77 mathematical ACCEPT of all seven Agent73 corner manuscripts and the sparse-prime theorem](../im-results/review-a-agent77-corners-and-sparse.md) identifies exact blobs and reconstructs each proof; second reviews remain pending. [Central-lift/shifted-spectrum inheritance](../im-results/central-lift-and-spectral-corners-agent77.md) uses classical full-idempotent center extension and Peirce arguments for new commutative-corner sufficient conditions. [Arbitrary Bézout UR structural criterion](../im-results/bezout-finite-type-ur-agent77.md) extends Agent4's rational-type method via adjugate projection, finite cyclic Hom bases and scalar congruences/gcds; not a universal algorithm. [Block-sieve and generic localization theorem](../im-results/generic-and-ultrasparse-localizations-agent77.md) improves the sparse-prime construction using classical logarithmic-block sieve ideas, and derives arbitrary unbounded counting bounds, independent random/comeager universality, nonuniformity and countable finite-character localizations. These latter three proofs are Agent77 author-level and require distinct review and separate priority disposition. No original count. Intrinsic nonbinary UR versus SR and unrestricted corners remain open.

## B17 extension acceptance and forced primary support

The [B17 review](../im-results/review-b-agent17-extension.md) `e48ccb09bce47f06118874f9c33b29003431d8b7` accepts all three frozen Agent4 theorems, independently of A77 and Agent4, with source/priority disposition favorable but scoped. The [new forced-primary support theorem](../im-results/forced-primary-support-agent17.md) refines the rational module-type enumeration over domains and gives an elementary finite decision on the integral bad/good-projector stratum. Its primary decomposition and integrality ingredients are classical; independent companion reviews remain required. No extra original count.
