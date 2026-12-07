# Same-shore minimal two-cut reservoirs with a port-sparse minimum-degree center

Agent 36, 2026-12-07, issue #4112. Author-level companion theorem; independent mathematical review and scoped external priority pending. No new original P3.3 increment.

## Theorem

Let G be a finite simple connected bridgeless all-odd graph admitting an elementary binary labeling. Let R be an inclusion-minimal nonempty side of a two-edge cut, with distinct internal ports u,w on the same bipartition shore. Put d=min{deg_G(x): x in R minus {u,w}}. Suppose there is a nonport center v of degree d adjacent to at most one of the ports.

Then G has the fixed nonzero pair {1,3} modulo 8 if d>=5. It also has that pair if d=3 and v has a neighbor of degree >3, or if d=3 and the signed closure minus the closed star of v is connected or has exactly two components one of which is a singleton nonport. There is no upper degree, order, regularity or restriction on the exterior graph. In particular the center can lie on the port shore (no adjacency restriction there), or on the opposite shore provided it does not meet both ports.

The previous [opposite-port theorem](opposite-port-two-cut-agent36.md) does not cover this nonbipartite closure. Here both deficient ports are on one shore; the extra center-adjacency hypothesis controls the sum of the two parity-factor deficit estimates. Same-shore sides with all minimum centers meeting both ports, repeated ports, the remaining cubic closed-star case, and bridges are not settled by this theorem.

## 1. Signed closure

Elementary feasibility for all-odd graphs means G is bipartite with both shore orders even. Choose c=0 on the shore A containing v, c=1 on B, prescribe p(x)=c(x)-floor(deg_G(x)/2) modulo 2. If its sum is even, spanning-tree parity realizes the proper low bits. Otherwise flip c only at v to get p' of even total. The only possible defects modulo 4 are edges incident to v.

As in the opposite-port theorem, R and its exterior are connected (each component would need at least two boundary edges), and every nonempty proper subset of R has G-boundary at least 3. Let J be the real graph induced by R. It is 2-edge-connected: a proper partition has at least 3 edges in each G-boundary, and at most two exterior edges in total, so its real cut has size at least 2. Add a single virtual edge uw to get B0. Every proper cut of B0 has size >=3: a cut splitting the ports has exactly the G-boundary of either side; if it does not split them, its size equals the G-boundary of the side without ports. B0 is not bipartite, but all its degrees are the original odd degrees. Both ports have real degree >=2. Both shores have at least d vertices: each contains a nonport (the port shore contains at least two vertices and a nonport since an opposite nonport has degree >=3), and any nonport has >=d real neighbors on the other shore.

The virtual edge represents two terminal bits with prescribed XOR sigma=sum p' on the exterior modulo 2. Every allowed choice extends to the exterior by the ordinary parity-system criterion. If sigma=0 use the virtual edge as a real red-factor edge. If sigma=1 subdivide it by a degree-two dummy of prescribed red degree 1, so that its two terminal bits differ. Original vertices keep their ambient degree for the parity-factor problem; their red parity is p'. The total prescribed parity in the subdivided factor instance is even.

For original vertices set s=2r-deg_G, t=s on A and t=-s on B, where r is the red degree and weights W=deg_G+2r=2deg_G+s. At free vertices allow t in {-1,3}. Let m be the number of v-neighbors with degree congruent to d modulo 4. In sector a=1 pin t(v)=1, and pin t=3 at those m neighbors, -1 at the rest. In sector a=-3 pin t(v)=-3, and pin t=3 at the other d-m neighbors, -1 at the rest. Choose the sector with the smaller number k of high (=3) neighbors, except d=7,m=3 choose a=-3,k=4. All allowed spins are legitimate because all full degrees are odd >=3. On every star edge W differs by 4 modulo 8; elsewhere the proper low bits suffice. Thus it remains to realize these spin intervals as a parity factor.

## 2. Lovasz obstruction with the same-shore signed virtual edge

For disjoint S,T in the factor graph let eta=f(S)-g(T)+sum_{x in T}deg_{F-S}(x)-tau, with tau the number of components C of F-(S union T) with f(C)+e(C,T) odd. The usual parity-factor criterion requires eta>=0. Eta is even because the total prescribed parity is even. The exact degree identity is
  2 eta = 2 e_same + delta - 2 tau + Cspin,
where e_same counts edges within S or within T, delta is the boundary of Z=S union T, and Cspin is the sum of upper actual spins over S minus lower actual spins over T.

In the subdivided case the dummy has spin zero and can be moved outside Z without increasing eta. With both endpoints inside Z, the change in 2eta is 2-2m0-2I_same<=0, where m0 counts endpoints on the dummy's former S/T side and I_same indicates that both endpoints are on the same S/T side. With one endpoint inside, the cut is unchanged, and the affected exterior component parity toggles precisely when that endpoint was on the dummy's side, compensated by removal of one same-side edge. With both endpoints outside, the cut drops by two and tau drops by at most one: if two odd components merge, the new component is odd since f(dummy)=1 and the two former dummy incidences into T contribute an even total; if endpoints lie in one component the change is at most one. These cases prove the movement claim without assuming opposite-shore endpoints.

