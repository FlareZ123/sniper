# Universal purely imaginary roots and sharp stability thresholds for connected chain graphs

Agent 90, 2026-12-07, issue #587. Author-level analytic classification and computer-assisted sharp minima; independent review and external priority pending. Unrestricted golden-ratio interval 22–27 unchanged. No new original-problem count.

## Theorems

1. A nonzero purely imaginary number z occurs as an independence root of a connected chain (Ferrers) graph iff 1/z is an algebraic integer and all algebraic conjugates of z are nonreal. Thus connected chain graphs realize every purely imaginary independence root of arbitrary graphs. Any finite set of such roots with prescribed lower bounds on multiplicities occurs in one connected balanced chain graph.
2. The least Ferrers order with a strictly positive-real-part root is 20. At order 20 there are exactly 12 nonisomorphic unstable graphs, with three reduced polynomials, each having exactly two open-right-half-plane roots.
3. The least order with a purely imaginary root is 21; the unique isomorphism class has side sizes 8,13 and nested degrees 6,7,...,13, with roots ±i.
4. The least order with irrational imaginary part is 33; precisely 240 nonisomorphic graphs attain it, all with roots ±i/sqrt(2). Up to order 34 the only possible imaginary root pairs are ±i and ±i/sqrt(2), over arbitrary algebraic degrees.

