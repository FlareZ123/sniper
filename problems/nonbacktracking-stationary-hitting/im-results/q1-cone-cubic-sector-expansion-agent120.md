# Cubic class complements: low-ratio closure and ten additional all-order sectors

**A120, 2026-12-14, issue #5627. Author-level new companion; conditional on the earlier structural bounds.** This does not resolve Breen et al. Q1 and does not change the original-problem count. In the noncomplete locally uniform two-base-degree cone setting, use A123's notation: the chosen class complement F is cubic on X vertices, the other class has Y vertices and complement degree g, with cross degrees a (from chosen to opposite) and b (from opposite to chosen). Set k=Y/X, beta=b/X, u=X-4, v0=Y-1-g. The identities are aX=bY and uv0=(a+1)(b+1).

## Theorem

No such profile exists with k<1/3, or in any of the ten disjoint boxes below (the lower beta boundary is strict; in boxes 1--8 the lower k boundary is strict).

| Box | k interval | beta interval |
|---|---|---|
| 1 | (6,10] | (1/21,1/3] |
| 2 | (10,20] | (1/21,1/4] |
| 3 | (20,30] | (1/21,1/5] |
| 4 | (30,50] | (1/21,1/7] |
| 5 | (50,90] | (1/21,1/12] |
| 6 | (90,120] | (1/21,1/16] |
| 7 | (120,150] | (1/21,1/20] |
| 8 | (150,160] | (1/21,1021/21000] |
| 9 | [1/2,4] | (2/5,11/25] |
| 10 | [2/3,3] | (11/25,9/20] |

The prerequisite proofs used at author level are A123 strict margin/connectedness (dae55f097870ca210cffe4b283791f15c569aa51), A73 density b>X/21 (550826d69ff36465f91c4f98f02b172f61aaf6a8), A27 b>=13 (a34c485e8f6abff74625c1324daf7fe25fc7f049), A57 b<3X/4 and the bounded-g reduction (d2218989a3d1bb9034f9ad53e10288c461d73f80), A57 k>=1/10 (86ad50345f7cfda03aca10a29cdd5f86f291095b) and k>=1/3 for X>=80000 (6175f7704c6fd882c205438335215996dfc64cd2). The sole surviving g<=5000 profile (248,92,1219,3286,2820,465), in order X,b,a,Y,g,v0, is outside every claimed sector. Hence it suffices to handle g>5000. These inputs are not represented here as newly independently accepted.

## 1. Weighted cubic cover bound, reconstructed

Write d=u+a+1, e=v0+b+1, t=1/(X+Y), h=X/(X+Y), w=1/d, v=1/e, eta=1/(h/w+(1-h)/v). Put Gi=1/(1-t-w), Go=1/(1-t-v), ci=1/(1-2w), co=1/(1-2v), c=1/(1-w-v). The exact Green scalars are
```
D=(1-t-w)(w+t-2t eta/(1+eta))
U=(1-2t)t/(1+eta)+(w-t)^2
W=(1-2t)t/(1+eta)+(v-t)^2
Q=(1-t-w)(h+(1-h)w/(1-t))
A=Q-XU; L=Gi+Xci+ac; Lambda=L-3ci
ds=1/L-A; s0=D-U-A-3ci/L^2
K=c^2/[(Go+bc+2v0co)L^2].
```
On the chosen centered space, its precision block is L I-ci L_F. With cross incidence R of size X by Y and Rc=R-aJ/Y, the centered Schur complement S satisfies L I-S >= ci L_F+L^2 K Rc Rc^T: the opposite precision block is bounded above by (Go+bc+2v0co)I. Inverting and using S^-1 >= 2I/L-S/L^2 gives
```
L_V >= ds Pi + K Rc Rc^T,
Pi=I-J/X, V=Z-ci A_F/L^2,
Z_ij=U-P_i,ij on F edges and 0 elsewhere.
```
Here L_V=s0 I-V, ds>0 is A123's strict margin. Trace implies Xs0 >= (X-1)ds+Ka(X-b). For each F edge test e_i+e_j; its cross codegree is at least max(0,2a-Y). Therefore V_ij<=Bc where
```
H=a+max(0,2a-Y)-2ab/X
Bc=s0-(1-2/X)ds-KH.
```
Each row has three weights of sum s0, so Bc>=s0/3>0 and V_ij>=s0-2Bc. Let tau=max(0,2Bc-s0), T=V+tau A_F, S0=s0+3tau. Then T is nonnegative, and Bc L_F-L_V has nonnegative weights. Thus L_T>=ds(1+tau/Bc)Pi, or
```
lambda2(L_T)/S0 >= min(ds/s0,ds/(2Bc)).
```
On the universal cubic covering tree put a nonnegative radial trial a_j on distance j, with zero outside its specified radius. Let c0=1,cj=3*2^(j-1) for j>=1; N=sum cj aj^2, S1=sum cj aj, E=3N-2sum_{j>=1} cj aj a_(j-1). Lifted total weight between successive levels is S0*cj/3 by induction from the constant row sum. Its energy is S0*E/3. Fold to F by square roots of sums of squares in each fiber. Cauchy--Schwarz on the lifted edges over each base edge gives folded adjacency quadratic form at least the lifted one; norm squared is N and folded mass is <=S1. Centering therefore gives the upper bound E/[3(N-S1^2/X)] whenever the denominator is positive.

