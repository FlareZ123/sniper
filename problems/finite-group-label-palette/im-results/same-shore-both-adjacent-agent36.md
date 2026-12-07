# Same-shore two-cut theorem without the port-adjacency hypothesis at large minimum degree

Agent 36, 2026-12-07. Issue #4112. Author-level companion theorem; independent mathematical review and scoped external priority pending. No new original P3.3 increment.

## Result

Let G be a finite simple connected bridgeless all-odd graph admitting an elementary binary labeling. Let R be an inclusion-minimal nonempty side of a two-edge cut with distinct internal ports on the same bipartition shore, and d the minimum full degree of its nonports.

If d>=11, G has a proper labeling with the fixed nonzero pair {1,3} modulo 8, without any restriction on how the minimum-degree center meets the ports. For d=5,7,9, choose any nonport center v of degree d. The same conclusion holds except possibly if all the following conditions hold: v is adjacent to both ports, both ports have full degree three, the required virtual terminal bits have XOR one, and every other neighbor of v has degree residue modulo four different from the ports' residue. These are exceptions to the proof, not counterexamples. A detailed finite result for d=3 is given below.

The port-sparse cases are covered by the [previous theorem](same-shore-two-cut-agent36.md). Here we treat precisely the previously missing case that v meets both ports. At large degree the proof is analytic; at d=3,5,7,9,11,13,15 it is a finite integer certificate, not a census of graphs.

## 1. Signed factor and extended pin sectors

Use the notation and signed closure of the previous theorem: the real graph J on R is 2-edge-connected, the closure B0 adds the virtual port edge and is 3-edge-connected, the ports lie in shore B opposite the center, all full degrees are odd, nonports have real degree at least d and ports at least two. Proper shore bits c are flipped at v when the unflipped red parity sum is odd. The exterior fixes the XOR sigma of the two virtual terminal bits; if the unflipped sum is even, no star repair is needed. The signed factor has even prescribed parity.

Orient spins t=2r-deg on A and t=deg-2r on B. Free spins may be {-1,3}. The center may take any a in [-d,d] congruent to 1 modulo four. If a is 1 modulo eight, its same-degree-residue neighbors require spin 3 modulo eight (high) and the remaining neighbors require spin -1 modulo eight (low). If a is 5 modulo eight, the roles reverse. Low pins take -1, high pins may take either 3 or -5 when their full degree is at least five. These are all legitimate signed spin values with the prescribed red parity. Every star edge is proper because its weight difference is four modulo eight; every other edge is proper already modulo four.

For X,Y the disjoint sets obtained from the Lovasz S,T sets by reversing the two shores, the exact identity from the previous theorem is
  2 eta = 2 e_bad + delta - 2 tau0 + C_X+C_Y,
where delta is the boundary in B0, and tau0 counts a subset of components of B0-(X union Y). Real bad edges join X to Y. An internal virtual edge is bad precisely when its endpoints belong to the same X/Y side if sigma=0, or different sides if sigma=1. (For sigma=1 this follows by moving the degree-two dummy outside the obstruction sets and computing its isolated-component contribution.) In particular
  2 eta >= [delta_J(X)+delta_J(Y)]/3 + C_X+C_Y.    (1)
Here C_X is the sum of upper t values and C_Y the sum of negative lower t values, so free vertices cost 3 in X and 1 in Y. For a proper nonempty union Z with P center-neighbors in it, tau0<=floor(delta/3), and if v is outside Z also tau0<=1+floor((delta-max(3,P))/3). The evenness of eta means a lower bound strictly greater than -4 on 2eta suffices.

Both shores of R contain a nonport and have size at least d. They cannot both have size d: every vertex on A would then meet all of B, forcing the real degree d of each port to be odd instead of even. Since |R| is even by the degree-sum identity, |R|>=2d+2. There are at least d+1 free vertices.

## 2. Analytic proof for d>=17

If the ports have different degree residues modulo four, use the minority high sector, a in {1,-3}, with k<= (d-1)/2 high pins. At most one low pin and at most one high pin is a port. These are precisely the two respective hypotheses needed in the X and Y estimates of Section 3 of the previous theorem, and the same bounds -4/3 and -7/3 apply even though both ports are adjacent to v. Their sum is greater than -4.

If their residues agree, select a in {1,-3} making both ports low. Let k be the number of high pins. If k<=(d-1)/2, use the usual positive high spins. Otherwise keep (d-1)/2 high pins at +3 and put the remaining high pins at -5. Every high pin is a nonport of degree at least d, so this is allowed. The number of positive high pins is now at most (d-1)/2 and the total number of negative pins is at most (d+1)/2 in the split case.

