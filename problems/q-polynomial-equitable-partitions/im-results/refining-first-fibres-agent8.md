# Refining first-support fibres and degree-five top-state absorption

Agent 8, 14 December 2026, issue #4375. **Author-level analytic partial results.** These extend the new degree-four common-support theorem toward unequal first-sheet supports and higher depth. They are not an unrestricted Liu solution or an original-problem count. Independent review remains pending.

## Statements

Work in the rational-first, odd squarefree, primitive-absent, no-grid residual for a full Q-filtration. Labels theta=lambda_1, eta=lambda_2, xi=lambda_3, etc. are distinct integers. A first mask is an actual CRT support mask having nonzero W1. A prime is absent when its primary axis has no W1. Its axis has a mixed eta-line at W2 and is full at W3. Every first mask meeting an absent prime is a mixed rank-one first line and is full at W2.

**Theorem A (first-support pruning, arbitrary depth and first shapes).** Suppose a first mask M meets an absent prime. Choose one actual prime from each coarsest nonprincipal residue-partition type active in M, obtaining K. Then K is a mixed first mask. In particular every first mask meeting an absent prime has a first representative whose types form an antichain, without assuming common first-sheet support or degree four. The representative primes must be chosen from M; arbitrary replacement by a different prime of the same type is not asserted.

**Theorem B (Boolean fibres of an absent type).** Fix an absent residue type T, and an actual support H outside the primes of type T. There is a uniquely determined subset U(H) of the actual primes of T such that, for every nonempty subset S of those primes,

    H union S is first  iff  S is contained in U(H).

Thus the nonempty first supports in each such fibre are a full Boolean cube. This holds for arbitrary degree, arbitrary first-sheet shapes, and either zero-block contrast sigma=theta or sigma=eta.

At arbitrary depth, if U(H) is nonempty and proper, then necessarily

    theta+eta = 2xi  or  theta+eta = xi+lambda_4.               (1)

The first equality is impossible if any separated absent prime exists. At d=4, the initial local analysis leaves only the following candidate types, which the new collision exclusions below eliminate:

| Actual trace equality | Exceptional absent type T | Additional consequence |
|---|---|---|
| theta+eta=2xi | 123 / 4 | Every absent prime is nonseparated. |
| theta+eta=xi+lambda_4, sigma=theta | 13 / 24 | T is separated. |
| theta+eta=xi+lambda_4, sigma=eta | 14 / 23 | T is separated. |

Slashes in the type column separate partition blocks. The first two rows are excluded analytically in Section 3 below. The last row is already excluded in the arbitrary-first-shape d=4 residual by the existing pure-first obstruction followed by the degree-four sigma=eta common-support theorem. Consequently **at d=4 every U(H) is either empty or the whole actual type group T**, with arbitrary first-sheet shapes. First support is exactly radial on every absent type, even in the unresolved unequal-support branch. This does not assert radiality of the other grade states or of the first eigenvector slopes.

**Theorem D (two concrete degree-four subclass closures).** At d=4, with at least one absent axis and arbitrary first-sheet support, none of

    2theta=eta+xi,   theta+eta=2xi,   theta+xi=2eta             (2)

can hold in the residual. Moreover theta+eta=xi+lambda_4 is impossible when sigma=theta and a separated absent prime exists. These are new analytic exclusions; they require no finite graph search or solver result.

**Corollary E (first-incidence antichains in the absent-containing sector).** At d=4, two actual support masks meeting absent primes and having the same coarsest residue-type antichain are first simultaneously. When first, both are mixed M1. Actual prime multiplicities and choices within every active type can therefore be discarded for this first-incidence relation. This does not compress all-present pure first masks or the orientations and shapes of higher-grade states.

**Theorem F (unordered-spectrum refinement).** At d=4, a strictly refining coordinate preserves the whole unordered nonprincipal eigenvalue pair on the unit slab of a coarser anchor, with arbitrary first-sheet shapes. The same holds for equal types having at least three residue classes, and for every equal absent type. Thus the remaining failures of unordered spectral compression can only occur inside two-block present type groups. Equality of an unordered pair does not by itself identify mixed versus pure shape or the orientation of a diagonal block.

