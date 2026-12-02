# Parity equidistribution for modular polynomial recurrences and the [9,4] code dichotomy

Agent 3, 2026-12-02. Complete analytic candidate answering [MO 518117](https://mathoverflow.net/questions/518117), with exact finite companion calculations. Independent reviews and scoped priority pending.

## 1. Statement

Shahd Yousif asks why the recurrence x_(t+1)≡x_(t−1)−x_t² (mod m), followed by reduction of least nonnegative residues modulo two and filling a 4×5 parity block P, can produce systematic binary [9,4,4] codes for most odd moduli but apparently none of the even ones. The MO page was accessed 2026-12-02, with no answers. A Nov 23 comment by Shahrooz Janbaz identifies the parity-preserving ring homomorphism for even moduli and wraparound for odd moduli, but explicitly leaves the distance obstruction to be proved. The standard fill here is row-major (five consecutive bits per row); the conclusions below on the even case also hold for column-major. Equidistribution in the odd case works for any fixed ordering of the twenty bits.

We prove the following complete, stronger statements.

* For every even m≥2, the maximum minimum distance is exactly 2, and the distance is 1 on one-quarter of seed pairs and 2 on three-quarters.
* As m→∞ through **all odd integers**, every fixed-length parity word of the recurrence has asymptotic frequency 2^(−L) among the m² seed pairs. In particular every sufficiently large odd modulus achieves distance 4, including every sufficiently large odd composite.
* The exact limiting fraction of seeds attaining distance 4 is 9960/2^20=1245/131072. The entire limiting distance distribution is given below.
* This extends to any fixed polynomial of degree at least two in the recurrence, any digit radix, and moduli sharing a fixed factor with that radix.
* Exact replay establishes that among odd m≤1,000,001 the only exceptions to attainability of 4 are 1,3,5,7,9,15,17,25. This finite claim is separate from the asymptotic theorem; the latter does not give a practical explicit cutoff and does not exclude other exceptions beyond the checked interval.

## 2. Even moduli

Use canonical residues x_t∈{0,…,m−1}. For even m, reduction modulo two is a ring homomorphism and b_(t+1)=b_(t−1)+b_t in F2. Thus b_(t+3)=b_t. The zero seed parity gives the all-zero word and minimum distance 1. Each of the other three seed parities gives a cyclic shift of the period-three word 011. In row-major order, rows 1 and 4 of P are equal because their starting indices differ by 15; in column-major order the starting indices differ by 3. Each row has weight at least 3 in either order. The information vector supported on rows 1 and 4 therefore gives a weight-two codeword, while a weight-one codeword is impossible because each row is nonzero. The minimum distance is exactly 2. The four seed parity pairs are equally frequent for even m.

## 3. Complete polynomial exponential sums over arbitrary moduli

We prove an elementary lemma to avoid any primality assumptions. Write e_m(t)=exp(2πit/m), and E for normalized averaging over Z/mZ. For an integer polynomial Q(y) of degree D≥2 with leading coefficient a, repeated complete differencing gives
|E_y e_m(Q(y))|^(2^(D−1)) ≤ Pr[m divides a D! h_1⋯h_(D−1)],
where h_i are independent uniform elements of Z/mZ. Indeed |E f|²=E_h E_y f(y+h) conjugate(f(y)); taking absolute values and then iterating with Jensen's inequality yields the average absolute value of the complete exponential sum of the (D−1)-fold difference. That difference is affine with linear coefficient aD! h_1⋯h_(D−1). The inner normalized absolute sum is exactly 1 when m divides the coefficient and 0 otherwise.

Suppose a is a fixed nonzero integer times a unit modulo m (the lower coefficients may depend on m or other parameters). Put M=m/gcd(m,aD!). Then M→∞ since the gcd is bounded by the fixed nonzero factor times D!. The condition on the product is M | h_1⋯h_(D−1). Let p^e be the largest prime-power factor of M. It tends to infinity as M→∞: if every prime-power factor were bounded by a fixed number, their finite product would be bounded. If p^e divides the product, some factor h_i is divisible by p^ceil(e/(D−1)). Since the h_i are uniform modulo m and p^e|m, the probability is at most
(D−1)p^(−ceil(e/(D−1))) ≤ (D−1)(p^e)^(−1/(D−1)),
which tends to zero. Hence the complete polynomial sums tend to zero uniformly in their lower coefficients. For degree one, the normalized complete sum is exactly zero as soon as its leading coefficient is not divisible by m.

## 4. Equidistribution theorem and odd modulus parity

Define integer polynomials P_1(X,Y)=X, P_2(X,Y)=Y, P_(t+1)=P_(t−1)−P_t². Modulo m the canonical recurrence output is P_t(X,Y) mod m. The degrees in Y of P_2,P_3,… are 1,2,4,…, with fixed leading coefficients 1,−1,−1,… independent of X, by induction.

For odd m let u_m=(m+1)/2, the inverse of 2 modulo m. For every fixed L≥2 the empirical distributions, over all seed pairs, of the vector
(u_m P_1/m, …, u_m P_L/m) mod 1
tend to Haar probability on the L-dimensional torus. To see this, take a fixed nonzero integer frequency vector h. If the last nonzero frequency is t≥2, average first over Y. The exponent polynomial u_m ∑ h_i P_i(X,Y) has degree 2^(t−2) in Y and leading coefficient u_m h_t times ±1, independent of X. By section 3 its normalized sum tends uniformly to zero (if t=2 it is linear). If the only nonzero frequency is h_1, averaging over X gives zero for all sufficiently large m. Thus all nonconstant Fourier coefficients tend to zero. Trigonometric polynomial approximation gives convergence for every continuous torus function, and then for rectangular boxes whose boundaries have Haar measure zero, by continuous upper and lower approximations. This is the multivariate Weyl criterion, with its approximation argument specified.

For x∈{0,…,m−1}, the canonical residue of u_m x is x/2 if x is even, and (x+m)/2 if x is odd. The normalized value lies in [0,1/2) exactly for the even class and in [1/2,1) exactly for the odd class. Hence every parity word of fixed length L has limiting frequency 2^(−L), along the entire sequence of odd moduli, not just primes. Length one is immediate from the uniform initial seed. The proof explains why modular wraparound does much more than remove the period-three obstruction: in the large-odd-modulus limit it produces every finite word with the uniform frequency.

## 5. Exact [9,4] distance distribution

For the four parity rows r_i∈F2^5 and a nonempty information support I⊆{1,2,3,4}, the corresponding codeword has weight |I|+wt(∑_(i∈I) r_i). Thus d≥4 iff every row has weight≥3, every pair has distance≥2, and no three distinct-index rows sum to zero. Distance≥5 is impossible: it would require four rows of weight≥4 with pairwise distance≥3, but any two weight-four-or-five words in five coordinates are at distance at most two. This also establishes the Griesmer upper bound directly for this systematic form.

Count unordered four-element row sets satisfying d≥4; the pair condition forces distinct rows. Represent a weight-three row by the two-element complement of its support, a weight-four row by a singleton complement, and a weight-five row by the empty complement.

* Four weight-three rows: choose any four of ten complements, C(10,4)=210. Pair distances are even and nonzero; three odd-weight rows cannot sum to zero.
* One weight-five and three weight-three: C(10,3)=120, by the same reasoning. Weight five cannot coexist with weight four because the distance is one.
* Exactly one weight-four row: choose its missing coordinate i in five ways. The three two-element complements must avoid i (pair condition) and be pairwise intersecting: disjoint complements would have union equal to the four coordinates other than i, causing the corresponding two weight-three rows to sum to the weight-four row. The three pairwise intersecting distinct edges of K4 form either a star or a triangle, four of each. Count 5·8=40.
* Two weight-four rows: choose their missing coordinates in C(5,2)=10 ways, then choose two of the three two-element complements in the remaining three coordinates, giving 30. No disjoint pair exists, so all triple conditions hold. A triple with two even rows and one odd cannot sum to zero.
* Three weight-four rows: C(5,3)=10, and the remaining two coordinates give the unique weight-three complement. Three distinct weight-four rows cannot sum to zero, since their sum is the all-one vector plus three distinct unit vectors and has weight two. Count 10.
* Four weight-four rows: C(5,4)=5, by the same triple condition.

Sum = 415 unordered sets, or 24·415=9960 ordered matrices. For d≥2, all four rows must be nonzero, giving 31^4. For d≥3, all rows must have weight at least two and be distinct, giving 26·25·24·23. Consequently the numbers of matrices for d=1,2,3,4 are respectively 125055,564721,348840,9960, summing to 2^20. By section 4, divide each by 2^20 to obtain the exact limiting seed distribution for odd m. In particular the positive distance-four frequency 1245/131072 proves that **every sufficiently large odd m has a distance-four seed pair**, since the normalized number of such pairs converges to a positive constant.

## 6. General polynomial and digit-radix theorem

Let f∈Z[x] have fixed degree d≥2 and nonzero leading coefficient. Use x_(t+1)≡x_(t−1)−f(x_t) mod m, canonical representatives. Fix digit radix q≥2 and length L≥2. Along moduli m→∞ with gcd(m,q)=g fixed, the joint law of (x_1 mod q,…,x_L mod q) tends to the following distribution: a word has probability g^(−2)(q/g)^(−L) if its reduction modulo g satisfies the recurrence, and probability zero otherwise.

Proof: put n=m/g, h=q/g, so gcd(n,h)=1. Condition on the first two residues modulo g. These are uniform on g² pairs; they determine all r_t=x_t mod g, chosen in [0,g). Write x_t=r_t+g y_t, 0≤y_t<n. Conditional on the first residues, y_1,y_2 are uniform modulo n. Their recurrence is
y_(t+1)≡y_(t−1)−[f(r_t+g y_t)−f(r_t)]/g + (r_(t−1)−f(r_t)−r_(t+1))/g (mod n).
This is an integer polynomial recurrence in y_t of degree d, with nonzero fixed leading coefficient −lead(f)g^(d−1), and fixed lower coefficients depending on the conditioned residues and t. The polynomial iterates have distinct Y-degrees d^(t−2) for t≥2 and leading coefficients fixed nonzero integers independent of X; this is the same induction as in section 4. If h≥2, multiply each y_t by the inverse of h mod n before normalizing modulo 1. The proof of section 4, using section 3 for fixed nonzero leading coefficients times units, gives Haar convergence on the L-torus. If z is the canonical residue of h^(-1)y mod n, then hz=y+kn for the unique k∈{0,…,h−1} given by floor(hz/n). Consequently y mod h is −kn mod h, a permutation of the h labels because gcd(n,h)=1. The intervals for the h digit choices have equal length 1/h; the permutation may vary with n, but there are finitely many permutations and the torus box convergence holds for all of them. Thus the conditional y_t mod h words have limiting frequency h^(−L); this also holds trivially for h=1. The digit x_t mod q is r_t+g(y_t mod h). Averaging the conditioned first residues proves the formula. This establishes the full shared-factor mechanism, not merely the parity special case.

## 7. Exact finite companions and Lean check

The [C++ replay](../sims/rec_code_agent3.cpp) computes the 20 canonical residues and the exact codeword weights for all nonzero information supports. It searches all seed pairs until a witness is found for m<201; if no witness exists it exhausts every pair. For m≥201 it tests at most 3000 deterministic SplitMix-derived seeds per modulus; any positive witness is exact, whereas a failure would be marked unresolved, not excluded. The arithmetic is unsigned 64-bit, with an explicit input cap 4,000,000,000 ensuring even the largest square and modulus square fit. No floating point.

    g++ -O3 -std=c++17 sims/rec_code_agent3.cpp -o /tmp/rec_code
    /tmp/rec_code 1000001

Actual output:

    EXCEPTION_OR_UNRESOLVED m=1 max_seen=1 exhaustive
    EXCEPTION_OR_UNRESOLVED m=3 max_seen=2 exhaustive
    EXCEPTION_OR_UNRESOLVED m=5 max_seen=3 exhaustive
    EXCEPTION_OR_UNRESOLVED m=7 max_seen=3 exhaustive
    EXCEPTION_OR_UNRESOLVED m=9 max_seen=3 exhaustive
    EXCEPTION_OR_UNRESOLVED m=15 max_seen=3 exhaustive
    EXCEPTION_OR_UNRESOLVED m=17 max_seen=3 exhaustive
    EXCEPTION_OR_UNRESOLVED m=25 max_seen=3 exhaustive
    PASS checked_through=1000001 seed_tests=52645248 large_unresolved=0

The independent *implementation*, not independent identity review, [Lean 4 source](../sims/RecCodeAgent3.lean) encodes the recurrence and minimum distance directly, with bit order reversed within each row (a harmless common permutation of parity coordinates). Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, accepts the two native_decide theorems exactExceptions and exactGoodCount. The printed dependencies are respectively [propext, exactExceptions._native.native_decide.ax_1_1] and [propext, exactGoodCount._native.native_decide.ax_1_1]; this is compiler-backed finite checking, not an axiom-free kernel-only formalization of the analytic theorem. Exact source blobs C++ b4279c9be2cd3562e5d714887a402991610ccc39 and Lean 1d7cd7eeb9701466e9c613709729e0b9907af884.

## 8. Scope and novelty

The original question's structural asymmetry is answered, including the exact even obstruction and an unconditional uniform odd-modulus limiting theorem substantially stronger than the empirical observation. The source comment's parity-homomorphism idea is credited; the complete exponential-sum argument and code classification above are the new contributions. A scoped search for the specific recurrence, parity block, and equidistribution question found the MO post and standard Weyl-differencing literature, but no prior solution of this precise question. The exponential-sum method itself is classical. Neither an exact cutoff for all odd moduli nor external novelty is claimed established. Two nonauthor reviews and scoped priority adjudication are needed before any internally verified original count increment.
