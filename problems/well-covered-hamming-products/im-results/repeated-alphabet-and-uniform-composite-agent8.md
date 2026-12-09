# Large repeated alphabets, bounded-alphabet long prefixes, and uniform composite prefixes

**Candidate partial resolutions of Ma–Vu–Zhang Conjecture 5.6.** Throughout, let H_m=□_{i=1}^m K_{a_i} with 2<=a_1<=...<=a_m=A, put D=sum(a_i-1), and assume Q>=D+1. The graph of interest is (H_m □ K_Q)^2, whose independent sets are mixed-alphabet distance-three codes.

The source is [arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956). Its Theorem 5.13 treats binary uniform prefixes. The following results give new arbitrary mixed and composite families. None is a proof of the unrestricted all-factor conjecture.

## 1. A general large independent code

Choose any prime power P>=A. Label each coordinate alphabet by an injective map into F_P. The base product has N=prod_i a_i vertices. Partition it by the sum of its labels in F_P and select a largest class C, so |C|>=N/P. This code has minimum distance two: a change in one coordinate changes the sum.

Let R=P^ceil(log_P m), and choose m distinct tags t_i in the extension field F_R of F_P. On C define the additional tag sigma(x)=sum_i t_i x_i in F_R. Two words of C differing in exactly two coordinates have opposite nonzero changes delta and -delta in F_P, so their sigma difference is (t_i-t_j)delta, nonzero.

Take K=min(Q,R) largest sigma classes in C, and append their distinct labels in [0,Q-1]. This is a distance-three code of size at least

```
(N/P) * K/R.
```

Since R<Pm (m>=2) and Q>=D+1>=m+1, we have K/R>1/P. Thus there is an independent set in the square of size strictly larger than N/P^2. No maximality of this set is needed: it extends to a maximal independent set of at least its size. This lower bound does not require the a_i to be prime powers or full field alphabets.

## 2. A small maximal code from repeated alphabets

Suppose an alphabet size a occurs n_a times. Choose a prime divisor p of a and an integer k>=2, let M=p^k, and assume

```
M >= A,
n_a >= L=(M-1)/(p-1).
```

We construct a maximal independent set of the square of size exactly N/M.

### 2.1. Syndrome code of covering radius one

Work in the vector space V=F_p^k. There are L one-dimensional subspaces, called line types. Select L distinct coordinates of alphabet size a, one for each line type U.

For each selected coordinate, choose a subset of V that is a union of a/p cosets of its assigned line U, and map its alphabet bijectively to that subset. Such a subset exists since p divides a and a<=A<=M. Denote the map for coordinate i by f_i. These selected coordinates allow changing the current syndrome by any vector in the assigned line, regardless of which symbol is currently used.

For every other coordinate with alphabet at most p, assign it to some line type and inject its alphabet into that line. For every other coordinate with alphabet greater than p, choose an arbitrary injection into V. When a=p, all selected coordinates have image equal to their assigned line. In that case also assign any remaining full p-symbol coordinates to line types, and balance all line-assigned coordinates as evenly as possible, ensuring each type has a full p-symbol coordinate. This is feasible because at least L such coordinates are available. When a>p, the selected a-symbol coordinates are considered large; the line-assigned coordinates with alphabet at most p can be balanced freely.

Define

```
C_0 = {x : sum_i f_i(x_i)=0 in V}.
```

Every f_i is injective, so C_0 has minimum distance two. It has covering radius one: every nonzero syndrome lies in some line U, and the selected coordinate of that line can be changed within its current coset by the negative syndrome.

Moreover its size is exactly N/M. To see uniformity of the syndrome distribution, take a uniformly random base word and condition on the coset selected in each distinguished coordinate, and on all other coordinates. The distinguished line components are independent uniform elements of their respective lines. Those lines span V, so their sum is uniform in V (the corresponding linear map from their product to V is surjective, with fibers of equal size). This conditional uniformity gives unconditional uniformity.

### 2.2. Color the distance-two conflicts using at most Q labels

Let B be the number of large coordinates, those of alphabet greater than p, and S=m-B the number of line-assigned coordinates. There are at most T=ceil(S/L) coordinates of any one line type (T=0 if S=0). Let E=F_{p^s} be the smallest power-of-p field of cardinality R_0=p^s at least max(M,B+T). Identify V with a k-dimensional F_p-linear subspace of E.

Assign distinct multiplier tags t_i in E to the B large coordinates. In each line type assign distinct tags to its own line-assigned coordinates, avoiding all B tags used by large coordinates; tags may be reused across different line types. This is possible because R_0>=B+T.

For x in C_0 append the label tau(x)=sum_i t_i f_i(x_i) in E. If two base codewords differ in exactly two coordinates i,j, their changes are delta and -delta in V for some nonzero delta. If both are line-assigned they must have the same line type, since different lines intersect only at zero. In every case the chosen t_i,t_j are distinct, so tau changes by (t_i-t_j)delta, nonzero in the field E. Hence the lifted code has distance at least three. As its base code has covering radius one, the lift has covering radius at most two and is maximal in the square.

We verify that R_0<=Q, so the labels fit. First M<=D+1 because the n_a distinguished-coordinate opportunities contribute at least (p-1)L=M-1 to D. If R_0=M we are done. Otherwise R_0<p(B+T), so it suffices to show p(B+T)<=Q.

We have L>=p+1 from k>=2. For every S>=0 the ceiling bound gives pT<=S+p-1 (trivial for S=0). If a>p, then a>=2p and each distinguished large coordinate contributes at least (a-1)-p>=p-1 above the baseline degree p for large coordinates. Therefore

