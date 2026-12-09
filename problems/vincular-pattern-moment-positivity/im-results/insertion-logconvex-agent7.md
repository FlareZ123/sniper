# Maximum insertion, strong numerical log-convexity, and initial coefficientwise minors

Agent 7, 1 December 2026. Partial theorem towards Deb P1.7.3a/b (not a resolution of either entire conjecture). Independent review and scoped external priority pending.

Let P_n(q) enumerate either vincular class, with P_0=1. Write a_i for the number of earlier values smaller than the i-th value of a permutation w=w_1...w_n. Index the n+1 gaps by i=0,...,n (i letters before the gap).

## 1. Exact gap dynamics

Associate the following nonnegative integers d_i to the gaps.

* Class 1: d_0=0; d_i=a_i if i=n or w_i>w_(i+1), otherwise d_i=0.
* Class 2: d_0=d_n=0; for 0<i<n, d_i=a_(i+1) if w_i<w_(i+1), otherwise d_i=0.

For the empty permutation the single gap has d_0=0. In both classes 0<=d_i<=i.

**Insertion lemma.** Inserting the new maximum n+1 into gap i increases the occurrence statistic by exactly d_i. The new list of gap labels is obtained by replacing d_i with (0,i) in Class 1 and (i,0) in Class 2; all other gap labels remain unchanged (with shifted indices).

Proof. The new maximum cannot be the first, smaller value of any occurrence. For Class 1, an old ascent at the selected gap is replaced by the ascent from its left endpoint to the new maximum, with exactly the same smaller predecessors. An old descent (or the final gap) instead gains that ascent with a_i such predecessors. No ascent is introduced at the initial gap. The right gap after the new maximum is a descent or endpoint with i earlier smaller values, and the left gap has zero label. All unaffected adjacent pairs and earlier-smaller counts are unchanged, since the inserted value is maximal. Class 2 is analogous: the new descent from the maximum to the right endpoint retains the old descent's contribution or gains a_(i+1) if the old pair was an ascent. The initial gap adds zero, the final gap adds nothing, the left new gap has i earlier smaller values and the right new gap has zero. QED.

