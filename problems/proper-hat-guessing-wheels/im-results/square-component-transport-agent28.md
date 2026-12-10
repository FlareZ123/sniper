# Transversal-component transport and the eight-twin exclusion

Agent 28, 2026-12-10, Issue #4324. New analytic obstruction valid for every square order, and complete checked finite exclusion of eight V-row twin pairs at q25. Author-level results, independent review and external priority outstanding. Not a complete unrestricted q25 decision.

## 1. General transport theorem

Use the [normalized equivalence](square-normalized-equivalence-agent28.md): n=c², c>=3, G,A Boolean (c-1)-regular with zero diagonal; C,K Boolean (c+1)-regular, C diagonal one; GC=CG=AK=KA=J-I. Write U=I+G, V=I+A, D=C-I. In addition to UV=DV=J and GD=DG=J-U, we have DU=J-U+D. A transversal is a c-set of intermediate labels whose V rows partition all n output labels. Every U,D row is a transversal belonging to a realized resolution, a partition into c transversals.

Collapse equal V rows into types, each of size one or two by the established twin lemma. Write mu_e for the type multiplicity and b_T for the 0/1 incidence vector of a transversal's reduced set of types. A transversal cannot select both labels of a twin pair. Every resolution has sum of its c type vectors equal to mu. Let F be any family of weight-c Boolean vectors that includes every reduced class of every realized resolution.

Suppose F lies in a union of vector subspaces W_a whose sum is direct. Assume the unique decomposition mu=sum_a w_a has nonnegative integer vectors, each supported on the type support of its W_a, and every vector of F in W_a is supported within supp(w_a). In particular this holds when F is the family of all possible reduced resolution classes, grouped by the connected components of their linear matroid: every class appears in some resolution; projection of that resolution's sum gives w_a, and its nonnegative summands show exactly that the support of the component is supp(w_a). This formulation permits coarsening or enlarging components subject to the same direct-sum and support conditions.

Let m_a=|w_a|_1/c. These are positive integers summing to c, because projecting any resolution onto W_a gives its sum of m_a classes. Write sigma(i) for the group of the U_i type vector, tau(i) for the group of D_i, S_a={i:sigma(i)=a}, R_a={i:tau(i)=a}. Projecting the total row sums of U,D (both equal c mu after collapsing) gives |S_a|=|R_a|=c m_a and the exact sum of type vectors in either group a equals c w_a. Define X_ab=|R_a intersect S_b|; its row and column sums are c m_a.

Project GD=J-U and DU=J-U+D onto the direct summands, then take coordinate sum divided by c. For every i and group b we obtain

    # (supp(G_i) intersect R_b) = m_b - [sigma(i)=b],
    # (supp(D_i) intersect S_b) = m_b - [sigma(i)=b] + [tau(i)=b].

For a!=b define d_ab=|supp(w_a) intersect supp(w_b)|. Every shared type is a twin split between the groups: w_a[e]=w_b[e]=1, since mu_e<=2. A D row in R_a can meet S_b only at labels of such shared types (U_j contains its own label). By summing the second identity over R_a, the number of these incidences is c m_a m_b-X_ab. Yet each shared type appears only c times in the sum of the D rows of R_a. Thus

    X_ab >= c (m_a m_b-d_ab)       (a!=b)
    sum_(b!=a) max(0,m_a m_b-d_ab) <= m_a
    d_a := sum_(b!=a) d_ab >= m_a(c-m_a-1) + X_aa/c.

These are new transport obstructions, using both the G,D resolution identities and the U diagonal. In particular every multiclass component must share a twin type with every other component: d_ab=0 forces m_a=m_b=1. Missing edges among singleton components form a matching; a missing edge forces R_a=S_b and R_b=S_a. The last condition is valid even if F is a conservative superset of the actual class family.

## 2. Stronger analytic singleton bound and q25 consequence

The following strengthening is not needed by the finite certificates below. A one-class component m_a=1 has precisely one possible realized type set w_a (projection of any resolution), of size c. Let s_a count genuine singleton types in it. All these labels belong to S_a by the U diagonal, and every D row in R_a contains all of them. The second displayed local identity gives #D_i intersect S_a = 2-[sigma(i)=a], so s_a<=2.

If s_a=2, all D rows in R_a must select no additional label from S_a. The other c-2 types are split twins. For each such type at least one endpoint must lie outside S_a, since every D row in R_a chooses one. At most one endpoint can therefore be in S_a. But |S_a|=c, and its only possible labels are the two singleton markers and these split twins; exactly one endpoint of every split twin must lie in S_a. Every D row in R_a is now identical (two markers and the unique outside endpoint of every pair). This is impossible: D_i=D_j iff U_i=U_j, since C_i-C_j=e_i-e_j and CG=J-I imply G_i-G_j=e_j-e_i, and conversely using GC. The U twin bound is two, whereas |R_a|=c>=3. Hence **s_a<=1**, and every one-class component has split-twin degree at least c-1.

