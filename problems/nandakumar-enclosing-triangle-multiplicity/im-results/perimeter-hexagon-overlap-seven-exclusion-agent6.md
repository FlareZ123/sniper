# Two positive components cannot give seven minima on a strict hexagon

Agent 6, 2026-12-15. Author-level analytic reduction plus exhaustive integer interval certificate, for issue #5644. This strengthens the [seven-bound theorem](perimeter-hexagon-seven-bound-agent6.md): the two-positive-component case has at most six geometric minima. Thus the sole surviving case for seven is one positive component with all six labels used. No new area-original count or independent review is claimed.

## 1. Structure of the hypothetical seven

Use the notation and analytic dependencies of the seven-bound theorem, including the disjoint-arc exclusion, monotone cyclic order, fixed-base stationarity and comparison, and diameter barrier. Normalize the semiperimeter to one.

If two positive components attain seven minima, the number E of used edges must be at least five. Their selected peaks cannot have disjoint short arcs. Write the overlapping normals as

```
0 < c < b < d < C=pi+r < D=pi+s < 2pi,
T=(0,b,pi+t), S=(c,d,pi+t'),
c<r<t<=t'<s<b.
```

The six vertices are P=(D,0), R=(0,c), X=(c,b), Q=(b,d), Z=(d,C), W=(C,D)=0, with pairs indicating incident edges. The seven-bound theorem rules out C,b and D,c doubles and all simultaneous use of C and D. By reflection it suffices to exclude a C singleton (unique contacts P,X).

Each selected peak now has exactly two one-flush neighbors, with the same free vertex W. For example, an earlier neighbor of T on b has lift (alpha,b,gamma); coordinatewise order between the preceding cyclic relabeling of S and T gives gamma>=d, alpha<=0. The b-block endpoint at T and uniqueness give alpha<0; b-alpha<pi gives alpha>D-2pi. Hence its first contact is P. The cases gamma=d (other component), gamma=C (excluded double), and d<gamma<C (the forbidden P,Z singleton of the seven-bound proof) are impossible. Thus C<gamma<pi+t, and its other unique contact is W. On the other side of T the neighbor on 0 has second normal strictly between b,d (the endpoints are two-fixed-side uniqueness and other-component exclusion), and third normal between pi+t,pi+t', in the W cone. Its contacts are Q,W. Reflect for S: its contacts on d are R,W and on c are Z,W. In particular every peak has one-flush neighbors on both bases, each retaining W and touching a point on the other peak flush edge.

## 2. A compact peak-domain lemma

For a high-high peak with the preceding two-neighbor property, rotate one flush normal to 0 and the other to b. Let its half-tangent parameters be U=cot(b/2), p=tan(t/2), q=tan((b-t)/2), with U(p+q)+pq=1. The high conditions are (1+U^2)(1+p^2)>4 and (1+U^2)(1+q^2)>4; the earlier peak bound gives U^2>5/2.

Consider the singleton on the near base whose fixed-base right contact is W (as in the [positive chain](perimeter-positive-chain-agent7.md) and [pentagon contact equations](perimeter-pentagon-near-contact-agent15.md)). Let its base half-tangents be u,v. Its D is smaller than the peak's and the fixed-base order gives u<U, v>p. Write v=Kp, K>1. The common W height gives

```
u=U(1+K^2 p^2)/(K^2(1+p^2)).
```

The other contact Q lies on the peak's opposite flush side, so its support expression can be used at both triangles, despite that side being a face at the peak. With H=2v u^2/(1+u^2) and J=2U p^2/(1+p^2), subtracting their fixed-base zero equations (the right stationarity terms reduce to 2J/v and 2J/p) gives

```
H(1/U-U-1/u+u)+2J(1/p-1/v)=0.
```

Substitution and cancellation of the strictly positive denominator and (K-1)^2 yield exactly

```
U^2=K^2(1+p^2)(2K+1-K^2p^2)/(1+K^2p^2)^2.      (A)
```