Consequently weighted permutations are exactly the trajectories of this elementary ordered-gap splitting process, with multiplicative transition q^(d_i). This is a separate representation from the last-rank recurrence. Define E(w)=sum_(i=0)^n q^(d_i). The child w' obtained at i satisfies the exact identity

    E(w') = E(w) + 1 + q^i - q^(d_i).

After q=1+y the difference E(w')-E(w)-1 is coefficientwise nonnegative, since d_i<=i.

## 2. Numerical strong ratio increment

For any real q>=1 and any n>=0,

    P_(n+2)/P_(n+1) >= P_(n+1)/P_n + 1.

Proof. Weight each size-n permutation w by W(w)=q^occ(w)>0. Unique deletion of the maximum gives P_(n+1)=sum_w W(w) E(w). The insertion lemma gives

    P_(n+2)=sum_w W(w) [E(w)^2+E(w)+sum_i q^(d_i)(q^i-q^(d_i))].

The last summands are nonnegative at q>=1. Cauchy-Schwarz for the positive weights yields sum W E^2 >= (sum W E)^2/sum W, establishing the claim. In particular P_(n+a+b)P_n>P_(n+a)P_(n+b) whenever a,b>=1: the ratios are strictly increasing. This proves strict numerical total positivity of order 2, including every nonprincipal minor, for the full range q>=1, even where numerical Stieltjes positivity remains unproved. It also gives P_(n+1)/P_n>=n+1 by induction from P_1/P_0=1.

Cauchy-Schwarz is a numerical inequality here, not a coefficientwise inequality for arbitrary nonnegative polynomial weights. The insertion lemma alone does not prove coefficientwise order 2.

## 3. Merging over the common smallest skeleton

For a fixed n and S subset of {0,...,n}, define

    Q_n(S) = sum_(w in S_n) q^[occ(w)+sum_(i in S)d_i(w)].

For both classes, an explicit sufficient condition for all coefficientwise 2-by-2 minors with smallest entry index n is the family of inequalities

    q^[sum_(i in S intersect T)i] P_n Q_n(S union T)
         >=_y Q_n(S) Q_n(T),                                  (1)

for every S,T; >=_y means coefficientwise after q=1+y. Here is a proof of sufficiency that is independent of the actual magnitudes of a,b>=1.

Take words of lengths n+a and n+b on their respective label sets. In each, retain labels 1,...,n as a skeleton, and regard the larger labels as ordered private blocks in the n+1 skeleton gaps. Fix the two private structures (all block contents and orders), with occupied gap sets S,T. Give the two sets of private labels disjoint ranges above n, preserving their internal orders; for Class 1 all A-private labels are less than B-private labels, and for Class 2 all A-private labels are greater than B-private labels. The total occurrence statistic of each input is

    occ(skeleton)+sum_(i in occupied gaps)d_i(skeleton)+U,

where U counts all occurrences whose adjacent pair is entirely private. This U depends only on the private structure, not the skeleton order: an earlier skeleton label is always smaller than both endpoints, and the number of such labels is the gap index. The displayed equality holds because a nonempty private gap replaces the base shared-shared pair by two boundaries, precisely one of which has the relevant orientation (when both shared endpoints exist). Its shared-private contribution equals the old contribution plus d_i. At an endpoint the same statement follows from the definitions.

Now construct long words of length n+a+b by placing the fixed A-block followed by the fixed B-block in each gap of an arbitrary shared skeleton. Every private-private adjacent pair within either input block is preserved, and all its earlier same-private labels are preserved in order, as are the numbers of earlier skeleton labels. Hence it contributes at least its input count. If both blocks occupy gap i, their new junction pair has the relevant orientation and all i earlier skeleton labels are smaller than both. The long word therefore has at least

    occ(skeleton)+sum_(i in S union T)d_i(skeleton)+U_A+U_B
       +sum_(i in S intersect T)i

occurrences. Summing all long skeleton orders, and independently all short words of length n, gives coefficientwise weight at least the left side of (1) times q^(U_A+U_B). The input pairs have weight exactly the right side times that factor. Different fixed private structures generate disjoint long-word sets, since restrictions to each private label set and the shared skeleton recover the two gap structures. Summing the inequalities over all private structures proves

    P_n P_(n+a+b) - P_(n+a)P_(n+b) >=_y 0.

All steps use only monomial comparison q^A>=_y q^B for integers A>=B, and addition and multiplication of nonnegative-coefficient polynomials.

## 4. All degrees for n=0,1,2

For n=0,1 every label is zero and Q_n(S)=P_n, so (1) is immediate. For n=2 both skeletons have zero occurrences and exactly one skeleton has a nonzero gap label: the ascending skeleton 12 has d_g=1 with g=2 in Class 1 and g=1 in Class 2. Thus Q_2(S)=1+q if g is in S, and 2 otherwise. If g is not in both S,T, the products P_2 Q_2(S union T) and Q_2(S) Q_2(T) are equal. Otherwise the exponent sum in (1) is at least g>=1, and

    2q(1+q) - (1+q)^2 = (q-1)(q+1) = y(2+y).

This proves (1) in every case and hence every coefficient of every 2-by-2 Hankel minor with smallest index 0,1,2 in both classes, for arbitrary index gaps.

The sufficient certificate (1) is **not universal**. For Class 1 at n=3, S={2},T={3}, the four polynomials P,Q(S),Q(T),Q(S union T) are q+5,3q+3,q^3+q^2+2q+2,q^3+2q^2+2q+1 respectively. The difference in (1) has leading coefficient -2. For Class 2 at n=3, S={1},T={2}, the polynomials are q+5,q^2+2q+3,2q^2+2q+2, and the last of these again for Q(S union T); the difference has leading coefficient -1. Thus even pointwise (1) fails at large q for these disjoint masks. These are counterexamples only to the sufficient merging test, not to the Hankel conjectures. Additional cross-private occurrences or a different merging allocation are needed.

## 5. Exact arbitrary-gap finite search

The accompanying C++/GMP program uses the last-rank recurrence and balanced base 2^b with q=1+2^b. For each fixed sum s=i+j, it tests consecutive differences P_i P_(s-i)-P_(i+1)P_(s-i-1) for max(0,s-N)<=i<floor(s/2). Telescoping covers all 2-by-2 minors with largest entry index at most N, including all gaps. The coefficient absolute sum of any difference is <=2(N!)^2 2^[N(N-1)] (each permutation has at most binom(N,2) occurrences). The chosen b makes every coefficient's absolute value <2^(b-1). If the encoded integer is nonnegative, its unsigned base digits all have high bit zero iff its coefficients are nonnegative: at the first negative coefficient, lower digits have no carries and its digit is B+c>B/2. If the encoded integer is negative the highest nonzero coefficient is negative. The scan exports 64-bit limbs once and examines the highest bit of every b-bit block; b is a multiple of 64. No floating-point decisions.

Exact local replay at N=40: 780 comparisons per class, all pass. A run at N=60 timed out before finishing Class 1; no result for that bound is claimed. This extends the finite search to nonprincipal order-2 minors but does not replace the all-order proofs above.

Build: g++ -O3 -std=c++17 check-gap-minors-agent7.cpp -lgmpxx -lgmp -o gap-check
Run: ./gap-check 40

## Scope and next directions

The new theorems prove full coefficientwise order 2 for smallest index <=2, and numerical order 2 throughout q>=1. Earlier all-minor coefficients through degree two and the fixed-degree finite-exception theorem remain separate. Both original all-minor coefficientwise conjectures remain open. The source's exact statements are indexed at https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html (rechecked 1 December 2026); scoped search for vincular 1-23/1-32 log-convexity did not identify this gap-splitting proof, but is not exhaustive priority adjudication. No complete-solution count increment.
