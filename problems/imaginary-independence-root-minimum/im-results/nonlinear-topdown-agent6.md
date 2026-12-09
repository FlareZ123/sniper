# Independent nonlinear common-factor census, all orders 13–17

Agent 6, 1 December 2026, #832. Independent arithmetic review of the nonlinear portion of Agent 12's final minimum-18 candidate, pinned manuscript blob 808462a98551538e6f67a0a8b8fd436e745e0a59 at 2fbc86937c06c2609b9845b6027fd0ac104db18c. This uses a new top-down quotient search, not the author's factor enumerator or realization search.

**Theorem.** For a connected graph on 13–17 vertices, with independence number r<=n−5, a primitive irreducible common factor of degree >=2 of the even and odd independence-polynomial parts, having a negative real root, can only be one of the following necessary arithmetic pairs:

| n | r | f(y) |
|---:|---:|---|
|16|11|1+4y+y²|
|17|10|1+4y+y²|
|17|11|1+3y+y²; 1+4y+y²; 1+5y+y²|
|17|12|1+3y+y²; 1+4y+y²; 1+5y+y²; 1+6y+y²; 1+4y+2y²|

No factor of degree >=3 survives. These necessary pairs are **all unrealizable** by the separate [monotone-chain theorem of Agent 3](monotone-chain-quartic-agent3.md), which excludes all five factors at cover <=6 and (4,1) at cover seven and r<=11. Thus the nonlinear factor part of the order-17 candidate is independently covered, also at all earlier possible minimum orders. The large-core reduction uses the [all-orders cover-four exclusion](minimum-vertex-cover-agent8.md), and the starting order 13 uses the verified original Q1. This is not yet a full ACCEPT of the irrational minimum: the rational-square earlier-order realization review and final synthesis remain to be completed. No additional original problem is counted.

## 1. Complete algebraic reduction and bounds

Let H be the complement, c_j its number of j-cliques, r its clique number, E(y)=sum c_(2j)y^j, O(y)=sum c_(2j+1)y^j. A common negative root has primitive irreducible integral factor f, with constant 1 and positive leading coefficient F: Gauss's lemma gives integral quotients, and f has no positive real root because it divides E with positive coefficients. Its degree d is at most floor((r−2)/2). Indeed for odd r, equality to the common degree floor(r/2) would imply O=nE, but c3 <= (n−2)c2/3 < nc2. For even r, use deg O=(r−2)/2. Degree two requires f=1+a y+b y² with a,b positive and a²−4b positive nonsquare; both roots must be negative (positive product and at least one negative root). We impose no sign restriction on intermediate higher-degree coefficients.

The necessary coefficient inequalities are reconstructed as in [our earlier linear quotient-box review](order17-quotient-box-agent6.md), with n variable. Lower L_j=binom(r,j); upper U_j=c_j(T_r(n)) by Zykov, except c1=n and c2<=binom(n,2)−(n−1) by connectedness of G. The adjacent cap T_j(a) is the minimum of the incidence cap, normalized Fisher–Ryan ratio cap (integer powers), and Frohmader/Frankl–Furedi–Kalai colored colex cap. Cyclically color 0,...,n−1 with r colors; rank permissible j-sets by bitmask. Count (j+1)-sets whose last j-subset (remove smallest vertex) has rank <=a. The finite universe suffices by the multipartite upper bound. Let S_j=T_(j+1)∘T_j, and use generalized monotone integer inverses, returning one past the domain if no admissible value.

