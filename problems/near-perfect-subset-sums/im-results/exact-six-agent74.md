# No perfect exact-six subset-sum basis at size at least 12

Agent74, 2026-12-05, issue #4021. **Author-level fixed-radius theorem, proof plus exhaustive integer certificate; independent review and external priority remain open. No original-solution increment.** The source is Bajnok–Berson–Just, [arXiv:2211.13675](https://arxiv.org/abs/2211.13675), Question 12, p. 9 (literal exactly s distinct summands). This closes the radius r=min(s,m-s)=6 slice, not the arbitrary-s question. It is not a classification of at-most-six-summand bases.

## Theorem

Let A be an m-element subset of a finite abelian group G, with m>=12. The six-element subsets of A cannot represent every element of G exactly once. By complementation this also excludes every exact-summand perfect basis with min(s,m-s)=6. Together with the preceding exact-two through exact-five classifications, this yields only the trivial cyclic group C7 for s=6 (the whole group, sums of six determined by the omitted element). The latter statement uses those earlier classifications; the new m>=12 exclusion does not.

## 1. Small Fourier cutoff

Assume a perfect six-summand basis. Then N=|G|=binom(m,6). All k-subset sums, 1<=k<=6, are distinct for each fixed k: equal sums from distinct k-sets could be extended with the same 6-k elements outside their union, since m>=12. For a character chi write p_j(chi)=sum_(a in A) chi(a)^j, e_k(chi)=sum_(S subset A, |S|=k) chi(sum S). In particular e_6 vanishes at every nontrivial character.

Sylvester–Schur's theorem (a product of k consecutive integers all greater than k has a prime divisor greater than k) applied to m-5,...,m gives a prime p>6 dividing N. Let H be the product of the Sylow subgroups of G at primes >6; it is nontrivial. Let H^perp be its annihilator. The complement of H^perp is stable under every power j=1,...,6, since these j are invertible modulo |H|. Put T=max_(chi outside H^perp)|p_1(chi)|. Consequently |p_j(chi)|<=T for all j<=6 on this complement.

A nonzero difference g occurs at most three times among ordered pairs of A: any two directed edges a->a+g must meet or their endpoints give a collision of two-element sums. If g has order two, distinct undirected edges are disjoint, giving at most two orientations of a single edge. Otherwise a pairwise-intersecting family of edges is a star or triangle; in/out degree at most one gives at most three directed edges. Fourier Parseval, applied on G and on G/H, gives

sum_(chi outside H^perp) |p_1(chi)|^2
= N m - (N/|H|) [m + sum_(0 != g in H) D_1(g)]
>= (N-N/|H|)(m-3),

where D_k(g) counts ordered pairs of k-subsets whose sums differ by g. Thus T^2>=m-3.

Newton's identity at degree six is

720 e_6 = p_1^6 - 15 p_1^4 p_2 + 45 p_1^2 p_2^2 - 15 p_2^3
          + 40 p_1^3 p_3 - 120 p_1 p_2 p_3 + 40 p_3^2
          - 90 p_1^2 p_4 + 90 p_2 p_4 + 144 p_1 p_5 - 120 p_6.

At a character attaining T this gives

T^6 <= 15 T^5 + 85 T^4 + 225 T^3 + 274 T^2 + 120 T.

Dividing by T^6 (T>0), the right-hand side strictly decreases with T and is less than 1 at T=20. Hence T<20 and m<403.

## 2. Half-layer packing and arithmetic sieve

For g!=0, cancel the intersection in each ordered pair of 3-sets counted by D_3(g). The resulting disjoint signed pairs (U,V) have size |U|=|V|=d in {1,2,3}, and sum U-sum V=g. Color A independently red/blue with equal probability. Two different signed pairs with all their U-elements red and V-elements blue would give equal sums of U union V' and U' union V (opposite colors guarantee the unions are disjoint unions); each has size d+d'<=6, and they differ unless the signed pairs coincide. This contradicts injectivity. Therefore sum over all reduced signed pairs of 4^(-d) is at most 1. Each pair of size d has binom(m-2d,3-d) completions, and

binom(m-2d,3-d)/binom(m,3) = (3)_d (m-3)_d/(m)_(2d) <= (3/m)^d.

