# A violated fourth recursive inequality persists through arbitrary good tails

**Candidate theorem.** Let t>=4, 2<=a_1<=...<=a_t, b_i=a_i-1 and Delta_k=sum_{i<=k} b_i. If a_4<=Delta_3 and a_i>=1+Delta_{i-1} for all i>4, then H_t^(t-3) is not well-covered. Thus Ma–Vu–Zhang Conjecture 5.6 holds whenever the last failed recursive inequality occurs at index at most four, for arbitrarily many factors.

The source is [arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Conjecture 5.6. Index three is already proved by its Corollary 5.12. This theorem establishes the entire index-four case beyond the generic degree bound, by explicit construction of the first two tags.

## 1. Full distance-four code after four arbitrary prefix alphabets

Suppose a_5>=Delta_4+1 and a_6>=Delta_5+1. Put D=Delta_4, so a_6>=2D+1. We construct a distance-four code of size a_1 a_2 a_3.

Take every triple (x_1,x_2,x_3) and determine x_4 in [0,a_4-1] by sum_{i=1}^4 x_i=0 mod a_4. Append the first tag T_1 as in [the five-factor theorem](five-factor-converse-agent8.md), with weights v=(3,2,1,0) and modulus M=D+1, except if b_1=b_2=b_3=b>=2, b_4=2b-1, when choose M=D. Both moduli fit a_5. The proof in that manuscript establishes distance three after this first tag (in the exceptional family choosing D works whether or not a_5 is exactly D+1).

If the first four alphabets are binary, instead use the XOR tag with distinct vector tags 0,1,2,3 in F_2^2. The even-parity base words differ in either two or four coordinates. Appending this same tag again produces distance at least four, and the second label fits a_6. Thus assume we are not using this binary exception.

Define the second tag, using 2D labels, by

```
T_2(x) = ((sum_i x_i)/a_4 mod 2, (2x_1+x_2-x_3) mod D).
```

The division is integral by the first parity check, and 2D<=a_6. We prove that the two tags ensure distance at least four.

Let two distinct base parity words have difference vector delta, support size k, and sums

```
S=sum_i delta_i,
V=3delta_1+2delta_2+delta_3,
W=2delta_1+delta_2-delta_3.
```

Then S is a multiple of a_4, each |delta_i|<=b_i, and k>=2. If k=4 the base distance suffices. For k=2, T_1 differs by the first-tag theorem. If S=+/-a_4 then the first component of T_2 differs. Otherwise S=0, so W is a nonzero difference of distinct weights (2,1,-1,0) times a nonzero delta_i. Moreover |W|<D: the general bound |W|<=2b_1+b_2+b_3<=D can be attained only when all b_i equal and delta_1,delta_2,delta_3 are all nonzero with the first two of one sign and the third of opposite sign. This is impossible for k=2. Therefore T_2 also differs.

For k=3 we need at least one of the two tags to differ. Suppose T_1 and T_2 agree. Then V=0 mod M, W=0 mod D, and S/a_4 is even. By the same bound |W|<=D, equality requires all b_i equal b and (delta_1,delta_2,delta_3)=(b,b,-b) or its negative, with delta_4=0 because k=3. But then S=+/-b is not divisible by a_4=b+1. Thus |W|<D and W=0. Since k=3, S is one of 0,+/-2a_4.

### Case S=0

Subtracting S from V gives

```
|V|=|2delta_1+delta_2-delta_4|<=2b_1+b_2+b_4<=D.
```

For M=D+1 we get V=0. In the exceptional family M=D, equality in this bound would require (delta_1,delta_2,delta_4)=(b,b,-(2b-1)) or its negative and delta_3=0. Its sum is +/-1, contradicting S=0. Hence also here V=0.

The three rows

```
1 1 1 1
3 2 1 0
2 1 -1 0
```

have every three-column determinant nonzero (the four determinants, in lexicographic order, are 1,-1,-5,-3 up to a common row-sign convention; only nonvanishing matters). Thus S=V=W=0 is impossible on a nonzero support of size three.

### Case S=+/-2a_4

By negating assume S=2a_4. All three nonzero increments are positive, since each increment is at most a_4-1. From W=0 consider the four possible supports.

* Support {1,2,3}: delta_3=2delta_1+delta_2, so S=2delta_3-delta_1<2a_4, contradiction.
* Support {1,2,4}: W>0, contradiction.
* Support {1,3,4}: delta_3=2delta_1. Write delta_1=h>0. Then V=5h, while D>=h+h+2h+2h=6h by alphabet ordering and the bound on delta_3. Thus 0<V<D<=M, contrary to V=0 mod M.
* Support {2,3,4}: delta_2=delta_3=h>0, V=3h, while D>=b_1+3h>3h. Again V is nonzero modulo M.

This exhausts the possibilities. The appended code has distance at least four. It has a_1 a_2 a_3 words, attaining the prefix projection bound.

## 2. Lift through every subsequent good alphabet

For the lth appended coordinate, l>=3, the current code has length 4+l-1 and minimum distance l+1, with size P=a_1 a_2 a_3. Join words at distance exactly l+1. For any fixed word, partition such neighbors according to their (l+1)-coordinate difference support. Within one support, the minimum distance property forces distinct values in every supported coordinate, so at most min b_i neighbors have that support. This gives degree at most

```
C_l = binom(l+2,2)b_1 + (l+1)b_2 + b_3.
```

Equivalently this is the source's Lemma 5.10 bound with the terms for i>=4 zero. By the opposite ordering of the coefficients and b_i (or the elementary reversed Chebyshev inequality),

```
C_l <= D/4 * (binom(l+2,2)+(l+1)+1)
    = D/4 * binom(l+3,2).
```

For l=3, binom(6,2)=15<=4*2^2. The ratio of successive binomial coefficients (l+4)/(l+2) is less than two, so for all l>=3, binom(l+3,2)<=4*2^(l-1). Every good tail alphabet satisfies

```
a_{4+l} >= 1+Delta_{3+l} >= 1+2^(l-1)D > C_l.
```

Greedy color this conflict graph with a_{4+l} labels and append the colors. Every pair at the previous minimum distance receives distinct labels, so the new minimum distance increases by one, without changing code size. Iterate.

For t=4 the full one-parity code is immediate; for t=5 use the first-tag theorem; for t>=6 use Section 1 and this lifting induction. In every case there is a size-P code in H_t with minimum distance t-2, i.e. a maximum independent set of H_t^(t-3). If a_4<=Delta_3, the direct missing-fiber construction of [the five-factor manuscript](five-factor-converse-agent8.md), Section 2, produces a maximal independent set of size at most P-1 in the same power. Hence that power is not well-covered.

## 3. Exact supplemental check and scope

As a check on the second-tag algebra, all 1365 ordered quadruples of alphabet sizes in [2,13] were tested by enumerating every support-two or support-three integer difference vector satisfying the first modular parity. Apart from the separately handled binary case, 1,230,758 admissible vectors were checked against both tag equalities, with no violations. The proof above is independent of this finite check.

This is an infinite-parameter partial resolution, and includes the six-factor cases whose last violation is at index four. The remaining unresolved general instances have last violation j>=5. Independent review and comprehensive novelty assessment pending.
