# Agent 13: two-cycle necessity and arithmetic exclusion for the mean-four (2,3,7) cone

2026-12-10; issue #4426. Author-level companion to [A94's low-degree rigidity](q1-cone-low-degree-agent94.md), using the grounded Green characterization. Not a new original-problem count.

## Results

Suppose a noncomplete locally uniform cone has mean base degree four, and the base uses degree two, with maximum degree at most seven. Write N for the base order, L for the number of degree-two vertices, A for degree-three vertices adjacent to degree two, B for the other degree-three vertices, H for degree-seven vertices. Then:

* A=2L, 3H=4L+B, 3N=13L+4B. The subgraph induced by degrees two and three is L disjoint three-vertex paths plus disjoint cycles of type B.
* There must be **at least two distinct B cycles**. In particular all profiles with only type A degree-three vertices, or with a single B cycle, are impossible at every order.
* Write d=7N-8. Necessarily v_5(d)<=1. For each p>=11 with r=v_p(d)>=1, at least two B cycles have lengths divisible by the order of beta=(-3+4i)/5 modulo p^r (in the unramified ring containing i, or equivalently the quadratic algebra with i^2=-1). For r=v_3(d)>=2, at least two B cycles have lengths divisible by 4*3^(r-1). For r=v_2(d)>=5, at least two B cycles have lengths divisible by 2^max(0,r-5).
* No triangle meets a degree-three vertex; a B cycle cannot have length four when N>=10, or length five when N>=40. The explicit real conditional-path bound below imposes a further minimum cycle length.
* These conditions exclude every base order below 42 and, by an exact period-packing calculation, 3625 of the 9993 orders 8<=N<=10000. The survivors are necessary possibilities only; no graph is constructed.

For the previously studied (3,5) profile, the prime-power results in [A13](q1-cone-small-primes-agent13.md) also imply at least two distinct L cycles at every order: with at most one, 5u-1 has no prime divisor except 2 with exponent at most two, contrary to u>=4. (The earlier 7-adic obstruction excludes a factor 7.)

## 1. Structure and block precision

The local reciprocal equation of A94 and its degree-two analysis force the listed profiles. Specifically each degree-two vertex has two degree-three neighbors; an A vertex has one degree-two and two degree-seven neighbors; a B vertex has two B and one degree-seven neighbor; a degree-seven vertex has three degree-three and four degree-seven neighbors. Degree-four vertices, if present, would have only degree-four neighbors by the exact reciprocal profile enumeration for maximum degree seven; a noncomplete locally uniform cone cannot have a regular base component by [A94](q1-cone-cycles-agent94.md). Counting the cross incidences gives 3H=4L+B; total size N=3L+B+H gives 3N=13L+4B, and H=(N+L)/4. Also L>=1, H>=5.

Use the same notation for the grounded precision and inverse as in the earlier notes, with t=1/N, h=t/3, and reciprocals z=1/3, x=1/4, y=1/8 for base degrees 2,3,7. Set c=8/5, e=12/5, f=4/3 for the conductances on 3--7, 2--3, 7--7 respectively; 3--3 conductance is 2. The spoke conductances are
```
c2=3N/(2N-3), c3=4N/(3N-4), cH=8N/(7N-8).
```
Let R be the incidence matrix of the low-high edges, with row sums 0,2,1 on degree-two,A,B, and column sum three. Let J be the 4-regular graph induced by the high vertices. In low-high order the precision is
```
[ L0       -cR ],
[ -cR^T    H0  ],  H0=(cH+152/15)I-(4/3)A_J.
```
The low block is a direct sum of path blocks with endpoint diagonal c3+28/5, center diagonal c2+24/5, off-diagonal -12/5, and cycle blocks (c3+28/5)I-2A_C. The required inverse entries are D(a)=(1-t-a)(a+t-h) on a vertex of reciprocal a, U(a,b)=(1-2t)(t-h/2)+(a-t)(b-t) on each edge. In particular high-high edge entries equal W=U(y,y).

At d=7N-8=0, c3=-8 and c2=-24/5. The low-block limit L_* has path blocks
```
(-12/5) * [[1,1,0],[1,0,1],[0,1,1]],
```
whose inverse entries are all +/-5/24, and cycle blocks -(12/5)I-2A_C. The exact shifts and required entries are
```
c3+8=4d/(3N-4), c2+24/5=9d/[5(2N-3)],
W=(3d^2+832d+192)/(192(d+8)^2),
D(x)=(3d-4)(3d+80)/(48(d+8)^2),
U(x,x)=(3d^2+160d-480)/(48(d+8)^2).
```

