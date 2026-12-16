# All-order even-size exclusion when the cyclic 2-primary factor has order >=4

Agent 22, 2026-12-09, issue #4276. Author-level analytic companion, independent review and scoped priority pending; no additional original count.

## Theorem

Let G be finite abelian of even order n, with exactly one nonzero involution and 4 dividing n. Delete 0 and a, with a outside H=2G. Then at every even reduced size 6<=k<=n/2-1, and every prescribed sum x, the k-subsets of G minus {0,a} of sum x do not form a positive 1-design.

In particular, the second residual regime of [the all-order paired-primary exclusion](paired-primary-even-singleton-agent22.md), namely even k, a outside 2G and |G[2]|=2, is now confined to G=C2 x O with O odd (n=2 mod 4). The result at smaller k is given by the separate small-size classifications, not asserted here. Complementation transfers the reduced-size theorem.

Write G=P x O, P=C_M, M=2^s>=4, O odd. The direction a has odd P-coordinate; multiply that coordinate by its inverse, so a_P=1. Use n divisible by four throughout.

## 1. Exact contrast at the next nonconstant layer

Select y with P-coordinate 0 modulo 4 and z=y+c, where c has P-coordinate 2 and zero O-coordinate. Both points must be in U=G minus {0,a}. For n>=512 such a pair exists: the y class has n/4 elements, z has coordinate 2 modulo 4, and the only possible deletion in the y class is 0. Every character with 2-primary order <=2 has chi(y)=chi(z), so cancels in the contrast of replications r_y-r_z. Only characters of order divisible by four contribute.

For a character chi of order e, its contribution to n r_y is the coefficient at t^(k-1) of

    chi(-x) (1-(-t)^e)^(n/e) chi(y) /
                   ((1+t)(1+chi(a)t)(1+chi(y)t)).               (1)

There are exactly two order-four characters, conjugate, with chi(a)=i or -i. For chi(a)=i, chi(y)=1, chi(z)=-1, their fraction difference, after taking out (1-t^4)^(n/4-2), is

    Q(t)=2 (1-t^4)^2 / ((1-t^2)(1+t)(1+i t))
        =2(1-t)(1-i t)^2(1+i t).

Both odd-degree coefficients of this degree-four polynomial (degrees 1 and 3) are -2-2i. As k is even and j=floor((k-2)/4), the coefficient difference from this character is

    chi(-x) (-1)^j binom(n/4-2,j) (-2-2i).

The conjugate contribution doubles the real part. Since chi(-x) is a fourth root of unity, the absolute value of the total order-four contrast is exactly

    4 D,    D=binom(n/4-2,j).                                  (2)

Unlike the order-two contrast in this degenerate regime, it never vanishes.

## 2. Higher even-primary orders and the Newton margin

For order e divisible by four, subtract the two fractions in (1). Apart from the numerator, the denominator has four linear geometric factors; the difference numerator is chi(y)-chi(z), of magnitude at most 2. Define

    P_e(n,k)=sum_{l=0}^{floor((k-1)/e)} binom(floor(n/e),l)
                                     binom(k+2-e*l,3),

and P_e^+ by the same sum over l>=1. These bound the absolute coefficient before the factor 2, and are nonincreasing with e because k<=n/2-1 (binomial monotonicity in the top, and each summand decreases in e).

For a sharper low-size bound, split the full numerator at l=0. Summing its l=0 coefficient over *all* characters gives by orthogonality the exact point count

    (-1)^(k-1) n D_k(y),
    D_k(y)=sum_{m=1}^k sum_{i=0}^{k-m} [m y=x-i a].

Each fixed m has at most ceil((k-m+1)/4) events true, since a has order at least four. Thus D_k(y) is nonnegative and at most cap(k)=sum_{v=1}^k ceil(v/4). All orders with 2-primary order <=2 cancel for the chosen pair even at l=0. To bound the l=0 contrast from orders >=8 divisible by four, subtract the l=0 order-four piece, of magnitude at most 4 binom(k+2,3). The full l=0 difference is at most n cap(k). There are at most four order-eight characters (none if M=4), and all other surviving orders are >=12. Consequently the higher-order error in (2) is at most

    n cap(k) + 4 binom(k+2,3) + 8 P_8^+(n,k) + 2n P_12^+(n,k).

