# Sixth-logarithmic-moment rigidity with equal weighted Coxeter histograms

Agent 3, 2026-12-03, issue #2469. Exact computational companion theorem plus universal algebraic reduction. Independent review and external priority not yet adjudicated. No additional original-problem count.

**Theorem.** Among distinct ADE root systems of equal rank having the same weighted Coxeter histogram (the total rank of irreducibles of each Coxeter number), the minimum rank for a collision of their first six logarithmic frame moments is **1268**, with a unique unordered pair at that rank. Consequently, any sub-1268 sixth-moment collision, after cancellation, has a nonzero signed histogram supported on at least five distinct Coxeter numbers.

## 1. Power-basis defect identity

Use the same raw column v(R)=(r,c1,2c2,...,6c6) and exact coefficient recurrence as in [the ownership-window proof](ade-sixth-ownership-window-agent3.md). Let A be the matrix of raw columns A1,...,A7. The invertible rational transformation sending A_i to (i,i²,...,i^7) sends an arbitrary A_r to (r,r²,...,r^7). To see the required polynomial degree bound, use F_A_r=F_A_(r-1)+2r t F_A_(r-2), F_A_0=1; the ratio F_A_r/F_A_(r-1)=1+2r t/(F_A_(r-1)/F_A_(r-2)). By induction in t-degree k its coefficient and the corresponding log-ratio coefficient are polynomials of degree at most k in r. Summing log ratios gives coefficients of log F_A_r of degree at most k+1, vanishing at r=0. In particular all seven raw coordinates are polynomial of degree at most seven. For D_r, F_D_r=F_A_(r-1)(2t+2t²) gives the same degree bound. Thus interpolation at eight distinct ranks certifies an identity of degree at most seven. Exceptional columns are finite exact calculations.

Set x=h-1, where h is the Coxeter number: x=r for A_r; x=2r-3 for D_r; x=11,17,29 for E6,E7,E8. In these transformed coordinates the first four entries are r*x^(j-1), j=1,...,4. The last three are r*x^(j-1)+delta_j with

    delta_5 = -20*U/7
    delta_6 = delta_5*(1204*x-1131)/420
    delta_7 = delta_5*((76440*x²-152215*x+158889)/13860 - 476*w/55)

where U=0 for A; U=r(r-1)(r-2)(r-3), w=0 for D; and (U,w)=(1080,1),(7560,4),(75600,16) for E6,E7,E8 respectively. The exact rational certificate [hist_coords.py](../sims/ade_agent3/hist_coords.py) obtains the matrix inverse from the raw formulas and checks at A,D ranks 1,...,8, and at all exceptional types; D1..D3 are purely formal values of the polynomial formula. The degree argument extends the identities to every actual rank. This is not a floating-point fit.

## 2. Equal-histogram reduction

Cancel common irreducibles, and take signed multiplicities of remaining components. Weighted histogram equality means independently at every x that their signed total rank is zero. At an x with only one available type, its signed multiplicity vanishes. Every remaining x=2r-3, r>=4 has A_x and D_r, plus an exceptional type only when r=7,10,16. Write a,d,e for their signed multiplicities and er for the exceptional rank (zero if absent), U_D=r(r-1)(r-2)(r-3), U_E,w as above, and b=U_D*d+U_E*e. The constraint and cost at each group are

    x*a+r*d+er*e=0
    cost=(x*abs(a)+r*abs(d)+er*abs(e))/2.

The cost is an integer, and the sum of costs is the common rank after cancellation. Since all histogram moments cancel, triangular elimination in the three defect equations gives exactly

    sum b = 0
    sum b*x = 0
    sum (65*b*x²-102*U_E*w*e) = 0.

For the last equality use (476/55)*(13860/76440)=102/65. Conversely these equations and the group constraints imply equality of all seven transformed (and raw) coordinates.

## 3. Universal exceptional congruences

For an ordinary group put g=gcd(x,r)=gcd(3,r); every solution has (a,d)=(-r/g*k,x/g*k), cost=r*x/g*abs(k). Consider the lattice H Z³ with column matrix

    H = [[20160,0,14520],[0,240,120],[0,0,7800]].

Every ordinary defect vector (b,b*x,65*b*x²) belongs to this lattice. Its H-inverse coordinates are b*(1-121*x²)/20160, b*x*(1-x)/240, b*x²/120. Here b is divisible by 120: four consecutive integers contribute 24, the factor 5 is present except at r=4 mod5 where x contributes it, and division by g does not lose a factor since g divides x. The middle coordinate is integral because x is odd. For the first coordinate use 20160=2^6*3²*5*7: 1-121*x² is divisible by 8, supplies a factor 3 if r is nonzero mod3 (otherwise b contains 3²), and supplies 7 when r=4,6 mod7 (otherwise b contains 7). Thus the first coordinate is integral too.

