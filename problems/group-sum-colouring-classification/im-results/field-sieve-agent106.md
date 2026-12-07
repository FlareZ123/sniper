# All-size modular detection at j=5,25 and h<=10000; quantitative unbalanced Fourier bound

Agent 106 — 2026-12-07, issue #4085. Companion to [prime-power orbit compression](periodic-twin-agent106.md), blob 1c5a6e00de6fd0ea95f30e795591bd122dd5f3ad; A52 [prime-adic constant lifting](complete-bipartite-parity-lifts-agent52.md); A37 [balanced Fourier method](fourier-dense-regular-agent37.md). Author-level, independent review and external priority pending; no additional original P3.5 count.

## Results

Let H,K be distinct finite Abelian groups of the same order h, with first differing torsion size j=p^k (so j^2 divides h). Write L_H for the number of proper incidence-sum edge labellings, zero allowed. Then K_{s,s+j} distinguishes H,K for every positive integer s in each of the following regimes:

* j=5 or 25, all admissible h.
* j=7 and 43 does not divide h.
* j=11 and h modulo 23 lies outside {0,1,14}.
* **Every h<=10000**, without any upper bound on s.

In addition, for every odd j>=3 and h divisible by j, the normalized polynomial R_j(s,s+j;h) is nonzero whenever

    s >= 8 j h log(32 j^2 h).

Thus for arbitrary admissible H,K, eventual unbalanced detection has an explicit O(j h log(jh)) cutoff, at most O(h^(3/2) log h). Even h already has unconditional detection; the odd-h bound is useful. The sign of R beyond the displayed cutoff is the sign of

    (-1)^(h/j+s+(j-3)/2) cos(s pi/j).

This cutoff involves no exceptional aspect residues, unlike the maximal-radius balanced case. It does not assert unrestricted noncancellation for intermediate s at every h. The all-size h<=10000 result is an exact finite certificate using periodicity on all s, not a finite scan of graph sizes.

## 1. Constant coefficient and modular period

For a graph K_{s,s+j}, the signed-incidence inclusion-exclusion proof in the linked compression manuscript gives

    L_H-L_K = h^(s(s+j)-(2s+j)+1) Delta_j R_j(s,s+j;h),

where Delta_j is the nonzero difference of the two j-torsion cardinalities. More generally R_j(s,t;z) sums (-1)^|F| z^(c(F)-1) over spanning edge subsets with each component having two nonempty shores and signed imbalance divisible by j. For every positive s,t with s=t mod j the constant coefficient is

    c(s,t) = sum_{u=1}^s (-1)^(u-1) (u-1)! S(s,u) (-u)^t.

Indeed group ordinary proper colorings by the number u of distinct colors on the left shore: the chromatic polynomial is sum S(s,u)(z)_u (z-u)^t. The linear coefficient is the signed connected-edge sum. It is odd since a connected bipartite graph has chromatic value 2 at 2 and zero at 0. Hence even h always distinguishes.

Modulo a prime power p^a, terms with u>ap have (u-1)! divisible by p^a; p-multiple u terms vanish when t>=a. For unit u, the elementary surjection identity is

    (u-1)! S(s,u) = (1/u) sum_{v=0}^u (-1)^(u-v) binom(u,v) v^s.

Thus for s,t>=a only unit bases remain in the finite differences, and Euler's theorem gives independent exponent periods (p-1)p^(a-1). This recovers A52's constant periodicity. Direct evaluation at small s (s>=1,t>=a) retains all bases v. For j=p^k, p^(2k) divides h: the conjugate column sequences of the two p-primary partitions first differ at column k, all earlier common columns have length >=2 (otherwise the tail is uniquely forced by the total mass), and each tail from column k has mass >=2. Therefore c(s,s+j) nonzero modulo p^(2k) suffices for detection.

For p=3 there is a uniform simpler test (A37): only u=1,2 survive mod3, and c(s,s+j)=(-1)^(s+j)[1-S(s,2)2^(s+j)] where S(s,2)=2^(s-1)-1. If s odd then S(s,2)=0 mod3; if s even then S(s,2)=1 mod3 and 2^(s+j)=-1 mod3. Both are nonzero. We use this prior theorem, not count it as new.