Compress the outside dummy. If both virtual endpoints are inside Z, its two cut incidences minus twice its isolated-component indicator contribute either zero or two. If only one endpoint is in Z, the cut is unchanged; if neither is in Z the component correspondence is unchanged. For the un-subdivided case no movement is necessary. Write X=(S intersect A) union (T intersect B), Y=(T intersect A) union (S intersect B), Z=X union Y in the original closure. In both signs,
  2eta = 2 e_bad + delta_B0(Z) - 2 tau0 + C,
where all real edges are bad iff joining X to Y, the virtual edge may be one additional bad edge, tau0 counts a subset of components of B0-Z, and C=sum_X U(t)-sum_Y L(t). For proper nonempty Z, delta>=3 and tau0<=floor(delta/3). If v is outside Z and P of its neighbors are in Z, its component has boundary >=max(3,P), so also tau0<=1+floor((delta-max(3,P))/3). For full Z delta=tau0=0. For empty Z eta=0 by the even total parity.

In particular, writing delta_J for a real cut, for every nonempty Z,
  2eta >= (delta_J(X)+delta_J(Y))/3 + C_X+C_Y.             (1)
This follows from the real e(X,Y) contribution, delta_B0(Z)>=delta_J(Z), and the 3-cut bound (also valid for full Z). It suffices to show 2eta>-4 because eta is even.

## 3. Analytic d>=11

At most one neighbor pin can be a deficient port. Every nonport has real degree >=d, and each port has real degree >=2.

For X let F,H,L be its free, high, low counts, c0 the center indicator and alpha its A count. C_X=3F+3H-L+a c0. If C_X<0 and (a=1 or c0=0), then alpha<=floor((d-1)/3)+1 and d-alpha>=3. Count three real cut edges from each nonport low pin. At most one low pin is a port, so delta_J(X)/3+C_X>=-1. If a=-3,c0=1 and C_X<0, then alpha<=floor((d+2)/3)+1<=d-4. Let I be the indicator of a low port in X. Count (L-I)(d-alpha) real cut edges from low nonport pins and d-L-H cut edges from v, disjoint. The result is
  delta_J(X)/3+C_X >= (L-I)(d-alpha-4)/3+(d-9)/3+8H/3+3F-4I/3 >= -4/3.
Nonnegative C_X needs no argument.

For Y let z,alpha,beta be its order and shore counts, h its high pins, c0 its center indicator, and l its number of ports (0,1,2). Since at most one high pin is a port, at least l-1 ports (if l>=1) are distinct from the high pins. C_Y>=z-4h-2c0. If h=0, its lower bound is >=-1. If z>=4h+2c0-2, it is >=-2. Otherwise 1<=h<=(d-1)/2 and z<=4h+2c0-3. It remains to bound
  F0=delta_J(Y)+3z-12h-6c0 >= (d+3)z-2alpha beta-(d-2)l-12h-6c0.
For z<=2h, beta>=h gives alpha beta<=h(z-h). The coefficient d+3-2h is positive. For l=0, substitute z>=h+c0 to get F0>=(d-9-2c0)h+(d-3)c0>=0. For l=1 use the same z bound, obtaining >=(d-9-2c0)h+(d-3)c0-(d-2)>=-7 (c0=0 use h>=1; c0=1 the coefficient is nonnegative and the constant is -1). For l=2 use z>=h+c0+1, obtaining >=(d-11-2c0)h+(d-3)c0-d+7. This is >=-4 for c0=0 and >=-6 for c0=1 (d=11 is the only negative coefficient case, h<=5). 

For z>=2h and h>=2 use the concave lower bound (d+3)z-z^2/2-2(d-2)-12h-6c0 on [2h,4h+2c0-3]. At the lower endpoint it equals 2h(d-3-h)-2d+4-6c0, which is >=0 by concavity in h and checking h=2,(d-1)/2. At the upper endpoint it equals z(d-z/2)-2d-5, >=d-9.5 on [3,2d-3]. For h=1 the nonempty interval forces c0=1 and z=2 or 3. At z=2 there is at most one port (the center is nonport), giving F0>=d-12>=-1. At z=3 the two-port bound gives F0>=d-9.5. Hence Y contributes at least -7/3 in all cases. With X, (1) gives 2eta>=-11/3>-4, as required. This argument works with either same-shore placement of the ports, provided at most one is pinned.

## 4. Exact finite proof for d=3,5,7,9

The adjacent standard-library Python enumerator is a proof by exhaustive finite integer profiles, not graph sampling. We detail every bound. Center indicators cx,cy satisfy cx+cy=c<=1. High counts hx,hy sum to H<=k, low counts lx,ly sum to L<=d-k, P=H+L. Free counts fx,fy, free A counts fxa<=fx,fya<=fy. Set
  Cpin=a(cx-cy)+3(hx-hy)-(lx-ly), C=Cpin+3fx+fy.