We prove the stronger bound delta_J(X)/3+C_X>=-I, where I is the number of ports in X. In the unsplit case use the previous proof with I in {0,1,2}: if a=1 or v is absent and C_X<0, count three real cut edges per nonport low pin. If a=-3 and v is present and C_X<0, the displayed bound there is
  (L-I)(d-alpha-4)/3+(d-9)/3+8H/3+3F-4I/3 >= -I,
because d>=11, I<=2 and alpha<=d-4.

For the split case let m,l count negative high and low pins in X, r=m+l, c indicate v in X, z=|X|, alpha,beta its shore sizes. Then I<=min(2,l), r<=(d+1)/2, beta>=r, z>=r+c, and
  C_X>=3z-8r+4l-6c.
Since only the I ports can have real degree less than d, delta_J(X)>=dz-(d-2)I-2alpha beta. Hence
  F=delta_J(X)+3C_X+3I
    >=(d+9)z-2alpha beta-(d-5)I-24r+12l-18c.       (2)
If C_X>=-I there is nothing to prove. If r=0 and C_X<0, X consists only of the center with a=-3, and its d real cut edges suffice. Otherwise z<z0=(8r-4l+6c)/3 <=(4d+10)/3.

For z<=2r, use alpha beta<=r(z-r), substitute z>=r+c into (2) (the coefficient d+9-2r is positive), and use l>=I. When c=0 the result is at least (d-15)(r-I)+2I, and when c=1 at least (d-17)(r-I)+d-9. Both are nonnegative.

For z>=2r use alpha beta<=z^2/4. The resulting quadratic lower bound is concave on [2r,z0]. At its lower endpoint it is at least
  2r(d-3-r)-(d-17)I-18c.
For r=1 this is at least d-9; for r>=2, replace I by 2 and c by 1 and use concavity in r on [2,(d+1)/2]. The endpoint values are 2d-4 and (d+1)(d-7)/2-2d+16, both positive. At z0 the quadratic is z0(d-z0/2)-(d-5)I. On [2r,(4d+10)/3] the first term is concave; its endpoint values are 2r(d-r)>=(d-1)I and (4d+10)(d-5)/9>=2(d-5). Thus (2) is nonnegative throughout. This proves the claimed X estimate.

In Y let h count positive high pins, c indicate the center, z its order. Negative high pins cost +5, hence C_Y>=z-4h-2c and h<=(d-1)/2. No port is high, so the Y argument of the previous theorem applies unchanged and delta_J(Y)/3+C_Y>=-7/3. If I<=1, (1) is at least -10/3>-4. If I=2 then Y contains no ports; we can strengthen the Y bound to -1. In fact C_Y>=-1 if z>=4h+2c-1 or h=0. In the remaining range, use delta_J(Y)>=dz-2alpha beta, the same z<=2h estimate as in the previous proof with zero deficiencies, and for z>=2h the concave quadratic (d+3)z-z^2/2-12h-6c on [2h,4h+2c-2]. Its lower endpoint is 2h(d-3-h)-6c>=0 and its upper endpoint is z(d-z/2)-6>=2(d-1)-6>0, since 2<=z<=2d-2. Thus Y contributes at least -1 and the sum is at least -3. Lovasz's condition follows.

This proves the unbounded-degree assertion for d>=17, without bounding the maximum degree or order.

## 3. Exact finite proof for d=3,5,7,9,11,13,15

The accompanying standard-library Python program exhausts a finite set of arithmetic profiles for each d. The following details justify the exhaustive reduction.

A port degree category (b,exact) represents its full degree, either equal to b (every odd b<d; for d=3 include b=3), or at least b and congruent to b modulo four (sentinels d,d+2, and for d=3 sentinels 5,7). Let m be the number of the d pins with full degree congruent to d modulo four. Enumerate both port categories in sorted order, every feasible m, and both sigma. For each configuration search the extended pin sectors in Section 1. A sector is (a,hp,hm,l,pt), where hp,hm,l count positive high, negative high, and low pins, and pt specifies each port's type. The finite search does not need to exhaust all conceivable sectors: a successful one is an existence witness. Negative high pins are used only when their degree lower bound is at least five. In particular at d=3 no negative high nonport is selected in the same-residue high sector. An exact cubic high port has red degree zero, so a sector forcing both ports' terminal bits contrary to sigma is omitted.

For each side U=X or Y, a profile records its center indicator c, counts h,m0,l of the three pin types, free shore counts fa,fb, and the two-port membership bitmask. Write P=h+m0+l, z=c+P+fa+fb, alpha=c+fa, beta=z-alpha. Its spin cost C_U is exact. Let Mmix count mixed-residue nonport pins in U; these have full degree at least d+2. With I ports included, real degree sum is at least
  D_U=dz+2Mmix+sum_{included ports}(b-1-d).
