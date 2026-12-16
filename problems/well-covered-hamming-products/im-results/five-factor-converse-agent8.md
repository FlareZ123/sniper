# The mixed-alphabet five-factor well-covered-powers conjecture

**Status:** Candidate theorem resolving the entire five-factor case of Ma–Vu–Zhang, Conjecture 5.6. Proof is elementary and unconditional; independent review and comprehensive novelty assessment pending. This is a partial resolution of the original all-factor conjecture, not a complete resolution of it.

## 1. Statement

Let `H_t = K_{a_1} □ ... □ K_{a_t}`, where the integers satisfy `2 <= a_1 <= ... <= a_t`. Put `b_i=a_i-1` and `Delta_k=sum_{i<=k} b_i`. A graph has WCP if each positive distance power is well-covered, i.e. every maximal independent set of that power has the same cardinality.

**Theorem.** For t=5, H_t has WCP if and only if

```
a_3 >= 1+Delta_2,
a_4 >= 1+Delta_3,
a_5 >= 1+Delta_4.
```

Source: Haobo Ma, T. Vu and Wenlin Zhang, *Well-Covered Powers: Cartesian Products and Cayley Graphs*, [arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Conjecture 5.6. The paper proves sufficiency for every t (Theorem 5.7), necessity through t=4 (Theorem 5.5), and some further cases (Proposition 5.11, Corollary 5.12, Theorem 5.13). The end of Section 5 explicitly leaves the unrestricted mixed-alphabet t=5 converse open. We need only prove necessity at t=5.

## 2. A missing-fiber obstruction without lifting

Write the vertices as words in the alphabets [0,a_i-1], with Hamming distance h. Independence in the dth power is equivalent to minimum Hamming distance at least d+1. If j>=3, t>=j and a_j<=Delta_{j-1}, write P=product_{i<j} a_i and d=t-j+1.

Every independent set in H_t^d has size at most P: projection onto the first j-1 coordinates is injective, since two words with the same prefix can differ in at most d coordinates. We now construct a maximal independent set of size at most P-1, without assuming any growth of the subsequent alphabets.

Choose a_j distinct coordinate neighbors u_0,...,u_{a_j-1} of the all-zero prefix in H_{j-1}; there are Delta_{j-1} such neighbors. For each lambda in [0,a_j-1], form the word

```
e_lambda=(u_lambda,lambda,lambda,...,lambda),
```

where the tail has d coordinates j,...,t. This is well-defined by the ordering of alphabets. Two different e_lambda have different prefixes (distance at least one), and differ in all d tail coordinates, giving distance at least d+1. Thus E={e_lambda} is independent in H_t^d.

Every word with the zero prefix is within distance d of E: choose lambda equal to its jth coordinate; the prefix contributes one, the jth coordinate contributes zero, and the remaining d-1 coordinates contribute at most d-1. Thus any maximal independent extension of E misses the zero-prefix fiber, and its size is at most P-1 by projection injectivity.

Consequently, a violation of the jth recursive inequality disproves WCP whenever there is a size-P distance-(t-j+2) code in H_t. In particular this recovers the first-power obstruction when j=t, since a full modular sum code with one parity coordinate attains P. This observation removes the need to color or lift the smaller maximal code in the original Proposition 5.11.

## 3. A full-size mixed distance-three code

**Lemma.** Let 2<=a_1<=a_2<=a_3<=a_4<=a_5 and a_5>=1+Delta_4. Then H_5 has a distance-three code of size a_1 a_2 a_3.

Use all triples x=(x_1,x_2,x_3) in the first three alphabets, and extend each by

```
x_4 = (-x_1-x_2-x_3) mod a_4,
x_5 = (3x_1+2x_2+x_3) mod q,
```

where q=a_5 except for one exceptional family described below. Write the weights on the first four coordinates as w=(3,2,1,0). All prefixes of length four satisfy sum x_i=0 mod a_4. Two different prefixes cannot differ in exactly one coordinate: the nonzero change has absolute value at most b_4=a_4-1. If they differ in three or more coordinates, no condition on the fifth coordinate is needed.

It remains to show that two prefixes at distance two have different tags. Suppose coordinates i<k change by nonzero integers delta_i,delta_k, with |delta_i|<=b_i and |delta_k|<=b_k. Their sum is 0 or +/-a_4 because both are less than a_4 in absolute value. Put D=w_i delta_i+w_k delta_k, the integer tag difference.

* If delta_i+delta_k=0, D=(w_i-w_k)delta_i is nonzero and |D|<=3b_1 for i=1, <=2b_2 for i=2, <=b_3 for i=3; every bound is at most Delta_4.
* If delta_i+delta_k=+/-a_4, the increments have the same sign. The weights are nonnegative and w_i>0, so D is nonzero. For all pairs except (1,2), the bound |D|<=w_i b_i+w_k b_k is at most Delta_4: the possible bounds are 3b_1+b_3, 3b_1, 2b_2+b_3, 2b_2, b_3. The two potentially strongest bounds use 2b_1<=b_2+b_4 and b_2<=b_1+b_4.
* For (i,k)=(1,2), the two bounds are |D|<=3b_1+2b_2 and |D|<=2a_4+b_1 (since |D|=2a_4+|delta_1|). If either is at most Delta_4 we are done. If both exceed Delta_4, the integer inequalities give
  ```
  b_3+b_4 < 2b_1+b_2,
  b_4 >= b_2+b_3-1.
  ```
  Thus 2(b_3-b_1)<1 and, by the ordering, b_1=b_2=b_3=b. Substitution forces b_4=2b-1. In this exceptional family, a_4=2b, Delta_4=5b-1. Same-sign increments on coordinates 1,2 must both have magnitude b, so |D|=5b.

In the nonexceptional cases all tag differences satisfy 0<|D|<=Delta_4<a_5. In the exceptional family, if a_5>5b the same construction still works. If a_5=5b and b>=2, instead set q=5b-1 (a permissible number of labels). The exceptional tag difference 5b is not divisible by q; every other tag difference has absolute value at most 4b<q, using the listed pair bounds with b_1=b_2=b_3=b (the fourth coordinate has weight zero). This proves the claim except for b=1, a_5=5.

For b=1 in that exceptional case the first four alphabets are binary. Use every even-parity binary word (eight words), and append the XOR of its four bit contributions with distinct tags 0,1,2,3 in the vector space F_2^2. Two even words differing in exactly two positions have nonzero XOR tag difference, since those two tags are distinct. Hence the distance-three property holds, and all four possible fifth labels are available.

In every case the code has exactly P=a_1 a_2 a_3 words, one per triple, and meets the projection upper bound for the square. In particular it is maximum and maximal. QED.

## 4. Proof of the five-factor theorem

If all three inequalities hold, apply the published Theorem 5.7.

Conversely, suppose an inequality fails, and let j be the largest failing index.

* j=5: the first-power full modular sum code and Section 2 yield maximal independent sets of different sizes.
* j=4: a_5>=1+Delta_4 by choice of j. Section 3 gives a maximum independent set of the square of size a_1 a_2 a_3. Section 2 gives a maximal independent set of size at most a_1 a_2 a_3-1. So the square is not well-covered.
* j=3: by choice of j, both later inequalities hold. This is exactly Corollary 5.12 of the source. For explicit verification of its two lifting hypotheses, the s=1 bound in Proposition 5.11 equals 2b_1+b_2, which is at most Delta_3 since b_3>=b_1; the s=2 bound equals 3b_1+b_2, which is at most Delta_4 since b_4>=Delta_3. In both cases the later alphabet is strictly larger than the bound. Therefore H_5^3 is not well-covered.

These cases exhaust all violations and prove the theorem.

## 5. What remains

The original Conjecture 5.6 is still open for arbitrary t. The direct missing-fiber obstruction works for every t and j; the hard remaining step is constructing full-size mixed codes when possible, or finding other unequal maximal codes when such a full code cannot exist. In particular binary prefixes of length five with last alphabet six do not permit full-size distance-three codes, illustrating why this approach alone is not a general converse. The source handles binary prefixes using a different pair of code constructions (Theorem 5.13).

The new ingredient here is the mixed five-factor full-size distance-three code, valid even when the source's generic sphere-degree lifting bound exceeds the last alphabet. This yields a complete infinite-parameter t=5 theorem rather than a bounded enumeration. The t=5 case was explicitly open in arXiv:2611.03956v1. Scoped novelty: no claim of comprehensive priority; independent reviews requested.
