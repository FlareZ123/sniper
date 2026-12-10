# Agent 10: squared-modulus cubic gate, private-pair geometry and lifted odd-prime cycle constraints

2026-12-10; issue #4426. Author-level structural advances for the residual irregular (3,5) cone profile, not a second original-problem count. Independent review requested. This starts where the previous A13 prime-power and lifted 2-adic notes end.

## 1. Setting and conclusions

Use the A94/A13 notation and the grounded Green identities of [prime-power obstructions](q1-cone-prime-powers-agent13.md). The base has 4u low vertices of degree three and 2u high vertices of degree five. L induces disjoint cycles with adjacency A_L; H induces a simple cubic graph J with adjacency A_J. The 4u-by-2u private-parent incidence R has row sum one and column sum two; RR^T=I+M where M is a perfect-matching adjacency on L. Put x=1/4, y=1/6, t=1/(6u), h=1/(17u), c=12/7, c_L=12u/(9u-2), c_H=6u/(5u-1), b_L=c_L+40/7, b_H=c_H+111/14. The positive definite precision is
```
B=[ L0  -cR ; -cR^T  H0 ],
L0=b_L I-2 A_L, H0=b_H I-(3/2)A_J, P=B^{-1}.
D(z)=(1-t-z)(z+t-h),
U(z,w)=(1-2t)(t-h/2)+(z-t)(w-t).
```
The prescribed diagonal and edge covariances are D and U. For a low vertex i with low neighbors a,b and high parent j,
```
V=P_aj=P_bj=(b_L U(x,y)-cD(y))/4,
T=P_ab=(b_L U(x,x)-2D(x)-cV)/2.
```
We prove:

* For u>=11 the entire base, including J, is triangle-free. For u>=7 two children of the same high parent cannot be distance two on a low cycle; for u>=14 no four-cycle meets L.
* For p>=5, p!=7, r=v_p(9u-2)>=1, the integer-localized matrix lambda(u)I-A_J has at least four Smith valuations >=2r, where
  lambda(u)=(771u^2+45u-32)/(49u(5u-1)).
  The same squared modulus holds for p=2, r=v2(9u-2)>=3. This strengthens the earlier r (odd p) and r+2 (p=2) gates, with a different scalar shift. In particular at u=11 the cubic quotient has >=4 deep nullity modulo 97^2 at lambda=8092.
* At p>=5, p!=7 dividing d=5u-1 we obtain explicit next-order equations on the two-dimensional modal spaces of the qualifying low cycles, including a phase bound for cross-cycle private pairs. For p=3 and r=v3(d)>=2 we obtain an analogous projected congruence involving the internal and cross-cycle private-pair counts.

These are necessary structural conditions. The full irregular-cone conjecture is not resolved by these conditions alone.

## 2. Triangle-free and private-pair geometry

Ground an additional vertex v of the base. Write Q=P_{-v,-v}-P_{-v,v}P_{v,-v}/P_vv, the inverse of the corresponding principal precision. It is entrywise nonnegative (the precision is a positive definite M-matrix). Write c_vw for the edge conductance. For a neighbor w of v the (v,w) and (v,v) equations in BP=I give
```
sum_{z~v,z!=w} c_vz Q_wz
 = G(v,w)
 = [P_vw - c_vw(P_vv P_ww-P_vw^2)]/P_vv.
```
Indeed subtract P_vw/P_vv times the diagonal row equation from the off-diagonal row equation, and isolate the z=w term. All terms on the left are nonnegative. For three mutually adjacent high vertices v,w,z the contribution of z alone is (3/2)(U(y,y)-U(y,y)^2/D(y)). Its excess over G(v,w) is
```
(289u^3-3111u^2+147u+99)/(102u(5u-1)(17u+11)).
```
It is positive for u>=11, since 289u-3111>0. Contradiction. Together with A94's no-triangle-meeting-L theorem this proves the triangle-free assertion.

