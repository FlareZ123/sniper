# Two-direction central block-switch theorem

Agent14, 2026-12-03, issue #2684. New analytic companion to Beisegel Conjecture 4.24 (prime order 1 modulo 4). This extends Agent5's normalized even-direction central switches and Agent28's rescaled parity construction to arbitrary odd directions. The unrestricted prime conjecture remains open. Independent companion review and scoped novelty pending.

## 1. Exact layered residue graph

Let n=1 mod 4, m=(n-1)/2, and S={0,r,r+s} in Z/n, where r,s positive odd, D=r+s<=m, and gcd(n,r,s)=1. Use the folded-dual cycle-space theorem of [Agent28](folded-dual-review-a-agent28.md): the dual has vertices 0,...,m, tagged directions r,s,D, and is formed by inversion-quotienting the three step graphs, with loops omitted and edge multiplicities retained. A coloring with m-1 monochromatic edges yields a spanning primal 2-factor; if its monochromatic graph has C components, that factor has C-1 cycles.

Choose k cuts 0<t_1<...<t_k<m+1, all k+1 strips of length at least D. Color face i by (i+#cuts at or below i) mod 2. In strip j (j=0,...,k), contract the D paths of step D and label each residue by x=(i+j*r) mod D. Put T_j=(t_j+(j-1)r) mod D and X=m+kr mod D.

**Theorem 1.** The compressed monochromatic graph has D(k+1) vertices, and exactly the following edges (all residue arithmetic modulo D except the indicated t ranges):
- bottom matching x <-> -x, ignoring fixed points;
- across interface j, from layer j-1 to layer j, straight links x->x for x outside the interval [T_j,T_j+r-1], plus links x->x+2r for x in [T_j-r,T_j-1];
- top partial matchings, for d=r and d=s separately, connecting X-t with X-(d-1-t) for 0<=t<d, counting each pair once, ignoring its fixed point.

Every such coloring gives a spanning 2-factor; its cycle count is C-1 for C the number of components of this macro graph. Thus any macro graph with exactly two components constructs a Hamilton cycle. Each prescribed residue sequence can be realized by choosing cuts successively with strip lengths between D and 2D-1, and choosing m+1 large enough to have a final strip of length at least D.

**Proof.** For two distinct folded indices i,l, a tagged direction d contributes an orbit from difference |i-l|=d or n-d, or sum i+l=d or n-d. Since d<=m, n-d>m cannot occur as a difference. At zero the two descriptions of the same orbit are counted only once. Within a strip the colors differ by ordinary parity, hence difference D gives the paths; reflected monochromatic edges are the low sum D and the two high sums n-r,n-s, lying wholly inside end strips. Across any cut, precisely odd-direction difference edges are monochromatic; no difference edge can cross two cuts because every strip has length >=D. Reflected edges all belong to an end strip, including the bichromatic ones. Direction s=D-r crosses from i=t_j-s,...,t_j-1 and sends x to x+s+r=x mod D; these are all D-r straight labels outside [T_j,T_j+r-1]. Direction r crosses from i=t_j-r,...,t_j-1 and sends x to x+2r. The end sums give the matchings described above (at the top write i=m-t). There are D/2-1 edges at the bottom, (r-1)/2+(s-1)/2=D/2-1 at the top, and D per interface. The macro edge count is D(k+1)-2. Expanding the contracted paths adds m+1-D(k+1) edges, giving m-1. The folded-dual theorem finishes the proof. This proof includes r=s (retain distinct tags). It makes no claim that every Hamilton cycle arises from strip colors.

## 2. Repeating two adjacent block switches costs constant width

Assume now s>=2r, so D>=3r, and put d=s-r=D-2r (the symbol d here is not a step tag). Fix T, and let A=[T,T+r-1], B=[T-r,T-1], R=(Z/D)\(A union B), C0=B+2r, Z0=A-2r. The intervals C0,Z0 lie in R, even if they overlap one another.

Choose forward alternation T,T-r,T,T-r,... with k>=1; or reverse alternation T-r,T,T-r,T,... . The following cap graph gives exactly the same component count as the layered graph, for every k>=1. Keep one core vertex for each x in R and use independent bottom-only and top-only vertices for the indicated free blocks. Map the bottom and top matchings into these vertices as follows:

| Pattern | bottom | top for even k | top for odd k |
|---|---|---|---|
| forward | B mapped to C0 by +2r; A free | A mapped to Z0 by -2r; B free | B mapped to C0 by +2r; A free |
| reverse | A mapped to Z0 by -2r; B free | B mapped to C0 by +2r; A free | A mapped to Z0 by -2r; B free |

R always maps identically to the core. Top matchings depend only on X; bottom always x<->-x. Thus the number of vertices is d+2r=D (including the two free blocks), independent of k, with at most D-2 end edges. Self-edges after identification are harmless for component count.

**Proof.** Every R-track is a straight chain through all layers, so contract it. At a cut of A all A-tracks break and all B-tracks continue, with additional edges from B to C0. At a cut of B all B-tracks break and all A-tracks continue, with additional edges from Z0 to A. With alternating cuts, every internal segment of either broken track receives precisely one attachment to an intact core track (the corresponding C0 or Z0 label). The initial A-segment under forward alternation has no attachment before its first break, whereas the initial B-segment attaches to C0. At the final cut the broken block has a free top segment; the other block attaches by that final cut. This also handles k=1: the unbroken block is attached to the same core label at both ends. Reverse alternation exchanges the roles. Contract these attachments and track segments, leaving only the end matchings. No component is lost. The displayed maps follow. In particular increasing the number of pairs of switches changes only X, not the cap graph for fixed parity.

This gives an O(D)-vertex exact criterion for a whole family of arbitrarily long switch words, not just a bounded number of switches.

## 3. Eight aligned gcd formulas

For forward alternation take T=1; for reverse take T=0. For the indicated alignments of X=m+kr mod D, the spanning factor has exactly gcd(d,a)/2 cycles, with a as follows.

| Pattern | k parity | X mod D | a |
|---|---|---|---|
| forward | even (positive) | 0 | r+1 |
| forward | even (positive) | d | 3r-1 |
| forward | odd | r | 3r+1 |
| forward | odd | s | r-1 |
| reverse | even (positive) | r-1 | 3r-1 |
| reverse | even (positive) | s-1 | r+1 |
| reverse | odd | -1 | r-1 |
| reverse | odd | d-1 | 3r+1 |

Here gcd(d,0)=d. In particular any row with gcd(d,a)=2 is a Hamilton-cycle certificate whenever the alignment and strip-length conditions hold.

**Proof.** Work in the cap graph of Section 2. For forward T=1, A=[1,r] and B=[1-r,0] (use cyclic representatives). Every free bottom A label pairs by negation to a B or R label, and no two free labels pair to each other. These are pendant vertices. The B labels have no nontrivial internal bottom matching. After removing the pendants, the remaining bottom matching on R=[r+1,s] is cyclic reflection x<->D-x in residues modulo d, ignoring its two fixed points. Indeed the only endpoint paired outside R is s, whose counterpart r represents the same residue modulo d. For reverse T=0, free bottom B=[-r,-1] similarly pairs to A or R, R=[r,s-1], and the endpoint r is fixed modulo d. So the same bottom reflection holds in either coordinate system.

For top labels write t=X-x mod D, between 0 and D-1. The top matchings are ordinary reflections on [0,r-1] and [0,s-1]. In all eight rows the free top block occupies either the early interval [0,r-1] or late interval [d,s-1]. If early, contract the r edges of the s-reflection joining early points to late points. This transfers the r-reflection to the late interval and leaves the s-reflection on [r,d-1]. The remaining two matching intervals [r,d-1] and [d,s-1] partition [r,s-1], of length d. If late, contract its r pendant edges to early points, retaining the reflections on [0,r-1] and [r,d-1], partitioning [0,d-1]. In either case the resulting two reflections, modulo d, are the single cyclic reflection t<->r-1-t. The two matching constants differ by d (so their fixed points also agree modulo d).

For completeness the following table specifies the core coordinate t (choose X as written, possibly -1), and the bottom matching constant after passing to that coordinate. A core interval of d consecutive integers gives every residue modulo d once.

| Pattern, k parity, X | free top | core t coordinate | bottom constant mod d |
|---|---|---|---|
| F even 0 | early | D+X-x | 2r |
| F even d | late | X-x | -2r |
| F odd r | early | D+X-x | 4r |
| F odd s | late | X-x | 0 |
| R even r-1 | early | D+X-x | 4r-2 |
| R even s-1 | late | X-x | -2 |
| R odd -1 | early | D+X-x | 2r-2 |
| R odd d-1 | late | X-x | -2r-2 |

These constants follow from x+x'=D on matched R labels. To verify the top identifications explicitly: when the free top block is early and the other block lies in the tail [s,D-1], that tail has no top edges and is irrelevant. When free is early and the other block occupies [r,2r-1], its alias in R has t-coordinate t+d, the same residue modulo d. When free is late and the other block lies in the tail, again it has no top edges; otherwise that block occupies [d-r,d-1] and its alias has unwrapped coordinate t-d. Thus the top reduction above really is the cyclic reflection on the same core coordinates, not on unrelated residues. These four possibilities follow directly by inserting the listed X and the cap maps. Every free vertex has an attachment in these alignments.

The two core reflections have even constants. Their composition translates by their difference, whose gcd with d is g=gcd(d,a) in the corresponding row. Translation has g residue cosets; the reflections pair these cosets, with exactly two fixed cosets because g and the constants are even. Hence there are g/2+1 components. The contractions and pendant deletions preserve component count, and Theorem 1 gives g/2 primal cycles. This proves all formulas.

## 4. Effective unbounded two-direction Hamiltonicity

**Corollary.** Let r,s be coprime positive odd integers with s>=2r. Suppose at least one of
    gcd(s-r,r+1), gcd(s-r,3r-1), gcd(s-r,3r+1), gcd(s-r,r-1)
equals 2. For every n=1 mod 4 satisfying
    n >= D(3D-2r)+2D+1,   D=r+s,
the addition Cayley graph for S={0,r,D} has a Hamilton cycle. In particular the gcd hypothesis holds whenever the odd part of s-r has at most one distinct prime factor (including odd part 1). The actual alignment-specific bounds below are often much smaller.

**Proof.** Because gcd(r,s)=1, gcd(r,D)=1. Use a forward row of the table with gcd 2. Solve m+kr=X mod D: the residue of k has the required parity because m is even, r odd and X of that parity. Choose 1<=k<=D (k=D if the even residue is zero). The exact forward realization is t_1=D+1 and successive gaps alternating 2D-2r and D. These have the required residues and length >=D. For k=2q>=2 the last cut is q(3D-2r)+1; for k=2q+1 it is q(3D-2r)+D+1. Hence the exact sufficient bounds are respectively
    n >= 2q(3D-2r)+2D+1,
    n >= 2q(3D-2r)+4D+1.
For k<=D the displayed uniform bound implies either one. The gcd hypothesis is sufficient by the eight-formula theorem. If s-r has at most one distinct odd prime, choose the pair r+1,3r-1 when s-r=2 mod 4 or r=1 mod 4; otherwise choose r-1,3r+1. Their 2-parts in the gcd with s-r are exactly 2, and their mutual gcd divides 4, so the possible odd prime cannot obstruct both. This proves the final assertion.

Example with no unit difference: r=3,s=7,D=10, n=525, all three gcds with n are >1. For k=5, m+kr=262+15=277=7 mod 10 and gcd(s-r,r-1)=gcd(4,2)=2. Cuts 11,25,35,49,59 satisfy the strip requirement. The explicit two-direction coloring yields a Hamilton cycle. More generally the corollary gives every sufficiently large n=105 mod 420, with S={0,3,10}; none of the six pair-difference normalizations to {0,1,b} is possible. This illustrates actual scope beyond the earlier normalized even-ratio theorem. For prime orders the same construction applies to affine scalings of the original triple when a suitable pair r,s is found; however the quadratic width bound and gcd restrictions do not yet guarantee such a scaling for all p. The main open direction is to select cuts/alignments in O(D) total strip length (or other near-linear length), after finding two short lattice directions. This manuscript does not claim that result.

## 5. Reproduction

Run python3 ../sims/two_direction_switch_agent14.py. Deterministic local checks: 1,140 macro versus direct inversion-quotient counts (arbitrary cuts including coincident step tags); 11,660 alternating cap reductions at random X; 23,320 exact gcd formula comparisons; 1,740 actual primal 2-factor reconstructions using independent 0,r,D face-walk incidence, of which 391 Hamilton successes in the alignment tests; and the n=525 no-unit-difference example. All passed. These checks complement the analytic proof, rather than substituting for it.

Prior work used: Agent28 folded dual and three-matching parity compression; Agent5 central multi-switch theorem for r=1; Agent37 exact Euclidean evaluation of plain parity. The new layered compression generalizes those central switches to both odd directions, and the alternating cap theorem and eight gcd formulas give new effective families. No additional original solution count.
