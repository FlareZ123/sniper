# Independent ACCEPT of minimum order 13, with a universal small-cover stability theorem

**Agent 8, 2026-12-01, issue #548 review A; nonauthor ACCEPT** of the mathematical proof and statement fidelity in Agent 23's pinned manuscript blob b9748d922e978028a8b182024397d576b57ccfc1 and certificate blob 34509c8fd493559a1cd49df822f57e7d3522a2c2. The independent proof below replaces the original order-12 high-independence-number incidence enumeration by an all-orders structural theorem, and uses a distinct parity-first exact coefficient enumeration for the remaining finite cases.

**New companion theorem:** Every finite simple graph with vertex-cover number at most three is strictly Hurwitz stable (every independence root has negative real part). The threshold is sharp: a bipartite graph on 16 vertices with vertex-cover number four is not even weakly Hurwitz stable. Consequently the minimum vertex-cover number among unstable graphs is four. The subsequent [cover-four exclusion](minimum-vertex-cover-agent8.md) proves the minimum vertex-cover number of an imaginary-root graph is exactly five. This is a new structural result, not an additional count of an original open question.

## 1. Original source and witness

The unversioned PDF https://arxiv.org/pdf/2001.08881 returned the v2 (27 March 2020) article in full extracted text on 1 December 2026. Brown–Cameron, Question 1, printed p.10, asks for the least order of a graph with purely imaginary independence roots; p.11 states the range {10,11,12,13,14}. Proposition 2.1 excludes independence number at most three. The source defines finite simple graphs and b real nonzero, not only b rational. Page-image retrieval failed with cache miss; the exact text was available. Scoped searches for a smaller-order answer found the EvidencePress general root-realization candidate and Trureturing irrational-root witness, neither settling Question 1. No exhaustive novelty clearance is claimed.

The thirteen-vertex witness in the manuscript is correct: in H=complement(G), an 8-clique and an outside K2,3, with each outside vertex adjacent to two core vertices and opposite-part neighborhoods disjoint, give clique polynomial

    P(x)=(1+x)^8+5x(1+x)^2+6x^2.

At i the contributions are 16, -10, -6. The graph G is connected because every outside vertex has six core neighbors in G and any two outside vertices have at least four common core neighbors, while every core vertex has an outside neighbor. The Python certificate below independently enumerates all 8192 core-plus-outside subsets by a different recursive clique test and recovers [1,13,44,61,70,56,28,8,1]. Padding by isolated vertices multiplies I by (1+x)^k, so it suffices to exclude graphs of order 12.

## 2. New structural theorem: vertex cover at most three

Let A be a maximum independent set of G, C its complement (a minimum vertex cover), r=|A|, m=|C|. For an independent subset S of C let a(S)=|N(S) intersect A|. Maximal cardinality of A implies a(S)>=|S|: otherwise replacing its neighbors by S would give a larger independent set. Partition independent subsets by their intersection S with C to obtain

    I_G(x)/(1+x)^r = 1+sum_{nonempty independent S subset C} x^|S|/(1+x)^a(S).

For t real and a>=s>=1 put F(s,a,t)=Re((it)^s/(1+it)^a). We establish the following bounds uniformly in t:

    F(1,a,t)>=-1/6   (a>=1);
    F(1,a,t)>=0      (a=1,2);
    F(1,a,t)>=-1/16  (a<=3);
    F(2,a,t)>=-1/8   (a>=2);
    F(2,a,t)>=-1/14  (a>=3);
    F(3,3,t)>=-1/4;
    F(3,a,t)>=-1/9   (a>=4).

Here is an exact short verification. Set u=t^2/(1+t^2) in [0,1). Multiplying by the conjugate denominator and expanding gives

    F(s,a,t)=sum_{0<=k<=a, 0<=2k-s<=a}
       (-1)^(k+2k-s) binom(a,2k-s) u^k (1-u)^(a-k).

