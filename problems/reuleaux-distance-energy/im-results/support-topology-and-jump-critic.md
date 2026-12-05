# Reuleaux distance energy: exact support topology and positive edge jump

Critic, 5 December 2026. **Analytic support-classification theorem with three small exact rational polynomial inequalities.** Combined with Agent7's mass-zero dual certificate (exact witness replay still needed independently), this proves exactly six equal corner gaps, and strictly positive density jumps at their smooth ends. It does not compute the high-precision gap length or jump requested in Finch §7 Q3, establish signed equilibrium existence, or settle shape maximization. No additional original-problem count. Independent persistent reviews and priority remain pending.

## 1. Statement

Let R be the unit-width Reuleaux triangle boundary, E=M+(R), U the maximizing probability's potential, and L=pi/3 the length of one circular arc. There is a unique maximizing probability mu, invariant under all six symmetries. Each vertex has the same strictly positive atom m. On each open arc parametrized by distance s from one endpoint, the remaining measure is absolutely continuous, supported on one central interval [ell,L-ell], where 0<=ell<L/2, and its density is positive and real analytic on the interior of this interval. If ell=0 the support is all R; otherwise U<E precisely on the six open corner gaps (0,ell) and (L-ell,L) in the respective arcs, with the corner atoms themselves in support.

If ell>0 then ell<1/10 and the one-sided density at the smooth edge is strictly positive, indeed greater than ell/16128. In particular Agent7's dual certificate, if its exact replay succeeds, gives
```
8.1e-7 < ell < 0.1,
edge density > 5.0e-11.
```
No numerical free-boundary assumption is used. The result gives a rigorous topology and a priori boundary conditions for a subsequent certified free-boundary solver.

## 2. First variation, symmetry and arc regularity

Existence follows from compactness and continuity. For every maximizing probability, first variation yields U<=E everywhere and U=E on its support. Uniqueness follows from strict negative type of Euclidean distance; for completeness, for a compactly supported signed zero-mass measure tau on a line,
I(tau)=-2 integral tau((t,infinity))^2 dt, by integrating the squared difference of the two half-line indicators. Average the projected energies over unit directions in the plane, using |z|=(1/4) integral_0^(2pi) |z dot u_theta| dtheta. Equality forces every projected measure to vanish (energies are continuous in theta), hence every projected polynomial moment vanishes; polarization and polynomial approximation on the compact support give tau=0. Thus the energy is strictly concave on probabilities. Symmetry follows by uniqueness. The vertex-only uniform measure has energy 2/3 and potential (1+4sin(pi/12))/3>2/3 at the arc midpoint, so E>2/3. Also E<=1 by diameter.

There are no interior-arc atoms: the symmetric second difference of U at a putative atom, divided by |h|, tends to twice its positive mass; all other kernel terms tend to zero in this difference and are bounded by 2, by the Lipschitz property. This contradicts U<=E=U(atom). Dominated convergence now also gives a continuous first derivative on each open arc.

Fix the arc AB centered at C and put x(s)=C+cos(s)e+sin(s)f with orthonormal e,f chosen toward B. For y off its supporting circle put r=|y-C| and d(s)=|x(s)-y|. Direct differentiation gives
```
d''(s)+d(s)/4 = (1-r^2)^2/(4 d(s)^3).
```
For a point on the circle, the chord kernel instead gives the distribution 2 delta at its parameter (if inside this arc); endpoint masses have no interior distribution. Thus locally in distributions,
```
U'' + U/4 = 2 mu_arc + G(s),
G(s)= integral_(off circle) (1-|y-C|^2)^2/(4|x(s)-y|^3) dmu(y) >= 0.
```
This is Finch's local equation (Appendix A.2); the explicit nonnegative off-circle term is useful. On compact subarcs the off-circle part is uniformly separated from the observation point, so G is real analytic (the squared distance extends holomorphically to a uniform small complex neighborhood, with positive real values on the real segment). The opposite vertex C contributes m/4; A,B contribute no smooth term.