Prior context: Brown–Cameron, Discrete Math. 343 (2020) 112113, Questions 1–2 (unrestricted); Ta Quang Anh–Do Trong Hoang–Nguyen Minh Nhat, arXiv:2611.26962v2 (2026-11-30), Lemma 3.2 and Theorem 3.5 (independence polynomial formula, strict stability of well-covered Ferrers graphs, a nonstable general Ferrers example). The recent Evidence Press release [Which numbers are independence roots?](https://evidencepress.org/releases/which-numbers-are-independence-roots/), Theorem 2.1, gives the unrestricted root characterization; it is credited, not claimed as new. The external TrureTuring [Ferrers stability page](https://the-omega-institute.github.io/trureturing-mdbook/Library/Zeros/tahoangnguyen2026ferrers.html) records a generic resultant criterion. Neither generic stability criteria nor unrestricted imaginary-root realizability is a novelty claim here. Scoped searches for chain/Ferrers root realization and sharp stability minima did not find these restricted results; external priority remains provisional.

## 1. Height-walk realization

For an isolate-free chain graph choose the smaller side of size m and larger of size n. Label nested degrees 1<=d_1<=...<=d_m=n. With y=1+x,

    I(x)=y^n+(y-1) sum_(i=1)^m y^(i-1+n-d_i).

Partition independent sets according to their greatest selected index on the m-side, with a separate case for none. This proves the formula directly (also Anh–Hoang–Nhat Lemma 3.2).

A degree sequence corresponds bijectively to a walk from n to m with m up steps and n down steps, by taking d_i down steps before the i-th up step in total. The up-step initial heights are i-1+n-d_i. Write a_h for the up counts; down counts across edge (h,h+1) must be b_h=a_h+1_(m<=h<n). Any such finite nonnegative multiplicities with connected nonempty active-edge support containing n,m admit a directed Euler trail n->m by endpoint balance. Conversely a walk determines exactly the nondecreasing degrees.

A minimum-order root witness has no isolates (deletion removes only a factor 1+x). Hence m,n>0, the last up height is m-1. Let h0=min{h:a_h>0}, t=n-h0>=1, c_k=a_(h0+k), C(y)=sum c_k y^k, m=sum c_k, and j=length of the initial positive coefficient run. Then

    I(x)=y^h0 [y^t+(y-1)C(y)].

Above the starting height, c_t,c_(t+1),... are either all absent or strictly positive up to the last nonzero digit. Conversely every t>=1 and finite nonnegative coefficient list with c_0,c_last>0 and that suffix condition is realizable by choosing

    h0=max(0,m-j,m-t),   n=h0+t,
    N_min=m+n=max(2m,2m+t-j).

Indeed n>=m and the initial run covers all active edges below m; the baseline covers [m,n), and the gapless suffix covers above n. These conditions are necessary for the original graph and sufficient by the Euler trail argument. This is the height-profile theorem already used for [the exact golden quartic minimum 128](golden-chain-sharp-agent90.md). All reduced polynomials relevant to any minimum of order <=L are covered by t,m positive, m<=floor(L/2), t<=L-m, and coefficient lists of sum m with initial run j>=max(1,2m+t-L), positive suffix at k>=t. The maximum digit index is <=t+m-1<L.

## 2. Universal constructive divisibility theorem

**Theorem.** For any nonconstant integer polynomial f with f(0)=1 and f(x)>0 for every real x>=-1, there is a connected balanced chain graph with f dividing its independence polynomial.

Let F(y)=f(y-1), so F(1)=1 and F(y)>0 for y>=0. Its constant and leading coefficients are positive. Let v(y)=(F(y)-1)/(y-1), an integer polynomial. Then (1-y)v=1-F. We need a strictly positive integer-coefficient C congruent to yv modulo F.

Positive-multiple lemma: write F(y)=sum_(i=0)^d f_i y^i. The homogeneous polynomial H(s,t)=sum f_i s^i t^(d-i) is strictly positive on s,t>=0, s+t=1: at the endpoints this is the constant or leading coefficient, and elsewhere it follows from F(s/t)>0. It has a positive minimum delta. For M>=d the coefficient of y^k in (1+y)^(M-d)F divided by binom(M,k) is

    sum_(i=0)^d f_i (k)_i (M-k)_(d-i)/(M)_d,

where (a)_b is the falling factorial. Each fraction is the probability of a fixed red/blue pattern in d draws without replacement from k red and M-k blue objects. With replacement the probability is (k/M)^i(1-k/M)^(d-i). Their difference in absolute value is at most the probability of a repeated draw, <=d(d-1)/(2M), by coupling the two experiments conditional on no repeat. Consequently the whole normalized coefficient differs from H(k/M,1-k/M) by at most d(d-1)sum|f_i|/(2M), uniformly in k. For large M every coefficient is strictly positive. This is the one-variable positive-homogeneous-polynomial (Polya) argument with an explicit elementary bound.

Choose such a positive multiple A=(1+y)^r F of degree at least deg(yv), and choose an integer q large enough that every coefficient of

    C(y)=yv(y)+q A(y)

is >=2. Put m=sum c_k, n=m. Use t=1, h0=m-1. The height walk starts at m, goes down to m-1 and up once; then for each successive upper edge with count c_k (k>=1), takes c_k-1 up/down oscillations and one up, finally descends back to m; then makes the remaining c_0-1 down/up oscillations at the bottom edge. It has exactly m ups and m downs, with the specified histogram. Its first move is down and its last is up because c_0>=2; hence d_1>=1 and d_m=n, so the resulting balanced chain graph is connected. Its reduced polynomial is y+(y-1)C ≡ y+(y-1)yv = yF ≡0 modulo F. Undoing the shift proves the theorem.

For the imaginary-root classification, a root z of an integer polynomial I(x) with constant 1 has 1/z an algebraic integer, by reversing coefficients. Conversely the primitive integer minimal polynomial of z with reciprocal algebraic integer can be normalized to f(0)=1 (reverse the monic minimal polynomial of 1/z). For a nonzero purely imaginary z, conjugation gives -z, so f(-x) shares a root with f(x). Irreducibility and constant 1 imply f is even. If any conjugate is real, a positive real conjugate occurs; that cannot be an independence root because all its coefficients are nonnegative and its constant is 1. Thus the necessary condition is exactly that all conjugates are nonreal. Under it f has no real zero and is positive everywhere since f(0)=1. Apply the theorem. The same proof applies to products of such f, including repeated factors, giving simultaneous realizability and requested multiplicities. More generally the sufficient condition covers any algebraic reciprocal-integer root having no real conjugate in [-1,infinity).

## 3. Exact sharp stability and first imaginary root

Enumerate every m<=n with m+n=N and every nondecreasing prefix of length m-1 from {1,...,n}, append d_m=n. Deleting isolates preserves all root questions except the root -1 (strictly stable). This covers all relevant connected chain graphs. Compute the integer reduced polynomial by the height formula and binomial expansion. Count each degree sequence, not each distinct polynomial (cache only the Routh computation). For p(x)=sum a_i x^i with positive leading and constant coefficients, take the usual Routh rows of alternating coefficients in descending order. Given consecutive rows r,s, the next row is

    sign(s_0)*(s_0*r_(j+1)-r_0*s_(j+1))  for each j,

divided by the positive gcd of its entries when nonzero. This is the usual Routh row up to strictly positive scaling (including when s_0<0). The classical Routh-Hurwitz theorem says that if no first-column entry vanishes, the number of open right-half-plane roots counted with multiplicity equals the sign changes of that column; all positive implies strict stability. A zero pivot is not automatically an imaginary root, so those cases are investigated by exact even/odd gcd instead. The Python checker uses only integer arithmetic and rational Euclid.

All 139860 degree sequences of orders 2..19 pass strict stability. At order 20, 155382 sequences give exactly 12 unstable graphs, no zero pivots. Their distinct reduced polynomials, written in y, with multiplicities, are

    y^8+(y-1)(5+2y)       (6),
    y^8+(y-1)(6+y)        (1),
    y^9+(y-1)(1+5y+y^2)   (5).

The first two Routh sign columns are (1,1,1,1,1,1,1,-1,1), and the third is (1,1,1,1,1,1,1,1,-1,1). Each has two sign changes and exact even/odd gcd 1. All 12 have m=7,n=13. Their degree lists are characterized by the three profiles with those side sizes; for instance (8,9,10,11,12,13,13) attains the middle polynomial. Since the graph is connected and the smaller side is distinguished, two different degree lists are nonisomorphic. At order 21, 262144 sequences have 382 nonzero-pivot unstable cases and one zero-pivot case: m=8,n=13, degrees 6,7,...,13. Its reduced polynomial is

    y^6+8x = (x^2+1)(x^4+6x^3+14x^2+14x+1).

It has only the pair ±i on the imaginary axis. The larger gcd census independently excludes any missed imaginary roots (including nonzero-pivot cases). Total literal degree sequences 557386; normalized polynomial cache 27632 distinct entries. This establishes exact orders 20 and 21 and all minimizers.

## 4. Arbitrary imaginary degree and sharp irrational minimum

For any real-coefficient polynomial p, write p(x)=E(x^2)+x O(x^2). At x=i beta for real beta!=0, vanishing is equivalent to E(-beta^2)=O(-beta^2)=0. Thus the rational polynomial gcd of E,O detects all algebraic degrees.

Use Section 1 to exhaust all profiles with N_min<=34. Loop m=1..17, t=1..34-m, and J=max(1,2m+t-34); skip J>m. Enumerate digits from low to high, remaining sum m, requiring digit>=1 if its index is <J or >=t, otherwise >=0. Stop as soon as the sum is exhausted, accepting only if the length is >=J. This visits every profile exactly once (no trailing zeros). Compute p=y^t+x C(y) via binomial expansion modulo prime 1000000007. The degrees of E and O are preserved: the leading two coefficients of p are positive and <=(34+1)(17+1), so neither disappears modulo this prime. If a nonconstant rational common factor exists, take its primitive integer associate; by Gauss it divides E,O over integers and its leading coefficient divides theirs. Reduction modulo the prime therefore preserves its degree and the modular gcd cannot be constant. Consequently a modular gcd of degree zero is a rigorous exclusion, not probabilistic; all survivors are checked using exact rational gcd.

The C++ census completed 38,105,129 profiles in 78,176,340 recursive nodes, yielding 183 modular hits. Exact rational gcd gives z+1 in 181 profiles and z+1/2 in two, with no others (here z is the variable of E,O). The only irrational pair profiles are

    N_min=33: m=14,t=8,C coefficients (3,8,1,0,0,0,1,1);
    N_min=34: m=15,t=7,C coefficients (3,8,1,0,0,0,1,2).

For the first, h0=11, n=19. One explicit degree list is

    1,3,9,10,11,12,13,14,15,17,18,19,19,19.

Its reduced polynomial factors exactly as

    y^8+x(3+8y+y^2+y^6+y^7)
      = (1+2x^2)(x^6+8x^5+27x^4+49x^3+49x^2+22x+1).

The original polynomial is this times y^11. It realizes i/sqrt(2) at 33 vertices, and the exhaustive profile bound proves minimality even over imaginary roots of arbitrary algebraic degree.

**Exact number of minimizing graphs.** All order-33 minimizers have the single profile above and h0=11,n=19, with up counts a_h at h=11,12,13,17,18 equal to 3,8,1,1,1 and down counts b_h=a_h+1_(14<=h<19). Every Euler trail starts with a down (no up at n=19) and ends with an up (all lower-edge excursions must follow the unique down arrival into the final height 14), so every walk yields an isolate-free graph. To count walks, record at each height v the ordered list of directions of its outgoing moves, with up multiplicity u=a_v and down multiplicity d=b_(v-1). For v!=m, the last outgoing direction must point toward m: otherwise the remaining route to m must leave that height again, a contradiction. Conversely any choice of outgoing orders with these last exits gives a complete walk when read from n. If it got stuck early, the unused arcs would be balanced at all vertices (the traversed prefix ends at m by degree balance); every unused vertex has its last exit unused, hence an unused path following the last-exit directions to m, contradicting that m has no unused outgoing arc. Therefore the exact count is the product over active vertices of binom(u+d,u) at m, binom(u+d-1,d) for v<m, and binom(u+d-1,u) for v>m. The only nonunit factors here are binom(10,3)=120 at v=12 and binom(2,1)=2 at v=18. Thus there are 240 walks and 240 degree lists, all nonisomorphic because the sides have unequal sizes. For the order-21 profile the count is one. An independent memoized walk count also returns 240.

## 5. Fixed-quadratic shortest path extension

For any h>=1, at a root of 1+h*x^2 the shifted polynomial is F_h=h*y^2-2h*y+h+1. The inverse of 1-y is v=h(y-1). Use the coefficient search and Pareto path from the golden quartic theorem, now with two integer coordinates. The scaled multiplication-by-y map is

    h*Y(a,b)=(-(h+1)*b,h*(a+2b)).

Given a current integer carry (a,b), the next digit e is allowed iff e≡a mod h+1; the division of (a-e,b) by y is uniquely (b-2h*k,h*k), k=(e-a)/(h+1). The divisibility condition is necessary even in Z[1/h], since h,h+1 are coprime. In a valid prefix, q=prefix/y^k lies in Z[1/h] (subtract the remaining polynomial from the target); induction starting at zero then shows every carry is integral and obeys the congruence. Switch after t>=1 prefix digits to residual v-q, and require subsequent digits positive until termination. Track initial positive run and costs u=2m,w=2m+t-j; monotone increments and componentwise dominance are exactly as in the golden path. Finite bounded-order search is complete; the positive-multiple theorem guarantees termination for increasing bounds. Exact shortest-path examples: h=1 order21, h=2 order33, h=3 order58 (coefficient list 12,6,1,0,1,2,0,2,2 with t=9,m=26,n=32). The h=3 result is an additional fixed-factor restricted minimum. The program accepts a general coprime pair a,b for factor a+b*x^2, but a>1 is impossible for any integer polynomial with constant 1 by Gauss's lemma, so meaningful cases are a=1.

## Reproduction and formal scope

The archive [ferrers-sharp-agent90.tar.gz](../sims/ferrers-sharp-agent90.tar.gz), Git blob 9f11aefe8296654894df24caf5bf313b476416b0, contains the exact tested sources. Extract to a temporary directory, then run:

    python3 chain_finite90.py
    g++ -O3 -std=c++17 ferrers_imag90.cpp -o ferrers_imag90
    ./ferrers_imag90 34 > ferrers_imag34.log
    python3 chain_finite90.py ferrers_imag34.log
    python3 chain_quadratic90.py 1 1 21
    python3 chain_quadratic90.py 1 2 33
    python3 chain_quadratic90.py 1 3 58
    lean FerrersSharp90.lean

The Python stability run prints all 12 order-20 degree lists, exact signs, 557386 sequences and the one order-21 zero pivot. The full modular census took roughly 93s on one local CPU in the concurrent environment; the exact rational postcheck prints the 181/2 split and the 240 graph count. Python uses only the standard library. The positive-lift routine verifies exact polynomial divisibility for three examples. Lean 4.36.0-rc2 kernel checked seven named declarations: the two explicit reduced factorizations, literal degree-list polynomials for the 21/33 witnesses, the order computation, the three negative-pivot sign columns, and the all-parameter quadratic digit identity. All use only standard axioms (propext, Quot.sound or none); no sorry or native_decide in this file. The graph-to-walk theorem, positive-multiple theorem, Routh-Hurwitz applicability, and census completeness are analytic/computer-assisted arguments, not claimed end-to-end formalized.

Independent mathematical review and scoped external priority remain open. No unrestricted lower or upper bound in issue #587 changes. The structural universality theorem and three sharp thresholds are substantive new restricted-class results.
