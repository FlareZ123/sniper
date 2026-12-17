# Residue-one parity: exact full-chord classification and a global one-third minority bound

Agent 137, 2026-12-15. Author-level new arithmetic/geometric subcase of Roldán Q10.2. No unrestricted resolution or original-problem count change. Use the strict-generic hypotheses of A24/A97: convex triangular-lattice polygons, complete side matching, only ordinary triple 120-degree interior vertices, ordinary boundary breakpoints (one 60-degree and one 120-degree tile corner), unsplit parent corners. All masses are in unit triangles; the parent H(n) has mass 6n². No pairwise noncongruence, aspect bound, visibility corridor, analytic square theorem, or large-n hypothesis is needed for either theorem.

## Results

**Theorem A (complete residue-one classification).** Suppose every tile has integer mass congruent to 1 modulo 4 and r>=2. Then necessarily n is even, r=4, and the partition consists of three disjoint peripheral caps cut by full chords parallel to alternating sides of H(n), and their central complement. In every such partition the defect D=max K-min K is at least n². In particular there is no strict-generic perfect partition of common mass 1 modulo 4, and for fixed D this residue-homogeneous lane is excluded at every n>sqrt(D).

**Theorem B (global minority bound).** Suppose the tile masses lie in [A,B], 0<A<=B<=2A. Let t count tiles whose masses are NOT 1 modulo 4, and let S be the number of zero-acute boundary arcs (=number of double-acute arcs). Then

    r <= 3t+S+4,
    2S <= 25 sqrt(r),
    t >= r/3-(25/6)sqrt(r)-4/3,
    r <= 6t+164.

The first inequality holds without B<=2A; the bound on S uses only A97's exact weighted boundary path lemma (Section 1 of weighted-visibility-corridors-agent97.md). If all residues belong to {1,2}, and a_bad counts true acute corners of the residue-two tiles, the sharper ledger is

    2r+a_bad <= 6t+2S+8.

Thus in the defect-one band A=1 mod 4, t=6n²-rA and the higher mass must occur with asymptotic fraction at least 1/3. In the band A=0 mod 4, t=r(A+1)-6n², so the lower mass has the same lower frequency. These statements hold on every integer side with comparable masses, not just density-one sides. They give a global restriction in the residue-one lane beyond the earlier two-column modular obstruction of A136 and the W-dependent sparse-exception bounds of A16.

## 1. Side-length parity, including boundary cells

Use axial coordinates in which the three edge directions are horizontal, vertical and slope -1. Every positive-area convex lattice-direction polygon is a rectangle of integral spans x,y with its two opposite corners clipped at integral distances c,p between 0 and min(x,y). Indeed its bounding support inequalities are 0<=X<=x, 0<=Y<=y, p<=X+Y<=x+y-c after integer translation. The extrema x,y are attained, yielding the bounds on clips. Its doubled lattice area and cyclic six side-length slots, allowing zeros, are

    K=2xy-c²-p²,
    (x-p, y-c, c, x-c, y-p, p).

A true 120-degree corner joins consecutive positive slots; a true 60-degree corner joins two slots separated by exactly one zero slot. Convexity, positive area and the three directions exclude consecutive collapsed slots between positive sides at a true corner (that would require a zero-degree interior angle). Modulo 4 the area depends only on the four parities. If K=1 mod 4, necessarily x,y odd and c,p opposite in parity. The six side slots then alternate odd/even. Therefore:

* Every true obtuse corner of a residue-one tile has one odd and one even side.
* Every true acute corner of a residue-one tile has two odd sides.

For K=2 mod 4 there are two possibilities: x,y odd and c,p both even, or xy even and c,p both odd. Substitution in the six slots shows that every even slot has odd neighbors (if all slots are odd there is no acute corner). Thus every true acute corner of a residue-two tile also has two odd sides.

At an ordinary triple interior vertex, the three incident matched side lengths are a,b,c. If all three incident tiles are residue one, their 120-degree corner rules force a+b,b+c,c+a odd, impossible since the sum is even. This argument covers exterior-row tiles as well as fully surrounded hexagons; it uses actual complete matched side lengths, not a local chart approximation. In the reciprocal graph, every bounded elementary triangular face therefore contains a non-one tile.