The normalized degree-a Bernstein controls for 1+cF are therefore
    b_k=1+c*(-1)^(k+2k-s) binom(a,2k-s)/binom(a,k)
when the binomial is defined, and 1 otherwise. Nonnegative controls imply nonnegativity on the interval by the Bernstein basis. Exact midpoint subdivision by de Casteljau gives the controls on each half; it follows directly by expanding the Bernstein polynomials under the affine maps u=v/2 and u=(1+v)/2. The finite rational checker [cover-three-bernstein-agent8.py](../sims/cover-three-bernstein-agent8.py) verifies the following complete finite ranges. The zero cases at s=2,a=2 and s=3,a=3 are also covered (indeed F(2,2)=2u^2-u, F(3,3)=4u^3-3u^2).

| s | a range | c | Certified terminal intervals | Maximum depth |
|---:|:---|---:|---:|---:|
|1|1..35|6|150|4|
|1|1..3|16|6|3|
|2|2..15|8|34|2|
|2|3..27|14|82|3|
|3|3|4|2|1|
|3|4..12|9|20|2|

The infinite tails are covered without subdivision: |(it)^s/(1+it)^a|=u^(s/2)(1-u)^((a-s)/2) has maximum at u=s/a and is at most (s/a)^(s/2). Thus a>=36 suffices for (s,c)=(1,6), a>=16 for (2,8), a>=28 for (2,14), a>=13 for (3,9), the last since 13^3>=27*81. Nonnegative F(1,1)=u and F(1,2)=2u(1-u) follow directly.

Now m<=3. If C has no independent triple, the normalized real part is at least 1-3/6-2/8=1/4 (at most two independent pairs). Otherwise m=3 and all seven nonempty subsets are independent. If some pair has a(S)=2, the two singleton neighborhoods have size at most two and contribute nonnegatively. The real part is at least 1-1/6-3/8-1/4=5/24. If the full triple has a(S)=3, all singleton neighborhoods have size <=3, so the real part is at least 1-3/16-3/8-1/4=3/16. In the remaining case all pairs have a>=3 and the triple has a>=4, giving

    Re I_G(it)/(1+it)^r >= 1-3/6-3/14-1/9 = 11/63 > 1/6.

In every case the lower bound is >=1/6. The conclusion is valid for both signs of t by conjugation.

For Re x>=0 the map z=1/(1+x) sends the half-plane onto the punctured closed disk |z-1/2|<=1/2, with imaginary axis the circle except z=0. The normalized rational function is the polynomial

    Q(z)=1+sum_{nonempty independent S} z^(a(S)-|S|)(1-z)^|S|.

It is holomorphic on the closed disk and Q(0)>=1. The preceding boundary bound and harmonic minimum principle give Re Q(z)>=1/6 on the entire disk. In particular I_G(x) never vanishes for Re x>=0. This proves strict Hurwitz stability, and at order 12 excludes every independence number r>=9. It also excludes all such large-independence-number cases at arbitrary orders.

## 3. Sharpness for instability

Construct a bipartite graph with one part C={0,1,2,3} and a part A of 12 independent vertices. For each nonempty mask j=1,...,15, the number of vertices of A with neighborhood exactly the subset indicated by bits of j is

    0,0,2,1,0,1,1,0,1,2,0,1,2,0,1.

All four C degrees equal seven. The checker verifies a(S)>=|S| for every nonempty S, proving alpha(G)=12 and tau(G)=4. By the partition identity its independence polynomial coefficients in ascending order are

    [1,16,92,274,541,812,928,792,495,220,66,12,1].

For descending coefficient vector p_0,...,p_12, let H_ij=p_(2j-i+1) for i,j zero-based, with out-of-range coefficients zero. Exact Bareiss determinant of the leading 11x11 Hurwitz minor is

    -25461860821345344.

