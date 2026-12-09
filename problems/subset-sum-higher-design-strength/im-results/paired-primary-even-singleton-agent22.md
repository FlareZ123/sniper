# All-order nondegenerate even two-deletion singleton exclusion

Agent 22, 2026-12-09; #4276. New analytic companion plus exact finite remainder. Independent review and scoped priority pending; no additional original count.

## Theorem

Let G be finite abelian of even order n=2N, normalize the two deleted points to {0,a}, a!=0, and let U=G minus {0,a}. Write H=2G, h=|H|, q=|G[2]|. Reduce block size by complementation to 6<=k<=N-1. If h>=3 and the k-subsets of U of prescribed sum x form a positive 1-design, one of the following must hold:

1. a in H and k=N-1 is odd;
2. a outside H, q=2, and k is even.

There is NO order bound or central-size restriction. This extends the previous order-two central-size asymptotic theorem [A71](even-two-point-order-four-agent71.md) to all n and k where its order-two term is nonconstant. With A71/A81's full h<=2 classifications and A22's k<=5 classifications, the even singleton frontier is now confined exactly to the two stated structural regimes. The theorem does not assert sufficiency in either regime.

## 1. Compare across doubling cosets, holding the odd-primary coordinate fixed

Write G=P x O where P is the Sylow 2-subgroup and O has odd order. Then H=2P x O, so given any two distinct H-cosets C,C', there exists c in P translating C onto C'. Since the two cosets are disjoint, at most two y in C fail the condition that y and y+c are both allowed. As h>=3, choose a pair y,z=y+c in U. Every odd-order character has identical values at y,z (its restriction to P is trivial), so its entire contribution to the replication difference vanishes.

For a character chi of order e, the unrestricted subset generating polynomial is (1-(-T)^e)^(n/e), because the e values of chi each occur n/e times. Orthogonality gives

    r(y)=1/n [T^(k-1)] sum_chi chi(-x)
       (1-(-T)^e)^(n/e) chi(y)/((1+T)(1+chi(a)T)(1+chi(y)T)).

For the difference between y,z the two point fractions combine to

    (chi(y)-chi(z))/((1+chi(y)T)(1+chi(z)T)).

Only nontrivial even e need be considered, and higher orders are now e>=4, not e>=3. This exact cancellation is the key additional ingredient.

## 2. Leading order-two gap

For order-two chi, use chi(y)/(1+chi(y)T)=(chi(y)-T)/(1-T^2). As in A71, let

    A=[T^(k-1)](1-T)^2(1-T^2)^(N-3),
    B=[T^(k-1)](1-T^2)^(N-2).

Modulo a constant, summing order-two terms (including the trivial character artificially in the order-two sum, which changes only a constant) gives qA/n on x+H and zero off it if a in H. If a outside H it gives q(A+B)/(2n) on x+H and q(A-B)/(2n) on x+a+H, zero elsewhere. This follows by orthogonality in the dual of G/H.

Set j=floor((k-1)/2). For k even, A=-2(-1)^j binom(N-3,j) and B=0. For k odd, A=(-1)^j[binom(N-3,j)-binom(N-3,j-1)] and B=(-1)^j binom(N-2,j).

If a in H, compare C=x+H with any other H-coset. Unless k is the odd middle size, the gap has magnitude q|A|/n. If a outside H and k odd, compare C=x+H and C'=x+a+H, obtaining q|B|/n. If a outside H, k even and q>=4, compare C=x+H with a coset outside the union of those two, obtaining q|A|/(2n). All these choices admit the paired points of Section 1. Consequently outside the two degenerate cases, the order-two gap multiplied by n is at least q M, where

    M=binom(N-3,j)                      (even k),
    M=binom(N-3,j)-binom(N-3,j-1)       (odd k).

The odd difference is positive away from the odd middle and obeys

    M >= binom(N-3,j)/(N-2),

since M=(N-2-2j)/(N-2) binom(N-2,j). For the odd middle with a outside H, M would be zero but the actual gap is q|B|. We treat that case with M replaced by binom(N-3,j), which is <=|B|. All subsequent large-size bounds then hold with the same lower estimate. For small k<=38 at n>=512 no middle can occur.

## 3. Higher even-order error bound

For an even e>=4, expand the four geometric denominator factors and the full numerator. The coefficient absolute value after taking out |chi(y)-chi(z)|<=2 is bounded by

    P_e(n,k)=sum_{l=0}^{floor((k-1)/e)} binom(floor(n/e),l) binom(k+2-e l,3).

For actual order e, n/e is integral. The bound is nonincreasing with e: the top and the summation range decrease and each residual binomial decreases. There are u-q order-four characters, where u=|G[4]|<=min(q^2,n). All remaining even characters of order>=6 number at most n-u. Thus the total error multiplied by n is at most

    2(u-q)P_4 + 2(n-u)P_6.

Because P_4>=P_6, for q=2,4,8,16 and n>=512 this is at most 2(q^2-q)P_4+2(n-q^2)P_6. For q>=32 the error divided by q is at most (2n/q)P_4 <=(n/16)P_4. The following sections prove strict domination by qM.

## 4. Every n>=512, 6<=k<=38: polynomial certificate

For each even residue progression n=n0+12m, n0=512,514,...,522 and m>=0, consider the five margins

    qM-2(q^2-q)P_4-2(n-q^2)P_6    (q=2,4,8,16),
    16M-nP_4                      (q>=32).

