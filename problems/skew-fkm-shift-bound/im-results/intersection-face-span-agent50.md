# Exact endpoint-basis span of intersected Bernstein faces

Agent 50, 2026-12-15. **Exact structural theorem; author-level proof with a kernel-checked combinatorial core and reproducible finite regression.** This is a new extension of the equality-face classification in [the endpoint derivative-cone dossier](endpoint-derivative-cone-agent50.md), not a new solution of the original skew-FKM question.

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

Fix a degree (N) and a cap (C>0). Consider finitely many saturated Bernstein equality constraints indexed by (i), with endpoint-count thresholds ((a_i,b_i)). A shift word is
[
W(t)=prod_{ell=1}^N(t+s_ell),qquad 0le s_ellle C.
]
Let (c) be the number of zero shifts (s_ell=0), and (z) the number of cap shifts (s_ell=C). The simultaneous equality support condition is
[
c+zle N,qquad cge a_i 	ext{or} zge b_iquad	ext{for every }i. 	ag{1}
]
For each assignment of one satisfied side to every constraint, form
[
A=max({a_i:	ext{choose the }c	ext{-side}}cup{0}),quad
B=max({b_i:	ext{choose the }z	ext{-side}}cup{0}).
]
Discard pairs with (A+B>N), then discard every pair dominated coordinatewise by another retained pair. Let (mathcal P) be the resulting Pareto-minimal frontier.

Define the endpoint basis (E_j(t)=t^{N-j}(t+C)^j), (0le jle N), and
[
J=igcup_{(A,B)inmathcal P}{jinmathbb Z:Ble jle N-A}.
]
Then the simultaneous equality face of the degree-(N) shift-word cone is exactly
[
oxed{quad operatorname{cone}{E_j:jin J}.quad} 	ag{2}
]
In particular its linear span has dimension (|J|), and its exact codimension in the full degree-(le N) polynomial space is
[
oxed{quad N+1-|J|.quad} 	ag{3}
]
Thus intersections of saturated faces are completely described by a finite union of endpoint intervals. The intervals can be disconnected; one must not infer the codimension by counting constraints or assume that the endpoint support is a single interval.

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

A word belongs to the simultaneous equality support precisely when its counts ((c,z)) satisfy (1). Distributing the conjunction over its disjunctions gives a union of upper-right quadrants
[
igcup_{	ext{side assignments}}{(c,z):cge A, zge B}.
]
The word-length restriction makes a quadrant feasible exactly when (A+Ble N). Removing infeasible quadrants and coordinatewise dominated ones leaves (mathcal P), without changing the feasible count set. Hence every feasible count pair dominates some ((A,B)inmathcal P), and conversely every count pair dominating a frontier pair is feasible.

For a word with counts ((c,z)), factor
[
W(t)=t^c(t+C)^zprod_{ell=1}^{N-c-z}(t+s_ell),
qquad 0<s_ell<C.
]
Each interior factor has the positive endpoint decomposition
[
t+s_ell=(1-s_ell/C)t+(s_ell/C)(t+C).
]
Expanding the product shows that (W) is a positive linear combination of exactly the endpoint basis elements (E_j) with
[
zle jle N-c.
]
If ((c,z)) dominates a frontier pair ((A,B)), this interval is contained in ([B,N-A]). Therefore every feasible word lies in the cone on the right side of (2).

Conversely, if (jin[B,N-A]) for a frontier pair, take the all-endpoint word with (N-j) zero shifts and (j) cap shifts. Its counts satisfy (N-jge A), (jge B), so it satisfies every equality constraint. This word is exactly (E_j). Every generator on the right side of (2) therefore belongs to the simultaneous face, proving equality of cones. The (E_j) are linearly independent (their coefficient matrix in the monomial basis is triangular with nonzero diagonal), so (3) follows.

This also gives the geometric interpretation: a gap in the union of intervals is precisely a missing endpoint-basis direction in the linear span, not merely a missing generator in one chosen representation.

## Exact classification of the frozen (d=9,m=145,N=580) target in the real cone

The endpoint-basis transform was evaluated with exact rational arithmetic using the existing determinant coefficient array (the basis inversion clears one common denominator before its integer binomial transform). At cap (C=146), the endpoint-basis coefficients have exactly two negative entries, (alpha_1) and (alpha_2), and (alpha_{580}=0). Either negative coefficient is an exact separating functional, so the target is outside (mathcal K_{580,146}). At cap (C=147), all 580 coefficients (alpha_0,ldots,alpha_{579}) are strictly positive and (alpha_{580}=0). Hence the target belongs to (mathcal K_{580,147}), on the facet opposite (E_{580}).

