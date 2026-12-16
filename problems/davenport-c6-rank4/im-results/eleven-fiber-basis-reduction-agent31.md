# Eleven-position family-B fiber: complete reduction to independent support

Agent31, 2026-12-08. Author-level partial theorem, not an exact Davenport value.

## Statement

Assume a support-minimal length-38 family-B counterexample, with all fiber multiplicities at most five in compressed-pair units (the preceding checkpoints). If a fiber has 11 positions (m=5), its distinct odd labels are linearly independent. In a suitable basis its positive multiplicities, in descending order, must be one of

* rank three: (4,4,3);
* rank four: (3,3,3,2), (4,3,2,2), (4,3,3,1), (4,4,2,1).

The computations below exclude all other possibilities, including nonbasis caps. The five displayed patterns remain unresolved, not certified possible.

## 1. Low-weight covector lemma

Let E be a list of positions in an affine hyperplane lambda=1 over F_5. Suppose every product of five distinct positions has the same nonzero pairing against a fixed polynomial in the truncated ring R=F_5[X_1,...,X_4]/(X_i^5). Write D(E) for the linear span of covectors with nonzero evaluation on at most four positions of E (including the zero covector). Then lambda lies in D(E).

Indeed, otherwise choose x annihilating D(E) with lambda(x)=1. After any deletion of at most four positions, every covector annihilating the remainder annihilates x, so x belongs to the remainder's linear span. Expand L_x^5 adaptively: at each successive multiplication, express x as a linear combination of the positions not yet used in that term. All coefficients in each such expansion sum to one (apply lambda). This expresses L_x^5 as a linear combination of five-position products with coefficients summing to one. Its prescribed nonzero pairing contradicts L_x^5=0. This proof works in any ambient dimension at most four, even when E spans a proper subspace. The same test applies to a q-position constant product identity after fixing q-5 distinct positions.

For m=5, support minimality and the prior cap/affine argument give lambda=1, no three distinct labels dependent, and each label multiplicity at most four. The good triple excluding the fiber gives the five-position constant product identity. Choose a shortest expression lambda=f_1+...+f_r by nonzero scalar multiples of low-weight covectors; the f_i are independent (otherwise a linear dependence eliminates a term). Each is nonzero on at most four of 11 positions. Their supports cover all positions, so 3<=r<=4.

## 2. Exhaustive normalized lists

If r=4, use the four covectors as coordinate functionals. Every label has coordinate sum one and each coordinate is nonzero in at most four positions. At most five positions are nonunit (11 positions, total coordinate incidence <=16), so at least six are unit labels. Sort the four unit multiplicities by a coordinate permutation. Enumerate the remaining at most five positions as a multiset of nonunit vectors of coordinate sum one, keeping per-coordinate incidence <=4, label multiplicity <=4, and cap support. This is the rec4 search.

If r=3, extend the three independent covectors to coordinates. Lambda is the sum of the first three. Their total incidence is 11 or 12. In the first case there are three pure blocks of sizes 4,4,3; in the second there is exactly one mixed position with two first coordinates nonzero, and pure block sizes 3,3,4 (the mixed coordinates being the first two). In each pure block the first three coordinates are a fixed unit vector. The cap property allows at most two distinct labels there. Shear the fourth coordinate by a linear combination of the first three to put a most frequent label of each pure block at fourth coordinate zero; if there is another label its fourth coordinate is one of 1,2,3,4. The mixed label, if present, has first two entries nonzero summing to one, third entry zero, and arbitrary fourth entry. This is rec3. It includes the rank-three case; in that case cap support requires three pure unit labels and no mixed label, giving (4,4,3).

For a rank-four candidate, all labels of other types in its row have lambda=1 by the same-row augmented slot-rank lemma. Choose one such label a. Fix anchors in the other two row types and the baseline positions in the other fibers. The good triple choosing the target fiber or choosing a shows every six-position product of E+a has the same nonzero pairing. Thus after fixing any one position of E+a the low-weight lemma applies. For rank three we do not need an anchor test for the claimed theorem (it is already the rank-three basis pattern); the enumeration's anchor test retains that pattern. For rank four, test every potential anchor in lambda=1. The q=6 test on E alone is also valid. All these conditions are necessary; the test does not assert their sufficiency.