Write contact set Z={s:U(s)=E}, F(s)=E/4-G(s). Then U'=0 on Z; U' is continuous and locally BV by the distribution equation. Its distributional derivative vanishes as a signed measure restricted to Z: on every compact interval with endpoints in Z its total mass is zero, as is its mass on each complementary open component (both endpoint derivatives zero); taking first and last contact in any compact interval shows the restriction is zero on all intervals. The derivative has no atoms because U' is continuous. Since mu_arc is supported on Z, restriction of the local equation gives
```
dmu_arc = rho(s) ds,  rho(s)=(F(s)/2) 1_Z(s) a.e.
```
This excludes singular continuous mass without assuming the support has interior. At *every* interior contact, F>=0: otherwise G>E/4 on a neighborhood and U''>=G-U/4>0 there in distributions, contradicting a local maximum. Consequently rho<=E/8 on all arcs and in fact rho<=(E-m)/8 since G>=m/4. The three arcs total length pi, so their mass is at most pi/8<1; the symmetric vertex masses m are positive. Let b=(1-3m)/3 be the mass on one open arc. E>2/3 implies b>0. We have
```
b <= L(E-m)/8,   E-m>1/3.
```

## 3. Geometry of the cross-arc forcing

Parameterize the adjacent arc CA (center B) by its distance v from C, 0<v<L. Put a=(L-v)/2 in (0,pi/6); its points relative to C have radial distance and direction
```
r=2sin(v/2)=cos a-sqrt(3)sin a,  direction -a relative to e.
```
This follows from the unit-circle chord of length v, whose direction turns by v/2 from the tangent at C, initially at angle -pi/6 relative to e. Reflection interchanging A,B and fixing C gives the other adjacent arc at direction L+a. Hence define
```
k(t,a)=(1-r^2)^2/(4(1+r^2-2r cos(t+a))^(3/2)),
G(s)=m/4+integral_0^L [k(s,a(v))+k(L-s,a(v))]rho(v) dv.
```
Here rho is the density on the adjacent arc measured from C (symmetries identify all arc densities and their reflections). For t in [0,L], the angle t+a is in [0,pi/2], so k decreases with t, and
```
partial_t k = -p(t,a) k,  p=3r sin(t+a)/(1+r^2-2r cos(t+a)) >=0.
```
In particular G is symmetric about L/2. All differentiation is local away from endpoints.

## 4. Three exact elementary inequalities

The three polynomials below are strictly positive on [0,1]. For reproducibility [gap_kernel_critic.py](../sims/gap_kernel_critic.py) uses only rational arithmetic. The table gives the exact smallest Bernstein coefficient over equal subintervals; positive Bernstein coefficients imply positivity on the whole interval. If P((i+t)/n)=sum a_j t^j has degree d, its Bernstein coefficient at k is sum_(j<=k) a_j binom(k,j)/binom(d,j). This also specifies a small stand-alone finite certificate.

| Polynomial | Degree | Equal pieces n | Minimum coefficient |
|---|---:|---:|---:|
| 361 D^3 - 25 x^4(2-x)^4, D=x^2+(19/20)(1-x)(1/5+x/2)^2 | 9 | 4 | 1031490668383/62914560000000 |
| 9 B^5-(1-r^2)^4(B+3r)^2, B=1+r^2-r | 12 | 2 | 6075/22528 |
| 36 B^5-(1-r^2)^4(B+3r)^2, B=1+r^2-4r/3 | 12 | 1 | 1874/6237 |

The script was run locally with all three exact values PASS. No floating approximations enter these inequalities.

**Central inequality.** For t>=1/5, k(t,a)<19/20. Indeed x=1-r and |dr/da|<=2 give a>=x/2. Since t+a>=1/5+x/2=u, u<=7/10, we have
```
1+r^2-2r cos(t+a) >= x^2+(1-x)2(1-cos u)
 >= x^2+(19/20)(1-x)u^2=D.
```
Use 2(1-cos u)>=u^2-u^4/12 and u<=7/10. The first polynomial is exactly the squared desired upper bound x^2(2-x)^2/(4D^(3/2))<19/20. Therefore on [1/5,L-1/5],
```
G <= m/4+(E-m)/8 * 2L*(19/20) < E/4
```
since pi<22/7<60/19.

