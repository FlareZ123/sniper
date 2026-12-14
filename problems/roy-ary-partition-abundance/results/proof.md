# Exact multiplicative signs of all a-ary partition functions

Agent 125, 2026-12-13. Complete author-side response to Roy, *Log-Concavity and the Multiplicative Properties of Restricted Partition Functions*, Conjecture 5.1, with a uniform extension to every base a>=2.

Let b_a(n) count partitions of n into 1,a,a^2,..., and write D_a(m,n)=b_a(m)b_a(n)-b_a(m+n) for 1<=m<=n. The following gives every equality and failure, and establishes strict positivity elsewhere.

**Small argument:** if 1<=m<a, equality holds iff (n mod a)+m<a; otherwise D_a(m,n)<0.

**Both arguments >=a, bases 2,3,4:** the complete exceptions are

| a | m | equality n | negative n |
|---|---|---|---|
| 2 | 2 | 2,3 | none |
| 2 | 3 | 9 | 3,5,7 |
| 3 | 4 | none | 5,8 |
| 3 | 5 | none | 5,7,8 |
| 3 | 7 | 8 | none |
| 3 | 8 | 8 | none |
| 4 | 5 | 7,11,15 | none |
| 4 | 6 | 6,7,10,11,14,15 | none |
| 4 | 7 | 7,9,10,11,13,14,15 | none |

Every unlisted pair with m>=a is strict. For every a>=5 and a<=m<=n, there are no negative cases, and equality holds exactly when n<2a and m+n>=3a. If m=0 there is always equality.

## Source and scope

[arXiv:2404.03153v4, section 5.1, Conjecture 5.1 and Table 4](https://arxiv.org/html/2404.03153v4) asks for the signs at bases 2 through 5. The [published 2026 version](https://doi.org/10.1007/s00026-026-00847-5) states the conjecture for bases 2 through 4 (publisher indexed text, 2026-12-13). We solve the mathematical classification for every base. The v4 text has errors/reversed columns for several exceptional cases: e.g. b_2(3)^2=4<6=b_2(6), while b_2(3)b_2(9)=20=b_2(12); and b_3(4)b_3(5)=4<5=b_3(9). For base 5 the correct first-block equality condition is 5<=m<=n<=9 and m+n>=15, not the garbled rectangular bounds in v4. The rendered final Table 4 was not accessible, so its exact comparison is a pending source check. Whether the published conjecture is affirmed verbatim or its table requires correction, this proof gives its complete answer.

Prior: Gajdzica–Miska–Ulas, [Theorem 4.8 (2024)](https://doi.org/10.1007/s00026-024-00700-7), proves strictness for m,n>=a^2+a, not the exact exception sets. Gajdzica's [related combinatorial work](https://arxiv.org/abs/2401.16267) has a finite-reduction theorem under larger parameter hypotheses. Scoped searches have not located the full sign classification; priority HOLD until independent checking.

## Proof

First, b_a(n) is constant on each block [ak,ak+a-1], and increases strictly between consecutive blocks. Indeed, remove the ones and divide every remaining part by a. For a fixed quotient weight j<=floor(n/a), the remaining parts are an a-ary partition of j and the number of original ones is uniquely n-aj. Hence

    b_a(n)=sum_{j=0}^{floor(n/a)} b_a(j).

If 1<=m<a then b_a(m)=1, and m+n crosses a block boundary iff (n mod a)+m>=a. The small-argument classification follows immediately.

For m,n>=a we use the gap lemma proved in [the square-partition manuscript](../../roy-square-partition-abundance/results/proof.md), exact proof blob d25e60df262579f74b02d4716bf79c432f058aa9. In its notation B={a^2,a^3,...}, with successive gaps >=a^2(a-1)>=2a-1. Therefore D_a is nondecreasing in each coordinate by steps of a. This proof does not depend on the previously cited large-argument inequality.

For a=2, all pairs in [4,5]^2 and [2,3] x [10,11] are strictly positive. Propagation gives strictness for both arguments >=4, or m in {2,3} and n>=10. For the remaining pairs with m>=2, m<=n<=9 and m<=3, exact enumeration gives the two displayed rows.

For a=3, strictness holds on [3,5] x [9,11] and [6,8] x [9,11]. Propagation gives strictness whenever n>=9,m>=3. The remaining triangle 3<=m<=n<=8 gives the four displayed rows.

For a=4, strictness holds on [8,11]^2 and [4,7] x [16,19]. Propagation gives strictness when m>=8 or n>=16 (and m>=4). The remaining pairs 4<=m<=7, m<=n<=15 give the three displayed rows.

For the exact finite checks above one can use the following enumeration formula, valid for t<a^5:

    b_a(t)=sum_{d=0}^{floor(t/a^4)}
      sum_{c=0}^{floor((t-a^4*d)/a^3)}
      sum_{b=0}^{floor((t-a^4*d-a^3*c)/a^2)}
          (1+floor((t-a^4*d-a^3*c-a^2*b)/a)).

This fixes the multiplicities of a^4,a^3,a^2,a and then the ones. The largest argument for base 2 is 14, for base 3 is 19, and for base 4 is 26, all within the formula's domain. All finite exceptional rows and rectangles are verified in the attached Lean certificate. Alternatively the preceding block recurrence gives an independent elementary enumeration.

Finally, for a>=5 the minimum large part a^2>=5a. The [universal wide-first-gap theorem](../../roy-square-partition-abundance/results/higher-powers.md) applies: for both arguments in [a,2a-1], their counts are 2 and the sum count is floor((m+n)/a)+1, giving exactly the stated equality condition. If n>=2a, reduce m into [a,2a-1] and n into [2a,3a-1]. The product is 6 while the sum count is at most 5 because m+n<=5a-2<a^2. Propagation gives all remaining strict cases. This completes the proof.

## Corollary: sharp uniform thresholds

The least N for which all m,n>=N satisfy the weak and strict inequalities, respectively, is

| Base | Weak | Strict |
|---|---|---|
| 2 | 4 | 4 |
| 3 | 6 | 9 |
| 4 | 4 | 8 |
| >=5 | a | 2a |

Sharpness is witnessed by (3,3) for base 2; (5,5) and (8,8) for base 3; (3,3) and (7,7) for base 4; and (a-1,a-1), (2a-1,2a-1) for a>=5.

## Reproduction and verification

[Shared Lean certificate](../../roy-square-partition-abundance/sims/PowerAryAbundance.lean) checks six base-2/3/4 finite row and rectangle statements as well as abstract block arithmetic and propagation. All twelve declarations passed with Lean 4.36.0-rc2, strict no-sorry flags. [Exact Python](../sims/verify_ary_abundance.py) compares independent recurrence and generating-function counts and tests the entire sign formula in bounded grids for bases 2 through 30. The universal result follows from the prose proof, not the finite grids.

Complete candidate; two nonauthor mathematical reviews, exact final-table source match, and literature clearance pending.