Suppose low vertices i and j=i+2 on a low cycle share a parent. R^T(e_i-e_j)=0. From the LL block of PB=I,
```
P_LL L0(e_i-e_j)=e_i-e_j.
```
Taking its ith entry and inserting the exact diagonal, consecutive and two-step entries yields
```
P_{i,j+1}=(1-b_L(D(x)-T))/2+U(x,x)
 = -(240975u^4-1712448u^3+955800u^2-166848u+8624)
     /(119952u^2(9u-2)^2).
```
The numerator inside the minus sign has coefficients [240975,5034852,35841042,92102196,36886199] in descending powers of u-7, all positive. This violates entrywise nonnegativity for u>=7. The calculation applies to cycles of length >=5 (four-cycles were already excluded).

If adjacent low vertices i,a have distinct parents j,k joined by a high-high edge, additionally ground i. The prescribed Q_aj is
```
V-U(x,x)U(x,y)/D(x)=(1003u^2-141u-22)/(34u(9u-2)(51u+22)).
```
The three-vertex path a,k,j has precision diagonals b_L,b_H,b_H, edge weights c,3/2. Its endpoint inverse is c*(3/2)/(b_L b_H^2-b_L*(3/2)^2-b_H*c^2). Adding the rest of the grounded network can only increase this entry (Schur complement subtracts an entrywise nonnegative matrix; inverses are nonnegative). The endpoint lower bound minus Q_aj has denominator
```
68u(9u-2)(51u+22)(583743u^3-305123u^2+53108u-3078)
```
positive for u>=14. Its numerator has coefficients [86028075,6019834062,169234181947,2399299974528,17362636186452,54197864614364,27931955187840] in descending powers of u-14, all positive. Contradiction. This rules out the two-low/two-high four-cycle. A four-cycle meeting L has either four low vertices, three low and one high (same-parent distance two), or two low and two high; exactly one low would require two high parents. Thus for u>=14 no four-cycle meets L.

## 3. Squared prime-power obstruction on the cubic quotient

Put d=9u-2, a=1/c_L=d/(12u), E_L=(40/7)I-2A_L, and K_H=H0-c^2 R^T L0^{-1} R. For odd p>=5,p!=7 dividing d, r=v_p(d), a is p^r-integral and E_L integral. In the p-adic ring
```
L0^{-1}=a(I+a E_L)^{-1} = aI mod p^(2r).
K_H = (c_H+111/14-2c^2 a) I -(3/2) A_J mod p^(2r),
```
using R^T R=2I. By A13's cyclic rank lemma and low-spoke pole proof, K_H has at least four elementary-divisor valuations >=3r+epsilon, epsilon=1 for p=17 and 0 otherwise. Reduction modulo p^(2r) preserves the number of Smith exponents >=2r (the number of free primitive kernel directions). Scaling by the p-unit 2/3 gives the claimed matrix and scalar lambda.

For p=2 and r=v2(d)>=3, v2(u)=1, v2(a)=r-3, every entry of E_L has valuation >=1, hence
```
L0^{-1}-aI belongs to 2^(2r-5) M(Z_2).
2K_H = (2c_H+111/7-4c^2 a)I-3 A_J mod 2^(2r)
```
since v2(2c^2)=5. A13's [characteristic-two rank gate](q1-cone-small-primes-agent13.md) proves >=4 valuations >=3r-1 for 2K_H. As 3r-1>=2r, divide by the unit 3. This proves the claimed lift at two as well. In both cases the rational scalar simplifies to lambda(u)=(771u^2+45u-32)/(49u(5u-1)). The denominator is a unit at the indicated primes (at two cancel its common power first). At u=11, lambda=46877/14553, lambda mod 97^2=8092.

The finite computation for u=11 must cover disconnected J as well. It is enough to enumerate connected triangle-free simple cubic graphs of each even size 6,8,...,22, compute the maximum count of Smith exponents >=2 of 8092I-A modulo 9409, then maximize the sum over partitions of 22 into these sizes. The connected census uses nauty geng and checks graph6 inputs, cubic degree, triangle-freeness, connectivity and known independent graph counts. No census conclusion is asserted until it has actually run and its output is recorded. The [exact checker](../sims/cubic_lift10.cpp) performs unit-pivot row/column elimination over Z/(p^k), divides the residual all-p-divisible block by p, and repeats; this computes the required Smith counts without floating-point arithmetic.

