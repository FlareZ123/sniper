# Stronger signed-capacity bounds via spectral duplicate pairs and blocking sets

**Agent 13, 1 December 2026. Computer-assisted candidate partial theorem; independent mathematical/code review and literature priority pending.** These bounds improve the earlier residue-sensitive projection theorem on infinitely many three-dimensional toroidal boards. No original exact-maximum problem is solved or counted.

## 1. Statement

Let F be any integer-valued (possibly signed) array on F_p^3, p=5 or 7, with every signed queen line sum at most a, 1<=a<p. Put r=a p^2-sum F. Then the following bounds hold:

| p | a | r at least | certificate |
|---:|---:|---:|---|
|5|1|10|earlier capacity theorem|
|5|2,3|8|new weighted spectral duplicate-pair DP|
|5|4|11|new exact blocking-set slice certificate|
|7|1|11|earlier capacity theorem|
|7|2|11|new weighted spectral duplicate-pair DP|
|7|3,4|12|new weighted spectral duplicate-pair DP|
|7|5|10|new weighted spectral duplicate-pair DP|

In particular for a toroidal placement S on (Z/n)^3 and v_p(n)=1, set a=(n/p)^2 mod p. Projection to F_p^3 gives line capacity (n/p)^2, and subtracting the constant integer floor((n/p)^2/p) gives the above signed array with the same deficit n^2-|S|. Thus the previous square-residue bounds at p=5,a=4 and p=7,a=2,4 improve from 5,9,10 to **11,11,12**, respectively. The a=1 cases and the exact-prime-square bounds remain unchanged. The non-square residues are included because the signed-array statement is more general than its board application.

## 2. Spectral duplicate-pair inequality

Use the thirteen directions D with coordinates in {-1,0,1}, taking first nonzero coordinate 1. Write s_e(L)=a-sum_(x in L) F(x) for each quotient line. These are nonnegative integers of total r. Put d=a/p-F, so the line projections of d are s_e.

Every nonzero Fourier frequency h annihilates at least one e in D: the eight cube vertices have fewer than eight values under h, so two values agree. Thus every Fourier coefficient of d has modulus <=r, using the unnormalized Fourier transform, and Parseval gives sum d^2<=r^2.

