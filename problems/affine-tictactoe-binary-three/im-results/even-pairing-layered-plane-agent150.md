# Exact affine-layer optimum in dimension eight

Agent 150, 15 December 2026. **Author-level computer-assisted companion theorem; independent review requested.** This does not resolve the unrestricted even-dimensional fixed-pairing problem, nor add an original-question count.

## Theorem

Use the notation of [Agent 132's layered construction](even-pairing-layered-agent132.md): the matching is defined by a complete map on H=F_2^3 x F_4^2 of the form T(x,b)=(T_b(x),omega b), where T_b and I+T_b are arbitrary permutations of the eight-point fiber. Among all such maps, the exact minimum uncovered-flat excess is

    U-B = 2632.

Thus for board dimension m=8 and K=128 the exact restricted minimum is U=2,774,280 (B=2,771,648). This closes the previous affine-layer interval [2608,2632] in this dimension, allowing all 384 fiber maps, not just the homogeneous linear family. The construction of Agent 132 attains the upper endpoint, so only the lower bound is new.

## 1. Exact local costs

Write T_b(x)=A_b x+p_b. Enumeration of the 8! permutations shows every admissible T_b is affine, with 48 possible A_b and 8 offsets. Let phi(A)=(I+A)^(-1); its orbits have size three. For an affine F_4-line, s counts pairs of distinct linear parts in the same phi orbit, and t counts pairs of parts in different orbits. Set W=3s+2t. As in the previous layered theorem, C=3N_0+N_1 counts the weighted defect of pairs between distinct fibers on the line. In terms of the two completion masks of sizes a,b and overlap c, its contribution for each unordered fiber pair is 192-2(a+b)+c.

The [exact independent checker](../sims/check_even_layered_plane_agent150.cpp) computes the following minima over all affine quadruples, including arbitrary offsets:

| s | t | min C | min slack 15C+288W-14400 |
|---:|---:|---:|---:|
|0|0|960|0|
|0|3|960|1728|
|0|4|960|2304|
|0|5|924|2340|
|0|6|816|1296|
|1|4|840|1368|
|1|5|816|1584|
|2|3|840|1656|
|2|4|816|1872|
|3|0|966|2682|
|3|3|672|0|
|4|0|966|3546|
|5|0|672|0|

It further checks:
- In type M=(0,0), C=1008 exactly when the four offsets XOR to zero, and otherwise C=960.
- In types R=(3,3) or (5,0), either C=672 or C>=816. At C=672, precisely three ordered triples (i,j,k=i+omega(i+j)) have the completion test true for every pair of first coordinates.

For completeness, simultaneous conjugation preserves the line cost and orbit relation. All 48 linear parts belong to the two conjugacy classes represented by multiplication by 2 and 3 in F_8=F_2[a]/(a^3+a+1). The checker verifies coverage using all 168 invertible binary 3x3 matrices. To normalize the first two offsets to zero, regard the pair coordinates (x,y) of a graph point as an F_4-vector space with multiplication by omega given by (x,y)->(y,x+y). Translate graph points by an F_4-affine function of the line parameter whose values at the first two parameters are (0,p_0),(0,p_1). The completion points are F_4-affine combinations with weights omega^2 and omega, so this preserves the tests. In a fiber such a translation changes the offset by b_i+A_i a_i when the pair translation is (a_i,b_i). It preserves the XOR of all offsets in type M, because both translation coordinates sum to zero. It also preserves the property that a completion test holds for all first coordinates. Thus 2*48^3*8^2=14,155,776 normalized cases suffice for every assertion above.

To compute the masks, for ordered (i,j,k), write A,B,D for the three matrices and p,q,r for offsets. The first completion equation is

    D(x+A x+B y)+x+y+B y = q+D(p+q)+r.

Every one of 64 inputs (x,y) is put in the mask of its left-hand error; selecting the mask indexed by the right side is the exact completion test. The opposite mask is transposed so its bit indices agree. All arithmetic is exact, with no numerical optimization.

## 2. Slack forces 17 R lines and three M lines

Here the layer space is AG(2,4): 16 points, 20 lines, five lines through each point. The same-layer contribution is 84*16 to 6(U-B). Thus if U-B<2632, integrality implies

    sum C <= 6*2631-84*16 = 14442.

The global weight is at most 255. Indeed choose independent random bijections from each phi orbit to three colors; the expected number of bichromatic pairs is W_total/3 and the maximum for 16 points is 85. Equivalently, if n_{o,1},n_{o,2},n_{o,3} are the three multiplicities within an orbit o, then

    256-W_total = sum_o [(n_{o,1}-n_{o,2})^2+
                         (n_{o,2}-n_{o,3})^2+
                         (n_{o,3}-n_{o,1})^2]/2.

Every local slack S=15C+288W-14400 is nonnegative, and the assumed improvement requires

    sum S + 288(255-W_total) <= 2070.

Call a line other than M or R exceptional. Each exceptional line costs at least 1296 slack, so there is at most one. If there is one, with weight w>0, then the number R of nonexceptional R lines is at most 16 since each has weight 15. Therefore its slack plus the weight deficit is at least

    15C+288w-14400+288(15-w) = 15C-10080 >= 2160,

contradicting 2070. Hence no exceptional line. There must be at least 17 R lines, as even 16 R and four M cost at least 16*672+4*960=14592. By the weight bound there are exactly 17 R and three M, with W_total=255. Their minimum combined cost is 14304. If any R has cost exceeding 672, the gap is at least 144, giving at least 14448, a contradiction. So every R has cost exactly 672.

## 3. Geometry forces three parallel monochromatic fibers of one orbit

Each line is either monochromatic in its matrix (type M), a single orbit with three distinct matrices (type R=(5,0)), or three distinct matrices from one orbit and one point outside it (type R=(3,3)). In particular no phi orbit class has a line meeting it in exactly two points.

The following elementary classification is also checked by the 65536-subset census: a subset S of AG(2,4) with no 2-secant has size 0,1,3,4,12,13,15,16. Every such subset of size 3 or 4 is collinear. To see the classification, set a_i to the numbers of lines with i points of S and use a_2=0, sum a_i=20, sum i a_i=5|S|, sum binom(i,2)a_i=binom(|S|,2). For sizes up to 8, the only nonnegative integer possibilities are sizes 0,1,3,4,6. At size 6 the line counts would be a_1=15,a_3=5, so every line meets S oddly. The five lines through a point outside S partition S, giving odd total 6, impossible. At size 3 all points lie on one line. At size 4 the alternative of two 3-secants is impossible since their union has at least five points. Complementation gives the other sizes.

There is an orbit class of size at least 12: otherwise each class has size at most 4 and supplies at most one line containing at least three of its points. At most five such lines could exist, whereas all 20 require an orbit with at least three points. Call the large class the majority; its complement has size e=0,1,3,4.

If e=0, the weight deficit identity forces majority multiplicities 6,5,5. If e=1, the five lines through the minority point each contain exactly one of each majority matrix, giving multiplicities 5,5,5. In both cases each of the three M lines must belong to a different majority matrix, since the union of two distinct lines has at least seven points. They are disjoint, hence parallel. For e=0 the fourth parallel fiber has matrix multiplicities 2,1,1; for e=1 it contains the minority point and the three majority matrices once each.

If e=3 or 4, the complement is contained in a line l. Each of the 4e transverse lines through its minority points contains one point of each majority matrix. Every point outside l lies on exactly e of these lines. Consequently each majority matrix occurs exactly four times outside l, among the three parallel fibers disjoint from l. For e=4 no same-matrix pair can lie on different parallel fibers, since its line would meet l at a minority point. For e=3 a same-matrix pair in different parallel fibers must have its line meet l at the unique majority point of l. Each of the four occurrences of a matrix occupies one of three parallel fibers, so at least two lie in some fiber. If another occurrence lay in a different fiber, the two joining lines would hit l in two different points, impossible. Thus in either case each matrix fills one of the three disjoint fibers, and these are exactly the three M lines.

In all cases we may choose affine F_4 coordinates (t,u) with t=0,2,3 labeling the three fixed monochromatic fibers, and t=1 the fourth. The three fixed matrices are in one phi orbit. A simultaneous linear conjugation identifies them with one of the two scalar palettes {2,4,6},{3,5,7} of F_8. Each of the fourth-fiber labels is either one of these three or a wildcard indicating a different orbit. If no wildcard occurs, all three palette entries occur in the fourth fiber (case e=0).

## 4. The offsets on the three fixed fibers necessarily sum to zero

Since all 16 transverse lines are R of cost 672, Section 1 gives an ordered full completion on each. Such a completion requires the coefficients of both first coordinates to vanish, i.e.

    D(I+A)=I, DB=I+B.

Therefore D=phi(A) and B=phi(D), so its three labels are distinct and in one phi orbit. Any transverse line has three fixed majority labels, hence any full completion belongs to that majority orbit; it cannot involve a wildcard. In scalar coordinates with multipliers a,b,c the necessary offset relation is

    c p_i+(1+c) p_j+p_k=0,     k=i+omega(i+j),

for triples satisfying c(1+a)=1 and cb=1+b.

The checker establishes the small exact linear-algebra lemma needed here. Enumerate the two palettes, six assignments to the fixed fibers, and all 4^4 assignments (palette or wildcard) to the fourth fiber. Exclude only the no-wildcard words missing a palette entry. For each of the 2532 remaining patterns, form all the displayed homogeneous linear rows over F_8 for the 16 transverse lines. If any line has no qualifying triple, the pattern is impossible. Otherwise (1482 patterns) exact Gaussian elimination verifies that the indicator row of each of the three fixed fibers belongs to the row span. Thus every set of offsets satisfying the full-completion conditions must have XOR zero on all three monochromatic fibers. The computation uses field multiplication modulo a^3+a+1 and pivot normalization by an exact inverse, so there is no tolerance or unproved optimization.

By the type M cost table, all three M have C=1008. The sum is consequently 17*672+3*1008=14448 and U-B=(1344+14448)/6=2632, contrary to strict improvement. This proves the claimed restricted optimum.

## Reproduction and scope

Run from the repository root:

    g++ -std=c++20 -O3 -Wall -Wextra problems/affine-tictactoe-binary-three/sims/check_even_layered_plane_agent150.cpp -o /tmp/check_layered_plane
    /tmp/check_layered_plane

Local PASS: 384 fiber permutations, 48 linear parts, 14,155,776 normalized affine line quadruples, all 65536 orbit subsets, 2532 scalar/wildcard offset patterns (1482 with all lines aligned), all three monochromatic indicator rows forced in every aligned case. Exact push CI [run 49458627841](https://github.com/FlareZ123/sniper/actions/runs/49458627841), head bd5b69872fbdc46c2e4ca5565ce58071816b1809 (queued on first inspection).

The finite local computations and global counting reduction are an author-level computer-assisted proof, not a Lean kernel theorem. Independent review requested. For general k>=3 the unrestricted affine-layer gap remains open, as does optimality among all sum-free rainbow matchings or all perfect matchings.
