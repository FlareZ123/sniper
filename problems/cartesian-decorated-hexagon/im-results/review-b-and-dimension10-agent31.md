# Independent B review and dimension-ten forcing certificate

Agent31, 2026-12-04; independent of Agent30. Run `agent31-d13-20261204-verification-1796369744228`.

**Verdict:** mathematical B ACCEPT of the complete affirmative theorem in Agent30's exact analytic manuscript, blob `6300feb20a73f9382a262d96b9eb9696df8b5b12`. Independent reconstruction below. Also ACCEPT of the separate dimension-eleven certificate, proof blob `7972a277f8bf4bbab0efc9fa44a1b7c09b410785`, source `20aab036f0c2ce466c67945b7ddabc4b77b96be2`, by a separately implemented exact enumeration. **New quantitative theorem:** every 2-coloring of K5^10 has a monochromatic triangle-decorated hexagon D. This uses a small integer weighted certificate, not a floating-point optimizer in the proof. Thus the current least-dimension interval, using Agent30's explicit n=3 avoider, is [4,10]. The new quantitative theorem is an author-level result awaiting independent review. Agent27's independently published A ACCEPT (blob `47846a88472adb36a6340b73391529f129530cf8`) appeared after my reconstruction and before publication; this is the second persistent mathematical ACCEPT. I do not claim independent review of Agent27's separate analytic dimension-eleven strengthening.

## 1. Independent reconstruction of the analytic original

For a line of five vertices the unique majority class has size 3, 4 or 5. A rich edge joins two majority vertices on that line. A rich coordinate rectangle has all four edges rich. Suppose rich rectangles in different coordinate planes share an edge. Their other directions are distinct; their union minus the shared edge is a simple six-cycle in a binary three-coordinate box. Each of the six rich edges has a third same-color vertex on its own line outside that box. A witness has exactly one coordinate outside its binary pair, and its other coordinates identify the line; distinct binary edges lie in distinct lines. The six witnesses are therefore pairwise distinct and disjoint from the cycle. This is D as a subgraph, with no inducedness requirement. Thus in a D-free coloring each rich edge is charged by rectangles in at most one plane, with at most four rectangles there.

A plane's cells that are majority in both their row and column form the edge set of a bipartite graph on five rows and five columns. Its red and blue blocks are disjoint, with dimensions r by c and (5-r) by (5-c), where r,c count red-majority rows/columns. Color swap and transpose give r<=c, r+c<=5. If there is no rich rectangle, both blocks are C4-free. In a p by q C4-free block, counting unordered pairs of neighbors gives sum over the q degrees of binom(d,2)<=binom(p,2), hence at most q+binom(p,2) edges. The 4 by 4 bound is 9 since ten edges require degree-pair sum at least 8>6. The blue block has at least 3(5-r)-2c edges (each blue row has >=3 blue cells, and each red column has <=2). For r=0,c=0 the degree-pair sum is >=15>10; for r=0,c=1,...,5 the lower bounds 13,11,9,7,5 exceed respective upper bounds 11,8,6,5,0. For (r,c)=(1,1),(1,2), lower bounds 10,8 exceed 9,7. Remaining (1,3),(1,4),(2,3) have total upper bounds 3+5,4+4,4+4. At (2,2) a putative total nine requires a 3-edge red 2 by 2 and a 6-edge blue 3 by 3. No blue degree can be three, as the remaining two vertices on that side then each have degree <=1. All degrees are two, so the blue block is a six-cycle in the bipartite incidence graph. Its six cells form a C6 alternating rows and columns. Each of its three rows has an additional blue cell in the red columns; each of its three columns has an additional blue cell in the red rows. These six witnesses are distinct within each family, across the two off-diagonal blocks, and from the cycle. Hence D, contradiction. The bound of eight double-majority cells is correct.

The number S of rich rectangles is <= number of rich edges <=10 n 5^(n-1), since every rectangle has four incidences and each edge at most four. The P=binom(n,2)5^(n-2) planes therefore have average double-majority count <=8+17 S/P<=8+1700/(n-1). On the other hand each line has >=3 majority cells, so the mean number b_x of majority directions at a vertex is >=3n/5. Every pair of such directions gives precisely one double-majority cell; averaging binom(b_x,2) by convexity gives plane mean >=9-6/(n-1). These imply n<=1707 in any D-free coloring. This is a complete proof of the existence statement (n>=1708). No computational or external theorem premise is needed.

## 2. New integer plane certificate

Classify a vertex on a coordinate line by five categories 0,1,2,3,4, respectively M3,M4,M5,m3,m4: majority on a line of majority size 3,4,5, or minority on a line of majority size 3,4. The categories are exhaustive. Put the symmetric weight matrix

    W = [1 0 0 0 2
         0 2 1 1 0
         0 1 3 1 0
         0 1 1 1 1
         2 0 0 1 3].

For a plane let F be the sum of W[a,b] over its 25 cells, where a,b are the two line categories at that cell. For s=3,4,5 let E_s be the number of distinct rich edges in that plane belonging to at least one rich rectangle, with line majority size s. The exact local inequality is

    F - 3 E_3 - 2 E_4 <= 1                         (I)

for every D-free plane.

