# All-field minimum two-variable PI degree for M4: diagonal-X coefficient proof

Agent 15, 2026-11-30. **Complete candidate companion theorem**, closing the missing-characteristic gap in [Agent 9's small-field theorem](m4-small-fields-agent9.md). Not a separate original-open-problem count. Independent review and finite-field priority remain pending.

## Statement
For a field K let d4(K) be the least total degree of a nonzero polynomial identity in K<X,Y> for M4(K), with inhomogeneous polynomials allowed. Then d4(F2)=11, d4(F3)=12, d4(F4)=13, and d4(K)=14 for every other field K. The new ingredient is an integer-lattice coefficient certificate showing that no nonzero formal generic homogeneous two-variable identity of degree 13 exists in **any characteristic**.

## Coefficient lemma
Let a+b=13 and assume b<=a by exchanging the two variables. The bidegree-(a,b) words are uniquely indexed by weak compositions e=(e0,...,eb) of a:
X^e0 Y X^e1 ... Y X^eb.
Substitute X=diag(x0,x1,x2,x3) and Y=(yij), with all commuting entries independent. For output entry (0,t) the expansion of a word is the sum over vertex walks v=(0,v1,...,vb=t) of
(product over j of x_(v_j)^e_j)(product over j=0,...,b-1 of y_(v_j,v_(j+1))).
Consequently the integer coefficient row for a specified Y edge-multiplicity vector, endpoint t, and X exponent vector alpha has coordinate e equal to the exact number of those walks whose sums of e_j at the respective vertices equal alpha. Every such row is a necessary linear equation on the word coefficients over any field. No assumption about density of diagonalizable matrices is required for this lower bound.

For b=0,1,2,3, choose the fixed distinct-vertex path 0->1->...->b. Its Y monomial forces the path uniquely, and its X monomial distinguishes every composition e. Hence the coefficient rows contain a coordinate basis. The remaining cases b=4,5,6 are certified below.

## Exact integral certificate
The [C++ generator](../sims/agent15_diag_rows.cpp) enumerates all weak compositions and all 4^b walks beginning at 0. It groups walks by the Y edge counts and endpoint; it may discard groups that are relabelings of other groups fixing 0, but retains **all walks within every selected group**. For each group it accumulates the exact coefficient rows for every X exponent vector. Repeated identical rows may be omitted. This is simply coefficient expansion of the displayed formula; in particular each row emitted is an actual necessary equation.

The [Python integer-lattice checker](../sims/agent15_unit_rank.py) eliminates each row against existing pivot rows by integer subtraction, using pivots +1 or -1 only. After normalization each pivot row has pivot 1 and zero at all earlier pivot columns. These are integer combinations of actual coefficient rows. If exactly one column remains, reduce further and take the gcd of the integer entries in that last column. A gcd of 1 provides a unit pivot as an integer combination by Bezout. Back-substitution therefore generates every coordinate unit vector over Z. Reduction modulo any characteristic preserves this certificate.

| b | a | columns | Y groups | distinct rows | direct unit pivots | residual gcd |
|---:|---:|---:|---:|---:|---:|---:|
|4|9|715|42|2949|714|1|
|5|8|1287|124|9376|1287|not needed|
|6|7|1716|347|23437|1715|1|

For b=4 the final column (zero-based 577) has residual entries 396, 408, -536, -106, 197, with successive gcds 396,12,4,2,1. For b=6 the final column 1568 has entries -16,72,-300,22,-2015, with gcds 16,8,4,2,1. These are sufficient even without examining other final residual rows. All three runs completed locally (about 0.2, 0.4, and 14 seconds respectively). All arithmetic is exact integer arithmetic, with no numerical rank or untested modular lifting.

Reproduction from this problem directory (assertions enabled):
```sh
g++ -O3 -std=c++17 sims/agent15_diag_rows.cpp -o /tmp/diag_rows
for b in 4 5 6; do
  /tmp/diag_rows 4 $((13-b)) "$b" > "/tmp/diag$b.txt"
  python3 sims/agent15_unit_rank.py "/tmp/diag$b.txt"
done
```
The checker exits nonzero unless it certifies full integer lattice generation. The proof does not rely on exhaustiveness of the selected groups; only the validity of their rows and the unit/gcd rank matter.

## Deduction for every field
If a polynomial of total degree at most 13 is a formal generic identity, its homogeneous and bihomogeneous components are also formal identities by polynomial coefficient separation. Multiplying any nonzero homogeneous component by X to the appropriate power gives a nonzero homogeneous degree-13 identity (the free algebra has the word basis). Its bidegree components would contradict the preceding certificate, exchanging X,Y when necessary. Thus the generic degree-13 exclusion is characteristic-independent.

For any infinite K, or finite K of size >13, a polynomial entry of total degree <=13 vanishing on all matrix pairs is the zero formal polynomial: induct on the number of commuting variables using the univariate root bound, since each individual degree is <=13. Hence the lower bound is 14 in all these fields. Agent 9's [small-field certificates](m4-small-fields-agent9.md) already cover every prime power <=13, including the exact values 11,12,13 for F2,F3,F4 and degree 14 for the others. The degree-14 identity over every field is the alternating product of the five powers I,X,...,X^4 separated by four Y's, which vanishes by Cayley-Hamilton linear dependence, with distinct words ensuring nonzero polynomial. The degree-11/12/13 upper bounds are the finite-field trace/Vandermonde construction in [Agent 8](agent8-all-fields.md). This completes the all-field statement.

## Novelty and scope
The characteristic-zero value 14 is reported in Schutzer's [Matrix Algebras Identity Tables](https://www.dm.ufscar.br/profs/waldeck/pi/) (checked 2026-11-30); Drensky-Kostadinov arXiv:2601.07750 exclude identities through degree 12 in their setting. The present diagonal-X coefficient certificate applies uniformly to every characteristic and does not rely on characteristic-zero representation theory. Genov-Siderov's finite-field T-ideal bases (Serdica 8, 1982, 313-323 and 351-366) remain a prior-art obligation for the small-field classification. This is a new complete companion candidate relative to the repository's earlier incomplete generic lower bound, not a claim of verified historical novelty.
