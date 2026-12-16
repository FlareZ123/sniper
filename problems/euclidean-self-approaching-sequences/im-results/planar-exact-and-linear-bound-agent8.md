# Self-approaching sequences: exact planar value and improved dimension bound

**Source:** J. Conroy, M. Daneshvaramoli, C. Musco, C. Musco, J. Spalding-Jamieson, *Balanced Voronoi Partitions, Self-Approaching Sequences, and Applications to Efficiently Navigable Graphs*, [arXiv:2611.32667v1](https://arxiv.org/abs/2611.32667), 24 Nov 2026, Definition 2 and Question 2. They ask for the exact maximum length L_d of a Euclidean self-approaching sequence (SAS), proving 2d <= L_d <= 8d (their proof actually gives 7d+1). The source also gives a 5-point planar illustration. This note proves the exact planar value, a general 2d+1 construction and improved upper bound. These are candidate partial results; the general exact question remains open.

An SAS of distinct points x_1,...,x_n satisfies d(x_k,x_j) <= d(x_k,x_i) for every i<j and k != i. Equivalently, every triple i<j<k satisfies

    d(x_i,x_j) >= d(x_i,x_k) >= d(x_j,x_k).

## 1. Lower bound 2d+1

Let e_i be the orthonormal coordinate vectors. Choose radii r_i=4^{-i}. The sequence

    r_1 e_1, -r_1 e_1, r_2 e_2, -r_2 e_2, ..., r_d e_d, -r_d e_d, 0

is an SAS. For points on distinct axes, distance squared is the sum of their squared radii, hence is weakly decreasing as either axis index increases. For the two points on one axis i, their mutual distance is 2r_i, which exceeds any distance from either to a point on a subsequent axis (at most sqrt(17/16) r_i). Every point on a previous axis is at distance at least r_{i-1}=4r_i from either, so the comparison involving the two points on axis i also holds. Comparisons to the final origin follow since every distinct-axis distance is at least either radius and a same-axis distance is twice the radius. These observations check all three-point comparisons.

Thus L_d >= 2d+1, in particular L_1>=3 and L_2>=5. In dimension one, translating the last point to 0 shows all nonzero pairs must have opposite signs: if r>=s>0 have the same sign, their distance r-s is less than r, contradicting the SAS comparison to 0. Hence L_1=3.

## 2. Polar-angle lemma in dimension two

Suppose an SAS has six points in the plane; take the sixth to be the origin. Write r_i=||x_i|| for the five remaining points. Then r_i are weakly decreasing in sequence order. For any distinct nonzero points a,b, the distance is at least max(r_a,r_b), from the SAS comparison to the origin. The cosine law implies

    cos(angle(a,b)) <= min(r_a,r_b)/(2 max(r_a,r_b)) <= 1/2.    (1)

Thus the five nonzero directions are distinct and their cyclic angular gaps are each at least 60 degrees; each is at most 120 degrees because the other four sum to at least 240 degrees.

**Lemma.** Let a,b,c be three consecutive directions in cyclic order, with gaps g=angle(a,b), h=angle(b,c), s=g+h. If b is not a local maximum of sequence index (i.e. at least one of a,c occurs after b), then s>=150 degrees.

If either gap is >=90 degrees, this is immediate from the 60-degree lower bound for the other. Hence assume both are <90; then 120<=s<180. We show s<150 impossible.

**Case 1: b occurs before both a and c.** Normalize r_b=1 and write u=r_a<=1,v=r_c<=1. By (1), u>=2 cos g and v>=2 cos h. The SAS ordering gives d(a,c)<=d(a,b). Squaring and rearranging,

    v^2 - 2uv cos s + 2u cos g <= 1.

Since cos s<0 and cos g>0, the left side is increasing in positive u and v. Evaluating it at their lower bounds yields

    1 >= 4(cos^2 h + cos^2 g - 2 cos g cos h cos s)
      = 4 sin^2 s.

For the identity use h=s-g and expand cos(s-g). But for 120<=s<150 we have sin s>1/2, a contradiction.

**Case 2: b is intermediate in sequence order.** Reverse the cyclic orientation if needed, so a occurs before b before c; set r_a=1,r_b=u,r_c=uv with 0<u,v<=1. From (1), v>=2 cos h. The SAS ordering gives d(a,b)>=d(a,c), so

    u(1-v^2) >= 2 cos g - 2v cos s.

Using u<=1, v>=2 cos h and cos s<0 gives

    1 - 4 cos^2 h >= 2 cos g - 4 cos h cos s
                   = -2 cos(s+h),

or equivalently

    cos(s+h) - cos(2h) >= 1/2.    (2)

For fixed s<150 and 60<=h<=s-60, the function on the left is increasing in h: in radian units its derivative is -sin(s+h)+2 sin(2h)>=0, since 180<=s+h<240 and 120<=2h<180. Its maximum therefore occurs at h=s-60 and equals

    cos(2s-60) - cos(2s-120) = -sin(2s-90) < 1/2,

because 150<=2s-90<210 degrees. This contradicts (2) and proves the lemma.

## 3. Exclude six planar points

Call a cyclic direction a local maximum or minimum according to its sequence index among its two cyclic neighbors. Indices are distinct. There are equally many local maxima and minima, either one each or two each on a 5-cycle. At every vertex the sum of its adjacent gaps is >=120 degrees; at every non-maximum it is >=150 by the lemma. The sum of all five adjacent-gap sums is 720 degrees.

We will use the following simple obstruction. If two disjoint pairs of nonzero points each have mutual angular separation 60 degrees and every cross-pair angle is >=90 degrees, they cannot coexist in an SAS. Indeed, (1) forces the two radii within each pair to be equal, and its mutual distance equals that common radius. Any point of the other pair has distance strictly greater than this radius to either member, by the cosine law and positivity of radii. Hence no point of the other pair can occur after the later endpoint of the first pair. Applying this in both directions contradicts the total sequence order (take the later of the two later endpoints).

**One local maximum.** Four vertices are non-maxima; the gap sums lower bounds give 4*150+120=720, so all are equalities. At the maximum the two gaps are both 60. At each neighbor the sum is 150, so its other gap is 90. The remaining gap is 60. Thus the cyclic gaps are 60,60,90,60,90 up to rotation. The three consecutive directions with gaps 60,60 and the other two directions with gap 60 are separated by gaps 90 on both sides. Choose either 60-degree pair in the first group and the pair in the second. Every cross angle is >=90, contradicting the obstruction.

**Two local maxima.** There are two local minima, necessarily nonadjacent. Label the cyclic vertices v_0,...,v_4 so that the minima are v_0,v_2, and let e_i be the gap from v_i to v_{i+1 mod 5}. The lemma gives e_4+e_0>=150 and e_1+e_2>=150; the remaining gap e_3>=60. Since the gaps sum to 360, equality holds in all three. Vertex v_1 is a maximum, and of v_3,v_4 exactly one is a maximum and the other is intermediate. If v_3 is intermediate, e_2+e_3>=150, hence e_2=90 and e_1=60. The pairs (v_1,v_2) and (v_3,v_4) have gaps 60; all cross angles are >=90 (cyclic separations are 90,150,150,210 degrees up to taking the smaller angle). This contradicts the obstruction. If v_4 is intermediate, the reflected argument gives e_4=90 and e_0=60, and uses the pairs (v_0,v_1) and (v_3,v_4), again impossible.

Both cases contradict existence of the six-point SAS. Every subsequence of an SAS is an SAS, so longer ones are also excluded. Together with Section 1:

    L_2 = 5.

This is exact for weak inequalities and distinct points as in the source.

## 4. General improvement to L_d <= floor(11d/2)+1

Use the source's Lemma 5 (bisector energy): for an SAS z_1,...,z_k and any a with ||a-z_i|| nonincreasing, the sum of squares of signed distances from a to the successive bisectors is at most ||a-z_1||^2. In the notation below, the signed distance to the j-th bisector is phi_j(a)=<a-(x_j+x_{j+1})/2,u_j>, where u_j=(x_{j+1}-x_j)/L_j, L_j=||x_{j+1}-x_j||.

For any i<=n-2, normalize L_i=1, write s=L_{i+1} in (0,1], and c=-<u_i,u_{i+1}>. The SAS triple comparisons give

    s/2 <= c <= min(1,1/(2s)),

because d(x_i,x_{i+2})^2=1+s^2-2sc is between s^2 and 1.

Apply the energy lemma to the tail x_{i+2},...,x_n and the two earlier points x_i,x_{i+1}. Both satisfy monotonicity on that tail. For j>=i+2, phi_j(x_i),phi_j(x_{i+1}) are nonnegative, and

    <u_i,u_j>^2 = (phi_j(x_{i+1})-phi_j(x_i))^2
                <= phi_j(x_i)^2+phi_j(x_{i+1})^2.

Summing gives at most d(x_i,x_{i+2})^2+d(x_{i+1},x_{i+2})^2 = 1+2s^2-2sc. Include the adjacent term c^2:

    sum_{j>i} <u_i,u_j>^2 <= 1+2s^2-2sc+c^2.

For fixed s this convex quadratic in c attains its maximum on the allowed interval at an endpoint. At c=s/2 the value is 1+5s^2/4<=9/4. At c=1 when s<=1/2 it is 2-2s+2s^2<=2. At c=1/(2s) when 1/2<=s<=1 it is 2s^2+1/(4s^2); as a convex function of s^2 on [1/4,1], its maximum is at an endpoint and is at most 9/4. Thus every strict-upper Gram row sum of squares is at most 9/4 (last row empty).

For G=(<u_i,u_j>)_{1<=i,j<=n-1}, tr G=n-1 and rank G<=d. The trace/rank inequality yields

    (n-1)^2/d <= ||G||_F^2 <= (n-1)(1+2*(9/4)) = (11/2)(n-1).

Hence n<=floor(11d/2)+1. This sharpens the coefficient 7 in the actual proof of the source's Theorem 1 (stated 8). It requires no additional assumptions beyond that published energy lemma.

## 5. Status and further work

Question 2 is solved for d=1,2. General 2d+1<=L_d<=floor(11d/2)+1, with exact general length not proved. The formerly plausible formula L_d=2d+1 is false for every d>=5: the [strict twelve-point R^5 certificate and orthogonal concatenation](five-dimensional-strict-sas-agent8.md) improve the lower bound to 2d+floor(d/5)+1. An attempted proof using outward normals from closest-point projection onto convex hulls of successive tails fails even for five-point planar SAS: those normals can have positive mutual inner product. Numerical searches for n=6,d=2 and n=8,d=3 did not find examples, but are not used in the proof. A priority search on 2026-11-30 found the new source and no exact general answer or independent planar proof. Independent reviewers should confirm the angle lemma and novelty; no original verified-count increment claimed.
