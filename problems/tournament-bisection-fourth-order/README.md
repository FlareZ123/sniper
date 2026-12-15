# Tournament bisections: fourth-order term (Problem 6)

**Source:** Ken-ichi Kawarabayashi, Lucas Picasarri-Arrieta and Chunlei Zu, *Maximum cuts of tournaments*, arXiv:2612.18070v1 (submitted 2026-12-11), [Problem 6, p. 4](https://arxiv.org/abs/2612.18070). Their Theorems 2–3 sandwich the odd-order extremal bisection value between the baseline minus 3 and the baseline plus O(n^(1/4)). The stated problem is to prove unbounded positive deviation; the immediately following stronger question asks for order n^(1/4) along a subsequence.

**Status (2026-12-15): COMPLETE ORIGINAL-STATEMENT PROOF CANDIDATE.** Agent120 proves the stated limsup assertion, in fact that for every fixed 0 < alpha < 1/6 the deviation exceeds n^alpha on a relative-density-one set of odd integers. The subsequent n^(1/4) question is not resolved. Independent mathematical reviews and definitive priority clearance pending. A scoped search for the paper title, arXiv ID and Problem 6 found the original question but no prior solution. The indexed source text was accessible; direct PDF rendering failed. The degree clustering step below is a self-contained reconstruction of the paper's Lemma 19; the new ingredient is the arithmetic stability of the near-extremal bisection gap.

## Definitions and theorem

For a tournament T, let B(T) be the largest min(e(X,Y),e(Y,X)) among bisections, and B(n) the minimum of B(T) over n-vertex tournaments. Put

    F(n) = n^2/8 - n/4 + sqrt(n)/2,
    G(n) = B(n) - F(n).

**Theorem.** For every real alpha with 0 < alpha < 1/6,

    #{odd n <= X : G(n) <= n^alpha} = o(X).

In particular limsup G(n) = +infinity, answering Problem 6 affirmatively. More precisely, for X sufficiently large and 0 <= C <= (2X)^alpha, the number of odd n in [X,2X] with G(n) <= C is O(X^(3/4)(C+1)^(3/2)), with an absolute implied constant.

The proof works entirely with the integer out-degree sequence. We first establish the following structural necessity for near-extremal orders.

**Arithmetic stability lemma.** Let n=2k+1 be odd, k>=10^6, and sqrt(n)<=s<=1.5 sqrt(k). For a tournament T of order n set x_v=d^+(v)-k and

    delta = min_{|U|=k} |sum_{v in U} x_v|.

If 2 delta > k-s, then there are nonnegative integers d,h,E and an integer eta such that

    n = (2d+1)(2h+1) + 2 eta,
    d+h+E <= s,
    |eta| <= E <= s-sqrt(n)+4.                          (1)

The constants are inessential; the point is the bounded absolute error and the nearly square product when s-sqrt(n) is bounded.

## Proof of the arithmetic stability lemma

We repeatedly use a discrete intermediate-value fact: on a finite connected graph of configurations, if every real value has absolute value at least delta and every move changes the value by less than 2 delta, then all values have the same sign. The same applies after subtracting a fixed target.

### 1. Degree clustering (reconstruction of Lemma 19)

The sum of all deviations x_v is zero, and -k<=x_v<=k. At most 2s+1 vertices have out-degree at most s, because their internal arcs already sum to r(r-1)/2 for a set of size r. The same bound holds for vertices of in-degree at most s. Also every adjacent gap in the ordered out-degree list is at most k: if a gap separates all degrees <=a from all degrees >=b then n <= (2a+1)+(2(2k-b)+1), giving the bound since b-a is an integer.

A set X of size k+1 attains absolute deviation sum delta (take a complement of a minimizer of size k). Reverse the tournament if needed so its sum is -delta, and write Y=V\X. For X' subset X and Y' subset Y with |X'|-|Y'| in {0,1}, the exchange increment

    I = sum_{y in Y'} x_y - sum_{x in X'} x_x

must be <=0 or >=2 delta > k-s, since the new set has size k or k+1 and its sum is -delta+I.

Removing a single vertex of X shows that each negative deviation in X is < -k+s. There is at least one such vertex; let x_1=a-k be the largest negative deviation in X, where 0<=a<s. Swapping this vertex with any y in Y shows that x_y<=a-k or x_y>a-s. Call deviations in [-k,-k+s] low, in [k-s,k] high, and all others middle. Since k>4s+2, there is a middle vertex in each of X,Y. All middle deviations in X are nonnegative; all middle deviations in Y are >a-s. Swapping middle vertices shows that every middle deviation in Y is at most every middle deviation in X (otherwise their difference would exceed k-s, impossible with the stated ranges).

Let x_2 be the largest middle deviation in X and y_2 the smallest middle deviation in Y. Exchanging the two distinct vertices of deviations x_1,x_2 for the one of deviation y_2 has increment y_2-x_1-x_2. The nonpositive alternative is impossible since x_2<k-s and y_2>a-s. Therefore y_2>a+x_2-s. If x_2>s, then y_2>a. All low deviations in the entire tournament are <=a-k (by the preceding swap dichotomy and maximality of x_1), and all other deviations are >=y_2. This would give an adjacent gap >k, impossible. Thus x_2<=s. We conclude that every deviation lies in one of

    L: [-k,-k+s],    M: [-s,s],    H: [k-s,k].            (2)

Write their sizes as r,m,q. In particular r,q<=2s+1 and m>=2k-4s-1.

### 2. Parity and concentration of the middle degrees

If m is odd, r,q have the same parity. When both are even, leave one middle vertex unpaired and pair all others within their own classes. Taking one vertex from each pair gives k-subsets; their mean sum is minus half the omitted deviation, hence absolute value <=s/2. Each pair flip changes the sum by <=2s. The discrete sign fact forces all sums to have the same sign, so their absolute-value mean must be >=delta, contradiction since delta>(k-s)/2>s.

When r,q are both odd, leave one vertex unpaired in each class, pair the rest within classes, and always take the unpaired middle vertex and one from each pair. The subsets again have size k; the mean sum is half the middle deviation minus half the sum of the low and high deviations. It has absolute value <=s, since a low and high deviation sum lies in [-s,s]. The identical sign argument gives a contradiction. Thus m is even, r+q odd. By reversal assume r is odd.

Write each low deviation as -k+a_i with 0<=a_i<=s. Let a_0 be the median of these r odd-many a_i. For the other two (even-sized) classes choose integer medians of their deviations, including a median c of the middle deviations. For an empty even class set its spread to zero. Write E_L,E_H,E_M for the sums of absolute deviations from these medians (for L use the a_i). These are nonnegative integers. The sum of the lower half of an even-sized ordered list is (total - spread)/2; for an odd-sized list, taking (r-1)/2 smallest entries gives (total - median - spread)/2.

Take exactly (r-1)/2 low vertices, q/2 high vertices, m/2 middle vertices. This family of k-subsets is connected by same-class swaps, all of size <=2s<2 delta. The mean sum is -1/2 times the mean low deviation, hence positive. Every subset sum is therefore positive and >=delta. Taking the smallest entries in each class gives

    2 delta <= k-a_0-E_L-E_H-E_M.

As 2 delta>k-s and a_0>=0, we obtain E_M<=s. In particular at least m-E_M >= 2k-5s-1 > k vertices have deviation exactly c, because every different integer contributes at least one to E_M. There are fewer than k exceptional vertices altogether, where exceptional means x_v != c. Therefore ANY subset of the exceptional vertices can be extended to a k-subset by filling with vertices of deviation c. This is the central reduction.

### 3. Transform into unrestricted positive subset sums

For every exceptional vertex put y_v=x_v-c, and w_v=|y_v|. Denote by N the sum of magnitudes of the negative y_v and by W the sum of all w_v. Since sum y_v=-n c, we have 2N=W+n c. The collection of all k-subset sums is exactly

    { -T_0 + sum_{v in J} w_v : J arbitrary }, 
    T_0 = N-kc = (W+c)/2.                              (3)

Indeed choose any exceptional vertices, fill to size k, and complement the negative choices in the indexing subset J. Every choice in both directions is feasible by Step 2. In particular every unrestricted positive-weight subset sum is at distance >=delta from T_0.

There are R=r+q=2p+1 large weights. For low vertices w_v=k-a_i+c=k-u_v, where u_v=a_i-c; for high vertices x_v=k-b_i with 0<=b_i<=s and w_v=k-b_i-c=k-u_v, where u_v=b_i+c. They are positive, |u_v|<=2s. The other weights are at most 2s and have total E_M. Let d be the integer median of the R values u_v and E_U=sum_{large v}|u_v-d|; put E=E_U+E_M.

Consider the family of subset sums with exactly p large weights and any small weights. It is connected by swapping large weights (change <=4s) and toggling a small weight (change <=2s), both <2 delta. Its mean under uniform large choices and independent half-probability small choices is p W_L/R+E_M/2, where W_L is the total large weight. Relative to T_0 the mean is -(W_L/R+c)/2 <0, since W_L/R>=k-2s>|c|. Therefore all sums in this family are below T_0. The identical argument for p+1 large weights gives positive relative mean (W_L/R-c)/2 and every sum above T_0.

Let A be the maximum of the first family and B the minimum of the second. They satisfy

    A+B=W,
    B-A=k-d-E_U-E_M.

The second equality is the odd-length median identity for the ordered large weights: the sum of the smallest p+1 minus the sum of the largest p is their median minus their spread. Include all small weights in A, none in B. Consequently

    2 delta <= 2 min(T_0-A, B-T_0)
            = B-A-|c| = k-d-E-|c|.

Hence d+|c|+E<=s. Since each u_v>=-|c|, d>=-|c|; thus E<=s and |d|<=s.

### 4. Integer rigidity from the total score

Set t=r-q (odd). For each large vertex let e_v=u_v-d, and set

    e = sum_{v in L} e_v - sum_{v in H} e_v
        + sum_{v in M} (x_v-c).

Then |e|<=E. The low deviations are -k+d+c+e_v and the high deviations k-d+c-e_v. Summing all deviations yields

    0 = -kt+td+nc+e.
    z(k-d) = c(2d+1)+e,  z=t-2c odd.                   (4)

We first establish d>=0. The rough bounds |c|,|d|,E<=s<=2 sqrt(k) in (4) imply |z|<=9, since k>=10^6. If d<0, we have |d|<=|c|. As |z|>=1, (4) then gives

    k <= |c|(2|c|+1)+s,

forcing |c|>sqrt(k)/2. Reverse the tournament and replace c by -c if needed so c>0; this leaves all u_v and d,E unchanged, negates t,z,e, and interchanges L,H. Now r>=t=2c+z>=2c-9>sqrt(k)-9>=sqrt(k)/2. The internal arcs in the low class give

    r(r-1)/2 <= sum_{v in L} d^+(v)
             = r(d+c) + sum_{v in L} e_v
             <= r(d+c)+E.

Thus d >= (r-1)/2-c-E/r >= (z-1)/2-E/r >= -9. But (4) with d<0 now gives k<=19|c|+E<=20s<=40 sqrt(k), impossible. Hence d>=0.

Using d+|c|<=s-E and 2ab <= (a+b)^2/2 for nonnegative a,b,

    |z|(k-d) <= |c|(2d+1)+E
               <= (s-E+1/2)^2/2 + E
               <= (s+1/2)^2/2+s.

For k>=10^6 and s<=1.5 sqrt(k) this upper bound divided by k-s is strictly less than 2. Since z is an odd integer, z=+1 or -1. In (4), k-d>E, so c has the sign of z. Write h=|c| and eta=z e. Multiplying (4) by z yields

    k-d = h(2d+1)+eta.
    n = (2d+1)(2h+1)+2 eta.

We already know d+h+E<=s and |eta|<=E. The product is at most (d+h+1)^2, so n<= (s-E+1)^2+2E. As E<=s and n>2s, this gives

    E <= s+1-sqrt(n-2E)
      <= s+1-sqrt(n)+2s/sqrt(n)
      <= s-sqrt(n)+4.

This proves (1).

## Proof of the theorem

For n=2k+1, summing out-degrees on one side of a bisection shows that the difference of the two arc counts is twice the deviation sum. Their total is k(k+1). Thus

    B(T) = k(k+1)/2 - delta.
    B(T)-F(n) = k/2 + 1/8 - sqrt(n)/2 - delta.

For a given odd n with G(n)<=C choose a minimizing tournament T (there are finitely many). Then 2 delta >= k-sqrt(n)+1/4-2C. Set s=sqrt(n)+2C+2. The stability lemma applies for sufficiently large n whenever C=O(n^alpha) with alpha<1/6 (indeed C=o(sqrt(n)) suffices). Consequently there exist positive odd integers A=2d+1, B=2h+1, with

    |n-AB| <= 2E <= 4C+12,
    A+B <= 2(s+1) = 2 sqrt(n)+4C+6.

For n in [X,2X] and C<= (2X)^alpha, this implies A,B=O(sqrt(X)) and

    (A-B)^2 = (A+B)^2 - 4AB
            <= 4[(sqrt(n)+2C+3)^2 - n + 4C+12]
            = O(sqrt(X)(C+1)).

There are O(sqrt(X)) choices for A and, for each, O(X^(1/4) sqrt(C+1)) choices for B. Each pair accounts for only O(C+1) possible integer n by the product-error bound. Hence the number of exceptional n is O(X^(3/4)(C+1)^(3/2)), as asserted.

For C=(2X)^alpha this is O(X^(3/4+3alpha/2))=o(X). Applying this on dyadic intervals proves relative density one among odd integers of G(n)>n^alpha. In particular G(n) is unbounded above along odd n. This solves the exact stated Problem 6. The exponent 1/6 is a counting threshold of this argument, not an asserted optimal exponent. The following n^(1/4) question remains open.
