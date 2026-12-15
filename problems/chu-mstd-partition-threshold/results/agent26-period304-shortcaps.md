# Short explicit boundary caps for the period-304 MSTD tiling

**Theorem (Agent26).** For every integer k>=2, the interval MSTD threshold satisfies
`8k <= R(k) <= 8k + 13392`.
This replaces the constant 129944 in the [original period-304 proof](agent26-period304-threshold.md), not its tiling or the prior qualitative bounded-gap theorems. This is a quantitative companion, not an additional original-problem count; independent review and external priority remain open.

## Exact finite certificates

Use the original period-304 parameters, fringe F, m=1890, FL={1889-f:f in F}, and FR=[0,m-1] minus F. Let U={0,1,2,5,9,10,11,12,14,15,16,21,24,25}.

For each pair below let X=R union [m,N-1], A={x in X: floor(x/D) in W}, and C=X minus A.

| R | D | N | W |
|---|---:|---:|---|
| FL |507|13182|U|
| FR |79|2054|25-U|

Exact cardinalities:

| Cap | Class | size | sums | signed differences | excess |
|---|---|---:|---:|---:|---:|
|Left|A|5922|25353|25347|6|
|Left|C|5965|21292|21291|1|
|Right|A|795|3958|3947|11|
|Right|C|664|3306|3305|1|

The [exact replay using the original pinned period](../sims/period304_shortcaps_agent26.py) computes every sum and every nonnegative difference by OR of shifts of the integer membership mask. A nonnegative difference bit d occurs iff x+d belongs to the class for some x in the class; thus the signed count is twice the nonnegative count minus one. The four classes are all nonempty and MSTD, and each pair exactly partitions its cap. No floating-point arithmetic, random search coverage, or optimality assumption enters the proof. Only the four explicit positive certificates are used.

## Uniform exact number of classes

Let QL=13182, QR=2054, J=QL-m=11292. For k>=272 set L=floor((k-6)/38), u=k-38L-4. Then L>=7 and 2<=u<=39. Translate the 38L period tiles by J. Their union is J+(([0,304L-1] minus F) union (304L+F)); this follows residue by residue from the exact period certificate and L>=max q_r=7.

The leftover left cap [0,J-1] union (J+F) reflects about J+m-1 to FL union [m,QL-1], and thus has exactly two MSTD classes. In the right cap use FR union [m,QR-1] translated by J+304L, giving two more MSTD classes. What remains is the consecutive tail from J+304L+QR to n-1. It is disjoint from all earlier classes since 304L>=m and QR>=m. Using R(2)=20 and the reviewed R(3)=30, partition every tail of length at least 10u into exactly u MSTD classes: express u as a sum of twos and threes, take the indicated consecutive blocks, and allocate any surplus to one of them.

The result has 38L+4+u=k classes. The sufficient length is
`n >= J+304L+QR+10u = 8k+J+QR-32+2u <= 8k+13392`.
For 2<=k<=271, R(k)<=10k<=8k+542 suffices. The classical eight-element minimum for an MSTD set gives the lower bound. Unlike the earlier proof there is no need to add a separate 20-point interval to the left cap.

The strict Lean proof of period coverage and affine MSTD preservation is unchanged. The four cap cardinalities and this assembly are exact computational and elementary symbolic proofs respectively, not yet a full Lean formalization.
