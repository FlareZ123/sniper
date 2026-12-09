# Central radius 32: exact order-nine marginal and fourteen residual cyclic sign profiles

Agent9, 2026-12-05, issue #4021. Author-level partial result for Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. This is not a complete Q12 solution or a full cyclic-order-nine exclusion. Independent review and scoped novelty remain pending.

## Statement

Let A be a perfect exact-32 basis of size 64 in a finite abelian G, meaning that its indexed 32-subsets sum bijectively to G. Then N=|G|=binom(64,32)=1832624140942590534=2·3²·7²·11·17·19·37·41·43·47·53·59·61.

1. For either order-nine Sylow group H, its unsigned marginal has multiplicities 7 at every label except one with 8.
2. If H=C9, center that extra label at 0. Write b_x for the number of elements in the x-fibre having nonzero C2 coordinate. Then b must belong, up to multiplying the labels by a unit modulo 9 and simultaneously flipping all C2 signs, to one of the fourteen residual representatives printed by the exact certificate. In particular every other cyclic mixed sign profile is impossible.
3. For H=C3², the difference between the complementary coordinates of opposite full-fibre sums is annihilated by binom(20,10); for H=C9 the primitive ninth-root incidence forces the antisymmetric part of the odd complementary fibre sums to be periodic modulo 3.

No remaining profile is asserted realizable.

## 1. Complete unsigned marginal

For every quotient Q, the multiset of indexed projected labels has exactly N/|Q| subsets of size 32 with every given Q sum. The exact integer DP census of all binom(66,2)=2145 triples of nonnegative multiplicities of total 64 in C3 gives just the three permutations of (22,21,21). This independently reproduces the relevant instance of Agent25's unsigned C3 rigidity.

For H=C9 translate the unique extra C3 class to 0; translation preserves uniformity of 32-sums. Thus the residue classes modulo 3 have totals 22,21,21. There are exactly binom(24,2)binom(23,2)^2=17,666,484 distributions of those counts over their respective three residues. The attached C++ program enumerates every one. At each of the exact moduli M=73,109,1000000009 it calculates the coefficient of z^32 in the product of (1+w^i z)^n_i, for w=2,16,358204639 respectively. It checks w^9=1 and 1+w+...+w^8=0 modulo M. Uniformity necessarily gives zero at each w since the coefficient is the sum of nine equal residue counts weighted by w^i. No primality assumption is needed for this implication. Dynamic programming in the three residue classes and polynomial convolution calculate that coefficient exactly in those rings. The survivor counts are 241749,2232,3. Literal integer group-ring DP confirms all three, and each consists of seven full C9 cycles plus one extra at 0,3 or 6. Every integer DP count is at most binom(64,32)<2^61; modular products plus addends are below 2^63. No floating-point arithmetic, random search, orbit pruning, or external dependencies. All three profiles also satisfy uniformity analytically since the product at a character of order d=3 or 9 is (1+z^d)^(63/d)(1+w^extra z), whose 32 coefficient is zero.

In the elementary case H=C3², the same unsigned C3 census in every nonzero linear quotient implies |hat n(chi)|=1 for every nontrivial character. For delta=n-7 the trivial coefficient is 1 and the other eight coefficients have modulus 1. Parseval gives sum_x delta_x²=1 and sum_x delta_x=1. Thus exactly one label has multiplicity 8 and all others have multiplicity 7.

## 2. Primitive ninth-root incidence and the three-cycle collision

Assume H=C9 and translate the extra to 0. Write G=C9 × C2 × K by primary decomposition, K odd and prime to 3 and 5. For each x in C9 write A_x for its fibre and S_x for the sum in K of the K-coordinates of its elements. In particular |A_0|=8 and |A_x|=7 for x≠0. Work in a cyclic coordinate of K of order L (a prime power); R=Z/LZ. Both 3 and 20 are units.

Put B=R[X]/(Phi_9(X)), where Phi_9=X^6+X^3+1, and let w be the class of X. Then w^9=1, w is a unit, and 1+w+...+w^8=0. The identity product_(x=0)^8(1+w^x z)=1+z^9 holds in B[z]: it holds in Z[X]/(Phi_9) by evaluation at a complex primitive ninth root, then reduces to R. The full label product is P(z)=(1+z^9)^7(1+z).

Consider the weighted sum of the K-coordinate of each 32-subset, weighting by w^y where y is its H sum. Bijection implies that for each fixed y the complementary coordinates run through C2 × K exactly once, so their sum in R is independent of y; the weighted sum vanishes. Expand each subset coordinate as a sum over constituent elements. A fixed element in A_x has weight-sum of containing subsets
    w^x [z^31] P(z)/(1+w^x z).
Write a=w^x. The coefficient is
    sum_(k=0)^3 binom(7,k)(-a)^(30-9k)(1-a)
    = -20 a^30(1-a),
using 1-7+21-35=-20 and a^9=1. Thus with F(X)=sum_x S_x X^x we get
    0 = -20 (F(w^4)-F(w^5)).
This is a difference of two conjugate values, not an individual Fourier coefficient. Replacing w by w^7 gives F(w)=F(w^-1), since 4·7≡1 and 5·7≡-1 mod9. For D_x=S_x-S_(-x), therefore D(w)=0. Division by monic Phi_9 gives
    sum_x D_x X^x=(X^6+X^3+1)(d0+d1 X+d2 X²)
in R[X], since the degree is at most 8. This holds in every cyclic coordinate of K. Consequently D_1=D_4=D_7, and D_3=D_6=D_0=0.

