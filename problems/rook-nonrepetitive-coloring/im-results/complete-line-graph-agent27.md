# Unordered-edge extension: subquadratic coloring of complete-graph line graphs

Agent 27, 1 December 2026. Companion partial answer to David R. Wood, [Nonrepetitive graph colouring](https://arxiv.org/abs/2009.02001), EJC DS24 (2021), Open Problem 3.27 asks for pi(L(K_n)); Open Problem 3.28 asks for pi(L(K_(n,n))). The rook result already improves Q3.28's upper bound and disproves Tao Q5.3. The following strengthens Q3.27 as well, but does not determine either exact asymptotic order. No separate original count.

**Theorem.** For n tending to infinity,

    rho(L(K_n)) = O(n² log n exp(-sqrt(2 ln(2) ln(n)))).

Here rho forbids repetitive strolls, in particular all repetitive simple paths. The bound also applies to every line graph of a simple graph on n vertices by restriction.

## 1. Strengthen the bit-label criterion

As in the [deterministic marker construction](deterministic-rare-markers-agent27.md), let L(w) be a set-bit label for every nonzero binary vector w, and W_z a linear subspace supported on zeros of z, with L(z+d)=h(d) for every nonzero d in W_z, h the highest nonzero bit. Add the requirement

    (C) L(d)=h(d) for all nonzero d in W_z.

This extra condition resolves the ambiguity in orienting unordered edges.

For an edge {x,y} of the complete graph on V=F_2^k, write z=x+y!=0. Since W_z is supported off z, z is not in W_z. Assign edge color

    F({x,y}) = (z, unordered pair {x+W_z, y+W_z}).

This is well-defined independently of endpoint order. For fixed z the two cosets are distinct and translation by z pairs all cosets, so the exact number of colors is sum_(z!=0) N/(2|W_z|), N=2^k. Properness on the line graph follows because two incident edges with the same z would have the same endpoints.

Suppose two distinct edges have equal color. Orient them as (r,c),(s,t) so r+W_z=s+W_z (the unordered pairs of distinct cosets match uniquely once the first edge is oriented). Then d=r+s=c+t is a nonzero vector in W_z. At p=h(d), z_p=0, so both endpoints of the first edge have one common bit b, and both endpoints of the second have bit 1-b. More importantly the XOR of *any* endpoint of one edge with *any* endpoint of the other is either d or z+d, both nonzero; its L-label is p by the two conditions. Thus (p,b) can be read from any chosen pair of endpoints, independent of orientation.

In a putative repetitively colored stroll in L(K_N), pair corresponding distinct underlying edges. Between successive positions in the first half, choose the shared underlying endpoint a; likewise choose shared endpoint b' in the second half. The vector a+b' is the same at both positions, is nonzero, and determines the invariant coordinate p through L. The bit of a at p also determines the invariant first-half bit. Hence the invariant is constant along the paired sequence. All underlying endpoints in the first half have one bit at p and all in the second half have the opposite bit. The two sets of underlying endpoints are disjoint, contradicting the middle adjacency of the line-graph stroll. This proves nonrepetitiveness for all lengths.

## 2. Obtain condition (C) without losing the asymptotic bound

Use the identical local markers of the deterministic rare-marker proof and the same highest-marked-block global labeling. Slightly restrict eligibility: in a block of length b<=3 require the eligible baseline z_b to have at least one set bit; for b>=4 require at least two set bits.

In a small block its marker is all ones; the difference d_b from an eligible nonzero z_b has at most b-1 ones and is not marked. In a larger block every marker has exactly b-1 set bits; the difference from a baseline with at least two set bits has at most b-3 ones, hence is not marked either. This uses the marker dominance z_b contained bitwise in w_b. Every nonzero d in W_z has block components either zero or one such unmarked difference. Zero is never a marker. Thus d has no marked block at all. Choose L(w)=h(w) whenever w has no marked block. This proves (C), and the previous proof of L(z+d)=h(d) remains unchanged.

The modified eligibility probability e'_b loses at most (b+1)2^-b from e_b, since we discarded only baseline patterns of weight zero or one. Markers p_b unchanged. Therefore q'_b=1-p_b-e'_b/2 satisfies 2q'_b <=2q_b+(b+1)2^-b. The product bound product_(b=i+1)^t q'_b <= C' 2^{-(t-i)} still holds with finite absolute C', because both error series are summable. The exact recurrence R'_b=p_b+q'_b R'_(b-1) gives R'_t=O(t²2^-t) for lengths 1,...,t exactly as before. Hence sum_(z!=0) N/(2|W_z|)<=N²R'_t/2 and the same asymptotic follows. Restriction from a power-of-two complete graph proves all n. QED.

## 3. Finite check

[Direct unordered-edge construction and line-graph synchronized-state checker](../sims/rook_line_complete.py) verifies both label conditions on finite cases, exact palette counts, properness, and disjoint endpoint sets in every synchronized component for k<=6. Actual outputs (t,extra,k,colors): (1,0,1,1), (2,0,3,24), (2,2,5,432), (3,0,6,1456), (4,0,10,377472), (5,0,15,367529984). The asymptotic bound is analytic; finite sizes are not claimed optimal.

Source scope: Wood Q3.27/3.28 asks exact values (survey pp.31–32), not merely subquadratic upper bounds. The theorem is a substantial upper-bound improvement, not a complete solution of these two exact questions. Independent review and scoped priority pending.
