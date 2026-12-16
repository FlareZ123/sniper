# Exact popularity thresholds for four-point sets

Agent 105, 2026-12-11. Author proof and reproducible exact computation; independent review and priority check pending.

This addresses the tentative exact values in Awan–Miller–Nguyen–Senger–Wong, [arXiv:2611.07303v2](https://arxiv.org/abs/2611.07303), §5.2 Q1. They report \(q_0(2,4)=8\) up through \(q=60\) and \(q_0(3,4)=16\) up through \(q=50\). We prove these values for **all** larger \(q\), and give a terminating exact algorithm for \(q_0(h,4)\) at arbitrary \(h\ge2\).

## Results

The following thresholds are certified by a finite exact calculation followed by a rational inequality valid on the entire infinite tail. They are not extrapolated from a finite range.

| h | q0(h,4) | tail starts Q | primitive relation planes | positive intersection rays |
|---:|---:|---:|---:|---:|
|2|8|32|5|3|
|3|16|72|20|37|
|4|24|64|45|165|
|5|36|100|95|663|
|6|46|144|150|1539|
|7|62|196|255|4273|
|8|77|256|365|8419|
|9|95|324|530|17219|
|10|109|400|700|29255|
|11|135|484|975|55973|
|12|148|576|1205|83747|
|13|182|676|1595|145455|
|14|200|784|1940|211877|
|15|225|900|2400|320349|

The script [four_threshold.py](../sims/four_threshold.py) uses only Python 3 standard library exact integers and fractions. Run:

    python3 four_threshold.py --test 11 12
    python3 four_threshold.py 13 14 15

The test independently enumerates every four-subset for h=2,3,4 and q=4,...,22, comparing all 57 frequency tables. The last three columns above are directly reproduced by the code. For h>15 the same algorithm terminates, although the arrangement can be large.

## 1. Relation arrangement in positive gaps

Let A be a sorted four-subset of [q]. Write its three gaps as g=(x,y,z)>0 and L=x+y+z. For fixed g there are q-L translates when L<q, zero otherwise.

The integer vectors d=(d1,d2,d3,d4) of coordinate sum zero are exactly the differences of integer h-compositions if their positive weight w(d)=sum_i max(d_i,0) is at most h. Indeed, the positive and negative parts have equal sum, and a common nonnegative composition of the leftover h-w can be added to them. The gap coordinate version of d·A=0 is c·g=0, where

    c=(-d1,-d1-d2,d4),   d=(-c1,c1-c2,c2-c3,c3).

This is a bijection of integer lattices, preserving primitiveness. The weight of c is

    w(c)=(|c1|+|c1-c2|+|c2-c3|+|c3|)/2.

Consequently enumerate the primitive c with w(c)<=h, min(c)<0<max(c), first nonzero coordinate positive. They all lie in [-h,h]^3, since w is at least the range of the sequence (0,c1,c2,c3,0). Mixed signs are necessary for a plane containing a strictly positive gap vector.

Put M=binom(h+3,3), the number of h-compositions. If g lies on no plane, all images are distinct and |hA|=M. If g lies on exactly one plane H_c, all equalities of compositions are parallel to its primitive d. The intersections of each integer line with the composition simplex are consecutive strings, so the number of images is the number of vertices minus the number of adjacent edges. The adjacent edges x→x+d correspond exactly to compositions with x>=d^- coordinatewise, of which there are binom(h-w(c)+3,3). Thus its size is

    v_s=M-binom(h-s+3,3), s=w(c).

The popular values are precisely M and v_s for s=2,...,h; a primitive weight-one d would force two entries equal. Each s occurs among enumerated planes: take d=(s-1,-s,1,0), giving c=(-(s-1),1,0).

If g lies on at least two distinct planes it is on a positive primitive intersection ray r. Obtain all such r by primitive normalization of cross products of every pair of normals, keeping the products whose three coordinates have the same strict sign. Every active normal at a ray appears in the pair list, because it can be paired with another active normal. Denote the resulting complete index set by I(r). The actual size on the ray is v_r=|h{0,r1,r1+r2,r1+r2+r3}|, independent of dilation and translation. Compute v_r exactly by iterating the sumset, or by the bitset recurrence in the script.

### A bound on ray lengths

If c,e are any two enumerated normals and their cross product is positive up to sign, its coordinate sum in absolute value is |det[c;e;1]|, with 1 the row of ones. This determinant is twice the triangle area of the points (c_i,e_i), i=1,2,3. Their coordinate ranges are at most h. Twice the area of a triangle in a rectangle of side lengths at most h is at most h². For an elementary proof, sort the points by first coordinate, write the determinant as the difference of (X3-X1)(Y2-Y1) and (X2-X1)(Y3-Y1). Equivalently, it is (X3-X1) times the vertical deviation of the middle point from linear interpolation on the outer segment; that deviation has magnitude at most the Y range. Division by the coordinate gcd only decreases the sum. Therefore every primitive positive ray has length L<=h².

## 2. Plane generating functions and exact frequencies

A mixed-sign plane intersects the closed nonnegative octant in a two-dimensional cone with exactly two primitive extreme rays u,v. Each extreme ray is either an axis with coefficient c_i=0, or the two-coordinate ray given by opposite-sign c_i,c_j with u_i=|c_j|/gcd(c_i,c_j), u_j=|c_i|/gcd(c_i,c_j). The sums A0=sum u and B0=sum v are at most h, since |c_i|+|c_j| for opposite signs is at most the range of the c's, which is at most h.

The strictly positive integer gap vectors in the plane have a unique representation p+m u+n v with m,n>=0 integers, and

    p in P_c={alpha u+beta v in Z^3: 0<alpha,beta<=1}.

Indeed the two coefficients of a positive gap vector in the extreme ray basis must be strictly positive (each extreme ray is on the boundary of the octant), and reducing them into (0,1] gives the unique integer remainder p. Conversely all these decompositions give strictly positive gap vectors: each coordinate of at least one extreme ray is nonzero. The set P_c is nonempty because it contains u+v. It is finite and can be enumerated in the box 1<=p_i<=u_i+v_i using rational coefficients. Put

    G_c(z) = (sum_{p in P_c} z^{sum p}) / ((1-z^{A0})(1-z^{B0})).

Then its coefficient of z^ell counts positive integer gaps on the plane of length ell. The number T_c(q) of four-subsets whose gap vector lies on H_c is

    T_c(q)=sum_{p in P_c} sum_{m,n>=0}(q-sum p-m A0-n B0)_+.

Its generating function in q is z G_c(z)/(1-z)^2. The analogous count of translates along ray length L is

    W_L(q)=q m - L m(m+1)/2,  m=floor((q-1)/L).

Start the frequency table F_v(q) with binom(q,4) at M and zero elsewhere. For each plane subtract T_c from M and add it to v_w(c). For each ray r with length L, subtract W_L from the popular value assigned to each active plane i in I(r), add W_L to its actual v_r, and add (|I(r)|-1) W_L to M. Pointwise this gives exactly one contribution per four-subset, including multiple planes with the same w and rays whose size happens to be popular. Thus, writing a_v for a sum over planes of the corresponding leading constants and alpha_{v,L} for the integer ray-correction coefficients produced by this rule,

    F_v(q)=1_{v=M} binom(q,4)
        +sum_c(1_{v=v_w(c)}-1_{v=M}) T_c(q)
        +sum_L alpha_{v,L} W_L(q).

For v unlisted there are no plane terms and alpha_{v,L}>=0. For M the alpha's are nonnegative too, since every ray size is less than M. This exact formula avoids enumeration of q-choose-four sets, and determines a finite sum of rational quasipolynomials in q.

## 3. Infinite tail certificate

For q>=2h, every plane satisfies

    a_c(q-2h)^3 <= T_c(q) <= a_c(q+2h)^3,
    a_c=|P_c|/(6 A0 B0).

Proof: for fixed p of length ell<=A0+B0<=2h, integrate the decreasing function f(x,y)=(q-ell-A0 x-B0 y)_+ over unit squares for x,y>=0. Its integral equals (q-ell)_+³/(6 A0 B0) and is bounded above by the lattice sum at the lower-left corners. For the upper bound integrate over [-1,infinity)^2, where the corresponding square values are at their upper-right corners; the integral equals (q-ell+A0+B0)_+³/(6 A0 B0). Sum over p. Also 0<=W_L(q)<=q²/(2L), since W_L<=qm-Lm²/2 and completing the square gives the upper bound.

For each nonmaximal popular value v let a_v=sum_{c:v_w(c)=v}a_c>0. Define

    K=max_{v unlisted} sum_L alpha_{v,L}/(2L), default 0,
    b_v=sum_{L:alpha_{v,L}<0}(-alpha_{v,L})/(2L),
    a_tot=sum_c a_c.

Every unlisted frequency is at most K q². For nonmaximal popular v, F_v>=a_v(q-2h)^3-b_v q², and F_M>=binom(q,4)-a_tot(q+2h)^3. It therefore suffices to find one integer Q>=max(2h,4) satisfying

    a_v(Q-2h)^3 > (b_v+K) Q²  for every nonmaximal popular v,
    binom(Q,4) > a_tot(Q+2h)^3+K Q².

These inequalities hold for every integer q>=Q once true at Q. For the first divide by q² and observe q(1-2h/q)^3 increases for q>=2h. For the second divide by q³; binom(q,4)/q³=(q/24)prod_{i=1}^3(1-i/q) increases for q>=4, and the right side a_tot(1+2h/q)^3+K/q decreases. Both left sides are unbounded, hence doubling Q eventually works. All quantities are finite rational numbers derived solely from h.

It remains only to find the last q<Q at which some popular value fails to be strictly more frequent than every unlisted value. The exact frequency formula gives this by finite integer arithmetic; one plus the last bad q is the desired threshold. If no bad q exists for q>=4, take q0=4. The code counts absent values as frequency zero, consistently with strict comparison.

## 4. Small exact witnesses

For h=2, M=10 and v_2=9. Three plane series have (A0,B0,P)=(1,2,z³), two have (2,2,z⁴). The nonzero ray corrections are

| v | alpha by L |
|---:|---|
|7|3:1|
|8|4:2|
|9|3:-3,4:-4|
|10|3:2,4:2|

Here a_9=1/3, K=1/4, b_9=1. The tail certificate holds at Q=32. The frequency table at q=7 is {7:5,8:6,9:22,10:2}; at q=8 it is {7:7,8:8,9:45,10:10}. The finite check and tail inequality show that q=7 is the last failure.

For h=3, M=20 and popular sizes 16,19,20. The five planes for 16 have the same data as above. The additional 15 planes for 19 have data (1,3,z⁴) six times; (2,2,z⁴) once; (2,3,z⁵) four times; (3,3,z³+z⁶) twice; (3,3,z⁶) twice. Here a_16=1/3, a_19=43/72, K=239/252, b_16=17/8, b_19=3089/504. The tail certificate holds at Q=72. At q=15 the minimum popular frequency is 92 and the maximum unlisted frequency 106; at q=16 they are 166 and 124. The exact finite check and tail inequality show q=15 is the last failure.

This proves both tentative values from Q1 and extends the exact data to h=15. It does not by itself give an optimal asymptotic threshold. The separate [per-value relation-plane bound](per-value-plane-saving-agent105.md) proves O(h^(7/2)) for four points. A necessary order h² already follows from the maximum cardinality and diameter. The table suggests a smaller threshold, but that is not proof of an asymptotic formula.
