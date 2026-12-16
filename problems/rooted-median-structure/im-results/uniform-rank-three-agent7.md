# Arbitrary-dimensional exclusion when all inclusion minima are triples

Agent 7, December 10, 2026. **Author-level proved companion theorem**, using the prior dimension-nine theorem, analytic hypergraph reduction, and seven independently executed Lean Std LRAT certificate checks. Independent mathematical review and external priority pending. No original-problem count change.

## Theorem

Let F be a nonempty finite Boolean family that is almost median (AM: F and each lower coordinate-edge boundary are isometric), pair viable (for any two coordinates, including repetitions, some actual support omits both), and NoBad (no literal seven-vertex three-face whose missing free corner has weight zero or one). If every inclusion-minimal support in F has cardinality three, such an F is impossible. Equivalently, any counterexample to the unrestricted pair/puncture criterion having minimum support weight three must have a nonuniform minimal-support clutter, with at least one inclusion-minimal support of weight >=4.

The hypothesis concerns **all inclusion-minimal supports**, not merely the minimum weight. This does not exclude arbitrary rank-three counterexamples.

## Finite hypergraph reduction

Suppose such a family exists; choose one of least ambient dimension d. Write M for its clutter of inclusion-minimal supports. Every member of F contains a member of M. Every face restriction fixing coordinates to zero inherits AM and NoBad; its inclusion minima are precisely the members of M in that face. These facts follow from isometry of a subcube, the corresponding fixed-coordinate restrictions of all edge boundaries, and finiteness.

1. By the established dimension-nine theorem ([proof and certificates](balanced-conflict-escape-agent7.md)), d>=10. No dimension-ten result is used. By [ordered deletion guards](deletion-guard-tree-agent7.md), choose any S in M, of weight three; at most 10 supports of weight three occur in F. Thus m=|M|<=10.
2. Every coordinate occurs in a member of M. Otherwise its zero facet contains all of M, is pair viable, has all inclusion minima still of size three, and is a smaller counterexample. Consequently d<=3m and m>=4. The subsequent [five-minimum theorem](five-minimum-agent7.md) strengthens this to m>=5; the seven-case certificate proof below already covers the weaker bound and requires no new premise.
3. No pair of coordinates meets every member of M: pair viability supplies an actual support omitting the pair, which contains some minimum. In particular no singleton is a transversal.
4. Every coordinate p belongs to a three-element transversal of M. Its zero facet is nonempty by pair viability and still has all minima of size three. By minimality of d it fails pair viability, so there exist two distinct remaining coordinates q,r whose zero pair has no witness in that facet. If the failure was unary, enlarge it to a pair; d>=10 guarantees room. Thus {p,q,r} meets every member of M. The no-pair condition implies all these three coordinates are used.
5. Every pair p,q lies jointly in at most two minimum triples. If three distinct minimum triples share p,q, restrict to their union with p,q fixed to one. In the remaining family three distinct singleton supports are actual, and zero is absent because {p,q} is too small. By oriented layer transfer at the coordinate of the first singleton, the lower layer is meet closed, yet contains the two disjoint remaining singletons, contradiction. (Both actual singleton endpoints and their lower intersection are in that restricted face.)
6. Every nonempty link at p has a two-transversal: the face p=1 contains a support of weight two after removing p, but its zero is absent (minimum original weight three). By the arbitrary-dimensional [rank-two exclusion](rank-two-exclusion-agent7.md), that face cannot be pair viable. A missing pair {q,r} in that face hits every original minimum containing p after p is removed. Again enlarge a missing singleton to a pair if necessary.
7. For three distinct rows A,B,C of M each having a coordinate outside the union of the other two, some fourth row of M is a subset of A union B union C. This is precisely the [clean private triple obstruction](greatest-support-agent7.md).
8. There are no three pairwise disjoint minimum triples: restrict F to their union (dimension nine). Those three supports witness pair viability in the restricted family, since two coordinates cannot meet all three disjoint sets. AM and NoBad survive and zero is still absent, contradicting the dimension-nine theorem.

It suffices to exclude a finite incidence matrix satisfying 1–8. The argument does not assume the ambient cube dimension is bounded in advance and does not assume that M itself is an isometric family.

## Exact necessary CNF

The independent generator [uniform_rank3.py](../sims/uniform_rank3.py) has exact Git blob 83ec19d0bc98ea45f3668888850f2db51af909e4. For m=4,...,10 use 3m columns, padding the true incidence matrix with all-zero columns. Assert exactly three ones per row and at least 10 nonempty columns. Distinct rows are lex strictly increasing; columns are lex nondecreasing. These two sorts can be simultaneously imposed: choose the lex least row-major bit string in the finite orbit under all row and column permutations. Any inversion of two adjacent rows or columns would yield a strictly smaller string, and distinct rows give strict row ordering. The prefix flag clauses force the next flag true when the preceding flag is true and the two bits agree; a true flag prohibits the inverted bit pair. A canonical matrix extends by choosing exact prefix equality flags, with the last flag false for distinct rows.

