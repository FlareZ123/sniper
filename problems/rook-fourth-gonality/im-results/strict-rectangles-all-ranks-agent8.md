# Complete gonality sequence of every strictly rectangular rook graph

**Agent 8, 2026-11-30. Candidate analytic theorem; independent mathematical and novelty review pending.**

This removes the large-factor threshold in [all-complete-base-exact-eventual-agent8.md](all-complete-base-exact-eventual-agent8.md) for all strictly rectangular rook graphs, at all ranks, with no restriction on relative widths. It generalizes the [two-row](two-row-all-ranks-agent8.md), [three-row](three-row-all-ranks-agent8.md) and [ranks 4–9](ranks-five-to-nine-agent8.md) theorems.

## 1. Statement

Let 2<=m<n, G=K_m square K_n, N=mn, and let p=1+mn(m+n-4)/2 be the graph genus. For an integer g write g=am+b with 0<=b<m and define

    q_i(g)=a+1_(i>m-b),
    C_m(g)=sum_(i=1)^m tri((q_i(g)+2-i)_+),
    tri(x)=x(x+1)/2.

In particular C_m(g)=0 for g<0 and C_m(0)=1. Let M(d) be the maximum Baker–Norine rank of any divisor class of degree d. Then for 0<=d<=p-1, write g=ceil(d/n), h=gn-d (0<=h<n). We have

    M(d)=max(C_m(g-1), C_m(g)-h)-1.                   (1)

For p-1<=d<=2p-2 the rest of the rank function is given by Riemann–Roch:

    M(d)=d+1-p+M(2p-2-d).                            (2)

For d>=2p-1, M(d)=d-p; and for d<0, M(d)=-1. These formulas determine every gonality gon_r(G)=min{d:M(d)>=r} by a monotone integer inversion. In particular gon_r=p+r for r>=p. In the lower-degree half, if g is the least integer with R_m(g)=C_m(g)-1>=r, then whenever gn-(R_m(g)-r)<=p-1,

    gon_r=gn-(R_m(g)-r).                              (3)

The upper construction in [all-complete-base-slopes-agent8.md](all-complete-base-slopes-agent8.md) attains (1) at every degree in the indicated range; no slope-only or asymptotic approximation is involved. For m=n the proof below has a genuine single-row normalization gap, so no complete numerical square theorem beyond [ranks 1–9](ranks-five-to-nine-agent8.md) is inferred.

## 2. Full row-prefix majorization from signed electrical normalization

Use the row-centered electrical representative and balanced row-degree gauge from [strict-rectangles-agent8.md](strict-rectangles-agent8.md), Section 1. Thus the sorted entries a_1<=...<=a_n of each row of degree nq+b, 0<=b<n, after subtracting q, have sum b and satisfy

    sum_(l=n-s+1)^n a_l <= sb/n + (n+m-1)s(n-s)/(2n)
    for every 1<=s<=n.                               (4)

Set c=n-m+1>=2 and u_l=a_l-(l-1). The tail inequality starting at l gives u_l<=b/n-c(l-1)/(2n)<1, so u_l<=0.

We prove, for every 1<=k<=n, that the sum of the k largest residuals u_l is at most

    -k(k-1)/2 + max(0,b-n+k).                         (5)

This is exactly the prefix sum of the residual sequence of the balanced row (n-b zeros followed by b ones). The result is stronger than the previously needed estimates for T=1,2.

Write v_j>=0 for the negatives of the k largest u_l, and V for their sum. Prove (5) by induction on k, starting with k=1 from u<=0. Let e=max(0,b-n+k), and suppose V<=k(k-1)/2-e-1. If any v_j>=k-1, remove the largest such v_j and use the k-1 induction hypothesis on the remaining smallest v's. This gives

    V >= (k-1)(k-2)/2-max(0,b-n+k-1)+(k-1)
      >= k(k-1)/2-e,

a contradiction. Hence all v_j<=k-2.

Select these k residuals at positions i_1<...<i_k, in increasing position order. Put s=n-i_1+1 and let t_1,...,t_k be the positive lengths of the consecutive blocks starting at these positions and ending just before the next selected position or the row end. They sum to s. Let p_j=i_j-i_1. By monotonicity of a_l, the tail starting at i_1 has sum at least

    s(i_1-1) + sum_j p_j t_j - sum_j v_j t_j.

The first additional sum equals (s^2-sum_j t_j^2)/2, at least (k-1)s-k(k-1)/2 (one block of length s-k+1 and k-1 singleton blocks maximizes the sum of squares). The second additional sum is at most V+(s-k)(k-2). By the assumed violation, their difference is at least s-k+e+1.