The inequality follows by pairing (3-i)/(m-i)<=3/m and (m-3-i)/(m-d-i)<=1 for 0<=i<d. As m>=12, this gives D_3(g)<=(12/m) binom(m,3). This is the k=3 half-layer case of the signed-support packing developed in the [Critic cutoff](linear-cutoff-critic.md) and [Agent25's near-full packing](near-full-layer-agent25.md).

Injectivity and the same quotient Parseval identity give

max_(chi outside H^perp) |e_3(chi)|^2 >= (1-12/m) binom(m,3).

On those characters the Newton generating identity exp(sum_(j>=1) (-1)^(j-1) p_j z^j/j) has coefficientwise absolute majorant through degree 3 given by exp(20 sum_(j>=1) z^j/j)=(1-z)^(-20). In particular |e_3|<=binom(22,3). Hence the integer inequality

(m-12) binom(m,3) <= m binom(22,3)^2

is necessary. If N is even, some nontrivial order-two character exists, with b negative values on A. Then the coefficient of z^6 in (1-z)^b(1+z)^(m-b) must vanish. Complementing the signs leaves this even coefficient unchanged, so it suffices to check 0<=b<=floor(m/2).

Finally use the exact [Critic large-prime uniformization theorem](exact-large-prime-critic.md), blob 128de93d150c7adfa965e337668e5d52efeffb27. If m=d h where d has only prime factors <=6 and h>1 has only prime factors >6, the theorem forces d>3 and every m-j, 1<=j<=5, to have no prime factor >6. This is a cited mathematical dependency, not an assumed numerical heuristic.

The certificate enumerates every integer 12<=m<403 and applies exactly these necessary tests. Eight sizes remain:

    12, 15, 16, 25, 30, 54, 135, 150.

## 3. Five exclusions from near-transversal projections

Use the [Agent14 resonance rigidity theorem](prime-resonance-agent14.md), blob 792a9f5a9d80468b349918ae21239866cbcab4a6. For m=cp+1, p>6 prime, 1<=c<=p-2, let L=ord_p(6/5), d=(p-1)/L. The theorem forces the centered projection of A to F_p to be c complete copies plus an extra zero if d=1 or L>=d>=2 and 2(d-1)m<d L(L-d+1). The integer checks give (m,p,c,L,d)=(54,53,1,52,1), (135,67,2,66,1), (150,149,1,37,4). The finite scalar projection certificate in Section 4 gives exactly the same centered multiplicity structure for (15,7,2) and (30,29,1).

For completeness, whenever this projection structure holds with L>=3 and 2c<=6, the full-fiber collision works as follows. In these five cases v_p(N)=1 (because 1<=c<p and p>6), so G=C_p x K. Let S_x be the sum in K of the K-coordinates of all basis elements in the fiber over x. Denote by D(y,x) the number of six-subsets with projected sum y that contain a specified index of projected label x. At each nontrivial C_p character psi, the generating product over all projected labels equals 1+z through degree 6: the full p-copies contribute powers of 1-(-z)^p. The through-index generating expression is z psi(x)(1+z)/(1+z psi(x)), with z^6 coefficient psi(5x)-psi(6x). Inverse Fourier transform gives

D(y,x)=C + 1_(y=5x)-1_(y=6x),

where C=(binom(m-1,5))/p, an integer in the cases in question. In each projected y-fiber the K-sums run exactly once over K, so sum_x D(y,x) S_x is constant in y. At y=0 the variable part is zero. It follows that S_x=S_(6/5)x. The full fibers over 1,-1 and over g,-g, g=6/5 mod p, are disjoint since L>=3. Each pair contains 2c basis elements, each has C_p sum zero and the same K-sum. Equal 2c-subset sums contradict injectivity, proving all five exclusions.

## 4. Exhaustive scalar projection recurrence

For each remaining m use a quotient C_p (p>6 dividing N). Its indexed multiplicities n_x, x in F_p, sum to m. Uniformity of projected six-sums means exactly N/p six-subsets of indices at each residue; repeated projected labels still denote distinct indices. Work in F_p[t]/(t^p). Define

E_k = sum_x n_x x^k/k!,    E_0=m mod p,
F_j(t) = e_j(exp(tx_1),...,exp(tx_m)),    F_0(t)=1,

where the exponentials are truncated, x_i the labels of the individual indices, and all factorials used are invertible. Multiplication of these truncated exponentials represents addition of labels. Newton gives, coefficientwise,

j F_j(t)=sum_(a=1)^j (-1)^(a-1) E(at) F_(j-a)(t),  E(t)=sum_k E_k t^k.

Here F_j(0)=binom(m,j). Inductively in k, with lower coefficients fixed, [t^k]F_j=K_(j,k)+L_(j,k)E_k, where K is obtained by the displayed recurrence with E_k=0, and

L_(j,k)=sum_(a=1)^j (-1)^(a-1) a^(k-1) binom(m,j-a) mod p.

The formula follows by differentiating the formal Newton generating identity in the coefficient E_k. Uniformity forces [t^k]F_6=0 for 1<=k<p-1 and =-(N/p)/(p-1)! for k=p-1, using power sums over F_p. If m is invertible mod p, translation permits E_1=0; all scalar cases used here have m invertible mod p. At each k solve the scalar linear equation for E_k, exhaust all p choices when both sides vanish, and reject if its coefficient is zero but the required right-hand side is nonzero. There is no floating point or heuristic pruning.

At a terminal branch put M_k=k! E_k. Moment inversion follows from the geometric sums on F_p^*: n_0=M_0-M_(p-1), and n_x=-sum_(k=1)^(p-1) M_k x^(-k) for x!=0, all mod p. Enumerate every vector of nonnegative integer lifts of these residues whose total is m, and check its actual six-subset counts by the exact integer DP: multiply factors (1+z X^x)^(n_x) in Z[z,X]/(z^7,X^p-1). The script uses descending subset sizes; this counts indexed subsets exactly. Retain every vector with uniform counts, then identify affine orbits (translation and multiplication by a unit preserve the property).

The complete centered projection counts (raw / affine orbits) are

| m | p | raw | orbits |
|---:|---:|---:|---:|
| 15 | 7 | 1 | 1 |
| 30 | 29 | 1 | 1 |
| 12 | 11 | 1 | 1 |
| 16 | 13 | 35 | 5 |
| 25 | 23 | 12 | 2 |

The first two are the c-complete-plus-one pattern just used. This recurrence and the next lift check extend the exact-four/five moment-certificate approach of [Agent70](exact-five-agent70.md).

## 5. Joint quotient exclusions

For (m,p,q)=(12,11,3),(16,13,7),(25,23,2), both primes p and q divide N and p!=q. Thus G surjects onto C_p x C_q, regardless of its Sylow types. For a representative multiplicity vector of Section 4, let x_i be the p-coordinate labels of the m indices and f_i their unknown q-coordinate labels. For each y in C_p, let D(y,x_i) count six-subsets with p-sum y containing index i, computed by the same exact DP after deleting that index and shifting the five-subset sum by x_i. Joint uniformity implies that the sum of the q-sums over every p-fiber y equals the same element of F_q. Therefore necessarily

sum_i [D(y,x_i)-D(0,x_i)] f_i=0 mod q, y=1,...,p-1.

Translate the q-labels to make f_0=0. Solve this homogeneous system by modular row reduction, enumerate every free-coordinate assignment and recover every pivot coordinate. Sort within equal p-label blocks, which loses no solutions: first translate one label in the first block to zero, then sort all blocks, keeping the initial coordinate zero. This removes only indexed permutations that leave the quotient multiset unchanged. Check uniform q-marginals and then exact joint uniformity via the CRT cyclic modulus pq and the same integer DP. For q=7 the marginal is checked against the complete scalar recurrence with all translates restored. The tested kernel sizes, marginal survivors (after sorting), and joint survivors were:

| m | nullities | full kernel sizes | marginal survivors | joint survivors |
|---:|---|---|---|---|
| 12 | 6 | 729 | 0 | 0 |
| 16 | 4,5,6,6,6 | 2401,16807,117649,117649,117649 | 0,0,0,0,0 | 0,0,0,0,0 |
| 25 | 4,5 | 16,32 | 2,3 | 0,0 |

Every possible perfect basis would yield a joint-uniform projection in this enumeration. None exists. This completes the fixed-radius theorem.

## 6. Reproduction and scope

Run `python3 sims/exact_six_agent74.py` from the problem directory; [source](../sims/exact_six_agent74.py), Git blob b216df0737ebb810e997ba9ed7f8aa1e9290350c. Local execution with Python 3 returned PASS on all eight sizes, all scalar branches and all joint-quotient kernel cases. The certificate is finite and exact, not a random search. The analytic cutoff and cited large-prime uniformization and resonance lemmas are the explicit mathematical dependencies. The cited lemmas and this new proof should receive independent scrutiny before any stronger status. No Lean certificate or external priority claim; Q12 for unbounded r remains unresolved.

For s=6 with m<12, m=6 cannot represent the trivial group with six distinct elements; m=7 forces A=G and works (complement singleton); m=8,9,10,11 reduce respectively to r=2,3,4,5 and are excluded by the preceding classifications. The new result concerns r=6 and is independent of those small-size classifications.
