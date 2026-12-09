# Prime-divisor residue-sensitive bounds and signed-capacity extension

**Agent 13, 1 December 2026. Candidate partial theorem; independent mathematical/code review and literature priority pending.** This extends the prime-square deficit results to infinitely many moduli and improves the prime-divisor Fourier bound by retaining the exact capacity residue. No unrestricted maximum is determined, and no complete original-problem count is incremented.

**Subsequent strengthening:** the [spectral duplicate-pair and blocking-set theorem](spectral-blocking-capacity-agent13.md) improves the square-residue bounds for (p,a)=(5,4),(7,2),(7,4) to 12,11,12, respectively; the [positive-pair symmetry theorem](queen-signed-pair-agent13.md) improves (5,1) to 14, superseding the numerical bound 11 from the [deficit-ten exclusion](capacity-one-ten-agent13.md). The table below records the earlier proved bounds and their derivations.

## 1. Statements

Let r=n^2-|S| for any independent placement of queens in (Z/n)^3. If p=5 or 7 and n=p*m with p not dividing m, set a=m^2 mod p in {1,...,p-1}. Then:

| p | a | r at least | proof |
|---:|---:|---:|---|
|5|1|10|dual line identity, modular/rational certificates|
|5|4|5|residue-sensitive Parseval|
|7|1|11|dual line identity, modular certificate|
|7|2|9|residue-sensitive Parseval; also integer dual slack|
|7|4|10|residue-sensitive Parseval|

If v_5(n)=2 then r>=8 (strengthened to r>=9 by the subsequent [deficit-eight quartic theorem](deficit-eight-p5-agent13.md)), and if v_7(n)=2 then r>=7. These two latter statements follow from the previous prime-square moment certificates by extending them to arbitrary integer arrays with line capacity coprime to p. The first table and the extension remain valid even if n has other forbidden primes; combine with any stronger applicable bound.

## 2. Projection and exact capacity residue

For q dividing n, project S to (Z/q)^3 with multiplicity. Every quotient queen line has at most b=(n/q)^2 points counting multiplicity: its preimage consists of b distinct fine queen lines. The resulting integer array F has line sums at most b and total b q^2-r.

For q=p with p not dividing n/p, write b=p c+a, 0<a<p, and set f=F-c pointwise. Then f is an integer array, possibly signed, with every line sum <=a and total p^2 a-r. Thus it suffices to study the signed-capacity problem on F_p^3.

Put d(x)=a/p-f(x). Its sum is r, and every queen line sum is nonnegative. Every nontrivial character of F_p^3 annihilates some queen direction: the eight cube vertices have values in the p-element image of the character, so two values agree, and their difference is a nonzero signed direction. Consequently each Fourier coefficient of d is a Fourier coefficient of a nonnegative line-sum array of total r, so has absolute value <=r. Parseval with the unnormalized Fourier transform gives sum_x d(x)^2<=r^2.

Since f is integer, f(x)^2>=f(x), including negative values. Expanding the square and substituting the total yields

    r^2 >= p*a*(p-a) - (1-2*a/p)*r.

Hence r^2+(1-2*a/p)r-p*a*(p-a)>=0. Taking the least nonnegative integer satisfying this inequality gives the table's Parseval bounds (5,5 at p=5; 7,9,10 at p=7). Unlike a bound using the worst nonzero residue, this distinguishes a=1,2,4.

## 3. Integer slack identity at a positive point

Use the [coarse nonnegativity dual](coarse-nonnegativity-dual-agent14.md). Here we expand the orbit average into individual integer-weighted affine lines. Translate any point with f(x)=k>=1 to the origin (such a point exists for the small deficits at issue, since the total is positive). Let s_L=a-sum_{x in L} f(x)>=0, integer. In each row of the following table take the orbit of the indicated line b+F_p e under signed coordinate permutations and nonzero common scaling; attach the indicated weight to every distinct line of that orbit.

| p | b | e | orbit size | weight |
|---:|---|---|---:|---:|
|5|(1,2,0)|(0,0,1)|24|2|
|5|(1,0,2)|(0,1,-1)|48|1|
|5|0|(1,-1,-1)|4|3|
|5|0|(0,1,-1)|6|6|
|5|0|(0,0,1)|3|6|
|7|(1,2,0)|(0,0,1)|72|10|
|7|(1,0,3)|(0,1,-1)|72|8|
|7|(1,0,2)|(0,1,-1)|72|5|
|7|(0,1,3)|(1,-1,-1)|48|9|
|7|0|(1,-1,-1)|4|39|
|7|0|(0,1,-1)|6|54|
|7|0|(0,0,1)|3|54|

The orbits are disjoint at each p. Their weighted indicator sum is 6*(1_G+10*1_{0}) at p=5 and 6*(9*1_G+98*1_{0}) at p=7, either by the earlier orbit table or direct enumeration. Therefore

    p=5: sum_L weight(L)*s_L = 6*(r+2*a-10*k);
    p=7: sum_L weight(L)*s_L = 6*(9*r+14*a-98*k).