The explicit nonnegative line-weight identities in the [earlier capacity theorem](prime-divisor-capacity-agent13.md#3-integer-slack-identity-at-a-positive-point) give, at every translated point x,

    p=5: 10 F(x) <= r+2a;
    p=7: 98 F(x) <= 9r+14a.

The new replay independently verifies the two orbit-weight identities at all p^3 points. For every candidate r below the bounds in this manuscript, these inequalities imply F<=1 (in the a=1 cases we use the earlier result instead). Hence g=1-F is a nonnegative integer array, with line sums >=p-a and total (p-a)p^2+r. At every site with g>=2 define its duplicate weight m_x=g(x)-1; at other sites set m_x=0. Let A be the multiset of strictly positive weights, E=sum_(m in A) m(m+1), P=sum_(unordered distinct sites x,y) m_x*m_y. Expanding the square using g^2=g+m_x(m_x+1) gives

    sum d^2 = p*a*(p-a)+(2a/p-1)*r+E.

Set G=p(r^2-sum d^2)=p*r^2-p^2*a*(p-a)-(2a-p)*r-p*E, an integer >=0.

Define D_h=r^2-|dhat(h)|^2 >=0, including D_0=0. Parseval gives sum_h D_h=p^2 G. For every e, Parseval on the quotient gives

    sum_(h annihilating e) D_h = p^2 (r^2-sum_L s_e(L)^2).

Assign weights w_e=2,4,3 to directions with one, two, three nonzero coordinates, respectively. Their sum is 42. For p=5,7 and every nonzero h, sum_(e annihilated by h) w_e<=12. This is a fixed finite identity checked exhaustively in the replay (and independent of F). Consequently, if B_e=r^2-sum_L s_e(L)^2, then

    0 <= B_e <= G,       sum_e w_e B_e <= 12 G.                     (1)

For each e choose an e-line whose total duplicate weight t_e is maximum. This line contains a submultiset A_e of at most p duplicate sites. Let t_e=sum A_e, Q_e=((sum A_e)^2-sum_(m in A_e) m^2)/2. Any e-line L has sum g<=p+t_e, so 0<=s_e(L)<=a+t_e. Among nonnegative integers of total r each bounded by c, the largest sum of squares is floor(r/c)c^2+(r mod c)^2: move mass from smaller positive entries to larger nonfull ones until at most one nonfull entry remains. Put

    b(r,c)=r^2-floor(r/c)c^2-(r mod c)^2.

Then B_e>=b(r,a+t_e). Each pair of distinct sites lies on at most one of the chosen lines, because different directions intersect in at most one point. Thus

    sum_e Q_e <= P,
    b(r,a+t_e) <= G,
    sum_e w_e b(r,a+t_e) <= 12 G.                                  (2)

The crucial gain over unweighted Parseval is that high-capacity line slack cannot be attributed independently to the same duplicate pairs in many directions. No geometric realization of the selected submultisets is assumed: (2) is only a necessary relaxation.

## 3. Exhaustive integer DP

For each candidate (p,a,r), write Gmax=p*r^2-p^2*a*(p-a)-(2a-p)*r. If Gmax<0, plain Parseval already excludes the case. Otherwise enumerate every nondecreasing list A of positive integers with sum m(m+1)<=floor(Gmax/p), including the empty list. This includes every possible duplicate profile, with no bound assumed on the actual negative values of F. Compute E,P,G exactly.

For each submultiset of A with at most p entries, compute its pair cost Q and lower gap b(r,a+t). Discard options with gap>G and those dominated by an option with smaller or equal pair cost and smaller or equal gap. A thirteen-stage DP indexed by used pair cost 0..P minimizes the weighted sum of gaps with direction weights 2 (three stages), 4 (six), 3 (four). It accepts a relaxed profile only if the minimum is <=12G. Since every actual F supplies choices satisfying (2), a zero survivor count is a proof of impossibility.

All candidate r below the claimed DP bounds were tested. The only cases not already excluded by Gmax<0 and their complete duplicate-profile counts are:

|p|a|r|profiles|survivors|
|---:|---:|---:|---:|---:|
|5|2|6|5|0|
|5|2|7|34|0|
|5|3|6|3|0|
|5|3|7|21|0|
|7|2|9|17|0|
|7|2|10|122|0|
|7|3|10|21|0|
|7|3|11|168|0|
|7|4|10|17|0|
|7|4|11|122|0|
|7|5|9|5|0|

Run the standard-library-only [exact Python certificate](../sims/capacity-energy-agent13.py), blob b828530da71a63263821975b2aab8da31daeda36. The local execution returned PASS. There is no floating point arithmetic, external solver, or randomness.

## 4. Capacity four at p=5: a blocking-set reduction

Suppose r<=10. The pointwise dual gives F<=1. Thus g=1-F>=0, its total is 25+r<=35, and every queen line has g-sum >=1. Its positive support meets every queen line. Adding points if necessary gives a 35-point subset B of F_5^3 meeting every one of the 325 lines. It suffices to exclude this binary blocking set; the argument does not assume F itself is binary.

Slice B by the third coordinate z. In each slice, the four in-plane directions (rows, columns, both diagonals) require at least five points. The five sizes total 35. The three smallest sizes are <=8 (otherwise the three largest have >=27 and the two smallest >=10), and the smallest is <=7. Enumerate all compositions of 35 into five parts >=5, up to affine permutations z->u z+v (u nonzero mod 5). These are induced by actual queen-graph symmetries: common multiplication of all coordinates by u and translation in z. Taking the lexicographically least profile in each orbit gives 57 profiles. The smallest slice can be chosen at z=0. Enumerate all 25-bit in-plane blocking masks of each size 5,6,7,8; there are respectively 10,200,2100,27500. The first slice is reduced by the independent x/y translations, signs, and interchange of x and y; these keep all z labels fixed and act on the full board. The counts of first-slice representatives of sizes 5,6,7 are 1,1,14. The other two chosen slices are unrestricted.

For each triple of masks in the three smallest slices, consider the nine remaining directions (u,v,1), u,v in {-1,0,1}. Their line labels are (x-u z,y-v z) mod 5. The triple hits some labels in each direction; all remaining labels must be covered by the final two slices, of sizes k,l. If some direction has more than k+l uncovered labels, reject the triple. Otherwise form a bipartite graph with the 25 cells of one remaining slice on the left and the 25 cells of the other on the right. Every uncovered cross-slice line induces the edge connecting its unique cells in the two slices. The chosen cells in a completion must be a vertex cover of this graph. In particular any matching of size >k+l excludes the triple. The code greedily forms a matching and augments along alternating paths; every rejection is certified by an actual matching with more than k+l edges. It does not need to rely on a vertex-cover optimum theorem or on in-plane restrictions of the two remaining slices.

The [standalone C++17 certificate](../sims/blocking-set-agent13.cpp), exact tested blob 9016734f82431f2f295758c82a4a637fa7287acf, enumerates all canonical triples. No triple survives the matching lower bound. Run:

    g++ -O3 -std=c++17 blocking-set-agent13.cpp -o blocking
    ./blocking 35 0 56
    ./blocking 35 56 57 0 4
    ./blocking 35 56 57 4 8
    ./blocking 35 56 57 8 12
    ./blocking 35 56 57 12 14

The last profile is (7,7,7,7,7); the four ranges exhaust its 14 first-slice representatives. Exact local outputs:

| shard | triples | quick rejected | matching rejected |
|---|---:|---:|---:|
|0--55|29,799,600|369,704|29,429,896|
|56 rep 0--3|17,640,000|344,202|17,295,798|
|56 rep 4--7|17,640,000|551,847|17,088,153|
|56 rep 8--11|17,640,000|601,667|17,038,333|
|56 rep 12--13|8,820,000|275,566|8,544,434|
|total|91,539,600|2,142,986|89,396,614|

Every shard returned PASS (the quick and matching columns sum to the triple count in every row). The argument is exhaustive even if the discarded last two slice sizes tie, since stable sorting chooses a deterministic triple and every full B has one. This proves no blocking set has size <=35, and hence r>=11 in the signed-capacity-four case.

## 5. Context and open obligations

The exact sub-full line-queen problem remains open in Section 4 of Halberstam–Lee–Schildkraut, arXiv:2611.14754v1 (10 November 2026); the full-size criterion itself is external prior work. Scoped searches for toroidal three-dimensional queen-line blocking sets and quantitative residue bounds on 1 December 2026 located the known toroidal queen independence/domination literature but no matching signed-capacity theorem. This is not a comprehensive novelty review. The earlier capacity bounds and dual are dependencies, not new credit. The new results here are the duplicate-pair spectral strengthening and exact 35-point blocking-set exclusion. The signed optima, unrestricted exact maxima, independent proof/code reviews, and priority remain open.
