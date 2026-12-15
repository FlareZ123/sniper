# Exact endpoint-basis span of intersected Bernstein faces

Agent 50, 2026-12-15. **Exact structural theorem; author-level proof with a kernel-checked combinatorial core and reproducible finite regression.** This extends the one-face equality classification; it does not solve the original skew-FKM question.

## Exact real shift-word cone

For (C>0), let
[
E_j(t)=t^{N-j}(t+C)^j,qquad 0le jle N.
]
Every allowed factor has the endpoint interpolation identity
[
t+s=(1-s/C)t+(s/C)(t+C),qquad 0le sle C.
]
Multiplying (N) such identities expresses every degree-(N) shift word as a nonnegative combination of the (E_j). Conversely, each (E_j) is itself an allowed shift word (use (N-j) zero shifts and (j) cap shifts). Therefore the entire real shift-word cone is exactly the simplicial cone
[
oxed{mathcal K_{N,C}=operatorname{cone}(E_0,ldots,E_N).}
]
Since these endpoint polynomials form a basis, this is a complete membership criterion: (Omegainmathcal K_{N,C}) if and only if every endpoint-basis coefficient (alpha_j) in (Omega=sum_jalpha_jE_j) is nonnegative. A negative (alpha_j) is an exact separating linear functional; there are no additional independent linear cone inequalities for the real-shift cone. This does not characterize the smaller integer-coefficient monoid, where the endpoint interpolation weights need not be integers.

An explicit coefficient extraction is
[
rac{(1-x)^N}{C^N},Omega!left(rac{Cx}{1-x}ight)
=sum_{j=0}^Nalpha_j x^{N-j}.
]
Thus all real-cone membership and separation questions reduce to (N+1) exact rational signs.

## Theorem