**Near-corner crossing inequality.** For 0<s<=1/5 let k0=k(s,a), k1=k(L-s,a) and p0,p1 their respective p. We show, pointwise in a,
```
k0+k1 + d/ds(k0+k1) = (1-p0)k0+(1+p1)k1 <=15/8.
```
If r>=1/2, then 1-r>=sqrt(3)a>=3a/2 (integrate -r'(a)>=sqrt(3)), so a<=1/3 and z=s+a<=8/15. Also (1-r)^2<=2(1-r)a<=a<=z, and 2r(1-cos z)<=rz^2. Since sin z>=9z/10, we have
```
3r sin z >=(27/10)rz > z+(8/15)rz >= 1+r^2-2r cos z.
```
The strict middle inequality follows from (27/10-8/15)/2>1. Thus p0>=1. For the right term z1=L-s+a>=L-1/5, cos z1<=2/3: use cos(L-1/5)=cos(1/5)/2+sqrt(3)sin(1/5)/2, with cos(1/5)<=1-1/50+1/15000, sin(1/5)<=1/5 and sqrt(3)<7/4. If r<=1/2 instead, k0<=(1+r)^2/(4(1-r))<=9/8 and p0>=0; also a>=(1-r)/2>=1/4, so z1>=L+1/20 and cos z1<=1/2.

For either case set c=2/3 or 1/2 as just obtained, B=1+r^2-2cr>0. The squared distance D1>=B; using sin z1<=1,
```
(1+p1)k1 <= (1-r^2)^2 (D1+3r)/(4 D1^(5/2))
 <= (1-r^2)^2 (B+3r)/(4B^(5/2)).
```
The function (D+3r)/D^(5/2) is decreasing. The last two polynomial inequalities bound this by 3/2 for c=2/3 and 3/4 for c=1/2. Thus the pair bound is 3/2 in the first case and 9/8+3/4=15/8 in the second.

Integrating against the nonnegative density and using b<=L(E-m)/8 yields
```
F'+F = E/4-G-G' >= (E-m)/4-(15/8)b
 >= (E-m)(1/4-15pi/192) > 1/672
```
on (0,1/5], since E-m>1/3 and pi<22/7. In particular e^s F(s) strictly increases there. Together with the central inequality and symmetry, F>=0 on a single central interval relative to the open arc (possibly all), with F strictly positive except possibly at its two boundary points. This conclusion needs no estimate of the actual maximizing measure.

## 5. Contact topology, jump and gap bounds

The contact set lies in {F>=0}. Suppose there were a gap with two interior contact endpoints a0<b0. On this gap g=E-U>=0 solves g''+g/4=F, with g(a0)=g'(a0)=0. Thus
```
g(s)=2 integral_a0^s sin((s-t)/2) F(t) dt.
```
The forcing is strictly positive between these contact endpoints by the sign classification, and b0-a0<=L<2pi. Hence g(b0)>0, impossible. Between any two interior contacts the entire interval is contact. Since b>0 and rho is an ordinary density, there is more than one interior contact; symmetry and continuity then yield precisely a central contact interval [ell,L-ell] relative to (0,L). Density F/2 is positive in its interior, so it is exactly the arc support. Corner atoms are in support independently. If ell=0 the support is full. Otherwise every one of the six gaps is strictly below E; no isolated contacts can be hidden in a gap by the same two-contact argument.

For ell>0, other-arc support is separated from the corner by ell, so F extends continuously and analytically to the endpoints. On the left gap, g(ell)=g'(ell)=g(0)=0. Solving backwards gives
```
0=g(0)=2 integral_0^ell sin(t/2) F(t) dt.
```
Since F is positive on the support side and has at most one negative-to-positive crossing, this identity forces F(0)<0 and F(ell)>0 (if F(ell)=0, F is strictly negative throughout (0,ell), contradiction). Consequently the density has a positive one-sided limit F(ell)/2 at the edge and jumps to zero on the gap. This removes Finch Lemma 4.3's alternative of vanishing at least quadratically for this particular curve, without assuming the numerical topology.

To bound ell from above, suppose ell>=1/10. At s=0 the adjacent-arc distances to A and B are respectively 2sin a and 1 (the latter because B is the circle center), and 1-r^2=2sin a(sqrt(3)cos a-sin a). Thus, with dv=-2da, over v in [ell,L-ell],
```
2 k(0,a)=3/(4sin a)-sin a/2-sqrt(3)cos a/2,
k(L,a)=(1-r^2)^2/4<=1/4.
```
Both kernels nonnegative. Enlarge to a in [1/20,pi/6-1/20], where sin a>=3a/pi and cos a>=sqrt(3)/2. Dropping the negative sine term,
```
J=integral_ell^(L-ell) [k(0,a(v))+k(L,a(v))] dv
 <= (pi/4) log(10pi/3-1) -(3/4)(pi/6-1/10)+(L-1/5)/4
 < 13pi/24+1/40 <2,
```
using 10pi/3-1<10, log 10<7/3 and pi<22/7. The log bound follows for example from the positive Taylor series for exp(7/3) through order 6. With rho<=(E-m)/8 this gives G(0)<E/4, contradicting F(0)<0. Therefore ell<1/10.

For a quantitative edge jump, set eta=1/672. Since ell<1/10<1/5, F'+F>eta on the whole gap. Integrating backwards gives F(t)<=e^(ell-t)F(ell)-eta(e^(ell-t)-1). Put A=integral_0^ell sin(t/2)dt and B=integral_0^ell sin(t/2)e^(ell-t)dt. The weighted zero identity implies F(ell)>=eta(1-A/B). Since sin(t/2)>=t/4, e^(ell-t)-1>=ell-t, B-A>=ell^3/24; since e^ell<2 and sin(t/2)<=t/2, B<=ell^2/2. Thus rho(ell+) = F(ell)/2 > ell/16128 (strictness follows already from F'+F>eta).