The new radius-11 integer trial is
```
10000000 9114399 7462753 5651057 4003915 2661414
1652471 946514 487355 213581 69459 9620
N=2359416571524685 S1=1201558327 E=585138707440395
```
Since 27N>100E and 7511(27N-100E)>27S1^2, a lower gap >9/100 excludes every X>=7511. No floating-point argument is used for this bound.

## 2. Exact positivity on the ten boxes

Set n=1/X, alpha=k beta, p=1+alpha, h=1/(1+k), uhat=1-4n. Direct substitution yields
```
t=n h; w=n/(p-3n); v=n uhat/[(beta+n)(p-3n)]
eta=w uhat/[h uhat+(1-h)(beta+n)]
Lhat=n Gi+ci+alpha c; v0hat=(alpha+n)(beta+n)/uhat
Omega=n Go+beta c+2v0hat co
A=w-n/(p-3n)^2-(1-h)w^2/(1-t)+h(1-2t)eta/(1+eta)
ds=n/Lhat-A; s0=D-U-A-3ci n^2/Lhat^2
Bc=s0-(1-2n)ds-n^2 c^2 alpha(1-2beta)/(Omega Lhat^2).
```
The last identity uses beta<=1/2, as holds on all ten boxes. In exact Q(k,beta,n), compute the numerator and denominator of (ds-9s0/100)/n^2 and (ds-18Bc/100)/n^2. The checker uses the independent substitutions k=(l+rx)/(1+x), beta=(s+ty)/(1+y), n=(1/1000)/(1+z), clearing the positive denominator of each homography to its polynomial degree. Expanding by integer binomial convolution yields full coefficient arrays of respective multidegrees (12,8,12), (14,10,13), (16,13,18), (18,15,18). In **each** of the ten closed rectangles, all 1521,2310,4522,5776 coefficients are strictly positive. Full rectangles and positive boundary coefficients also certify upper endpoints, by taking the top-degree coefficients in the respective variable. Exact script: [cone_sector_positivity120.py](../sims/cone_sector_positivity120.py), verified locally. Therefore the lower gap is >9/100 for X>=1000, and every remaining X<7511. This improves the earlier 9050 cutoff for the same target gap and extends it to new sectors.

## 3. New factorization-free necessary prime support

The following sieve is valid for any cubic profile with the above Green/precision identities; it does not depend on either the ratio rectangles or bounded order. Put N=X+Y, M=Xd+Ye, E=M+N, Ji=Nd-N-d, J=Ne-N-e, cd=de-d-e. Raw W and Lambda numerators are
```
Wn=(N-2)M e^2+(N-e)^2 E
Ln=Nd(d-2)cd+(X-3)d Ji cd+a de Ji(d-2).
```
Indeed W=Wn/(N^2 E e^2) and Lambda=Ln/[Ji(d-2)cd]. The positive integer J has prime support contained in the union of prime supports of
```
2, N, d, e, d-2, e-2, cd, E, N-1, Ji, Wn, Ln.
```
Proof: if ell divides J but none of the listed factors, Go=Ne/J has a pole, whereas ci,co,c,Lambda,W are units and D,U,Q are integral at ell. The full opposite diagonal go=Go+bc+v0co has valuation z<0. Let r=nu(co), gamma=nu(c), alpha=nu(ci), lam=nu(Lambda), m=min(nu(D),nu(U),nu(Q)), ex=2gamma-z and C=max(alpha+nu(2),lam). Here z<r=0, ex>C=0 and m>=0. The lifted cubic pole gate proved next gives nu(W)>=-2z+min(r,2gamma+m+alpha-C)>0, contradicting W unit. Accordingly remove each listed factor from J by repeated gcd division; a remainder >1 is a certificate of impossibility without factoring J or computing any resultant. This is intentionally a sufficient exclusion test, not an equivalence or assertion of realization.