The normalizer enumerates 1809 r=3 lists and 3289 r=4 lists before these adaptive tests. It retains 945 and 2334 respectively. The canonicalizer transforms a full-rank list by an ordered basis of its support (choosing greedily largest available multiplicity, branching at ties), taking the smallest transformed list; each transformed list is genuinely GL_4-equivalent to its input, so deduplication never loses a case. In these coordinates the common affine functional is coordinate sum. There are 272 distinct rank-four representatives and one rank-three representative.

## 3. Exact row-product and factor tests

Use monomial coefficient vectors in R_d, all four exponents <=4. Write A_d(E) for all products of d positions of E. Every d=5 or 6 product can be generated by enumerating the count selected from each label, bounded by its multiplicity. Fix a choice of one anchor a,b,c in the other three row types, and m_h baseline positions in each other type, avoiding its anchor. Write Q for the product of those eight baseline forms (13-5=8). The four same-row good triples imply, after dividing the common nonzero target by a scalar,

  tau(Q U L_a L_b L_c)=1 for U in A_5(E),
  tau(Q W L_a L_b)=tau(Q W L_a L_c)=tau(Q W L_b L_c)=1 for W in A_6(E).

This is a linear system in Q in R_8. The implementation uses rows consisting of the product coefficient vector (whose complementary degree-eight coefficients pair with Q) and the desired RHS. All row reductions are exact over F_5; multiplying a row by another linear form leaves its RHS unchanged, because the coefficient of a linear combination's desired RHS is that same linear combination of RHSs. For each anchor the six-position extension permits an additional consistency test in R_6 (A_6 and A_5 times anchor). Then enumerate all unordered anchor triples, retaining exactly those not contradicted by the displayed row equations. 42 of the 272 rank-four configurations survive, with 1991 triples; 38 of the configurations have support five (77 triples), and four have support four.

Crucial extra condition: Q is not arbitrary. It is a product of eight actual linear forms. For each of the 156 projective directions v, if Q is divisible by L_v then Q=L_v P for a degree-seven P. Multiply all row polynomials by L_v and test consistency in R_9 paired against P. This gives a necessary set D of possible factor directions. It suffices to normalize the direction since P can absorb a nonzero scalar. The case D empty is impossible. Also if its span W has dimension <2, R_8(W)=0. Otherwise Q belongs to the degree-eight subalgebra generated by W. To test that condition, use an independent basis of W, enumerate degree-eight monomials in its basis linear forms with each exponent <=4 (a GL_4 change preserves the fifth-power ideal), and pair their coefficient vectors with every row of the previous degree-eight system. Test consistency of the resulting linear system on their coefficients. This need not enforce factorization, so remains a necessary condition.

The final computation rejects 1100 triples with no factor direction and 434 with insufficient span/linear consistency. The remaining 457 triples occur exclusively on four independent-support profiles:

| Basis multiplicities | remaining unordered anchor triples |
|---|---:|
| 3,3,3,2 |191|
| 4,3,2,2 |119|
| 4,3,3,1 |129|
| 4,4,2,1 |18|

Every nonbasis case is excluded. No assumption about baseline factors beyond necessary divisibility and subalgebra membership is used. The rank-three case remains as above; no assertion that its anchors have a common affine functional is made.

## 4. Replay

From the same directory as the four companion files, run:

    g++ -O3 -std=c++17 fiber11.cpp -o fiber11
    ./fiber11
    python3 canonical11.py
    g++ -O3 -std=c++17 row11.cpp -o row11
    ./row11
    g++ -O3 -std=c++17 divisor11.cpp -o divisor11
    ./divisor11

The first two stages exhaust normalized lists; row11 exhausts the remaining possible triples after safe linear filters; divisor11 checks the factor-direction subalgebra relaxation. These are exact local C++/Python runs, not a fully Lean-formalized enumeration. Independent review/replay is still needed. The scripts intentionally write intermediate lists to the working directory. No original problem has been counted as solved.