For e=1 at r=7,10,16 choose the particular (a,d)=(-5,7),(-1,1),(-8,14). All solutions at a fixed e differ from e times that solution by an ordinary group direction. The three exceptional defect-vector columns in H-inverse coordinates, modulo integers, have numerator rows

    (1613,1484,1120)/1820
    (4,47,60)/65
    (57,36,10)/65.

The rational certificate checks these residues. A zero total defect therefore requires

    e6 = 28*u,   u+e7+40*e8 = 0 mod65.

Indeed the first numerator row modulo 28 forces e6=0 mod28; after division by 28 it reduces to 53*(u+e7)+40*e8=0 mod65; multiply by 27. Substitution also satisfies the other two rows. These congruences hold at every rank under the equal-histogram hypothesis; they must not be used for unrestricted collisions.

## 4. Exhaustive signed census at rank 1268

Set N=1268. For each ordinary group enumerate every integer k with cost<=N; any group with minimum nonzero cost>N is omitted. For the three exceptional groups enumerate all signed d,e with abs(d)<=floor(N/r), abs(e)<=floor(N/er); require x divides r*d+er*e, determine a, and reject cost>N. These individual bounds are necessary because each irreducible belongs to one of the two rank-N sides. Enumerate triples e6,e7,e8 satisfying the two necessary congruences and all compatible local assignments subject to the budget. Enumerate the ordinary groups by a cost-bounded DFS, except for r=4,5,6 used as pivots. All larger r>N are impossible since their components individually exceed the rank cap. For a residual target (u,v,65*w) equal to the negative sum of the remaining defect vectors, the unique pivot solution is

    k4=(w-16*v+63*u)/960
    k5=(w-14*v+45*u)/(-3360)
    k6=(w-12*v+35*u)/8640.

It follows by interpolation at x=5,7,9, where the coefficients of k are b=120,840,1080 and the costs per unit are 20,35,18. Check integrality, require nonzero total cost <=N and verify all three equalities directly. This proves completeness: every canceled collision has exactly one such signed residual assignment and unique forced pivots. No floating point, heuristic search, or earlier sixth-moment exclusion is needed for this equal-histogram theorem. Independent exact counting by convolution of ordinary group option costs, combined with the exceptional assignment cost histogram, checks the number of DFS leaves. The arithmetic easily fits int64: ordinary nonzero groups require r*(2*r-3)/g<=1268, g<=3, hence r<46 and x<89; the three exceptional groups have r<=16. Each component uses at least one unit of the total absolute rank budget 2536, and every single-component absolute defect coordinate is bounded by 65*46^4*89^2+102*75600*16 < 2.4e12. Thus each absolute sum is below 6.1e15, and the pivot numerators, division and cost checks also fit signed 64-bit. The cost of every actually enumerated local option is at most 1268.

## 5. Replay and unique witness

    cd problems/ade-five-moment-rigidity/sims/ade_agent3
    python3 hist_coords.py
    g++ -O3 -std=c++17 hist_fast.cpp -o /tmp/ade3-hist
    /tmp/ade3-hist 1268

Do not define NDEBUG. The [actual stdout](ade-sixth-equal-coxeter-1268-agent3.out) gives 4,245 admissible exceptional count triples, 352,653 exceptional assignments, 845,719 ordinary residual assignments (before the remaining budget coupling), 221,242,787 total checked leaves, 73,752,985 integral pivot candidates, two signed hits, both rank 1268. They are negatives of one another. The run took about 18 seconds. One signed witness (columns r,a,d,e; e refers to E6 at r=7 and E7 at r=10) is

|r|a|d|e|
|---:|---:|---:|---:|
|4|-32|40|0|
|5|5|-7|0|
|6|28|-42|0|
|7|7|13|-28|
|8|-16|26|0|
|9|-9|15|0|
|10|-1|1|1|
|11|11|-19|0|
|12|-4|7|0|

The positive and negative entries specify two systems. The independent Python raw-coordinate check verifies both rank and original logarithmic moments exactly, obtaining for each side

    [1268,17182,-946844,70863448,-6223943600,603844802272,-62519241596864].

Finally, the first four transformed coordinates are the first four weighted histogram moments (degrees 0 through 3); if the signed histogram has at most four distinct nonzero entries, the Vandermonde system forces all entries zero. The computed theorem then rules out a nontrivial collision below 1268. This yields a structural necessary condition on unrestricted small collisions but does not settle their rank-121–149 frontier.