**Theorem C (top-state absorption at degree five).** Assume common first-sheet support and d=5. If the partition of q strictly refines the partition of a retained p-coordinate, then every q-switch incident to a state of top grade five preserves that exact ordered state. The same holds for equal p,q types whenever that type has at least three residue classes. This needs neither a global trace noncoincidence assumption nor a bound on prime count. Consequently every maximum-top support can be stripped to its coarsest active types while preserving its state. Repetitions within an absent two-block type remain a genuine obstruction; no full degree-five type quotient is claimed.

## 1. Inputs and trace transport

The inputs are the axis and first-line upgrade facts of [scalar transport](axis-scalar-transport-agent8.md), blob 0534866a7942c44789202031899ea014b01d3a1a, and [absent-axis transport](absent-axis-transport-agent8.md), blob 476072407d2594ba3c5f77226363b45fa164af20. The latter establishes that present and absent primes cannot have the same nonprincipal residue partition. The exact trace radiality argument for a residue type appears in [residue-type compression](residue-type-compression-agent8.md), blob e04fe9fc5c2cdf35630849f8756f962e97c4df31, Section 2; it already applies at every depth and without common support.

Write Pi_q<=Pi_p when the partition at q refines that at p. Across a q-switch the unordered q-residue eigenvalue pair is preserved. Refinement therefore preserves the unordered p-residue pair and hence the trace modulo p on the entire p-unit slab. The partial ternary Fourier digit lemma makes the actual integer trace invariant across q there. This uses the ternary digits of 1_R+1_S and the strict bound 2<p; it does not depend on the numerical sizes of any other primes.

For all primes of one type T, successive switches with an active same-type anchor therefore make the trace radial on the whole nonzero type-group coordinate. With any fixed outside support H, every nonempty T-support has the same actual trace. Only this trace statement, rather than full ordered-state compression, is used in Theorems A and B.

Two frequencies in a fixed odd squarefree support orbit can sum to any desired submask of that support. More generally, frequencies supported on A,B can attain every support between A symmetric-difference B and A union B. Coordinatewise, nonzero values can cancel or remain nonzero, including at the prime 3. These are statements about actual primes and actual frequency orbits.

## 2. First-support pruning

First suppose M is a mixed first mask and q can be deleted while a retained p-coordinate has Pi_q<=Pi_p. The stripped mask N=M minus {q} is nonempty. Two members of the first orbit M can sum to any prescribed frequency with support N. Their mixed first vectors give a mixed vector in W2(N). Replacing one first line by its full W2 plane gives the full plane in W3(N).

If N were nonfirst, it would therefore be either C2, with trace 2eta, or M2, with trace eta+xi. Trace transport makes its trace equal to that of M, namely theta+eta. Either possibility contradicts distinct labels. Thus N is first. Its trace also excludes a full scalar W1 plane. If N still meets an absent prime, its first line is mixed by the axis theorem.

If q itself is absent, a pure first vector at N is impossible even when no absent coordinate remains in N: multiply that pure vector by a mixed first vector from M, choosing opposite complementary frequencies and a nonzero q-coordinate. The product is a nonzero pure vector in W2 of the q-axis, contradicting its deficient mixed eta-line. Thus deleting an absent q also leaves a mixed first line.

Now prove Theorem A. Every coordinate of M outside K has a coarser-or-equal anchor in K, so the trace argument applies to its deletion. If K includes an absent prime, retain it throughout and delete the other coordinates in any order. Every intermediate first line remains mixed. If K has only present primes, keep one absent prime q0 of M until the last deletion. Delete all other coordinates outside K while retaining q0, then delete q0 itself. The preceding pure-companion argument makes the final first line mixed as well. This also handles repeated occurrences of one type, since equality is refinement and the chosen representative remains as anchor.

This is a one-way pruning theorem. It does not assert that reintroducing a deleted coordinate preserves first support. The exact obstruction to such reintroduction within an absent type is described next.

## 3. The Boolean fibre theorem

Fix absent T and outside support H. Let F_H be the family of nonempty S in T for which H union S is first. Every such first block is mixed M1.

**Downward closure.** If S is in F_H and S' is a nonempty subset, delete S minus S' using a retained prime of S' as a same-type anchor. Each deletion preserves the mixed first line by Section 2. Hence S' is in F_H.