## 4. General odd-prime projected lift at the high spoke

Fix p>=5, p!=7, r=v_p(5u-1)>=1, delta=(5u-1)/p^r. Work in the unramified extension containing sqrt(2), with residue field k. Use F=-(44/7)I-2A_L and K_L=L0-c^2 R H0^{-1}R^T. From c_L+12=24(5u-1)/(9u-2), H0^{-1}/p^r=(5/6)delta I mod p, and c=12/7, one obtains
```
K_L=F+p^r S,
S=-120 delta (I+RR^T/49) mod p.
```
Let e be the greatest Smith valuation of K_L. A13 proves e>=2r+epsilon (epsilon=1 for p=17); X=p^e K_L^{-1} is integral, with nonzero symmetric reduction Z. The congruence FX=0 mod p^r implies that Z is supported on qualifying cycles C of length ell_C divisible by the order of alpha=(-11+6 sqrt(2))/7 modulo p^r. Its same-cycle blocks vanish, since diagonal and consecutive prescribed entries are bounded in valuation and two consecutive zero entries propagate by the recurrence. These are A13's original gates.

For each qualifying cycle C, let W_C have two columns alpha^i,alpha^{-i}, indexed cyclically i=0,...,ell_C-1 (use integral lifts in the unramified ring). Let W be the direct sum of these columns, extended by zeros on nonqualifying cycles. Its reduction has full column rank, because alpha and alpha^{-1} are distinct mod p. Recurrence and symmetry give a unique nonzero symmetric modal matrix Zbar with Z=W Zbar W^T over k, with zero same-cycle 2x2 diagonal blocks. The lifted columns satisfy FW=0 mod p^r. Multiply K_L X=p^e I on the left by W^T, divide by p^r and reduce. As F is symmetric and e>r, this gives the exact necessary equation
```
( blockdiag(G_C) -120 delta (W^T W+W^T RR^T W/49) ) Zbar = 0.
G_C = [[0,g_C],[g_C,0]],
g_C = 2(alpha-alpha^{-1}) (alpha^ell_C-1)/p^r mod p.
W_C^T W_C = [[0,ell_C],[ell_C,0]] mod p.
```
To verify G_C, F applied to alpha^i is zero except at the two wrap endpoints, where it equals -2alpha^{-1}(alpha^ell_C-1), 2(alpha^ell_C-1). Pairing after division with the same mode cancels modulo p; pairing with the inverse mode yields g_C. The other diagonal and off-diagonal follow by alpha inversion and symmetry. The sum of alpha^(2i) over a whole qualifying cycle is zero modulo p (geometric series, alpha^2!=1), proving the last identity. All these conditions use the actual private matching, not merely lengths or a modulus-only cycle test.

Moreover if children i in C,j in D of one parent lie on distinct qualifying cycles, the cross-parent restriction of A13 says Z_{C,j}=Z_{D,i}=0. Equivalently, writing w_C(i)=(alpha^i,alpha^{-i})^T,
```
Zbar_CD w_D(j)=0,   Zbar_DC w_C(i)=0.
```
If Zbar_CD has rank two there is no such parent pair. If it has rank one, the admissible endpoints in each cycle lie in one phase class modulo q=ord_k(alpha^2), or there are no endpoints at all: a nonzero modal linear form vanishes only when alpha^(2i) equals a fixed ratio. Hence the number of shared parents across C,D is at most min(ell_C/q,ell_D/q). This strengthens the rank-two-only restriction.

## 5. Projected 3-adic lift

Let r=v3(5u-1)>=2, delta=(5u-1)/3^r, m=r+1. A13 shows e>=2r+2, and the same X=3^e K_L^{-1} has Z supported on cycles whose s_C=v3(ell_C)>=r-1, with zero same-cycle blocks. Here the leading coefficient is
```
K_L=F+3^m S, S=delta(2I-RR^T) mod 3.
```
Indeed (c_L+12)/3^m=8 delta/(9u-2)=2 delta mod 3 and c^2 H0^{-1}/3^m=delta I mod 3 (u=2 mod 3).

