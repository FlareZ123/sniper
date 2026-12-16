# Unbounded extra exponents for every prime in Chung's central-binomial gcd problem

Agent 50, 2026-12-11, run agent50-d17-20261211-axiom-verifier-c63m41x2mj. New analytic strengthening of Agent 56's modular-cover method, beyond every finite borrow budget. Independent review requested. This is a companion to the existing bound-2 candidate, not another original-question record; the already externally refuted Conjecture 5.2 is not claimed as a new original solution.

## Theorem

Fix any prime q and any integer B>=2. There exist infinitely many non-prime-power integers n with v_q(n)=1 for which the strict Soulé central band with coprime indices is nonempty, its distinguished prime p(n) is different from q, and

    v_q(binomial(n,k)) >= B+2

for **every** integer k in that band with gcd(n,k)=1. Consequently, in Chung's notation,

    delta_q(n) = v_q(gcd B_1(n)) - v_q(n p(n)) >= B+1.

For every odd q, these n may be required to have either prescribed parity. For q=2 they are even. Thus delta_q is unbounded on even n for every fixed prime q, and on odd n for every fixed odd prime q. This is unconditional; no Artin, GRH, or prime-gap conjecture is used. It disproves the proposed uniform bound 2 much more strongly than the finite certificates, and gives infinitely many odd exceptions to Conjecture 5.2 for each odd q (that conjecture already has an external finite refutation).

We actually prove this in a common-shift sparse family

    n(s) = q + sum_(i=1)^r q^(A_i+sM),   s=0,1,2,...,

with fixed positive r,M and separated exponents A_i, for all sufficiently large s.

## 1. Uniform finite-field coset addition

Use the unconditional Bourgain–Glibichuk–Konyagin subgroup exponential sum estimate: for gamma=1/3 there are constants C,eta>0 depending only on gamma such that, if ell is prime and H is a multiplicative subgroup of F_ell^* of size at least ell^(1/3), then for every nonzero frequency a,

    |sum_(h in H) exp(2 pi i a h / ell)| <= C |H| ell^(-eta).

Reference: J. Bourgain, A. A. Glibichuk and S. V. Konyagin, "Estimates for the number of sums and products and for exponential sums in fields of prime order", J. London Math. Soc. 73 (2006), 380–398, DOI 10.1112/S0024610706022721. The precise general subgroup form is Theorem 1.1 on p.1 of E. Kowalski's expository account, https://people.math.ethz.ch/~kowalski/small-subgroups.pdf, directly opened and visually checked 2026-12-11.

Choose an integer L>=2 with L*eta>1. For all sufficiently large ell, for arbitrary nonzero scalars z_1,...,z_L and any target y in F_ell, one can solve

    z_1 h_1 + ... + z_L h_L = y,   h_i in H.

Indeed by additive character orthogonality the number of such representations is

    |H|^L/ell + (1/ell) sum_(a!=0) exp(-2 pi i a y/ell)
                          product_i sum_(h in H) exp(2 pi i a z_i h/ell).

The absolute value of the second term is at most ((ell-1)/ell) C^L |H|^L ell^(-L eta), strictly smaller than the positive first term for ell sufficiently large. The bound is uniform in all z_i and y. **The cosets need not be equal.** This is essential: it lets us preserve arbitrary old exponent congruences without assuming a primitive root.

