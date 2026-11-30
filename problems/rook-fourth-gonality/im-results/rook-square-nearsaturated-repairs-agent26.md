# Near-saturated suffix repair and six more exact square rook ranks

**Agent 26, 2026-11-30. Candidate exact theorem; independent review pending.** Extends the [exact row envelope](rook-square-exact-row-envelope-agent26.md) and [nineteen fixed ranks](rook-square-higher-fixed-ranks-agent26.md). The new structural lemma handles nonoptimal as well as optimal anomalies, though the six proofs below use optimal ones. No distinct original-problem count increment.

For every n>=16:

| r | gon_r(K_n square K_n) |
|---|---|
| 24 | 4n^2-2n-1 |
| 27 | 4n^2-n-2 |
| 31 | 4n^2-3 |
| 42 | 5n^2-2n-2 |
| 46 | 5n^2-n-3 |
| 51 | 5n^2-4 |

Together with the previous results this determines 25 additional ranks beyond the first fifteen. The formulas for widths <=15 are already supplied by their full rank-degree theorem and reflection.

## 1. General near-saturated suffix lemma

In the exact row-envelope notation take 0<=E<2n, and a normalized admissible row with F(T)>F_bal(T). Let L=U_E(b,T)-F(T)>=0 be its loss relative to the exact local optimum. Then there is a sorted suffix X of size s containing at least j positive weights, for some j>=2, such that

    s<2(j-e_j),    S_X+E<2n(L+1),                    (1)

where e_j=(b-n+j)_+ and S_X=(2n-1)s(n-s)+2sb-2n sum_X a is its unweighted scaled tail slack. In particular every optimal anomalous row in an unweighted electrical minimizer has a positive-bearing short suffix with 0<=S_X<2n.

Proof: let k be the number of positive weights. Put W_i=P_i+binom(i,2) for the top-i residual prefix. Since F exceeds the balanced score, W_k>e_k. Also W_k>=c_k-L by the exact value formula. While the largest negative residual in the selected prefix is >=i-1, remove it; the envelope proof gives W_(i-1)>=W_i. At the final index j, every selected negative residual is <=j-2. By convexity of the pre-floor c(x) on [0,k], c_j<=c_k (c_k>=W_k>0 and c_0=0). Consequently W_j>e_j and W_j>=c_j-L. All selected positions still have positive weights; j>=2 because e_1=0 and any positive u would require the tail case, but for E>n a prefix violation at j=1 is possible. In that case the same conclusion (1) holds with j=1; the assertion j>=2 is for E<=n, in particular E=0.

Start the suffix at the earliest selected position. The block argument gives

    sum_X a >= s(n-s)+s-j+W_j.

Hence W_j<=H_E(s), with H_E(s)=j-s+sb/n-s(n-s)/(2n)+E/(2n). Using b<=n-j+e_j,

    W_j<=e_j+(n-s)(j-e_j-s/2)/n+E/(2n).

Since W_j>=e_j+1 and E<2n, s<2(j-e_j). Moreover H_E is convex on [j,n] and H_E(n)<e_j+1<=W_j; hence H_E(s)<=H_E(j). The slack satisfies

    S_X+E <= 2n(H_E(s)-W_j)
           <= 2n(H_E(j)-c_j+L) < 2n(L+1).

This proves (1). For j=1 and E>n the argument uses the one-block case without any nonnegativity assumption on the selected negative residual.

## 2. Coupled modified-receiver bound

In the unweighted row-centered electrical minimizer, let X be a donor suffix of size s and slack S=S_X<2n, and H any other row with normalized sum b_H and parameter T_H. For every size-t subset Y of H, electrical minimality for firing X union Y gives

    S_X+S_Y >= 2n|X intersect Y|-2st,

where the intersection denotes common columns. Rearranging, the modified receiver row a_H+1_X satisfies all tail bounds with sum b_H+s and additive slack S. Normalize its sum modulo n, shifting T_H by the same integer. Choose the tie order in H with matched entries last within each equal-value group. Increasing matched entries by one then preserves sorted order (possibly creating new ties), and its cost increases by exactly I, the number of matched cells whose old residual weight is nonnegative. Thus

    I <= U_S(w_H+s)-F_H(T_H).                         (2)

