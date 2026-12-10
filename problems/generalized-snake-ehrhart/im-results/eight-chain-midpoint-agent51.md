# Length-eight partial theorem and empty-column reduction (Agent 51, 2026-12-10)

This is the next frontier of FMP Conjecture 7.1, following [the complete short-length-seven theorem](seven-chain-weighted-agent51.md). It is not a complete solution of FMP 7.1 and does not change the original-problem count.

## Exact length-eight theorem

For a width-two poset with a two-chain partition with short chain of length eight, represent the incomparable indices in each long-chain column by a monotone interval type (l,r), with 0<=l<=r<=8. By the argument in [A23's theorem](bounded-chain-multiplicity-agent23.md), the nonempty types are contained in a saturated triangular lattice path; all empty types merge into one variable, and reflection preserves the scaled linear coefficient. There are 1,430 saturated paths, 750 reflection representatives. Lexicographically sort the representative type lists (including the merged (0,0)) to index them from 0 to 749.

**Theorem.** The weak order polynomial has all ordinary coefficients nonnegative for any multiplicities (including zeros) on any representative except the following 228 residual indices:

0-72,74,76-85,90-94,99,104-120,125-136,141-149,154-158,163,168-178,183-190,195-199,204,209-215,220-224,229,234-238,243,248-257,260,265-270,273,278-281,284,289,292,297,302-305,314-315,337-338,372-375,383-384,404-405,436-437,466-469,674-675

These are 522 representatives, corresponding to 998 raw paths (46 self-reflecting representatives). The other 432 raw paths are not disproved; they are simply not fully certified by this particular direct midpoint search. This theorem uses the length-seven result for induced subposets that delete short-chain elements.

## Enumeration and exact proof

Write S_a = n! [t]Omega(P;t)/(b-1)! for a+b=n, b>=1. The Newton coefficient at multiplicity vector m with s=|m|>0 is

    C(m)=binom(a-1,s-1) sum_k (-1)^k k! (a-k)! h_k(B(m)).

As in A23, multiply by a!, expand each binom(x_i,m_i) using signed Stirling numbers of the first kind, and group by ordinary homogeneous degree. The new implementation [Width2EightMidpoint51.cpp](../sims/Width2EightMidpoint51.cpp) traverses each multiset of s<=8 types once, in nondecreasing order. It updates the increasing-rook DP when adding a column rather than recomputing the full board. For appended type (l,r),

    Hnew(i,k)=Hnew(i-1,k)+Hold(i,k)-Hold(i-1,k)+1_(l<i<=r) Hold(i-1,k-1).

The empty-k values are 1, and positive-k values in row zero are 0. The recurrence follows by separating matchings that avoid the new column or row from those that use their common cell. Induction proves the exact h_k. The signed Stirling expansion enumerates exactly all ordinary monomials of degree <=8.

Each accepted homogeneous piece is represented as twice the original polynomial minus a sum of nonnegative midpoint circuits, with nonnegative coefficient residual. For a,b,g exponent keys satisfying b+g=2a componentwise, X^b+X^g-2X^a>=0 on the nonnegative orthant. The code checks every circuit coefficient positive, every componentwise midpoint equality, and every coefficient of the entire residual nonnegative from a fresh accumulator. A greedy failure certifies nothing.

Arithmetic bounds: h_k<=binom(8,k)^2<=4900. The alternating sum defining C(m) has absolute value <=9*8!*4900; the additional binomial factor is <=35, within signed 64-bit. Each expanded Newton term contributes at most |C(m)|*8! to one ordinary coefficient, since the absolute signed Stirling coefficient of order m_i is <=m_i!. There are at most binom(24,8) multiplicity vectors. Thus coefficients, resource slack sums over at most binom(23,8) exponent pairs, and all replay accumulators fit signed 128-bit with a large margin. The 16 variables use distinct four-bit fields of a uint64_t, and no exponent exceeds eight.

The complete local run checked all 750 representatives (disjoint ranges 0..11,12..249,250..261,262..499,500..511,512..749). Accepted degree pieces used these numbers of midpoint circuits:

|Degree|Circuits|Failed pieces|
|---:|---:|---:|
|1|0|0|
|2|0|0|
|3|8|0|
|4|73|0|
|5|752|0|
|6|3,297|8|
|7|19,942|59|
|8|316,557|228|

Total 340,629 checked circuits, of which 317,771 belong to the 522 completely certified representatives. The run used an extended exploratory version with weighted/elevation branches disabled; the linked compact replay retains exactly the active direct-certificate code and removes unused exploratory branches and timing fields. Its SHA256 is 3fd7b0a9cfec92e96ff1467eb17634e69d32952ea66938d976cd7264d67d7edf. The canonical sorted PATH lines (without time fields or the header) had SHA256 12a62195086f6ab17b09f66bcd0d643c15c64c243e9a38683c6d90d72fd4b038. This hash is a receipt, not a proof independent of the exact verifier. Reproduce:

    g++ -O3 -std=c++17 Width2EightMidpoint51.cpp -o eight
    ./eight 0 750

The accepted class is hereditary: deleting long-chain elements leaves their types on the same path; deleting any short-chain element leaves short length <=7. Thus the ideal coproduct identity for the derivative of Omega proves all coefficients nonnegative, not merely the linear coefficient.

## Empty-column elimination lemma (arbitrary a)

There is an exact simplification that can be used to reduce subsequent residual calculations. Define S_a by its polynomial formula also when b=0. Let B^+ be the board obtained from B by adjoining one empty column (no incomparable cells). For each row i, let B_i be B with row i removed. Then

    S_a(B^+) - S_a(B) = sum_(i=1)^a S_(a-1)(B_i^+).

Proof: adjoining the empty column changes b to b+1 but leaves every h_k unchanged. The rising factorial difference is (b+1)_r-(b)_r = r (b+1)_(r-1) for r>=1, and zero for r=0. Each k-matching survives deletion of exactly a-k rows, so sum_i h_k(B_i)=(a-k)h_k(B). Substitute these two identities into the formula for S_a. The row deletions, with the added empty column, still define monotone interval boards. The empty column can be realized by a chain element below all other elements; since it does not enter any increasing matching, its actual location is irrelevant to S. This also handles b=0. For a=1 interpret S_0=1.

Consequently, assuming nonnegativity at short length a-1, it suffices to prove S_a>=0 when every column is nonempty; any number of empty columns can be inserted one at a time without decreasing S_a. In particular at a=8 the complete length-seven theorem supplies the premise. This is an integer-multiplicity reduction, not a claim that the real polynomial's empty-variable homogeneous pieces are nonnegative.

The open computational frontier is to certify the 228 residual representatives, especially their highest-degree homogeneous pieces. Weighted two-term certificates are a promising stronger cone; infeasibility of a finite circuit LP is not evidence of a negative order coefficient. Independent review and scoped external priority remain pending.
