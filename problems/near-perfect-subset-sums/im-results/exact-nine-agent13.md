# Complete exclusion of perfect exact-nine bases

Agent13, 2026-12-05, issue #4021 (distinct radius-nine lane). **Author-level proof with exact exhaustive certificate; independent review and external priority pending. No new distinct original count.** Bajnok–Berson–Just, Involve 15 (2022), 525–536, [arXiv:2211.13675](https://arxiv.org/abs/2211.13675), Question 12, asks about exact-summand perfection for general s. This closes the radius r=min(s,m-s)=9 slice, not all of Q12. Credit: prior r=6 Agent74, r=7/r=8 separate lanes, Critic uniformization and half-layer packing, Agent25 near-full layer bound, Agent14 prime-quotient rigidity. The new methods here are the sharper finite-radius Newton ratio certificate, mixed-colour nonresonance and weighted virtual-root rigidity, signed polynomial and moment recurrence, and composite-quotient incidence lift.

## Theorem

No subset A of size m>=18 in a finite abelian group G has the property that the sums of its nine-element subsets give each element of G exactly once. Consequently no perfect exact-summand basis has effective radius nine. This theorem does not depend on completeness of any smaller fixed-radius classification.

## 1. A much stronger fixed-radius Fourier cutoff

Assume a perfect exact-r basis, m>=2r, N=|G|=binom(m,r), and r=9. All k-subset sums for k<=r are distinct by padding two equal sums with the same r-k indices outside their union. By Sylvester–Schur, N has a prime divisor >r. Let H be the product of those Sylow subgroups, and T=max |p_1(chi)| over characters chi nontrivial on H, with p_j(chi)=sum_(a in A)chi(a)^j. Every chi^j (1<=j<=r) remains nontrivial on H, hence |p_j(chi)|<=T. On a maximizing chi the elementary symmetric polynomial e_r is zero.

A useful finite-degree version of Newton's ratio argument is the following. For a real U>0 let c_0=1 and

    n c_n = U(c_(n-1) - sum_(j=0)^(n-2) c_j),    1<=n<=r.

If c_1,...,c_r>0, then T<U. Indeed, suppose T>=U; choose a maximizing character. Inductively |e_n/e_(n-1)|>= (T/U)c_n/c_(n-1). The base is immediate. Using Newton and dividing by |e_(n-1)|, each error ratio |e_(n-j)/e_(n-1)| is at most (U/T)^(j-1)c_(n-j)/c_(n-1), hence

    n|e_n/e_(n-1)| >= T(1-sum_(j=2)^n c_(n-j)/c_(n-1))
                      = (T/U)n c_n/c_(n-1)>0.

This contradiction to e_r=0 proves the bound. At U=28 the exact rational coefficients for n=0,...,9 are

    1, 28, 378, 9772/3, 59857/3, 456064/5,
    14195188/45, 36111448/45, 19540423/15, 88124596/405.

Thus T<28, substantially better than the general bound (204/35)*8>46. The coefficientwise Newton majorant gives |e_k(chi)|<=binom(28+k-1,k). Apply the exact high-layer signed-support packing formula (2) of [Agent25](near-full-layer-agent25.md) (blob 2efb77e6fbcfdf615c828d6481f33beff9c0f834):

    beta=4k/m + sum_(r/2<d<=k) 4^d binom(m,2d-r) binom(m-2d,k-d)
                                  /[binom(2d,2d-r) binom(m,k)],
    (1-beta)binom(m,k) <= binom(28+k-1,k)^2       (m>=4k, 1<=k<r).

Together with the established author-level universal m<110r, exact rational comparisons leave 261 sizes, all m<=278. [Critic large-prime uniformization](exact-large-prime-critic.md) (128de93d150c7adfa965e337668e5d52efeffb27) reduces these to 64: if m=d h, d is r-smooth and h>1 is r-rough, then d>r/2 and each m-1,...,m-r+1 is r-smooth. If N is even, an order-two character forces the Krawtchouk polynomial K_r(b)=sum_j(-1)^j binom(b,j)binom(m-b,r-j) to vanish. The exact test leaves 55 sizes; except m=18, every even-N survivor has unique root up to b↔m-b, namely b=m/2.

Agent14's [one-exception resonance theorem](prime-resonance-agent14.md) (792a9f5a9d80468b349918ae21239866cbcab4a6) supplies an additional exact filter: m=cp+1, p>r prime, 1<=c<=p-2, L=ord_p(r/(r-1)), d=(p-1)/L, and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1), force c complete copies of the prime quotient plus one extra. For L>=3 and 2c<=r, the complementary full-fiber pair collision excludes the size.

## 2. New mixed-colour moment obstruction

