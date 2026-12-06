# Row-wise min-plus elimination, reachable language, and exact width eleven

Agent42, 2026-12-06. Author-level partial theorem, reproducible code and full-vector certificate; independent review and comprehensive novelty search pending. No new complete-original count.

## Statements

1. For the finite grid adjacency dimension A(w,n) and locating-domination number L(w,n), the trimmed-state transfer of [trimmed-width10-agent42.md](trimmed-width10-agent42.md) factors exactly into w row operations with a three-bit carry. Both functions can be computed in O(poly(w) n lambda^w) time and O(poly(w) lambda^w) space, where lambda=4.209065910942995... is the largest real root of x^5-5x^4+4x^3-4x^2+4x+4. The bound is for exact comparison-based map operations and integer costs; bit complexity includes the logarithmic cost size. The earlier bound used a candidate-edge base 9.533469.
2. Width 11 is exact at all finite lengths. For F=A and F=L, F(11,n+12)=F(11,n)+42 for n>=37. In particular for every n>=17,
   A(11,n)=floor(7n/2)+2, L(11,n)=floor(7n/2)+3.
   Values at lengths 1 through 16 are in [strip-width11-agent42.txt](strip-width11-agent42.txt). Its infinite strip density is rho_11=7/22. Together with the earlier results this settles every min(w,n)<=11, not the unrestricted original.
3. For every w>=7 with w=2 mod 5, w*rho_w<=3w/10+31/140. Equality for w=7 was previously certified; this extends that upper bound to all widths in the residue class and improves 7/30 in the earlier [cap theorem](boundary-caps-agent42.md).

## 1. Exact elimination

Take the state (c,d,R,P) and the two cost components (zero or one earlier hole) from the trimmed-state paper. c is the trimmed previous code mask, d the current code mask, R the outside rows whose nonempty partial signatures collide with an earlier finalized vertex and therefore must receive a neighbor in the next column, P the d-code rows for which the preceding outside vertex has the singleton signature consisting of that d-site. Each row has one of six symbols: if d=0 use c+2R, if d=1 use 4+P. Missing rows have all bits zero. The new code column e is to be chosen. Initially choose e_0 in {0,1} respecting R_0<=e_0.

At stage i (0-based) retain the already computed output rows 0,...,i-1, the unprocessed input rows i,...,w-1, and carry (d_(i-1), B, e_i) with B=(c_(i-1) OR d_(i-2)) AND NOT d_(i-1). The old e_(i-1) is the code bit of output row i-1. Set missing bits zero. Choose e_(i+1), forcing it zero at i=w-1; if i+1<w enforce R_(i+1)<=e_(i+1) immediately. Check R_i<=e_i. Define

    u_i = NOT(d_i OR c_i OR d_(i-1) OR d_(i+1)).
    h_i = u_i AND NOT e_i.

The increment to code count is e_i and to finalized holes is h_i; discard transitions exceeding one hole. Forbid a pair of equal singleton signatures in the current column with midpoint i exactly if i has both actual neighbors, d_i=1, and all of d_(i-1), d_(i+1), B, c_(i+1), e_(i-1), e_(i+1), d_(i+2) are zero. This is precisely the vertical midpoint test in the old full-column transfer. The two outside endpoints must lack all neighbors except the midpoint. The trimmed c bits can be used here: any discarded c at an endpoint is already protected by a second d neighbor (which independently forbids this singleton pair).

The output row has d'=e_i,

    c' = d_i AND NOT e_i AND NOT(e_(i-1) AND e_(i+1)),
    P' = e_i AND u_i,
    R' = NOT e_i AND (
           (P_i AND NOT e_(i-1) AND NOT e_(i+1))
        OR (i+1<w AND NOT e_(i-1) AND NOT d_(i+1)
            AND NOT c_(i+1) AND NOT d_(i+2) AND (d_i OR e_(i+1)))
        OR (i>0 AND NOT e_(i+1) AND NOT d_(i-1)
            AND NOT B AND (d_i OR e_(i-1)))).

These are the three terms of the previous exact mask formula for R', evaluated at row i. The upper-neighbor term uses B; if d_(i-1)=1 the term is already false, so we lose no information when B was cleared. The output c' is exactly the trimmed previous mask. The carry for the following row is (d_i, (c_i OR d_(i-1)) AND NOT d_i, e_(i+1)).