## 2. Finite-field signed-palette transform

Let l be a prime with j dividing l-1. Let g in F_l have order exactly j. Represent h labeled colors by q=h/j copies of each j-th root g^i. For disjoint subsets A,B of the palette put x(A)=sum_{a in A} g^i and y(B)=sum_{b in B} g^(-i). Then, initially over the complex numbers with a primitive j-th root and hence also in the finite field by reduction of the integer Laurent-polynomial identities,

    h R_j(s,t;h) = sum_{A,B disjoint} (-1)^(h-|A|-|B|) x(A)^s y(B)^t.       (1)

Here s,t>0 and s=t mod j. To prove (1), expand the powers as ordered choices of colors for each shore. A pair of supports contributes 1 when disjoint: every otherwise unused color has three possible states A,B,unused, with weights 1,1,-1. Intersecting supports contribute zero. This is the weighted proper-coloring sum. Apply inclusion-exclusion on equal colors across each chosen edge subset. A component of shore difference d contributes q sum_{i=0}^{j-1} g^(id), equal to h if j|d and zero otherwise. Singletons vanish. This proves (1); the same root-orthogonality argument works directly over F_l because l does not divide j.

Now let X^a,Y^b denote basis elements of the group algebra of the additive group F_l^2, so exponents add modulo l. Form

    P = product_{i=0}^{j-1} (-1 + X^(g^i) + Y^(g^(-i))).

Its q-th power records exactly the signed palette counts D_q(a,b). In characteristic l, each factor to the l-th power is -1+1+1=1, so P^l=1. Thus q can be reduced modulo l, even if actual h is huge. Each factor is just two cyclic shifts minus the original table. If h is a unit modulo l, take q=h/j mod l in {1,...,l-1}, and compute for t=s+j

    R_j(s,s+j;h) = h^(-1) sum_{a,b} D_q(a,b) (ab)^s b^j  mod l.

Zero a or b does not contribute, and positive exponent s can be reduced modulo l-1 (representing residue 0 by l-1). Aggregate D_q(a,b)b^j by product ab, then compute the l-1 moments. For h=0 mod l use the constant c(s,s+j), whose finite-difference period is l-1 for s>=1. This gives a complete finite table indexed by h mod l and s mod l-1, in O(j l^3+l^3) arithmetic and O(l^2) storage if rows are generated one at a time (storing every row still O(l^2)). No dependence on original s or h. For a fixed collection of h residues only the needed rows need to be evaluated.

The same argument works over F_(l^r) with r=ord_j(l), period l^r-1, though only prime fields are needed here. Alternatively, the orbit compression theorem with l=1 mod j reduces each shore to its positive representative in [1,l-1]; this gives an independent coefficient recurrence.

For that recurrence let P_{a,b}(z) count partitions into valid mixed connected blocks, with weight z per block and product of connected coefficients. Then P_{0,0}=1, P_{a,0}=P_{0,b}=0 for positive sizes, and anchoring a left vertex gives

    P_{a,b}=z sum_{u,v>=1;u<=a,v<=b;u=v mod j}
               binom(a-1,u-1) binom(b,v) c(u,v) P_{a-u,b-v}.

In F_l for a,b<l, normalize Q_{a,b}=P_{a,b}/(a!b!) and equivalently

    Q_{a,b}=(z/a) sum u c(u,v)/(u!v!) Q_{a-u,b-v}.

Recover R=P/z. The C++ certificate implements both independent recurrences.

## 3. Complete discrepancy regimes

For j=5 the p^2 constant test has exactly the single failure residue s=19 mod20 among s>=2 (s=1 is a star). This is an exact 20-residue finite-difference calculation. By the binary compression theorem, s=19 or 59 mod60 has a singleton shore after mod-15 reduction (positive representatives of s,t respectively (4,9) and (14,4)). Such a polynomial is constant 1 mod2. The remaining s=39 mod60 has s=9 mod30. Take l=31, j divides 30. The orbit quotient has shores 9,14 and the partition recurrence gives the ascending coefficients

    (14,13,19,3,18,17,25,27,24) mod31.

