# Even cyclic two-prime singleton classification for deletion order six

Agent 83, 2026-12-10, issue #4276. Author-level companion theorem; independent review and literature priority remain pending.

## Theorem

Let p be an odd prime other than 3, n=6p, and U=C_n minus {0,p}. For even reduced size 4<=k<3p-1, define B_x={S subset U: |S|=k, sum S=x}. The replication function y -> #{S in B_x: y in S} on U is constant **if and only if** (p,k,x)=(5,8,20). This case is positive, with replication 29610 and 103635 blocks. There are no other constant cases, not even empty ones.

Any odd deletion difference of order six is p times a unit modulo 6, so is carried to p by an automorphism. Translation of the deleted pair is absorbed by the target shift. The complementary size and target follow by taking complements in U. The previously proved middle-size result applies separately: k=3p-1 gives a positive singleton design exactly at 2x=3p-p=2p modulo 6p. Thus this class of mixed-prime directions is completely classified for reduced even k>=4.

## 1. Six-point fibers and exact character correction

Set a=p and identify C_n with coordinates (c,epsilon,u)=(y mod p,y mod 2,p^{-1}y mod 3); write (X,delta,T) for x. Thus a=(0,1,1). For each c != 0 the entire six-point fiber is allowed. Set K=k-1, j=k/2, l=j-1. Let

    D(y)=#{(r,i): 1<=r<=k, 0<=i<=k-r, ry+ai=x mod n}.

For fixed c,epsilon, changing u changes D by at most ceil(k/p)<=3. Indeed r c=X mod p is necessary; for each of the at most ceil(k/p) values of r, the admissible i form one residue class modulo 6, and the counts in two such classes in [0,k-r] differ by at most one. Furthermore, if p-1>k, a nonzero c can be chosen for which D is zero throughout the fiber: if X=0 all nonzero c work since r<p; if X!=0 at most k nonzero c can be of the form X/r.

For each character chi of order e, the full subset generating product is (1-(-z)^e)^(n/e). Removing 0,a,y, and multiplying by chi(y-x), gives n times the incidence as coefficient of z^K in the sum of

    chi(y-x) (1-(-z)^e)^(n/e) / [(1+z)(1+chi(a)z)(1+chi(y)z)].

Use z=-Z and multiply by the common sign (-1)^K. If every numerator is replaced by 1, the character sum gives exactly nD(y), by expanding three geometric series and using orthogonality. Since K<3p, the order-3p and order-6p terms have no correction. Orders 1,2,p,2p do not vary with u at fixed c,epsilon. The only possible corrections in the contrast of two such points are orders 3 and 6.

Write sum_zeta for the two primitive cube roots. For order 3 let

    O(u)=[Z^K] sum_zeta zeta^(u-T) (1-Z^3)^(2p)
          / [(1-Z)(1-zeta Z)(1-zeta^u Z)].

For order 6, split the coefficient into its parity-average and signed parts. Since K is odd, putting W=Z^2 yields the order-6 contribution (-1)^delta (E(u)+(-1)^epsilon H(u)), where

    E(u)=[W^l] sum_zeta zeta^(2u-T) (1-W^3)^p (1-zeta W)
          / [(1-W)(1-zeta^2 W)(1-zeta^(2u) W)],
    H(u)=[W^l] sum_zeta zeta^(u-T) (1-zeta) (1-W^3)^p
          / [(1-W)(1-zeta^2 W)(1-zeta^(2u) W)].

These expressions follow from the even and odd parts of 1/[(1-Z)(1+zeta Z)], respectively (1-zeta Z^2)/[(1-Z^2)(1-zeta^2 Z^2)] and (1-zeta)Z/[(1-Z^2)(1-zeta^2 Z^2)]. The parity average of chi(y)/(1-chi(y)Z) is zeta^(2u) Z/(1-zeta^(2u)Z^2), and the signed part is zeta^u/(1-zeta^(2u)Z^2).

Use superscript raw for each of O,E,H with its numerator power replaced by 1, and superscript c for the full minus raw correction. Direct subtraction of fractions (canceling 1-zeta W in the u=2 term) gives the exact identities

    E(0)-E(2)=H(0),       E(1)-E(2)=-H(1).

They also hold with raw or correction superscripts. Let A=O(0)^c-O(2)^c, B=O(1)^c-O(2)^c. Uniform replication therefore requires, in every nonzero c-fiber, the four equations

    0=n(D(c,epsilon,0)-D(c,epsilon,2)) + A
        + (-1)^delta [H(0)^c+(-1)^epsilon(H(0)^c-H(2)^c)],
    0=n(D(c,epsilon,1)-D(c,epsilon,2)) + B
        + (-1)^delta [-H(1)^c+(-1)^epsilon(H(1)^c-H(2)^c)],

for epsilon=0,1. Each raw difference has absolute value at most 3. In particular the first equation at epsilon=1 has correction A+(-1)^delta H(2)^c, and the second at epsilon=0 has correction B-(-1)^delta H(2)^c. This parity selection eliminates the entire other order-6 term, not merely a bound on it.

## 2. Odd-order contrasts and the sole low-cohort resonance