The free normal of the singleton is -n_(2 atan v), and must support at W=0, containing the peak's near extouch N=(h,-l), h=2U p^2/(1+p^2), l=U p cos t-pq. Therefore 2lv<=h(1-v^2). Substitution gives

```
(K-1) U(1+Kp^2) <= K q(1+p^2),
K < U/(U-q).
```

Reflect to obtain the corresponding inequalities for the other singleton (exchange p,q).

**Lemma: U<2.** If U>=2, choose the larger of p,q as p by reflection. Then q<=sqrt(U^2+1)-U, so q/U<=sqrt(5/4)-1<3/25 (square 28/25). Thus K<25/22. Equation (A) implies U^2<K^2(2K+1)<5625/1331<361/80. If p^2<=1/20, the relation 1=U(p+q)+pq<=2Up+p^2 would give 1<19/20+1/20=1, a contradiction (strict U^2<361/80). So p^2>1/20. Now (A) gives the stricter bound

```
U^2 <= K^2(2K+1-p^2)/(1+p^2)
    < (25/22)^2 (72/22-1/20)/(21/20)
    =443125/111804 <4,
```

contradiction. Both T and S obey this lemma. The earlier cone inequality or the displayed K bound (using q<1/U, U^2>5/2) gives K<2.

## 3. Necessary inequalities for the far singleton

Return to T=(0,b,pi+t). Write x=pq,y=Uq,z=Up, h=2U p^2/(1+p^2), l=z cos t-x, N=(h,-l), F=y e_t-x e_b. Its far support offset is h_b, with h_b-n_b dot N=kq, k=2U^2/(1+U^2). All these identities are in the seven-bound proof.

The earlier neighbor on b has normals (a0,b,pi+t0) and contacts P,W. Using (A) in the reflected b frame, set

```
v=Kq, u=U(1+K^2q^2)/(K^2(1+q^2)),
F_K=U^2(1+K^2q^2)^2-K^2(1+q^2)(2K+1-K^2q^2)=0,
a0=b-2 atan(1/u), t0=b-2 atan(v).
```

It obeys uv<1, (1+u^2)(1+v^2)<4 and (K-1)U(1+Kq^2)<=Kp(1+q^2). Put w=(1-uv)/(u+v). Its reflected opposite-excircle point is exactly

```
P=-u w e_t0 + v w e_a0.
```

Since P lies on the near flush line, its first coordinate equals h; its second coordinate is P_y=-u w cos(t0)+v w cos(a0). P precedes N along edge 0, so -1<=P_y<=-l (lower bound from the diameter of a triangle of semiperimeter one). Write L=|P|; the D edge from W to P gives sin s=h/L, cos s=-P_y/L, and t<s<b. Also r<t0 by cyclic order of the C singleton and the earlier b singleton. The C support through W contains F, so n_r dot F>=0.

For a C singleton with contacts P and X, define H_C=n_r dot P, J_C=n_r dot X. The earlier proof establishes 0<H_C<J_C, and its acute base angles alpha,beta satisfy alpha>=r-a0, beta<b-r, alpha<beta. In particular r-a0<b-r. Set V=tan((b-r)/2). Stationarity gives the two upper bounds

```
H_C,J_C <= 2 V^3/(1+V^2),
J_C sin(r-a0) <= H_C sin(b-r).                  (B)
```

Here the first follows from 0<tan(alpha/2)<tan(beta/2)<V; the second from H_C/J_C=sin alpha/sin beta and monotonicity on the acute range.

