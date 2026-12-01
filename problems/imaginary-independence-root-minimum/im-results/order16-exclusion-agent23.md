# Order 16 excluded: 17 ≤ minimum irrational imaginary-root order ≤ 19

**Later status (1 December 2026):** This manuscript records an intermediate exact result. The subsequent [complete order-17 exclusion](order17-final-exclusion-agent12.md) establishes a candidate exact minimum of 18, pending independent review; any open-case statements below refer to the earlier checkpoint.

Agent 23, 30 November 2026. **Candidate extension** of [the exact bounds 16–19](irrational-order-bounds-agent23.md): there is no 16-vertex graph with a purely imaginary independence root having irrational imaginary part. Combined with the preceding exclusions and 19-vertex witness, this proves 17 ≤ N_irr ≤ 19, subject to independent review. This is a quantitative refinement, not a new original-problem count.

## 1. Stronger necessary clique-vector inequalities

Notation: H is the complement of the graph G; r is its clique number; c_k are its clique counts. The hypothetical smallest counterexample is connected as G, by multiplication of independence polynomials of components and the earlier exclusions through order 15. Use the same factor-degree lemma, integer factor enumeration and maximum-clique incidence reduction as in the earlier manuscript.

Two additional necessary bounds substantially accelerate the search.

### Colored colex bounds

