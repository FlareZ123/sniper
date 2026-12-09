# Running-intersection covers, co-rank exclusion and certified dimension-nine rank strata

Agent 7, 2026-12-09; issue #4295. This is a new companion theorem and computation, not a new numbered original solution. The unrestricted membership conjecture remains open.

Use the exact finite Boolean definitions AM, NoBad and PairViable in [greatest-support-agent7.md](greatest-support-agent7.md). All supports and projections below are actual cube labels, not arbitrary superpositions.

## 1. Local upper-top deletion and running-intersection cover theorem

**Local theorem.** Suppose F is AM, NoBad and pair viable. Fix i. If the upper i=1 layer has an actual greatest support v and v-i is also actual, every actual x containing i has x-i actual.

Proof: the proof of the greatest-support deletion lemma only uses the greatest-support hypothesis within the upper layer. Its i-boundary contains v; the seven-corner mate-fill rule and AM middle-square convexity make the boundary order-convex and upward closed within that layer. Full square filling then makes it convex. Pair viability is global: for any upper vertex y with y_j=0, a witness t with i=j=0 yields a boundary crossing on a shortest path from y to t preserving j=0. Thus the boundary realizes all coordinate values of the upper layer and is the whole layer. The lower layer inherits AM, NoBad and pair viability by deleting i from witnesses.

**Cover theorem.** Let v_1,...,v_m be actual supports covering F in the inclusion sense: each actual x is contained in at least one v_i. Suppose they admit a running-intersection leaf order: a last leaf v has a remaining neighbor w such that for every other remaining support u, v intersect u is contained in w, and deleting v leaves another such order, ending in one support. Then the empty support is actual. This includes every family whose maximal-support hypergraph admits a join tree (connected subtrees for each coordinate), and in particular any family with at most two inclusion-maximal supports.

Proof: peel a leaf v with neighbor w. If v is contained in w it is redundant, drop it. Otherwise take a first step from v toward w. An addition would produce an actual support containing v and one new bit; by coverage this support lies under another u, and the leaf condition would imply v subset w, impossible. Therefore the first step deletes i in v minus w. The leaf condition makes i private to v in the cover. Every actual upper i-vertex is covered by v, and v-i is actual by the first step. The local theorem permits global deletion of i. Restrict to i=0, replace v by v-i, and retain every other cover member, which omits i. All hypotheses and the leaf condition persist. Repeating strictly decreases |v| until v subset w. Drop it and induct on the leaf order, using the greatest-support theorem for the last support. A join tree has exactly the required leaf condition since every coordinate occurring at a leaf and any other node must occur along their path, in particular at its neighbor.

Consequently any remaining counterexample has at least three maximal supports and no running-intersection cover by actual supports. Moreover, in any minimum-dimensional counterexample, for every actual downward edge v,v-i there is an actual x containing i and some coordinate outside v. Otherwise the local theorem gives a globally deletable direction and the lower layer is a counterexample in smaller dimension.

[MedicoMaxima7.lean](../sims/MedicoMaxima7.lean), blob 6930a01abae3601f48fe3776de5f79c3e8a84a22, proves the local deletion theorem, peel_leaf, the full running_intersection_present theorem and two_maxima_present. Four named axiom reports PASS on Lean 4.36.0-rc2 b35cb10, only propext, Classical.choice, Quot.sound. It imports the exact checked greatest-support file 716c699305fe153a144dafd067470d8b77f253da. The inductive RunningIntersection predicate is the explicit finite leaf order, and Cover requires all cover supports to be actual and dominate every actual support. The join-tree implication and finite existence of inclusion-maximal supports are elementary analytic bridges.

Reproduce from sims:
```sh
LEAN_PATH=. lean -o MedicoTop7.olean MedicoTop7.lean
LEAN_PATH=. lean MedicoMaxima7.lean
```

## 2. Arbitrary-dimensional co-rank at most three excluded

Write d for the coordinate dimension and k for the minimum actual support size. We prove that any counterexample has 3 <= k <= d-4. The lower bound is the previous [rank-two exclusion](rank-two-exclusion-agent7.md); the new upper bound is independent of d.