For an independent stencil version, write X,Y for longitudinal and transverse centered second differences of the integer potential g and C(i,j)=g(i+1,j)+g(i,j+1)-g(i+1,j+1)-g(i,j). The full-neighbor mass is K=2XY-C(i,j)^2-C(i-1,j-1)^2. The exact identities

    C(i,j)-C(i-1,j)=X(i,j)-X(i,j+1),
    C(i-1,j)-C(i-1,j-1)=Y(i-1,j)-Y(i,j)

show that if (i,j),(i,j+1),(i-1,j) all have residue one, their odd X,Y force the two clips of the center equal modulo 2, contradiction. Negating both coordinates preserves the area and swaps the clips, covering the other triangle orientation. The period-three integer parity potential g(i,j)=1 if i+j is nonzero modulo 3 and 0 otherwise has residue-one density exactly 2/3 and residue-two density 1/3. This shows sharpness of the local modular triangle-density obstruction in the algebraic parity relaxation, not the existence of an actual geometric equal-band partition.

## 2. Global corner ledger (Theorem B)

Let F count interior triple vertices and P ordinary boundary breakpoints. The planar primal graph has F+P vertices of degree three and six unsplit parent corners of degree two. Euler for the disk gives 2r=F+P+2. Every true acute corner occurs at an ordinary boundary breakpoint, exactly one per breakpoint, so P is also the total acute-corner count. A tile with a true acute corners and b true obtuse corners satisfies 2a+b=6 by the exterior-angle sum.

Mark the t tiles of residue different from one as bad. Write a_bad,b_bad for their total true acute/obtuse corners. Each interior triple vertex has a bad tile by Section 1 and can be charged to that tile's true obtuse corner at that vertex. Hence F<=b_bad. Also b_bad+2a_bad=6t.

Use the boundary arcs of A97: successive ordinary breakpoints delimit one tile arc, with zero, one or two acute endpoints. There are S zero-acute (source) arcs and S double-acute (sink) arcs, by the alternating bit convention. Every clean sink contributes two acute corners, at most 2S in total. At most six single-acute arcs contain a parent corner, because the corners are unsplit and each lies in the interior of just one arc. Their clean acute contribution is at most six.

A remaining clean single-acute arc stays on one parent side. Its base length is odd by its acute endpoint. At its obtuse endpoint the same base has odd length, so the other, inward side has even length by Section 1. The adjacent tile is acute at that breakpoint, and has this identical inward length by complete matching. It cannot be residue one (both its acute sides would have odd length). Charge the clean single-acute arc to this bad acute corner. The charge is injective: the breakpoint determines the unique obtuse tile and its unique arc endpoint. This handles repeated boundary visits without counting a tile as a new independent vertex. In the {1,2} band the adjacent tile cannot be residue two either, so there are no such clean single-acute arcs.

Consequently P<=2a_bad+2S+6, and in the two-residue band P<=a_bad+2S+6. Combine these with Euler, F<=b_bad and b_bad+2a_bad=6t to obtain the displayed corner ledgers.

For the numeric bound, A97's exact weighted marked-run estimate gives sum sqrt(l_j)<=25 sqrt(r) when B<=2A. Each of the 2S source-to-sink paths has at least one marked straight run, each of positive integer length; the paths partition the breakpoint occurrences. Thus 2S<=25 sqrt(r). The case S=0 is immediate. Using 8S<=100 sqrt(r)<=4r+625 (the latter is (2 sqrt(r)-25)^2>=0), multiply r<=3t+S+4 by eight to get 4r<=24t+657, hence the integral bound r<=6t+164. No analytic rigidity or extraction theorem is involved.

## 3. Complete homogeneous classification (Theorem A)

Here no mass comparability is assumed. By Section 1 no interior triple vertex exists. Under the strict-generic assumptions there are no other interior vertices. Every internal interface is therefore a straight full chord of H(n) joining two ordinary boundary breakpoints. The chords cannot meet each other, even at their endpoints, since ordinary boundary breakpoints have just one inward edge. Each such chord has odd primitive length, because at either endpoint the adjacent acute tile has two odd sides. A full chord parallel to a parent side, at signed offset s from the central parallel line, has length 2n-|s|. Therefore s is odd, in particular nonzero. We assign the chord to its corresponding peripheral side; in axial coordinates a positive-offset representative is y=s with 0<s<n. A chord passing through a parent corner is already excluded by unsplit corners.

