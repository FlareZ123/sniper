# Rank-seven width-eight: exact top-fiber constraints

Status: a new necessary reduction; not a nonexistence proof.

## Setting

The target is the binary almost-uniform q-matroid (AU_{3,7}(2,X)), with a distinguished 3-space (X\le E=\mathbb F_2^7), represented (if possible) by a 24-dimensional binary rank-metric code in (\mathbb F_2^{7\times8}). The current scalar-label census in `sims/au_rank7_width8_allalign42.cpp` leaves 675 relaxed candidates (624 different-label and 51 same-label cases). Those are not actual top-code realizations: the census uses a seven-4-space partial-spread test and per-word orbit capacities, but it does not impose the full 2-dimensional output-fiber partition.

## The top code is itself MRD

In the invariant-pencil reduction, the top row code is an 8-dimensional subspace
\[
T\le \operatorname{Hom}_{\mathbb F_2}(\mathbb F_2^4,\mathbb F_2^3)
\]
with minimum rank 2. It is therefore an MRD code with parameters (3\times4), dimension 8, minimum rank 2. Its rank distribution is fixed: 105 rank-2 nonzero words and 150 rank-3 nonzero words.

For each of the seven projective points (x\in\mathrm{PG}(2,2)), the rank-2 words with kernel (x) form a 4-dimensional subspace (K_x\le T). These seven subspaces are pairwise disjoint outside zero, and their nonzero vectors partition the 105 rank-2 words.

For each 2-space (E\le\mathbb F_{16}), the words whose image is contained in (E) form a 2-dimensional subspace (P_E\le T). There are 35 such (E), hence 35 pairwise-disjoint 2-spaces (P_E\setminus\{0\}), and their nonzero vectors also partition the same 105 rank-2 words. The scalar-orbit sizes of the 35 output planes are 15, 15, and 5, so any realization must partition the 105 words into 15, 15, and 5 two-dimensional fibers of those types.

Consequently, a seven-4-space cover is only a necessary half of the top-code structure. A genuine top realization also supplies a 2-spread of the 105-point rank-2 set by 35 two-spaces.

## Exact local mixed-lift condition

Let (P'=\langle p,s\rangle\le\mathbb F_{16}) be a quotient kernel plane, let (E\le\mathbb F_{16}) be the output plane, and let (h:P'\to\mathbb F_{16}) be the mixed lift for a top word. The bad condition is that some (w\in\mathbb F_{16}) makes both (h(p)+pw\) and (h(s)+sw) lie in (E). Eliminating (w), this is equivalent to
\[
s h(p)+p h(s)\in sE+pE.
\]
Thus admissibility requires the left side to lie outside (sE+pE).

If (E) and the relabelled plane (\tau(P')) are in one of the ordinary 15-element scalar orbits, (sE+pE) is a 3-dimensional binary subspace of (\mathbb F_{16}), hence a hyperplane. The admissibility condition is then one affine linear equation (\ell_{E,P'}(h)=1). If the orbit has size 5 (the (\mathbb F_4)-line orbit), the sum is a 2-space and admissibility is the complement of a codimension-two subspace.

For a fixed quotient word (f\in L), intersect the allowed mixed-lift sets over *all* its kernel planes. Call the resulting set (H_f). A necessary condition for a top output fiber (P_E=\langle f,g\rangle) is that its three nonzero words (f,g,f+g) are each empty or pure in the orbit of (E), and that there exist
\[
h_f\in H_f,\qquad h_g\in H_g,\qquad h_f+h_g\in H_{f+g}.
\]
This is the local additivity condition on the 2-space. For ordinary orbits the (H_f) are affine subspaces, so this test reduces to a binary linear-span membership test. For the size-5 orbit, retain the exact 4096-element bitsets.

## Stronger finite obstruction to test

For each scalar-label candidate ((\tau,L)):

1. Build the seven disjoint 4-spaces (K_x\) in (L) whose nonzero union has size 105, as in the existing relaxed spread search.
2. Enumerate every 2-space (\{f,g,f+g\}\) contained in that union.
3. Retain a 2-space with output orbit (j) only if each of its three words is empty or pure-(j), and the local mixed-lift additivity test above succeeds.
4. Solve the exact-cover problem: partition all 105 words into 35 retained 2-spaces, with exactly 15, 15, and 5 fibers of the three orbit types.
5. Enumerate all seven-4-space covers, not just the first one. If no cover survives, the scalar-label candidate is impossible.

This is still only a necessary condition: a surviving partition must subsequently be checked for a single global linear top embedding and a globally linear mixed-lift map. It is nevertheless strictly stronger than the existing 675-candidate census and targets the missing simultaneous top-fiber compatibility rather than repeating the previous rank counts.

## Reproducibility and current status

The existing exact source is `sims/au_rank7_width8_allalign42.cpp`; the earlier scalar-label reductions and their limitations are summarized in `im-results/rank-seven-width-eight-residual-agent42.md`. No candidate is promoted or rejected by this note alone. The exact-cover test and its exhaustive search certificate remain to be implemented and independently checked.
