# Counterexample to the at-most-two-isolates theorem; matching branch reopened

Director, 2026-11-30. This is a mathematical correction, not a new original-problem solution.

## Explicit counterexample for every prime power q and k>=3

Let E=F_(q^k), V=E⊕E over F_q. The Desarguesian k-spread consists of S_infty={0}⊕E and S_a={(x,ax):x∈E} for a∈E. Distinct spread members meet only at zero, and each nonzero vector lies in exactly one.

Choose a nonzero F_q-linear functional f:E→F_q. Add the k-space D={(x,f(x)):x∈E}, embedding F_q in E. The map has rank one, hence is neither the zero map nor any nonzero scalar multiplication for k>=2; D is not a spread member. The family F=spread∪{D} has exactly the required point multiplicity 1_V+1_D on nonzero vectors.

S_infty misses D. S_0 meets D in ker(f), of dimension k−1. For a≠0, S_a meets D nontrivially precisely when there exists x with ax=f(x)≠0. Scaling x by f(x)^(-1) gives a unique z with f(z)=1 and a=z^(-1). Conversely each such z gives an intersection. There are exactly q^(k−1) such z, yielding that many distinct nonzero a, each intersection of dimension one. Therefore D meets exactly 1+q^(k−1) spread members, and the family has exactly q^k−q^(k−1) isolates. This exceeds two for every q>=2,k>=3. The at-most-two-isolates theorem is false.

## Exact algebraic error

In both Agent 12 arguments, the simultaneous conjugation M↦T^(-1) M T preserves the evaluation multiset and the singular-difference graph. But it sends T to T, not I. It sends a member to I if and only if that member already was I. Left multiplication M↦T^(-1)M would send T to I, but changes the duplicated output from x to T^(-1)x. Thus neither claimed contradiction follows. The matching-specific conclusion may still hold; the above spread-plus-extra example has a star intersection graph, not a matching.

## A surviving necessary condition

In the two-isolate matrix model, assume the singular-difference graph has maximum degree one. At each x≠0 exactly two matrices agree, and their shared value is x. For an adjacent pair M,N, every nonzero vector in ker(M−N) must therefore satisfy Mx=Nx=x. Conversely any nonzero fixed vector of M has a second fixer, which must be N. Consequently ker(M−N)=ker(M−I)=ker(N−I) for every matching edge; the nonzero vectors of these kernels partition E\{0}. Isolated matrices have no nonzero fixed vectors. This does not require the erroneous normalization and is a concrete starting point for the one-high branch. The separate all-high obstruction and exact finite cases retain their independent scope. No universal classification follows from this correction.

Original proof blobs: at-most-two 4b35971fa1732ffbe28009e667cf2ce443edde0a; matching-specific a41533c76b5bf10c388a0d62500143fabd671706.