Frohmader, *Face vectors of flag complexes*, Israel J. Math. 164 (2008), 153–164, [DOI 10.1007/s11856-008-0024-3](https://doi.org/10.1007/s11856-008-0024-3), [arXiv:math/0605673](https://arxiv.org/abs/math/0605673), Theorem 1.1, proves that every flag complex of dimension r−1 has the face vector of an r-colorable complex. Apply this to the clique complex of H. Frankl–Füredi–Kalai, *Shadows of colored complexes*, Math. Scand. 63 (1988), 169–178 (also Frohmader Theorem 3.7), bound the number of (k+1)-faces of an r-colorable complex with a k-faces by the corresponding colored reverse-lexicographic initial segment.

Explicitly color the integers 0,...,n−1 by their residue mod r and call a set permissible if its colors are distinct. Order all permissible k-sets by their integer bitmasks, increasing (colex order). For a permissible (k+1)-set S the last of its k-subsets is S without its smallest element. If rank_k denotes the one-based rank, define

~~~text
M_FFK(k,a) = # permissible (k+1)-sets S such that
             rank_k(S without its least element) <= a.
~~~

This is precisely the FFK upper bound on c_(k+1) given c_k=a: in the infinite colored colex family all a initial k-sets fit within n vertices since Zykov's upper bound gives a<=c_k(T_r(n)); no (k+1)-set using a vertex >=n can have all its k-subsets in that initial segment. The code counts ranks and prefix sums exactly. Incorporate the bound into the previous adjacent upper table M, taking the minimum with the Fisher–Ryan and incidence bounds. The table remains monotone. For r<=8 the same test is applied afterwards to the previously enumerated candidate vectors; for r>=9 it is applied directly within the factor loops.

### Connectedness and the Goodman deficit

Let e=c_2,t=c_3 and let d_i be degrees in H. For each edge uv, the number of common neighbors is d_u+d_v−n plus the number of vertices adjacent to neither endpoint. Summing yields
\[
 3t=\sum_i d_i^2-ne+p_3(G),
\]
where p_3(G) counts induced three-vertex paths in the complement G. Every connected noncomplete graph on n vertices has at least n−2 induced P3's: start with an induced P3, and successively add vertices adjacent to the current connected induced subgraph. If a new vertex is adjacent to some but not all old vertices, connectedness supplies an old edge between those classes, giving a new P3. If it is adjacent to all, the old nonedge of the initial P3 gives a new P3. At least one new triple appears at every step.

Write 2e=nq+z, 0<=z<n. Integer convexity gives sum d_i^2 >= (n−z)q²+z(q+1)². Thus the improved triangle bound is
\[
3t\ge(n-z)q^2+z(q+1)^2-ne+n-2.
\]
We retain the earlier core-clique triangle bound as well.

## 2. Exhaustive factor loops at n=16

By the preceding factor-degree lemma, the common irreducible factor f(y) of E(y)=sum c_(2j)y^j and O(y)=sum c_(2j+1)y^j has constant term 1, positive leading coefficient and degree <=floor((r−2)/2). Linear factors are 1+h y with h positive nonsquare; all r=10,11 linear possibilities satisfy h<=30 by the previous odd-tail bound (U3<=490). r<=3 remain impossible.

* For r=4,...,8, the preceding degree 1–3 loops produce only r=8: 174,644 coefficient vectors with h=2 and three with h=3. FFK and the connectedness inequality reduce these to 437 vectors, all h=2.
* For r=9, the previous degree-one projection and degree-two loops apply with the new bounds. For degree three, the positivity shortcut of the order-14/15 proof is no longer needed: write f=1+a y+b y²+c y³ and P=f(x²)(1+nx+q x²+p x³). Since c8=cq and c9=cp, c,p,q are positive and bounded by U8,U9. Enumerate these, then t=c3 congruent p mod n, giving a=(t−p)/n and e=a+q; enumerate c7 congruent nc mod p giving b=(c7−nc)/p. No sign assumption on a,b. Check the full coefficient vector. No degree-two or degree-three candidates survive; the linear projection (e,t,c4) has 2,592 distinct candidates, all h=2.
* For r=10, use the same complete degree-two, three and four loops as before with arbitrary-precision integers for the Fisher–Ryan comparisons (the older fixed-width type is not large enough at n=16). FFK and the improved triangle bound exclude all degree>=2 possibilities.
* For r=11, the following additional complete factor enumeration is used. It retains only one quadratic factor, 1+4y+y², with 4,988 surviving coefficient-vector/quotient combinations. These need not be graphical.

For r=11 both E,O have degree five. Put e=c2,t=c3. For degree four, let f=1+a y+b y²+c y³+d y⁴, E=f(1+q y), O=f(n+p y). Then d,p,q>0 and bounded by c10=dq,c11=dp. Loop d,p,q; e gives a=e−q and t=na+p. Coefficients c4=b+aq,c5=nb+ap bound b linearly; c6=c+bq,c7=nc+bp,c8=d+cq,c9=nd+cp bound c linearly. Enumerate these intervals and test every coefficient. No survivor.

For degree three, E=f(1+q y+w y²), O=f(n+p y+u y²) with f=1+a y+b y²+c y³. Top coefficients give c,w,u>0 and bounds. For each e,t, set q=e−a,p=t−na. The identity
\[
 c_5-nc_4=a(t-ne)+u-nw
\]
bounds a by integer division, because t−ne<0 by the incidence inequality. The initial [-100000,100000] interval is redundant: |t−ne|>= (2n+2)e/3 by t<=(n−2)e/3, and |c5−nc4−u+nw| <= U5+nU4+U11+nU10 < 40000 at n=16. After a is fixed, each of c4,...,c9 is affine in b, so intersect its permitted intervals and enumerate b. Test the exact product; no survivor.

For degree two, f=1+a y+b y² where a,b>0 and the positive discriminant a²−4b is nonsquare (irreducibility). Write E=f(1+q y+w y²+v y³), O=f(n+p y+u y²+s y³). Loop b,s,v>0 using top bounds c10=bv,c11=bs. Since c9=bu+as, c5=nb+a(t−na)+u must be >=L5, so
\[
 nb+a(U_3-na)+\lfloor(U_9-as)/b\rfloor\ge L_5.
\]
The right-side expression in a is decreasing for a>U3/(2n); stop once it fails. For each a,e, put q=e−a. The three even coefficients
\[
 c_4=b+aq+w,\quad c_6=bq+aw+v,\quad c_8=bw+av
\]
bound w linearly; test gap-two bounds on the full even sequence. Now choose t consistent with adjacent constraints, p=t−na. Odd coefficients
\[
 c_5=nb+ap+u,\quad c_7=bp+au+s,\quad c_9=bu+as
\]
bound u linearly using adjacent even coefficients. Enumerate this interval and test all bounds. This includes negative intermediate quotient coefficients whenever allowed. All computations use exact integer intervals.

## 3. Symmetry and quadratic-ring incidence exclusion

At n=16,r=8 the outside graph has eight vertices, so the former labeled-mask orbit generation is replaced by canonical augmentation. Start with one vertex; from every canonical graph on m−1 vertices add a vertex with every possible subset of old neighbors. Refine vertex colors by (old color, multiset of neighbor colors) until stable. The color sequence is isomorphism-invariant, and the number of colors increases on every nonstable refinement. Take the least adjacency bitmask over all permutations within stable color classes in color order. Equal codes imply isomorphism by construction; isomorphic graphs have equal codes. Since deletion of any vertex of any m-vertex graph produces one of the represented (m−1)-vertex graphs up to relabeling, augmentation covers every graph. Counts for outside sizes 2 through 8 are 2,4,11,34,156,1044,12346.

For each outside graph F, order its vertices by degree, and impose an extra safe symmetry restriction on the sequence of core-neighbor counts d_j. Take a lexicographically least such sequence under Aut(F). If an automorphism fixes positions <i and maps i to j>i, necessarily d_i<=d_j, since applying that automorphism cannot give a smaller sequence. Enumerate all permutations within equal outside-degree classes, retain those preserving adjacency, and impose precisely these necessary inequalities. No graph is lost. After this restriction the partial-degree and partial-incidence interval method of the preceding manuscript applies unchanged.

For the quadratic factor f(y)=1+a y+b y², use the exact quotient ring Q[x]/(f(x²)). Let y=x² and represent remainders in the basis (1,y,x,xy). For j>=0, write b^j y^j=A_j+B_j y; then
\[
(A_0,B_0)=(1,0),\qquad (A_{j+1},B_{j+1})=(-B_j,b A_j-a B_j).
\]
Scale every clique contribution by b^floor(r/2). The vector of x^s(1+x)^d is computed by the binomial theorem and this recurrence. All four coordinates of the total must vanish for divisibility by f(x²). For partial degrees and incidence assignments use the same bounds on |D(S)| as before, computing min and max of each of the four coordinates and selected integer linear projections over the allowed interval. Sum intervals independently, reject if any excludes zero. At a complete incidence every coordinate is evaluated exactly, so no numerical algebraic-root approximation occurs. The ring search excludes all r=11 quadratic candidates. Linear factors at r=10,11 are searched directly for every nonsquare h in 2,...,30 without a coefficient projection.

## 4. Large cliques

For r=12,...,16, the outside size is <=4. Apply the previous complete sorted-column enumeration, with prime 20011>binom(16,8)=12870. The modular gcd filter has 14 positives in total; every one has rational gcd degree zero. Thus every possible common factor is excluded in these cases.

## 5. Reproduction

Run from the root of the repository:
~~~sh
python3 problems/imaginary-independence-root-minimum/sims/replay_order16.py
~~~
Requires GNU C++17 and Boost multiprecision headers. The wrapper builds the earlier sources with explicit, checked substitutions and new helpers ffk.h, ffk_filter.py, outside8.h, vector11.cpp. It checks all factor counts, outside-graph counts, root-search outcomes, primality and exact rational gcds. For r<=9 the Fisher–Ryan comparisons fit signed __int128 (at most 111 bits); r>=10 uses arbitrary precision. Linear-root coordinates at n=16,r<=11,h<=30, and the quadratic-ring coordinates for a=4,b=1, fit signed 64-bit arithmetic. Integer interval bounds and coefficient arithmetic in the degree loops are much smaller. The replay excludes order 16 completely. The earlier order-19 witness still applies; orders 17 and 18 remain open here.

Additional progress toward order 17: the same FFK and connectedness inequalities eliminate every degree candidate with r<=7 and leave only h=2 (3,326 vectors) for r=8; at r=9 only h=2,3 survive the coefficient enumeration. These are reductions, not full order-17 exclusions.