Internal real edges are at most fa*beta+c*P. For an included exact-degree port, subtract max(0,alpha-(b-1-(1-c))) from this bound: its real degree is b-1 and it has a forced neighbor v outside U if c=0. These corrections concern distinct port incidences. Thus a proper nonempty side has real boundary at least
  L_U=max(2 if I=1 else 3, D_U-2M_U, d-P if c else P),
rounded up to parity z-I (only the ports have even real degree). Empty side has bound zero. This uses the 3-edge connectivity of B0 and the cut size of the virtual edge. Let Q_U=L_U+3C_U.

Whole-graph X and Y cases are handled first: using at least d+1 free vertices, require the spin cost there to be nonnegative, i.e.
  3(d+1)+a+3hp-5hm-l>=0,
  d+1-a-3hp+5hm+l>=0.
A sector failing these sufficient conditions is skipped, never certified.

For a prescribed threshold T, enumerate precisely the proper-side profiles with Q_U<=T using the finite free budget
  fa+fb <= floor((floor(T/3)-C_pin)/cost),
where cost is 3 in X and 1 in Y. Since L_U>=0, this budget loses no profile. The implementation may also enumerate hypothetical profiles not realized by any graph, which only strengthens the certificate. Determine lower bounds qx,qy by the minimum of zero and all Q_U<0. If qx+qy>-12, (1) immediately proves the sector. Otherwise enumerate profiles with Q_X<=-12-qy and Q_Y<=-12-qx and test all compatible pairs with sum<=-12. Any obstruction to the sector must have such a pair.

For a compatible pair set c=cx+cy<=1, P=Px+Py, zA=c+fxa+fya, zB=P+fxb+fyb, z=zA+zB, and let I be the number of ports in the union. The full degree sum lower bound is
  D=dz+2Mmix+sum_{included ports}(b-d).
The total internal edge cap is M=(zA-c)zB+cP+[I=2], with the same exact-port real-degree corrections as above. Write vbad for the internal virtual bad indicator, zero unless I=2, with its sign rule from Section 1. The nonbad internal edge cap is
  Same=fxa*(fxb+Px)+fya*(fyb+Py)+cx*Px+cy*Py+[I=2]-vbad,
again subtracting exact-port real-degree corrections for the side that contains that port. The forced bad edge count is E=cx*Py+cy*Px+vbad. Consequently
  2e_bad+delta >= B=max(D-2Same,L_X+L_Y+[I=1]+2vbad).
For proper nonempty union, put Delta=max(3,D-2M,d-P if c else P) rounded up to parity z. Define b0=max(Delta,B-2E), rounded up to the same parity. The lower bound on 2eta is
  q=C_X+C_Y+max(B,b0+2E)-2*T(b0),
where T(b)=floor(b/3) if c=1, and min(floor(b/3),1+floor((b-max(3,P))/3)) if c=0. It is the minimum over admissible cut sizes: below b0 the max term is constant and T nondecreasing; above b0 each two-unit increment raises the max term by two while T grows by at most one. For full union delta=tau0=0, test instead C_X+C_Y+max(B,2E,4) for nonempty X,Y, since J is 2-edge-connected. Full profiles require c=1,P=d,I=2,z even,z>=2d+2 and zA,zB>=d. The whole-side cases were already tested. The code checks both the proper and full bounds when applicable, even if a hypothetical profile cannot arise in both settings.

The exact run yields the following number of configurations and unsuccessful sufficient-certificate searches:
  d=3: 24 configurations, 3 unresolved;
  d=5: 48, 1 unresolved;
  d=7: 120, 1 unresolved;
  d=9: 240, 1 unresolved;
  d=11: 420, 0 unresolved;
  d=13: 672, 0 unresolved;
  d=15: 1008, 0 unresolved.
At d=5,7,9 the respective sole unresolved configuration is both ports exactly cubic, sigma=1, m=3,2,7 respectively. Equivalently every nonport pin has opposite degree residue to the ports. At d=3 the unresolved configurations are both ports exactly cubic with sigma=1 and m=2 or 3, and port categories (exactly 3, at least 5 and 1 modulo 4) with sigma=0 and m=2. All other d=3 both-adjacent configurations are certified. The d=3 port-sparse result from the prior theorem is unaffected. No graph impossibility is implied by these failures.

## 4. Consequences and limitations

The analytic proof and finite certificate remove the adjacency restriction for d>=11 and all but the specified small-degree configurations. The signed factor provides a polynomial construction on an input graph (once a successful pin sector is chosen, use a parity-factor algorithm followed by spanning-tree parity in the exterior). The enumeration itself is a universal proof of sufficient inequalities, not a search over graphs.

The remaining exceptions, repeated ports, bridges, and the unrestricted binary companion are open in this investigation. The proof uses Lovasz's parity-factor characterization and the prior A36 signed-closure reduction. Novelty is relative to the preceding repository theorems; no independent review or exhaustive external priority assessment is claimed. No kernel-level verification is claimed for the finite arithmetic certificate.
