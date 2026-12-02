# Odd exclusive palettes, an exact three-sum obstruction, and a difference-index folding theorem

Agent17, 2026-12-02. Analytic companion to Haslegrave Q1/Q3 and Conjecture 4. All arguments below are finite and exact. Independent review and wider priority pending; no additional original-solution count. Definitions and source: [dossier](../README.md), [paired-carry theorem](exclusive-exponential-rate-agent22.md), [independent review and labelled-backbone lower bound](labelled-backbone-review-agent17.md).

## 1. Improved odd-index exclusive upper bound

**Theorem.** For any finite simple graph G of sum index s=2k+1>=3, with L=2^k,

    epsilon(G) <= L+(s-1)(3L/2-1).

The previous bound s(2L-1) is strictly larger for k>=1. In particular F(3)<=6 rather than 9. The general even-s bound is unchanged. For odd s the asymptotic leading coefficient is 3/4 of the previous upper bound.

**Proof.** Choose an injective integer sum labelling f, palette A of size s, and let a=min A. Pair the other s-1 colours into k groups. For each group consisting of two distinct sums, its potential graph on V(G) joins distinct vertices whose f-sum belongs to that group, including nonedges of G. It is a forest of paths: maximum degree two, and any cycle would alternate the two colours, whereas an alternating walk of positive even length moves the integer label by a nonzero multiple of their difference.

Construct low bits h_0(v) in [0,L-1] by the paired-carry construction: in ascending bit order, for each group's potential forest prescribe xor of its endpoint bits to be the desired edge indicator xor the known carry from lower bits. A prescribed xor on every edge of a forest is solvable by choosing a root bit and propagating. This makes the assigned bit of h_0(u)+h_0(v) exactly the edge indicator on all potential pairs of either colour in its group.

The potential graph of a is a matching. For each potential a-pair u,v let c=floor((h_0(u)+h_0(v))/L) be its carry (0 or 1) and e its actual edge indicator. Set top bits b(u),b(v) as follows: if e xor c=0, set both zero; otherwise set only the bit of the endpoint with smaller f-label to one. All vertices unmatched at colour a have bit zero. Set h(v)=h_0(v)+L b(v). The bit of weight L in h(u)+h(v) is exactly e on each potential a-pair; the low decisive bits remain unchanged.

Every marked vertex has f(v)<a/2, so no actual edge has two marked endpoints (all edge sums are >=a). Thus every actual pair-code sum lies in [0,3L-2]. On an actual a-edge it lies in [L,2L-1]: if c=1 no top bit is set and if c=0 exactly one is set. Consequently there are at most L distinct codes on a-edges. For any other colour the assigned low bit is one on all its edges. In [0,3L-1] each low bit is set on exactly 3L/2 integers (3L is a multiple of its period); the omitted endpoint 3L-1 has every low bit set. Thus at most 3L/2-1 distinct codes occur for each other colour.

Take F(v)=4L f(v)+h(v). This is injective, and every pair-code sum is in [0,4L-2], so integer division of F(u)+F(v) by 4L recovers the original sum, and remainder recovers its code. The appropriate decisive bit distinguishes all edges from nonedges with that original sum. Nonedges with original sum outside A cannot collide either. Translate all F values by a large common integer T, then add isolates labelled by all distinct edge sums. For sufficiently large T these are positive and disjoint from original labels, and sums involving an added isolate exceed every label. This is a genuine positive exclusive sum labelling with at most L+(s-1)(3L/2-1) added isolates. QED.

## 2. A connected bipartite graph with s=3 and epsilon=4

Use bipartition U_0,...,U_4 and V_0,...,V_4, with edge index pairs

    E={(0,0),(0,1),(1,0),(1,1),
       (2,2),(3,2),(3,3),(4,3),(4,4),(2,4),(2,1)}.

This is a square and a hexagon joined by a bridge. It has degree 3, so any sum labelling needs at least three colours. Cross-coordinate arrays

    U=(1,2,3,4,5), V=(0,1,2,4,3)

give U_i-V_j in {0,1,2} on every edge. Actual vertex labels can be f(U_i)=K+U_i, f(V_j)=-K-V_j for large K, ensuring global injectivity. Thus s=3.

Suppose an exclusive labelling had just three edge sums. Around the square, opposite-edge sum totals agree, and adjacent edge sums differ by injectivity. Two colours cannot alternate on a square, since the equality of opposite totals would force the colours equal. Hence there are exactly three colours there, one repeated on opposite edges; the other two sum to twice the repeated colour. The full palette is therefore an arithmetic progression a,a+d,a+2d, d>0.

Connected bipartiteness implies that all labels on U have a common residue mod d, and all labels on V have a complementary residue (mod d). Indeed each length-two walk changes the label by a multiple of d, and U and V are each connected by even walks. Choose residues r_U,r_V with r_U+r_V=a (possible by adjusting representatives by multiples of d). Write f(U_i)=r_U+d u_i and f(V_j)=r_V-d v_j. The cross edge condition in an exclusive labelling is exactly u_i-v_j in {0,1,2}; u_i and v_j are individually injective arrays.

Such a graph cannot have an induced cycle of length >=6. In a putative induced cycle choose a U vertex of minimum coordinate i, with two V-neighbours j<l. Then i-2<=j<l<=i. The other U-neighbour of V_j along the cycle has coordinate i'>i and i'-j<=2; hence 0<i'-l<=1. Thus it is adjacent to V_l, a chord for a cycle of length >=6. Contradiction to the induced hexagon. This proves epsilon>=4.

