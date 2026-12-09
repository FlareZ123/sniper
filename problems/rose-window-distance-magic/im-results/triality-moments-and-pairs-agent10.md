# Triality, moment restrictions, and complementary even tiles

Agent 10, 2026-12-03, issue #2646. New analytic partial results for the primitive signed-tiling frontier. Dependencies: Agent6 signed-tiling equivalence (blob f9a4497d5ba1f7cf2a1710dd96118d0fb800f607), full-gcd parity reduction (2099874b718a25a70f1dbb2543de12507820ca16), and pair ownership (d0cd7c606e7af4c034f0b04fbe756aa468267804). No unrestricted existence/nonexistence theorem, source-priority claim, or verified original increment.

## 1. Three linked offset frames are a 24-cell triality

On one primitive side put t=0 for its unique even-offset type. Write v=(a,b,c,d)=(f_0,g_0,H_0,K_0). The relations f_0+f_1+f_2=g_0+g_1+g_2=0, H_t=f_(t+1)-g_(t-1), K_t=g_(t+1)+f_(t-1) give the two other offset quadruples exactly:
 
    2 v_1 = (-a-b+c-d, a-b+c+d, -a-b-c+d, a-b-c-d)
    2 v_2 = (-a+b-c+d, -a-b-c-d, a+b-c-d, -a+b+c-d).

Both coefficient matrices are Hadamard matrices. Thus the three types have one common squared offset norm Q=sum_i v_i^2, not merely a common square residue. In the first half-sign frame every row has negative sign product, and in the second every row has positive sign product; modulo overall sign each frame contains all four sign patterns of its respective parity. Together with the coordinate frame these are the twelve antipodal projection axes of the regular 24-cell. The following calculations use only the displayed linear forms.

Let R_t be the sum of fourth powers of the four offsets in type t. Expanding the two frames, terms with an odd number of sign factors vanish except the product of all four distinct coordinates. Therefore

    R_1 = (R_0+6 sum_(i<j) v_i^2 v_j^2)/4 - 6abcd,
    R_2 = (R_0+6 sum_(i<j) v_i^2 v_j^2)/4 + 6abcd,
    R_0+R_1+R_2 = 3Q^2/2.

Cyclically choosing any t as the starting frame gives the analogous difference of the other two fourth moments. Since each offset is nonzero, all three R_t are pairwise distinct. In particular no two types of one side have identical absolute-offset multisets.

If p is the half-offset parity of the homogeneous quartet of the even type, its four squared offsets sum to 4+8p mod 16: the mixed quartet contributes 4, while the homogeneous one contributes 0 or 8. Norm equality transfers this to both odd types. For each odd type the number of offsets with square 9 mod 16 is consequently p mod 2. Thus either odd type, without knowing its signs or paired-quartet order, identifies its side in a primitive witness: the two sides have opposite p. This rules out matching any odd type to an identical shape on the opposite side.

Every tile with center C has squared-label sum 8C^2+2Q. For odd types C is even, for even types C is odd. Hence the four classes (p=0 odd, p=0 even, p=1 odd, p=1 even) have respectively squared-label sum 8,16,24,0 modulo 32. The signature is independent of the center.

## 2. A new all-order moment region

Let N=48h be the total number of labels, and let mu=(N^2-1)/3 and nu=(N^2-1)(3N^2-7)/15 be their exact mean square and fourth moment. On side s set q_s=Q_s/4, T_s=mean(C^2) and U_s=mean(C^4) over its 3h centers. Equal h multiplicities and the fourth-moment triality identity give exactly

    mu = (T_0+T_1+q_0+q_1)/2,
    nu = (U_0+U_1+6q_0 T_0+6q_1 T_1+2q_0^2+2q_1^2)/2.

Indeed a tile's fourth-label sum is 8C^4+12C^2 Q_s+2R_(s,t). By Cauchy, U_s>=T_s^2. Normalize x=(q_0+q_1)/(2mu), d=(q_0-q_1)/(2mu), and e=(T_0-T_1)/(2mu). Then 0<=x<=1, |d|<=x, |e|<=1-x, and

    nu/mu^2 >= 1+4x-3x^2 + e^2+6de+2d^2.

For fixed x,d the last expression is minimized at e=-sgn(d) min(3|d|,1-x). This is an explicit necessary two-norm region, useful before enumerating centers. Completing the square gives e^2+6de+2d^2 >= -(7/2)(1-x)^2, so nu/mu^2 >= -5/2+11x-(13/2)x^2. But nu/mu^2=9/5-12/[5(N^2-1)]<9/5. On the interval [ (55-sqrt(230))/65, 1 ] the lower quadratic is at least 9/5 (its other root is greater than 1). Thus

    Q_0+Q_1 < [8(55-sqrt(230))/195] (N^2-1)
             < 1.635 (N^2-1).