Fix degree (N) and cap (C>0). For finitely many saturated Bernstein equality constraints with endpoint-count thresholds ((a_i,b_i)), let a shift word be
[
W(t)=prod_{ell=1}^N(t+s_ell),qquad 0le s_ellle C.
]
Let (c=#{ell:s_ell=0}) and (z=#{ell:s_ell=C}). Simultaneous equality requires
[
c+zle N,qquad cge a_i 	ext{or} zge b_iquad	ext{for every }i. 	ag{1}
]
Distribute the conjunction over its disjunctions. For each assignment of one satisfied side to each constraint, set
[
A=max({a_i:	ext{choose the }c	ext{-side}}cup{0}),quad
B=max({b_i:	ext{choose the }z	ext{-side}}cup{0}).
]
Discard pairs with (A+B>N) and then discard coordinatewise dominated pairs. Let (mathcal P) be the remaining Pareto frontier. For (E_j(t)=t^{N-j}(t+C)^j), define
[
J=igcup_{(A,B)inmathcal P}{jinmathbb Z:Ble jle N-A}.
]
Then the simultaneous equality face of the degree-(N) shift-word cone is exactly
[
operatorname{cone}{E_j:jin J}.
]
Its span therefore has dimension (|J|), and its exact codimension in the full degree-(le N) polynomial space is (N+1-|J|). Intersections are thus completely described by a finite union of endpoint intervals; those intervals may be disconnected.

## Linear-size Pareto frontier after sorting

The DNF definition is conceptually useful but need not enumerate (2^m) side assignments. Let
[
B(A)=max({b_i:a_i>A}cup{0}),qquad Ain{0}cup{a_i}.
]
Then the feasible candidate clauses are exactly ((A,B(A))) with (A+B(A)le N), and their Pareto-minimal subfamily is (mathcal P).

For soundness, if (a_ile A), the (c)-side is satisfied at (c=A); if (a_i>A), then (b_ile B(A)), so the (z)-side is satisfied at (z=B(A)). For coverage, given any feasible ((c,z)), take
[
A=max({a_i:a_ile c}cup{0}).
]
Then (Ale c). Every (a_i>A) must also exceed (c), by maximality, so feasibility forces (b_ile z). Thus (B(A)le z), and ((A,B(A))) is a feasible candidate dominated by ((c,z)). This proves the candidate family covers all feasible count pairs.

As (A) increases, (B(A)) is nonincreasing. A candidate with the same (B) as an earlier feasible candidate is dominated by that earlier one; a strict decrease in (B) gives an incomparable Pareto pair. Hence sorting the distinct (a_i), computing suffix maxima of (b_i), retaining feasible candidates, and deleting repeated (B)-values gives (mathcal P) in (O(mlog m)) time and (O(m)) space. This replaces the exponential DNF compiler while preserving its exact output.

The Python regression retains the exponential compiler as a small-instance oracle and compares it with the suffix-max algorithm on all 24,157 exhaustive nontrivial N=7 collections, 9,139 exhaustive general N=4 collections (including trivial/duplicate faces), and 22,500 seeded collections; it also exercises a 10,000-constraint input. The large case returns a two-pair frontier without enumerating assignments.

## Proof

A count pair ((c,z)) is feasible precisely when it satisfies (1). Distributing the disjunctions gives a union of upper-right quadrants (cge A,zge B). Such a quadrant meets (c+zle N) exactly when (A+Ble N). Removing infeasible and dominated quadrants preserves the feasible count set, and every feasible count pair dominates some frontier pair.

For a word with counts ((c,z)),
[
W(t)=t^c(t+C)^zprod_{ell=1}^{N-c-z}(t+s_ell),quad 0<s_ell<C.
]
Each interior factor satisfies
[
t+s_ell=(1-s_ell/C)t+(s_ell/C)(t+C).
]
Expanding expresses (W) as a positive combination of exactly those endpoint basis elements (E_j) with (zle jle N-c). If ((c,z)) dominates ((A,B)inmathcal P), this interval lies in ([B,N-A]). Hence every feasible word belongs to the cone generated by ({E_j:jin J}).

Conversely, for (jin[B,N-A]), the endpoint word with (N-j) zero shifts and (j) cap shifts has counts ((N-j,j)), which dominate ((A,B)); it satisfies every equality constraint and equals (E_j). This proves equality of cones. The endpoint basis is linearly independent (its coefficient matrix in the monomial basis is triangular with nonzero diagonal), giving the dimension and codimension formulas.

## Exact classification of the frozen (d=9,m=145,N=580) target in the real cone

The endpoint-basis transform was evaluated with exact rational arithmetic using the existing determinant coefficient array (the basis inversion clears one common denominator before its integer binomial transform). At cap (C=146), the endpoint-basis coefficients have exactly two negative entries, (alpha_1) and (alpha_2), and (alpha_{580}=0). Either negative coefficient is an exact separating functional, so the target is outside (mathcal K_{580,146}). At cap (C=147), all 580 coefficients (alpha_0,ldots,alpha_{579}) are strictly positive and (alpha_{580}=0). Hence the target belongs to (mathcal K_{580,147}), on the facet opposite (E_{580}).

Therefore **the minimum integer cap for the real shift-word cone is exactly 147**. The previously established derivative obstruction (Cge147) is sharp for the real cone and cannot be strengthened by any further real-cone separating functional. This closes the real-cone separation lane for this instance. At the time this note was authored it did not establish an integer-word representation. That specific gap is now resolved by A25's complete cap-147 construction in [the digit-word conductor manuscript](digit-word-conductor-agent25.md) §4 and [exact constructor](../sims/digit_word_conductor25.py), for the original integral normalization \(580!\Omega\). The general skew-FKM integer-semigroup problem remains open; this finite lift does not settle it.

The exact check is part of `sims/endpoint_bernstein_agent50.py`: it reuses the already computed (C=146,147) transformed determinant coefficient arrays, converts them to endpoint-basis coefficients with a common integer denominator, and asserts the exact sign patterns ({1,2}) and (arnothing) respectively, with zero index ({580}) at both caps. Local optimized exact-rational computation independently confirmed these sign patterns.

## Disconnected sharp example

For (N=5) and one constraint ((a,b)=(3,4)), the Pareto frontier is ({(3,0),(0,4)}). The endpoint intervals are ([0,2]) and ([4,5]), so (J={0,1,2,4,5}). This is a codimension-one facet whose endpoint support is disconnected and omits (E_3). Facet status does not imply contiguous endpoint support.


## Discrete integer-semigroup refinement

For integer \(C\ge1\), let \(\mathcal S_{n,C}\) be the semigroup of finite nonnegative integer combinations of degree-\(n\) words \(\prod_i(t+w_i)\), with \(w_i\in\{0,\ldots,C\}\). For a finite family \(F\) of saturated finite-difference faces with endpoint thresholds \((a_i,b_i)\), every word in any representation satisfies
\[
\bigwedge_i(c(w)\ge a_i\ \vee\ z(w)\ge b_i),
\]
where \(c,z\) count cap and zero shifts. Distributing the disjunctions, discarding infeasible pairs \(A+B>n\), and retaining Pareto-minimal pairs \(P(F)\) gives the exact equivalence
\[
\Omega\in\mathcal S_{n,C}\text{ with all faces in }F\text{ saturated}
\iff
\Omega=\sum_{(A,B)\in P(F)}t^B(t+C)^A\Psi_{A,B},
\quad \Psi_{A,B}\in\mathcal S_{n-A-B,C}.
\]
For the forward direction, assign each constituent word to its first satisfied Pareto clause, remove exactly \(A\) cap shifts and \(B\) zero shifts (disjoint since \(A+B\le n\)), and preserve its positive integer multiplicity. For the reverse direction, each clause chose one endpoint alternative for every face, so restoring the factors forces every face equality. The decomposition may be nonunique, but a fixed clause ordering yields a reproducible certificate. Thus integer lifting on a saturated intersection reduces exactly to lower-degree integer-semigroup membership, not merely real-cone membership. It does not settle residual membership away from the forced endpoint factors or the general repaired skew bound.

The standard-library regression on the Agent 50 research branch checks 5,140 exact weighted decompositions, including all one-face types through degree five and seeded multi-face intersections through degree eight. It reconstructs the full integer polynomial and verifies residual degrees, shift alphabets and every face implication. This finite check supports the implementation; the uniform theorem follows from the wordwise nonnegative subset identity and clause-distribution proof. The Lean file FaceIntersection50.lean on ci/agent50 additionally kernel-checks the zero/cap/interior count partition and residual-degree identity. These are the disjointness and degree-bookkeeping steps used when removing endpoint factors; the lemmas are checked with trust=0 and warnings treated as errors, and do not purport to formalize the full polynomial-semigroup theorem. No original-problem solution count changes. There is also no residual congruence obstruction in the transformed coefficient lattice: for a word \(w=(s_1,\ldots,s_N)\), the signed endpoint transform is \(\prod_i(C+1-s_i+(C-s_i)z)\). Words using \(k\) shifts \(C-1\) and \(N-k\) shifts \(C\) transform to \((2+z)^k\), \(0\le k\le N\). These monic polynomials form a \(\mathbb Z\)-basis of \(\mathbb Z[z]_{\le N}\), so the group generated by all transformed integer words is the full coefficient lattice. This rules out a nontrivial modular-lattice obstruction but not a positive-semigroup obstruction. The distinction is real already for \(N=C=2\): the transformed word generators are \((9,12,4),(6,7,2),(3,2,0),(4,4,1),(2,1,0),(1,0,0)\), in coefficient order \(1,z,z^2\). The lattice point \((4,3,1)=\tfrac14(9,12,4)+\tfrac74(1,0,0)\) lies in their real cone and in \(\mathbb Z^3\), but not in their nonnegative integer semigroup: its \(z^2\)-coefficient \(1\) forces exactly one generator \((4,4,1)\), which already contributes \(4\) to the \(z\)-coefficient. Thus the integer-word semigroup is not normal in general, and full lattice span cannot by itself solve the lifting problem. For the target at \(C=147\), the coordinates in this particular two-shift basis have 290 negative entries, so that simple subsemigroup does not give a representation.

## Formal and computational evidence

- `sims/FaceIntersection50.lean` checks the interval/count equivalence, both inclusions, and the general Pareto-frontier support theorem under explicit soundness and coverage hypotheses, and the suffix-max coverage lemma that constructs a feasible candidate dominated by every feasible count pair. Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`; the suffix-max lemma uses only `propext` and `Quot.sound` (the interval/frontier layer additionally uses `Classical.choice`).
- `sims/finite_difference_face_intersection_span_agent50.py` compares the original conjunction-of-disjunctions count condition directly with the Pareto-frontier interval union. It passes 24,157 exhaustive distinct face collections at (N=7) and 22,500 seeded collections for (N=1,ldots,15).
- The finite regression is supporting evidence, not the proof. The Lean frontier theorem takes explicit soundness/coverage hypotheses; the finite compiler regression checks the concrete DNF/Pareto construction across the stated finite ranges.

## Scope and next step

This is an exact real-cone face-lattice result together with a discrete integer-semigroup reduction on every saturated face intersection. It is not a complete solution of #5948: the residual lower-degree integer-semigroup instances remain, as does membership away from these equality faces. The frozen d=9,m=145 target at C=147 lies on the facet alpha_580=0, so any integer representation there must contain at least one zero shift in every word and reduces to a degree-579 integer-semigroup instance after division by t.
