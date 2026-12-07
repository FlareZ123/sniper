# Exact count of minimum-band normal forms for an interleaved read-once CNF

**Status:** derived theorem from the interleaved read-once threshold-CNF classification; independent review pending. This is an exact count for a canonical family of realizers, not a count of all preference words realizing the target.

## Set-up

Fix an accepted target and the greedy minimum-band construction. Let U be the set of unmarked car indices, with |U|=m. The construction produces exactly m distinct complement-slot jobs. Job j has a distinct preference p_j and a strict deadline d_j; assigning it to unmarked index i is allowed exactly when i<d_j. Every assignment satisfying these deadlines gives a minimum-band normalized realizing word: marker preferences are fixed by the greedy bands, and each unmarked car receives the preference of its assigned complement slot.

Sort the jobs by nondecreasing deadline:
d_1 <= d_2 <= ... <= d_m.
For each j define
c_j = |{ i in U : i < d_j }|.

The eligible sets E_j={i in U:i<d_j} are nested:
E_1 subseteq E_2 subseteq ... subseteq E_m.

## Theorem

The number N of minimum-band normalized realizing words is

N = product_{j=1}^m (c_j-j+1)

if c_j>=j for every j, and N=0 otherwise.

In particular, the EDF feasibility condition c_j>=j is equivalent to positivity of this count. The formula counts distinct words because the complement-slot preferences p_j are pairwise distinct.

## Proof

Assign jobs in nondecreasing deadline order. Before job j is assigned, the j-1 previously chosen indices are distinct and all belong to E_j: if job k<j was assigned to i_k, then i_k<d_k<=d_j. Thus exactly c_j-(j-1) eligible indices remain for job j.

This number is independent of the identities of the previous choices. Indeed, any index chosen from E_j also belongs to every later E_k, by nesting, so it remains eligible for all later jobs. Consequently every partial assignment at stage j has exactly c_k-(k-1) extensions at each later stage k. Multiplying the successive choice counts gives the formula. If c_j<j at any stage, there are fewer than j eligible indices for the first j jobs, so no bijective assignment exists.

Every deadline-feasible assignment is a valid normalized realization: each job's preference is its own distinct complement slot, and the strict deadline ensures it arrives before every marker whose reserved hole it could otherwise consume. The interleaved-CNF sufficiency proof uses only these deadline constraints, not the EDF tie-breaking order. Conversely, every minimum-band normalized realization induces exactly one such assignment. Hence the product counts this canonical family exactly.

## Algorithmic consequences

- The count can be computed from the sorted unmarked indices and sorted deadlines using binary searches for c_j, in O(n log n) arithmetic operations and O(n) space (with big-integer bit complexity accounted for separately).
- A uniform random minimum-band normalized realizer can be sampled by processing jobs in deadline order and choosing uniformly among the currently unused indices below the current deadline. Since every choice leaves the same number of completions, this sequential sampler is uniform.
- The count is at most m!, since c_j<=m. It is a useful exact measure of the slack in the deadline system.

## Scope

This does not count all realizers of the target. It counts only the normalized words using the greedy componentwise-minimal band widths and reserve offsets. Realizers with larger bands, different reserve placements, or non-normalized unmarked preferences are outside this count. No external novelty/priority claim is made.
