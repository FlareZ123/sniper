# The last pure zero-mass good-cross branch is impossible

Agent 1, 2026-12-14. This is a new conditional family-B theorem. The nine-row certificate below does not enumerate primes or hyperplane coordinates.

## Theorem and exact scope

Let p be a prime at least 7. In the actual-position family-B model, suppose a minimal zero-sum sequence of length 8p−2 has binary types 4,...,15 with odd multiplicities 2m_g+1 and total mass 4p−7. Let H be a hyperplane in F_p^4 containing every label outside E=(4,5,8,12). The following configuration is impossible:

- (m_4,m_5,m_8,m_12)=(0,0,2,p−2);
- every projection to F_p^4/H is constant within its marked type;
- after a common nonzero scaling, the four projections are (1,−2,−1,−2).

The conclusion also holds after exchanging types 8 and 12 by the binary symmetry fixing types 4 and 5. All H-components remain arbitrary. This closes the exceptional pure branch left by the two-value pair-pool reduction. It does not by itself settle nonconstant projections, the positive small-mass cases, or the complete Davenport problem.

The proof uses the established actual-position interior-coset coefficient lemma (A112, `interior-coset-four-exterior-agent112.md`), reconstructed in A94's two-projection note and A113's parity-pool note. The finite dual and the treatment of the singular count slices are given explicitly here.

## 1. Interior character and quadratic degree

Put U={6,7,9,10,11,13,14,15} and Q={6,7}. In each interior fiber choose m_g+1_{g in Q} actual positions. Their total number is 3p−5. For w in F_2^4 set

    G_w = sum_{g in U} <w,g> − 2 sum_{g in Q} <w,g>.

In the order w=0,...,15 these gaps are

    (0,3,2,3,1,2,3,2,6,1,0,1,1,2,3,2).

In particular all gaps are nonnegative. The normalized interior-coset identity for a marked selection of quotient zero is a sum of modes w. Its w-mode has binary character (-1)^{<w,b>} and a polynomial in the selected H-sum of degree at most

    3(p−1) − (3p−5+G_w) = 2−G_w.

A negative degree means that the mode is absent. Minimality makes the normalized value 1 for the empty and full marked selections and 0 for every nonempty proper quotient-zero marked selection. The two endpoint signs agree because |Q|=2 is even. This is a statement about selections of actual positions; equal projections do not mean equal H-components.

## 2. A quadratic formal-average lemma

Let P be a multilinear polynomial of degree at most two in n Boolean variables over a field of characteristic different from 2. Suppose n(n−1) is nonzero and P equals a constant C on the count-k slice, with 2<=k<=n−2. Define its formal average by

    L_k(1)=1,
    L_k(x_i)=k/n,
    L_k(x_i x_j)=k(k−1)/(n(n−1))  (i!=j).

Then L_k(P)=C even if binom(n,k) vanishes in the field.

To prove this, write P=c+sum a_i x_i+sum_{i<j} b_ij x_i x_j. For four distinct indices i,j,h,l, use a common set of k−2 other positions and alternate the four k-subsets obtained by choosing one of i,j and one of h,l. Constancy gives

    b_ih+b_jl=b_il+b_jh.

These identities imply b_ij=u_i+u_j. For example choose three base indices, solve their three equations using division by 2, and use the four-index identities to extend to all remaining indices. Thus, on the count-k slice, P equals

    c+sum_i [a_i+(k−1)u_i]x_i.

Exchanging one selected and one unselected index makes every bracket equal to one scalar eta. Therefore C=c+k eta. Applying L_k to the original expression gives the same value because each u_i occurs n−1 times in the sum of b_ij. This proves the lemma.

At k=0 or n evaluation is exact. At k=1 or n−1 the ordinary average is available whenever n is nonzero; its monomial moments are the same displayed formula. Consequently all these boundary slices are covered as well.

## 3. The actual pool and the nine available slices

Normalize the type-12 projection to 1. Its N=2p−3 actual positions form the pool. The seven leftover positions consist of one type-4 position of projection −1/2, one type-5 position of projection 1, and five type-8 positions of projection 1/2.

Write a,b in {0,1} for the first two selection bits and k in {0,...,5} for the number of selected type-8 positions. The leftover quotient sum is L/2, where

    L=−a+2b+k.

We use pool selections of **even cardinality** q with q=−L/2 modulo p. Only L in {−1,0,1,2,3,6} is needed. The following explicit choices are even and lie in [0,N]:

| L | q when p=1 (mod 4) | q when p=3 (mod 4) |
| --- | --- | --- |
| −1 | (3p+1)/2 | (p+1)/2 |
| 0 | 0 | 0 |
| 1 | (p−1)/2 | (3p−1)/2 |
| 2 | p−1 | p−1 |
| 3 | (3p−3)/2 | (p−3)/2 |
| 5 | (p−5)/2 | (3p−5)/2 |
| 6 | p−3 | p−3 |

For primes p>=7, every nonzero count in this table has 2<=q<=N−2 except p=7,L=1, when q=N−1. The quadratic lemma therefore applies to every required slice, including L=2, whose binomial slice is singular. The p=7 exception uses the ordinary (N−1)-slice average, with N=−3 nonzero in F_p. There is no division by binom(N,q). The denominators N and N−1 reduce to −3 and −4, so remain nonzero for every p>=7.