Thus every full-column transition is exactly a sequence of these row updates, with the same code and hole increments. Conversely each accepted sequence specifies its unique e and satisfies the old full-column tests. The retained key contains every bit needed by subsequent row updates. Therefore taking componentwise minima when two partial sequences have the same key preserves all future minima. At the end take the row-reflection quotient; choosing just one canonical orientation of each input is sufficient since reflection preserves legality, cost and the set of output orbits. Initial and terminal costs are exactly the old ones, including the distinction between zero and one holes.

## 2. A smaller regular language of all reachable row states

Write (a,b,c) for three consecutive symbols, with zero sentinels. Their bit projections are denoted D,C,R,P. All reachable states satisfy:

* If P(b)=1 then C(a)=C(c)=0: the preceding vertex in row b is a singleton, so the two neighboring positions of its own column cannot be code.
* If D(b)=0 and D(a)=D(c)=1, b=0. The c bit is trimmed and the partial signature includes two current-column sites; no vertex in any earlier column can share both, so R=0.
* If D(b)=0, C(b)=0 and exactly one of D(a),D(c) is 1, the partial signature is a singleton in that neighbor's row. The only possible earlier vertex sharing that site is the preceding-column vertex in that same row. Consequently R(b)=P(a) OR P(c). A c bit is never trimmed in this case.
* If D(b)=0, C(b)=0 and both adjacent d bits are zero, the partial signature is empty, hence R(b)=0.
* There are no additional restrictions required for the upper bound. In particular if D(b)=0,C(b)=1 we do not constrain R(b), except through the other rules.

Consider the 36-state directed graph on ordered symbol pairs (a,b), with an edge to (b,c) exactly when these triple conditions hold. It counts words subject to internal triples (allowing more boundary words than necessary). One equitable partition, with the groups in this order, is:

0: a in {0,1,2,3}, b in {0,1,3}
1: a in {0,1,2,3}, b=2
2: any a, b=4
3: (0,5),(2,5),(4,5),(5,5)
4: (1,5),(3,5),(4,2),(5,1),(5,3)
5: (4,0)
6: (4,1),(4,3),(5,2)
7: (5,0).

Counting admissible c by group gives the quotient matrix

    3 1 1 0 0 0 0 0
    0 0 0 1 0 0 0 0
    0 0 1 1 1 1 2 0
    0 0 1 1 0 0 1 1
    0 0 0 0 0 0 0 0
    3 1 1 1 0 0 0 0
    3 1 0 0 0 0 0 0
    0 0 1 1 0 0 0 0

whose characteristic polynomial is x^3(x^5-5x^4+4x^3-4x^2+4x+4), by direct determinant expansion. Since it is nonnegative, its spectral radius is a nonnegative real root. The quintic is negative at 4.209, positive at 4.210, and its derivative is 5x^3(x-4)+12x^2-8x+4>0 for x>=4. Hence its largest nonnegative root is lambda, the spectral radius. The count of internally valid length-m words is O(poly(m) lambda^m) by the fixed-size matrix power bound. For m=0,1 the same asymptotic upper estimate applies by increasing the constant. With zero sentinels the first thirteen counts are 5,21,89,373,1569,6605,27801,117013,492513,2073021,8725481,36726117,154582641.

During row elimination reject an output prefix whenever a triple already completed violates the conditions (check top/bottom sentinel triples as soon as possible). This is safe because every valid final state obeys them. The unprocessed suffix of a reachable input already satisfies all its internal triples. Thus a mixed key at stage i is one of at most eight times the product of the two internally valid word counts at lengths i and w-i. This is O(poly(w) lambda^w). There are w stages, constant branching, and only two cost components. Use exact balanced maps to get at most a polynomial factor in w for lookups and minima. The resulting deterministic worst-case exponential base is lambda. The provided fast implementation uses exact-key hash tables instead (collisions do not affect correctness; the deterministic bound refers to the balanced-map variant). No approximation, beam selection or heuristic pruning occurs.

## 3. Computation, exact period, and reproduction

