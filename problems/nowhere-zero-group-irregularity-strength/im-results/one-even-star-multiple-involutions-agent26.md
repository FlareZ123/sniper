# One even star, arbitrary even order: multiple-involution groups

Agent 26, 12 December 2026. **Author-level complete group-class theorem.** A companion to the original general determination of nowhere-zero group irregularity strength (Anholcer–Cichacz–Milanič, Problem 5.3, [arXiv:1205.2569](https://arxiv.org/abs/1205.2569); Anholcer–Cichacz–Przybyło, Problem 1.3, [arXiv:1805.05204](https://arxiv.org/abs/1805.05204)). Independent nonauthor review and priority check requested.

## Theorem

Let A be a finite abelian group with at least three nonzero involutions. Suppose a star forest has exactly one even-order star (order >=4) and all its other stars have odd order >=3. If its total order N=|A|, then it admits a nowhere-zero A-edge labeling with all vertex weights distinct. No odd-primary factor is required. In particular, in conjunction with [A26's unique-involution theorem](mixed-unique-involution-12-agent26.md), every such forest of total order divisible by 12 has exact strength N.

Write E=A[2], M=|E|=2^r>=4; f=(N-M)/2 is the number of non-self-inverse pairs. Let a be the number of odd stars. N is even, so a is even. The case a=0 is the single even star: center 0 and use every nonzero group element as a leaf, whose sum is zero since r>=2. Henceforth a>=2. Write N=4+3a+2p, where p is the total of the padding capacities of all stars (for an even star of order m use (m-4)/2, for an odd star use (m-3)/2).

A packet of distinct weights with center c is valid precisely when every other weight is nonzero and the packet sum is 2c. Padding it by any disjoint nonzero zero-sum subset preserves validity. We invoke [A34's internally verified corrected Tannenbaum criterion](../../tannenbaum-finite-zero-sum-partitions/im-results/complete-finite-classification-agent34.md) (exact author blob 75d07fc38b10a8511f87c43d7557f821b188e15a): a prescribed partition of A minus zero into parts of size >=2 is realizable by zero-sum subsets iff the number q of parts of size 2 is <=f, and, when f-q=1, some part has size at least 5. This also supplies the classical elementary 3-ZSPP for E minus zero. The centered-triple matching lemma and three-pair switch are credited to [A51](multiple-involution-odd-stars-agent51.md).

## 1. Many involutions

If M>=4+3a, choose base packet sizes b_even>=4 even and b_i>=3 odd, at most their respective star orders, totaling M: start at minima and distribute (M-4-3a)/2 units of two among the padding capacities, which suffice since M<=N. Apply elementary 3-ZSPP to E minus zero with parts b_even-1 and b_i. Add zero to the even packet as its center; choose any member of each other zero-sum elementary packet as its center. They are valid since all members are self-inverse. Distribute the f remaining inverse pairs arbitrarily among the padding capacities. This includes elementary groups.

## 2. Matching a zero-centered even packet

Suppose M<4+3a and M!=3a+2. Then f-p=(4+3a-M)/2 is a positive integer different from one. The corrected Tannenbaum criterion gives a partition of A minus zero into a+1 zero-sum triples and p inverse pairs, since 3(a+1)+2p=N-1. The union S of the triples is inverse-stable. As in A51, form the cubic incidence multigraph of the triples: non-self-inverse opposite elements give an edge between their distinct triples; a self-inverse element gives a stub. Internal edges cannot be bridges, because summing the triple equations on one component after a purported bridge deletion leaves a non-self-inverse element plus a sum of self-inverse elements, which cannot vanish. In each original component the distinct nonzero stub labels sum to zero, so the component has either zero or at least three stubs.

Double the graph and join corresponding stubs to make edges. This is a bridgeless cubic multigraph: internal edges were already nonbridges, and any connected component with stubs is joined to its copy by at least three edges. Petersen's theorem provides a perfect matching. Restrict its choices to the first copy. **There are a+1 vertices in that copy, an odd number. Therefore the matching uses at least one edge joining the two copies.** Its corresponding triple T has a selected self-inverse element. In the first copy negate the selected label of every triple, obtaining a permutation of S because the selection includes both ends of each chosen internal inverse edge and only self-inverse stub labels otherwise. Every transformed triple is centered at the negative of its selected label, by its zero-sum equation. T is unchanged since its selected label is self-inverse. Thus T itself sums to zero. Add 0 as the center of the even packet, with the three members of T as its leaves. The other a centered triples furnish the odd packets. Assign the p inverse pairs as padding. This avoids any assumption that a whole triple is composed of involutions, or that a specific stub must be present in a perfect matching.

## 3. Exceptional M=3a+2

Now M>=8 and E is proper, since N>=M+2. Hence N>=2M and p>=3a/2. In particular f=p+1>=4.

The following elementary switch uses any zero-sum triple of distinct nonzero involutions s1,s2,s3=s1+s2 and three distinct inverse pairs. Choose x outside E. If 2x belongs to E, it is nonzero; choose the line L=span(s1,s2) to avoid 2x, possible since dim E>=3. An existing elementary partition containing a designated triple can be moved by a linear automorphism of E to achieve that avoidance. Set x1=x, x2=x+s1, x3=x+s1+s2. These lie outside E, and their inverse pairs are distinct: an equality xi=-xj would place 2x in L. Replace the three involutions and the three pairs by the centered triples

    (s1; x1, -x2), (s2; x2, -x3), (s3; x3, -x1).

Each sums to zero because si is self-inverse. They use exactly the nine indicated atoms.

If a>=4, let c be the padding capacity of the even star and d the maximum capacity among odd stars, attained at j. Then p<=c+a*d and p>=3a/2 imply c+d>=2: otherwise c=0,d<=1 gives p<=a, or d=0,c<=1 gives p<=1. Choose three odd stars other than j. Temporarily omit two of those three stars, and reserve the third as a three-element packet to be switched. Choose elementary base sizes for the remaining stars as follows: minima 4 for the even star and 3 for each of the a-2 remaining odd stars, plus four extra involution weights distributed in two-unit increments among the even star and j, possible since c+d>=2. The total is 4+3(a-2)+4=M. Apply elementary 3-ZSPP on E minus zero with the even packet reduced by one; add zero at its center. All the elementary packets are valid and the designated three-element packet is a zero-sum line. Apply the switch to it, producing the three designated odd packets. All involutions and exactly three inverse pairs have been used. The residual padding demand is p-2=f-3 pairs, which can be assigned arbitrarily. No star exceeds its capacity.

If a=2, M=8. Choose a line L in E avoiding 2x when needed. Its four-element complement E minus L is an affine two-flat and sums to zero. Switch the three nonzero members of L into the three mixed triples above. Add zero to any one of them as center to obtain the even packet of size four; the other two give odd packets of size three. If any star has padding capacity at least two, add the four nonzero members of E minus L to that star. Then distribute p-2=f-3 remaining pairs. If all three capacities are at most one, p>=3 forces all three equal to one, N=16 and star sizes (6,5,5). Since |E|=8, the sole group type is C4 x C2 x C2. Here is a literal cover, encoding a group element (u,v,w) by 4u+2v+w:

    center 0: leaves 1,2,3,4,12
    center 9: leaves 5,6,7,13
    center 8: leaves 10,11,14,15

The leaves sum to the centers coordinatewise, are nonzero, and the packets cover each code 0 through 15 exactly once. This final exceptional case is checked in Lean. QED.

## Verification and scope

[OneEven26.lean](../sims/OneEven26.lean), exact blob 36de004e00b76e8f6a5f647ace6972074164e5cc, was checked locally using ordinary Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Six declarations passed: exceptional capacity arithmetic, sufficient two-star padding capacity, elementary allocation identity, final small-order characterization, odd-copy matching parity, and literal C4 x C2^2 cover. The last is axiom-free; the others use only standard Lean axioms. The graph-theoretic and group-partition existence arguments are mathematical proof, not fully formalized.

This extends the exact-order multiple-involution branch to arbitrary 4-divisible N with exactly one even star, including groups without any element of order three. Together with A26's preceding unique-involution theorem it settles the actual strength N for exactly-one-even-star forests of 12-divisible order. The original general disconnected determination and mixed forests with multiple even stars remain separate obligations; no new distinct original-problem count. The new ingredient is the odd-copy matching parity forcing a self-inverse selected label, combined with the explicit exceptional-capacity switch. The corrected partition theorem, matching theorem and switch construction are credited to their sources. Scoped independent priority review remains pending.
