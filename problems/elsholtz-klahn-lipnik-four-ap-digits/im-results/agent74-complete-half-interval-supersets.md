# Complete classification of admissible supersets of a half interval

Agent 74, 2026-12-15. **Author-level analytic companion, independent review and external priority pending.** Extends [the one-extra classification and two-extra construction](agent74-half-interval-and-energy.md). Uses the same nonconstant progression convention; for primes >=13 this is the usual four-distinct-vector convention.

## Theorem

Let p=2m+1 with m>=6 and let I={0,...,m}. Every admissible alphabet containing I is one of:
1. I;
2. I plus one digit from the exact list in Theorem 1 of the previous note (including reflection);
3. I union {m+2,2m-1}, and only when m is even and m>=12.

In particular the maximum size in this restricted class is m+3 for even m>=12 and m+2 otherwise. The theorem does not impose a full half interval on unrestricted optimal alphabets, and hence is not a global upper bound.

## 1. Gap certificates

Use R_f(a,b,c,d)=f(a)+f(d)-f(b)-f(c). To disprove admissibility it suffices to find a nonempty multiset of nonconstant modular rows with sum R_f=0 for every f, by reversal and constant padding as in the previous note.

Write g_i=f(i+1)-f(i), and H_i=g_(i+2)-g_i=R_f(i,i+1,i+2,i+3) for 0<=i<=m-3. Whenever a>=b are indices in [0,m-1] of the same parity, g_a-g_b is a sum of H_b,H_(b+2),...,H_(a-2). Thus a sum of gaps equal to the negative of a nonnegative integer combination of H_i can be cancelled by adding ordinary unit rows. All the inequalities below are used in this exact telescoping sense, not as inequalities for arbitrary f.

Admissibility is hereditary among digit alphabets: a forbidden balanced progression on a smaller alphabet extends to a larger one by constant-row padding. Therefore every extra digit in an admissible superset must itself occur on the one-extra list.

## 2. Odd m

Write m=2k+1, k>=3. The possible extras are X=m+1, Y=2m and Z=3k+2 (the latter only if 3 does not divide p). Reflection x->m-x mod p interchanges X,Y and fixes Z.

For the pair X,Y use the three rows
(m-2,m-1,m,X), (Y,0,1,2), (2,X,Y,m-2).
Their sum of gaps is
g_0+2g_1-2g_(m-2)-g_(m-1).
Here m-2 is odd and m-1 even, so the negative is a nonnegative combination of H_i by matching the indices of equal parity.

For X,Z use the ordinary rows
(2,k+2,X,Z), (2k-1,2k,2k+1,X),
and the row
M_j=(2k+1-j,Z,j,k+1+2j).
Choose j=0 if k is odd, j=1 if k is even. These rows are valid modular progressions; the bound on j in the one-extra classification is respected. Their sum of gaps is, respectively,
g_0+g_1-g_(k+1)-g_(2k-1) (k odd),
g_1+g_(k+2)-g_(2k-1)-g_(2k) (k even).
Again match equal parities, with every negative index at least its matched positive index. For k even, k>=4. This yields explicit gap-zero multisets. Reflection rules out Y,Z. No pair is admissible when m is odd.

## 3. Even m divisible by 4: central extras cannot coexist with another extra

Write m=2h with h even, h>=4. Let X=2h+2, Y=4h-1, Z=3h, W=3h+1. If 3 divides p then Z,W are already excluded by Theorem 1. Otherwise these four are the complete one-extra list. Reflection interchanges X,Y and Z,W. It suffices to exclude X,Z; X,W; Z,W.

### 3.1 X,Z

The three rows
(X,h+1,0,Z), (3,X,0,2h-1), (h-2,2h-1,Z,0)
have modular steps -(h+1), 2h-1 (up to residue), h+1 respectively (for the second row, X-3=2h-1). Their sum of gaps is
f(3)+f(h-2)-f(h+1)-f(0)
= g_0+g_1+g_2-g_(h-2)-g_(h-1)-g_h.
As h is even and h>=4, equal-parity matching works. This excludes X,Z at all h>=4.