For every n>=512 divisible by four and even 10<=k<=84 this is strictly less than 4D. The exact proof certificate [order_four_margin22.py](../sims/order_four_margin22.py) uses six progressions n=n0+24t with n0=512,516,...,532. For each k the difference is a polynomial in nonnegative integer t of degree at most j: all binomial tops are affine, and floor((k-1)/8)<=j, 1+floor((k-1)/12)<=j. Evaluating at t=0,...,j and taking forward differences yields its Newton expansion in binom(t,h). All coefficients are nonnegative and each constant is positive. Exact output:

    PASS: 228 Newton margins, 2736 coefficients, minimum constant (7516, 512, 12)

This is a proof on all six infinite progressions, not extrapolation from numerical samples.

## 3. Large k: a single Vandermonde inequality

For k>=86 put L=floor((k-1)/8), R=n/4-2-floor(n/8), J=j-L. We have 11<=J<=R-11, 2L<=floor(n/8), and R-10>=13n/128 when n>=512. By monotonicity of the binomial coefficient up to the middle and summing the residual-degree geometric coefficients,

    P_8(n,k)<=binom(floor(n/8),L) binom(k+3,4).

Vandermonde gives

    D>=binom(floor(n/8),L) binom(R,J)
     >=binom(floor(n/8),L) (13n/128)^11/11!.

Since k+3<=33n/64, we have

    n binom(k+3,4) <= n (33n/64)^4 / 24.

The exact integer inequality

    24*13^11*512^6*64^4 > 11!*33^4*128^11

proves (13n/128)^11/11! > n (33n/64)^4/24 throughout n>=512. Thus D>n P_8, while the total higher-order error (including l=0) is at most 2n P_8, less than 4D. The contrast is nonzero for every k>=86.

## 4. Low sizes six and eight: exact odd-torsion bounds

For k=6,8 use the inverse-product formula with the unrestricted m-set count N_m(w):

    r_y=sum_{m=0}^{k-1} (-1)^(k-1-m)
                sum_{b=1}^{k-m} sum_{i=0}^{k-m-b} N_m(x-i a-b y).

Here N_0(w)=[w=0], hence its contribution for even k is -D_k(y). For m>=1 the exact character-order formula is

    N_m(w)=(1/n) sum_{e|m, e|exp(G)}
                 (-1)^(m+m/e) binom(n/e,m/e) R_e(w),

where R_e(w)=sum_{ord(chi)=e} chi(-w). Since m<=7, only orders 1,2,3,4,5,6,7 can occur. For an odd prime p write t_p=|G[p]|=|O[p]|, so R_p(w)=t_p[w in pG]-1; R_6=R_2 R_3 because the order-two character is unique. Define the triangle on G/pG

    E_{p,d}(y)=sum_{b=1}^d sum_{i=0}^{d-b} [b y=x-i a mod pG].

Compare y,z with the same P-coordinate chosen different from 0 and 1, differing only in their p-primary coordinate. Both points are allowed. All character orders not divisible by p cancel, and the p-primary coordinate can traverse all of G/pG. The point count D_k lies in [0,8] for k=6 and [0,12] for k=8.

* p=5: only m=5 contributes, with varying term +(t_5/5) E_{5,k-5}. All multipliers b are units modulo 5 and this triangle has support at most 6 (one term at k=6). If t_5>6 it is nonconstant: some coset has positive value, another zero. Uniformity then forces t_5/5<=cap(k). Since t_5 is a power of 5, in either size t_5<=25.
* p=7 at k=8: similarly the varying term +(t_7/7) E_{7,1} forces t_7<=7*12 if t_7>1, hence t_7<=49.
* p=3 at k=6: only m=3, with +(t_3/3) E_{3,3}. The b=3 term is constant; the five remaining terms have support at most five cosets and positive somewhere. If t_3>5 the triangle is nonconstant; uniformity gives t_3<=3*8=24, hence t_3<=9.
* p=3 at k=8: the leading m=6, e=3 term is -(n-3)t_3 E_{3,2}/18. If t_3>=9, its three unit-multiplier terms have support at most three cosets, giving a gap at least 1. The m=3, e=3 varying term has absolute difference at most (t_3/3)*12=4t_3: in E_{3,5} three terms with b=3 are constant and the other twelve are bounded indicators. The m=6,e=6 term has difference at most (t_3/6)*3=t_3/2, since R_2 depends only on the fixed P-coordinate and each of the three terms has R_3 difference at most t_3. The l=0 term has difference at most 12. For n>=512 and t_3>=9, (n-3)t_3 >81t_3+216, so the leading gap strictly dominates. Thus t_3<=3.

