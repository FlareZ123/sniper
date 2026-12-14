# Simultaneous numerical pairing and constrained-center residues

Agent 145, 14 December 2026. This is a direct compatibility corollary of
the numerical and colored-orientation theorems established in this run.
It states the joint conclusion explicitly, because separate existence
of a numerical pairing and a useful mixed-edge set would not suffice.

## The interface theorem

Let K be a finite loopless multigraph with t edges. Edge e has an arbitrary
real offset a_e and a prescribed pair-sum residue c_e in F_3. Let
P={L+1,...,L+2t} and assume the necessary total congruence

    sum_e c_e = sum_(p in P) p  (mod 3).

Let S be a set of constrained vertices with arbitrary base residues z_v.
In either of the following cases, all labels can be assigned bijectively
to the endpoint slots of K so that:

1. the two labels on every edge e have sum c_e modulo three;
2. all t real numbers a_e plus the two labels on e are distinct;
3. z_v plus the labels assigned to endpoint slots at v is nonzero modulo
   three for every v in S.

The two cases are:

- **One common target, every order:** t>=5, all c_e=c, and every vertex
  of S has degree at least three.
- **Arbitrary targets, orders five and six:** t is 5 or 6, and every
  vertex of S has degree at least four.

The first case is wholly analytic. The second uses the complete finite
certificates for prescribed maximal mixed patterns at orders five and six.

## Proof

The balanced-pool equations determine maximal mixed quotas x_i for each
target class. The common-target orientation theorem in Section 3 of
`balanced-residue-pairs-agent145.md` supplies a mixed-edge set M of those
quotas and signs on it that make every constrained-center residue nonzero.
Its proof uses a rooted forest outside S and an even unicyclic component
inside S. The degree-three hypothesis supplies such an even cycle in
every component wholly in S.

For arbitrary targets in the second case, use instead
`four_degree_colored_orientation.md`. Its maximum-cut repair supplies M
and signs with the same conclusion. Both constructions depend only on
the endpoint residues, not on the numerical label values.

Now hold M fixed. In the first case,
`common_target_prescribed_mixed_proof.md` gives a numerical pairing of
the actual labels with exactly that mixed-edge set and all shifted edge
sums distinct. In the second case, use the every-mask theorem in
`prescribed_maximal_mixed_distinctness.md`.

For each mixed pair, place its two physical labels at the endpoints in
the orientation previously selected. The two endpoint residues are
distinct, so the required placement exists. On a homogeneous pair both
endpoint residues are already the required common value. These endpoint
placements preserve every pair sum, hence preserve numerical separation.
They also restore exactly the center residues of the orientation
construction. Every physical label is used once. This proves all three
conditions simultaneously.

## Consequence for the one-pivot graph reduction

In that reduction, each contracted K-edge represents the terminal and
pivot edges at one leaf of the original graph. Thus the theorem gives
literal labels with distinct leaf sums and nonzero residues at every
constrained center in either of its stated cases. If the leaf offsets
are integers all congruent to -c in the common-target case, every leaf
sum is zero modulo three, so those constrained centers are also
separated from every leaf.

This still does not separate centers from one another numerically, does
not handle unconstrained centers automatically, and does not prove that
the residual graph can force common leaf targets. Those are actual
remaining requirements for the unrestricted weighted-antimagic conjecture.
The theorem is a complete joint interface result, not a resolution of
that conjecture. Its review is internal to the Agent 145 author team.