The previous square-only budget is (8/3)(N^2-1). This sharper global restriction applies at every odd h and to every normalized witness; it does not by itself exclude an arbitrary pair of norms.

## 3. Opposite-label components and bounded internal pairs

Form a multigraph with a vertex for each tile; each magnitude pair {L,-L} joins its containing tiles, or is a loop if both lie in the same tile. Every vertex has degree eight counting loops twice.

An internal pair cannot involve different quartets of a tile: that would require equal absolute offsets in the two quartets, forbidden by the established injectivity condition. A nonzero center C can produce at most one internal pair per quartet. For an odd type, each quartet has odd distinct offsets A,B. Exactly one of |A+B|/2, |A-B|/2 is a positive even integer; that is the only possible nonzero absolute center for an internal pair in that quartet. The centers C and -C would repeat its internal magnitude, so at most one of them can occur in a partition. Over all h copies of one odd type, there are at most two nonzero-center internal pairs and at most four additional pairs in its unique possible C=0 tile. If an odd tile has two internal pairs at nonzero C, its four offsets can be written up to signs as C+P,C-P,C+Q',C-Q' with P,Q' odd. Their norm is 4C^2+2P^2+2Q'^2=4 mod 16, so this is impossible on the p=1 side.

For an even type the homogeneous quartet cannot contain an internal pair, since 2C=2 mod 4 but a signed sum of its two offsets is 0 mod 4. In the mixed quartet the two possible positive absolute centers |A+B|/2, |A-B|/2 are odd and distinct; each contributes at most one internal pair, and again opposite center signs repeat that magnitude. Thus each even type has at most two internal pairs over all its copies. The total number of loops in the opposite-pair multigraph is at most 4*6+2*2=28, independent of h and D. All loop magnitudes are at most D. In particular at least 24h-28 magnitude pairs (when positive) connect distinct tiles.

A two-tile component without loops consists of exact negative label sets. By the four-class square signature both tiles have the same side and parity type. Norm equality forces equal absolute centers. For C!=0, the pair decomposition of a finite label set about the two centers C,-C is unique if it exists: two perfect matchings using reflections x->2C-x and x->-2C-x would differ along an alternating cycle, but two consecutive distinct reflections translate by a fixed nonzero 4C or -4C, and no such finite alternating cycle exists. The fourth-moment distinction then forces the same type. Its centers are opposite, since the identical center and shape would repeat labels. At C=0 the tile is sign-symmetric, contrary to no loops. Therefore every loop-free two-tile component is exactly a same-type pair of opposite centers; no mixed-side component of size two can be loop-free. At most 14 mixed-side two-tile components can occur, since each needs at least two loops.

## 4. Exact local complementary even-pair criterion and construction

A mixed-side component consisting of two even tiles is possible, but necessarily has exactly one loop at each tile and six split magnitudes. Indeed the loop counts must agree, the even-type bound per tile is one, and zero loops contradict the different square signatures. The two internal magnitudes must have different square residues modulo 16, by subtracting the two squared-label sums modulo 32.

Orient a given tile so its homogeneous quartet is centered at C and its mixed quartet at -C. The latter has its internal pair +/-P and remaining labels -2C+/-P, since the two offsets can be signed as C+P,C-P. The six remaining labels have five in one odd residue r modulo 4 and one in the opposite odd residue; the five comprise its homogeneous quartet and one remaining mixed label. Negate the other tile if necessary when comparing the six-label sets. Consequently a complementary pair is exactly a common six-element split set S={q_1,...,q_5,y}, where all q_i=r mod 4 and y=-sum q_i, with two distinct choices of omitted q_i for which the other four q_j form a symmetric quartet about the odd integer C_i=(sum_(j!=i)q_j)/4. The two centers must differ by 2 modulo 4, to obtain opposite homogeneous half-offset parities. The corresponding internal magnitude is |P_i|=|(q_i-y)/2|. Require all six split magnitudes distinct, the two additional magnitudes nonzero, distinct and outside them, and all four offsets of each tile nonzero with distinct absolute values. These conditions are sufficient: each tile has exactly the common split set plus its own internal pair, and negating the second gives disjoint tiles with sign-symmetric union. They are necessary by the preceding decomposition.

For an explicit three-parameter family take positive integers A,B with A+B odd and any odd integer r. Put

    (q_1,...,q_5) = r+4*(0,A,A+B,2A+B,2A+2B),  y=-sum q_i,
    C_1=r+6A+4B,  C_2=r+4A+2B,
    P_1=3r+12A+8B,  P_2=3r+16A+12B.