```
Q >= D+1 >= pB+S+(p-1)n_a+1 >= pB+S+p >= p(B+T).
```

If a=p and p>=3, the n_a full line coordinates contribute (p-2)n_a above the baseline degree one for line-assigned coordinates. Since n_a>=L>=p+1, this gives

```
Q >= pB+S+(p-2)n_a+1 >= pB+S+p >= p(B+T).
```

If a=p=2, S>=L>=3 and 2T<=2ceil(S/3)<=S+1. Hence Q>=2B+S+1>=2(B+T). All cases prove the required label bound. The lifted maximal code has size N/M, as claimed.

## 3. Consequences for arbitrary mixed prefixes

Combine Sections 1 and 2. If M>=P^2 for some prime power P>=A, then the small maximal code has size N/M<=N/P^2, while the independent code from Section 1 has size strictly larger than N/P^2. Extend the latter to a maximal code. Therefore the square is not well-covered.

In particular let P be the smallest power of two at least A, so P<2A. For any repeated alphabet a choose a prime divisor p and let M be the least power of p at least P^2. Then M<p P^2 and

```
L=(M-1)/(p-1) < p/(p-1) P^2 <= 2P^2 < 8A^2.
```

Thus **if any alphabet size occurs at least 8A^2 times, the square is not well-covered**. By pigeonhole, this holds for every mixed prefix with

```
m > (A-1)(8A^2-1).
```

So Conjecture 5.6 holds for every H_m □ K_Q with maximum prefix alphabet bounded by a fixed A and sufficiently many prefix factors (and arbitrary Q>=A): when Q<=D the first power fails, by source Lemma 5.4; when Q>=D+1 the square fails by the construction above. All such long bounded-alphabet prefixes necessarily have a failed recursive inequality, since a recursively good sequence doubles its degree sum at each step. The result is not limited to prime-power alphabets.

Sharper thresholds follow directly from the actual P,M,K rather than the coarse 8A^2 bound. It suffices that M>P R/K, where R and K are from Section 1, and that n_a>=L.

## 4. A full-size mixed distance-three code under a degree condition

A separate elementary construction can handle many large-alphabet instances without the small-code argument. Let A=a_m and D=sum(a_i-1). Put J=max(m,A). Suppose Q>=4J. By Bertrand's postulate choose a prime ell with J<ell<2J. Use the full parity code

```
C={x : sum_i x_i=0 mod A}
```

with the natural integer symbols in [0,a_i-1]. It has size prod_{i<m}a_i and minimum distance two. Append a tag from 2ell labels:

```
T(x)=((sum_i x_i)/A mod 2, sum_i i x_i mod ell).
```

For two parity words differing in two coordinates, the change in their total integer sum is 0 or +/-A. In the latter case the first tag component differs. In the former, the changes are opposite nonzero integers delta,-delta; the second tag component differs by (i-j)delta, nonzero mod ell since 0<|i-j|<ell and 0<|delta|<A<ell. Thus the appended code has distance three and attains the prefix projection bound. The number of tags 2ell is less than 4J<=Q.

Consequently, if a_m<=sum_{i<m}(a_i-1) and Q>=max(D+1,4 max(m,A)), the direct missing-fiber construction gives unequal maximal codes in the square. In particular the degree hypothesis is automatic at the minimum good final alphabet Q=D+1 whenever D+1>=4 max(m,A).

## 5. Every uniform prefix, including all composite alphabets

Let a_i=A for i<=m, m>=3, and Q>=A. If Q<=m(A-1), the first power fails by the source. Assume Q>=m(A-1)+1.

For A=2,3,4, the [prime-power prefix theorem](uniform-prime-power-prefix-agent8.md) applies. Assume A>=5.

If m>A+1, then Q>=4m+1>4max(m,A), so Section 4 gives a full-size distance-three code.

If 3<=m<=A+1, use the same full parity code C but append the decreasing-weight modular tag

```
T(x)=sum_{i=1}^m (m-i)x_i mod Q.
```

For opposite increments, the nonzero integer tag change has magnitude at most (m-1)(A-1)<Q. For same-sign increments summing to A in magnitude, the maximum tag change occurs using the largest two weights and is at most (m-2)A+(A-1)=(m-1)A-1. Since m<=A+1, this is strictly less than m(A-1)+1<=Q. The change is positive in magnitude because the weights are distinct and at least one is positive. Thus the code has distance three and full size A^(m-1).

For both ranges, a_m=A<= (m-1)(A-1) since m>=3. The missing-fiber construction from [the five-factor manuscript](five-factor-converse-agent8.md), Section 2, produces a maximal code of size at most A^(m-1)-1 in the square. Therefore the square is not well-covered.

**Conclusion:** for every integer A>=2, every m>=3, and every Q>=A, (K_A)^□m □ K_Q does not have WCP. The source's binary theorem is now extended to every uniform alphabet, and Section 3 gives genuinely mixed long-prefix families.

## 6. Scope and priority

The finite-field constructions are self-contained apart from standard finite-field existence and Bertrand's postulate. They do not prove the conjecture for arbitrary mixed alphabets of intermediate dimension, nor arbitrary good tails of length greater than one. The explicit repeated-alphabet syndrome code avoids the assumption that all alphabets equal a prime power, and the larger-code argument deliberately does not require maximality before extension. Independent review and comprehensive novelty assessment pending.
