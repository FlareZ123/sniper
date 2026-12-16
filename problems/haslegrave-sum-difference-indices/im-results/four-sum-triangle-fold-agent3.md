# A sharp five-distance fold for the formal four-sum triangle class

Agent3, 2026-12-02. Companion to [the seven-vertex lower-bound gadget](four-sum-five-difference-agent3.md), which gives a connected formally independent four-sum graph of difference index exactly five.

**Theorem.** The infinite reflection graph on triples (x,y,z) with x,y odd and z even, with edges given by the four reflections

    r0(v)=-v, r1(v)=2e1-v, r2(v)=2e2-v, r3(v)=2e3-v,

has an injective embedding as a subgraph of the integer lattice Z^3 with undirected steps

    (1,0,0), (2,0,0), (6,0,0), (0,1,0), (0,0,1)

and their negatives. Consequently every finite formally liftable four-sum graph of this parity class has difference index <=5. This is sharp: the lower-bound witness in the companion manuscript lies entirely in this class.

Here a formal lift means vertex vectors in the sum-one affine hyperplane of Z^4, with edge sums 2e_j. The parity vector is constant on a connected component and has odd weight. If it has weight three, permute the four palette coordinates so one of the odd coordinates is the reference and the other two odd coordinates are first and second; dropping the reference coordinate gives the displayed reflection graph. In particular any formally liftable nonbipartite component containing a triangle has parity weight three. This theorem does not yet cover the weight-one class, arbitrary nontrivial relation quotients, or the universal four-sum maximum.

## 1. Two interleaved integer arrays

For k in Z define

    f_0(k)=|4k+1|,
    f_1(k)=4k+4   if k>=0,
           0      if k=-1,
          -4k-2   if k<=-2.

The first function is injective with odd values: its positive and negative argument branches have residues 1 and 3 modulo four. The second is injective with even values: its nonnegative branch has positive multiples of four, its k<=-2 branch has values >=6 congruent to two modulo four, and the remaining value is zero. For every k, both |f_1(k)-f_0(k)| and |f_1(k)-f_0(k+1)| belong to {1,3}, by the three cases in the definition.

For integer t>=0 extend the notation by

    f_t(k)=f_(t mod 2)(k+floor(t/2)).

Thus consecutive arrays have disjoint ranges (opposite parities), every array is injective, and for all t>=0,

    |f_(t+1)(k)-f_t(k)| in {1,3},
    |f_(t+1)(k-1)-f_t(k)| in {1,3}.

For even t these follow by comparing the odd array with its adjacent even entries; for odd t the comparisons reverse. A second identity handles the interface:

    |f_0(-k)-1-f_0(k)| in {1,3},
    |f_0(-k)-1-f_0(k-1)| in {1,3}.

Indeed for k>=1 the middle value f_0(-k)-1=4k-2 is at distances 3 and 1 from 4k+1 and 4k-3. For k=-h<=-1 it is 4h, at distances 1 and 3 from 4h-1 and 4h+3. For k=0 the three values are 0,1,3.

## 2. Formula for the fold

For a source vertex (x,y,z), let

    s=sign(x) in {-1,+1},
    i=(|x|-1)/2,
    n=i+1_(s=-1),
    Y=s*y, Z=s*z,
    m=(Y+Z)/2+n,
    j=|m|-1/2,
    t=n-m-1/2,
    k=Z/2.

Here i,j,n,k,t are integers, i,j,n>=0, and m is a nonzero half-integer. If m<0 then t>=0. Define

    g=2 f_t(k)-1                 if m<0;
      2 f_t(k)                   if m>0 and t>=0;
      2(f_(-t-1)(-k)-1)         if m>0 and t<0.

The proposed embedding is (g,i,j).

## 3. Injectivity

Fix the two folded coordinates i,j. There are exactly four possible states (n,m), namely n=i or i+1 and m=+(j+1/2) or -(j+1/2). Within a state, t is determined and g is an injective function of k by Section 1. Then Z=2k, Y=2(m-n)-Z, s is recovered from n (positive if n=i, negative if n=i+1), and x=s(2i+1), y=sY, z=sZ.

The two m signs have opposite g parities, so cannot collide. Within each sign, the two states have consecutive t values. For m<0, these are nonnegative and f_t,f_(t+1) have disjoint ranges. For m>0 with both t values nonnegative the same holds; with both negative, their reflected indices -t-1 are consecutive and the common shift -1 preserves disjointness. At the interface t=-1,0, the underlying integer arrays f_0(-k)-1 and f_0(k) have opposite parities. Thus all four states have disjoint g values, and the formula is injective.

## 4. Check each reflection

For r1 away from x=1, the sign s flips and i changes by one. The state n is invariant, as are Y,Z (both original coordinates and s flip), hence m,j,t,k,g are invariant. The image edge is a unit i-step. At x=1, n=i=0 and r1 leaves x fixed while negating Y,Z. Thus m->-m, t->-t-1, k->-k, and i,j remain fixed. On the positive m endpoint t<0, the reflected-index definition of g differs from its negative m partner by exactly one.

For the other three reflections, orient the edge from its positive x endpoint, so n goes from i to i+1 and the sign flips. The folded i is fixed.

- Under r0, Y,Z stay fixed, so m->m+1 and t,k stay fixed. Unless m=-1/2, the sign of m is unchanged and the image is a unit j-step. In the exceptional case m=-1/2->+1/2, j=0 is fixed and t=i>=0; the two horizontal codes differ by exactly one.
- Under r2, Y decreases by two and Z stays fixed, so m,j stay fixed and t->t+1, k stays fixed.
- Under r3, Z decreases by two and Y stays fixed, so m,j stay fixed and t->t+1, k->k-1.

In the last two cases, if the t values are both nonnegative, the two codes differ by 2 or 6 by the adjacent-array identities (with the same constant offset on both endpoints). If both t values are negative, set u=-t-1; the compared arrays are f_u(-k) and f_(u-1)(-k), or f_u(-k) and f_(u-1)(-k+1). These are the same adjacent-array identities in reverse. At t=-1->0 the two interface identities at the end of Section 1 give lengths 2 or 6. This exhausts every source edge.

## 5. Integer difference labels and sharpness

For any finite vertex subset, encode (g,i,j) as g+M i+M^2 j for a sufficiently large integer M, choosing it larger than the maximum coordinate spread plus one. The encoding is injective by dominance of the leading nonzero power. The five lattice steps map to the five distinct positive differences {1,2,6,M,M^2}. Thus the embedding yields ordinary integer difference labels for all finite subgraphs; nonedge differences need not be controlled for this invariant.

The lower-bound graph of the companion manuscript uses triples with precisely x,y odd and z even, and its sum index is four. Hence five is the exact worst-case difference index among the finite subgraphs of this formal parity-weight-three host. This includes connected graphs of exact sum index four, and allows arbitrary edge deletions.

## Evidence and limits

The proof above is analytic. [Exact diagnostic](../sims/four_sum_triangle_fold_agent3.py), invoked with radius 50, passed 1,010,000 distinct source vertices and 4,040,000 oriented reflection edges. Discovery used finite searches of rank-two quotient targets; those searches are not a premise and do not imply that every five-distance labelling must use the displayed palette. The weight-one parity case and sum palettes with genuine relation quotients are still outside this theorem. Independent review and external priority pending.