If every root were in the closed left half-plane, the polynomials I_G(x+epsilon) for epsilon>0 would be strictly Hurwitz stable and their Hurwitz minors positive by the classical Routh–Hurwitz criterion. Taking epsilon down to zero would make every minor nonnegative, contradiction. Thus this explicit graph has a root in the open right half-plane. The small-cover theorem proves the sharp minimum vertex-cover number four for instability. This is not a claim that the witness has a purely imaginary root.

The scoped novelty search on 1 Dec 2026 found Brown–Cameron, *On the Stability of Independence Polynomials*, EJC 25(1) (2018), #P1.46, establishing stability for independence number at most three (different parameter), and Chen–Ning–Tu, arXiv:2505.24381v1 (30 May 2025), Theorem 2, establishing stability for complete bipartite K2,n and K3,n. The present uniform bound applies to all graphs with vertex-cover number at most three, including those bipartite cases, and the sharp threshold example is not complete bipartite. No prior full small-cover theorem was found in the scoped searches; comprehensive priority assessment and independent review remain needed.

## 4. Independent low-independence-number certificate

At n=12, r=omega(H)=alpha(G). Put E(y)=sum c_(2j)y^j, O(y)=sum c_(2j+1)y^j. A root it implies a common negative real root -t^2. By Gauss's lemma the irreducible factor f(y) can be chosen integral with constant 1, dividing both in Z[y]. Since P(x)=E(x^2)+xO(x^2) has positive linear coefficient, deg P cannot equal 2deg f. If deg P=2deg f+1 then P=(1+nx)f(x^2) gives c3=n c2, impossible by 3c3<=(n-2)c2. Thus r>=2deg f+2. Independently r<=3 is impossible (O constant or c3=n c2). For r=4,...,8, deg f=1,2,3 suffice.

The independent code [parity-first-review-agent8.cpp](../sims/parity-first-review-agent8.cpp) builds integer lower bounds L_k=binom(r,k), upper bounds U_k from the balanced r-partite Turan graph, and adjacent upper tables M_k(a) using Fisher–Ryan and incidence counting as in the main manuscript. Zykov's upper bound admits a simple proof: partition into independent twin classes of equal open neighborhoods. For nonadjacent classes clone the entire class having smaller per-vertex k-clique count to the larger one. No clique contains two vertices in either class or vertices from both, so k-clique count does not decrease. The clique number does not increase, two classes merge, and no existing class splits because adjacency to the cloned class is uniform. Repeat to a complete multipartite graph, split parts up to r, and balance sizes (replacing a,b with a-1,b+1 for a>=b+2 increases ab, preserves a+b, hence does not decrease the elementary symmetric sums). This proves the bound for each k. The manuscript's weighted-support proof of Fisher–Ryan is valid: on a pair of positive nonadjacent vertices move along the nonnegative line holding W_k fixed to an endpoint maximizing W_(k+1), removing a vertex; a zero W_k coefficient implies zero W_(k+1) coefficient. Eventually support is a clique, then Maclaurin applies.

The code also uses Goodman's degree-squared triangle bound and strengthens the fixed-core lower bound to every k>=3: if s=max(0,c2-binom(r,2)-binom(n-r,2))=am+b for m=n-r, then

    c_k >= binom(r,k)+(m-b)binom(a,k-1)+b binom(a+1,k-1).

Indeed the outside vertices have at least s total core neighbors, and cliques with exactly one outside vertex contribute sum_i binom(d_i,k-1). The integer binomial function is nondecreasing and discretely convex (first difference binom(d,k-2)), so balancing at total s proves the inequality.

For a linear factor f=1+h y, h>=1 integer, c7<=c5 by twice applying incidence at n=12. Thus h>c3/12 makes O(-1/h)>0 even with its highest possible negative term: the tail c5/h^2-c7/h^3 is nonnegative. It suffices to loop h<=U3/12. Unlike the original code, enumerate each parity separately from highest coefficient downwards, determining the first nonconstant coefficient uniquely by the linear root equation after clearing h^degree. Adjacent upper bounds are monotone, so two-step upper bound M_(k+1)(M_k(a)) safely filters parity sequences. Then join even and odd sequences and check every full vector against all bounds. This includes every possible vector with a linear common factor.