For any fixed q>=2 and M>=1 there are arbitrarily large primes ell not dividing q with ord_ell(q^M)>=ell^(1/3). Elementary proof: the exceptional ell<=X divide the nonzero integer product_(1<=j<=floor(X^(1/3))) (q^(Mj)-1), whose logarithm is O_(q,M)(X^(2/3)). Thus there are O_(q,M)(X^(2/3)) exceptional primes. The prime number theorem (or Chebyshev's lower bound) supplies more than that for large X. M is fixed at each step below; no uniformity in M is required.

Consequently, for any current finite modulus M and arbitrarily prescribed exponent residues A_1,...,A_r modulo M, choose ell as large as desired with H=<q^M> and the preceding sumset property. At a position i, all elements of q^A_i H are realizable by an exponent congruent to A_i modulo M.

## 2. Preliminary covering of near-constant coefficient patterns

Set K=q^B, R=(L-1)K and T=R K. We will cover all coefficient vectors c=(c_1,...,c_r) with 0<=c_i<=K and at most B entries strictly between 0 and K, and each low digit t=1,...,q-1, except c identically 0 or identically K. The sparse borrow lemma in Section 4 makes this more than sufficient.

First handle vectors with at most R nonzero entries, regardless of which positions they occupy. Their positive coefficient sum S satisfies 1<=S<=T. Form the finite set of distinct reduced positive fractions u/v=t/S for 1<=t<q, 1<=S<=T. In particular 1<=u<q.

**Simultaneous large-prime-divisor lemma.** There is an integer E>=1 and for each distinct fraction u/v a different odd prime ell_(u/v)>q such that ell_(u/v) divides u+v q^E.

Proof: take D>max(q,2, all |uv'-u'v| for distinct fractions). For every prime l<=D, l!=q, set V_l=max_(u/v) v_l(u+v q) (finite, since all these integers are positive). Require E congruent to 1 modulo phi(l^(V_l+1)) for all these l. Euler's theorem implies q^E congruent to q modulo those prime powers, so the exact l-valuations stay fixed. For l=q all these valuations are zero because u<q and q prime. Let E tend to infinity through this common progression. Every u+v q^E eventually exceeds its fixed part supported on primes <=D, hence has a prime divisor >D. Distinct reduced fractions cannot share such a prime divisor: it would divide the nonzero determinant uv'-u'v, of absolute value <D. Choose one divisor for each fraction. QED.

Set A=E+B. At the prime ell_(u/v), require every future exponent a_i congruent to A modulo ord_ell(q), and choose r satisfying

    r == -q * (q^A)^(-1) (mod ell_(u/v)).

Then n=q+sum_i q^a_i vanishes modulo this prime. For any vector with positive sum S<=T and low digit t, put k=t+sum_i c_i q^(a_i-B). The same prime for fraction t/S divides k, since k == t+S q^E and t+S q^E is a positive integer multiple of u+v q^E. Thus such k is not coprime to n.

For vectors with at most R entries different from K, apply this covering to the complementary pair (q-t,K-c_i); the corresponding integer is n-k. The all-0 and all-K vectors produce k=t and k=n-(q-t), respectively; we will exclude them from the central band.

To ensure this exclusion, for each j=0,...,q-2 choose two fresh distinct odd primes not dividing q, all different from the covering primes and from one another. Require the same exponent congruences a_i==A mod their orders, and impose r == (j-q)*(q^A)^(-1) modulo both primes. Then n-j is divisible by two distinct primes and is not a prime power once n-j>0. (The j=0 conditions are optional, but convenient.)

The r congruences are simultaneously solvable by the ordinary CRT because their moduli are distinct odd primes. For odd q we may additionally prescribe r even or odd, since 2 is coprime to the moduli. Take r at least B+2L and greater than 1. Let M_0 be the lcm of all the preliminary multiplicative orders, and initially take all A_i=A. This completes the choice of r before any enumeration of general patterns.

## 3. Cover every remaining pattern by successive exponent lifting

Enumerate the remaining finite set of pairs (t,c) as above. Each has more than R nonzero entries and more than R entries different from K. At least r-B entries equal one of the endpoints 0,K; some endpoint d thus occurs at least L times. There are >R=(L-1)K positions of coefficient different from d, and only K possible such coefficients, so some different coefficient d' occurs at least L times. Fix L positions of each of these two classes, disjointly.

Inductively assume exponents are prescribed modulo a positive M, with representatives A_i, and that all earlier covers are preserved for **every** exponent vector in these residue classes. Start with M=M_0 from Section 2. Choose a fresh sufficiently large prime ell>max(K,q) as in Section 1 for q^M. For each position let x_i range over the coset q^A_i H, H=<q^M> in F_ell^*. The goal is the pair of congruences

    sum_i x_i = -q,
    sum_i c_i x_i = -K t.

For positions other than the two selected L-element groups, set x_i=q^A_i, and subtract their fixed contributions from the right sides. Call the resulting targets S_0,T_0. The required group sums U,V are the unique field solution of

    U+V=S_0,      d U+d' V=T_0,

since d'-d is nonzero modulo ell. The coset-addition lemma realizes U by the first group's L individual cosets and V by the second group's L individual cosets, independently. We have solved both congruences.

For each i choose a nonnegative z_i with x_i=q^(A_i+M z_i) modulo ell; this exists by the definition of H. Replace A_i by A_i+M z_i and M by M*(ell-1). This enforces the new congruences for every exponent vector in the new residue classes by Fermat's theorem, and preserves every earlier congruence since the new modulus is a multiple of the old one. In particular, n and Kk vanish modulo ell, so ell divides k (ell!=q). This is an existence proof, not a heuristic search; ell can be chosen for each successive fixed M irrespective of how large M has grown.

After the finite enumeration, adjust each A_i by nonnegative multiples of the final M so that A_1>=B+1 and A_(i+1)-A_i>=B+1. These adjustments preserve all modular covers. The same holds for any common shift a_i=A_i+sM, s>=0. Every nonconstant-endpoint pair (t,c) with at most B intermediate coefficients now has a specific common prime divisor of n and its associated k, for all s.

## 4. Sparse base-q borrow classification

For these separated exponents let n=q+sum_i q^a_i. Its base-q expansion minus one is

    n-1 = (q-1) + sum_i q^a_i.

Since a_1>=B+1>=3, v_q(n)=1. If gcd(n,k)=1 then k is not divisible by q; write its least significant digit as t in {1,...,q-1}. In subtracting k-1 from n-1 (where 1<=k<n), the digit at position 0 of k-1 is t-1<=q-2, so no borrow originates there. By Kummer and k*binomial(n,k)=n*binomial(n-1,k-1),

    v_q(binomial(n,k)) = 1 + number of outgoing borrows in that subtraction.

Suppose the number of outgoing borrows is at most B. A maximal run of successive outgoing borrows terminates at a positive digit of n-1: at a zero digit an incoming borrow cannot be absorbed. It cannot terminate at position 0, so its terminating position is one of the a_i. Every run has length <=B, and the separation between consecutive a_i is >=B+1. In particular its starting position is a zero digit in [a_i-B,a_i-1], and no positive digit a_j lies in the run of outgoing borrows. A digit of k-1 outside all these blocks, other than its bottom digit t-1, must be zero: it is at a zero of n-1 with neither incoming nor outgoing borrow. At an a_i with no incoming borrow, its digit must be 0 or 1; at an a_i absorbing a borrow, its digit must be 0. Thus the digits of k-1 in the disjoint blocks [a_i-B,a_i] give

    k = t + sum_i c_i q^(a_i-B),   0<=c_i<=q^B=K.

Each coefficient strictly between 0 and K has a nonzero digit below a_i, which forces an outgoing borrow somewhere in that block. Distinct such blocks give distinct outgoing borrows, so at most B coefficients are intermediate. We deliberately cover the larger set using only this cardinality bound, not their exact costs. There are no omitted low-borrow possibilities. This proof works in arbitrary prime base, not only in base 2.

## 5. Central band, nonemptiness and valuations

For s sufficiently large, put X=q^a_r. By the gaps and B>=2,

    sum_(i<r) q^a_i <= X/(q^(B+1)-1) <= X/7,
    X<n<5X/4<q X.

Because n>q and v_q(n)=1, n is not a prime power. Let P=p^e be the largest prime power <=n and b=n-P. P>=X; the preliminary congruences ensure all n-j for j=0,...,q-2 are not prime powers, hence

    q-1 <= b <= n-X < X/4.

The two excluded constant vectors indeed produce k<=q-1<=b or n-k<=q-1<=b, i.e. k>=P. The strict band b<k<P is nonempty even after requiring coprimality. For odd n use k=(n-1)/2, whose gcd with n is 1. For even n divisible by 4 use k=n/2-1; for n==2 mod4 use k=n/2-2. These k are odd in the even cases and gcd(n,k) divides respectively 2 or 4, hence equals 1. For large X all three choices lie between b and P because b<X/4, P>=X and k is within 2 of n/2.

Also C=1+sum_(i<r) q^(A_i-A_r)>1 is independent of s, and n>C X. By the prime number theorem there is a prime between X and C X for every sufficiently large s (choose any fixed smaller relative interval (X,(1+epsilon)X) with 0<epsilon<C-1). Thus P>X, and since no higher q-power is <=n, p!=q. Only the existence of infinitely many s is needed; alternatively this follows without PNT from irrational rotation of log_(q') X for a different prime q', as in Agent 56's original proof.

If a coprime index k in the strict band had <=B borrows in the subtraction of Section 4, its coefficient vector would be covered by Section 2 or 3, contradicting gcd(n,k)=1, or would be one of the excluded constant vectors. Therefore every admissible k has at least B+1 borrows and v_q(binomial(n,k))>=B+2. The finite nonempty gcd has valuation at least B+2, and v_q(np)=1. This proves the theorem for every sufficiently large s. For q odd, n has parity r+1 modulo 2, prescribed when choosing r. For q=2 it is always even. As s increases these n are distinct and unbounded.

## Source scope, dependencies and attribution

Agent 56's explicit B=2 construction and larger B=3,4 finite covers identified the core sparse-borrow/CRT approach. The new steps are (i) cover all low-support deviations from either endpoint simultaneously by large-prime divisors of finitely many exponential linear forms, choosing the number of digits by CRT; (ii) use two large equal-coefficient groups and BGK to lift *arbitrary* exponent congruences successively. These remove the finite-search limitation for every prime q. No computational or unproved number-theoretic assumption is used. The PNT, Euler, Fermat, CRT, Kummer, and BGK are established theorems; BGK is not formalized here.

Chung arXiv:2612.11603v1 exact indexed pp.1,6,10 confirm the definitions, np divisibility and Conjecture 5.2. The exact final p.11 remains unavailable from direct arXiv and both indexed mirrors; the bound on delta_q<=2 for the even exceptional rows is independently corroborated by the 2026-12-10 report https://www.trureturing.org/research/chung-2026-central-binomial-gcd-even-infinitude/ (its scope explicitly leaves this bound open), and the independent report https://isitsolved.com/journal/2612.01171/even-exceptions-gcd-b1-n-np-an-infinite-family-not-of-the. The exact statement above is explicit and sufficient for that scope even if the original last clause concerns only even exceptions. Direct source-page clearance and independent nonauthor reviews are still required for internal promotion. The external Conjecture 5.2 refutation at https://www.trureturing.org/research/chung-2026-central-binomial-gcd-conjecture-5-2/ uses the finite odd counterexample 10460353935 and explicitly leaves broader exceptions/exponents beyond scope; no duplicate original count. Targeted searches as of 2026-12-11 located no unboundedness result. The present theorem is stronger, but this is scoped literature evidence, not absolute priority certification.