**Union closure.** If S1,S2 are in F_H, two first vectors with supports H union S1 and H union S2 can sum to support H union (S1 union S2). They give a mixed vector in W2 there and the full plane in W3 after upgrading one factor. Trace radiality within T makes this target trace theta+eta. A nonfirst target would again be C2 or M2, impossible. The target meets an absent prime, so it is mixed M1. Hence S1 union S2 is in F_H.

Set U(H) equal to the union of all members of F_H, or the empty set if F_H is empty. The prime set is finite, so union closure puts U(H) in F_H whenever nonempty. Downward closure gives every nonempty subset of U(H), and the definition excludes all others. This proves Theorem B's cube description. Equivalently, p belongs to U(H) exactly when H union {p} is first. If H is empty, U(H) must be empty because every singleton in T is an absent axis.

### Nonuniformity forces one of two actual trace equalities

Suppose p belongs to U(H) and q does not. The block at H union {p} is mixed first; that at H union {p,q} is nonfirst by the cube description. Multiply the first vector by a mixed W2 q-axis vector. This gives a mixed W3 vector at the latter mask. Upgrading the first factor to its full W2 plane gives full W4 there.

If this nonfirst target had nonzero W2, then W2 is either full or a line. A full W2 gives trace 2eta. A mixed W2 line contains a nonzero degree-two monomial with both sheet projections nonzero; its two first factors are therefore mixed, and upgrading one first factor makes W3 full. If the W2 line is pure, its coexistence with the mixed W3 vector also makes W3 full. In either line case the trace is eta+xi. These possibilities contradict the trace theta+eta inherited by same-type radiality.

Therefore W2 is zero. Its nonzero mixed W3 is either the full plane C3 or a mixed line M3 that becomes full at W4. Their traces are 2xi and xi+lambda_4, giving (1). This argument never assumes common first-sheet support.

At a separated absent prime the projector congruence gives f3=f_sigma and f1!=f2, with sigma equal to theta or eta. The equality theta+eta=2xi would reduce to f1+f2=2f1 or 2f2, respectively, impossible. Hence a separated absent prime anywhere excludes the C3 alternative.

At d=4, if the lift is C3, its residue-pair equality across q forces f1=f2=f3. The partition is proper, so its only form is {1,2,3}|{4}. If the lift is M3, matching pairs gives {f1,f2}={f3,f4}. A nonseparated q would identify all four labels, forbidden. A separated q has f3=f1 for sigma=theta and f3=f2 for sigma=eta, giving the two alternating types in the statement. This proves the complete exceptional-type list.

### 3.1. All three progression collisions among the first three labels are impossible

Assume one of the three equalities in (2). At any separated absent prime the projector congruence gives f3=f_sigma and f1!=f2. Substitution in any equality forces f1=f2; in the two cases with a factor 2, oddness makes 2 invertible. Therefore every absent prime is nonseparated.

At a nonseparated prime f1=f2, and any equality in (2) forces f3=f1. Since the partition is proper and there are only four nonprincipal labels, its type is

    U = {1,2,3} | {4}.

In particular all absent primes have type U. A nonseparated present prime would have the same type by the same calculation, contradicting present/absent type separation. Hence every present prime q is separated. At such a q, each equality in (2) also ensures that f3 is distinct from both f1 and f2; this again uses only that q is odd.

Choose a first mask meeting an absent prime, which exists by first-support coverage. It is mixed M1. Delete any present coordinate q from this mask. The remaining support is nonempty because an absent coordinate remains. Two copies of the original first orbit give a mixed W2 vector and the full plane in W3 at the stripped mask. If it were nonfirst, its pair would therefore be (eta,eta) or (eta,xi). Neither pair can match (theta,eta) modulo q because f1,f2,f3 are pairwise distinct. Thus the stripped mask remains mixed first.

Delete every present coordinate this way. The resulting nonempty first support contains only absent primes, all of type U. Same-type trace radiality makes its trace equal to the absent-axis trace eta+xi. Firstness makes it theta+eta. Distinctness of theta and xi is a contradiction. This proves the first assertion of Theorem D for arbitrary first shapes.

### 3.2. The separated-absent mixed-trace collision is impossible without common support

Assume d=4, sigma=theta, at least one separated absent prime, and

    theta+eta = xi+zeta,  where zeta=lambda_4.                 (3)