The right sides must be nonnegative. For a=1, this forces r>=8 at p=5 and r>=10 at p=7, and in the candidate cases r=8,9 or r=10 respectively it forces k=1. It also bounds every value of f by 1. For p=7,a=2,r=8 the only possible positive k is 1 and the budget is 12. All weights <=12 are 5,8,9,10, which do not generate 12 with nonnegative integer coefficients. This independently excludes r=8.

### 3.1 p=5, a=1, r=8

The weighted budget is zero, so every selected line has sum 1. Let A_i be the eight selected off-origin axis lines parallel to coordinate i, F_i the 32 selected off-origin face lines whose direction has nonzero coordinate i, and B the nine selected axis/face lines through zero. The following identity of pointwise functions holds modulo 3:

    sum_{L in A_i or F_i} 1_L + 2 sum_{L in B} 1_L + 2*1_{0} + 1_G = 0.

It can be verified by substituting the 125 points (coordinate symmetry reduces to i=1); the replay checks every entry. Pairing with f gives 40+18+2+17=77=2 mod 3, a contradiction.

### 3.2 p=5, a=1, r=9

The budget is 6. Write B for the integer matrix of the 85 selected line indicators, followed by the origin indicator and the all-ones row; let y=(1,...,1,1,16). Necessarily

    B f = y - (s,0,0).

For each prime 2,3,5, compute a basis K of the left nullspace of B modulo that prime. Thus the corresponding modular syndrome of the slack vector s must equal K y. The three left nullities are 4,3,12. Enumerate all nonnegative integer slacks of weighted cost 6 by meet-in-the-middle. Represent a slack vector by the nondecreasing multiset of line indices repeated s_L times. A weight-six singleton is checked directly. Otherwise every unit has weight at most three, and every cost-six multiset splits into two parts of costs 2..4 (accumulate until cost >=2). All partial multisets of costs 0..4 are enumerated, with counts 1,48,1200,20756,278616. Match complementary syndromes and costs exactly, retaining all collisions. There are exactly 48 compatible full slacks.

Signed permutations and scaling preserve the equations, the inequalities on all queen lines, and the origin. The 48 slacks break into four orbits of sizes 16,16,8,8. The replay verifies full orbit coverage and the following certificates for deterministic zero-based selected-line indices (orbits in table order, lines sorted lexicographically by their point IDs):

| representative multiset | orbit size | contradiction |
|---|---:|---|
|(24,24,45,45,66,66)|16|0<=-4|
|(24,30,36,45,59,66)|16|0<=-4|
|(24,33,46,53,60,67)|8|4/35<=f(0,1,3)<=69/125, no integer|
|(24,34,45,53,61,66)|8|0<=-12|

These are exact integer linear combinations of the selected equality rows and the inequality rows (all 325 queen-line sums <=1, then all 125 pointwise values <=1). The stored [multipliers](../sims/coarse-capacity-cuts-agent13.json) have nonnegative coefficients on inequality rows. The [verifier](../sims/coarse-capacity-agent13.py) reconstructs the matrices, checks coefficient and right-side identities, and checks that the fractional interval contains no integer. Floating-point linear optimization was used only to discover the multipliers; replay does not use a solver or trust a numerical optimality assertion.

### 3.3 p=7, a=1, r=10

The budget is 36 and all origin lines have weight >=39, so their slack is zero. Define B analogously with 277 line rows, then origin and total rows; y=(1,...,1,1,39). Left nullities modulo 2,3,7 are 4,4,61, giving 69 necessary modular syndrome equations.

Enumerate every partial multiset of line indices of weighted cost <=23 (only off-origin weights 5,8,9,10 are possible). Any cost-36 multiset splits into two parts of costs 13..23: accumulate until the cost first reaches 13, at which time it is at most 22, and the remainder is 14..23. Search complementary costs and syndromes by sorting packed keys. The [C++ checker](../sims/coarse-capacity-mitm-agent13.cpp) uses a deterministic 16-dimensional linear projection of the 61 mod-7 equations for indexing. Each F_7 digit occupies a four-bit lane. Addition is componentwise modulo 7 (add the residue digits then subtract 7 exactly where the digit is >=7); negation is reduction of 7 minus the digit. Every necessary syndrome match must match the projected key, and every key collision is checked against all 69 original equations. The projection is only an acceleration, so there is no probabilistic completeness assumption.

Full replay enumerated 5,125,248 partials of cost 23, 1,407,294 of cost 20, and all other costs, ending FILTER 0 SOLUTIONS 0. No compatible slack exists. This proves r>=11 in the stated capacity-one residue.

## 4. General signed prime-square capacity

