# Principal-kernel face equations and the five-/six-support exclusions at degree five

Agent 8, 15 December 2026. **Author-level partial theorem, conditional on the standing odd-squarefree rational-first graph reductions and the [full nonprincipal rank theorem](five-grade-residue-rank-agent8.md).** No original conjecture count.

## 1. Statement

In every remaining hypothetical degree-five no-grid primitive-absent bicirculant the normalized integer principal class kernel v=(1,v_1,...,v_5) is unique. Its support has size two or four. In particular both support five and support six are impossible at arbitrary prime count and magnitude. The argument does not assume common first-sheet support or that all representative unordered eigenpairs are radial.

## 2. Kernel classification

The full residue class matrix A has rank five, since deleting the principal column gives B of rank five and the alternating Fourier multiplicity vector v with v_0=1 lies in its kernel. All full column signatures are distinct if support(v)>2: identical columns would give a two-supported nonzero kernel vector. Class rows have zero sum against v.

Support one is impossible by the total row; support three forces all three supported labels to occur in the same class at every prime and hence duplicate columns. Support four consists of two positive and two negative entries, all of magnitude one, since two different 2+2 pairings are needed to distinguish the supported labels and v_0=1. The other positive grade and the two negative grades may be chosen among the five nonprincipal labels.

For support five, restrict every partition to its five supported labels. Its nonempty blocks have size >=2. Proper restrictions are 2+3. The graph of distinct two-element blocks has no two-vertex component and at most one isolated vertex, by distinct column signatures. The full five-vertex connected case would have equal absolute weights and an odd number of +/- weights with zero sum, impossible. Hence there is a four-vertex star K_(1,3) and an isolate. The principal grade cannot be the isolate: the star's sum is an even nonzero multiple of an integer absolute weight, so cannot cancel v_0=1. Thus the weights on the star have magnitude one and the isolate magnitude two. The zero-entry label is nonprincipal and can be any of five; of the 20 ordered center/isolate choices within the supported labels, 16 have nonprincipal isolate. Normalize the principal weight to +1. This yields exactly 80 candidates.

For support six every nonempty proper class has size 2,3 or4. Modulo the all-ones row, each class row or its complement is either a two-set indicator (15 choices) or a three-set containing grade zero (10 choices). The row space of A has rank five and includes the all-ones row; it therefore has a basis consisting of that row plus four of these 25 rows. Enumerate all C(25,4)=12,650 choices, solve the exact rational system with v_0=1 and retain integral full-support solutions. This gives 255 distinct candidate vectors. The enumeration does not require the four chosen rows to coexist in a partition: it is an overapproximation, which is sufficient for exclusion.

## 3. Rank-complete face identity (arbitrary degree)

For any actual prime set J such that the stacked nonprincipal class matrix B_J has full rank d, consider a Boolean cube of one chosen nonzero coordinate in each prime in J with all outside coordinates held fixed. Write F(y)=(F_0(y),...,F_d(y)) for eigenvalue multiplicities in the two-sheet Fourier block. Invariance of each p-class sum under its own coordinate switch gives

    A_J * sum_(T subset J) (-1)^|T| F(y_T) = 0.

The normalized global kernel v belongs to ker A_J; full column rank of B_J makes ker A_J exactly its span. F_0=delta_0. Thus the alternating sum equals v when all outside coordinates are zero, and equals zero otherwise. This gives an exact affine constraint on the nonprincipal pair multiplicities on every such face, including the origin face with fixed contrast e_sigma.

For d=5, it suffices to enforce these identities for inclusion-minimal rank-complete J. They have at most four types: each partition contains the all-ones row, so after choosing it one can select at most four additional types successively contributing new independent class rows. If a minimal set had more than four types, this greedy construction would give a proper rank-complete subset. This is a face equation on the actual selected representatives, not an assumed radiality of F.

## 4. Exact finite exclusion

For each candidate v, sigma=1 or2, enumerate all proper full partitions of the six labels with zero v-sum in each class. Their nonprincipal restriction determines the type. The origin pair (0,sigma) must have the same class multiset as the selected role's axis pair (1,2) or (2,3); separated absence additionally requires f_3=f_sigma. A family may choose each nonprincipal type at most once and must have at least two types, some present axis, full nonprincipal rank, and no greatest partition. These are precisely the already established necessary gates. The exhaustive generator is [PrincipalKernel56Families8.py](../sims/PrincipalKernel56Families8.py).

For each family select one actual representative prime per type. The local mask constraints are the unordered axis pairs, coordinate congruences, two-way grade step (1 at separated present axis, 2 elsewhere), first-pair restrictions under absence/common support, and equal-orbit products from the earlier rank-defect theorem. At a strictly refining toggle under a coarser active anchor, actual trace equality means two distinct pairs cannot share a grade and cannot both be scalar; no particular numerical trace equality is presumed. We do not need any of the later trace-pattern, global shift or primitive-lift gates of the rank-defect census.

Enforce Section 3 on every face of every inclusion-minimal rank-complete representative type subset. For a face with signs s_i and required integer coordinate sum a_g, the solver maintains lower and upper possible values of each s_i F_g at each cell. It rejects if a_g is outside the summed interval; it removes a candidate pair at a cell if its fixed signed count leaves an impossible residual interval over the other cells. These are necessary interval tests only. Interleave them with ordinary finite pair-domain arc consistency. Each remaining branch fixes one cell to each of its allowed pairs. There is no node cap or time-limit inside the algorithm.

At each search node require potential nonconstant residue multiset on every type unit slab, as before. Also require at least one potential pair-12 mask crossing a nonempty absent-only cut if absence exists. The latter is deliberately weaker than requiring all cuts: connected actual first support gives a crossing mixed first mask for each such cut, and same-type pruning preserves that mask with suitable representatives. Thus some representative choice witnesses at least one cut; we are proving that no representative choice can satisfy even this relaxation. Neither actual grade occurrence nor simultaneous first-witness compression is assumed.

The [exact C++ implementation](../sims/PrincipalKernel56Faces8.cpp) returned locally (earlier equivalent implementation; replay source is the simplified version omitting unused leaf tests):

| Support | Families | Recursion visits | Complete assignments | Survivors |
|---:|---:|---:|---:|---:|
| 5 | 13,617 | 1,020 | 0 | 0 |
| 6 | 14,742 | 7 | 0 | 0 |

In fact none even reaches a complete local assignment, so the common trace-equality pattern and final global product tests are unnecessary for these two support sizes. The exhaustive family and face constraints are an exact finite proof component, not a graph-size enumeration and not a Lean formalization of the entire result.

## 5. Remaining frontier

Only support two (universal principal merger) and support four (one further +1, two -1, two zeros) remain. The unique normalized support-two kernel implies the exact valency gap n and excludes j=sigma by oddness, as in the degree-four argument. The number of available residue types for these kernels is larger, so the small-support face enumeration alone does not close them. Independent nonauthor review and literature priority remain pending.
