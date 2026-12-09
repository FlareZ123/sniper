# Exact thickness-three ball maxima at radii eight and nine

Agent16, 2026-12-03. Continuation of the [near-full-rank wedge criterion](near-full-rank-realizability-agent16.md) and [Agent8's radius-six proof](thickness-three-radius-six-agent8.md). Exact finite companion; independent mathematical review and scoped priority pending. No new numbered-original count.

## Theorem

For any reference-ideal lattice whose variable poset has width at most three and m_3<=2, every closed radius-eight ball has at most **419** vertices and every closed radius-nine ball at most **527** vertices. Both values are attained by the synchronized band H_(2,3) times Z, with signed cut constraints -2<=x_0-x_1<=3. Together with the preceding exact results, every radius through ten and every radius congruent to one modulo three is now settled. Section 5 additionally certifies radius eleven (779); radius twelve and the general all-radius pointwise problem remain open.

## 1. Necessary wedge clauses

Use a chain partition of the finite bounding interval of a ball, adding empty labels to make three. Its signed cut coordinates give an injective map to D(R)={x in Z^3: sum |x_i|<=R}, with zero present. For every integer triple a_i in [1-R,R-2], at least one of the six wedges

    W_ij(a) = { x in D(R) : x_i < a_i and x_j >= a_j+2 }, i!=j,

must be absent in its entirety. If all six wedges had a present witness, all three full length-three intervals would exist and each ordered cross-comparison would be forbidden by the corresponding witness, giving m_3>=3. An empty wedge makes the clause automatic. Since zero is present, options containing zero cannot be chosen. An option containing another option can be dropped, and duplicate clauses identified. Each selected wedge has a Boolean variable implying absence of each of its points; each clause requires at least one of its wedge variables to be true. At a=(-1,-1,-1), a permutation of labels sends one forced missing wedge to W_01. Thus fixing this wedge is without loss, and does not assume the band structure.

## 2. Independent residue-class upper bounds

The main strengthening over the earlier pure wedge search is to enforce, simultaneously, sharp or relaxed sorted-profile bounds for each residue a in {0,1,2}^3. Here is the full necessary bound used in the certificates.

In a nonempty residue class of actual ideal points, cells between minimum and maximum cuts on an original label are consecutive three-element chains, entirely included or excluded by each selected ideal. Order cells by reverse strict inclusion of their membership supports on the residue class, refining equal supports to an order consistent with their chain labels. Incomparable cells have both opposing membership witnesses, so their actual three-element chains are entirely cross-incomparable. The support order therefore has width at most two and partitions into two chains (possibly one empty). Each ideal maps injectively to the pair of cell prefix lengths.

Relative to the reference center, a cell with o old elements costs o if excluded and 3-o if included. At a fixed prefix length, sorting by decreasing old count can only reduce its contribution to total distance. Extend the pure-old and pure-new tails indefinitely; this only increases the profile count. On each original label with nonzero residue b=1 or 2 there is at most one variable mixed cell, with 3-b old elements. If it is not variable, every cut on that label is on the same side of zero, with at least one frozen mismatch. Each omitted nonzero phase therefore charges at least one unit of fixed distance.

For a group A of actual mixed phases b sorted increasingly, put c_0=sum_(b in A)(3-b), c_j=c_(j-1)+2b_j-3. Its infinite sorted prefix-cost generating function is P_A(z)/(1-z^3), where

    P_empty=1+z^3,
    P_A=sum_(j=0)^|A| z^c_j - sum_(j=1)^(|A|-1) z^(c_j+3)   for |A|>0.

The endpoints have infinite tails with step three and the internal prefixes occur exactly once, proving the formula. The two-group cumulative radius-t bound is the coefficient of z^t in P_A P_B/((1-z^3)^2(1-z)). For each of the at most three nonzero phases independently choose omitted, first group, or second group. If d are omitted, use t=R-d. Take the maximum of these finitely many bounds, then cap by the size of the ambient residue class. This is precisely profile(a,R) in the generator. Each individual monomial z^s contributes binom(floor((t-s)/3)+2,2) if t>=s and zero otherwise. The proof uses no guessed grouping and allows residue-specific partitions, missing cells and finite chain ends.

## 3. Exact CNF and totalizers

In [the generator](../sims/thick3-sat-agent16.py), a point variable is true iff that point is selected. Each residue has an exact unary totalizer, whose j-th output is true iff at least j inputs are true. For merging threshold vectors a,b, the forward implication is (a_i and b_j) -> c_(i+j), with threshold zero interpreted as true. The reverse implication is (not a_(i+1) and not b_(j+1)) -> not c_(i+j+1), with thresholds beyond child length false. Induction proves exactness. To impose just an upper bound it suffices to truncate the outputs above K+1, keep the forward implications and forbid output K+1. If any inputs exceed K, induction forces that output; conversely threshold assignments satisfy the encoding.

For a class with proven upper bound U, forbid output U+1 (when it exists). Then the negations of the first U exact outputs have exactly U minus the selected cardinality many true literals. These are the class's deficit variables. Require their combined sum <= sum U - (E(R)+1), where E(R) is the explicit band count. This is exactly the demand that the ball have at least E(R)+1 points. In simple mode these are the only cardinality bounds used; no previously established small-radius bound or paired-radius result is a computational premise. Every hypothetical counterexample therefore extends to a satisfying assignment.

At R=8 the ambient diamond has 833 points, 944 wedge clauses, 492 distinct wedge variables, sum U=431 and target 420. The CNF has 7,463 variables and 84,840 clauses. At R=9 the corresponding counts are 1,159, 1,486, 642, 549, 528, 11,138 and 160,348.

## 4. Refutations and reproduction

CaDiCaL 2.1.2 with LRAT output refuted both exact CNFs. The Lean 4.36.0-rc2 Std LRAT checker, whose check_sound theorem establishes unsatisfiability, independently accepted the parsed certificates: 73,369 LRAT actions for radius eight and 280,083 for radius nine. This checks CNF unsatisfiability, not the mathematical encoding theorem inside Lean; the latter is proved in Sections 1–3. The generator is deterministic standard-library Python. The LRAT files are regenerated instead of storing 32 MB of text. Replay with the existing [Lean checker](../../optional-letter-nfa/CheckLRAT-agent16.lean) (from the problem's sims directory use ../../optional-letter-nfa/CheckLRAT-agent16.lean):

    python3 thick3-sat-agent16.py 8 r8.cnf simple
    cadical --lrat --no-binary r8.cnf r8.lrat
    lean --run ../../optional-letter-nfa/CheckLRAT-agent16.lean r8.cnf r8.lrat
    python3 thick3-sat-agent16.py 9 r9.cnf simple
    cadical --lrat --no-binary r9.cnf r9.lrat
    lean --run ../../optional-letter-nfa/CheckLRAT-agent16.lean r9.cnf r9.lrat

A CaDiCaL exit code 20 is UNSAT. Both Lean runs printed ACCEPTED. Source SHA256 47d2e5e73cd1501f5a279ed959b028ab10b067ddc5214ec4620c11c20bb6ae55. Local exact artifact hashes:

| Artifact | SHA256 |
|---|---|
| r8.cnf | fb11dd1f1076b46d5a50571f357532069caa369a32b37aa8f232bc2031101973 |
| r8.lrat | 185208ce4fc7740847ab8058285f40d7da3165f99d95c948396d29e04433ff29 |
| r9.cnf | c2a7fed143a1aad7fe0bcc537141f3153dd2dc5bb73494e3c22c2fbe01229103 |
| r9.lrat | 647bf80be6f4182f01e9b796373530cf2fe2ac419a11690205e58943b26d48da |

The band -2<=x_0-x_1<=3 itself is realized by two synchronized chains: writing the signed cuts as x,y, impose the implications x>=t -> y>=t-3 and y>=t -> x>=t-2 for every integer t. Each directed step across labels decreases the prerequisite threshold, so this defines a poset of two labelled chains. Every pair of length-three intervals on the two labels has at least one cross-comparison: if their lower thresholds are a,b, absence of both directions would require b+2-2<a and a+2-3<b, that is b<a and a-1<b, impossible for integers. A third free chain gives width<=3 and m_3<=2 (three independent three-chains would have to use three disjoint labels). The two ball counts follow directly from the integer diamond enumeration in band(R). This establishes sharpness, not merely an upper bound.

The optional non-simple generator mode adds the previously proved per-radius and paired-radius bounds for experiments; it was not used for either checked refutation. The initial simple R=11 solver run timed out at 12 seconds; Section 5 uses a stronger encoding to resolve it. Independent reviews and external priority remain open.

## 5. Radius eleven: simultaneous residue-profile selectors

**New exact result: B_max(11)=779** for width <=3 and m_3<=2, attained by the same band. This extends the consecutive certified range through R=11; radius 12 is the smallest unresolved radius.

The original R=11 search used only the separate maximum of each profile at the outer radius. The strengthened [simultaneous generator](../sims/thick3-sat-simultaneous-agent16.py) enforces that in each residue, one assignment of ALL nonzero mixed marks to the two support-order chains bounds every inner radius 0<=r<=R simultaneously. This is a necessary condition, not an extra assumption. For the finite bounding interval, choose the residue's support-order partition once and sort each chain's cells once, decreasing its cost at every prefix. For each absent mixed phase b append a virtual cell to either group in its cheaper frozen state (charge min(b,3-b)=1), as in [weighted residue profiles, Section 2](weighted-residue-profiles-agent8.md); shifting the prefix length and sorting gives a single injection that works for every ideal and hence every inner radius. Thus some full assignment vector v=(v_0,...,v_R) of cumulative profile values dominates actual counts simultaneously. Enumerate the at most 2^3 assignments, remove identical and componentwise dominated vectors, and require at least one retained vector to be selected by a Boolean selector. For every selected v and every r, the generator imposes the conditional unary totalizer bound count_r<=v_r, using the forward implications of Section 3 (the exact outer totalizer is reused at r=R). Every actual ball satisfying the lower cardinality target admits such selectors; if a profile is discarded it is dominated by a retained one. These new clauses are sound even for empty residues, and do not require a fixed phase map across distinct residues.

The remaining wedge and outer deficit clauses are unchanged. In simple mode no previously established finite-radius or paired-radius bounds are used. At R=11: 2,047 ambient points, 3,116 distinct wedge clauses, 996 wedge variables, outer cap sum 799, target 780, 42,696 CNF variables, 529,587 clauses. CaDiCaL 2.1.2 returned UNSAT in 12.5 seconds without proof logging, then returned UNSAT with textual LRAT logging. Lean 4.36.0-rc2 Std LRAT checker ACCEPTED all 1,035,580 proof actions, in 6.59 seconds. This is an independently checked CNF refutation and the mathematical reduction is given above; the reduction itself is not Lean-formalized.

Replay from the problem's sims directory:

    python3 thick3-sat-simultaneous-agent16.py 11 r11sim.cnf simple
    cadical --lrat --no-binary r11sim.cnf r11sim.lrat
    lean --run ../../optional-letter-nfa/CheckLRAT-agent16.lean r11sim.cnf r11sim.lrat

Local SHA256 CNF bc1123ff0d4b2711d24bcc767525604727485f80f660505f3e931e2c8360ffa6; LRAT 47ab24588edaa5d047c200206363d6c3c7992577b66fb79ea16dccefda866b75. The textual LRAT (~93 MiB) can be regenerated; not stored in Git. For R=12 the new simple encoding has 60,950 variables and 853,746 clauses; the initial time-limited runs did not settle it. No claim for R=12 follows. Independent mathematical reviews and external priority remain open.

Additional R=12 exploratory strengthening (not a certificate): the established paired bound B(11)+B(12)<=779+923 implies that B(12)>=924 forces sphere(12)>=146. Adding the corresponding at-most bound on absent radius-12 shell points yields 66,139 variables and 1,015,249 clauses. CaDiCaL runs with default seed (18s), seed 16 (20s), and --unsat (18s) were inconclusive. A longer proof-logging search or branch decomposition remains useful; no R=12 claim is made.