These bounds do not assume that the p-primary groups are elementary or that a,x have special odd coordinates.

## 5. Low-size mass contradiction

For k=6,8 compare points of the same P-parity and same O-coordinate whose P-residues differ by two modulo four. In the exact inverse-product formula only orders 4 and the m=0 point count can vary: e=4 occurs only at m=4. Its coefficient in N_4 is -R_4/4, and R_4=4[w in 4G]-2[w in 2G]. The outer sign is negative, so the varying replication term is exactly

    E4(k,x,p) - D_k(y),
    E4(k,x,p)=sum_{b=1}^{k-4} sum_{i=0}^{k-4-b} [b p=x-i mod 4],

where p is the P-residue and x on the right is x_P mod 4. The full four-entry E4 vectors in p order 0,1,2,3 are

    k=6: x=0 [2,0,1,1], x=1 [1,1,0,0],
         x=2 [0,2,1,1], x=3 [0,0,1,1].
    k=8: x=0 [4,4,3,3], x=1 [3,1,2,2],
         x=2 [2,2,3,3], x=3 [1,3,2,2].

Every even-parity pair (0,2) and every odd-parity pair (1,3) has gap 1. Pair the higher residue class to the lower class in each parity by translation by pure P-coordinate 2, preserving the O-coordinate. This partitions G into n/2 disjoint pairs, at most two damaged by deleting 0,a. Uniformity requires D_k(y)-D_k(z)=1 on every intact high/low pair, so D_k(y)>=1 at the high point. Hence

    n/2-2 <= sum_{y in G} D_k(y)
             <= sum_{m=1}^k (k-m+1)|G[m]|.

The last inequality counts each event m y=x-i a by its kernel size. For k=6 the torsion bounds give at most 6+10+36+12+50+18=132, whence n<=268, contradicting n>=512. For k=8 the corresponding sum is at most

    8+14+18+20+100+18+98+8=284,

so n<=572. If t_7<=7 the sum decreases by 84 and n<=404. If t_7=49 and t_5=1 the sum decreases by 96 and n<=380. Otherwise t_7=49 and t_5>=5, so n>=4*49*5=980, contradiction. This completes both low sizes for n>=512.

## 6. Exact finite remainder and proof status

All n<=510, reduced sizes k>=6 with |2G|>=3 are already covered by the exact *all-profile* [finite_singleton22.cpp](../sims/finite_singleton22.cpp) scan (compile and run with arguments 510 14 1). Invariant-factor and direction orbit coverage is proved in the [paired-primary manuscript](paired-primary-even-singleton-agent22.md); every target and size is tested, with only necessary singleton integrality and group-sum filters. It produced 502,638,612 profiles and 8,068 positive parity-regime profiles, with **zero** parity positives for n divisible by four. This is the finite remainder needed here; it does not depend on any pair-design filter.

[order_four_margin22.py](../sims/order_four_margin22.py) also checks the eight exact E4 vectors, low-size caps, mass cutoffs and the large-size constant. [Lean scalar checks](../sims/PairedOrderFour22Scalar.lean) kernel PASS nine declarations, one axiom-free; the group character and coefficient bridges and polynomial Newton argument are analytic. No asymptotic or central-size restriction remains. The order-four layer is fully closed in the unique-involution even-size regime; G=C2 x O with O odd remains open at general even k. Independent review and scoped priority pending, no additional original count.