## 2. The two-cycle mechanism for primes p>=11 and p=3

Fix p>=11 dividing d, r=v_p(d). The high spoke pole gives H0^(-1) in p^r M(Z_p). The low Schur complement K=L0-c^2 R H0^(-1)R^T is integral, congruent to L_* modulo p^r. Its inverse is P_LL, and
```
P_HH=H0^(-1)+c^2 H0^(-1) R^T K^(-1) R H0^(-1).
```
W is a unit (at d=0 it is 1/64). If E is the greatest elementary-divisor valuation of K, the last identity forces E>=2r. Thus X=p^E K^(-1) is integral with nonzero symmetric reduction Z. The congruence L_* X=0 mod p^r implies zero rows in Z on all path blocks, as their inverse is integral. On a cycle it gives the recurrence 5x_(j-1)+6x_j+5x_(j+1)=0. Its roots beta and beta^(-1) are distinct units modulo p. Over the unramified valuation ring containing them, every solution is a linear combination of their powers. A nonzero modulo-p cyclic solution of length ell modulo p^r requires beta^ell=1 mod p^r; otherwise both coefficients are divisible by p. This is precisely the order condition. Finally Z restricted to the same cycle in both indices is zero: every column indexed on that cycle has two consecutive zero entries by the prescribed diagonal/edge entries of P_LL, which are integral, and the recurrence propagates the zeros. Nonzero symmetric Z therefore needs two distinct qualifying cycles.

For p=3 and r>=2, the high pole still dominates the other coefficients (which have valuation at least -1), and the shifts above and c^2 imply K=L_* mod 3^r. The path inverse entries have valuation -1, so X has zero path rows modulo 3. W is a unit: the numerator term 192 has valuation one and the other terms have larger valuation. The required D(x),U(x,x) have valuation at least -1; E>=2r again ensures same-cycle blocks vanish. The two roots are distinct in the unramified quadratic extension of Q_3, where i^2=-1; beta reduces to -i, of order four. Moreover beta^4-1=(-1152+336i)/625 has valuation exactly one. Binomial expansion shows that the order lifts by a factor three at each successive power of 3, giving 4*3^(r-1). Thus the same two-cycle mechanism applies.

## 3. The 5-adic exclusion and 2-adic periods

For p=5 and r>=2, N is a unit and 2N-3 has valuation one (its limit at d=0 is -5/7). The high pole gives H0^(-1) in 5^r M(Z_5), and v_5(c)=-1. By the shifts, 5K is integral and congruent to 5L_* modulo 5. All normalized path blocks are invertible modulo 5 (the displayed inverse gives this); all normalized cycle blocks are as well, since they are -12I-10A_C. Consequently P_LL=K^(-1) belongs to 5 M(Z_5). The high inverse formula then makes P_HH divisible by 5, contradicting the unit W. Hence v_5(d)<=1.

For p=2 and r>=5 one has v_2(N)=3, cH of valuation 6-r, strictly below the minimum valuation two of the other high-block coefficients. Therefore H0^(-1) has entries of valuation at least r-6. Since c has valuation three, the low Schur correction has valuation at least r. Both exact shifts have valuation at least r. Set K'=K/2, an integral matrix congruent to L_*/2 modulo 2^(r-1). The high inverse formula, with P_LL=K'^(-1)/2, gives a correction of valuation at least 2r-7-E, where E is the maximum elementary-divisor valuation of K'. But W has valuation -6 and the first high inverse term has valuation at least -1, so E>=2r-1.

Set X=2^E K'^(-1). It has a nonzero symmetric reduction Z. The normalized path inverse (2 L_*^(-1)) has entries of valuation -2; hence X has zero path rows modulo 2. On cycles it satisfies the above recurrence modulo 2^(r-1); the leading block on each same cycle vanishes modulo 2 because D(x),U(x,x) have valuations -4,-5, while E+1>=2r. The two-by-two transfer matrix M=[[0,1],[-1,-6/5]] has the following elementary-divisor valuations for M^ell-I:
```
(v_2(ell), v_2(ell)+4).
```
Indeed M-I has a unit entry and determinant 16/5; M^2-I has minimum valuation one and determinant valuation six, using det(M+I)=4/5. M^2+I=(-6/5)M has valuation one times a unit matrix, so doubling once more raises both valuations by one. Once M^ell-I is divisible by four each subsequent doubling also raises both valuations by one, by factoring M^ell+I=2(I+(M^ell-I)/2). Multiplying ell by an odd number preserves valuations because the sum-of-powers factor is invertible modulo 2 (M has unipotent reduction). A nonzero modulo-2 initial vector solving the recurrence modulo 2^(r-1) thus requires v_2(ell)+4>=r-1. Nonzero Z again forces two distinct qualifying cycles.