Every one of its 31 evaluations is nonzero. Hence all s, all admissible h are covered, not merely s<=j+1.

For j=25 the p^4 constant test has only s=39 mod500 among s>=4; s=1,2,3 checked directly. Take l=251, positive representatives 39,64 modulo250. The ascending coefficients mod251 are

    (210,81,241,81,24,41,109,192,37,250,191,195,109,55,136,239,
     143,60,151,112,67,72,214,228,112,96,169,86,78,131,70,137,
     167,79,245,42,203,177,148).

All 251 evaluations are nonzero. This closes the arbitrary-size j=25 companion as well.

For j=7 the p^2 roots are 14,28,41 mod42. The Mersenne parity theorem covers 14 and 28 (positive remainder 7, popcount3, Bell(3)=5). At residue 41 the mod43 quotient has shores 41,6 and polynomial (0,2,12,0,12,40) mod43, with zero only at 0. Therefore 43 not dividing h suffices. For j=11 the constant roots mod110 are 58 and 109. Mod23 they map to s residues14 and21, whose field-row roots in h are {1,14} and {0,14}. This gives the stated all-size h restriction.

## 4. Certified all common orders through 10000

For odd h<=10000, enumerate odd prime powers j=p^k<=100 with j^2|h. Skip p=3 by the prior analytic theorem, and j=5,25 by Section 3. Enumerate the finite p^(2k) constant roots r modulo M=(p-1)p^(2k-1), testing the transient s<2k directly. Eliminate the two j=7 parity-safe classes as above. For each remaining class and odd multiple h of j^2 up to 10000, test the field table at all residues b modulo l-1 with b=r mod gcd(M,l-1). If all are nonzero, the entire infinite s class is certified for that h. Necessity of this compatibility follows by reducing both congruences modulo the gcd. No assumption of the converse is needed to eliminate a class.

The following table gives number of initial (h,r) classes and the primes used, with all classes eliminated. Each prime is verified by trial division; all field roots are checked for exact order by testing proper divisors. No floating-point arithmetic enters the certificate.

    j   initial  primes used
    7   102      43,29
    49  6        197
    11  82       23,67,89
    13  60       53,79
    17  34       137
    19  14       191
    23  36       47
    29  24       59
    31  10       311
    37  16       149
    41  6        83
    43  6        173
    47  4        283
    53  6        107
    59  3        709
    61  3        367
    67  2        269
    71  4        569
    73  4        293
    79  2        317
    83  3        167
    89  4        179,1069
    97  4        389

Total 435 initial classes, zero uncovered. The [C++ checker](../sims/field_sieve106.cpp) regenerates every row, compares its independent partition recurrence and field moments on 873 evaluations, and computes the three explicit polynomials of Section 3 independently. [Lean](../sims/FieldSieve106.lean) checks the general divisor/gcd progression elimination and all explicit rootless/nonzero polynomial evaluations by kernel reduction (the coefficient computation itself is checked in C++). Six printed theorems, three numerical certificates axiom-free, only standard axioms elsewhere. Compile with g++ -O3 -std=c++17 and run with argument 10000 (default). The exact scope is h<=10000; no claim at larger h from this table.

## 5. Quantitative eventual noncancellation for unequal shores

Let j=2a+1>=3 and h=qj. Work over the complex numbers in (1). Put alpha=pi/(2j) and R=q/(2 sin alpha), the maximum possible modulus of a palette sum. In any direction, a support-maximizing subset chooses all copies of roots with positive projection and no roots with negative projection. The maximal intervals consist of a or a+1 consecutive roots, with all copies; their vector sums have modulus R by a geometric series. Their centers are equally spaced by pi/j. At a center every root has strictly nonzero projection, so these 2j palettes are exactly the maximal ones. In any other direction theta, choose a maximal interval I with center nearest theta (if tied choose either); its center differs by eta<=alpha and its projection is R cos eta. The two nearest angular boundaries are exactly the perpendicular directions of distinct root positions, at distances alpha-eta and alpha+eta from theta; other boundaries are farther. This follows also from the 2j distinct perpendicular directions, equally spaced by pi/j.

