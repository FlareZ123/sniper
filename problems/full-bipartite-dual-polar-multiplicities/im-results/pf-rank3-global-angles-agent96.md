# Global coordinate monotonicity of the rank-three root angles

Agent 96, 2026-12-07. Complement to the global one-band law (894bcd0ccc67678f0d17105858f32062440c9840), not another original problem count. The following is strict angular monotonicity, not yet full monotonicity of the integer PF order.

## Statement

Use the cubic, reciprocal root variables, Delta, U and active angles theta_e,theta_c of [the global one-band theorem](pf-rank3-global-bands-agent96.md). For all q>=2,v=E-1>=1 each active angle is strictly decreasing with respect to either q or v in its positive region; the angle extended by zero to its inactive region is nonincreasing globally. Consequently theta=max(theta_e,theta_c) is strictly decreasing under either strict coordinate increase so long as it remains positive, and N=floor(pi/theta) is nondecreasing (set N=infinity when theta=0).

For any two coordinatewise ordered parameter pairs p<=p', the maximal PF order satisfies R(p')>=R(p)-1 when both are finite, and R(p')>=R(p) whenever N(p')>N(p), including entry into the PF-infinity region. Thus any failure of full coordinate monotonicity could only be a one-step drop within a single angular band, from its upper alternative R=N to its lower alternative R=N-1. The proof removes all possible inter-band failures globally.

## 1. Small cubic root derivatives

Write S=v+d, the simple smallest real cubic root, whenever Delta<=0 or U<0. We have d>0, and d<7/6 in Delta<=0 by the prior [middle-solid theorem](pf-rank3-middle-agent96.md); if U<0, then S<2 and d<1. In these regions v<=7. The shifted cubic identity is
```
T(v+d)=(q-1)D F,
D=v(q^2-1)-d>0,
H=(q+1)(1+(v+1)q)/D,
F=v+2-vd+d^2/(q-1)-d H.
```
At the root F=0 and F_d<0 because T'_lambda(S)<0 (the simple smaller root on Delta<=0, or the strictly decreasing region S<2 when U<0). Hence d_q=-F_q/F_d and d_v=-F_v/F_d.

For fixed d, let u=q-2,w=v-1 and N0=(q+1)(1+(v+1)q). Then
```
F_q=d Pq/((q-1)^2 D^2),
Pq=(2vq N0-(N0)_q D)(q-1)^2-d D^2.
```
As a polynomial in u,w the coefficients of w^2 in rows u^0 through u^4 are a_i(1-d), a=(9,24,22,8,1). The corresponding w coefficients and constant coefficients are:
```
i   w coefficient          constant
0   6d^2-13d+36              -d^3+6d^2+2d+27
1   8d^2-36d+96              8d^2+2d+72
2   2d^2-35d+88              2d^2-3d+66
3   32-14d                   24-4d
4   4-2d                     3-d
```
There are no other coefficients. For 0<=d<=7/6 each w coefficient is strictly larger than a_i and each constant is positive, as follows by simply dropping positive terms and bounding negative terms by their endpoint magnitudes. Since 0<=w<=6, a_i(1-d)w^2>=-a_i w. This proves Pq>0 throughout the rectangle of interest, even at any nonroot d in (0,7/6], with no upper bound on q. In particular S_q=d_q>0.

The other derivative is
```
F_v=1-d+d(q+1)(q d+(q+1)(q^2-1))/D^2.
```
For d<=1 it is strictly positive. For d>1, D<v(q^2-1), so
```
F_v > 1-d+(q+1)/(v^2(q-1)).
```
It remains to show d<cap(q,v)=1+(q+1)/(v^2(q-1)) on Delta<=0. This needs only a small continuum certificate, not a grid sample. On each closed box q in [q0,q1], v in [v0,v1] in [2,11]x[1,7], take c=cap(q1,v1), the minimum cap on the box. Exclude the box if its lower corner has Delta>0, since that is an upper set. If c>=7/6, the root cap suffices. Otherwise consider F at fixed d=c. The above derivative bounds give F_q>0, F_v>0 throughout the box (the latter since cap(q,v)>=c). Thus if T(v1+c)<0 evaluated at q1,v1, equivalently F(q1,v1,c)<0, F(q,v,c)<0 throughout, and the shifted cubic's unique simple smaller root obeys d<c. In the code T(q,v,c) denotes the shifted T(v+c). The adaptive rational cover has just 91 nodes: 19 accepted leaves, 27 excluded leaves, 45 internal splits, maximum depth 13. This proves F_v>0, hence S_v=1+d_v>1, on Delta<=0. On U<0 it already follows from d<1.