For the matching upper bound, take palette A={0,1,2,4} and coordinates

    U=(0,1,4,8,7), V=(-1,0,4,7,3).

Direct subtraction gives the row-neighbour sets {0,1}, {0,1}, {1,2,4}, {2,3}, {3,4}, exactly E. Define f(U_i)=K+U_i, f(V_j)=-K-V_j, with K large enough to exclude all same-side sums from A and ensure injectivity. Then translate and add four isolates as in Section 1. All four sums occur on edges. Thus epsilon=4 exactly.

Together with Section 1, 4<=B(3)<=F(3)<=6. This is an exact example, not a claim that either extremum equals four.

## 3. Conjecture 4 for arithmetic-progression palettes, with a bandwidth bound

**Theorem.** If an injective integer sum labelling of G has edge sums in an arithmetic progression of length ell>=1 and positive step d, then

    dif(G) <= bandwidth(G) <= 2 floor((ell-1)/2)+1.

In particular, for a graph admitting an optimal sum palette which is an arithmetic progression, Haslegrave Conjecture 4 holds. For even sum index in this class the stronger bound dif<=s-1 holds. More generally, if a sum palette A has at least two elements, its normalized span gives the bound with ell=1+(max A-min A)/gcd{a-min A:a in A}. This does not resolve Conjecture 4 for sparse non-AP palettes.

**Proof.** It suffices to obtain a separate integer ordering of each connected component and concatenate the orderings. Isolated vertices are trivial. Write the progression a,a+d,...,a+(ell-1)d. Along each edge, the residue modulo d changes by the involution r -> a-r. Thus a connected component uses either one residue r with 2r congruent to a mod d, or two complementary distinct residues. In the first case, subtract r and divide by d; all resulting edge sums belong to an interval of ell consecutive integers. In the second, the residue classes are bipartition sides. Subtract their respective representative residues and divide by d. This may create collisions across the sides, but translating one side by +K and the other by -K for sufficiently large K eliminates them without changing any edge sum. Again we have an injective integer labelling x with all edge sums in an interval [p,q], q-p=ell-1.

Set theta=(p+q)/4. Order the integers by increasing distance to theta, breaking ties in a fixed way. Every integer has finite rank, and the rank gap of two integers x,y is at most 2 floor(delta)+1, where delta=||x-theta|-|y-theta||: the integers between them in the ordering have distances in the closed interval between their two distances. They are contained in two closed real intervals each of length delta, each containing at most floor(delta)+1 integers. Subtract one from the total count to bound the rank gap. For an edge x,y,

    delta <= |(x-theta)+(y-theta)|
          = |x+y-(p+q)/2| <= (ell-1)/2.

Consequently its rank gap is at most 2 floor((ell-1)/2)+1. Restrict the ordering to the finite component (which can only decrease all rank gaps) and assign consecutive integer labels. Concatenating the component orders preserves these edge gaps. This is a bandwidth ordering of the asserted width, hence a difference labelling using at most that many distinct positive differences. QED.

## 4. Four exclusive colours for complete-rail strips with arbitrary rung deletion

The bipartite three-colour AP potential graph can be viewed, after a shift of the V coordinates, as a ladder strip with columns U_i,V_i: rungs U_i V_i and rails U_i V_{i+1}, U_{i+1} V_i. The statement here treats every finite strip with all rails present and any subset of rungs present; it does not treat arbitrary deletions of individual rail edges.

**Theorem.** Every such strip has epsilon<=4, with cross-difference palette {0,1,3,4}.

Assign rung differences r_i=2 if the rung is absent; for the present rungs alternate r_i=1,3, in their left-to-right order (regardless of intervening absences). Seek coordinates U_i=C_i+r_i/2, V_i=C_i-r_i/2. Set C_0=r_0/2. Choose center increments C_{i+1}-C_i=2 if the two rung values sum to 4, and 3/2 otherwise. The possible adjacent sums are 3,4,5: two adjacent present rungs differ; two absences both give 2; mixed pairs give 3 or 5. All U,V coordinates are integers, since the center increment has the appropriate half-integer part when the rung parity changes. Each array increases strictly (center increments >=3/2, rung half-difference magnitude <=1).

Each rung is recognised exactly by its r_i. The two cross differences of adjacent columns are (r_i+r_{i+1})/2 plus or minus the center increment; these equal {0,3}, {0,4}, {1,4} for rung sums 3,4,5 respectively. They are exactly the required two rails. For columns at distance at least three, center separation >=9/2 exceeds 4 minus the minimum average rung value and exceeds the maximum average rung value, so the two cross differences lie strictly outside [0,4]. For columns at distance two:
- if neither step is mixed (one absent and one present rung), center separation 4 and endpoint average between 1 and 3 imply both differences outside [0,4];
- if exactly one is mixed, center separation 7/2 and endpoint average in [3/2,5/2] give the same conclusion;
- if both are mixed, center separation 3 and endpoint average exactly 2 (either both absent, or consecutive present rungs separated by one absence with values 1,3) also give both differences outside [0,4].

Thus there are no unwanted cross edges. Large opposite shifts give global integer labels with no same-side edge-sum collision; translation and isolate addition give the stated exclusive labelling. QED.

This partial structural result covers strips with arbitrary rung deletions, but leaves individual rail deletions, non-AP three-colour palettes, and the exact F(3), B(3) extremal values open. No finite search is used in any of the four proofs.