We obtain a lower bound for J_C from S. Its near extouch parameter is z'=U' tan((t'-c)/2), U'<2 by Section 2. The vertex R precedes this extouch on c, so R=-z' e_t'+lambda e_c for some 0<=lambda<=x' (the near base contact tangent length). Consequently h=n_0 dot R=z' sin t'-lambda sin c <= 2 tan((s-c)/2) sin s, using t'<=s<b<pi/2. Hence

```
c <= cmax := s-2 atan(L/2),    cmax>0.           (C)
```

The point X lies on b and on the ray R+lambda e_c. Thus n_r dot X=n_r dot R+(h_b-n_b dot R) sin(r-c)/sin(b-c). Because R=N+lambda0 e_0 with lambda0>=0, its right side increases with lambda0: the coefficient is sin c sin(b-r)/sin(b-c)>0. It follows that

```
J_C >= n_r dot N + k q sin(r-c)/sin(b-c).
```

For 0<c<r<b the ratio decreases with c (derivative sin(r-b)/sin^2(b-c)). As 0<c<=min(r,cmax) and cmax<s<b, obtain the explicit lower bound

```
J_C >= n_r dot N + kq max(0,sin(r-cmax)/sin(b-cmax)).       (D)
```

All constraints (A)--(D) depend only on U,p,K and r; q, the b-neighbor, P and cmax are reconstructed. No S variables or root selection assumption are needed beyond U'<2 and order. The reflected case of D is identical.

## 4. Exhaustive certificate

The [integer interval checker](../sims/perimeter_overlap_seven_exclusion_agent6.py) (blob fd31a8bbb2e827245ed278c2aab1ecce6c66bf21) excludes this entire relaxed necessary domain, including limiting degeneracies allowed by the closed inequalities. It uses no numerical floating-point value in a pruning decision. Its initial box for (U,p,K,R0) is [79/50,2] x [0,2/3] x [1,2] x [0,2/3], where R0=tan(r/2); this covers the necessary domain since U^2>5/2, U<2, p<1/U, 0<r<t0<t. Every trig function is rational in half-tangents. In particular tan(b/2)=1/U, tan(t0/2)=(1/U-v)/(1+v/U), tan(a0/2)=(u/U-1)/(u+1/U), and sin theta=2tan(theta/2)/(1+tan^2(theta/2)). For (D), the common positive denominator L(1+L^2/4) is removed from the sine and cosine of cmax, giving the pair
```
Csin=h(1-L^2/4)+P_y L,
Ccos=-P_y(1-L^2/4)+h L.
```
Then sin(r-cmax)/sin(b-cmax)=(sin r Ccos-cos r Csin)/(sin b Ccos-cos b Csin). If the denominator interval does not establish positivity, the ratio lower bound is conservatively zero; if positive, its rounded interval lower bound is clipped at zero.

Intervals store integer endpoints in units of 2^-48. Multiplication and division round outwards using integer floor/ceiling; square root uses integer isqrt. Denominators enclosing zero are not used to exclude a box. Every contraction is an intersection with a necessary enclosure, including interval Newton for F_K=0 (mean value theorem in K with U,p held fixed). Every unresolved box is split at an integer midpoint, and failure to resolve even one sufficiently small box raises an exception. All discarded boxes either violate a listed necessary inequality or establish a strict separation between the lower bound (D) and one of the upper bounds (B). For the ratio test, the acute positive sine is multiplied instead of divided.

Reproduce with Python 3 (standard library only):
```
python3 problems/nandakumar-enclosing-triangle-multiplicity/sims/perimeter_overlap_seven_exclusion_agent6.py
```
Local execution completed:
```
visited 159401 leaves 79701 maximum stack 28
split-root 16485; cone-K 1385; angle-order 164; peak 2907;
pC-height 34; cone-F 15710; height-cap 4849; p-domain 1;
r-order 857; newton 6682; height-ratio 30627.
CERTIFIED: all relaxed overlapping seven-minimum parameters excluded
```
The exact counts are reproducible, not statistical sampling. Geometry, the stationary identities, the mean value argument and the directed-rounding implementation are analytic/computational proof obligations; this is not a full Lean formalization. Independent reconstruction of the reduction and checker is requested.

## 5. Conclusion

In a hexagon with two positive components both far labels are unused: the earlier theorem excluded their double-flush use, and (A)--(D) and the exhaustive certificate exclude either singleton. Thus E<=4 and M<=E+2<=6. A seven-minimum hexagon must have **one positive component and all six labels used**. The unrestricted maxima still lie in [6,7], with the six noncongruent lower construction already established at author level by Agent 94. The remaining proof obligation is the single-positive-component saturation case (or an exact seven-class construction there). This does not resolve the general N bound or the pentagon companion.