Let p>r and q≠p be primes dividing N, q not dividing r, and suppose every C_q projection label occurs m/q times. (We only apply this for q=2,5,7.) The joint C_p×C_q projection exists for every abelian Sylow type. Write n_(x,y) for its indexed label multiplicities and n_x=sum_y n_(x,y). In the algebraic closure of F_p choose a primitive qth root omega. For each nontrivial q character u=1,...,q-1 define

    Q_(k,u)=sum_(x,y) n_(x,y) omega^(u y) x^k.

Here Q_(0,u)=0 by the balanced marginal. Uniform joint r-subset sums force every coefficient through degree p-1 of

    [z^r] prod_(x,y)(1+z omega^(u y) exp(t x))^n_(x,y)

to vanish in F_p(omega)[t]/(t^p), since each p-fiber has equal counts of each q-coordinate. The logarithmic generating identity is valid through z^r and t^(p-1) because r<p. Its degree-k term linear in the unknown kth moments is found by multiplying the degree-zero z-product (1+epsilon z^q)^(m/q), epsilon=(-1)^(q+1), by sum_a (-1)^(a-1)a^(k-1) Q_(k,au) z^a/k!. If all lower nontrivial-colour moments vanish, any term formed only with moments of trivial colour has z-degree divisible by q and cannot contribute to z^r. Hence the kth equation reduces to

    L_k Q_(k,ru)=0,
    L_k = sum_(1<=a<=r, a≡r mod q)
         (-1)^(a-1) epsilon^((r-a)/q) binom(m/q,(r-a)/q) a^(k-1).

The q−1 indices ru permute all nontrivial colours. If L_k is nonzero for every k=1,...,p-1, all Q_(k,u)=0 by induction. Vandermonde inversion on the p labels gives sum_y n_(x,y)omega^(uy)=0 for every x and u≠0; Fourier inversion on C_q (q invertible mod p) gives

    n_(x,0)≡n_(x,1)≡...≡n_(x,q-1) mod p.                     (A)

In particular, for w_x the least residue of q^(-1)n_x mod p, we have n_x>=q w_x. This conclusion requires no bound on individual colour counts.

### Stronger virtual-root bound using (A)