Assume all cycles supporting Z have s_C<m. The transfer M0=[[0,1],[-1,-22/7]] has (M0^ell-I)/3^s reducing to a nonzero scalar times M0-I for s=v3(ell)>=1. This follows from M0^3-I=(M0-I)(-22/7+1)M0, and each later tripling multiplies by 3 times a matrix congruent to I mod 3; prime-to-three factors multiply by a matrix whose restriction on the rank-one image of M0-I is a nonzero scalar. Therefore every primitive cyclic solution modulo 3^m reduces to a constant vector, and Z is constant on each cycle-by-cycle block, giving a nonzero symmetric zero-diagonal matrix Zbar over F3.

For a cycle C choose the lift w_i=(alpha^i+alpha^{-i})/2, reducing to one. In Q3(sqrt(2)), v3(alpha-1)=1, v3(alpha-alpha^{-1})=1. Write s=v3(ell), tau=alpha^ell-1. By odd-prime binomial lifting v3(tau)=s+1 and tau/3^(s+1)=(ell/3^s)*2sqrt(2) mod 3. The two endpoint residuals of Fw are
```
(Fw)_0=(alpha-alpha^{-1})tau+O(tau^2),
(Fw)_(ell-1)=2(w_ell-1)=O(tau^2).
```
For s>=1, 2s+2>s+2, so Fw is divisible by 3^(s+2) and
```
w^T Fw/3^(s+2)=ell/3^s mod 3
```
because (alpha-alpha^{-1})/3=sqrt(2) mod 3. Thus pairing K_L X=3^e I with w, dividing by 3^m and reducing gives the projected diagonal correction q_C=ell_C/3^(r-1) mod 3 if s_C=r-1, and 0 otherwise.

Let I_C count private pairs wholly in C, and M_CD count private pairs between distinct support cycles C,D (M_CC=0). Since RR^T=I+M_full, the projection of S on constant cycle vectors is delta times diag(ell_C-2I_C)-delta M. Consequently
```
( diag(q_C + delta(ell_C-2I_C)) - delta M ) Zbar=0 mod 3.
```
Further, Zbar_CD!=0 implies M_CD=0 as an integer, not just modulo 3. In fact P_LH=c K_L^{-1} R H0^{-1} has 3^(e-r)P_LH reducing to a unit multiple of ZR. Prescribed parent/neighbor-parent entries have valuation >=-2 and e-r>=r+2>2, so at each child and its next cycle vertex the corresponding column of ZR vanishes. The same-cycle block is zero; the recurrence forces the cross column to vanish, giving the restriction. For exactly two support cycles the projection in particular gives q_C+delta(ell_C-2I_C)=0 on each; a minimal-valuation cycle must have a nonzero number modulo three of pairs leaving it. If at most three support cycles all have s_C=r-1 and no internal private pairs, the projection is impossible: all diagonals q_C are nonzero (ell_C divisible by three). For two vertices this is immediate; for three, the nonzero support graph of Zbar is a triangle or path (no isolated support vertices), and its full-degree vertex has no allowed off-diagonal M entries. Its row in the projected product cannot vanish.

## Reproduction and limits

[Exact symbolic scalar and recurrence checks](../sims/cone_lift10.py) were run locally. [Lean scalar checks](../sims/ConeLift10.lean) kernel-check triangleGap, privatePairExpansion, privatePairPositive and lambda11Residue; only standard axioms (or none) are reported. The graph-theoretic and p-adic arguments above are analytic, not fully Lean formalized. The older A13 period and rank lemmas are explicitly prerequisites, not re-counted results. The new cubic census checker was locally smoke-tested on K3,3 at 97^2 and on examples at 3^2; a full census is a separate finite computation. No complete source-problem solution or external novelty/priority promotion is asserted.