This requires the enlarged exact envelope up to E<2n, not the old E<=n restriction. Moving X after the whole receiver reverses only their s matching edges. The donor score drops by its number of positive weights in X, at least j; the receiver increase is I. If (2) is <j, there is a strict order repair. If H is constant with parameter T_H>=0, its n-T_H-1 strictly negative slots may instead be assigned first to matched columns, so I<=max(0,s-(n-T_H-1)). With s<2j this is <j whenever n>j+T_H.

## 3. Uniform finite partition certificate

Use the exact inverse thresholds and affine polynomial argument of [the preceding fixed-rank proof](rook-square-higher-fixed-ranks-agent26.md). The [new checker](rook-square-nearsaturated-repairs-agent26.py) verifies 24,608 strict symbolic partitions and 730,067 finite-width checks. The only possible truncated partitions of r+1 are:

| r | k,s,h in d=kn^2-sn-h | exceptional partitions |
|---|---|---|
|24|4,2,2|(12,8,4,1)|
|27|4,1,3|(12,9,5,2)|
|31|4,0,4|(12,10,6,3,1)|
|42|5,2,3|(17,13,8,4,1); (15,12,9,5,2)|
|46|5,1,4|(17,14,9,5,2); (15,12,10,6,3,1)|
|51|5,0,5|(17,15,10,6,3,1)|

These are necessary patterns, not divisor constructions. The matching gonality upper bounds are the same balanced uniform lifts of base degree kn-s with h-1 chips removed.

The thresholds for costs 12 and 17 are ceil(39n/10-5/2) and ceil(29n/6-3), respectively, for n>=16. For all other scores in these partitions, their balanced thresholds suffice except cost 4, whose actual threshold is ceil(11n/6-3/2); the weaker latter does not affect the decisive plateau below. In each partition let the highest anomalous row be A. The sorted residual patterns are forced as follows (negative trailing residuals omitted):

| r, pattern | positive residual parameters w* | donor A |
|---|---|---|
|24| (w_A,3n-2,2n-2,n-2) | T=4, b<=n-4 |
|27| (w_A,3n-1,2n-1,n-1) | T=4, b<=n-4 |
|31| (w_A,3n,2n,n,0) | T=4, b<=n-4 |
|42 first | (w_A,4n-2,3n-2,2n-2,n-2) | T=5, b<=n-5 |
|46 first | (w_A,4n-1,3n-1,2n-1,n-1) | T=5, b<=n-5 |
|51| (w_A,4n,3n,2n,n,0) | T=5, b<=n-5 |
|42 second | (4n+b_1,w_A,3n-1,2n-1,n-1) | T=4, b<=n-5 |
|46 second | (4n+b_1,w_A,3n,2n,n,0) | T=4, b<=n-4 |

Here w_A has its stated cost-12 or cost-17 threshold as lower bound, and b_1>=0. For clarity, this table follows from the following degree argument, not an extra computational hypothesis. Put z_i=w_i^*+n(i-1). In each first-pattern row of the table, z_2 is at least the plateau value P=kn-s (the s in the degree formula). All later z_i are >=P. Thus w_A=z_1<=d-(n-1)P=kn-s-h, which equals kn-k for these cases. The surplus beyond z_1+(n-1)P is at most n/10-3/2 for k=4 and n/6-2 for k=5, using the donor thresholds. Increasing any z_i among the displayed later active entries above P raises at least n-5 terms by one, too much. An additional active row would similarly force z beyond P (by at least one), too much. Hence the displayed parameters follow.

For the two second patterns the third z is at least P=5n-1 (r42) or 5n (r46); the first z is >=4n and the second is w_A+n. The surplus beyond 4n+(w_A+n)+(n-2)P is at most n/10-5/2 (r42) or n/10-3/2 (r46), forcing every displayed z_i for i>=3 to equal P and excluding additional active rows. Also b_1 is bounded by the same surplus, and w_A<=4n-5 (r42) or 4n-4 (r46).

