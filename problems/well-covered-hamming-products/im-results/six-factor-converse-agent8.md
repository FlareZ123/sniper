# The full six-factor mixed-alphabet well-covered-powers classification

**Candidate theorem.** For every nondecreasing tuple of six integers 2<=a_1<=...<=a_6, the Hamming product H_6=□_{i=1}^6 K_{a_i} has WCP if and only if a_j>=1+sum_{i<j}(a_i-1) for every j>=3. This resolves the entire six-factor case of Ma–Vu–Zhang [arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Conjecture 5.6. The original arbitrary-factor necessity remains open.

The key is the following general mixed five-prefix distance-three construction.

## 1. Lemma: five prefix alphabets

Put (a,b,c,d,e)=(a_1-1,...,a_5-1), so 1<=a<=b<=c<=d<=e. Let A=e+1 and D=a+b+c+d+e. Suppose a_6>=D+1.

Except possibly when a=b=c=d=e=1 and a_6=6 or 7, there is a size-P distance-three code in H_6, where P=a_1 a_2 a_3 a_4. (In those two exceptional binary cases, unequal maximal codes are already given by source Theorem 5.13.)

Take every possible first four coordinates and determine the fifth by

```
sum_{i=1}^5 x_i = 0 mod A.
```

Append the weighted tag

```
T(x)=(4x_1+3x_2+2x_3+x_4) mod q,
```

for a suitable positive integer q<=D+1. The parity prefixes have minimum distance two, as each coordinate has alphabet size at most A. We need to separate distance-two pairs by the tag.

Write v=(4,3,2,1,0). If coordinates i<j change by nonzero integers u_i,u_j, their sum is 0 or +/-A. In the zero-sum case the nonzero integer tag difference is bounded in absolute value by

```
L=max(4a,3b,2c,d).
```

If their sum is +/-A, they have the same sign; negate if necessary and consider their positive increments. The positive tag difference is W=v_i u_i+v_j u_j. When j=5, it is at most L. Otherwise the possibilities have the following form, with the displayed upper bounds. An interval is considered empty when no feasible increments exist.

| Pair | Possible W | Upper bound |
|---|---|---|
| 1,2 | 3A+u_1, A-b<=u_1<=a | 3A+a |
| 1,3 | 2A+2u_1, A-c<=u_1<=a | 2A+2a |
| 1,4 | A+3u_1, A-d<=u_1<=a | A+3a |
| 2,3 | 2A+u_2, A-c<=u_2<=b | 2A+b |
| 2,4 | A+2u_2, A-d<=u_2<=b | A+2b |
| 3,4 | A+u_3, A-d<=u_3<=c | A+c |

In particular the first pair has full integer interval [4A-b,3A+a] if nonempty, and the second pair produces only even W. Every W is positive and less than 2(D+1), since v_i b_i<D for every i.

We choose q so that q>L, all W<2q, and no W equals q.

### 1.1. Try q_0=D+1

We have q_0=a+b+c+d+A. It exceeds L. For pairs (1,4), (2,4), (3,4), the upper bounds are strictly less than q_0 by the ordering. For pair (2,3), feasibility implies A<=b+c, and

```
q_0-(2A+b)=a+c+d-A>=a+d-b>0.
```

For pair (1,3), feasibility gives A<=a+c and

```
q_0-(2A+2a)=b+c+d-a-A>=b+d-2a>=0.
```

Equality is possible only when a=b=c=d and A=2a. Therefore q_0 works unless it occurs among the first pair's W values or in the just identified exceptional second-pair family.

### 1.2. Exceptional collision at pair (1,3)

Here a=b=c=d=k and A=2k, so q_0=6k. For k>=2 choose q=6k-1. The first pair can only produce W=7k, and the second only W=6k. Both lie strictly between q and 2q. Every other W is at most 5k<q, and L=4k<q. This works.

The case k=1 is the uniform binary prefix, handled below.

### 1.3. Collision at pair (1,2)

Assume q_0 belongs to [4A-b,3A+a]. In particular

```
A<=a+b,   b+c+d<=2A.
```

If b=1, these imply A=2 and the uniform binary prefix. If b=2 and a=b=c=d=e=2, use the finite-field construction below. Exclude these two uniform cases for the present argument.

Put q_1=4A-b-1, just below the first pair's interval. It is at most q_0 and at least 3A (since b<=A-1). We have q_1>L: it exceeds 3b,2c,d since each b,c,d<=A-1, and 3A>=9a/2>4a since 2A>=b+c+d>=3a. Every W is at most 3A+a<2q_1, by the upper-bound table and a,b,c,d<A.

The first pair cannot produce q_1. The other upper bounds compare as follows:

* Pair (2,3): q_1-(2A+b)=2A-2b-1>=c+d-b-1>=b-1>0 (we excluded b=1).
* Pair (1,4): q_1-(A+3a)=3A-b-3a-1>=b/2-1. This is strictly positive when b>=3; when b=2 equality requires a=b=c=d=2 and A=3, exactly the excluded uniform ternary prefix.
* Pair (2,4): q_1-(A+2b)=3A-3b-1>=2.
* Pair (3,4): q_1-(A+c)=3A-b-c-1>=A+1.
* Pair (1,3): q_1-(2A+2a)=2A-b-2a-1>=c+d-2a-1>=-1.

In the last comparison, if the difference is positive then q_1 works. If it is -1 then q_1 is odd, while every W of pair (1,3) is even; hence q_1 still works.

If the difference is zero, 2A=b+2a+1 and c+d<=2a+1. Ordering forces a=b=c=k, d in {k,k+1}, and 2A=3k+1. Thus k is odd, and k>=3 because b=1 was excluded. Choose q=q_1-1=5k. Pair (1,3) has even W but q is odd. Pair (1,2) remains strictly above q. All other W are smaller than q: for pair (1,4), A+3k=(9k+1)/2<5k; for (2,3), 2A+k=4k+1<5k; the remaining upper bounds are smaller. Also L=4k<5k (d<=k+1), and the largest possible W<=3A+k=(11k+3)/2<10k. Thus q works in this last case too.

This proves the distance-three construction using the weighted tag in all nonuniform cases and all uniform alphabets at least four.

### 1.4. Uniform small alphabets

If all five prefix alphabets are ternary, use all x in F_3^5 with sum x_i=0, assign five distinct vector tags v_i in F_3^2, and append sum_i v_i x_i. There are nine possible appended labels, at most a_6>=11. Any distance-two parity pair has opposite nonzero increments and distinct vector tags, so the appended words have distance at least three. This gives size 3^4=P.

If all five are binary and a_6>=8, the same construction over F_2 with five distinct tags in F_2^3 uses eight labels, giving size 2^4=P. For a_6=6 or 7, the paper's Theorem 5.13 gives the desired unequal maximal code sizes directly (and [the prime-power manuscript](uniform-prime-power-prefix-agent8.md) includes its proof mechanism).

This completes the lemma.

## 2. Necessity for six factors

Let j be the largest failed recursive inequality.

* j=6: source Lemma 5.4, or the direct missing-fiber obstruction at power one.
* j=5: a_6>=D+1 by the choice of j. Section 1 gives a maximum independent set of H_6^2 of size P, except the two binary cases settled by the published Theorem 5.13. In all other cases, the direct missing-fiber obstruction of [the five-factor manuscript](five-factor-converse-agent8.md), Section 2, constructs a maximal independent set of size at most P-1 because a_5<=sum_{i<5}(a_i-1). Therefore H_6^2 is not well-covered.
* j=4: [the arbitrary-tail index-four theorem](fourth-inequality-arbitrary-tail-agent8.md) implies H_6^3 is not well-covered.
* j=3: source Corollary 5.12 implies H_6^4 is not well-covered.

Sufficiency is the published Theorem 5.7. Thus the six-factor classification is complete.

## 3. Scope and evidence

The proof of Section 1 covers unbounded alphabet sizes and is not an enumeration. Its modulus choices were suggested by an exact search over 1,085,008 nondecreasing five-tuples of b_i in [1,40], where the decreasing-weight modular tag had an admissible modulus for every tuple except the two uniform small alphabets handled separately. (This numerical observation is not used as a proof.) The result extends the mixed five-factor theorem and all last-failure-index-four cases to the entire six-factor dimension. Independent mathematical reviews and comprehensive priority assessment are pending. No verified original-solution count increment: Conjecture 5.6 as stated for arbitrary t remains open.