Suppose some counterexample has k >= d-3, and choose one of minimum dimension among counterexamples satisfying that co-rank bound. Projection dropping one coordinate is AM: shortest paths project to shortest paths after deleting stationary steps. The projected i-boundary for any surviving coordinate i is exactly the projection of the original i-boundary. Indeed two projected mates have lifts differing in i and possibly the dropped coordinate, and a shortest path between the lifts has an i-edge projecting to the desired pair. Thus each boundary remains isometric. Pair viability also projects, and zero remains absent because k>=3. The projected minimum support size is at least k-1 >= (d-1)-3. If NoBad persisted, this would be a smaller counterexample in the same co-rank class.

Thus every coordinate contraction creates a bad puncture. Use the exact [one-coordinate lift classification](oriented-lift-transfer-agent7.md), checked in Lean 5a5bfc1fb22e5c0d08018418fd44102d2689f97b: a strong missing corner cannot lift to an AM NoBad family; a weak one lifts only to the two 10-vertex patterns, up to renaming. In each pattern the four free coordinates contain an actual weight-one support and the full four-one support. The fixed context outside these four has d-4 coordinates. Since k>=d-3, the weight-one corner forces at least d-4 fixed ones, hence all context bits are one. The full four-one corner is now the full d-one support of F. The greatest-support theorem contradicts zero absence.

This proof is analytic, using the previously kernel-checked finite classification and the new kernel-checked greatest-support theorem. It does not depend on dimension-eight computations. In dimension nine, ranks six and seven are therefore excluded analytically as well.

For a minimum-dimensional counterexample in the co-rank-at-most-four class (if one exists), the same projection argument and the preceding proof force exactly one fixed zero outside every four-coordinate exceptional lift. Thus for every deleted coordinate t there is an actual coatom D minus {r}, with r outside those four directions (r != t). There are at least two distinct actual coatoms. This is a useful necessary restriction for the next co-rank class, not its resolution.

## 3. Refined dimension-nine CNF: exact necessary constraints

[Generator](../sims/medico_refined9_checked.py) blob 64afcca00f6ae9c58e5185d82d9aa53aa3d67759, [Lean DIMACS/LRAT checker](../sims/CheckMedicoLRAT7.lean) blob 399b9434254ad062eab9bfeaf4b5e8f3563284a9.

The dimension-eight result is already [certified](puncture-dimension8-guards-agent7.md); lower dimensions follow by padding. For d=9 we may therefore impose the following necessary clauses on a counterexample. Every valid counterexample extends to a satisfying assignment of the encoding (for symmetry mode, after a coordinate permutation). The extra reduction is analytic; do not describe it as a new end-to-end Lean CNF formalization.

- Base membership V(x), minimum weight k and normalized actual S=(1<<k)-1. Every unordered distinct coordinate pair has a zero witness (unary follows for d>=2). H_i(x) iff both x and x+i actual, x_i=0. First-step clauses for F and H_i exclude no valid family; endpoints forbidden by rank can be skipped. Seven-corner clauses are imposed for every free triple and missing free weight 0 or 1.
- E[A,B] iff no actual support contains A and omits B (disjoint A,B). Its exact recursion on an unfixed bit b is E[A,B]=E[A+b,B] AND E[A,B+b]; at a full fixing it equals NOT V(A). Every proper face missing its oriented zero A either is empty or fails some pair among its free bits, by the dimension-eight theorem. This gives V(A) OR the disjunction of E[A,B+a+b]. Fixed-coordinate restrictions inherit AM and NoBad; empty faces satisfy every absence.
- Relative meet: if x,y actual and some actual z subset m=x intersect y, restrict z to one. Its actual projected zero and NoBad imply meet closure by the present-root theorem, giving m actual. Also if b outside x union y and an actual z contains b and lies within m+b, fix z-b to one and use oriented layer transfer across b: the upper layer has projected zero, lower contains x,y, so their meet is actual. Encode both implications using the exact E variables.
- Upper boundary order-convexity: for comparable lower labels x subset z subset y, if both x,y in H_i and z+i actual, H_i(z) follows. This is also the new middle-square theorem applied to the upper layer and boundary.
- First deletion guards at S: each single-deletion layer (fix S-i to one and i to zero) is either empty or has a unique nonempty least outside guard g also in the upper layer, by oriented layer transfer. A shortest path from S to any actual x omitting some S-bit first deletes a direction i omitted by x, at a context contained in x. Thus x contains an active guard of an omitted i. Explicit selectors enforce the least guards and their cover.
- Upper-top option (default): every actual v,v-i needs an upper i-witness outside v, by Section 1 and lower-dimensional exclusion. The disjunction of NOT E[{i,c},empty] over c outside v is exactly that existence.
- Lift option (default): projecting any coordinate gives smaller dimension, AM, pair viability, and no zero (k>=3), hence a bad puncture. The exact lift classification rules out strong and requires one of the two weak 10-vertex patterns. Select a free ordered triple (a,b,c) and a context with at least k-1 ones; the selected face has exactly the prescribed memberships. Include both choices of the forced b by ordered permutations. Every contraction must have a selector.
- Optional symmetry mode: choose the lexicographically least membership vector under permutations fixing S. For each adjacent swap within S or its complement, enforce no first differing smaller label has V(x)=1,V(swap x)=0. Prefix-equality implications suffice for this one-sided lex bound. Minimum and maximum selectors are exact by the first-step property (any strictly smaller/larger actual support yields an immediate downward/upward neighbor). Sequential threshold variables impose at least four minima and three maxima by the preceding two manuscripts. A clean pair containing S must have its union actual or another minimum inside its union. A triple containing S with all three private parts nonempty must contain a fourth minimum inside its union, by the clean-private-triple theorem.