For completeness reconstruct the gate (A73/A57, also used in A71/Director). With z<r, the opposite precision divided by go reduces to identity mod ell, so its inverse entries have valuation >=-z, offdiagonal >=r-2z. Its Schur correction E0=c^2 R B_o^-1 R^T has entries of valuation >=ex. Let j be minimum chosen inverse entry valuation. If ex>C and j<m+alpha-C, then j<m, and the leading symmetric residue is supported on F edges with zero row sums. On the three F neighbors of each column vertex the unknown local system has diagonal Lambda, offdiagonal ci on the neighbor-induced subgraph, with known RHS valuations >=min(alpha+m,ex+j), and known sum of the three unknowns of valuation >=m. The neighbor graph is empty, one edge, or a two-edge path (a triangle would give the excluded K4 component).
* If lam<alpha, diagonal dominance at valuation lam forces all leading residues zero.
* If lam>alpha, an isolated entry is controlled by Lambda, and the one-edge block is invertible after scaling by ci. On a two-edge path use the known sum and middle equation, whose difference has coefficient Lambda-ci of valuation alpha; then the endpoint equations with Lambda control both endpoints. In each case j<m+alpha-C and ex>C imply every unknown has valuation >j.
* If lam=alpha, reduce at alpha+j. The zero-sum local system has only possible kernel on a one-edge neighbor pair with Lambda/ci=1: for a path the middle equation and zero sum force either its middle zero or Lambda/ci=1, and I+A_path is invertible at 1. A nonzero edge thus propagates by symmetry into an active triangle. Its third neighbor at each vertex is isolated in the local graph, and both its exterior entry and the sum of the two active entries have valuations >=min(m,ex+j-alpha). Adding/subtracting the three pair sums gives twice each triangle entry, whose valuation is consequently >j even at ell=2.
Contradiction proves j>=m+alpha-C. The opposite inverse equals B_o^-1+c^2 B_o^-1 R^T P_i R B_o^-1, giving nu(W)>=-2z+min(r,2gamma+j) on any internal opposite edge (v0>0). The additional diagonal gate uses gi=Lambda-ci: if nu(gi)<min(alpha,ex), the chosen Schur matrix scaled by gi reduces to identity, giving nu(D)>=-nu(gi). These are valid without graph realization, and the finite terminal witnesses test these exact necessary inequalities.

## 4. Exhaustive finite arithmetic

For each even X, put d0=gcd(X,b), x=X/d0, q=b/d0. All solutions of aX=bY have a=qj,Y=xj. With m=u/gcd(u,b+1), the integrality of v0 is exactly qj=-1 mod m. The boxes give a closed integer interval for j from the ratio bounds (strict lower bounds handled by floor+1); also require Y>=5003. Invert q modulo m or discard if no inverse. Enumerate the resulting arithmetic progression and test positivity, cross degrees, g>5000, Yv0 even and distinct full degrees. No other unproved feasibility filter is used. Even X from 16 through 7510 suffices for boxes: the smaller possibilities violate b>=13 or the elementary degree constraints.

For the low ratio sector, X<80000 by A57, Y>=5003 implies X>15009, and k>=1/10. Use all even X from 15006 through 79999 (slightly enlarged). For speed, enumerate exact divisors d0|X and g0|u. Since k<1/3 implies j<d0/3 and j>=1, d0>=4. Require j>=ceil(d0/10), j>=ceil(5003/x), j<=floor((d0-1)/3), and 13<=b with X/21<b<3X/4. Enumerate q in the resulting interval, satisfying d0 q=-1 mod g0, gcd(q,x)=1, gcd(u,d0 q+1)=g0. Discard m=u/g0>qmax*jmax+1 (the required positive multiple qj+1 cannot reach m); otherwise use the same j progression. Each feasible profile occurs exactly once. This covers all k<1/3, with no numerical cutoff on any independent free parameter beyond the derived bounds.