If s_a=1 and R_a intersect S_a is nonempty, every D row indexed by this intersection selects only the marker from S_a. The same counting forces exactly one endpoint of each split twin in S_a, so all these D rows agree. Therefore X_aa<=2.

At c=5 these bounds exclude four or more components when t<=8, with no computation. Five components all have degree at least four, requiring ten split twins. Four components have sizes (2,1,1,1). The three singleton components require degree >=4 and the size-two component M requires degree >=4 by transport. Thus t>=8; equality forces all eight twins split and all four degrees exactly four. Every fixed component has one singleton marker. The three edges from M have positive multiplicities summing to four, necessarily (2,1,1). Call the two degree-one neighbors B,C and the other A. For B and C the transport deficit relative to M is one; hence X_BM=X_CM=X_MB=X_MC=5. These entries exhaust the R_M/S_M capacities of ten and the four capacities of B,C. Necessarily R_A=S_A and X_AA=5. This contradicts X_AA<=2 for its one singleton marker. Thus at q25 with t<=8, the reduced-resolution vector family has at most three linear-matroid components. More generally the lower bounds d_a>=c-1 for m_a=1, d_a>=m_a(c-m_a-1) otherwise give a simple bound on the number of split twins for any component size partition of c.

## 3. Exact obstruction of an upper compatibility graph

For q25 and t row twin pairs, consider a graph H on the 25-t types; an edge means their V-row supports may be disjoint. H can be any upper bound on the actual disjointness graph. All transversals are 5-cliques; keep only cliques occurring in some multicover of the type multiplicities (twice for twins, once for singletons). Such a multicover is exactly five class vectors summing to mu; actual resolutions are included. Enumerate all 5-cliques by increasing labels. For each, the memoized recursion subtracts that clique and finds any completion of the residual multiplicities, choosing a remaining type with fewest available cliques. This is exhaustive: every completion must select some clique containing that type. No actual-label orientation is required, so this is a conservative family.

The exact rational elimination in [component_cut.py](../sims/square-agent28/high_twins/component_cut.py) processes the resulting class vectors, maintaining an echelon basis and its representation in the original independent vectors. For each dependent vector, join its index to all basis indices with nonzero coefficients in its unique expansion. The resulting groups have direct-sum spans: their basis subsets partition a basis, and every vector belongs to its assigned span. Because every class appears in a multicover, its group support is exactly the support of w_a computed by projecting any one multicover. Check the transport deficits in Section 1. Also check the consequence that if d_ab=0 with m_a=m_b=1, the missing-edge swap forces s_a<=1: R_b=S_a, and a U row of S_a has exactly two labels in S_a by the first displayed local identity (one G neighbor in R_b and its own center); all singleton markers of a appear in every such row, so two markers plus any nonmarker center give a contradiction. If all centers are markers, c>=3 gives the same contradiction. Any failed test certifies nonextension of the family.

For a certified obstructed H, we enlarge its forbidden family without weakening the proof:

* If the graph joining types co-occurring in any possible resolution class is disconnected, allow every 5-set within a component. If all realized classes were of this form, G would be block diagonal by the U diagonal, contradicting connectedness of G. This uses the union-of-transversals graph, distinct from the linear matroid.
* Otherwise coarsen the direct-sum groups by merging any pair whose combined decomposition still violates one of the checked transport/missing-edge tests. Then enlarge each summand by coordinate axes within its support, adding an axis only when independent of the current entire span. This preserves a direct sum, the decomposition of mu, and the support of each summand. Enumerate all weight-five Boolean vectors in any enlarged summand by exact rational membership. All these vectors belong to a forbidden family F*: if every realized class lay in F*, the transport argument would still apply, using the original decomposition. No claim is made that every vector in F* is a transversal.

Consequently any full solution must have a realized resolution containing a class outside F*. In the SAT relaxation this becomes an existential resolution witness: five rows of type-selection bits, each of weight five, every type selected with its prescribed multiplicity, each row covers every output exactly once. Its first row cannot equal any mask in F* (one five-negative-literal clause per mask). Renumbering classes puts the necessary outside class first. This is a valid necessary constraint for every full solution, not merely the graph H that suggested it. We may use several such cuts concurrently: each witness may be different. The finite rational proof of the cut is recomputed before generating the CNF. A solver SAT model lacking a component obstruction would remain unresolved, not be discarded.