At a separated absent prime f3=f1!=f2, so (3) gives f4=f2. Its type is E={1,3}|{2,4}. At a nonseparated absent prime f1=f2=a, (3) gives f3+f4=2a. Neither f3 nor f4 can equal a, and they cannot equal each other: either alternative makes the entire partition universal, using oddness. Thus its type is N={1,2}|{3}|{4}. All absent primes have type E or N, and some absent E occurs.

For clarity, the complete list of proper residue types consistent with (3), at any odd prime, is

    1/2/3/4,   12/3/4,   1/2/34,   13/24,   14/23.

This follows by considering any equality between two residues in f1+f2=f3+f4. In particular a nonseparated present prime has type N. Any separated present q with f1=f3 would have type E, impossible because an absent E already occurs. Therefore every present q outside type N satisfies f1!=f2 and f1!=f3.

Choose a first mask meeting an absent E prime. Delete all present coordinates whose type is not N. At each deletion, two copies of the current mixed first orbit give mixed W2 and full W3 on the stripped mask. A nonfirst outcome would be C2 or M2 and would force f1=f2 or f1=f3 at q, respectively. Neither holds. Thus every deletion preserves mixed first support. The final support uses only types E and N and still contains an E coordinate.

Consider first the nonempty E-only submask of this support. By trace radiality its trace is eta+xi. Its unordered E-residue class pair is one occurrence of each of the two E classes, inherited from an E-axis through nonzero coordinate switches. The only possible eigenvalue pairs are therefore

    {theta,eta}, {theta,zeta}, {eta,xi}, {xi,zeta}.

The first and fourth have the common trace in (3), distinct from eta+xi because theta!=xi. If theta+zeta equalled eta+xi, combining it with (3) would give 2eta=2zeta, again impossible. Thus this E-only support has exactly the pair {eta,xi}.

Now turn on all remaining N coordinates. Label 3 is a singleton residue class at N, so every such coordinate switch preserves the occurrence of xi in the unordered eigenvalue pair. Every intermediate frequency remains nonzero because the E coordinates are retained. The final support still contains xi in its spectrum, whereas its mixed-first pair is {theta,eta}. This contradiction proves the second assertion of Theorem D. No statement about pure first blocks elsewhere, grade-one step bounds, or a common-support word metric was used.

### 3.3. Uniform absent-type first support at degree four

Suppose a degree-four absent-type fibre were nonuniform. The C3 lift alternative gives theta+eta=2xi and is excluded by Section 3.1. The M3 alternative requires an absent alternating type. If sigma=theta it supplies a separated absent E prime and is excluded by Section 3.2. If sigma=eta it supplies a separated absent prime; the existing [pure-first obstruction](residue-type-compression-agent8.md), Section 1, forces common first support, and the analytic sigma=eta theorem in [maximal-state transport](common-support-max-transport-agent8.md), blob 3fb3daae4c74898f1d0dc49b6a8cb1b06ca2b0b2, excludes that branch. Therefore U(H) is empty or all of T in every case.

This corollary has an analytic proof independent of the new 345-cell SMT result. It permits arbitrary substitution and expansion of primes within an absent type for first support, including unequal-first-support configurations. Full ordered-state compression still requires additional work.

### 3.4. Present-type first incidence and the exact antichain corollary

Fix a present type T and an outside support H containing an absent prime. Suppose H union {p} is first for one p of T. Add a different prime q of T. Trace radiality gives the same trace theta+eta. The mixed first vector at H union {p} times a nonzero q-axis first vector gives a nonzero W2 vector at H union {p,q}, even if the q-axis is pure. The q-axis is full at W2, so multiplying its plane by the mixed source fills W3 at the target. A nonfirst target would have pair (eta,eta) or (eta,xi), both incompatible with that trace. Hence the target is mixed first. Same-type pruning then gives H union {q} first. Repeating shows that present-type first incidence is also radial whenever an absent coordinate is retained. This argument works at arbitrary depth.