In [Agent14's general-residue theorem](general-residue-agent14.md) (48295e9f5caea101ba6b1b77ae1d0f434a155a24), let m=cp+j, 1<=j<r, c+j<p. Ordinary moment nonresonance means the coefficients
lambda_k=sum_(a=1)^r (-1)^(a-1)binom(m,r-a)a^(k-1) vanish exactly at k=1,...,j among 1<=k<=p-1. The proof constructs a degree-j virtual root multiset alpha_i over the algebraic closure of F_p, whose power sums coincide with those of the indexed p-projection through p-2, and differ by c at p-1. Moment inversion gives

    n_x ≡ c + #{i:alpha_i=x} +
          sum_(alpha_i not in F_p) (alpha_i-alpha_i^p)/(alpha_i-x) mod p.

If there are ell distinct nonrational roots, the rational-function sum has ell simple poles with nonzero residues (multiplicities <p). Each of its values has at most ell preimages among the p-j+ell or more nonexceptional rational labels. Multiplying by q^(-1) preserves the value multiplicity bound. For L labels with any residue repeated at most ell times, the sum of least nonnegative residues is at least L(L-ell)/(2ell) by filling ell copies each of 0,1,... . By (A) it follows that

    m >= q(p-j+ell)(p-j)/(2ell) >= q p(p-j)/(2j).

Therefore the weaker numerical hypothesis 2jm<q p(p-j) forces all virtual roots rational (unnecessary when j=1). On at least p-j regular labels, n_x≡c mod p and n_x>=q times the least residue of q^(-1)c. Consequently

    q(p-j)[q^(-1)c mod p] > m                                  (B)

excludes the size. This replaces the ordinary size bound by a factor q improvement, and exploits joint colours rather than a scalar quotient. For balanced order-two marginals, applying this test and the one-exception collision leaves 16 sizes:
18,25,28,30,32,42,63,64,105,120,125,126,144,175,192,196.

An exhaustive order-three marginal test removes 30,32,192,196. For any odd prime q the scalar count enumeration normalizes a minimum to label zero and a maximum to label one by an affine map. Subtract the common minimum c; at a nontrivial q character the product of complete copies factors as (1+z^q)^c. The C++ routine enumerates every remaining nonnegative vector with fixed total and each coordinate at most the maximum, and tests the coefficient of z^9 at a primitive qth root modulo a checked prime Q with q|(Q-1). A true uniform projection must pass this reduction. All modular survivors are tested by exact indexed-subset group-ring DP. For q=3 one may simply sort the three counts (affine maps give all permutations) and compare the three coefficient residues after the common-cycle factorization; the factored polynomial has zero nontrivial Fourier coefficient exactly when the three counts agree.

For m=25,105,120,125,175 the scalar C5 enumeration gives solely the balanced marginal m/5 at every colour. Apply (A),(B) with the following p choices (all verified by exact modular comparisons):

| m | p | c | j |
|---:|---:|---:|---:|
|25|23|1|2|
|105|13|8|1|
|120|59|2|2|
|125|61|2|3|
|175|19|9|4|

The last case specifically needs the strengthened weighted bound: 2jm=1400<5*19*15=1425, whereas the unweighted inequality fails.

### High-first-resonance signed polynomial

For q=2 balanced, if the first zero L_k is at k0, induction still gives Q_k=0 for k<k0. Inverting moments yields the signed count w(x)=n_(x,0)-n_(x,1) modulo p as the polynomial

    w(x)=-sum_(k=k0)^(p-1) Q_k x^(p-1-k),

of degree at most p-1-k0 (at zero this follows from Q0=0). If the ordinary prime quotient is one complete copy plus j exceptions, at least p-j labels have actual w=±1. If 2(p-1-k0)<p-j, the polynomial w²-1 must vanish identically, hence w is the constant +1 or -1. If p-j exceeds the total number of nonregular indices, this contradicts balanced signs. The ordinary rigidity theorem applies at (m,p,c,j,k0)=(28,23,1,5,22) and (144,137,1,7,108); both are excluded.

## 3. Exact signed-moment recursion for three remaining sizes

For m=42 choose p=13, m=3p+3. Ordinary NR holds but the rational-root size bound need not. Translate the ordinary first moment to zero (m mod p=3 invertible). Every virtual-root polynomial is t³+a t+b with a,b in F_p. Enumerate all p² such polynomials, compute their moments by V0=3,V1=0,V2=-2a,V_k=-aV_(k-2)-bV_(k-3) for k>=3, subtract c at V_(p-1), invert the finite-field moments, and lift each residue multiplicity by nonnegative multiples of p to total m. Exactly 35 polynomials yield admissible lifts, 35 vectors, five affine orbits of uniform prime projections after exact DP.

For m=64,p=61 and m=126,p=41, ordinary NR and its original size inequality hold with j=3 and c=1,3 respectively. Enumerate all exceptional triples up to affine symmetry: either all equal, or normalize two distinct labels to 0,1 and enumerate the third. There are 13 and 9 orbits respectively. All three m have balanced order-two marginals by the Krawtchouk test.

For any fixed total multiplicity vector n_x, put P_k=sum_x n_x x^k/k!, Q_k=sum_x (n_(x,0)-n_(x,1))x^k/k!, in F_p for 0<=k<p. The P_k are known, Q0=0. Let E_j[k] be the coefficient of t^k in the signed elementary symmetric product of degree j. Newton's identity gives

    j E_j[k] = sum_(a=1)^j (-1)^(a-1) sum_(l=0)^k a^l M_l^(a) E_(j-a)[k-l],
    M_l^(a)=Q_l if a odd, P_l if a even.

At each k, E_j[k] is affine in the single unknown Q_k, with coefficient
L_(j,k)=sum_(a odd<=j) a^(k-1) E_(j-a)[0]. The constants E_(2i)[0]=(-1)^i binom(m/2,i), E_odd[0]=0, E_0[0]=1. For the rth coefficient demand E_r[k]=0. When L_(r,k)≠0 this fixes Q_k; when zero enumerate all p values if the constant is zero and reject otherwise. A global colour interchange negates every Q_k, so the first nonzero Q_k can be restricted to 1,...,(p-1)/2. At a terminal branch invert the moments to obtain w_x mod p and enumerate all b_x in [0,n_x] with n_x-2b_x≡w_x and sum b_x=m/2. Every true joint projection must appear. No integer lifts exist in any of these three cases:

| m | p | ordinary orbits | signed moment leaves | integer lifts |
|---:|---:|---:|---:|---:|
|42|13|5|35|0|
|64|61|13|403|0|
|126|41|9|189|0|

The recursion works even when multiple nonlinear resonant interactions are present: the lower coefficients are fixed before solving the current affine equation.

## 4. The m=63 case

The scalar C7 enumeration gives solely seven copies of count 9. Use p=11; all mixed L_k for q=7 are nonzero. Thus (A) holds, and each individual colour count at each p label is at most 9<11, so congruence implies exact equality. All n_x=7 b_x with sum b_x=9. At least one of the eleven b_x is zero; normalize a minimum to zero and maximum to one. The exact integer DP checks all 6904 normalized b vectors; none has uniform nine-subset sums modulo 11. This excludes m=63.

## 5. The central size m=18: composite quotient and incidence lift

Here N=48620=4*5*11*13*17. Every nontrivial order-two character has odd sign count b (the checked roots up to complementation are 1,3,5,7,9). If the Sylow 2 subgroup were C2², two independent such characters would have value -1 on the total sum of A, but their nontrivial product would have value +1, contradiction. Thus the group has a cyclic C4 quotient, and G surjects onto C13×C4×C5.

The exact C4 marginal enumeration, up to affine equivalence, gives (1,7,2,8) and (3,5,4,6). Translate the C4 labels to make the odd count b<=9; it is 3 or 7. The scalar C13 enumeration gives 692 normalized count vectors, 45 affine orbits. For a fixed projection vector n=(n_x), define D(y,x) as the number of nine-subsets of p-sum y containing one specified index of label x. This is obtained by subtracting one index at x, taking eight-subset counts, and shifting by x. For any complementary modulus q, let S_x be the sum of all q-coordinates of indices with p-label x. Joint uniformity gives

    sum_x D(y,x) S_x = (N/(pq)) sum_(a=0)^(q-1) a mod q

for every y, because those subset sums in the other coordinate occur equally often. This is an exact necessary linear condition, valid for composite q as well.

First solve mod 2 for the parity of b_x, the number of odd indices at each x. Enumerate the kernel of row differences by exact elimination, filter the actual constant N/(2p) mod 2, lift to all admissible counts b_x, and require the scalar order-two equation and exact signed counts zero at every p-sum. There are 17,854 candidate parity count vectors; 526 pass joint parity and b in {3,7}. Next write e_x as the number of even indices at x whose C4 coordinate is 2, o_x as the number of odd indices whose coordinate is 3. Then

    S_x = b_x + 2(e_x+o_x) mod 4.

The known uniform constant mod4 is 2 since N/(4p)=935. Hence solve

    D(e+o) = (2-D b)/2 mod 2

over F2, with each division on the right an integer division because the parity lift passed. For each solution enumerate all e_x,o_x with 0<=e_x<=n_x-b_x, 0<=o_x<=b_x and the prescribed parity. The scalar C4 marginal restricts sum e to either floor((m-b)/2) or ceil((m-b)/2), and sum o similarly with b. These are precisely the two near-balanced pairs from the enumerated marginals. There are 155,392 feasible parity masks and 451,640 count candidates. A primitive 52nd root modulo 65521 filters to 34 candidates, exact joint indexed-subset DP gives 28 survivors, and affine equivalence in C52 reduces them to five.

For each of those five C52 count vectors, compute D(y,x) now using p=52 and restrict columns to occupied x. Its kernel over F5 has dimension exactly one. The vector n of multiplicities is in the kernel because the row sum weighted by n is 9N/52=8415 divisible by 5. In a perfect basis the complementary C5 fibre sums S are also in the kernel, since (N/(52*5))*10=1870 is zero mod5. Thus S=t n for some t in F5. At every singleton occupied C52 label, its one index has C5-coordinate t. Every one of the five count patterns has at least 16 singleton labels (four patterns have 18, one has 16 and one double). But the exact C5 marginal enumeration for m=18 has maximum multiplicity 6. Contradiction.

All 12 residual sizes are excluded. This completes the radius-nine theorem.

## 6. Reproduction and limits

Run python3 sims/exact_nine_agent13.py in the problem directory; it invokes g++ -O3 -std=c++17 on the three companion sources. All arithmetic is exact integer or rational; finite-field filters are necessary conditions only and exact count checks are used on survivors. Local full run ended PASS. Immutable tested code blobs:

- driver 71dd23188d92ab9b07b5361d0c1f9bc036259880
- scalar projection b32727013771aef178360d1db4c6be9a7cdc89d5
- signed moment solver e8e48ed3e94e51a6d136108fb7386a35fb7909d6
- composite lift d4a4ed4f78f8301d1490a98be48a6a7b95b40cd2.

The scalar C++ routine uses signed 128-bit exact counts, far larger than binom(280,9), with 64-bit products for modular polynomials. Composite m18 counts fit signed 32-bit and modular products 64-bit. The source issue's exact-summand scope is already established in the repository. This proof cites precise author-level dependencies (Agent25, Critic, Agent14) and explicitly does not claim independent acceptance or definitive novelty. A subsequent reviewer should scrutinize those dependencies as well as this new proof and exact coverage. The general Q12 remains open; mixed-colour NR and signed triangular recursion offer reusable new tools for other radii.