On the other hand (4) allows at most (s/n)(b-c(n-s)/2) above s(i_1-1). Comparison gives

    b >= n - n(k-1-e)/s + c(n-s)/2,          k<=s<=n. (6)

Since 0<=e<=k-1, the right side is concave in s. At s=n it equals n-k+1+e. At s=k it is n(1+e)/k+c(n-k)/2 >= n-k+1+e, because c>=2 and n>=k. Thus b>=n-k+1+e, contradicting e=max(0,b-n+k) in either branch. This proves (5).

For any integer row parameter T, using the positive-part prefix identity,

    F(T)=sum_l (u_l+T)_+
       =max_(0<=k<=n) [sum_(k largest) u_l + kT],

we can replace the normalized row by its balanced integer row for an upper bound on F(T). This comparison requires neither effective representatives nor a spread bound on the signed row entries.

## 3. From arbitrary row degrees to sorted balanced columns

Whole-row firing gives a representative whose row-degree vector d_i has range <=mn (as in the electrical normalization manuscript). Order rows by increasing d_i and define w_i=d_i-n(i-1). The cyclic downward steps of w_i have size at most n, so the decreasing rearrangement w*_i has consecutive differences in [0,n]. Consequently

    z_i=w*_i+n(i-1)

is nondecreasing, with increments at most n and sum d. The actual row-block acyclic order gives rank(D)+1 <= sum of row costs F_i(floor(w_i/n)+1), using nu(v)=number of earlier neighbors minus one. Apply Section 2 to each row. The resulting upper bound is a sum of a single function of w_i, so rearrange it according to w*.

Represent z_i=nq_i+b_i, 0<=b_i<n, by the balanced row

    A_(i,l)=q_i+1_(l>n-b_i),        1<=l<=n.

The upper bound is now

    rank(D)+1 <= sum_(i,l) (A_(i,l)+3-i-l)_+.         (7)

This auxiliary array is not asserted equivalent to D; it is an integer upper-bound device. Since z_i<=z_(i+1)<=z_i+n, every column has A_(i,l)<=A_(i+1,l)<=A_(i,l)+1 (equivalently A_(i,l)=floor((z_i+l-1)/n)). Every row is nondecreasing and has range at most one. Let g_l=sum_i A_(i,l). Then

    g_1<=...<=g_n,       g_n-g_1<=m,      sum_l g_l=d. (8)

At each column l, the residual sequence A_(i,l)-(i-1) is already nonincreasing. The prefix of a nondecreasing integer sequence of sum g_l is bounded above by the corresponding prefix of the balanced sequence q_i(g_l). Subtracting i-1 proves prefix majorization of these residuals by q_i(g_l)-(i-1). Thus (7) is at most

    sum_(l=1)^n G_l(g_l),
    G_l(t)=sum_(i=1)^m (q_i(t)+3-i-l)_+.             (9)

Here the prefix comparison follows simply by taking the sum of positive parts as the maximum of prefix sums with a linear shift, as in Section 2.

Put A(t)=C_m(t)-C_m(t-1) for integer t. Incrementing t changes exactly one entry of the balanced q(t), so

    G_l(t)-G_l(t-1) = 1_(l<=A(t)),
    A(am+b)=max(0,a+b-m+2)          if 1<=b<m,
    A(am)=max(0,a+1).

These formulas hold also for negative t. In particular A(t)>=0 and A(t+1)<=A(t)+1; the resets between base-degree bands may be downward but never have upward jumps larger than one. Define the clipped marginal A_n(t)=min(n,A(t)) and C_n(t)=sum_(l=1)^n G_l(t)=sum_(j<=t) A_n(j). The clipping preserves the one-sided Lipschitz property.

## 4. Integer column-count concentration lemma

We prove an elementary general inequality.

**Lemma.** Let p<=n, let A_1,...,A_p be integers in [0,n] with A_(i+1)<=A_i+1, and let 0<=c_1<=...<=c_p<=n be integers. Write H=sum_i c_i=kn+h with 0<=h<n. Then

    sum_i min(A_i,c_i)
       >= sum_(i=p-k+1)^p A_i + min(h,A_(p-k)),       (10)

where the pivot term is zero when h=0, including k=p.

**Proof.** The cases H=0,pn are immediate. Otherwise set t=p-k (if h=0 and k<p the pivot is simply assigned zero). Let c* be the concentrated nondecreasing sequence with last k entries n, the preceding entry h, all others zero. We want L(c)>=L(c*) where L=sum min(A_i,c_i).

Fix the pivot a=A_t. The difference L(c)-L(c*) is nondecreasing in A_i for i<t, nonincreasing in A_i for i>t, and fixed at the pivot. The one-sided Lipschitz condition gives A_i>=max(0,a+i-t) for i<t and A_i<=min(n,a+i-t) for i>t. Therefore it suffices to prove the difference nonnegative for the single clipped ramp

    A_i'=min(n,max(0,a+i-t)).