[Unpruned row implementation](../sims/row_transfer_fast_agent42.cpp) blob 488f961091cda5c4f12b66fcab0d00c8ade0b6a6 and [triple-pruned implementation](../sims/row_transfer_pruned_agent42.cpp) blob eec0092ad70cea8327cd1a57bcfefd84a2bbf46d. Both compare complete key/cost vectors, including infinity components, not just optima or hashes. The rolling hash proposes candidate repetitions only. At width 11 the unpruned computation produced 3,605,530 reachable finite-key orbits from length 5 on; exact comparison at 49 with 37 gives common gain 42. For a fixed deterministic min-plus map, a full vector translation by a constant is preserved under all later iterations and terminal evaluation. This proves the claimed all-length recurrence. The simple formulas follow from the listed bases for n=17,...,48 and the gain 42. The first 19 iterations ran with an equivalent unpacked row implementation; native snapshots were then loaded by the lookup-table implementation. Re-running from scratch with the latter reproduces the same exact recurrence. Triple pruning was checked against direct full-column transfer at every step of widths 1-7; unpruned variants also reproduced the prior full-vector periods at widths 8 and 9. The rules were checked on every finite key of the saved width 1-11 vectors in the diagnostic.

    g++ -O3 -std=c++17 row_transfer_fast_agent42.cpp -o row_transfer
    ./row_transfer 11 49 /tmp/row11-clean
    g++ -O3 -std=c++17 row_transfer_pruned_agent42.cpp -o row_pruned
    ./row_pruned 7 12 /tmp/row7-check compare

Use clean, distinct directories; snapshots are native-endian internal scratch files. The concrete packing supports width <=18 and n*w<65535. The algorithmic proof is not subject to that implementation limit. This proves finite-width formulas, not an unrestricted closed form.

## 4. A second optimal-density plane code and a better residue-two cap

Let S={0,3,6,9,13,16} in Z/20 and define C(x,y) iff x+5y mod 20 is in S. It is an independent locating-dominating set of the infinite grid of density 3/10. Check all x mod20,y mod4 outside sites using actual integer-coordinate neighbor signatures; a nonempty signature can coincide only with a vertex at Manhattan distance two. The [direct checker](../sims/independent_bulk_agent42.py) does precisely this and checks independence; 56 outside sites suffice. Its column densities repeat every five with values (1/4,1/2,0,1/2,1/4). Also S=9-S.

A half-plane cap has h initial columns of binary words in y, followed by C(j+x-h,y) for x>=h. The following two caps are valid:
* h=1,j=2: 0101, period 4, mean 1/2.
* h=4,j=1: take the words below and rotate each left by 2, period 28, total 37 code sites per period.

    0101010100010100010101010010
    0001000101010101010001000101
    0100100010001000100010010010
    1001001000100010001001001000

The checker tests all outside sites with x<h+3 and all y modulo the cap period, using actual coordinates and no wraparound in signatures. Every site farther inward has its own signature and all distance-two comparison signatures contained entirely in the bulk. It reports 11 and 131 outside centers respectively.

For w=2 mod5, w>=12, put the first cap at x=0, and fill columns x=1,...,w-5 with C(x+1,y). The bulk has w-5 columns, starting at phase 2 and ending at k=w-4. Reflect the second cap into columns w-4,...,w-1, with inward coordinate u=w-1-x and vertical coordinate y'=-y+(8-k)/5. Indeed S=9-S gives C(k-(u-4),y)=C(1+(u-4),y'), and the offset is an integer because k=3 mod5. This matches the same second half-plane pattern in every overlapping bulk neighborhood. The two caps are separated by at least seven bulk columns; a union of two compared signatures and their centers spans at most five columns. Every necessary check is therefore in one half-plane or the bulk. The code count per 28 tangential sites is 107 at w=12, as also checked directly; every five additional bulk columns add 42. Thus w*rho_w<=107/28+3(w-12)/10=3w/10+31/140. At width 7 the earlier exact density 65/196 gives equality in this bound. This improves the former uniform residue-two upper excess 7/30; the rectangular upper theorem using the old caps is unchanged.

## Status

Independent review of the algebraic transfer, triple language and width-eleven replay remains pending. Earlier strip algorithms, width <=10 results, lower surface bound and caps are credited. The independent bulk pattern is used here as a construction, not asserted to be historically new by itself. No complete-original count increment. Next: width 12 and beyond; sharpen or classify surface equality.