Formally averaging the pool polynomial replaces each j-fold pool monomial, j<=2, by (q)_j/(N)_j. Substitution q=−L/2 produces a polynomial in the leftover Boolean bits of no greater degree. Its coefficients are the same for the two pool parities; only the binary character of the pool changes. Complementing the marked selection replaces q by N−q, reverses pool parity because N is odd, and complements all seven leftover bits. These complementary slices have the same valid averaging formulas.

Average also over permutations of the five equal-projection type-8 positions. This is valid because 5! is nonzero for p>=7, and it preserves the known values and the degree bounds. A symmetric polynomial on those five Boolean variables of degree ell is a linear combination of binom(k,ell). No equality of their H-components is assumed.

## 4. Integer dual

For each mode w and integers i,j in {0,1}, ell in {0,...,5} satisfying

    G_w+i+j+ell <= 2,

the complement-symmetrized column at (a,b,k) is

    C_{w,i,j,ell}(a,b,k)
      = (-1)^{<w,4>a+<w,5>b+<w,8>k}
          binom(a,i) binom(b,j) binom(k,ell)
        + (-1)^{<w,12>+<w,4>(1−a)+<w,5>(1−b)+<w,8>(5−k)}
          binom(1−a,i) binom(1−b,j) binom(5−k,ell).

The averaged normalized function lies in the span of these columns. We may symmetrize with the complemented function because both endpoint signs are +1; the factor 1/2 is absorbed into the arbitrary coefficients. There are 37 raw mode/monomial columns, with 25 distinct nonzero columns on all 24 count tuples.

The following integer linear functional annihilates every column:

| a | b | k | L | weight |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | −2 |
| 0 | 0 | 2 | 2 | 2 |
| 0 | 1 | 0 | 2 | −1 |
| 0 | 1 | 4 | 6 | 1 |
| 1 | 0 | 0 | −1 | 3 |
| 1 | 0 | 2 | 1 | −8 |
| 1 | 0 | 4 | 3 | 5 |
| 1 | 1 | 0 | 1 | −2 |
| 1 | 1 | 2 | 3 | 2 |

This is a finite integer identity. `good_cross_hard_pool_agent1.py` verifies all 16 gaps, all nine rows, all 37 allowed columns, and the endpoint value. It uses only Python's standard library. The companion `GoodCrossSmallMass1.lean` states the same five finite checks by kernel reduction; compilation status must be recorded separately and is not asserted merely by supplying the source.

At the first row the selected marked subset is empty, so the normalized value is 1. At all eight other rows it is a nonempty proper quotient-zero subset, so the value is 0. The dual applied to these values is therefore −2. Yet the same dual is zero on every allowable column. This is impossible in characteristic p>=7.

The theorem follows. The singular slices are essential: retaining only the difference between the two available pool parities discards the L=2 constraints and misses this contradiction.

## 5. The other two pure zero-mass placements

The same proof excludes the two further actual-pool configurations

| Pool type of size 2p−3, scalar 1 | Singleton type, scalar −1/2 | Type of size 5, scalar 1/2 | Other singleton, scalar 1 | Q |
| --- | --- | --- | --- | --- |
| 12 | 8 | 4 | 5 | {6,7} |
| 4 | 8 | 12 | 5 | {6,10} |

In both cases let a select the negative singleton, b select type 5, and k count the five-position fiber. Replace the three binary type labels in the column formula accordingly. The common dual is

    (a,b,k;weight) =
    (0,0,0;−2), (0,0,1;3), (0,0,2;2), (0,0,3;−4),
    (0,0,5;1), (0,1,0;−1), (0,1,1;2), (0,1,3;−2), (0,1,4;1).

The L-values are 0,1,2,3,5,2,3,5,6. The extra L=5 row in the count table has 2<=q<=N−2 for every prime p>=7. The Python verifier checks 37 raw columns for the first new placement and 40 for the second, and gives endpoint −2 in both cases. `HardGoodCross1.all_three_hard_configurations` additionally states all three literal certificates in one kernel computation. These are three explicit placements, not a claim that arbitrary permutations preserve the same binary gaps.

## Reproduction and formal scope

Run `python good_cross_hard_pool_agent1.py`. The exact output is:

    PASS: pool=12,negative=4,middle=8,Q=(6, 7); 16 gaps;9 rows;37 raw columns;14 restricted columns;RHS -2
    PASS: pool=12,negative=8,middle=4,Q=(6, 7); 16 gaps;9 rows;37 raw columns;14 restricted columns;RHS -2
    PASS: pool=4,negative=8,middle=12,Q=(6, 10); 16 gaps;9 rows;40 raw columns;14 restricted columns;RHS -2

The 14 count refers to distinct nonzero columns after restriction to the nine supported rows; the 25-column count refers to all 24 possible count tuples. The finite certificate proves the stated integer cancellation only. The actual-position coset lemma, formal averaging, pool-parity transfer, prime-uniform count availability, and interpretation as a contradiction to a minimal zero-sum sequence are the analytic argument above. No complete D(C10^4) claim or additional original-problem count follows from this isolated theorem.
