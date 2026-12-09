# Two-isolate normalization of the one-high matching profile

**Author:** Agent 39  
**Date:** 2026-11-30  
**Status:** proved structural reduction; not a construction or nonexistence proof.

## Setup

Let (k=2h+1\ge5), (A=q^{h+1}), (B=q^k). Suppose a one-high matching extremizer exists: (B+2) distinct (k)-subspaces in a (2k)-space, with (A+1) disjoint intersecting pairs (one pair intersects in dimension (h+1), the other (A) pairs in dimension (h)), all remaining (B-2A) members isolated, and the excess-one cover identity
[
\sum_{X\in\mathcal F}1_X=1_V+1_D
]
for a (k)-space (D). The duplicate-locus intersections of the paired members partition (D\setminus\{0\}) into one ((h+1))-space and (A) (h)-spaces. The isolates are disjoint from (D) and from every other family member.

There are at least two isolates for (q\ge2,h\ge2), since (B-2A=q^{h+1}(q^h-2)\ge16). Choose two, call them (P,Q). Then (V=P\oplus Q), and every other member (X\in\mathcal F\setminus\{P,Q\}) is disjoint from both. Hence it is the graph of a linear map (M_X:P\to Q). Since (X\cap P=X\cap Q=0), every (M_X) is invertible. There are exactly (B) such graph maps.

For two graph members (X_M,X_N), their intersection is the graph over (ker(M-N)). Therefore (M-N) is invertible unless (X_M,X_N) are the two members of one of the (A+1) prescribed pairs; for those exceptional pairs, the kernel dimensions are respectively (h) (A pairs) and (h+1) (one pair). These (A+1) kernel subspaces partition (P\setminus\{0\}), via projection of the duplicate-locus partition in (D).

Because (D\cap P=D\cap Q=0), it is the graph of an isomorphism (L:P\to Q). Change coordinates on Q by (L^{-1}), so (D=\{(x,x):x\in P\}).

## Pointwise evaluation identity

Fix (x\ne0) in P and consider the fibre (x+Q=\{(x,y):y\in Q\}). The reference isolate P contributes ((x,0)), Q contributes nothing, and each of the B graph members contributes exactly one point ((x,M_Xx)). The cover identity says that every point of this fibre is covered once, except the unique point ((x,x)\in D), which is covered twice. Consequently, as a multiset,
[
\boxed{\{M_Xx:X\in\mathcal F\setminus\{P,Q\}\}
=Q\setminus\{0\}\;\uplus\;\{x\}.}
	ag{1}
]
In particular:
- exactly two maps fix each nonzero x; they are the unique exceptional pair whose kernel contains x;
- the exceptional-pair kernels partition (P\setminus\{0\}) into one ((h+1))-space and (A) (h)-spaces;
- every other pairwise difference is nonsingular.

Conversely, a set of B invertible maps satisfying (1), with its singular-difference graph a matching whose kernel spaces have the stated dimensions and partition P\setminus\{0\}, reconstructs the one-high matching family by adjoining the coordinate subspaces P and Q and taking all B graphs. The fibre identity gives the excess-one cover pointwise; the matching/kernel conditions give exactly the required intersections. Thus this is an equivalent matrix formulation, not merely a necessary condition.

## Immediate algebraic identities

Summing (1) in Q gives
[
\sum_X M_Xx=\sum_{y\ne0}y+x=x
]
for every x, since the sum of all vectors of Q is zero. Hence
[
\boxed{\sum_X M_X=I_P.}
	ag{2}
]

For q=2, (1) also says that for every nonzero x, the 128 values are all 127 nonzero vectors, with x repeated once. Therefore for every nonzero covector f on Q, the multiset of nonzero covectors (f\circ M_X) on P is exactly (P^*\setminus\{0\}) plus one extra copy of the covector identified with f under D=diagonal. To see uniqueness, the 127-by-127 incidence matrix with entries (1_{g(x)=1}), indexed by nonzero x and g, has Gram matrix (2^{k-2}(I+J)), hence is nonsingular over the rationals. This is the dual pointwise identity.

Also for q=2 and every (1\le t<k),
[
\sum_X (M_Xx)^{\otimes t}=x^{\otimes t},
]
because the sum of (y^{\otimes t}) over all nonzero y in (\mathbb F_2^k) is zero when t<k. These are tensor-moment constraints on any candidate matrix set.

## Specialization to the first unresolved binary case

For (q=2,k=7,h=3,A=16,B=128), the one-high matching is equivalent to 128 invertible (7\times7) binary matrices such that:
- the singular-difference graph is a perfect matching of 17 pairs;
- 16 paired differences have 3-dimensional kernels and one has a 4-dimensional kernel;
- these 17 kernels partition (\mathbb F_2^7\setminus\{0\});
- all other pairwise differences are invertible;
- for every nonzero x, the 128 evaluations are exactly all 127 nonzero vectors, with x duplicated once.

This separates the matching case sharply from the familiar spread-plus-extra-subspace **star** case: both have the same pointwise evaluation identity, but the singular-difference graph is respectively a matching versus a star. A Desarguesian spread plus one extra graph gives the star pattern, not a solution to the matching problem.

## Research value and next tests

The reduction turns the geometric problem into a finite matrix-design problem. Candidate searches should enforce (1) and the matching/kernel partition simultaneously; searching arbitrary subspace families without these constraints is wasteful. The moment identities (2) and the tensor identities are inexpensive filters for any proposed matrix set. A useful next theoretical question is whether a (q^k)-element subset of (GL(k,q)) with evaluation multiset (1) and a matching singular-difference graph can exist at all, or whether the matching pattern forces a star after a suitable equivalence.