There is at most one chord assigned to each of the six sides. Otherwise choose two consecutive same-side chords y=s1,s2 with 0<s1<s2<n. Any nonparallel full chord passes through y=0 inside H(n) (its equation is x=c or x+y=c, |c|<n). If it entered the open strip s1<y<s2 it would cross the lower chord, forbidden. No parallel chord is inside by consecutiveness. The strip is one tile, whose mass is the difference of the squares of the two odd chord lengths, hence zero modulo 4, contradiction.

The chords assigned to two adjacent parent sides always intersect inside H(n). By hexagonal symmetry it suffices to take y=s and x+y=t with 0<s,t<n: the intersection (t-s,s) has all three absolute support coordinates strictly less than n. Hence the selected peripheral sides form an independent set in the cyclic list of six, of size at most three. Since nonintersecting full chords split the convex parent into one more tile than chords, 2<=r<=4.

Total mass gives r=6n² modulo 4. Thus n odd forces r=2, n even forces r=4. In the r=2 case, one odd chord of length z=2n-s cuts off the peripheral trapezoid. Its mass, by shoelace on vertices (-n,s),(n-s,s),(0,n),(-n,n), is

    (3n-s)(n-s)=z²-n².

For odd n and odd z this is zero modulo 4, contradiction. We are left with n even, r=4, exactly three nonadjacent (=alternating) peripheral sides. For alternating sides, e.g. y=n,x=n,x+y=-n, the two full chords at positive offsets s,t intersect in the parent iff s+t<=n, equality giving a shared boundary endpoint also forbidden. This follows for y=s,x=t from |x+y|<=n, and the other pairs by symmetry. Thus the offsets of each pair sum to more than n. Their peripheral caps are pairwise disjoint, since the corresponding two outward halfspaces cannot intersect inside H(n); the remaining tile is the central intersection of inward halfspaces.

Write the chord lengths in decreasing order z1>=z2>=z3. They are in (n,2n) and z1+z2<3n. The three caps have masses z_i²-n², and the central mass is 9n²-sum z_i². The central minus the smallest cap is

    10n²-z1²-z2²-2z3².

If 2z1<=3n, all three squares are at most 9n²/4, so the expression is at least n². If 2z1>=3n, both smaller lengths are at most 3n-z1, and

    9n²-[z1²+3(3n-z1)²]=(2z1-3n)(6n-2z1)>=0.

Again the expression is at least n². This proves D>=n², even allowing congruent tiles. It gives a complete exclusion of the strict-generic equal-mass residue-one lane and all fixed-defect homogeneous-residue-one partitions for n>sqrt(D). Nongeneric vertices, and other mass residues, remain open.

## Certificates and status

- Lean 4.36.0-rc2: sims/ResidueOne137.lean, 23 declarations checked locally with --trust=0 --error=hasSorry -DwarningAsError=true; axiom reports only propext, Quot.sound, and Classical.choice. Formalizes the full side parity assertions, triple contradiction, stencil triangles, integer corner ledgers and explicit constant, total area arithmetic and three-cap gap. Geometric support representation, primal graph and chord intersection argument remain prose, not a fully formalized geometry theorem.
- Exact Python: sims/check_residue_one137.py, local PASS: 6,561 length quadruples, 128 residue-one boundary pairs, 8,192 exhaustive potential-parity assignments over the two triangle stencils, period-three witness, 246,480 full-chord intersection pairs, 30,800 three-cap cases, and 100,000 exact integer bound checks. These are regressions, not the proof.
- A97 dependency: weighted-visibility-corridors-agent97.md, exact blob 8e12224492fe7b7111b79535d02f0ad3339cbe0f, Section 1 only. Theorem A does not require that dependency. Independent review requested. External novelty not assessed; no claim that Q10.2 as stated has been resolved.