If there were at most one B cycle, the restrictions above would imply d divides 2^4*3*5=240: no prime >=11 divides d, 7 never divides d, and the 3-, 5-, 2-exponents are at most 1,1,4. The only divisor d of 240 with d=7N-8 and N>=8 is 48, giving N=8. But 3N=24=13L+4B is impossible with L>=1, B>=0 (L=1 makes 24-13 nondivisible by four; larger L is too big). This proves the unbounded two-cycle necessity.

## 4. Local real constraints

Put b=c3+28/5, v=U(x,x), q=D(x). On a B vertex with two B neighbors and one H neighbor, the three off-diagonal precision equations determine the two equal B--H second-step entries V and the B--B second-step entry T:
```
V=(b U(x,y)-c D(y))/4=(N^2+60N-64)/(96N^2),
T=(b v-2q-cV)/2=(15N^3+312N^2-976N+640)/(240N^2(3N-4)).
T-v=-(15N^2-66N+88)/(120N(3N-4)),
V-U(x,y)=-(N-8)/(48N).
```
The quadratic in the first difference has negative discriminant and positive leading coefficient; the second is nonzero for N>8. Thus no triangle meets B. At an A vertex the potential triangle would involve its two H neighbors. Their second-step entry is (b U(x,y)-c D(y)-(12/5)Vzy)/c with Vzy=(b U(x,z)-(12/5)D(z))/(2c). Subtraction of U(y,y) yields -(3N^2-68N+52)/(96N(3N-4)), never zero for integer N (discriminant 4000). The degree-two vertices' neighbors are type A and not adjacent. Hence no triangle meets degree two or three.

As in the earlier short-cycle proof, the inverse of the Green submatrix on an entire cycle has nonpositive off-diagonal entries (Kron reduction). For a four-cycle its opposite entry has the sign of 2v^2-T(q+T); for a five-cycle its second-step entry has the sign of v^2+vT-T^2-qT. The explicit positive-denominator numerators are respectively
```
225N^5-2385N^4-588N^3+32208N^2-64192N+35840,
225N^5-9270N^4+17568N^3+50592N^2-144128N+87040,
```
with denominators 7200N^3(3N-4)^2 and 28800N^3(3N-4)^2. The shifted polynomials at N=a+10 and N=a+40 have all positive coefficients; hence the claimed exclusion thresholds.

Finally grounding a B vertex i gives conditional inverse entry between its two B neighbors
```
G=T-v^2/q=(36N^2-47N-48)/(15N(3N-4)(3N+8)).
```
The remaining cycle path of length ell-1 vertices has diagonal b>4 and off-diagonal -2. If d0=1,d1=b,dj=b*d_(j-1)-4*d_(j-2), its endpoint Green entry is 2^(ell-2)/d_(ell-1). The full conditional Green entry is at least this, by the nonnegative Schur correction on the path (or inverse monotonicity for principal M-matrices). Thus ell must satisfy G>=2^(ell-2)/d_(ell-1); the right side decreases strictly with ell, as d_j/d_(j-1)>2 inductively.

## 5. Exact order sweep and limitations

For each N, the largest possible B count subject to L>=1, H>=5 and the integer class equations is attained at the least L congruent to -N modulo four with L>=20-N. The script [cone_mean4_13.py](../sims/cone_mean4_13.py) computes all prime-power periods by exact modular powering and the minimum total cycle cost by the same two-demand subset dynamic program as the preceding (3,5) proof. Include period 1 to impose at least two cycles even if all other demands are absent. A cost greater than B excludes the order; the real path bound and short-cycle conditions are imposed on all cycles. The exact sweep 8..10000 yields 9 size exclusions, 400 exclusions by the factor 5^2, 3216 by the cycle budget, 6368 survivors; first survivor 42. The degree profiles, p-adic and graph arguments are written proofs; the finite sweep is exact arithmetic, not a census of graphs and not a claim that survivors exist.

The full mean-four and (3,5) profiles remain open. No external-priority promotion or independent review is claimed.