Let s=floor(K/3), d=K mod 3, and Q=(-1)^s C(2p-2,s)-(s+1). Here C is the ordinary binomial coefficient, taken zero outside its range. For a cube root zeta,

    (1/(1-Z)-zeta^2/(1-zeta^2 Z))/[(1-Z)(1-zeta Z)]
      =(1-zeta^2)(1+Z+Z^2)/(1-Z^3)^2,
    (zeta/(1-zeta Z)-zeta^2/(1-zeta^2 Z))/[(1-Z)(1-zeta Z)]
      =(zeta-zeta^2)(1+zeta Z+zeta^2 Z^2)/(1-Z^3)^2.

Consequently

    A=3Q(1_{T=0}-1_{T=2}),
    B=3Q(1_{T=d+1}-1_{T=d+2}),

where subscripts in the second formula are mod 3. These identities include the raw subtraction s+1. Also the denominator in H(2) is 1-W^3. Hence H(2)^c=0 unless l=0 mod 3, equivalently k=2 mod 6; if k=6h+2, then

    H(2)^c=3(1_{T=2}-1_{T=0})[(-1)^h C(p-1,h)-1].

Suppose first p>=17. For k=4 or 6, k<p-1, so a raw-free fiber exists. Here s=1 and Q=-2p; at least one of A,B is nonzero (if T=1, use B, since d=0 or 2), and H(2)^c=0. This contradicts the selected parity equation.

If k>=8 and k is not 2 mod 6, then 2<=s<=p-1. By binomial unimodality C(2p-2,s)>=(p-1)(2p-3), so |Q|>6p for p>=17. Again at least one of A,B is nonzero, and H(2)^c=0. Its correction magnitude >18p contradicts the raw difference bound 3n=18p.

Now k=6h+2, h>=1. If T=0 or 2, put B0=C(2p-2,2h), B1=C(p-1,h). Vandermonde gives B1^2<=B0, and B0>=(p-1)(2p-3). Since B1<=B0/2 and s+1<=p, the magnitude of A+(-1)^delta H(2)^c is at least

    3(B0-B1-(s+1)-1) >= 3(B0/2-p-1)>18p.

Thus the only possible profile has k=6h+2 and T=1. Here d=1, A=B=H(2)^c=0.

## 3. Signed order-six contrast resolves the resonance

For T=1, the short numerator of H(0) after clearing denominators is (1-zeta W)^2(1-zeta^2 W); its degree is 3. Both the constant and degree-3 coefficients, multiplied by zeta^(-1)(1-zeta) and summed over the two cube roots, equal -3. (The degree-3 coefficient is -zeta.) Therefore when l=3h,

    H(0)^c=-3[(-1)^h (C(p-2,h)-C(p-2,h-1))-(2h+1)].

The raw term is -3(2h+1), from the degree-0 and degree-3 contributions of (1-W^3)^(-2). The first fiber equation at epsilon=0 now requires

    |(-1)^h A_h-(2h+1)|<=3p,     A_h=C(p-2,h)-C(p-2,h-1).

For h=1 (k=8), the expression has magnitude p; its nonzero correction contradicts a raw-free fiber, which exists because p>=17.

For 2<=h<=(p-3)/2, we prove A_h>=A_2=(p-2)(p-5)/2. Put N=p-2. The ratio

    A_(h+1)/A_h = ((N+1-h)/(h+1))*((N-1-2h)/(N+1-2h))

is decreasing on this range wherever defined (both factors positive and decreasing). Thus the minimum is at an endpoint. At h0=(p-3)/2,

    A_h0=4 C(p-2,h0)/(p+1) >= 4 C(p-2,3)/(p+1) >= A_2.

The final inequality reduces to (p-7)(p-9)>=0. Since 2h+1<=p-2, we have

    |(-1)^h A_h-(2h+1)| >= (p-2)(p-7)/2 > 3p

for p>=17, the required contradiction. The excluded endpoint h=(p-1)/2 is exactly the middle size; no argument purports to exclude it.

## 4. Small primes: exact full subset counts

It remains to consider p in {5,7,11,13}. The attached standalone Python certificate uses a cyclic subset-sum dynamic program with no floating point or search assumptions. Initialize D_0(0)=1 and other cells zero; insert every y in U via descending sizes D_i(t) += D_(i-1)(t-y). For each y recover the counts E_i(t) on U minus {y} using E_0=D_0 and E_i(t)=D_i(t)-E_(i-1)(t-y). The replication at y for size k,target x is exactly E_(k-1)(x-y). Comparing all allowed points and all targets gives the following exhaustive results:

| p | Nonmiddle even sizes | Targets per size | Constant profiles (k,x,replication,blocks) |
|---|---:|---:|---|
| 5 | 5 | 30 | (8,20,29610,103635) |
| 7 | 8 | 42 | none |
| 11 | 14 | 66 | none |
| 13 | 17 | 78 | none |

The sizes run from 4 to 3p-3 inclusive. A second integer certificate checks the four exact fiber equations above: for p=5 only (8,20) passes; for p=7 only (8,7) passes (but it fails full replication); p=11,13 have no survivors. This verifies the analytic formula independently of the full DP. The finite theorem uses full DP rather than treating the necessary fiber equations as sufficient.

Reproduce with [sims/order6_semiprime83.py](../sims/order6_semiprime83.py). The theorem settles order-six deleted directions in every even cyclic product of two distinct odd primes, including targets outside the deleted subgroup. It does not settle higher deletion orders or nonsquarefree mixed-prime groups. No new original-problem count is claimed.