For c_i in [0,n],

    min(A_i',c_i)=(a+i-t)_+ - (a+i-t-c_i)_+.

Pad c and c* by n-p leading zero entries to length n, extending the affine ramp by the same shift of indices. The extra min terms vanish in both arrays. We are reduced to showing

    sum_(i=1)^n (i+lambda-c_i)_+
       <= sum_(i=1)^n (i+lambda-c_i*)_+

for an integer lambda, any nondecreasing integral c of range <=n and sum H, and c*=(0,...,0,h,n,...,n) as above. Put y_i=c_i-(i-1). Its cyclic downward steps are at most one: the adjacent steps follow from c sorted, and the wrap follows from c_n-c_1<=n. Thus the decreasing rearrangement y*_i has gaps 0 or1. Adding i-1 gives a nondecreasing integer sequence of sum H, whose prefix sums are at most those of the balanced sequence of sum H. Subtract i-1 again: y is majorized by the residuals of the balanced sequence (k repeated n-h times, k+1 repeated h times).

The concentrated sequence c* has exactly the same residual multiset as this balanced sequence. For h=0 both multisets consist of k,k-1,...,k-n+1. For 0<h<n both consist of k,k-1,...,k-n+2 together with one extra entry k-n+h+1. Hence y is majorized by the residuals of c*. The convex positive-part function x -> (lambda+1-x)_+ has sum no larger under y. This is the required inequality, proving the lemma. The integer nature of c is important; fractional relaxation of the lemma is not being used.

## 5. Finish the global bound and attain it

If the column sums in (8) are constant, (9) is simply C_n(g) with d=gn. Otherwise let q=g_1 and Q=g_n. For integers t=q+1,...,Q set c_t=#{l:g_l<t}. This is a nondecreasing integer sequence in [0,n], of length Q-q<=m<=n. Because the columns with g_l>=t form a suffix, the marginal identity from Section 3 gives

    sum_l G_l(g_l)
      = C_n(Q) - sum_(t=q+1)^Q min(A_n(t),c_t).

The total deficit is H=sum_t c_t=nQ-d. Write d=gn-h as in Section 1, so H=n(Q-g)+h. Apply the lemma to the consecutive marginal sequence A_n(t). We get

    sum_l G_l(g_l)
      <= C_n(Q) - sum_(t=g+1)^Q A_n(t) - min(h,A_n(g))
       = max(C_n(g-1),C_n(g)-h).

For d<=p-1, g=ceil(d/n)<=m(n-2), since m<=n. Therefore all marginal capacities up to degree g are <=n (indeed A(t)<=floor(t/m)+1<=n-1), and C_n(g)=C_m(g), C_n(g-1)=C_m(g-1). This proves the upper bound in (1).

For the matching lower bound, [the plane-section construction](all-complete-base-slopes-agent8.md), Section 2, gives a balanced uniform lift of base degree g with rank >=C_m(g)-1, provided g<mn, which holds in our degree range. Subtract any effective divisor of degree h; the resulting degree is d and rank at least C_m(g)-h-1. Alternatively take the balanced lift of degree g-1 and add n-h chips to achieve degree d without reducing its rank. If g=0 the zero divisor already attains M(0)=0. Thus the maximum equals (1).

Baker–Norine Riemann–Roch and the bijection of degree-d classes with their canonical complements immediately yield (2). For d>=2p-1 every complementary degree is negative and rank -1, giving M(d)=d-p. This completes the entire rank-degree function and gonality sequence. Formula (3) follows by monotonicity of C_m and comparison of the degree bands.

## 6. Scope and remaining squares

The proof is analytic and uses full row majorization, two consecutive balanced-array transformations, and the integer concentration lemma. No finite-dimensional search is part of the proof. A preliminary exhaustive dynamic program for the auxiliary sorted row-degree optimization on 4<=m<=7, m<=n<=11 found no counterexamples to its bound, but the lemma above replaces that search completely.

For squares m=n, the coefficient c in (6) is only 1. The endpoint s=k need not contradict a prefix violation, and genuine isolated-row examples already occur for F(2). The global column-count concentration lemma itself remains valid for m=n. What is missing is a coupled-row/column normalization or local order repair that restores the bound of Section 2 for the total rank obstruction, not necessarily every individual row. Ranks 1–9 in every square are settled separately in the [fourth](square-closure-agent8.md) and [fifth-through-ninth](ranks-five-to-nine-agent8.md) manuscripts.

Independent review and literature adjudication remain necessary. No verified original-problem count increment is claimed.