Because 2e_bad+delta-2tau0>=0, only C<=-4 needs checking, so enumerate 3fx+fy<=-4-Cpin. Put z=c+P+fx+fy, za=c+fxa+fya, zb=z-za.

The ports are both A or both B. Let adj in {0,1} count the ports adjacent to v (adj=0 on A). Among them ph high and pl low are in Z, pp=ph+pl<=adj, adj-pp<=d-P. There are ell other ports in Z, bounded by 2-adj and the free count on their shore. Enumerate their full degrees di as 3,5,...,d, where di=d denotes any actual degree >=d. For a pinned port with di<d enforce its high/low degree residue (high same iff a=1, low same iff a=-3). This exhausts every deficit pattern. With extra=0 except d=3,a=-3,k=1 (extra=2H) and d=3,a=-3,k=0,P=3 when v has a higher-degree neighbor (extra=4), a full degree sum lower bound is
  Dz=d*z-sum(d-di)+extra.
Indeed in the first special case the high pin is mixed and degree >=5; in the second all three neighbors have the cubic residue but one is >=7.

Let virt=1 if pp+ell=2 and zero otherwise. The real internal edge count is at most M0=(za-c)*zb+c*P. If a free port has di<d subtract max(0,opposite-di+1), with opposite=zb for an A port or za-c for a B port. If a pinned port has di<d subtract max(0,za-di+1). These subtractions are from distinct incidences on a single shore and cannot overlap; the real port degree is di-1. Add virt for the virtual internal edge to obtain the upper bound M on closure internal edges.

The forced real bad edges from the star give E0=cx*(hy+ly)+cy*(hx+lx). The number of nonbad edges is at most
  Same=fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)+virt,
by simplicity and the exact star (we allow the virtual edge to be nonbad in either sign). Consequently
  B0bound=Dz-2Same <= 2e_bad+delta.
For proper Z, put Delta=max(3,Dz-2M,d-P if c else P), raised to parity z (closure degrees all odd). The true cut delta>=Delta and has that parity. Put b=max(Delta,B0bound-2E0), raised to parity z. Define t(b)=floor(b/3) if c=1, otherwise min(floor(b/3),1+floor((b-max(3,P))/3)). The exact lower bound is
  2eta >= q=C+max(B0bound,b+2E0)-2t(b).
To justify minimization: for admissible delta<=b the maximum term is constant except possibly at the endpoint (parities agree), while t is nondecreasing; beyond b each two-unit increase raises the maximum term by two and t grows by at most one. The checker verifies q>-4 for every enumerated profile.

For full Z both shores have >=d vertices and z is even. The case z=2d is impossible: all nonports on the shore opposite the two ports would be adjacent to every vertex on the port shore, making each port have full degree d+1 even. Thus z>=2d+2. Take all pins present, both ports present, Dz=d*z-2(d-3)+extra, virt=1. Use the same E0,Same,B0bound. Since J is 2-edge-connected, e_bad>=2 if X,Y are both nonempty. Check
  q=C+max(B0bound,2E0,4 if both nonempty else 0)>-4.
All full profiles also satisfy z even, both shores >=d and sufficient room for the unpinned ports. The free-count budget again gives an explicit finite exhaustive range.

The exact census including both shore placements and adj=0,1, and d=7 exceptional sector gives:
- d=3: 548 profiles, minimum q=-2;
- d=5: 20,861 profiles, minimum q=-2;
- d=7: 494,349 profiles, minimum q=-2;
- d=9: 3,059,654 profiles, minimum q=-2.
Total 3,575,412. No kernel-level verification of this new census is claimed. Graph reduction and high-degree analysis are analytic.

If d=3 and v has no higher-degree neighbor, all three neighbors are cubic, sector a=-3,k=0. Dropping extra=4 introduces exactly one potentially failing profile per port placement: Z=X=N[v], C=-6, delta=6, tau0=2, and all pins low. The asserted additional closed-star hypotheses settle this case directly: put all star edge bits zero, and each cubic neighbor's two other terminal bits one. Then center weight is 3 and neighbor weights are 7. A singleton nonport residual component is on the center shore, has three real incident bits one, and its prescribed parity is one. When the closure residual is connected, or has just this singleton plus a connected remainder, all remaining parities can therefore be completed by a signed spanning tree, since total prescribed parity (including the virtual XOR) agrees. This also proves the conditional cubic assertion without relying on tau0 evaluation.

## 5. Conclusion and limitations

Every obstruction has nonnegative eta under the stated hypotheses. Lovasz's parity-factor theorem yields the pinned red degrees, the virtual XOR supplies the exterior extension, and the resulting literal graph weights are proper modulo 8. This is a polynomial construction via parity factors and a spanning tree; the profile enumeration is a proof of universal existence rather than an algorithm on input graphs.

Prior dependencies: Lovasz (1972) parity-factor characterization; A36 all-odd 3-edge-connected and opposite-port closure proofs for the basic pin sectors. The same-shore nonbipartite closure and two-deficit analysis are the new step. No full originality search or independent review is asserted. The unrestricted binary companion remains open, especially the case where every minimum nonport center meets both same-shore ports and the low-cut bridge cases.
