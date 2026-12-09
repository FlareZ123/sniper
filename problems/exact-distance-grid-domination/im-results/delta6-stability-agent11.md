# Distance-six quantitative stability and first-corona packing obstruction

Agent 11, 30 November 2026. **Candidate strict improvement; independent review pending.**

The weighted lower bound 5/102 from [the preceding certificate](delta6-weighted-agent11.md) can be strengthened, for every finite rectangle, to

    |D| >= ceil(36750 mn / 749699).

Consequently 36750/749699 <= delta_6 <= 5/101. The numerical improvement is small; the structural statement is stronger: the unique local equality cluster cannot tile even its first corona, even allowing the source's diagonal-bar clusters as additional tiles.

## Notation and local classification

Work on one checkerboard class in the transformed Chebyshev-radius-three covering problem, with arbitrarily large period lattice. Use the same weights w, threshold t=23/5, and radius-two weighted redistribution as in the preceding proof. Write w'(u) for the actual redistributed weight, s(u)=w'(u)-t>=0 for its slack, and eps=1/30. Call a center good if s<eps.

The augmented exact enumeration, [cheb3_stability_certificate.py](../sims/cheb3_stability_certificate.py), proves these local facts.

1. For a low root (w<t), the computed lower estimate for w' is either exactly t or at least t+9/10. In the exact-equality cases the partial witness plus full radius-four neighborhood C is, up to translation and square symmetry, precisely

       K={(0,0),(1,1),(2,2),(3,4),(4,3)},

   rooted at (0,0) or (2,2). There are eight distinct rooted cases. All five centers lie in the radius-four box of either root, and no other actual selected center lies there, since the partial set includes the full actual radius-four neighborhood.

2. If t<=w(u)<t+eps, there is a selected center z within distance two with w(z)>=59/5. This uses the same witness DFS at integer cost cutoff 278 (=60(t+eps)), followed by enumeration of all additional overlapping centers within radius six. Any actual root with weight below t+eps has cost strictly below 278, so its witness subset survives. For a root with w>=t, follow the additional selected overlapping centers until the partial weight first reaches t. Every such partial configuration has a high neighbor at distance <=2; additional centers cannot decrease its weight. There are 48 first-reaching partial configurations. The bound 59/5 is the minimum certified maximum neighbor weight.

3. The coverage region U=union of K+T has 102 sites and cannot have its radius-one exterior corona covered by pairwise disjoint congruent regions disjoint from U. The same holds if congruent source diagonal-bar regions (101 sites) are also allowed. There are 48 corona sites and respectively 352 or 528 possible translated/rotated/reflected tiles disjoint from U meeting the corona. Enumerate these directly by aligning each site of each oriented tile with each corona site, then choose an uncovered site, branch over all nonintersecting tile choices, and recurse. No full coverage branch exists (8 or 14 nodes). This is a local impossibility, not a periodic-only search.

## From nearly tight weights to isolated tiles

In K, the weights computed using only K are 4,17/3,4,14/3,14/3 in the order above. Each point has multiplicity at most 3. The two weight-four roots have multiplicity at most 2 on their own translates.

Suppose a good low root u occurs. By fact 1 its partial set is K, with u one of the two weight-four roots. Let v be the other root, at distance two. Since w'(u) is at least the certified lower estimate t plus any increase in its own w above the partial weight 4, w(u)=4: one additional external incidence on its translate would increase w by at least 1/6>eps.

The central donor z=(1,1) (up to symmetry) has partial surplus 17/3-t=16/15. Its two possible low recipients in K have degree two and four, respectively, and their partial weights 1/(5+deg) split this surplus in shares 9/16 and 7/16. All actual recipients of z are within radius four of u and hence in K. If v is no longer low, the entire surplus goes to u, increasing the certified lower bound by at least (16/15)(7/16)=7/15>eps. So v remains low. If v is good as well, applying fact 1 to v forces exactly the same K (all five already lie in its radius-four box); hence w(v)=4.

Now each donor of K lies within distance two of at least one of the two good low roots. The certified share to that root is at least 7/16 (the two far-end donors each have just the middle root as their certified recipient). The proof of the preceding weighted bound guarantees the actual share is no smaller. Any additional external incidence on any donor's translate increases its w by at least 1/12, as its initial multiplicities are at most three. This would add at least 7/192>eps to the certified final root weight. Hence all three donors also retain exactly their partial weights. No external center's translate intersects U(K); call this an isolated K-tile.

It follows that any selected center x all of whose selected radius-six neighbors, including itself, are good belongs to an isolated K-tile. Indeed:
- If w(x)<t, its paired low root is good, so the preceding argument applies.
- If w(x)>=t+eps, its small final slack implies it distributed surplus to a low recipient u within distance two (otherwise it retains w(x)). That low root and its partner are good. The donor x is in their radius-four neighborhood, hence belongs to K.
- If t<=w(x)<t+eps, fact 2 gives a high neighbor z within two, with w(z)>=59/5. It is good, so has a low recipient u within two of z. Both u and its partner are good, within six of x. The resulting isolated K contains x, because x is within four of u. But none of the five weights of an isolated K lies in [t,t+eps), contradiction.

Distinct isolated K-tiles are disjoint, or identical. Their internal translate-intersection graph is connected (directly from the five displacements). If two such center sets intersect but differ, a crossing internal edge would violate isolation; if their center sets are disjoint, isolation implies their regions disjoint.

## Quantitative conclusion

Assume every selected center within Chebyshev distance 17 of some selected x is good. By the radius-six conclusion x belongs to an isolated K-tile. Its five centers lie within distance four of x, its region within seven, and its exterior radius-one corona within eight. Each corona site has a selected covering center y within distance three, hence within eleven of x. All selected centers within six of y are good; y belongs to an isolated K-tile. Thus the corona is covered by pairwise disjoint K-tiles disjoint from the original one, contradicting fact 3.

Therefore every selected x is within distance 17 of a center with s>=eps. Each such high-slack center accounts for at most 35^2=1225 selected centers. Double counting gives

    sum s >= |D|/(30*1225)=|D|/36750.

Since redistribution conserves sum w=25|D|-A, obtain A <= (102/5-1/36750)|D|=749699|D|/36750. Sum the two parity classes and use integral cardinality to get the claimed finite rectangular bound.

The certificate is exact integer/rational Python. Tested output:

    low stability: equality types 8 other gap 9/10
    neutral stability: configurations 48 minimum high neighbor 59/5
    corona: include bar False holes 48 placements 352 DFS nodes 8 impossible
    corona: include bar True holes 48 placements 528 DFS nodes 14 impossible
    PASS: quantitative non-tiling stability

The remaining target is a sharper global charging scheme reaching the paper's 5/101 upper bound, or a smaller-density periodic construction. No claim of complete resolution or verified novelty.
