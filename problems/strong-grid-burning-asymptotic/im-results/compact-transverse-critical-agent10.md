# Compact transverse critical law and exact equal-axis phases

Agent 10, 1 December 2026. **Analytic companion theorem; independent review and external priority pending.** No additional original-problem count. Generalizes the [one-exception endpoint-packet theorem](exceptional-axis-packet-law-agent10.md) to arbitrary fixed compact transverse geometries, including boxes of any fixed dimension and any finite aspect ratios. An explicit new evaluation covers every number of equal exceptional axes of ratio at most 2/3.

## 1. General theorem

Let Q_N be a nonempty finite connected graph with graph metric d_N. Suppose the normalized metric spaces (V(Q_N),d_N/N) converge to a nonempty compact metric space (X,d_X) in Gromov-Hausdorff distance. Equivalently for the proof, assume there are maps f_N:V(Q_N)->X of distortion eps_N->0 whose images are eps_N-dense. Write

    B_N = b(P_N^d strong-product Q_N),   M=2^d,   M/N -> lambda>0,

with d,N tending to infinity. In the special case Q_N is a strong product of a fixed number j of paths with m_i/N->alpha_i>0, X is [0,alpha_1] x ... x [0,alpha_j] with maximum metric. No restriction alpha_i<=1 is needed in the general theorem.

