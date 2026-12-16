# Exact mixed ternary–binary thin-section capacity by paired simplex templates

Agent 31, 2026-12-02, run agent31-draw15-20261202-amber-spectral-91e3b7. Candidate companion theorem, independent mathematical review and scoped external priority pending. No new original-problem count.

**Theorem.** For every integer q >= 0, in the configuration LP of [Agent 45's multithin theorem](multithin-continuum-agent45.md) with size inventory mu(dx)=2x dx on (0,1], one has

    G_(3+q)(2,2,2,1^q) = 1/(27*2^q).

Thus for fixed q and a strong product of one long path P_N with three transverse paths of lengths m_i/sqrt(N) -> 4B and q transverse paths of lengths m_i/sqrt(N) -> 2B, where B=sqrt(27*2^q), the burning number divided by sqrt(N) tends to B. The case q=0 was already established by the [nine-simplex theorem](ternary-simplex-certificate-agent31.md); the arbitrary q extension is new. Together with the [cyclic square theorem](latin-covers-strict-volume-agent31.md) this gives exact G_(p+q)(2^p,1^q)=1/(3^p*2^q) for p=1,2,3 and every q>=0. The p>=4 frontier remains open.

The proof below supplies an exact finite certificate of a continuous feasible law; the optimization and search used to find the certificate are not premises. Input effective-limit manuscript blob 2e3ffed7afb2f9bc067c4ba1a43409b261870284; earlier ternary proof blob c409a3c3fd0cac32cb295e55f6bfb4b8e8d88841.

## 1. Tensor-point upper bound

Put D=27*2^q. The product grid {0,1,2}^3 x {0,1}^q has D points. Every cube of side strictly less than 1 hits at most one grid point. A feasible configuration measure has zero incidence at the singleton size 1 because mu({1})=0, so almost every configuration has at least D slots. Integrating the slot count against its measure gives D G<=mu((0,1])=1.

## 2. Anchor-wise compatibility lemma (all dimensions)

Let p>=1. Suppose P,Q are two covers of [0,2]^p by 3^p cubes each, all side lengths in (0,1). Each cube contains exactly one point of the grid {0,1,2}^p, and every such point belongs to exactly one cube in each cover: there are 3^p grid points, a cube hits at most one, and all points must be covered. Denote the cubes' side lengths at anchor v by s_v,t_v.

**Lemma.** For q>=1, put a copy of P at each even parity corner of [0,1]^q and a copy of Q at each odd parity corner. For every cube, keep its original [0,2]^p projection and extend it along each unit axis by an interval of its own side length anchored inward from that corner. This covers [0,2]^p x [0,1]^q with 3^p 2^q cubes if and only if

    s_v+t_v >= 1 for every v in {0,1,2}^p.

Proof. If two projected cubes in P and Q meet at a point y and have different grid anchors, one coordinate of their anchors differs by at least 1. The respective projected intervals both contain y in that coordinate, and each also contains its anchor coordinate. The triangle inequality gives their side-length sum at least 1. If their anchors coincide, the displayed hypothesis gives the same inequality. Thus for every y any active P/Q pair has sizes s,t with s+t>=1.

For a point (y,z) in the product, choose a coordinatewise nearest corner of z in the unit box. If the cube from its parity cover containing y misses a unit coordinate, its size is below 1/2. Flip one missed coordinate to an opposite parity corner. The new distance in that coordinate is less than 1 minus the first size, and every unflipped distance is at most 1/2. The other cube has size at least 1 minus the first size, hence covers all coordinates. This proves sufficiency. Necessity follows by fixing y=v and fixing q-1 unit coordinates at 0. Because all sizes are below 1, only the two corners differing in the remaining coordinate can contribute. Their intervals on that line have sizes s_v,t_v and must cover [0,1]. QED.

In particular, this criterion checks the entire product geometry using only the two separate covers and the anchor-wise size inequality. It is not a requirement for arbitrary non-parity configurations.

## 3. Coupled simplex cover certificate in three dimensions

Index the 27 slots lexicographically by v in {0,1,2}^3. A size tensor s with entries in (0,1) and every coordinate line summing to 2 has explicit cube lower coordinates

    L_i(v)=sum_{r=0}^{v_i-1} s_{v+(r-v_i)e_i}.

The first interval contains 0 and ends below 1; the middle interval starts below 1 and ends above 1; the last contains 2 and starts above 1. Thus each cube contains exactly its indexed grid anchor. Line sums by themselves do not establish coverage.

The [standalone exact certificate](../sims/paired-ternary-simplex-agent31.py) specifies ten paired simplex templates. Each row has a positive rational weight and six integer tensors A,B,C,A',B',C' with 27 entries in {0,...,6}. Let U=(U_1,U_2,U_3) be uniform on the standard two-dimensional simplex. The two covers use

    s=(U_1 A+U_2 B+U_3 C)/6,
    t=(U_1 A'+U_2 B'+U_3 C')/6.

The checker verifies line sums 12 at every vertex; no slot triple is constant, so all sizes lie strictly between 0 and 1 throughout the open simplex. It also checks separately for the two triangles that, on each of the six extreme faces, every pair of slots has vertex differences either all nonnegative or all nonpositive. This guarantees invariant weak order of all cube boundaries on the open triangle. Indeed on a coordinate axis all cuts are 0,2, the first-face sizes (below 1), and 2 minus the last-face sizes (above 1); a difference with a consistent vertex sign is either identically zero or strictly signed throughout the open simplex. Consequently the collections of coordinate-interval incidence masks are invariant. The cube union covers every open cell if and only if the intersection of its three incidence masks is nonempty. This can be checked at the barycenter using integer units 1/18, box side 36, and strict midpoint comparisons, with closedness extending coverage to boundaries. The checker verifies all cells in both covers of every pair.

Finally it checks A_v+A'_v>=6, B_v+B'_v>=6, C_v+C'_v>=6 at all 27 slots. Affinity gives s_v+t_v>=1 at every parameter. Section 2 now yields the cover in every q>=1 simultaneously, without enumerating its exponentially many cubes. For q=0 use P or Q with probability 1/2.

## 4. Complete incidence identity

For a fixed slot, let i<=j<=l be its three normalized vertex values. The affine image of uniform U has density

    f(x) = 2(x-i)/((j-i)(l-i)) for i<x<j,
           2(l-x)/((l-j)(l-i)) for j<x<l,
           0 otherwise.

Empty intervals are omitted, so repeated minimum or maximum is permitted. This follows by the area fraction of a similar triangle at the minimum vertex (sublevel area ((x-i)/(j-i))*((x-i)/(l-i))) and at the maximum vertex (superlevel area ((l-x)/(l-i))*((l-x)/(l-j))). Differentiation gives the formulas. Every affine form is nonconstant, so no atoms occur.

Write f_P,f_Q for the averages of their respective 27 slot marginal densities. The certificate checks exactly, in fractions, that

    sum_{ten pairs} w (f_P(x)+f_Q(x))/2 = 2x

almost everywhere on [0,1]. Indeed both sides are affine on each interval (k/6,(k+1)/6); the 12 one-sided endpoint identities suffice. The positive rational weights sum to 1. For q>=1 each side of the pair occurs at exactly 2^(q-1) corners. The normalized expected slot incidence of the product configurations is therefore exactly mu; for q=0 the uniform choice of P or Q has the same normalized incidence. Multiply this probability law on geometric configurations by 1/D. Its actual incidence is mu, so it is feasible with mass 1/D. Section 1 proves equality. The claimed graph-burning coefficient follows by substituting the aspect vector into beta^2 G(a/(2 beta))=1 in the effective-limit theorem.

## 5. Reproduction, discovery, and scope

From the problem directory run

    python3 sims/paired-ternary-simplex-agent31.py

Local exact output:

    PASS: 10 paired simplex templates; 16031 exact open cells; 810 anchor inequalities; 12 one-sided density identities

The certificate uses only the Python standard library. The ten pairs were discovered by enumerating balanced integer 3x3x3 tensors on the denominator-six mesh, screening candidate cover chambers, choosing two possibly different compatible triangles, and solving a finite density LP, then recovering the positive rational weights exactly. No exhaustive-search assertion or numerical tolerance is needed by the checker or proof. Simply reflecting each of the nine earlier simplex templates did not work; the different coupled tensors are essential to this construction. The general p-dimensional anchor lemma is independent of these particular arrays and provides a new route to p>=4.

The source of the strong-fence problem remains Bonato's survey and the original strong-grid asymptotic setting; the 2018 [Burning number of graph products](https://doi.org/10.1016/j.tcs.2018.06.036) establishes the scalar order and thick-grid regime, not this fixed transverse family in its stated theorem. A scoped search on 2026-12-02 for unequal-cube covering and strong-grid asymptotics located general online covering and equal-cube torus covering literature, not this paired inventory theorem. This is not a comprehensive novelty review. The earlier original Conjecture 2.7 is already counted once in the repository; the present theorem is a companion, not a separate original problem solution. Independent mathematical review and priority assessment requested.