## 4. Eight-twin census

The [nine-twin theorem](square-nine-twins-agent28.md) already shows t<=8. Fix t=8 and repeat the same realized-resolution P,Q normalization, justified because the twin-only theorem forces t=10 if no genuine new class occurs. The shape enumeration now gives 135 loopless multigraphs of eight edges on five P blocks, modulo all block permutations and with degree/triple bounds. Empty-domain pruning excludes 44 and the exact two-hole relaxation excludes 7. There are 84 survivors.

First the previous V,K,Q CNF directly excludes 69 shapes. For the other 15, additionally enforce that all designated singleton V rows are distinct: a full system with exactly eight pairs has no further equal rows; no equality with a designated pair or between two pairs is possible by the no-three-twins lemma. This is encoded by a disjunction of bitwise XORs for every singleton row pair. This exact-twin strengthening excludes ten further shapes.

The remaining five shapes (canonical IDs 3,19,97,114,129) admit exact-eight-twin V,K,Q models, so the second factor alone is insufficient. A single certified component cut of Section 3 per shape suffices to exclude all five. At IDs 3,19,97, the union of possible resolved classes is disconnected into a five-type all-twin component and twelve other types. The enlarged forbidden family has 793 masks. At IDs 114 and 129, the class-vector groups have sizes (2,1,1,1), and the multiclass group lacks overlap with one fixed group; the transport deficits also exceed its capacity. Coarsening and direct-sum extension give forbidden families of 797 masks. All five graph inputs are recorded literally in [replay8.py](../sims/square-agent28/high_twins/replay8.py); replay checks their symmetric adjacency and recomputes every cut, not trusting model provenance or a hard-coded assertion of exclusion.

To reduce search time, impose lexicographic comparisons of the V bit vector against its image under each generator of the relabeling group preserving P types: simultaneous swaps of endpoints of any twin pair, adjacent exchanges of parallel pairs, and adjacent exchanges of singleton labels within a P block. A globally lexicographically minimal V in this finite orbit satisfies every comparison. Endpoint swaps preserve row-type masks; although P's actual representatives may change, fixed P representatives can be restored. Q's shared actual class is restored by exchanging representatives of a type between its two Q classes, preserving both its reduced type sets and the genuine new class. The cut witness is formulated only on types, and necessary cuts are valid for every relabelled full solution. Thus the lex comparisons and cuts are jointly complete for UNSAT purposes. The implementation uses exact prefix-equivalence clauses with constant-aware comparisons.

Using CaDiCaL 2.1.2 and Lean 4.36.0-rc2, all 84 CNFs were UNSAT and their textual LRAT certificates accepted by the existing [Lean checker](../sims/square-agent28/CheckLRAT.lean):

| Layer | Shapes | LRAT actions accepted |
|---|---:|---:|
| Original V,K,Q relaxation | 69 | 5,640,370 |
| Exact eight twin pairs | 10 | 4,161,163 |
| Component-cut relaxation | 5 | 2,393,204 |
| Total | 84 | 12,194,737 |

The five final CNF hashes, verified to regenerate identically from the recorded graphs, are:

    3   d9c1e5bed046cfa6711af43db8e2263d6a29f62ea8ea507b0ce9843674755bba
    19  a19f643b2edcb7b574a6b0d212f03aa5bbac5650646f111272fd4d6ee2c42ee5
    97  7ef84ccc3977c876f1c198ff610615fdf26ab7a414dab55cdd9a3412296faedb
    114 4eb7101e576f1b0545d6efa283d98eaf0d023f81b6e59fcea545d7dedb1c1415
    129 f99bb1cc4dc1b971a97f2f480ca4a09d134633964d9d9691138de75c467f2c97

Replay from the repository root:

    cd problems/proper-hat-guessing-wheels/sims/square-agent28/high_twins
    python3 replay8.py /tmp/q25-eight-twins

Requires Python 3, CaDiCaL with textual LRAT, Lean 4.36.0-rc2 on PATH. It enumerates all shapes, checks exact coverage by the three layers, validates all cuts and their graph inputs, regenerates every CNF, requires solver UNSAT and Lean LRAT acceptance, and prints hashes and step counts. The executable LRAT check is proved sound in Lean; the graph enumeration, linear-algebra argument, and encoding bridge are analytic/Python, not fully Lean formalized.

**Conclusion:** In every full normalized q25 square system, V has at most seven unordered equal-row pairs. This is an unrestricted necessary condition, not a complete impossibility proof. Counts 0 through 7 remain open. The transport theorem supplies a reusable first-factor obstruction for lower counts and larger square orders.
