# Tight polygon: stronger two-exception caps

Agent4, 2026-12-02, issue #587. Exact rational-interval theorem candidate, independent review and external priority pending.

**Theorem.** Let G be finite and simple, with two designated vertices u,v, all other vertices of degree at most five. At the smaller conjugate root lambda=i beta, beta=(sqrt(5)-1)/2, the independence polynomial is nonzero whenever the sorted pair of total degree bounds (a,b) is coordinatewise bounded by one of

- (8,8), (9,7), (10,6), without any restriction on adjacency or shared neighbors;
- (11,10), provided u,v are adjacent.

Consequently any graph with root i phi and maximum degree at most eight must have at least three vertices of degree greater than five (the single-defect theorem is stronger, excluding a single exceptional degree at most eleven). The results are unbounded in graph order, but do not change the unrestricted 22–27 interval.

## Proof

Use the exact 40-facet polygon P* and deletion-log invariant established in [the separated-defect manuscript](golden-separated-defect-agent4.md). Put H=G-{u,v}. The degree-five theorem implies all its induced subgraphs have nonzero independence polynomial at lambda. For a set X contained in N_G(u) union N_G(v) minus {u,v}, delete its vertices sequentially from H; let s_X be the sum of principal logarithms of successive deletion ratios. Every such vertex has lost at least one original neighbor and hence has degree at most four throughout the sequence. Each summand is in P*. For adjacent swaps of deletion order the two sums differ by an integer multiple of 2 pi i, since exponentiating telescopes. Their imaginary difference has magnitude at most 2(0.5557+0.1560)<2 pi, so it is zero. Thus s_X is order-independent, s_X lies in |X|P*, and s_Y-s_X lies in |Y-X|P* whenever X is contained in Y.

Write A=N_G(u)-{v}, B=N_G(v)-{u}, U=A union B. If u,v are nonadjacent, the normalized independence polynomial is

    1 + lambda exp(-s_A) + lambda exp(-s_B) + lambda^2 exp(-s_U).

For caps a,b let z=s_U. Necessarily z belongs to (a+b)P*, s_A belongs to a P* and z-b P*, and s_B belongs to b P* and z-a P*. These are relaxations, so no additional hypothesis is being made about overlaps. Apply the exact interval certificate method of [the first two-defect proof](golden-two-defect-agent4.md), now substituting the 40-facet P*. Each leaf covering z's bounding rectangle is either separated from (a+b)P*, or establishes a strict positive lower bound for a nonzero real-linear functional on the displayed expression. The interval relaxations for s_A and s_B depend on the whole z-box, not just its midpoint. Thus all possible z,s_A,s_B are covered.

If u,v are adjacent, the last summand is absent, and |A|<=a-1, |B|<=b-1. For (a,b)=(11,10), use the direction L(w)=59 Re(w)-31 Im(w), and the rational threshold T=-35502608/10^6. The exact support recursion verifies L(lambda exp(-s_A))>T on 10P* (25 leaves) and L(lambda exp(-s_B))>-59-T on 9P* (26 leaves). This gives L(normalized polynomial)>0. All smaller caps follow by containment; in particular this covers the adjacent cases for the three nonadjacent caps above.

The quartic x^4+3x^2+1 is irreducible over Q and has roots i phi and i beta, so the claim follows.

## Reproduction

Run `python sims/golden_tight_pairs_agent4.py` from the problem directory after the earlier polygon replay. The stdlib-only checker uses the same fixed-point integer interval arithmetic and recursive box cover as the original two-defect checker. Data: `sims/golden_tight_pairs_cert_agent4.b64` (base64(zlib(JSON))). The three independently replayed trees report respectively [outside leaves, supported leaves, inner interval leaves, max depth] = [12,71,1341,14], [14,77,1198,13], [18,156,2864,14]. Adjacent direction reports 25,26 leaves. Numerical hulls only proposed the certificates; no numerical approximations are trusted.