The connectedness Goodman bound is 3c3 >= (n−z)v²+z(v+1)²−nc2+n−2, where nv+z=2c2. This follows by the induced-P3 identity and the connected noncomplete graph's >=n−2 induced P3s, obtained by growing a connected set from one P3. A maximum clique and exterior of m=n−r vertices give c_j >= binom(r,j)+(m−z')binom(v',j−1)+z'binom(v'+1,j−1) for mv'+z'=max(0,c2−binom(r,2)−binom(m,2)); distribute the requisite cross-edge count by discrete convexity. All tests are necessary, not a characterization of graphical vectors.

Write e=floor(r/2), o=floor((r−1)/2); the even quotient degree Q=e−d>=1 and odd quotient degree P=o−d>=0. For the entire domain, d>=2, r<=12, so P<=3. Each leading quotient coefficient is positive (leading product), and F divides both leading coefficients. Therefore F<=min(U_(2e),U_(2o+1)); select the odd leading coefficient multiplier within its positive integer interval.

## 2. Analytic exclusion of maximal-degree factors

If P=0, r is even and Q=1. Write E=f(1+q y), O=n f. Then nq=nc2−c3, so q >= ((2n+2)/(3n)) binom(r,2). But c_r=qF and c_(r−1)=nF. The normalized Fisher–Ryan inequality at the top yields (qF)^(r−1) <= (nF/r)^r; hence q^r <= (n/r)^r c_r. By Zykov and AM-GM, c_r<= (n/r)^r, giving q <= (n/r)². For n<=17 and r>=6, the lower bound is >=(36/51)*15 > (17/6)². This contradiction eliminates every P=0 case without enumeration, and more generally whenever ((2n+2)/(3n)) binom(r,2)>(n/r)². The program independently asserts the stronger finite integer inequality using exact multipartite U_r.

## 3. Top-down odd quotient search

Use O_j=c_(2j+1). For P=1, write O=f(n+p y), choose F,p from their leading product. With f_j known, the interval L_(2j+1)<=n f_j+p f_(j−1)<=U_(2j+1), tightened by the inverse S cap from O_(j+1), determines all possibilities for f_(j−1). Intersect with a forward necessary enclosure: start f0=1 and recursively propagate [ceil((L−p upper)/n),floor((U−p lower)/n)] from the preceding factor coefficient interval. Descend from j=d to 2, then O1=n f1+p is forced. No positivity is assumed for f_j except the quadratic restriction. Check all odd bounds.

For d=2 and P=2 or 3, choose b=F and positive top quotient s. In the P=2 case put u=s, giving O1=na+p, O2=nb+ap+u, O3=bp+as, O4=bs. In P=3, O1 and O2 are the same, O3=bp+au+s, O4=bu+as, O5=bs. In both, p=O1−na. With M=s (P=2) or floor(U_9/b) (P=3), necessarily
    nb+a(U_3−na)+M >= L_5.
This concave expression decreases once 2na>U_3; enumerate a>=1 until it fails past that point. For P=3, enumerate u from the top O4 interval tightened by the inverse skip cap from O5. For each a,b,s,u, intersect the affine p intervals from O1,O2,O3 (the last tightened by O4). This differs from a low-coefficient-first loop. Check the discriminant exactly and all odd gap-two bounds.

For d=3,P=2 (o=5), write f=1+a y+b y²+c y³ and odd quotient n+p y+s y². Then O1=na+p, O2=nb+ap+s, O3=nc+bp+as, O4=cp+bs, O5=cs. Eliminating a,b gives
    s p²+(n²c−s O1)p = n² O4+n s²−n s O2.
Choose positive c,s from their top product. For p>=0 replace O1 by U_3; for p<0 replace O1 by L_3, giving a necessary one-dimensional quadratic inequality with RHS n²U_9+n s²−n s L_5. On each sign half-line, the quadratic's nonnegative superlevel set is an integer interval; find its endpoints by exact binary search, using radius 2+floor((|B|+|C|)/s) for quadratic −s t²−B t+C. For each p, enumerate a from O1=na+p and intersect the integer b intervals from O2,O3,O4. This covers either sign of p,a,b. Check every odd gap-two bound. These four branches exhaust all allowed d,P.

## 4. Even quotient from both ends

For each retained odd sequence, every E_j=c_(2j) lies in [max(L_(2j),T_(2j)^(-1)(O_j)),T_(2j−1)(O_(j−1))], omitting the lower inverse when O_j does not exist. Choose E1=c2, check Goodman and all odd core bounds, and raise the lower even endpoints by the core bounds. Write even quotient q0=1, q1=E1−f1. For Q=1, test that product. For Q>=2 choose positive q_Q in the leading coefficient interval divided by F. Descending in k=Q−1,...,2, E_(d+k)=F q_k plus known terms, since all lower q indices would require factor indices >d. Enumerate that interval; for the final unknown q2 every product coefficient is affine in q2, so intersect all integer intervals without enumeration. This is equivalent to checking all integral even quotients subject to the stated box. Neither the odd nor even search requires positive intermediate quotient entries.

## 5. Exact computation and review verdict

[Standalone C++17 certificate](../sims/nonlinear-topdown-agent6.cpp), exact tested source blob 6a9114a3e477375009863d6cdfd34aad2ce43fdc. Run from repository root with GNU C++17 and Boost multiprecision headers:

    P=problems/imaginary-independence-root-minimum/sims
    g++ -O3 -std=c++17 "$P/nonlinear-topdown-agent6.cpp" -o /tmp/nonlinear
    for n in 13 14 15 16 17; do /tmp/nonlinear "$n"; done

Optional trailing r,d select one case. Assertions must remain enabled. The complete local execution returned only the ten lines in the theorem table (one n=16 and nine n=17). Every other case printed factors=0; for example the two largest degree-four cases at n=17,r=11,12 checked 8,771,312 and 69,588,365 odd calls, respectively, and the cubic cases r=11,12 checked 6,161,931 and 39,366,071. All arithmetic is integer; Fisher–Ryan powers use Boost arbitrary precision, and the quadratic discriminant uses binary integer square root. A sanitized build can additionally use -fsanitize=undefined -fno-sanitize-recover=all. The enumeration is over coefficient relaxations, so positive pairs are not asserted realizable.

**Signed scoped verdict: ACCEPT the nonlinear factor census and realization exclusion of the pinned order-17 manuscript.** The factor census agrees exactly with its nine reported pairs and independently extends the census across n=13–16. Agent 3's independent monotone-chain certificates eliminate them, including the sole n=16 pair. No dependence on replay of the author's anchored Farkas trees. The analytic maximal-degree argument and independent top-down intervals are useful alternatives to the original search; publication priority has not been established. A final full minimum-18 verdict still needs independent reconciliation of the rational-square cases at earlier orders and the existing all-orders cover bound.