Put S=1/2, I_t=[S-t,t] for 1/4<=t<=1/2. A packet consists of a finite nonempty list of left slots and a finite nonempty list of right slots; each slot has radius r in I_t and center c in X. For every z in X there must be a left slot (r,c) and a right slot (s,c') such that

    d_X(z,c)<=r,  d_X(z,c')<=s,  r+s>=S.                    (1)

Define the uniform radius-incidence capacity F_X(t)=2 sup mu(all packets), where mu is a finite nonnegative Borel measure on these configurations and its radius incidence (counted with multiplicity) is dominated by Lebesgue measure on I_t. Feasible sets for each fixed number of slots are closed: the maximum over finitely many eligible pairs of the covered margin at z, minimized over compact X, has the required nonnegative sign, or equivalently use compactness and a subsequence of covering pairs for each z.

**Theorem.** Choose any finite K and centers in X whose balls of radius at most 1/4 cover X (such a K exists by compactness). Then

    (t2-t1)/K <= F_X(t2)-F_X(t1) <= 4(t2-t1)  for t2>t1,
    F_X(1/4)=0, F_X(t)<=2t-S.

Moreover,

    B_N/N -> beta,
    beta=1/2 if lambda>=F_X(1/2),
    F_X(beta)=lambda otherwise, uniquely in (1/4,1/2).      (2)

The constant is effective whenever X has finite nets with known covering error and rational distances (or distances with certified approximations). In particular all fixed rectangular transverse boxes with computable aspect ratios have exact effective critical laws. The endpoint-packet LP does not assume any tensor structure in X.

For the slope lower bound, use 2K-slot packets with all radii equal r in (t1,t2], one full K-center cover on each side, and mass dr/(2K). Upper slope and F_X<=|I_t| follow by incidence as in the one-axis proof. The result is independent of attainment.

## 2. Necessity for arbitrary covers

The strong product metric is the maximum of the factor distances: a path in the product projects to factor walks, while shortest factor paths can be traversed simultaneously, padding the shorter walks by standing still. Thus every ball is a product of clipped intervals in the long directions and a transverse graph ball.

Take a subsequence with T=B_N and T/N->t<1/2. Restriction to any transverse vertex gives t>=1/4+lambda/2 by the binary periodic-anchor lower bound. Let s=2T-1, L=N-s and use two cores [0,L-1],[s,N-1] in each long direction. Choose one free long direction uniformly and independent uniform periodic anchor offsets in the other d-1 directions, giving M/2 disjoint slices P_N strong-product Q_N. Every ball meets at most one slice. The expected number of small radii r/N<S-t-eps meeting a slice is o(N); the O(eps N)+o(N) largest radii r/N>t-eps can be discarded. For all other radii, a direction is bad if its interval meets both cores, neither core, or only one core but is more than delta N away from that core's outer endpoint.

Exactly as proved in Section 3 of the [one-axis theorem](exceptional-axis-packet-law-agent10.md), every bad direction has anchor hit probability <=1-gamma for fixed eps,delta>0. A ball with k bad directions hits a slice while a bad direction is free with probability <=k(1-gamma)^(k-1)/d<=1/(gamma d). This uses only long coordinates, and is unaffected by Q_N. Some choice of the free direction and offsets therefore leaves all but O(eps N)+o(N) slices covered solely by nonexceptional balls, each flush to within delta N of one long endpoint.

Fix t' in (t,1/2), choose eta,eps,delta>0 small relative to t'-t, with eta>2delta. Move long projections flush, enlarge radii to r/N+eta, and map each transverse center by f_N. For any z in X, take a graph vertex y with d_X(f_N(y),z)<=eps_N. For any long point x in [0,1] take a nearest embedded path vertex. The original slice cover contains that vertex pair in some ball; the distortion and density estimates imply transverse distance from the mapped center to z is <=r/N+2eps_N. Long endpoint compression and rounding are absorbed by eta. Hence the enlarged slots cover [0,1] x X. Since every enlarged radius is <1/2, for each z both endpoint types are present and their maximal long projections overlap. This is exactly condition (1).

Give each good slice mass 1/N and independently smear each enlarged radius over the interval [r/N+eta,r/N+eta+1/N]. These intervals lie in I_t' and are disjoint except endpoints because integer burning radii are distinct. A ball contributes to at most one slice, so the resulting measure has incidence <=Lebesgue. It follows that F_X(t')>=lambda-O(eps) on passing to the limit. Send eps to zero and t' down to t. The slope continuity gives F_X(t)>=lambda.

## 3. Sufficiency for arbitrary compact X

Take t0<t<1/2 with F_X(t0)>lambda. Truncate an admissible packet measure to finitely many slots per packet, then scale it down slightly so its mass is still >lambda/2 and all bin incidence constraints have positive slack. Partition I_t0 into finitely many bins of widths <=h. Choose a finite h-net of X and quantize centers to it. Quantized center labels, side labels and radius-bin labels define finitely many packet types. Choose an actual representative of each positive-mass type.

Choose sigma>0 with t0+3sigma<t, h<sigma/10. Allocate floor(Nw) copies of each type of mass w using distinct integer radii from its bins shifted +sigma in normalized units. Incidence slack guarantees enough integer radii in every positive-width bin. Approximate each quantized center by a graph vertex y whose f_N(y) is within eps_N of it. For every graph vertex z, apply the representative packet to f_N(z). The enlarged radii absorb all center quantization, distortion and approximation errors. Any left group from one copy and right group from another copy of the same type satisfy the pair condition at z with radius-sum slack >=sigma N, for all sufficiently large N. Each group covers Q_N.

As in Section 4 of the one-axis proof, order even and odd binary words by Hamming-weight rank; neighboring ranks differ by at most E=4 binom(d,floor(d/2))=o(N). Form a stream of pairs of groups for each type. Between distinct streams insert E+1 pairs of buffer groups. Each buffer group now has K distinct radii from the spare top interval [t0+2sigma,t0+3sigma] times N, centered at graph approximants of a fixed K-center cover of X by radius-1/4 balls. Buffer groups cover Q_N for large N, and every buffer radius plus any main radius exceeds S N. The number of streams and K are fixed; o(N) buffer radii suffice. Select the first M/2 pairs and assign the two groups to the even/odd binary words of their rank.

For any transverse graph vertex, the maximum covering radii in any bit-flip neighbor groups sum to >=(N-1)/2. Realize long projections flush to the chosen endpoints. The one-coordinate repair proof applies without change: choose nearest long endpoints; if the largest radius in that group fails in one long coordinate, it is <(N-1)/4, and the neighboring group's maximum is >(N-1)/4 and covers the flipped coordinate and all unchanged nearest endpoints. This covers the full product with distinct radii <=ceil(tN)-1, yielding a burning schedule.

Finally, even if X has diameter greater than 1, for any fixed delta>0 a finite cover of X by radius-1/4 balls lifts to Q_N with o(1) metric error. Use finitely many distinct radii >=ceil(N/2) and <=ceil((1/2+delta)N)-1, centered at the midpoint on every long axis and at the transverse cover centers. They cover the full product, so limsup B_N/N<=1/2. Combining with necessity, strict monotonicity and continuity proves (2).

## 4. Effective computation from finite metric nets

Let Z be a finite eta-net of X, and bins [l_i,u_i] of mesh <=h partition I_t (endpoints assigned disjointly). Use centers in Z and slot labels (side, bin, center). A lower-LP configuration passes if for every z in Z there is a compatible opposite pair of slots with

    d_X(z,c)<=l_i-eta, d_X(z,c')<=l_j-eta, l_i+l_j>=S.

An upper-LP configuration passes if analogous inequalities hold with u_i+eta,u_j+eta and u_i+u_j>=S. Select one witnessing pair per net point. Thus every passing configuration contains a passing subconfiguration of at most 2|Z| slots. Only finitely many types need enumeration. The LP maximizes twice configuration mass with the uniform incidence bin-width constraints.

Let A_-,A_+ be the two finite optima. The lower configuration covers every point of X by the eta-net property; draw uniform radii within each assigned bin. Every actual continuum packet maps to an upper type by quantizing centers and binning radii, then deleting surplus slots (choose lexicographically the witnesses). Hence A_-<=F_X(t)<=A_+.

With q=h+2eta, for t-q>1/4 and t+q<1/2,

    F_X(t-q)<=A_-<=F_X(t)<=A_+<=F_X(t+q).                   (3)

For the left inequality, shift radii +q, bin them and quantize centers. Lower endpoints are >= original radii+2eta, making the conservative test pass. For the right inequality, realize each upper type by choosing its radii uniformly in the bins shifted +q. These are >= upper endpoints+2eta, so cover the full X after extending from the net. Incidence fits in I_(t+q). For rational distances all LP decisions and coefficients are rational. If only approximate distances are known, add their certified error to the conservative/optimistic margins and q; the same convergence holds. The gap in (3) is <=8q by the slope bound, and the strict lower slope gives an effective inverse. This is a finite algorithm, not a practical polynomial-time assertion in |Z|.

## 5. Corner bound for transverse boxes

Now X is a fixed j-dimensional box with positive sides alpha_i=2a_i. Write k=2^j and c(r)=2^(#{i:a_i<=r}). A radius-r slot can meet at most c(r) transverse corners, since it cannot hit both endpoints of any axis longer than 2r. Each packet covers all 2k combinations of one long endpoint and a transverse corner (except the zero-incidence radius 1/2 where the endpoint convention still requires both sides). Thus every packet's sum of c(r) over its slots is >=2k. Integrating gives

    F_X(t) <= integral_[b,t] c(r)/k dr,   b=S-t.           (4)

### Early anisotropic branch: exact for b>=max(a_i)/2

For each r in I_t, partition each axis with r<a_i into its two halves, and leave the other axes whole. Each resulting rectangular cell fits in a radius-r cube: its side is <=a_i<=2r on split axes, and <=2r on unsplit axes. There are k/c(r) cells, hence a group of that many equal-radius slots covers X. Give this group measure (c(r)/k)dr; its incidence consumes the radius inventory exactly. Its minimum radius is r.

The group-minimum density g(r)=c(r)/k is nondecreasing. On the lower half r<S/2 it satisfies g(r)<=g(S-r). Pair each such group to a matching group of minimum S-r, using the corresponding mass of the upper-half measure; pair every remaining upper-half group with an identical group at half its mass. This is a valid packet measure because paired minima sum to >=S and both groups cover X. Its objective equals the total group mass, namely the right side of (4). This proves the exact early anisotropic law. If max(a_i)<=1/2, it applies throughout t<=1/2-max(a_i)/2, including any number of distinct side-length thresholds in that region.

## 6. Every fixed number of equal axes, alpha<=2/3: explicit full law

Suppose a_i=a for all j axes and a<=1/3. Then the **exact capacity for all** 1/4<=t<=1/2 is

    F_X(t) = (t-max(b,a))_+ + (min(t,a)-b)_+/k,   k=2^j.    (5)

For b>=a/2 this is Section 5. If b<a/2, then t=S-b>a (since a<=1/3=2S/3). Use all radii r>=a as singleton groups, and construct groups with smaller radii as follows. For r in [b,a/2), let R=a-r and form a group of k slots: assign radius R to the even-parity corners of the transverse binary cube and radius r to the odd-parity corners. Place each slot flush to its corner (in every transverse coordinate). This covers X by the same nearest-endpoint repair: R>=a/2 covers all nearest choices; if an odd group fails on one coordinate, flip that coordinate, and r+R=a ensures the flipped coordinate is covered. Give each such group measure (2/k)dr, consuming Lebesgue incidence on both [b,a/2] and its reflection [a/2,a-b]. Remaining low radii [a-b,a] are at least a/2 and grouped into k equal-radius slots with mass dr/k.

The resulting group-minimum density is

    g(r)=2/k on (b,a/2),
         0 on (a/2,a-b),
         1/k on (a-b,a),
         1 on (a,t).

Its integral is (t-a)+(a-b)/k, the corner upper bound. Mirror dominance holds everywhere below S/2: in the first interval r<=a/2<=S-a, so its mirror is a high singleton with density 1>=2/k; in the gap the density is zero; in the remaining low interval below S/2 the mirror lies at least as far right, hence in the same interval or the high interval; for a high minimum below S/2 its mirror is also high. Pair groups by the same mirror construction of Section 5. This proves equality in (4), hence (5), even at t=1/2 (zero-radius endpoints have zero measure).

Define t0=1/4+lambda/2, t2=1/4+k lambda/2, tm=(k lambda+(k-1)a+1/2)/(k+1). Inverting (5) gives the **closed-form critical limit**

    beta = min(1/2, max(t0, min(t2,tm))).                   (6)

Indeed F is 2t-S when every radius spans the transverse sides (b>=a), (2t-S)/k when no radius does (t<=a), and (1+1/k)t-(1-1/k)a-S/k in the mixed branch. Saturation is exactly lambda>=1/2-(1-1/k)a. The earlier one-axis theorem is k=2. For j>=2 this is a new bounded-population critical law, not the thin-section volume law or the growing mixed-arity theorem.

The [integer diagnostic](../sims/exceptional_multi_axis_agent10.py) passed 135,928 density inventories, 415,844 exact mirror checks, 882,152 transverse point covers including 306,565 nontrivial parity repairs, and 10,000 seeded anisotropic nearest-corner tests. These check the algebra and finite geometry; the proof uses the continuum construction and is independent of sampling.

## 7. A new scalar radius-price certificate

Return to one exceptional axis, a=alpha/2 in (1/3,1/2), and t>a, b=S-t. The exact packet characterization gives a simple unconditional dual price:

    w(r)=2r for r<a,     w(r)=2-2a for r>=a.

Every feasible packet has total price >=2. If there are at least two high slots r>=a, each has price >=1. If there is exactly one high slot, the opposite group has only low slots and total capacity at least a by the scalar flow necessity, so the combined price is >=(2-2a)+2a. If there are no high slots, the compatible bipartite graph must contain two vertex-disjoint edges: otherwise all its edges share a vertex (take any edge ij; an edge i j' and an edge i' j would be disjoint). The maximum flow would then be bounded by that single slot's radius <a, contradiction. Two disjoint compatible edges have total radius at least 2S=1, hence price >=2.

Integrate the price using uniform incidence:

    F_alpha(t) <= a^2-b^2+(2-2a)(t-a).                     (7)

This can be combined with every preceding bound. In particular exact saturation is forced for

    lambda >= 1-3a+3a^2,

strictly improving the old corner threshold 1/2-a/2 for 1/3<a<1/2. At alpha=7/10 it gives 127/400=.3175 (previous weighted-slice threshold 51/160=.31875); at alpha=4/5 it gives .28; at alpha=9/10 it gives .2575. The price bound is not asserted attained. Its possible sharpness reduces to complete mixability of the low inventory left after removing symmetric complementary pairs.

Independent review should check the compact-metric approximation, the exact finite-net brackets, and the equal-axis packet pairing. The theorem supplies an exact effective value for every fixed compact transverse geometry; elementary formulas beyond the early anisotropic region and equal-axis alpha<=2/3 remain open.