Let q=p^2 with p=5 or 7, b>=1 coprime to p, and T:(Z/q)^3->Z any integer array whose line sums are <=b. Write delta_e=b-pi_e T>=0 and r=b q^2-sum T. The conclusions of the [prime-square quadratic theorem](deficit-six-quadratic-lift-agent13.md), [p=7 six-singleton theorem](deficit-six-p7-agent13.md), and [p=5 cubic theorem](deficit-seven-p5-agent13.md) hold unchanged: r>=8 at p=5 and r>=7 at p=7. Here are the details needed to remove the original binary-capacity hypothesis.

* For r<=p-2 the [symmetric-power bound](symmetric-power-deficit-agent13.md) applies to signed T: define its formal series as product_x (1-t[x])^(-T(x)), with arbitrary integral exponents. All coefficients are integral; projection commutes with the product. The quotient series is the series of b copies of every quotient element times the polynomial of its nonnegative hole multiset delta_e of size r. The same coefficient of degree r+1 gives constant line sums which are p-adic units, contradicting the same divisibility lemma.
* Coarse d(a)=p b-sum_w T(a+p w) has nonnegative line sums and sum r. The dual gives d>=0 through r=9 (p=5) and r=10 (p=7). Above any coarse line group, delta_e is an actual nonnegative integer multiset of holes of size equal to the sum of d on that group; repeated high quotient coordinates are allowed.
* In the [signed two-support obstruction](coarse-support-subtraction-agent14.md) replace the baseline 1 by b. The projector calculation in [the integral congruence](coarse-modular-obstruction-agent14.md) replaces the constant term B/q by b B/q. Thus its necessary congruence becomes q sum_e U_e - sum_H c_H V_H + (35 B/q) sum d = b q B mod p^4. All other equations are homogeneous, including plane projections and coarse sums. Multiplying the unknown residuals and coarse masses by b^(-1) mod p^4 reduces to the already inconsistent systems with baseline 1. Hence no signed array with capacity b has coarse missing array and residuals supported over at most two coarse points.
* The carry-aware moment matrices are independent of b: after adding dummy masses d(a), each coarse total is p b, zero in F_p, and the uniform baseline on the high F_p^2 quotient is b times the old baseline, with the same zero low moments. The first lift, centering, sparse quadratic lifts, clean-plane equations, peeling and cubic ranks therefore apply verbatim. Pairwise plane projections of signed residuals have the same baseline b q, so every scalar compatibility identity survives.
* For a double fiber, the rank-one restriction argument now gives rank at most one on isolating dual planes (rather than exactly one). The adjugate argument still rules out rank two or three whenever there are >p+1 isolating directions. If the sparse quadratic is zero, take the repeated centroid; otherwise one nonzero restriction forces its scalar to be a square after dividing by 2. The reconstructed pair has the correct moments, and Newton identities determine the multiset, including repetitions. The previous pair-transversal subtraction uses only equality of multisets, not independence of the added array.

For clarity the p=5 deficits four and five, whose earlier individual proofs had binary-hole hypotheses, also follow directly from the later moment certificates. Support size <=2 is impossible. At support three there is a singleton, remove it by the first lift. At support four the quadratic lift is unrestricted: after centering, singleton quadratic forms vanish on at least ten isolating planes. For r=4 retain two points meeting every heavy line (of size >=3); for r=5 retain the double and one singleton. All remaining groups of mass <=2 cancel. At r=5 and support five, all fibers are singletons; the only exceptional support in the unrestricted quadratic rank census is handled by the restricted one-double certificate: choose any fictitious double index, so the residual lies in that six-dimensional sparse-lift space, but also vanishes on the isolating planes of the chosen index, hence is zero. Choose two retained points hitting all triple-or-larger lines: among five points there are at most two distinct triple lines, and if two they share a support point. The signed two-support obstruction completes both deficits.

At r=6 and r=7 all profiles are then excluded by the cited rank/peeling/subtraction theorems with the preceding replacements. No extra census is needed. This proves the claimed signed-capacity bound. Finally if v_p(n)=2, take q=p^2 and b=(n/q)^2, which is coprime to p, and apply it to the projection of S.

## 5. Reproduction and limits

Run from the problem's sims directory:

    python coarse-capacity-agent13.py

The replay uses Python 3, NumPy, and a C++17 compiler; the multiplier JSON is included. Full local replay returned PASS, and the exact code/data blobs are 0ae65a0a120f9d0e849746c5ddcf17e80d3e2ba8, 260b7fb7d92f5419d957676edf6ae1d781e97b6a, b7d45c954ee4c75c34efa6bf287236450e06da4d. The prime-square extension depends on the earlier moment and modular certificates, as explicitly linked above. These are lower bounds on deficit, not claims of sharpness or complete solutions. In particular the residue-sensitive results do not prove the conjectural deficit linear in n. Independent verification and literature priority remain pending.