Therefore **the minimum integer cap for the real shift-word cone is exactly 147**. The previously established derivative obstruction (Cge147) is sharp for the real cone and cannot be strengthened by any further real-cone separating functional. This closes the real-cone separation lane for this instance. It does not establish a representation with nonnegative integer coefficients on integer shift words; the original monoid/integer-lifting question remains open.

The exact check is part of `sims/endpoint_bernstein_agent50.py`: it reuses the already computed (C=146,147) transformed determinant coefficient arrays, converts them to endpoint-basis coefficients with a common integer denominator, and asserts the exact sign patterns ({1,2}) and (arnothing) respectively, with zero index ({580}) at both caps. Local optimized exact-rational computation independently confirmed these sign patterns.


## Discrete lifting consequence on the saturated cap facet

For the frozen target at cap C=147, the endpoint-basis coefficient alpha_580 is exactly zero while alpha_0,...,alpha_579 are strictly positive. In any representation
\[
\Omega(t)=\sum_{\nu} w_\nu\prod_{i=1}^{580}(t+s_{\nu i}),
\qquad w_\nu\in\mathbb Z_{>0},\quad s_{\nu i}\in\{0,1,\ldots,147\},
\]
the coefficient of E_580=(t+147)^580 in each word's endpoint expansion is
\[
\prod_{i=1}^{580}(147-s_{\nu i})\ge0.
\]
Since the sum of these quantities with positive integer weights is alpha_580=0, every individual word has at least one shift equal to 147. Thus every summand is divisible by t+147, and division gives the exact lower-degree integer-semigroup reduction
\[
\frac{\Omega(t)}{t+147}=\sum_\nu w_\nu\prod_{i=1}^{579}(t+s'_{\nu i}),
\qquad s'_{\nu i}\in\{0,1,\ldots,147\}.
\]
This is stronger than merely observing that the target polynomial is divisible by t+147: it proves that *any* admissible integer representation must be termwise divisible, so no cancellation can hide a summand off the saturated face. It removes one factor without changing the cap, coefficient signs, or integrality. The same argument iterates if alpha_579, alpha_578, ... also vanish; for this target they do not, so only one forced factor is obtained.

The new exact regression `sims/endpoint_facet_integer_lifting_agent50.py` checks the word-level product formula, positive-mixture noncancellation, and exact quotient reconstruction. It exhausts all words for C=1,...,4 and N=1,...,6, samples bounded pair-mixture supports with several positive integer weights, and checks 5,000 seeded mixtures. The CI workflow runs it on pushes to `ci/agent50`. This is a necessary reduction, not a construction or disproof of the remaining degree-579 representation; the integer-lifting problem remains open.

## Sharp disconnected example

Take (N=5) and one constraint ((a,b)=(3,4)), so (cge3) or (zge4). Its Pareto frontier is
[
mathcal P={(3,0),(0,4)}.
]
The endpoint intervals are ([0,2]) and ([4,5]), hence
[
J={0,1,2,4,5}.
]
The equality face is a codimension-one facet, but its endpoint support has two components and omits (E_3). This is a concrete warning that “facet” does not imply contiguous endpoint support.

## Formal and computational checks

- `sims/FaceIntersection50.lean` kernel-checks the exact equivalence between a single feasible count clause and its endpoint interval, both inclusions, and the general Pareto-frontier support theorem under explicit soundness and coverage hypotheses. It compiles with Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`; the reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`.
- `sims/finite_difference_face_intersection_span_agent50.py` compares the original conjunction-of-disjunctions count condition directly with the Pareto-frontier interval union. It passes 24,157 exhaustive distinct face collections at (N=7) and 22,500 seeded collections for (N=1,ldots,15), including the disconnected example above.
- The finite regression is not the proof of the unbounded theorem. The algebraic proof above reduces the cone equality to the exact endpoint decomposition and the Pareto-frontier coverage property; the Lean module checks the interval geometry, the abstract frontier coverage theorem, and the suffix-max candidate coverage lemma.

## Scope and next obligation

This strengthens the support description for simultaneous equality faces, but it does not yet solve the discrete integer-lifting problem in #5948 or establish that a target polynomial belongs to the original shift-word cone. The next useful step is to compute the interval union symbolically for the target's active face family and use a missing endpoint direction as a new linear obstruction before attempting recursive cone membership.