The C++ certificate [cone_enumerate120.cpp](../sims/cone_enumerate120.cpp) implements both enumerations and the prime-support test. Signed 128-bit intermediates safely cover all raw factors: X<80000, Y<=160X in the boxes with X<=7510, so N,d,e<1.3e6 throughout and the raw numerator terms are bounded by 3*(1.3e6)^6<2^127. The finite sweep returned:

| sector | pairs visited | integral | feasible | support excluded | surviving |
|---|---:|---:|---:|---:|---:|
| low first part | 4743177 | 19528 | 10897 | 10893 | 4 |
| low second part | 18835429 | 57830 | 45899 | 45898 | 1 |
| 1 | 4029485 | 78162 | 68274 | 68237 | 37 |
| 2 | 2854519 | 144555 | 129088 | 129023 | 65 |
| 3 | 2148809 | 99731 | 88848 | 88815 | 33 |
| 4 | 1342849 | 120884 | 107618 | 107582 | 36 |
| 5 | 503575 | 88471 | 79784 | 79760 | 24 |
| 6 | 209825 | 27827 | 24939 | 24935 | 4 |
| 7 | 33637 | 5520 | 5150 | 5150 | 0 |
| 8 | 14001 | 279 | 256 | 256 | 0 |
| 9 | 563843 | 5511 | 4377 | 4376 | 1 |
| 10 | 141148 | 1122 | 830 | 830 | 0 |

All 205 survivors are eliminated using [cone_gates120.py](../sims/cone_gates120.py), exact Python Fraction arithmetic. First exclusion counts: 64 trace-or-row, 131 weighted cover, 7 signed-star, 1 diagonal pole, 2 W pole, none unresolved. The signed-star test is A73's: a nonnegative vector has y^T V y >= (23/40)s0||y||^2 and (sum y)^2/||y||^2 <=39/10. If an edge weight >=23s0/40, use its endpoints. Otherwise every weight >-3s0/20 by the cubic row sum. In a triangle-free graph take a star with values 1,1/sqrt(3); in a triangle use 1 on the triangle and 3/20 on its distinct external neighbors. The triangle's total external weight is at most 69s0/40, and at most three external edges have negative weight; numerator/norm gives >=2363/4090 s0>23s0/40, with mass ratio <39/10. Center and use entrywise nonnegativity of RR^T and of complementary-incidence Gram, each with its known diagonal, to obtain the necessary test
```
(17/40)s0 >= (1-39/(10X))ds
 +max(0,Ka(1-(39/10)beta), K(Y-a)(1-(39/10)(1-beta))).
```
The three terminal pole witnesses (X,b,a,Y,g,v0; prime) are (528,97,2619,14256,13765,490;3), diagonal; (642,123,2870,14980,14421,558;5), W; (648,87,3219,23976,23535,440;2), W. Each prime is verified by complete trial division. The script includes additional optional established gates, none of which is used in this new sweep.

Replay (from sims, g++ and Python 3/SymPy):
```
python cone_sector_positivity120.py
g++ -O3 -std=c++17 cone_enumerate120.cpp -o /tmp/cone120
/tmp/cone120 0 15006 79999 > /tmp/low.tsv
for i in $(seq 1 10); do /tmp/cone120 "$i" > "/tmp/box$i.tsv"; done
python cone_gates120.py /tmp/low.tsv /tmp/box{1,2,3,4,5,6,7,8,9,10}.tsv
```
Require the output residual list to be empty and exact totals as above (the combined low counts are sums of the two displayed runs). Complete local execution passed, including all ten exact coefficient arrays; no end-to-end Lean claim. The proofs of the pole and spectral gates have been independently reconstructed; inherited bounded-g and fixed-b exclusions remain dependencies. The unresolved cubic X248 profile is outside the boxes. Remaining higher ratios/high cross-density sectors and arbitrary higher complement degrees are not claimed. A valuable next step is a stronger uniform rank or trace obstruction when k becomes very large and the normalized spectral-gap method weakens.