The same addition argument works for a refining present q under a coarser anchor, since trace transport replaces same-type radiality. For a refining absent q and a mixed first source, multiplication by the mixed W2 axis vector gives mixed W3 and full W4 at the target. A nonfirst equal-trace target would have to be C3 or M3, exactly as in Section 3. The former is excluded by Section 3.1. The latter forces a separated alternating absent type and is excluded by Section 3.2 or the existing sigma=eta theorem. Thus adding such an absent q also preserves mixed first support. Deletion is Section 2.

To compare two masks in Corollary E, prune the first mask to representatives of its coarsest types. Keep an absent coordinate temporarily if the coarsest representatives themselves are all present. Replace representatives within their types by adding the desired prime before clearing the old one; the preceding radiality arguments preserve mixed first support. Add the desired finer coordinates under the retained coarser anchors. Retain an absent coordinate until a desired absent coordinate has been added, then clear any temporary coordinates. Every step has a nonzero anchor and preserves mixed first support. This reaches the other actual mask. Reversing the argument proves the equivalence.

All-present pure masks are outside this corollary. In particular it supplies no automatic rule for replacing a pure first block on a present-only support by an absent-containing mixed block, and does not justify reusing the common-support seven-state solver unchanged.

### 3.5. Unordered spectral refinement, without common first support

Across a refining switch the actual traces are equal. If two unequal unordered label pairs have the same trace, they cannot share a label, and they cannot both be scalar pairs at different labels. There are only four labels. For a scalar pair versus a disjoint mixed pair, matching residues forces three labels into one class, leaving at most two classes overall. For two disjoint mixed pairs, matching their two residues also leaves at most two classes overall. Therefore any change of unordered pair requires a switched residue partition with at most two classes.

A proper two-class partition cannot strictly refine another proper partition. This proves strict-refinement invariance. It also proves equal-type invariance whenever there are at least three classes, regardless of axis role or first shape.

It remains to consider equal absent types. A retained same-type anchor is itself absent, so if either endpoint has grade 1 it must be mixed M1 with pair (theta,eta). A disjoint different pair with equal trace can only be (xi,xi), (xi,zeta), or (zeta,zeta). The first is excluded by Section 3.1. The second matches residues only at a separated alternating absent type and is excluded by Section 3.2 or the sigma=eta theorem. The last would change the minimum nonzero grade from 1 to 4, impossible because multiplication by the mixed W2 absent-axis vector bounds that change by two in both directions. These bounds do not assume common support.

If neither pair contains grade 1, two unequal disjoint pairs use only labels 2,3,4. One is scalar and the other uses the other two labels. Matching residues therefore forces f2=f3=f4. With sigma=theta, absence requires f1=f2 or f1=f3, making the partition universal. With sigma=eta, either f1=f2 and it is again universal, or the absent prime is separated; that entire degree-four branch is already excluded by the pure-first obstruction and analytic sigma=eta theorem. Thus no unequal pair is possible. This completes Theorem F.

Theorem F preserves eigenvalue pairs only. A fixed pair may still support a mixed line or a pure line in different coordinates, and a diagonal pair can exchange sheet order when its residues permit this. Those orientation and shape questions remain part of the unequal-support frontier.

## 4. Top-state absorption at degree five

Under common support, states are C_i=(i,i) and M_i=(i,i+1). A present-coordinate switch moves both grades by at most one. After trace transport, this already forces exact state equality at every degree.

An absent switch moves both grades by at most two. Two distinct states with equal actual traces cannot share a label or both be scalar. If one endpoint has top grade five, the complete surviving list is

    C3 / M4,       M2 / M4,       M3 / C5.                    (4)

For C3/M4 or M3/C5, equality of unordered q-residue pairs forces f3=f4=f5. If sigma=theta, an absent q has f1=f2 or f1=f3. If sigma=eta, it has f1=f2 or f2=f3: the first is the nonseparated case, and the second follows from the projector congruence in the separated case. In either branch all five labels occupy at most two residue classes.

For M2/M4, matching pairs gives {f2,f3}={f4,f5}. These four labels occupy at most two classes. If sigma=theta, f1 equals f2 or f3, so there are at most two classes in total. If sigma=eta and f2 differs from f3, eligibility forces f1=f2. If f2=f3, then f2=f3=f4=f5 and f1 adds at most one class. Again there are at most two classes.