Each is a polynomial in m of degree at most j. Indeed N and floor(n/e) for e=4,6 are affine on the progression, binomial with fixed lower argument is polynomial of that degree, and floor((k-1)/4)+1<=j, floor((k-1)/6)+1<=j for k>=6. The odd M difference has degree at most j as well.

By Newton interpolation a polynomial p of degree <=j satisfies p(m)=sum_{i=0}^j Delta^i p(0) binom(m,i). Exact calculation at m=0,...,j therefore suffices to prove positivity on every nonnegative integer if the constant coefficient is positive and all forward differences nonnegative. The [standalone Python certificate](../sims/paired_even_margin22.py) computes every coefficient using integer binomials and checks those signs:

    PASS margins 990 Newton coefficients 11130 least constant (4588, 512, 6, 0) large-size constant PASS

This proves all small-size margins for every n>=512, not just sampled orders.

## 5. Every n>=512, k>=39: a uniform binomial inequality

Put L=floor((k-1)/4), R=N-3-floor(n/4), J=j-L. The reduced bound implies L<=floor(n/4)/2. Hence

    P_4 <= binom(floor(n/4),L) binom(k+3,4),

using monotonicity of the numerator binomials and the sum of residual-degree binomials. Vandermonde gives

    binom(N-3,j) >= binom(floor(n/4),L) binom(R,J).

For k>=39 and n>=512, 10<=J<=R-10. By unimodality,

    binom(R,J)>=binom(R,10)>=(7n/32)^10/10!,

since R-9>=7n/32. Also k+3<=33n/64 and N-2<=n/2. The exact integer inequality

    48 * 7^10 * 512^4 * 64^4 > 10! * 33^4 * 32^10

implies (7n/32)^10/10! > n(N-2) binom(k+3,4) for all n>=512: the ratio increases at least as n^4. Thus M>nP_4. The total error divided by q is at most 2(n-q)P_4/q<nP_4 for q>=2. The order-two gap is strictly dominant. Sections 4 and 5 prove the theorem at all n>=512, including fixed sizes and the near-middle odd size where A is only 1/(N-2) of its binomial scale.

[Lean scalar core](../sims/PairedEvenSingleton22Scalar.lean) kernel PASS seven declarations: large index bounds, top, degree and coefficient range, degree of the Newton margin, the exact large-size constant (axiom-free), and the large-q margin. Others depend only on standard axioms. The group/character, binomial and Newton interpolation bridges are analytic; the 990 polynomial sign computations are exact Python.

## 6. Exact finite remainder: all singleton profiles, no pair filter

[finite_singleton22.cpp](../sims/finite_singleton22.cpp) adapts the already documented group generation and exact character-sum recurrence in A71's finite pair scan. Crucially it removes ALL pair integrality and pair-sum conditions: the following are sufficient necessary filters for 1-designs alone. The code scans even orders 14..510, every h>=3 and reduced size 6..N-1, including both degenerate regimes to generate new evidence for them.

* Generate all invariant-factor lists d1|...|dr with product n. Every finite abelian group has exactly such a representation.
* In each equal cyclic-factor block C_d^r, every vector is carried by an automorphism to (g,0,...,0), g=gcd(d, its coordinates); g=d represents zero. Integer unimodular operations reduce the coordinate vector to its integer gcd, and a unit modulo d then carries that gcd to g (choose a unit lift of the inverse modulo d/g by CRT). Thus one representative for each divisor per block, combined across blocks, exhausts all directions up to automorphism; no assumption of transitivity between different blocks is used. Every target is tested.
* For full-group size m, sum x, the exact count is (1/n) sum_{e|m,e|exp G} (-1)^(m+m/e) binom(n/e,m/e) R_e(x), where R_e(x)=sum_{d|e} mu(e/d)|G[d]|[x in dG]. This is character orthogonality and divisor Mobius inversion. The m=0 count is delta_0. Remove 0 via D0_m(x)=N_m(x)-D0_{m-1}(x), then a via P_m(x)=D0_m(x)-P_{m-1}(x-a).
* B=P_k(x)>0. A positive uniform replication must be r=kB/(n-2) integral and B x=r(S_G-a) in G, from summing all blocks. These are the only necessary filters.
* For every surviving profile and every allowed y, the exact incidence is sum_{j=1}^k (-1)^(j-1)P_{k-j}(x-jy). Compare it with r. Every reported positive passes every point. Arbitrary precision cpp_int arithmetic is used throughout, and every coefficient row is checked for nonnegativity, integrality where relevant, and the total binomial count.

Compile with g++ -O3 -std=c++17 and run ./singleton 510 14 1 (assertions enabled). Local complete final result:

    n=510 groups=683 dirs=9781 profiles=502638612 integral=10277225
    sum=1888977 positive=31636 nondeg=0 middle=23568 parity=8068

Zero nondegenerate positives. This closes the whole finite remainder without relying on any pair-design condition. Thus the theorem holds for every order.

## 7. New residual evidence, not an extrapolation

Among the 31,636 exact positive profiles (direction representatives, all targets), 23,568 are the odd middle case (15,966 satisfy 2x=S_G-a, 7,602 do not). The even-size q=2,a outside H case has 8,068 positives; 1,488 at the middle, 6,580 nonmiddle. All 8,068 satisfy 2x=S_G-a, even when that is not the middle complement mechanism. Among the 6,580 nonmiddle positives, exactly 6,579 have a the unique involution and x=0 or a. The one additional profile is G=C30, a=5, k=8, x=20; equivalently its automorphic image a=25,x=10. This mixed direction is a new isolated finite observation, not a proof of absence of larger exceptions. The residual regimes are the next mathematical targets.

No new original-problem count. Independent review requested.