The exact envelope shows that all actual row costs are bounded above by their listed partition scores, including U(4n+b_1)=15 in the second patterns. Indeed b_1<n/10 gives zero extra and zero tent gain at T=5, n>=16. At T=4 with b<=n-4, F_bal<=11 and the tent gives U<=12 (if q=1 the gain is at most one; if q<=0 at most two). At T=5 with b<=n-5, F_bal<=16, and U<=17 by the same argument (q=1 gain at most one; q<=0 at most two). The plateau rows have their exact balanced scores from the tent. Consequently all actual costs must equal the listed scores if rank+1>r.

## 4. Donor shapes and repair

A cost-12 donor has T=4,b<=n-4. Its positive count is exactly five: for k<=4 the prefix formula gives score at most 11 (at k=4, c_4<=1); at k>=6 the quadratic branch is decreasing and H_0(6)<12, and the balanced branch is <=11. Thus W_5=2=c_5, and all selected negative residuals are <=3. Lemma (1) applies without removal: s_X<10, S_X<2n and at least five donor weights are positive.

A cost-17 donor has T=5,b<=n-5. Its positive count j is 5,6 or7: the k<=4 bound is <=15 and H_0(8)<17 with decreasing quadratic thereafter. Count 5 requires n>=25 (c_5<=floor(5/2-25/(2n))); count 7 requires n>=21 (c_7<=floor(7/2-21/(2n))). For j>=6 no removal is possible since all selected negative residuals are <=4. At j=5, W_5=2 while W_4<=1, excluding removal. Thus lemma (1) applies with this j, giving s_X<2j, S_X<2n.

The successor of A in the cyclic block order must have w_H>=w_A-n. In every first pattern it is the first displayed plateau row (all others are below the descent bound). In a second pattern A can be followed by the high row 4n+b_1 or the first plateau row. At r42 the high row cannot descend to the plateau 3n-1; it would have to be followed by A, forming a forbidden two-cycle. Thus A is followed by 3n-1. At r46, if A is followed by the high row, that high row must then descend to 3n, forcing b_1=0. Therefore at r46 A is followed by a constant-remainder-zero row of T=4 or5. The cyclic order can be rotated by whole-row firing to place the chosen pair consecutively.

Whenever the receiver has b=0 it is constant by the [zero-remainder rigidity lemma](rook-square-higher-fixed-ranks-agent26.md#4-rank-16-one-repair-for-all-n16) (actual score tri(T_H), T_H<=5). Since n>=16>j+T_H, (1) gives a strict repair. This covers r31, r51 and the second r46 pattern.

For cost-12 donors with receiver T_H=3 and b_H=n-a (a=1 or2), its modified remainder after adding the suffix is b'=s_X-a<=8 and parameter 4. The balanced score is 10 since n>=16. The exact tent numerator for the modified row is at most 5(21-n)+S_X<4n, so U_S<=11. The receiver's original score is >=8, hence I<=3<5. This covers r24,27 and the second r42 pattern.

For cost-17 donors the nonconstant receiver has T_H=4 and b_H=n-a (a=1 or2), score 13 or14. The modified parameter is 5 and b'=s_X-a. If j=5, n>=25 and b'<=8, so the balanced score is 15 and the tent numerator without S is nonpositive; U_S=15. If j=6, n>=16,b'<=10; if j=7,n>=21,b'<=12. In both cases the balanced score is 15 (b'+6<=n), and the tent gain is at most 3 because 6(n-6)/(2n)+S/(2n)<4. Therefore U_S<=18. By (2), I<=2 if j=5, and I<=5<j otherwise. This covers the first r42 and first r46 patterns.

In every exceptional case one modified vertex order reduces the cost strictly, from r+1 to at most r. Its rank-minus-one order divisor implies rank(D)<r at the degree one below the proposed gonality. The uniform lift lower constructions prove the matching upper bounds. The stated six ranks follow.

## 5. Remaining work

The short-suffix lemma replaces profile-by-profile value maximization by explicit near-saturation and makes many fixed-rank repairs analytic. A nonoptimal anomalous donor has S+E<2n(L+1), which may exceed the current exact envelope range; for that case a larger-slack theorem or multi-row repair is still needed. Arbitrary interior square ranks and the full sequence at n>=16 remain open. No independent review or novelty promotion is claimed.