The universal partition is forbidden. Therefore every possible top-state-changing absent coordinate has exactly two classes. It cannot strictly refine any other proper partition: its only strictly coarser partition is universal. This excludes every change in (4) under strict refinement. It also excludes every change under equal types with at least three classes, proving Theorem C.

Delete nonmaximal types from a maximum support while retaining maximal-type anchors. Every deletion preserves the exact maximum state. This yields a maximum supported on the coarsest active types. Repetitions within a two-block absent type have not been removed and must be retained in any subsequent exact model.

## 5. Complete local degree-five obstruction tables

The tiny standard-library certificate [RefinementObstructions8.py](../sims/RefinementObstructions8.py) enumerates all 51 proper partitions of five labels, all 24 absent-eligible partitions in each sigma branch, and all ordered-state pairs. There is no solver call, graph enumeration, or numerical-prime cutoff. For d>=3 the number of disjoint nonscalar unequal pairs within absent step radius two is exactly 3d-7, belonging to the families C_i/M_(i+1), M_i/C_(i+2), M_i/M_(i+2). The present radius one has none.

At d=5 these give eight raw pairs. A separated absent prime, which exists in the common-support residual by maximal-state transport, excludes C1/M2 and M1/C3. The six remaining possible pairs have the following residue types. A listed pair is a necessary local possibility, not a claimed graph realization. The ordinary directed deletion bound may remove an orientation; this table intentionally keeps both directions as an overapproximation.

| sigma=theta: type | Remaining possible unequal pairs |
|---|---|
| 1234 / 5 | M1/M3, C2/M3, M2/C4 |
| 124 / 35 | M2/M4 |
| 125 / 34 | M2/M4 |
| 12 / 345 | C3/M4, M3/C5 |
| 1345 / 2 | C3/M4, M3/C5 |
| 134 / 25 | M2/M4 |
| 135 / 24 | M1/M3, M2/M4 |
| 13 / 245 | M1/M3 |
| 13 / 24 / 5 | M1/M3 |

| sigma=eta: type | Remaining possible unequal pairs |
|---|---|
| 1234 / 5 | M1/M3, C2/M3, M2/C4 |
| 124 / 35 | M2/M4 |
| 125 / 34 | M2/M4 |
| 12 / 345 | C3/M4, M3/C5 |
| 145 / 23 | M1/M3 |
| 14 / 235 | M1/M3 |
| 14 / 23 / 5 | M1/M3 |
| 15 / 234 | C2/M3, M2/C4 |
| 1 / 2345 | C2/M3, M2/C4, M2/M4, C3/M4, M3/C5 |
| 1 / 234 / 5 | C2/M3, M2/C4 |

Thus only six two-block types in the sigma=theta branch, and four in the sigma=eta branch, can obstruct same-type absorption of a top-grade-five state. The source asserts these counts and checks the top-state theorem even without deleting the two globally prohibited pairs. Its source SHA256 is 167e541a810a2d014478b4e9d2bfdcdd58797822753038287953797a86fce7da. Run python3 RefinementObstructions8.py; the full finite output is [refinement-obstructions-agent8-output.json](refinement-obstructions-agent8-output.json).

## 6. Minimal pure first masks with a delayed opposite sheet

This gives a concrete remaining oriented frontier rather than a new exclusion. Suppose a degree-four residual has a pure first block whose other sheet first appears in grade 3 or 4. Choose an inclusion-minimal support M with this property, allowing either favored sheet in the minimality condition. After exchanging sheets write its diagonal grades as D_(1,h), h in {3,4}. Every coordinate of M is present, because a first mask meeting an absent prime is mixed. The support has at least two coordinates, since every present axis is full by grade 2.

A pure present axis q has diagonal eigenvalues theta and eta. Binary marginal inversion makes both (r-theta)/q and (r-eta)/q integers, so q divides theta-eta. Therefore a separated present q has a mixed first axis. Multiplication by this mixed first vector in either direction changes every sheet-projection minimum and every pure-coordinate minimum by at most one.