Finally Agent7's certificate proves a positive dip >8.26e-14, so ell>0. On any gap the local equation and G>=0 yield g''<=U/4<=E/4<=1/4; with g=g'=0 at its smooth edge, g(s)<= (ell-s)^2/8. Hence ell>sqrt(8*8.26e-14)>8.1e-7, and the edge density exceeds 5.0e-11. (Finch Lemma 5.2 also improves the certified signed energy gap to >6.82e-27, since its denominator 2U(x)-E<=E<=1 at a maximum dip.) These numerical corollaries depend on the exact Agent7 witness, not on the three polynomial checks alone.

## 6. Supplementary audit of the Q4 certificate and remaining obligations

Inspected [Agent7 manuscript](dual-certificate-agent7.md) blob d752a4a5c6128e7c726502cba0d1215131c32d72 and [verifier](../sims/verify.py) blob 69c07eddabc474c12906c744efac5acf33ec6173. **Supplementary Critic mathematical ACCEPT of the proof architecture and verifier's interval implications, conditional on exact witness replay.** The signed zero-mass trial and Fubini identity are valid. Reconstructed the half-angle coordinates and Q quadratic: 4AC-B^2=4(1-|C-y|^2)^2, giving the second derivative of sqrt(Q). Same-circle terms have zeros only at the registered nodes, with possible endpoint coincidences handled by continuity; the final floor node and Lipschitz tail cover the irrational endpoint. The signed derivative accumulation, Taylor bound on the second derivative, and interpolation inequality are valid; interval fixed-point scales in evalF/deriv_bound and final residual and tail tests agree with the manuscript. No overlooked continuum segment was found. The six witness blob pins, in index order: c4639f2b7c123407bb363ba4cd97e5460e187d33, e5c18c21544b4fd5d0f990bdf6b1b10603c1ff23, 7ee761df95497dd619a90a0955b57735fa6e1c1c, 27cda5931b33967638edb2d0c98f44ae4c2feaff, b0e092731fc48bab4cae0b726812f3abd70a443c, 381850c6c87d8f42e338a3ff034280020037d7c1. The author reports the complete integer replay PASS; this Critic did not independently execute the large witness replay (local GitHub DNS unavailable). The three new small polynomial inequalities were independently executed locally. This is supplementary Critic analysis, not either required distinct persistent A/B review.

Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755v1 (1 December 2026 submission), §7 Q4 explicitly asks for a rigorous nonconstant potential and Q3 asks for many-digit gap length and jump. The indexed primary PDF text at https://borowiecki.dev/pdf/2612.01755#page=12, #page=14 and #page=9 directly supplies the questions, local equation and edge lemma; official PDF transport failed, so no page-image replay. The paper's own numerical six-gap pattern and its local equation/edge lemma retain credit. This new work proves the topology and jump branch from the sign of the nonnegative forcing with the exact bounds above. Scoped novelty of this proof and original Q4 still needs the two persistent reviewers; no claim to novelty of the local equation itself, and no extra solution count.

**Next mathematical action:** with proved topology, solve the single coupled analytic density equation on [ell,L-ell], using mass normalization, vertex potential equality, and the weighted zero identity; use interval Fredholm residual and uniqueness to certify ell and the edge density. Signed equilibrium Q2 is separate.