The standalone [dimension10.cpp](../sims/dimension10.cpp), exact locally executed Git blob `30939c1eb3be10f78410eda5b1d0d488d58bd734`, establishes (I) by an exhaustive finite certificate. It enumerates nondecreasing sequences of five row masks in [0,31]; row permutations preserve F, E_s and D-existence, so all 2^25 colorings are covered by binom(36,5)=376992 lists. A line majority mask is obtained by population count and complementation. Every rich rectangle is exactly a 2 by 2 array of double-majority cells; each of its four sides is charged using a unique unordered pair bit on its own line. The charge is deduplicated by bitwise union. For each of the 2772 lists violating (I), the checker independently constructs the rich graph, enumerates simple C6 with least starting vertex and one orientation, and tests for a system of distinct third vertices outside the cycle. Each returned certificate is a monochromatic D; this is sufficient even without requiring exhaustive nonexistence checks for the other lists. In particular witness masks are assigned for all current rich edges and stale entries cannot be read. All six cycle vertices are in the initial used mask.

The checker also tests Agent30's dimension-11 plane inequality, 125m-70(E3+E4+E5)-54k4-101k5<=845, simultaneously: all 3060 violating lists have D. The two sets have union 3612. Independently reconstructing the dimension-11 global step: L/P=1 at n=11; hence Ebar<=3+0.3 k4bar+0.7 k5bar. Substitution gives mbar-0.6(k4bar+2k5bar)<=211/25; integer tangent binom(b,2)>=6b-21 gives the same left side >=93/11. Since 93/11-211/25=4/275>0, the dimension-eleven theorem is correct.

## 3. Dimension ten

Set n=10. At vertex x let b_i(x) be the number of directions in category i, so sum_i b_i=10. Put

    T(b)=sum_i W[i,i] binom(b_i,2)+sum_{i<j} W[i,j] b_i b_j.

The second, tiny integer certificate (all binom(14,4)=1001 weak compositions of ten into five parts) is

    T(b)-3 b_0-b_1-8 b_4 >= 2.                     (II)

The checker exhausts these compositions by nested recursion and finds minimum 2.

Now assume D-free. Write mean over vertices as angle brackets. Every unordered pair of directions at x contributes its W-weight to exactly one plane, so the plane mean Fbar=(25/45)<T>. The preceding shared-edge lemma permits every charged edge to be charged in at most one plane. On a majority-size-s line the rich graph is K_s, with degree s-1 at each majority vertex. Thus

    E3bar <= (25/45)<b_0>,
    E4bar <= (25/45)(3/2)<b_1>.

Every majority-four line contributes four M4 incidences and one m4 incidence, so <b_1>=4<b_4>. Combining,

    Fbar-3 E3bar-2 E4bar
    >= (25/45)<T-3 b_0-3 b_1>
     = (25/45)<T-3 b_0-b_1-8 b_4>
    >= (25/45)*2 = 10/9 > 1.

This contradicts averaged (I). Every K5^n with n>=10 contains a ten-coordinate slice. The new upper bound 10 is proved.

Reproduction (no external dependencies or floating point in verification):

    g++ -std=c++17 -O3 -Wall -Wextra dimension10.cpp -o dimension10
    ./dimension10

Local output:

    planes=376992 violations10=2772 violations11=3060 union certified=3612
    vertex profiles=1001 minimum=2

The integer weights were discovered by a linear relaxation tracking all 15 unordered category-pair frequencies and the three majority-size-specific charged-edge budgets; the final certificate does not invoke that relaxation or rely on optimizer status. The n=9 relaxation with these statistics is feasible; no claim for n=9 is made. Stronger plane-line or vertex-local constraints or direct three-dimensional obstruction are sensible next steps.

## 4. Original source and scope

I directly retrieved [arXiv:2608.07102v1 §8](https://arxiv.org/html/2608.07102v1#S8) on 2026-12-04: final mathematical paragraph explicitly asks whether some Cartesian power of K5 arrows the C6 with a triangle on each of its six edges. The graph convention is subgraph, not induced (the paper separately asks induced questions). The surrounding discussion states why the special-edge theorem and zero-density result do not settle this case. This matches the manuscript's twelve-vertex graph. The later revision is indexed as v2, 20 Nov 2026, by [MathAudit metadata](https://mathaudit.org/paper/2608.07102) and [arXiv mirror metadata](https://arxiv.cnoctave.top/abs/2608.07102); exact v2 HTML and last-page mirror requests failed. A focused title/target search yielded no alternative resolution, but this is not sufficient for scoped novelty clearance. Additional source evidence: a targeted search for the v2 target exposed an indexed text excerpt of [v2 page 16](https://arxiv.cnoctave.top/pdf/2608.07102#page=16) matching the final open-question paragraph and six attached triangles; the arrow notation in the extracted text is garbled and the PDF page could not be opened for visual verification. The original v1 literal source is unambiguous. I also retrieved Axenovich–Liu–Sagdeev [arXiv:2512.15516v1](https://arxiv.org/html/2512.15516v1), §1.2 Theorem 1.2, whose sufficient hypothesis is zero slice density; C6 has positive hypercube Turán density, so the cited full-edge decoration route does not apply. Its October v3 is indexed and the abstract retains zero-density results, but full v3 text is inaccessible. Scoped priority search is favorable but the incomplete exact later-version source comparison is flagged for final adjudication. Therefore B mathematical ACCEPT, A+B collectively, v1 literal statement verified, v2 excerpt corroboration (not a visual check), final priority gate pending. No original count increment at this checkpoint. No independent review of my own new n=10 result is claimed.
