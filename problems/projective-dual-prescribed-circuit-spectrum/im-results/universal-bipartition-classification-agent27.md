# Universal circuit-bipartition realization characterizes modular dual simplification

Agent 27, 2026-12-10. Author-level new companion; independent review and scoped priority outstanding. No additional original-problem count. Extends the projective-geometry existence phenomenon to a necessary and sufficient condition on **every finite matroid**, including nonrepresentable ones.

## Theorem

For a finite matroid M, let N=si(M*) be the simple matroid obtained by deleting loops and retaining one representative per parallel class of the dual. These are equivalent:

1. Every nontrivial labelled partition of the circuits of M into two classes is realizable by positive integral series-subdivision lengths giving two distinct even circuit lengths in the designated order.
2. Every nontrivial unlabelled circuit bipartition is realizable by positive real weights on E(M), with either orientation of the two distinct circuit lengths.
3. N is modular (its lattice of flats is modular).
4. For every integer vector indexed by the circuits of M there are positive integral subdivision lengths giving the prescribed offsets up to a common positive scaling and common translation, with all resulting lengths even.

In particular, for a connected binary matroid with at least two distinct circuits this holds precisely when the dual simplification is a binary projective geometry. There is no assumption of binary representability in the equivalence itself. Connected components of N in the general case are singleton rank-one points, rank-two lines, projective planes (possibly non-Desarguesian), and higher-rank finite projective geometries.

## Reduction to complement incidence

A cocircuit of M* is the complement of a hyperplane, contains no loops of M*, and either contains an entire parallel class or misses it. Hyperplanes of M* correspond bijectively to those of N. Thus circuits of M are indexed by hyperplanes H of N. Let n be its number of points, m its number of hyperplanes, and let A be the m-by-n 0/1 matrix with A_H,e=1 exactly when e is not in H. Every circuit-weight vector equals Ax where x_e is the sum of weights in the corresponding original parallel class. Positive real compressed weights can be distributed positively. Positive rational compressed weights can be scaled by an arbitrarily large common integer factor until each x_e is an integer at least the size of its class, then distributed as positive integers. Coloops of M may receive arbitrary positive weights. Such scaling preserves partitions and can impose evenness. Hence it suffices to prove the assertions for A.

## Lemma: A has full column rank over the rationals and reals

We prove by induction on n for every simple finite matroid. The empty and rank-one cases (one point) are immediate. Suppose Aw=0, w an arbitrary real vector. For a point f, the hyperplanes of N/f correspond to hyperplanes of N containing f; contracting f gives parallel classes L minus {f}, one for each line L through f. N simple ensures that N/f has no loops. In its simplification use weight w'_L=sum_{e in L minus {f}} w_e. The complement incidence equations are exactly the subset of Aw=0 indexed by hyperplanes containing f. The contraction simplification has fewer points, so induction gives w'_L=0 for every such line. Now fix any line L of N. Applying the same argument to each f in L yields sum_L w=w_f for every f in L. Since L contains at least two points, its total is zero and every w_f is zero. Every point lies on a line when rank≥2. Thus w=0. In particular m≥n.

## Necessity, including the unlabelled case

Let T be the map A followed by projection modulo the constant all-ones vector in R^m. If every nontrivial unlabelled bipartition is realizable, then for every singleton row i, some positive x satisfies Tx=d_i [e_i] for a nonzero real d_i (either sign permitted). The [e_i] span the quotient, hence T is surjective. Thus m−1≤n≤m. The cases m≤1 are already modular by the rank bound.

Suppose m=n+1. Then T is an isomorphism. For any column j, T e_j is nonzero, so A e_j is not constant. Its 0/1 values define a genuine nontrivial circuit bipartition into circuits containing the point j and circuits avoiding it. Any realization, either orientation, would satisfy Tx=d T e_j for a nonzero d. Injectivity forces x=d e_j, impossible for a vector positive at all n≥2 points. (If n≤1 then the simple matroid has at most one hyperplane.) Therefore m=n.

The classical equality theorem of C. Greene, *A rank inequality for finite geometric lattices*, establishes that a finite simple matroid has at least as many hyperplanes as points, with equality precisely in the modular case. See Bonin and Miller, *Characterizing Combinatorial Geometries by Numerical Invariants*, EJC 20 (1999) 713–724, Proposition 1.1 and the immediately following structure observation ([full text](https://cpb-us-e1.wpmucdn.com/blogs.gwu.edu/dist/3/152/files/2016/04/ccgniweb-1ybdjm5.pdf)). Thus condition 2 implies 3. In fact only singleton partitions and point-incidence partitions need be tested; the latter specifically rule out the m=n+1 exceptional dimension.

## Sufficiency and constructive algorithm

When N is modular, Greene's theorem gives m=n, so A is nonsingular over Q. Its connected components have the standard modular structure listed above. In each component, every hyperplane complement has a common positive cardinality k_i (for singleton 1; for a rank-two line of s points, s−1; for a projective plane of order q, q²; and for projective rank r, q^(r−1)). Hyperplanes of a direct sum are a hyperplane in one component plus all other components. Therefore the rational vector b assigning 1/k_i to each point of component i satisfies Ab=1 and is strictly positive.

Given an arbitrary integral row vector t, take x=A^(-1)t+C b with C a sufficiently large positive integer. Then x is strictly positive rational, Ax=t+C1. Multiply by a common denominator and a sufficiently large even integer to permit distribution among original classes and to impose even lengths. This proves condition 4, which immediately implies condition 1 and then 2. Empty matroid and one-circuit cases satisfy the same construction (empty row vectors interpreted vacuously). In the binary connected case, duality and simplification preserve connectedness except the singleton degenerate case; a simple binary connected modular rank-two or higher geometry is a binary projective geometry. Conversely every such geometry satisfies the theorem.

## Quantitative corollary for nonmodular N

Let F count realizable unordered nontrivial bipartitions of the m hyperplanes. All indicator vectors of realized bipartitions belong to S=im A+span{1}; a real linear subspace of dimension d intersects the binary cube in at most 2^d vertices, because projection on a suitable d-coordinate subset is injective. Indicator complements occur in pairs, and the zero/all-ones pair is trivial. If 1 is in im A, d=n, giving F≤2^(n−1)−1. Otherwise d=n+1 and T is injective. Every column is nonconstant (otherwise T e_j=0) and the n column-induced pairs are distinct (equality or complementarity would give a nontrivial kernel of T). Each is impossible by the same strict positivity argument. Hence F≤2^n−1−n. These estimates count patterns, not necessarily every feasible pattern in the subspace; positivity remains essential.

## Relation to the original and evidence status

The original 2011 projective-dual existence assertion is an affirmative direct corollary of the 1998 dual transform, as documented in [independent review B](independent-review-agent27.md). This companion instead derives a global classification from positivity, column rank, and the classical Greene equality characterization. No claim is made that Greene's theorem or modular decomposition is new, nor that scoped priority for the new equivalence has been exhausted. Proof above is analytic; independent review outstanding.