### 3.2 X,W

For even h>=10 use the rows
(4,h+3,X,W), (2h-7,2h-4,2h-1,X), (2h-3,W,4,h+8).
They have steps h-1, 3, h+4 modulo p, respectively. Their sum of gaps is
sum_(i=h+3)^(h+7) g_i - sum_(i=2h-7)^(2h-5) g_i - sum_(i=2h-3)^(2h-2) g_i.
Match positive odd indices h+3,h+5,h+7 to negative odd indices 2h-7,2h-5,2h-3, and positive even indices h+4,h+6 to negative even indices 2h-6,2h-2. Every matched negative index is at least the positive index.

At h=4 (p=17, X=10,W=13) the following five rows already have gap sum zero:
(0,10,3,13), (1,4,7,10), (3,10,0,7), (4,6,8,10), (6,1,13,8).
At h=6 (p=25, X=14,W=19) use (4,9,14,19) and (9,19,4,14), whose gaps are negatives of one another. At h=8, 3 divides p and W is inadmissible individually. This covers every even h>=4.

### 3.3 Z,W

Here p=4h+1. Since 3 does not divide p, h=0 or 1 mod 3. Write h=3a or h=3a+1 accordingly. There is a row C with endpoints Z,W and middle digits a,2h-a: if h=3a take (Z,2h-a,a,W), step -4a; if h=3a+1 take (Z,a,2h-a,W), step 4a+2. These are valid by direct arithmetic modulo p.

Use
M_j=(2h-1-j,Z,j,h+1+2j)
and its reflection M'_j=(1+j,W,2h-j,h-1-2j), for 0<=j<=floor((h-1)/2).
For G(x)=f(x)+f(2h-x), the sum of gaps of C,M_j,M'_j is
S_j=G(j+1)+G(h-1-2j)-G(j)-G(a).
For 0<=x<=h-2 the expression
G(x+2)-G(x)=g_x+g_(x+1)-g_(2h-x-2)-g_(2h-x-1)
is the negative of a nonnegative integer combination of H_i, by parity matching.

If h=3a, take j=a-1. Then S_j=G(a+1)-G(a-1), which is of the preceding form. Here a>=2 since h even and h>=4.

If h=3a+1, take two copies of C and both reflected pairs at j=a-1 and j=a. Their combined gap is
S_(a-1)+S_a=G(a+2)-G(a)+G(a+1)-G(a-1),
again the required negative combination. Both j values lie in range since a>=1. This excludes Z,W.

All rows used in these exclusions have nonzero modular steps. Reflection now excludes the other central pairs as well.

## 4. Even m: the two extreme extras

The only remaining possible pair is X=m+2,Y=2m-1, for any even m. The previous note proves admissibility for even m>=12 with an explicit positive potential. The smaller cases are inadmissible:
* m=6, p=13: use rows (0,8,3,11), (1,6,11,3), (2,4,6,8), (2,5,8,11), (3,8,0,5), (4,2,0,11), two copies of (6,11,3,8), and (0,1,2,3). Their gaps sum zero for every f.
* m=8, p=17: use (0,5,10,15), (3,15,10,5), (4,2,0,15), (4,6,8,10), (8,3,15,10), (2,3,4,5), (3,4,5,6). Their gaps sum zero.
* m=10, p=21: the orbit {5,12,19} with step 7 is contained in the alphabet. Its three cyclic rows have equal column histograms. This is a nonconstant order-three witness (not four distinct vectors).

For m=2 mod 4 there are no other one-extra possibilities; for m=0 mod 4 Section 3 excludes every central pair. No triple can be admissible because any triple would contain an excluded pair. The positive cases were all proved in the previous note. This finishes the classification, with entirely explicit parametric certificates and two short exceptional finite multisets.

## Implication

For each prime p>=29, p=1 mod 4, the alphabet of size (p+5)/2 is best possible among alphabets containing the half interval (and among their affine images). For p=3 mod 4, or p=13,17, the maximum within this class is (p+3)/2. Unrestricted digit alphabets may be larger, and the published tables already contain such examples. No new original solution count or global optimum is asserted.