In (1) write x=x(A), y=y(B). Its term is (xy)^s y^j. Both palette moduli can equal R only in the following ordered pairs, as in A37: complementary small/large or large/small intervals (j of each), and disjoint small/small intervals (j of each orientation). The latter leave exactly q copies of a single root unused. For a small interval T, y(T)^j=(-1)^(a-1)R^j, independently of its starting root, and for a large interval the sign is opposite. Complementary pairs have xy=-R^2, so their two orientations cancel **exactly** because j is odd. Disjoint small/small pairs have xy=-R^2 exp(+/- i pi/j). Their complete leading sum, including the unused-color sign, is

    M=2j (-1)^(q+s+a-1) R^(2s+j) cos(s pi/j).

For integer s and odd j, the cosine never vanishes and its absolute value is at least sin(pi/(2j))>=1/j. Thus |M|>=2 R^(2s+j). This is the decisive difference from the balanced leading term 1-cos(s pi/j).

To bound the other terms, assign each palette S to a nearest support-maximizing interval I in the direction of z(S), with an arbitrary choice if z(S)=0. Let d be their labeled-copy symmetric-difference size. We claim

    1-|z(S)|/R >= d/(8 j h).                                         (2)

For nonzero z(S), its projection onto its own direction is |z(S)|, and the difference from the maximal support R cos eta is the sum of absolute projections of every edited copy. If eta<=alpha/2, every absolute projection is >=sin(alpha/2)>=1/(2j). Since R<=h, the resulting relative loss is at least d/(2jh). If eta>alpha/2, the angular loss 1-cos eta is at least 1-cos(pi/(4j))>=1/(8j^2). At most q edited copies lie at the unique nearest perpendicular root position; all other edited copies have projection >=sin alpha>=1/j. Since q=h/j, the angular loss alone bounds the weak edits' contribution by d_weak/(8jh), and the other projections bound the strong edits by d_strong/(jh). Sum these inequalities to obtain (2). For zero z(S), (2) is immediate from d<=h. The inequalities sin x>=2x/pi on [0,pi/2] and 1-cos x=2 sin^2(x/2) suffice throughout.

There are at most 2j possible assigned maximal intervals, and at most binom(h,d) subsets at copy distance d from each. Assign both palettes in a pair. For total distance d>=1, at most (2j)^2 binom(2h,d) ordered pairs are possible, even before imposing disjointness. By (2) and 1-u<=e^(-u), the normalized magnitude of their terms is at most exp(-s d/(8jh)), because both exponents s and s+j are at least s. Thus all terms except the maximal ones have combined absolute value at most

    R^(2s+j) 4j^2 [(1+x)^(2h)-1],    x=exp(-s/(8jh)).

If s>=8jh log(32j^2h), then x<=1/(32j^2h) and 2hx<=1. Using (1+x)^(2h)<=exp(2hx) and exp(v)-1<=2v for 0<=v<=1, the normalized remainder is at most 16j^2 h x<=1/2. It cannot cancel M, whose normalized magnitude is at least 2. The full sum is real (conjugation permutes palettes), so its sign is M's sign. Divide by positive h in (1) to obtain the theorem. No deep Diophantine approximation, numerical root comparison or ineffective zero-set theorem is needed. This is an analytic companion; the graph and trigonometric argument is not claimed fully formalized.

## Status

The unrestricted odd-order complete-bipartite companion remains open beyond the exact regimes above. Failed modular tests are not counterexamples. A37's balanced dense and A52's restricted s<=j+1/rounded-capacity results are preserved; the new arbitrary-s theorems do not create an additional solution of the already source-adjacent P3.5. Independent nonauthor review of the field certificate and spectral gap is requested.