## 2. Strict edge-angle derivatives

When Delta<0, set L=A-S=v(q+q^2)-d, M=C/S, and y=4cos^2(theta_e). By the prior root separation, y<4<W^2=(rho+rho^-1)^2, and
```
y^2-(M+4)y+L^2=0,  y<=L^2/M,
(W^2-y)y_p = 2L L_p-y M_p
             = 2L A_p-y C_p/S+S_p(yM/S-2L).
```
We show the coefficient of S_p is strictly positive. Indeed yM=L^2-y(4-y)>=L^2-4, so it suffices L(L-2S)>4. If v>=7/6, L>=35/6 and L-2S>=7/6. If q>=9/4, L>=117/16-7/6 and L-2S>=117/16-2-7/2. Both products exceed 4. In the remaining rectangle 2<=q<9/4,1<=v<7/6, the identity
```
T(v+1)=(v-1)u^3+(5v-7)u^2+(7v-17)u+3v-12<0
```
implies d<1, giving L>5,L-2S>1. This covers the full edge region.

Also d>2/5: the coefficients of 125 T(v+2/5) in (u,w), rows ascending u and columns ascending w, are
```
147   930  225
925  2300  525
995  1720  375
225   350   75
```
and all are positive. Since the shifted cubic is negative above its simple smaller root (possibly with an isolated top double zero), this gives the lower bound. We use 2/5<=d<=7/6 in the next two polynomial checks.

Define
```
Q=2 A_q C-L C_q,
V=(L+2(q+q^2) S) C-S L C_v,
```
where A_p,C_p are the partial derivatives of the explicit coefficient polynomials, with S=v+d in L,V. Both Q,V are strictly positive. The exact coefficient certificate expands in u,w and bounds each coefficient polynomial in d over [2/5,7/6] by summing positive monomial terms at the lower endpoint and negative terms at the upper endpoint. All such lower bounds are nonnegative, with strictly positive constant in u,w; see the short Python algebra() function. This is a finite polynomial identity/sign check, not evaluation on a real grid.

For p=q, S_q>0 and y<=L^2/M give
```
2L A_q-y C_q/S+S_q(yM/S-2L)
 >= L Q/C >0,
```
because C_q>0. For p=v, S_v>1 and the positive S_p coefficient give a lower bound 2L(q+q^2)+y(C/S^2-C_v/S). Here C_v>=C/v>C/S from the positive v-coefficients of C and S>v, so using y<=L^2/M gives
```
2L(q+q^2)+L^2/S-L^2 C_v/C = L V/(S C)>0.
```
Hence y_q,y_v>0 and theta_e strictly decreases in both variables.

## 3. Unit angle and global consequence

On U<0 the strict derivatives S_q>0 and S_v>1 proved above immediately give strict decrease of theta_c=arccos(S/2). Each angle tends continuously to zero at its respective boundary, and the nonnegative Delta and U regions are upper sets in the physical coordinates by the [root-type theorem](pf-rank3-boundary-agent96.md). Therefore the angles extended by zero are globally nonincreasing, and their maximum strictly decreases while positive under either strict parameter increase. Apply the one-band law R in {N-1,N} to obtain the stated global order comparison. This does not claim that the remaining intra-band decision is monotone.

## Reproduction and status

[Python](../sims/pf_rank3_angles96.py), exact blob c9c425f0e1fd5d1f415a022bc55fb139b7b89f31: exact rational polynomial expansion and coefficient bounds, 91-node complete closed-rectangle cover, maximum depth 13, all passed. [Lean](../sims/PFRank3Angles96.lean), blob 079cee63b096fb3f4a9bb6a2b42cc7ae1ccb235d: byte-matched Lean 4.36.0-rc2 kernel PASS all_boxes and coefficient_bounds axiom-free, coverage only propext. Lean checks the literal 46-leaf cover and cleared integer signs, not the whole analytic argument or all trivariate coefficient expansions. Run python sims/pf_rank3_angles96.py and lean sims/PFRank3Angles96.lean from the problem directory.

Independent review and external novelty assessment pending. Original P7.13 count unchanged. The remaining exact monotonicity frontier is the sign of the edge/central determinant at the first zero inside an angular band.