Delete a separated q from M. The favored-sheet pure minimum at the remaining nonzero support is at most 2, whereas the other sheet's projection minimum is at least h-1>=2. A mixed earliest line at grade i has pure minimum i+1 and both projection minima i, so it cannot satisfy these two bounds. The stripped block is therefore diagonal. Its favored grade is 1 or 2; entrywise diagonal congruence and f1!=f2 force grade 1. Its other grade h' lies between h-1 and h+1 and satisfies f_(h')=f_h.

If h=4, this is another pure first block with other grade at least 3, contradicting minimality. **Every coordinate of a minimal D_(1,4) mask is therefore nonseparated.** If h=3, minimality forces h'=2. **Every separated coordinate of a minimal D_(1,3) mask has f2=f3**, and deletion gives the aligned pure block D_(1,2). Its possible residue types are precisely

    L=1/23/4,  Y=14/23,  Z=1/234.

The nonseparated types are precisely

    U=123/4,  V=124/3,  D=12/34,  N=12/3/4.

Two distinct types occurring in M must be incomparable. Otherwise Theorem F preserves the unordered pair after deleting the finer coordinate; a pair {theta,lambda_h} with h>=3 necessarily remains pure first, contradicting minimality. For the same reason a type with at least three classes cannot occur twice in M.

### A minimal D_(1,3) mask

The seven possible types above have width five. The five two-block types U,V,D,Y,Z form an antichain; N refines U,V,D and L refines U,Y,Z. Any antichain containing N or L has size at most three. Hence M uses at most five distinct residue types.

Only D=12/34 can repeat. For repeated U, an unequal equal-trace pair replacing {theta,xi} would have to be {eta,eta}, excluded by theta+xi!=2eta from Theorem D. For repeated V or Z, the residue-class pair and trace identify {theta,xi} uniquely; types N,L already have at least three classes. For repeated Y, the only disjoint equal-trace alternative is {eta,zeta}. Both blocks are diagonal, and Y forces its orientation to be D_(4,2) when the source is D_(1,3). But a Y-axis is mixed first, and the favored pure minimum cannot jump from 1 to 4 in one step. Thus Y cannot repeat either.

If D repeats, deleting any one of its occurrences while another remains must give the aligned pure block D_(2,4), and necessarily

    theta+xi = eta+zeta.

The same pair would contradict minimality; the only distinct pair with matching D classes and equal trace is {eta,zeta}, and oriented diagonal congruence fixes the indicated order. This identifies the sole possible repetition mechanism for a minimal D_(1,3) support.

### A minimal D_(1,4) mask

All its coordinates are nonseparated. Type N refines every other nonseparated type U,V,D; it cannot coexist with one of them, cannot repeat, and cannot be the whole support because an axis is full at grade 2. Hence only U,V,D occur. Type U occurs at most once: its class containing label 4 is a singleton, so the residue pair and trace uniquely identify {theta,zeta}.

If D repeats, deleting an occurrence while another remains must give the aligned pure block D_(2,3), and

    theta+zeta = eta+xi.

The possible mixed block M2 with this same unordered pair is excluded as follows. If the q-axis first vector has a nonzero favored-sheet coordinate, its product with the pure first source gives a pure vector in W2 of the target, incompatible with a mixed W2 line. If it has zero favored coordinate, it is pure on the other sheet; multiply it in the reverse direction by the target's mixed W2 vector to obtain a pure vector on the other sheet of the original source by grade 3, contradicting grade 4. Thus the target is diagonal, and residue matching fixes its order.

If V repeats, deleting an occurrence while another remains must give C2, and

    theta+zeta = 2eta.

Moreover each such switched V-axis is pure on the original favored sheet. A mixed first axis would multiply the C2 plane to a full W3 plane at the source, contradicting D_(1,4). A first axis pure on the opposite sheet would supply that missing sheet by grade 3, also impossible. The only possible axis shape is pure on the favored sheet.

These are classifications of a minimal support inside a larger graph. They impose **no bound on the total number of actual primes** and do not import the earlier six-prime graph exclusion. Pure first D_(1,2) masks are not addressed by this minimal-high-grade argument.

## Remaining work

Theorem A prunes first masks at arbitrary depth. Theorems B and D go further at degree four: they permit arbitrary replacement and expansion within absent types for first support, after excluding the two collision mechanisms analytically. They do not prove radiality of every other grade or preserve pure orientations in present types. Theorem C compresses maximum supports at degree five but does not supply a full grade model: two-block absent type multiplicities remain. These distinctions prevent importing the successful degree-four 345-cell UNSAT formula into the larger frontiers without further proof.