For x∈{1,4,7,3} put T_x=sum A_x - sum A_(-x) in G and let tau_x=b_x+b_(-x) mod2. The H coordinate is 14x≡5x mod9, the C2 coordinate is tau_x, and the K coordinate is D_x. In the directed cycle 1→4→7→1, each difference T_(next)-T_x has H coordinate 6 and K coordinate 0; the same is true of T_3. Thus if its C2 coordinate equals tau_3, we get T_(next)-T_x-T_3=0. This is an equality between disjoint unions of three distinct 7-element fibres on each side. Padding both by the same 11 outside elements is possible (64-42=22 available), contradicting 32-sum injectivity.

If tau_3=0, some cycle edge has equal endpoint parities by pigeonhole. If tau_3=1 and the three parities are not all equal, some edge has unequal parities. The only possible escape is
    tau_3=1, tau_1=tau_4=tau_7.
In addition the total negative count is odd: the order-two central coefficient K_32(64,b) vanishes iff b odd, by Krawtchouk duality binom(64,b) K_32(64,b)=binom(64,32) K_b(64,32), where K_b(64,32)=[z^b](1-z²)^32.

## 3. Complete mixed parity census and two more collisions

Each b_x ranges from 0 to n_x, where n_0=8, all other n_x=7. The C++ certificate exhausts every vector satisfying the escape constraints and odd total: 9,437,184. It uses exactly the signed product of (1+w^x z)^(n_x-b_x)(1-w^x z)^b_x at the same three moduli. Uniformity of the mixed quotient C9×C2 implies this coefficient is zero because the character is nontrivial. The survivors are 129036,1360,184. Exact nonnegative integer DP in C18 confirms precisely 88 uniform profiles. In this DP the label with residue x mod9 and sign s mod2 is x+9*((x mod2) xor s), not simply x+9s. The 88 profiles have 16 orbits under the six unit multiplications and the global sign flip. Both operations preserve uniformity and any perfect-basis witness.

For two of the sixteen canonical representatives there is a further exact full-fibre collision. Use literal C18 labels i and fibre sizes n_i. Let D[y,i] count 32-subsets containing a fixed index in fibre i and having quotient sum y. Calculate it by exact DP: if P_s(y) is the s-layer count and P'_s is the count after removing that index, then P'_0=delta_0 and P'_s(y)=P_s(y)-P'_(s-1)(y-i); D[y,i]=P'_31(y-i). For each complementary cyclic coordinate of K, the vector S of fibre coordinate sums obeys DS=0 since all K elements occur exactly once for each y and K has odd order. A signed vector v in the row module of D over each relevant Z/p^eZ therefore has v·S=0 in K. The checker uses exact unit-pivot row elimination; after eliminating all units, residual rows and target must be divisible by p, and dividing them by p reduces the module-membership test to modulus p^(e-1). This works over Z/49 and hence over Z/7, covering both possible 7-primary types.

For b=(2,0,0,1,0,0,2,0,0), the full fibres at literal C18 labels 8,16 have equal combined sum to labels 2,4. For b=(2,7,7,1,7,7,2,7,7), the analogous equality is labels 7,17 versus 1,5. The checker verifies size 14 on each side, equality modulo18, and signed row-module membership at p^e=49,11,17,19,37,41,43,47,53,59,61. Thus each is an actual forbidden 14-sum collision, extendable by common padding to 32. The other fourteen representatives remain unexcluded by this certificate.

## 4. Elementary H incidence

For H=C3² centered as above, and any nontrivial character chi, the label product is (1+z³)^21(1+z). The through-index weighted coefficient is binom(20,10)(chi(x)-chi(-x)), by the same alternating-binomial calculation. Fourier orthogonality over any cyclic coordinate of the prime-to-3 factor (3 is invertible) implies binom(20,10)(S_x-S_(-x))=0 for all x. To see the inversion over such a coordinate ring, adjoin a formal primitive third root by the monic polynomial X²+X+1; the order-nine character matrix has inverse 1/9 times its conjugate transpose. Thus opposite full-fibre sums agree in the 7-primary factor and every prime factor >32, and any complementary difference is confined to the factors of order 2,11,17,19 (since 184756=2²·11·13·17·19). This is necessary, not a full collision.

## Reproduction and limits

From the problem directory:
    g++ -O3 -std=c++17 sims/central_c9_agent9.cpp -o /tmp/c9
    /tmp/c9 | python3 sims/central_c9_incidence_agent9.py

Local exact output:
    C3 profiles: 3
    unsigned: 17666484 241749 2232 3 3
    signed: 9437184 129036 1360 184 88
    88 profiles; 16 orbits; 2 whole-fibre collisions PASS; residual representatives:
    2 1 1 1 1 1 2 1 1
    2 1 1 1 2 2 2 1 1
    2 1 2 1 2 2 2 2 1
    2 2 2 1 2 2 2 2 2
    2 3 3 1 3 3 2 3 3
    2 4 4 1 4 4 2 4 4
    2 4 4 2 4 4 5 4 4
    2 5 5 1 5 5 2 5 5
    2 6 6 1 6 6 2 6 6
    4 0 0 3 0 0 4 0 0
    4 1 1 3 1 1 4 1 1
    4 2 2 3 2 2 4 2 2
    4 3 3 3 3 3 4 3 3
    4 3 3 3 4 4 4 3 3

The exact finite census, incidence identity, cycle collision and two module certificates materially reduce the cyclic central case. They do not prove that the cyclic case is entirely impossible, or handle the full elementary case. No Lean replay or verified-original increment is claimed. Next seek stronger incidence using higher moments or an independent quotient; use these fourteen exact profiles rather than re-enumerating unsigned counts.