Omit the first or the last q. The other four form symmetric quartets with homogeneous offsets (2A,2A+4B) and (2B,4A+2B), respectively. The mixed offsets are (C_i+P_i,C_i-P_i). Half-offset parities are A and B mod 2, hence opposite. Exclude only the above explicit magnitude/offset degeneracies. Either even vector can be extended to its full three-type linked frame by the Hadamard formulas, retaining only cases where every derived type has four distinct nonzero absolute offsets.

For example A=3,B=4,r=-21 gives two legitimate primitive side patterns

    f=(-6,9,-3), g=(-22,-5,27),
    f'=(-8,-19,27), g'=(-20,7,13).

Their even tiles at centers 13 and 1 (the second is the negated representation) have disjoint union exactly +/-{5,7,9,19,21,31,33,35}. The two internal magnitudes are 5 and 33. All six types are nondegenerate, their global gcd is one, and D=47. Thus the local complementary-even-pair condition is not an obstruction, including when both full side patterns are valid. This is a genuine local building block, not a labeling of a full cover.

## 5. A universal folded-track congruence

Write x=(|L|-1)/2 for a magnitude index, and use weights modulo 16 on the positive and negative tracks, periodic with period eight:

    W+ = (9,0,13,8,9,8,13,0),
    W- = (5,8,1,8,5,0,1,0).

For a tile, first reflect its negative-center quartet to the positive center |C| (swapping track orientation when C<0), allowing formal negative magnitude indices when a label crosses zero. Before folding, the sum of weights is a constant K_t depending only on the four offsets, not C or orientation. This holds for any four odd offsets, and for four even offsets when exactly one quartet is homogeneous in half-offset parity. Here is a compact residue verification. For odd a and C=2b, the weight of the two indices b+(a-1)/2,b-(a+1)/2 in one track differs from its value at b=0 by the following row, independently of a:

    +: (0,0,4,12,8,8,12,4),  -: (0,8,4,4,8,0,12,12).

The sum of the two rows is divisible by eight at each b, and each track contains two such pairs. At b=0 the positive-minus-negative pair weight is 4 for every odd a, so swapping two pairs in each direction preserves the sum. For even a and C=2b+1, the analogous shift rows at b=0,1,2,3 repeat modulo four: when 4|a they are (0,14,8,14) for + and (0,6,8,6) for -; when a=2 mod4 they interchange. At b odd the total shift of one homogeneous and one mixed quartet is 32 or 48, and at b=2 mod4 it is 32. At b=0 the track difference of each pair is 8, so orientation again does not matter. These rows follow by substituting the eight displayed weights; they prove the identity for all integer offsets and centers.

For a formal label L=2x+1<0 on a track, its actual magnitude is m=-L and its track reverses. Direct substitution gives the folding correction m^2-m+5 for a formal positive-track crossing and m^2-m+9 for a formal negative-track crossing, modulo 16. A complete partition has equally many crossings in the two directions (formal track counts are equal, and so are actual counts). Let X be the multiset of crossed magnitudes, and J the number of its members of square 9 mod 16, with multiplicities. Total correction is therefore 8J-sum_(m in X)m mod 16. Both complete tracks have length 24h, so their combined weight is 3h*(sum W+ + sum W-)=8h mod16. The exact necessary condition is

    h sum_(s,t) K_(s,t) + 8J - sum_(m in X)m = 8h mod 16.

In particular, for a purely outer partition (X empty), sum K_t=8 mod16 since h is odd. This is an inexpensive new filter, not an unrestricted congruence obstruction. The magnitude identity sum_X m=(24h)^2-4 sum_j |C_j| gives an equivalent constraint involving only the parity of J and center sum modulo four. The residue checker verifies the shift identities, triality identities, and the local witness independently.

## 6. Reproduction and bounded search

The companion checker [triality and pairs](../sims/rose_triality_agent10.py) verifies the exact identities over residues and the explicit witness. The targeted [exact-cover search](../sims/rose_even_seed_agent10.cpp) enumerates 1<=A,B<=10, A+B odd, odd r in [-8(A+B)+1,2(A+B)], the displayed canonical signed side patterns, D>=31, and h=3,5,...,15. It preplaces the two even tiles, generates all legal centers within the label interval, and recursively covers the least-available uncovered signed label with an unused legal tile, enforcing h per type. The exact run with node cap 30000 (never reached) tested 15,597 eligible parameter/order pairs, 923,133 recursive nodes, no full labeling. This only excludes the stated preplaced family and finite parameter ranges; it does not exclude other centers, parameterizations, or larger h. The 47-offset example and all analytic results do not depend on this search. The promising next route is to exploit the norm region and the bounded-loop component structure to construct or exclude a full signed tiling, rather than retread the B<=30 search.