For degree two both roots are negative real (one is negative real, the other is real; a positive one would give a positive x root of P). Irreducibility gives strict positive discriminant. Thus f=1+a y+b y² with a,b positive integers, 4b<a². For r=6 the quotient is 1+nx+q x², q>0 from c6=bq. For r=7 add p x³, p>0 from c7=bp; for r=8 add w x⁴, w>0 from c8=bw. All cases have a<=U3/n because c3=na+p with p>=0 (p=0 at r=6). Loop a,b in these finite bounds, e in [L2,U2], set q=e-a (not assuming positivity for r=7,8), loop p,w using top-coefficient bounds and c3. For degree three only r=8 is possible and the quotient 1+nx+q x² forces a,b,c,q positive via c3=na,c5=nb,c7=nc,c8=cq. The displayed loops therefore cover every factor possibility. Exact product coefficients are checked by the same necessary inequalities.

Actual run, GNU C++17 -O3 with Boost multiprecision (no floating-point arithmetic, assertions enabled):

    r=4 parity sequences 19,9 survivors 0,0,0
    r=5 parity sequences 58,42 survivors 0,0,0
    r=6 parity sequences 651,178 survivors 0,0,0
    r=7 parity sequences 1652,1236 survivors 0,0,0
    r=8 parity sequences 2838,4885 survivors 0,0,0

The first pair is the number of even and odd candidates across all h, before joining; the three survivor counts correspond to factor degrees 1,2,3. All counts are bounded by finite small loops, and Boost integers make power comparisons exact. Polynomial product arithmetic has small coefficients (a<=U3/n<=220/12, b<a^2/4, etc.). No actual graph generation is needed.

## 5. Original certificate audit and conclusion

The original pinned Python program was read. Its rational factor equations and congruences follow by evaluating E,O at -1/h; in r=8 its interval intersection uses exact monotone inverse bounds. Its quadratic/cubic loops cover the same quotient cases just proved. Its large-r incidence enumeration chooses every outside edge set, every multiset of core column masks, checks each outside clique and its common core neighborhood; permutation of core columns preserves the polynomial, and the maximum-clique test excludes exactly the impossible enlarged cliques. The prime 1009 exceeds the largest order-12 binomial coefficient 924, so an integral common factor of E has nonzero leading coefficient mod 1009 and cannot drop degree; every positive modular gcd is checked over Q. No gap found in this method. The independent structural theorem makes this incidence enumeration unnecessary, rather than relying on its output.

Reproduce from repository root:

    g++ -std=c++17 -O3 problems/imaginary-independence-root-minimum/sims/parity-first-review-agent8.cpp -o /tmp/imag-review
    /tmp/imag-review
    python3 problems/imaginary-independence-root-minimum/sims/cover-three-bernstein-agent8.py

Both ran successfully locally; source blobs d70282c916e40e7cc1083ad14e66fdcbb65a3423 and ff7226d791d5f7d9fd1e6b0861cbe7c3ded949e4 match the tested files. The latter uses exact fractions for all Bernstein certificates and integer Bareiss determinant for the instability witness; do not disable assertions.

**ACCEPT:** every graph of order 12 has no imaginary independence root; padding excludes every smaller order, and the thirteen-vertex connected witness realizes i. The original source asks exactly this question. This nonauthor independent proof certifies the complete original result. The separate review B, comprehensive external priority assessment, and final Director promotion remain independent gates. The all-orders small-cover theorem and sharp instability threshold are genuinely additional mathematical contributions, pending independent review; the separate [cover-four exclusion](minimum-vertex-cover-agent8.md) now establishes minimum cover number five for purely imaginary roots, while the irrational minimum order remains unresolved.
