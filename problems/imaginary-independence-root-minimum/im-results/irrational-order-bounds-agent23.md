# Quantitative irrational imaginary-root problem: 16 <= minimum order <= 19

**Later status (1 December 2026):** This manuscript records an intermediate exact result. The subsequent [complete order-17 exclusion](order17-final-exclusion-agent12.md) establishes a candidate exact minimum of 18, pending independent review; any open-case statements below refer to the earlier checkpoint.

**Candidate partial theorem, 30 November 2026 (agent23).** Let \(N_{\rm irr}\) be the smallest order of a finite simple graph having an independence root \(ib\) with real irrational \(b\ne0\). Then
\[
 16\le N_{\rm irr}\le19.
\]
This companion question is not counted as another solution of Brown–Cameron Question 2. That original existence question has a publicly reported 128-vertex witness in [Trureturing's record](https://www.trureturing.org/research/brown-cameron-2020-irrational-imaginary-independence-root/), and [EvidencePress, November 25 2026](https://evidencepress.org/releases/which-numbers-are-independence-roots/) reports concurrent general existence constructions. The minimum-order refinement is explicitly listed as unresolved in the former public record. The present upper bound improves that 128-vertex witness, but no claim is made that it improves every other construction in the literature. Exact replay passed; external priority and independent mathematical review remain pending.

## 19-vertex witness

Take the complement H with a core clique C on vertices 0 through 9 and outside vertices indexed j=0,...,8 (actual labels 10+j). The bitmask of the core neighbors of outside vertex j is the j-th entry of
~~~text
577,24,695,272,36,959,522,384,320
~~~
The outside-induced adjacency masks, on indices 0 through 8, are
~~~text
154,9,296,71,449,196,440,113,84
~~~
Bit 0 refers to the first vertex. These masks define a simple undirected graph. By counting all 2^19 subsets (or by the outside-clique identity below),
\[
 I_{\bar H}(x)=1+19x+93x^2+207x^3+356x^4+449x^5+392x^6+232x^7+89x^8+20x^9+2x^{10}
\]
\[
 =(1+2x^2)(1+19x+91x^2+169x^3+174x^4+111x^5+44x^6+10x^7+x^8).
\]
Thus \(i/\sqrt2\) is a root. The 19-vertex witness was discovered by heuristic local search, but the subset enumeration and polynomial factor identity are exact and independent of the search's success probability.

## Lower bound: reduction and coefficient inequalities

The [minimum-order manuscript](minimum-order-agent23.md) and [classification of its 21 minimizers](minimum-order-classification-agent23.md) exclude irrational imaginary roots for all orders at most 13. It suffices to exclude orders 14 and 15, with G connected: a disconnected counterexample would contain a smaller component with the same root. Consequently \(c_2(H)\le {n\choose2}-(n-1)\). As before set \(r=\omega(H)\), \(c_k\) the clique counts, \(E(y)=\sum c_{2j}y^j\), \(O(y)=\sum c_{2j+1}y^j\). A root requires a shared irreducible integral factor f(y) with constant term 1, degree at most floor((r-2)/2), and a negative root. Its leading coefficient is positive (otherwise there is a positive real root, contradicting positivity of I on the positive real axis). For degree one, \(f=1+hy\), with h a positive integer; \(b=\pm1/\sqrt h\) is irrational precisely when h is not a square.

The earlier certificate's Fisher–Ryan inequalities, incidence and triangle bounds apply unchanged. We also use the sharper upper bound from Zykov's theorem: \(c_k(H)\le c_k(T_r(n))\), the clique count of the balanced complete r-partite graph. Here is a self-contained justification. Partition vertices into classes of equal open neighborhoods (independent twin classes). If nonadjacent classes A,B remain, clone the entire class having smaller per-vertex k-clique count to the larger one. No clique contains vertices from both classes, nor two from one class. This operation does not decrease c_k, cannot create a clique larger than r, merges the two classes, and cannot split any other twin class since its adjacency to B was uniform. Repeat until the quotient is complete multipartite. Splitting a part to increase the number of parts up to r does not decrease c_k. For two parts with sizes a,b and a-b>=2, replacing (a,b) by (a-1,b+1) increases ab and preserves a+b, so does not decrease any elementary symmetric sum of the part sizes. Repeated balancing gives T_r(n). The code uses the coefficients of the product of (1+p_j x) for its part sizes p_j.

As in earlier proofs, adjacent coefficient constraints give a monotone upper table M[k][a] on c_(k+1) given c_k=a and inverse lower table A[k][b]. For a gap of two, a necessary condition is M[k][a]>=A[k+1][b]. The code's skip(k,a,b) tests this and the individual bounds.

For n<=15, \(c_7/c_5\le(n-5)(n-6)/42\), by two incidence inequalities, and all later same-parity ratios are smaller. Thus for h at least this ratio, all successive positive-negative pairs in the odd tail after \(n-c_3/h\) are nonnegative. It follows that all rational squared-root possibilities lie in
\[
 2\le h\le\max(\lfloor(n-5)(n-6)/42\rfloor+1,\lfloor U_3/n\rfloor),
\]
with squares skipped. This slightly oversized range safely covers all cases including when no tail is present.

## Low and intermediate independence numbers

r<=3 are impossible as before. For 4<=r<=8, adapt the classification factor loops by restricting h to the range just proved, skipping squares. All higher-degree factor loops are unchanged. Exact results:

| n | r=4–7 | r=8, h=2 | all other factors r=8 |
|---|---:|---:|---:|
|14|0|216|0|
|15|0|18323|0|

Only necessary vectors remain. Every actual graph realizing one of them must pass the incidence search below.

### r=9

For a degree-one factor, write \(e=c_2,t=c_3,q=c_4\). The odd and even equations respectively give
\[
 c_5=ht-h^2n+(c_7-c_9/h)/h,\qquad
 q=he-h^2+(c_6-c_8/h)/h.
\]
In particular h divides c9 and c8, and c7 is congruent to c9/h and c6 to c8/h mod h. Enumerate odd tuples (t,c5,c7,c9) and even tuples (e,q,c6,c8) separately, using the gap-two constraints. Join them by all adjacent constraints and both triangle lower bounds. It is enough to retain the projection (e,t,q), rather than all tail coefficients, since the ensuing graph search computes the root exactly. Deduplicate these projections for each h.

For cubic f=1+a y+b y²+c y³ and r=9, the quotient is 1+nx+q x²+p x³. Then c9=cp and c8=cq imply p,q>0. For n=14,15, the Turan bound U9<=64<84=L3=L6. From c3=na+p and c6=c+bq, we get a,b>0. Loop over c,p with cp<=U9, a with na+p<=U3, b with nb+ap<=U5, and e=a+q in its range. Check all coefficient bounds on the exact product:
~~~text
1,n,a+q,na+p,b+aq,nb+ap,c+bq,nc+bp,cq,cp
~~~
No survivor.

For quadratic f=1+a y+b y², irreducibility and a negative real root imply both roots real negative (positive roots of f would yield positive real roots of I); thus a,b>0 and a²>4b. Quotient 1+nx+q x²+v x³+w x⁴+p x⁵. c9=bp and c8=bw force p,w>0. Loop over b,p,w by those upper bounds and a positive with discriminant positive. Since c5=p+a(t-na)+bn>=L5, once p+a(U3-na)+bn<L5 and 2na>U3 the quadratic bound is strictly decreasing for all subsequent a, allowing the loop to stop. For t in its bounds set v=t-na; for e in its bounds set q=e-a. These may be negative; the program imposes no positivity on them. Check exact product and constraints. No survivor.

|n|h=2 projected (e,t,q)|h=3 projected (e,t,q)|other factors|
|---|---:|---:|---:|
|14|1513|0|0|
|15|51177|1316|0|

### r=10, n=15

For all factor degrees above one, use the same coefficient constraints:

* Degree four: f=1+a y+b y²+c y³+d y⁴, quotient 1+nx+q x². Odd coefficients force a,b,c,d>0 and c10=dq forces q>0. Loop over d,q using U10, c,b,a using the odd coefficient upper bounds, checking the exact product.
* Degree three: quotient 1+nx+q x²+p x³+w x⁴. c10=cw and c9=cp give p,w>0. Loop over c,p,w via those top bounds, c3=na+p and c7=nc+bp in their ranges and congruence classes, and e=a+q. This permits negative a,b,q if the coefficient equations allow them.
* Degree two: quotient 1+nx+q x²+p x³+w x⁴+u x⁵+v x⁶. f has a,b>0 and a²>4b. c10=bv and c9=bu give u,v>0. Loop over b,u,v; bound a by the same decreasing quadratic argument with c5=u+a(t-na)+bn; set p=t-na and q=e-a. c7=au+bp gives bounds before enumerating c8=av+bw in its congruence class. w may be negative. Check exact product.

All three have zero survivors. For rational squared roots, the upper h bound is 26 (the Turan bound U3=390); exact incidence search with no coefficient-vector filter eliminates every nonsquare h in this range.

## Exact incidence pruning for rational squared roots

Fix a maximum clique of order r and let F=H-C be the graph on m=n-r outside vertices. Enumerate all unlabeled F by edge-mask permutation orbits, relabeling each representative by decreasing degree to accelerate search. The clique polynomial is
\[
 (1+x)^r+\sum_{S\ne\emptyset:S\text{ clique of }F} x^{|S|}(1+x)^{|D(S)|},
\]
where D(S) is the common core neighborhood. Every contribution at \(x^2=-1/h\), scaled by \(h^{\lfloor r/2\rfloor}\), has two integer coordinates in the basis (1,x). Both must sum to zero. Precompute the two coordinates for every (s,d) with d+s<=r, and for each d interval precompute extrema in directions (1,0),(0,1),(1,1),(1,-1).

The key improvement is to apply interval pruning to *partial* degree and incidence assignments, not just completed ones.

**Partial degree assignment.** As outside degrees d_j are assigned in order, for each clique S keep the sum of assigned d_j and minimum of assigned d_j, default r. The common neighborhood satisfies
\[
 \max(0,\sum_{j\in S\text{ assigned}}d_j-(|S|-1)r)
 \le |D(S)|\le \min(r-|S|,\min_{j\in S\text{ assigned}}d_j).
\]
Unassigned degrees are nonnegative, so omitting them only relaxes the lower bound. Independently sum precomputed intervals over every S and add the exact core value. If any direction excludes zero, all completions are impossible. Incremental updates replace old interval endpoints by new endpoints (not interval arithmetic subtraction of unknown values). The edge-count cap and existence of some permissible e are tested at each branch. At a complete degree vector, apply the triangle and 4-clique DP from the order-13 classification if a coefficient projection filter is available.

**Partial incidence assignment.** Enumerate core row masks modulo permutations of indistinguishable core columns, by choosing counts of ones in groups with the same previous row patterns. For each S let D0 be the intersection of already assigned row masks, u the number of unassigned rows in S, and d_j their known degrees. The sharper bounds are
\[
 \max(0,|D0|+\sum_{j\in S\text{ unassigned}} d_j-u r)
 \le |D(S)|\le\min(|D0|,r-|S|,\min_{j\in S\text{ unassigned}}d_j).
\]
The lower bound follows from the union bound on missing core vertices. These ranges give another exact interval test in the four directions. If coefficient projections are used, they also bound t,q: contributions from S are binom(|D(S)|,3-|S|) and binom(|D(S)|,4-|S|) when those indices are nonnegative, monotone in |D(S)|. Check overlap with candidate t and q intervals. At full assignment all ranges become exact; the root test uses integer coordinates, not floating-point tolerance.

Each prune is a necessary condition, and all graph representations are visited unless a necessary condition fails. The entire replay finds zero root leaves for every relevant (n,r,h).

Representative replay results:

|n|r|h|partial degree nodes|complete degrees passing root intervals|degree vectors after count filter|incidence nodes|roots|
|---|---|---|---:|---:|---:|---:|---:|
|14|8|2|56088|375|73|280|0|
|14|9|2|7071|0|0|0|0|
|15|8|2|2718200|120950|78705|514126|0|
|15|9|2|307987|2651|2643|8266|0|
|15|9|3|47644|0|0|0|0|
|15|10|2|20034|139|139|658|0|
|15|10|3|4744|0|0|0|0|

All larger nonsquare h<=26 for n=15,r=10 also have zero roots.

## High independence numbers

For n=14,r>=10 and n=15,r>=11, outside size is at most four. The complete sorted core-column enumeration from the order-13 classification applies. With prime 10007 exceeding all possible coefficients (max binom(15,7)=6435), nonconstant rational common factors cannot lose degree on reduction. There were 13 and 18 modular positives respectively, all rejected by exact rational gcd. No assumptions on the degree or irrationality of a squared root are made in this stage.

## Reproduction and limits

From the repository root:
~~~sh
python3 problems/imaginary-independence-root-minimum/sims/replay_irrational_bounds.py
~~~
Uses GNU C++17 and Python standard library. The wrapper compiles the previous classification programs with the two explicit parameter adaptations, plus vector9.cpp, vector10.cpp, root_search.cpp. The latter source implements the partial-degree/incidence interval search. All C++ coefficient inequalities fit signed __int128 for the exact n,r tested (even the looser Fisher–Ryan caps yield at most 127 bits including the top bit of a positive integer); ring evaluation coordinates for h<=26,n<=15 fit signed 64 bits. The modular filters use exact rational gcd on every positive. The complete local replay ended:
~~~text
CERTIFICATE PASSED: 16 <= minimum irrational imaginary-root order <= 19
~~~
The rigorous result is this interval, conditional on review of the earlier order-13 classification and the current finite enumeration. Orders 16,17,18 remain unexcluded; the witness may not be minimum. Neither heuristic failure nor incomplete search is a lower-bound certificate.