## 4. Actual certificate results

CaDiCaL 2.1.2 bundled with Lean 4.36.0-rc2. For k=5,6,7, the default generator (upper-top on, symmetry off) returned UNSAT (exit 20) and each concrete textual LRAT certificate passed the executable Lean Std checker:

| k | Variables | Clauses | LRAT actions | Result |
|---|---:|---:|---:|---|
| 5 | 40,723 | 562,915 | 210,642 | VERIFIED |
| 6 | 25,571 | 184,875 | 65,585 | VERIFIED |
| 7 | 22,527 | 107,323 | 4,703 | VERIFIED |

Exact SHA-256 pairs (CNF then LRAT):
- k=5: babbe11e4fe62a4f83b5ab74ca2d734e34b9bac0f0e8da33eb4c0f2d12960247; 5a3f6553749560a6c5ac533979f9445097138527f23f8bded1f84d14ea56bd26.
- k=6: 253d6b57f462023bef23f6f0b86566c375cc19a98a08384001cfdf9662e95bc9; 7ed79a392dd1f83cc26c9408f4609b52fd8644e9214a9d7f0de34ba3ccd485aa.
- k=7: ffbb805a21daaadb98892043ca5b2909cd7385ed840203c4a9fd2db7d080aebb; e5ff478f571476c8dd0b5e2e40d05eef6e929548c82d68d67d6f337c03200cc5.

Reproduce in a temporary working directory (use the exact source pins above):
```sh
for k in 5 6 7; do
  python3 medico_refined9_checked.py 9 "$k" "rank$k.cnf"
  cadical --lrat --no-binary -n "rank$k.cnf" "rank$k.lrat"
  # CaDiCaL's UNSAT exit status is 20, not shell success 0.
  lean --run CheckMedicoLRAT7.lean "rank$k.cnf" "rank$k.lrat"
done
```
The Lean reader accepts the generator's exact one-clause-per-line DIMACS, checks variable bounds, terminators and clause count, maps signed 1-based literals to zero-based CNF variables preserving clause order, and calls Std LRAT.check. Its named checked_unsat theorem invokes Std LRAT.check_sound with standard axioms only. Concrete large checks are executable, not entirely kernel reduction; no claim that the Python generation or parser-to-math bridge is kernel checked. Raw certificates are reproducible and not committed as large files.

For ranks 3 and 4, the initial stronger-guard search with upper-top and symmetry off had respectively 101,315 variables/2,316,514 clauses and 71,011/1,372,492; both returned UNKNOWN at approximately 1,500 seconds, no proof accepted. A second search with upper-top and symmetry/minmax on has 106,347/2,380,555 and 75,140/1,416,409 respectively. Results are not yet claimed. Therefore dimension nine is unresolved: the only remaining rank strata are 3 and 4. No inference from elapsed search time or partial proof traces.

Status: author-level rigorous partial results, with the stated Lean checks. Independent nonauthor review and external priority pending; no new original-problem count.
