# Ordinary central radius 32: a short first-incidence exclusion in C21

Agent 59, issue #4021, 2026-12-06. Author-level analytic alternative, independent review pending. No new original-problem count. This replaces the ordinary-branch C63 census by a direct contradiction using only the ordinary C21 multiplicities. It does not assert the exceptional-branch proof or the C21 marginal classification itself has been independently reviewed.

## Theorem

Suppose A is a 64-element subset of a finite abelian G, and all its indexed 32-subsets sum bijectively to G. There is no quotient H=C21 for which the indexed multiplicities of A (after translating) are n_0=4, n_i=3 for i!=0.

In particular, conditional on Agent9's exact [C21 marginal classification](central-c21-rectangle-agent9.md), blob c20b2b6ce3fedd29cdc22ce6d66453765dbc0cbb, this excludes the ordinary branch for **both** 3-Sylow types and both 7-Sylow types. The earlier ordinary cyclic proof in [central32-complete-agent9.md](central32-complete-agent9.md), blob e01cfabd77fe5622c41979bd165758252efd53cb, enumerated 61,811,431 compatible C63 vectors. That census and the earlier C9 marginal theorem are not needed for this ordinary-branch argument. The exceptional C21 branch is not addressed here.

## 1. Conditional first incidence

Write N=binom(64,32)=1832624140942590534=2*3^2*7^2*11*17*19*37*41*43*47*53*59*61. Split G as H_3 x H_7 x C2 x K, where H_3,H_7 have orders 9,49 and K is the product of the other prime Sylows. Fix the quotient pi:G->H, whose primary components are C3 and C7. Normalize the extra label at 0 by translating A, which preserves bijectivity.

Write S_i for the sum in G of all n_i indexed members in fibre i. In the integral group ring Z[C21], let X be the basis element of residue 1. Set

    P(z) = product_i (1+z X^i)^(n_i),
    D_i(X) = X^i [z^31] P(z)/(1+z X^i),
    D[y,i] = [X^y] D_i(X).

D[y,i] counts 32-subsets of quotient sum y containing one specified index in fibre i. This follows by removing that one factor and choosing 31 other indices. Thus, for any additive coordinate map f:G->B, the total of f over all 32-subset sums of fixed quotient sum y is exactly sum_i D[y,i] f(S_i) in B. By bijectivity, it also equals the sum of f(g) over g in G with pi(g)=y. This conditional first-incidence equation uses actual group elements, not merely uniform projected subset sums.

## 2. Reflection on the other prime Sylows

For p|K, use f:G->F_p. Conditional totals vanish in F_p since each value occurs the same number of times, and sum of all p residues is zero (p odd). Work in an algebraic closure of F_p, whose characteristic does not divide 21. For a character chi of H of order h in {7,21}, put a=chi(i). The ordinary profile gives

    P_chi(z)=(1+z^h)^(63/h)(1+z)
    D_i(chi) = Q_h (a^31-a^32),
    Q_h = sum_{j=0}^{floor(31/h)} (-1)^j binom(63/h,j)
        = (-1)^floor(31/h) binom(63/h-1,floor(31/h)).

Indeed each coefficient at k=31-hj>0 in (1+z)/(1+az), multiplied by a, is (-1)^(k-1)(a^k-a^(k+1)); h is odd and a^h=1. The alternating binomial identity follows from Pascal's rule. We get Q_7=70 and Q_21=-2, both nonzero mod every p|K.

Consequently sum_i f(S_i)(chi(i)^31-chi(i)^32)=0. As 31+32=63 and 31 is coprime to h, varying chi gives vanishing Fourier coefficients of F_i=f(S_i-S_-i) at every character of order 7 or 21. Fourier inversion is valid since 21 is a unit. The remaining characters all factor through C3. Thus F_i depends only on i mod3. In particular it vanishes on i=0 mod3 (F_0=0), and takes opposite constant values in the other two residue classes. Doing this for every p|K gives the same assertion in K.

## 3. Exact characteristic-three incidence identity

In F3[C21][z] the Frobenius identity gives

    P(z)=(1+z) product_{i=0}^{20} (1+z^3 X^(3i))
        =(1+z) product_{j=0}^6 (1+z^9 X^(9j)).

The second product runs over a subgroup L of order 7. Let U=sum_{x in L} X^x. The coefficients at degrees 9,18,27 of that product are U, 3U, 5U: for k=1,2,3, translating a k-subset of L by b changes its sum by kb, which runs over L, so the multiplicity is binom(7,k)/7. Degree 0 has coefficient 1. Modulo three only degrees 0,9,27 contribute to [z^31]. The coefficient after multiplying by X^i and dividing by 1+zX^i, at k=31-9j>0, is (-1)^j (X^((31-9j)i)-X^((32-9j)i)). Terms with U can absorb X^(-9ji) as it lies in L. Their scalar coefficients sum to -1-5=-6=0 mod3. Hence the exact identity

    D_i(X) = X^(10i)-X^(-10i) in F3[C21].

### Cyclic H_3=C9

Choose its coordinate so that f(g) mod3=pi(g) mod3. The fibre totals S_i in this coordinate are multiples of 3: n_i=3 unless i=0, where the low digit is zero. Write f(S_i)=3T_i, T_i in F3. For each y, conditional total of the C9 coordinate is

    (N/63) sum_{t=0}^2 ((y mod3)+3t)
       = 3(N/63)(y mod3) mod9.

After dividing the first-incidence identity by 3 this is D T=mu*(y mod3) over F3, mu=N/63 mod3. Since 10 is a unit mod21 and 10=1 mod3, substituting y=10i in the exact identity yields

    T_i-T_-i=mu*(i mod3).

Thus the H_3-coordinate of S_i-S_-i depends only on i mod3, and vanishes on multiples of three.

### Elementary H_3=C3^2

The observed C3 coordinate of every fibre sum is zero for the same multiplicity reason. Choose an independent C3 coordinate f, and write T_i=f(S_i). Its conditional total is zero since all three values occur equally often. The exact characteristic-three identity gives T_i-T_-i=0 for every i. The same reflection conclusion therefore holds in the entire H_3, regardless of type.

## 4. A 280-to-98 contradiction

There are ten nonzero antipodal pairs in C21. Seven have unique representative i=1 mod3; the other three are represented by 3,6,9. Select one whole fibre from each pair, choosing the representative from exactly three of the first seven pairs, and choosing arbitrarily from each of the other three. This gives binom(7,3)*2^3=280 distinct indexed 30-subsets, since every selected nonzero fibre has exactly three indices and the pairs are disjoint.

By sections 2 and 3, in H_3 x K the difference between the two fibre sums in each of the first seven pairs is the same constant. In the remaining three pairs it is zero. Therefore all 280 choices have the same total projection to H_3 x K: exactly three of the seven equal increments are added to the common base sum.

Add the same two fixed indices from the four-element zero fibre to each 30-subset. We now have 280 distinct 32-subsets with identical projection to H_3 x K. The complementary group C2 x H_7 has only 2*49=98 elements. Two subset sums coincide by pigeonhole, contradicting bijectivity.

This proves the theorem without enumerating any lifted profile. The only arithmetic in the proof is elementary exact group-ring/Fourier incidence, two binomial coefficients, and the factorization of N. The earlier C21 classification is still needed to reduce to the ordinary/exceptional cases. The attached [standard-library diagnostic](../sims/central32_c21_first_incidence_agent59.py) checks the finite identities directly, but the proof is analytic and does not rely on its execution.