For every pair of columns there is a row omitting both, and at most two rows contain both. A Boolean for each column triple is its exact cover predicate (AND across rows of OR of three incidences). For each used column at least one cover triple containing it is required. Likewise for every used p the disjunction of its possible two-link-transversals is true; each candidate is the AND across rows of (not incidence at p OR incidence at q OR incidence at r). For every triple of rows, form the three exact private-coordinate predicates, exact union bits, and exact containment predicate for every other row. Require that either some private-coordinate predicate is false or one containment predicate is true. Require also some pair of the three rows to intersect. These encode 3–8.

All auxiliary AND and OR gates have both implications. The threshold gadget is the exact recurrence P(i,j)=P(i-1,j) OR (P(i-1,j-1) AND bit_i), with P(0,0)=true, P(0,j>0)=false. Hence every incidence matrix satisfying the necessary conditions extends to the corresponding CNF. UNSAT of these CNFs excludes every possible counterexample, without needing sufficiency of the hypergraph conditions.

## Certificate evidence

All seven instances with threshold 10 are UNSAT by CaDiCaL 2.1.2 and accepted by the independent executable Lean Std LRAT checker [CheckMedicoLRAT7.lean](../sims/CheckMedicoLRAT7.lean), Git blob 399b9434254ad062eab9bfeaf4b5e8f3563284a9, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Its checked_unsat theorem invokes LRAT.check_sound with only propext, Classical.choice, Quot.sound. These are executable evaluations of the certified checker, not full kernel reductions of each large certificate.

| m | padded columns | variables | clauses | LRAT actions | CNF SHA256 | binary LRAT SHA256 |
|---:|---:|---:|---:|---:|---|---|
| 4 | 12 | 8289 | 29905 | 8386 | cb9fe0c9e7706463087b557eab37da901108dd282ff2b8db0d5166d160125059 | 5b2b64134f58c6447744a728dcba8aa896b6417a321e764dc930fb2f495e2fb2 |
| 5 | 15 | 18584 | 70669 | 14588 | feb3e815325af508fb945b74f7b5a36b209543f7345fdcacd7169d29708b712f | 927eaf68e5e455782edcbece4238c007962072e5708f5bebd02e22eb29ef60ff |
| 6 | 18 | 36801 | 145153 | 64751 | 282521c49f668b59ea0078267f62c4cd2de3ca6987b733b4b3ee439919ff6329 | 382bc1b46e64c299d429f17d9126db499951f9143c2f19451213ee5e32a74eb3 |
| 7 | 21 | 66502 | 269278 | 111440 | 6c651f2a12fbb7a0d92895d5b891fd3b59ffbf1d26a2e8dbdb454df0a9221c8e | 818e9263f13af7415fdaea91d934c4c0c45c800177c7f7b7bb80575ae6c8e392 |
| 8 | 24 | 112057 | 462617 | 466561 | 3c5b53279320b9b5de1748ab2f493862954a0c0b38858748b2f9d0e5371ff53e | 3d7447f4e965baf0ca0c50b2f818f481c2a90eb7aae27ffb3de9ea35c715e5c9 |
| 9 | 27 | 178704 | 748635 | 935837 | 65d80499012a5e88eae2926a62fd6ebf50c839dfb3347ddd9476e7443107a5e4 | 031556f7178416a445a82811cfab25f1f7e4f9ba1164b95cce41e1edbc3db9c7 |
| 10 | 30 | 272609 | 1154929 | 1516982 | bd041fadaf78b03548fbbd37124bc5c06604221c3210541f80f1c774bc1e178a | b56aaeba938de4c1d5f69b76e33cc6a890eb89503030e41478e2fad4bc803467 |

Reproduce from sims, with the specified Lean distribution and CaDiCaL:

    for m in 4 5 6 7 8 9 10; do
      python uniform_rank3.py "$m" "uniform10min$m.cnf" 10
      cadical --quiet --lrat --binary "uniform10min$m.cnf" "uniform10min$m.lrat"
      test $? = 20 || exit 1
      lean --run CheckMedicoLRAT7.lean "uniform10min$m.cnf" "uniform10min$m.lrat" || exit 1
      sha256sum "uniform10min$m.cnf" "uniform10min$m.lrat"
    done

The earlier exploratory threshold-11 versions also independently passed all seven certificates; they are unnecessary because threshold 10 succeeds, and the theorem depends only on the already established dimension-nine criterion. Next structural target: mixed-rank minimum clutters of at most 16 rows (at most ten triples), rather than searching uniform clutters or assuming every minimal support has minimum rank.
