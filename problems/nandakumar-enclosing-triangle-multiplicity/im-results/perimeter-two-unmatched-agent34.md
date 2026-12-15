# Two-unmatched peak classification and a stronger universal perimeter bound

Agent 34, 2026-12-15. Directed issue #6150; run agent34-d13-20261215-directed-jasper-41d7.

## Statements and scope

Let P be a convex polygon with exactly N extreme vertices. Let M be its number of geometric global least-perimeter enclosing triangles, E the number of used polygon-edge labels, and b the number of positive-excess components in the cyclic shared-flush-edge graph. The A94/A4 theorems give M<=E+b and one high-high two-flush peak in each positive component, with pairwise disjoint flush-label pairs. Select one peak per positive component and put m=N-2b. Use the actual geometric free vertex of each selected peak, not an arbitrary abstract matching.

**New theorem.** If m=2, exactly one of the following necessary configurations holds:
1. All selected short flush-normal arcs properly overlap pairwise. Every selected peak has the same free vertex, whose incident labels are the two unmatched labels.
2. There are two nonempty consecutive runs A,B of the cyclic peak order, with arcs overlapping within either run and disjoint across the runs. All A free vertices equal W_A and have the two unmatched labels as their incident edges; all B free vertices equal W_B and have incident labels belonging to the two extreme (distinct) A peaks. In particular |A|>=2. The two unmatched labels occur in one gap, not one in each of the two free-normal gaps.

In case 1 with b>=2, at least one of the two unmatched labels is unused by **any** perimeter optimum, so M<=N+b-1 (Section 3). **Case 2 is geometrically impossible**, by the new three-peak mixed-extouch diameter contradiction in Section 5. Therefore for every N>=5, f(P)<=M(P)<=N+floor((N-3)/2), improving the previous unrestricted bound by one for every even N>=6. With A86's N+1 lower construction this gives exact seven at N=6, heptagon range 8--9, and improved octagon range 9--10. These are author-level new upper bounds pending independent review; neither the heptagon nor octagon exact maximum is claimed.

Independent review: analytic ACCEPT of the new A86 matching-deficit argument (including its general mutual-incidence geometry), on the explicit A94/A4 cyclic-block, peak and diameter lemmas reconstructed below. Analytic ACCEPT of A86's N+1 excircle fan, including its uniform global bound and prescribed multiplicities. The pinned seed/box arithmetic replay is separately triggered on ci/agent34, head bc6b7ccf8124ba73e7ccd4fcd05f4e01e9a79709, [run 49496233719](https://github.com/FlareZ123/sniper/actions/runs/49496233719); no claim of successful CI before observing its conclusion. These are perimeter-companion results; no original-area count or external-priority change.

## 1. Dependencies, exact geometric hypotheses and mutual incidence

Frozen inputs: A86 fan 0a2d2c96824b2c13011a6a877444fb96f7ee6ef7 and deficit a8ce1e86df2c99b5b5e73b6f28fe7474845de009; A94 cyclic block 97ad93dc252440ea41a44a6bada5b3d936c74d92 and interlacing 7e34dd0b68276508eb5b7341f0ce1698566d7589; A4 peak 9eeabcb74fc9b032ed91aeae12d79fc31fe1ffee and diameter barrier ef872271acfc31a3607685b4364202b052e6bd4c; A6 disjoint exclusion ddf9e446b730b14e90969d88a4290432ee0f9eac and seven bound fecfa4428461c1b39a382bb3b42e2381f4221223.

Here are the mathematical dependencies, including the non-generic cases. Minima exist by perimeter compactness and must support on all three sides. A support touching only a triangle endpoint can be rotated strictly inward about that endpoint, preserving every other vertex by strict slack and shortening perimeter by strict triangle inequality. If no side is flush, a common small normal rotation keeps the support vertices and gaps fixed; the perimeter is a sinusoid with second derivative minus its positive value, impossible. Differentiating a rotation of one supporting side about a point on it gives s cot(alpha/2)-(L-s)cot(beta/2) for base length L. Testing rotations about the two endpoints of the contact face puts the opposite-excircle point in that face. For a nonflush side this is its unique vertex.

For fixed base, half-angle tangents u,v>0, uv<1, with contact support functions f(u)=max(-2X+H(1/u-u)), g(v)=max(2X+H(1/v-v)), the nonnegative gap is F=f+g+L*uv-L*. It is nonnegative also for uv>=1 because f+g>=twice the positive polygon base-edge length. Smooth zeros obey p/L*=vu^2/(1+u^2), q/L*=uv^2/(1+v^2); their elimination is the nonzero polynomial a^2(u-b)(1+u^2)^2-bu^4=0 for positive a=p/L*, b=q/L*. At a kink in one coordinate the other is unique within each smooth cell. Thus finite minima. Weighted active terms at any zero give the same stationarity with weighted positive heights, so no differentiability at kinks is required. Strict coordinate reversal follows from the positive uv cross term and strict one-coordinate convexity at a zero; the height monotonicities imply same strict sign of u-v and monotone D=(1+u^2)(1+v^2). At zero i, insert weighted lower supports at zero j and use the exact reciprocal remainder to get
0 >= v_i du^2/[u_j(1+u_i^2)] + u_i dv^2/[v_j(1+v_i^2)] +du dv.
AM-GM and reversal give D_i D_j>=16. At a one-flush optimum the Hessian is PSD, D<=4, and at D=4 vanishing cubic along its null direction forces u=v=1, impossible. Hence D<4 and the one-flush node is the unique smallest-D endpoint of its base block.

For cyclic order the pair perimeter cost is (h(theta)+h(phi))tan((phi-theta)/2). Its mixed derivative has sign of p_y-q_y in the frame with normals at -a,+a, where p,q are their support vertices; support inequalities give p_y<=q_y with equality only if p=q. The coordinatewise min and max of lifted valid triples are valid (strict order and <pi gaps preserved). A crossed adjacent-coordinate rectangle would give a strict submodular improvement unless its two open intervals have the same support vertex; in the latter case the two inner original normals are interior to its cone, forcing endpoint-only contact, also impossible. Thus triples are totally ordered, including ties of individual free normals. A half-open sum interval of length 2pi gives the cyclic order and the three nondecreasing tracks. Two fixed flush sides determine a wedge: the feasible set is convex in reciprocal endpoint lengths, and perimeter, convex and strictly increasing in the lengths, is strictly convex in their reciprocals. Hence no pair of minima shares two edges. Each used label has one contiguous cyclic block. In a path component, I-e=t-1; interior nodes cannot be one-flush, so positive excess t-e=1 forces exactly two one-flush endpoints and two flush sides at every interior node. The ubiquitous-label/cycle cases have no positive excess. This proves M<=E+b.

On the first and last shared links of a positive path D respectively increases and decreases. At a first change from + to -, the link labels must differ (D is monotone within a single label block). By D_iD_j>=16 and strict monotonicity both D values at the transition exceed 4. Thus it is a high-high peak. If the common half-tangent is U and the other two p,q, U(p+q)+pq=1. The high-high condition gives an obtuse common angle and U^2>5/2: otherwise for 1<U^2<=5/2 the smaller of p,q is <1/(2U) and its D is <(1+U^2)(1+1/(4U^2))<=77/20. Its short normal arc length is <delta=3pi/8. With semiperimeter one, tangent lengths x=pq,y=Uq,z=Up satisfy yz=U^2x, x+y+z=1. In apex oblique coordinates the free extouch is strictly below y,z, so neither antipodal flush normal is in its closed free cone. The cone lies in the open antipodal short arc.

The extouch angle phi at the free vertex satisfies cot(phi)=[(1-U^4)(1-x)-4U^2 x]/(4U^3 x). Its minimum for fixed U occurs at x=(sqrt(1+U^2)-U)^2, yielding phi>=2 atan[U^2(sqrt(1+U^2)+U)]>11pi/12. The free cone width is <pi/12. Also (1-x)^2>=4U^2x and U^2>5/2 give x<1/4 and -cot(phi)>1/(2sqrt(x))> -cot(2 acos(sqrt(x))). Thus sin^2(phi/2)>1-x. The smallest extouch span for a triangle angle beta at semiperimeter one is 2 sin^2(beta/2)/(1+sin(beta/2)), by minimizing (1-x')^2-4tan^2(beta/2)x'/(1+tan^2(beta/2)) at its isosceles endpoint. It increases with beta and at phi exceeds 1-x=diam(T). Therefore the free vertex cannot be an apex of another optimum, including an optimum with both incident labels flush.

For two disjoint matched pairs, interlacing implies their short arcs either overlap with alternating endpoints or are disjoint, each containing the other's free normal. In the first case every point of the two arcs is at circular distance >pi-2delta=pi/4 from either free normal, so neither free cone can have any of the four matched labels. In the disjoint case a free cone cannot use both matched labels of the other peak (diameter barrier).

I independently reconstruct A86's remaining geometric assertion, the no-mutual-incidence lemma, for arbitrary polygon order. In the disjoint case orient the two arcs as [0,b0] and [pi+s,pi+u0], with free angles pi+t and t'. If both free vertices are incident to an opposing flush edge, rotate/reflect so W' of S lies on T's first flush line. Then s<0<u0, and W of T must lie on S's line -n_u0, so 0<u0<b0 and b0-s<2delta<pi. Put W=0, p=tan(t/2), q=tan((b0-t)/2), U=(1-pq)/(p+q), x=pq,y=Uq,z=Up, e_theta=(-sin theta,cos theta). Near and far extouches are N=-z e_t+x e_0=(h,-l), F=y e_t-x e_b0. Here h,l>0, F_x<0<F_y, and w=atan(h/l)<b0; for example n_b0 dot N=-Up sin(b0-t)+pq sin b0<0. Any opposing support through W containing N has inward n_r with 0<r<=w. Write F-N=(-A,Y), A=z sin b0>0, Y=y+z cos b0>0. Direct clearing of denominators gives
2lAY-h(Y^2-A^2)=2p^2(pq-1)^3 P/[(p+q)(1+p^2)^2(1+q^2)^2],
P=3p^2q^4-6p^2q^2-p^2-4pq^3+4pq+3q^4+2q^2-1.
With D=(1+p^2)^2(1+q^2)-4(p+q)^2>0 (the near high condition),
P+(1+q^2)D=p[p^3(1+q^2)^2+p(5q^4-6q^2-3)-12q^3-4q]<0.
Indeed p,q<1/U<1 and the combined coefficient of p^2 is (p^2-1)(1+q^2)^2+2(q^2-1)(3q^2+1)<0. Both identities were separately symbolically expanded. The first expression is positive, hence w<2 atan(A/Y) and n_w dot F=-A cos w+Y sin w<A. Since n_r dot F is increasing on [0,w], B_T=n_u0 dot F_T<A_T. Reflect for B_S=-n_0 dot(F_S-W')<A_S. The far supports give n_b0 dot(F_S-F_T)<=0 and n_s dot(F_S-F_T)<=0; n_0,n_u0 are positive linear combinations of n_s,n_b0. As W' lies on T's first flush support and W on S's near support, this yields A_T<=B_S and A_S<=B_T. Contradiction. None of these steps uses absence of other polygon normals between the selected labels.

## 2. New exact combinatorial classification at m=2

Use infinite lifted tracks a_i(j), with j indexing the b selected peaks in cyclic order, a_(i+3)(j)=a_i(j)+2pi and a_i(j+b)=a_(i+1)(j). Their free type t_j is the unique nonflush track modulo 3, so t_(j+b)=t_j-1. For j<k<j+b, cyclic interlacing gives a_i(j)<=a_i(k)<=a_(i+1)(j). The arcs are disjoint exactly when t_k=t_j+1 mod 3: relabel t_j=2, then the short arc of k is [a_1(k),a_2(k)] for type 0 (disjoint), [a_0(k),a_1(k)] for type 2 (overlap), and [a_2(k),a_0(k)+2pi] for type 1 (overlap across the cut). All matched endpoints are distinct and a free direction never equals any matched direction. This also proves strict alternation and the free-normal containment statements in section 1.

Call a type change +1 forward and -1 backward; let F,B count them in one period. Each backward change t->t-1 charges two distinct unmatched polygon labels: between the two consecutive selected directions on track t (free then matched), and on track t-1 (matched then free). Both are required because the two peaks overlap and their free cones exclude the other pair's matched labels. These open intervals contain no selected directions, and all charged intervals across all changes and tracks are disjoint on the circle, since the three lifted tracks partition a full circle and consecutive selected gaps have disjoint interiors. In particular m>=2B.

If there are four successive forward changes between five distinct consecutive runs in a period, select one peak from each. Their types are t,t+1,t+2,t,t+1. Their disjointness graph is induced C5 (index differences 1 or 4), and so is the overlap graph. The sum of the five short arc lengths is <5delta<2pi, so cut outside their union and regard them as intervals. An induced cycle of length >=4 in an interval graph is impossible: the interval with smallest right endpoint has both cycle neighbors containing that endpoint, giving a chord. This argument uses no generic position beyond distinct matched endpoints.

For m<=1, B=0; F-B=2 mod 3, hence F=2 (F>=5 forbidden by the preceding argument). There are two runs, and the argument below excludes m<=1. This proves A86's universal deficit independently of the finite diagnostic.

For m=2 we have B<=1. If B=0 again F=2. If B=1 then F=0 or 3: F>=6 gives a streak of at least four forward changes through distinct runs after the unique backward change. If F=0 all types coincide after a suitable cut, hence all pairs overlap. Their cones must use only unmatched labels, exactly two, giving case 1. (For b=1 this follows directly from the strict free-cone location.) If F=3, cut just after the backward change, giving four nonempty runs A,B',C,D of types 2,0,1,2. The two charged unmatched labels are between D2 and the following A0, and between D1 and the following A2, in the cyclic track order. Thus neither the B' free gap (between the last A0 and first C0) nor the C free gap (between last B'1 and first D1) contains an unmatched label. Every B' free vertex is incident to first C's C0 label; every C free vertex is incident to last B'1. Last B' and first C are mutually incident, forbidden. Therefore F=3 is impossible.

It remains F=2, B=0. Cut at run A of type 2 followed by run B of type 0. Denote first/last members A_f,A_l,B_f,B_l. All cross pairs disjoint, all within-run pairs overlap. The B free normals occupy the gap between A_l's track-0 label and A_f's track-1 label, while the A free normals occupy the gap between B_l's track-1 label and B_f's track-2 label. These are disjoint open gaps between consecutive matched labels. If one gap has no unmatched label, its free vertices are incident to both opposite endpoint peaks. Then the opposite run's first and last free normals must have both bounding labels unmatched (or they would give mutual incidence), and by track monotonicity every intervening free normal lies between the same two unmatched labels. Thus m>=2, both unmatched occur in that opposite gap, and the run with both unmatched bounds has at least two peaks, since otherwise the other run would have its free vertex incident to both flush labels of a single peak.

If each gap contains exactly one unmatched label, each free cone has one matched boundary. In the A free gap, a free direction before its unmatched label is incident to B_l, after it to B_f; in the B free gap, before the unmatched it is incident to A_l, after it to A_f. No direction equals an unmatched label, since a free normal is not a polygon edge normal. If A_f is incident to B_f, then so is A_l. Avoiding mutual incidence forces B_f incident to A_l, contradiction. Otherwise A_f incident to B_l; avoiding mutual incidence forces B_l incident to A_l, so B_f is also incident to A_l. Whichever of B_f,B_l bounds A_l now gives mutual incidence. The same proof includes singleton runs. Hence only the preceding empty-gap/two-unmatched-gap case is possible, proving case 2.

This proof is unbounded in b and does not assume all positive paths have length three. The separate [finite diagnostic](../sims/peak_matching34.py) enumerates a relaxation of the incidence orders through eight peaks; its counts are b overlap orders and b*max(0,b-2) two-run orders at each b=1,...,8, with arbitrary positions of the two unmatched labels. This check is not the reason for the all-order exclusion.

## 3. New geometric bound for the overlapping family

Assume case 1 and b>=2. Rotate so the first selected peak T has flush normals a_1=0,b_1=b0 and free normal pi+t. By interlacing and pairwise overlap the selected labels are ordered
0=a_1<...<a_b<b_1<...<b_b<C=pi+r<D=pi+s<2pi.
All free normals lie between C,D, and the strict antipodal-cone location gives a_b<r<t<=t_last<s<b_1. Let W=(C,D)=0, P=(D,a_1), X=(a_b,b_1), Z=(b_b,C); the ordered pairs denote polygon vertices. There are no additional labels. In particular b_b-t<delta<pi/2 because t>a_b and the last peak's short arc has length <delta.

At each selected peak its larger-angle handoff enters on its second flush label and leaves on its first. This follows from the strict D monotonicity on the fixed base: as the other normals increase, the large half-angle tangent on the first base decreases, while on the second it increases. No earlier node after the previous selected peak can use the outgoing label, by the contiguous-block property and disjoint components; the reflected statement holds for the incoming label. This applies also to repeated links in a positive component.

Any C-flush optimum has a lift (alpha,beta,C) between the preceding cyclic relabeling of the last selected peak and T. Hence pi+t_last-2pi<=alpha<=0 and a_b<=beta<=b_1. The gap condition gives beta>r. If alpha lies in the W cone, its nonflush contact would be only at the triangle endpoint; alpha=D-2pi is forbidden by the diameter barrier. The endpoint alpha=0 is forbidden by T's outgoing block. Thus D-2pi<alpha<0, and its unique contact is P. The beta side contacts X uniquely or is b_1 flush. This leaves only a C singleton (P,X) or a C,b_1 double.

Use semiperimeter-one T parameters U,p,q and its extouches N,F as in section 1. Put k=2U^2/(1+U^2). The projection-cone inequalities from A6's seven-bound proof, valid for either reflected leg, are
tan(w/2)<kp,   2(kp)^3/(1+(kp)^2)<h=2Up^2/(1+p^2).
For completeness clearing positive factors in the first gives the sign of
N0=U(U^2-3)(U^2+1)+p(3U^4+2U^2-1)+Up^2(2U^4-4U^2-2)+4U^4p^3.
The high condition T0-3>-(1+T0)p^2 for T0=U^2>5/2 and Up<1 bound N0 below by p(3T0^2-4T0-4)+4T0^2p^3>0. The second follows since p(1+p^2)/(1+k^2p^2) is increasing on [0,1/U] (its derivative numerator is 1+(3-k^2)p^2+k^2p^4>0), and its resulting ratio at p=1/U equals 8T0/(T0^2+6T0+1)<1. Both inequalities are strict. For a smooth one-flush optimum with heights H,J, stationarity and D<4 give H^2/J=2u^3(1+v^2)/(1+u^2)^2<8u^3/(1+u^2)^3<=1, so J>H^2, and conversely.

On base b_1 the height H of P is >=kq by projection along a_1 (P precedes N on that side). The height J of Z above b_1 is the sum over boundary segments from F to Z of length times sin(theta-b_1), where theta ranges through b_1,...,b_b. Here 0<=theta-b_1<theta-t<delta<pi/2. Therefore J<n_t dot(F-Z)<=n_t dot F=2p q^2/(1+q^2)<2q^2<H^2, since k^2>2. This replaces the single-edge projection argument for the hexagon by an arbitrary chain; no intermediate label is ignored. A one-flush b_1 optimum with contacts P,Z is impossible.

Suppose K is a C,b_1 double. In the reflected b_1 frame its other base angle beta'=b_1-r has half-tangent v'<kq by the cone bound. Its unique P contact gives H=2v' u'^2/(1+u'^2). If u'<=1 then H<=v'<kq<=H, contradiction. So the other angle at b_1 is obtuse and both angles at C are acute, D_C<4. Every other C optimum would be one-flush (the only allowed double already uses both fixed sides), also D_C<4, contradicting pair comparison. Hence C occurs only at K.

Any earlier b_1-block node is between the previous selected peak and K. Its first normal alpha0<=alpha<0 and b_1-alpha0<pi force alpha0>b_1-pi>D-2pi, giving contact P. Its third normal is between b_b and C, strictly: b_b belongs to the other selected component, and C would give both fixed sides. It contacts Z uniquely. This would be the impossible b_1 singleton just excluded. Thus K is first on b_1 and alone on C, so is a two-flush endpoint of T's positive component. Contradiction. This explicitly handles interior nodes with repeated shared labels.

For a C singleton, its heights satisfy H_C=n_r dot P<J_C=n_r dot X, by summing positive projections along the chain P to X of edge normals a_1,...,a_b<r. Stationarity gives sin(alpha_C)/sin(beta_C)=H_C/J_C<1, so alpha_C<beta_C (sum<pi). Also beta_C<b_1-r, hence both are acute. The reflected cone bound then gives J_C=2u v^2/(1+v^2)<2v^3/(1+v^2)<2(kq)^3/(1+(kq)^2)<h_b1. But X is on a_b,b_1, and n_r is a positive linear combination of n_a_b,n_b1 with coefficients summing to more than one; their support offsets relative W are nonnegative. Thus J_C>=min(h_a_b,h_b1), implying h_a_b<h_b1. Reflection interchanges first and last peaks, reverses cyclic order, and proves D can only be a singleton and requires h_b1<h_a_b. Both labels cannot be used. This proves the claimed all-overlap deficit.

## 4. Independent reconstruction of the all-order excircle fan

A86's exact frozen seed A148 has blob beacae25ed8feb97db28e6a80237300dfec61ba5, checker b71e96c8ef5edbb0731b14918648e7095cef3b44. For its leg ties set r=(1+K^2s^2)/(K^2(1+s^2)), x=Ur,y=Ks; the root equation yields (K-1)x^2+(K+1)x/U=2 and q=Us^2/(1+s^2)=xy^2/(1+y^2). Clearing positive denominators gives p(s+y)(1+1/(Ux))=2sy and U-x=q(1/s^2-1/y^2), so the AM-GM lower cost difference is exactly zero between peak and leg singleton. The inverse stationary contact construction uses the cubic B^3-(L2+2Delta)B+2L2=0 and pqB^2=(1-B)((B-Delta)^2+(q-p)^2). For m0=1-B,k0=B-Delta,H0=k0^2+(q-p)^2 the cubic gives H0=m0(B^2-L2),2Bk0=(1+m0)(B^2-L2). With C_a=(k0+(q^2-p^2)/k0)/2, C_b=k0-C_a, both squared norms C_a^2+p^2 and C_b^2+q^2 are H0(H0+4pq)/(4k0^2)=m0^2. The positive half-angle formula then forces xy=m0, with positive B,k0 and sum of base angles <pi. Thus the nested IVTs establish exact cost, not a numerically near-zero residual. The far-base scalar root gives f+g+2xy=2 in semiperimeter-one coordinates. Strict support/convexity/extouch signs of the seed are the 312 integer interval obligations.

The global seed inequalities reduce to G(s)=-2X_L+p(1/s-s)+2X_R-1+2sqrt(q(s-q)) for s>q by AM-GM. Its second derivative is positive on a single interval because (s-q)/s^2 is unimodal. Therefore a strict stationary zero with G''>0 is the only interior local minimum, and finite endpoint bounds give the stated global exclusion. The seed uses switched supports past the peak for each leg, and a switched right support on the E tail. At each retained s AM-GM equality specifies the unique other tangent and unique supporting intercepts; the flush lemma exhausts global minima. Distinct largest tangents certify shapes. I checked the analytic sign-to-global bridge rather than treating local roots as global optimizers.

For the fan branch, orient the outward normal n(theta), tau=n', and fixed selected contacts L=A,R=B0. Heights p=h-n dot L,q=h-n dot R, chord Delta=tau dot(R-L). At a perimeter-one smooth zero, Phi=2Delta+p a(x)+q a(y)+xy-1=0, a(x)=1/x-x. Stationarity gives p=y x^2/(1+x^2),q=x y^2/(1+y^2). Hessian [[2p/x^3,1],[1,2q/y^3]] is positive definite exactly D<4, and Phi_h=(x+y)(1-xy)/(xy)>0. Thus the analytic implicit function theorem in (h,x,y) applies (first row Phi_x=Phi_y=0). Writing H(theta,beta) for the value solving Phi=0 with fixed beta=(x,y), H=c(beta)+n dot Z(beta), c=xy/(x+y)>0. At its stationary pair H_beta=0, H_betabeta=-Phi_betabeta/Phi_h negative definite. Hence h+h''=c+H_theta,beta(-H_betabeta)^(-1)H_beta,theta>0. This verifies curvature without assuming a near-square or symmetric branch.

In tangent coordinates origin at the left triangle endpoint, X_L=p a/2, X_R=B-q b/2, B=(1-xy)/2, b=a(y). Differentiating H at fixed beta gives
h'-tau dot U=[a*(p a/2)+b*(B-q b/2)+2(p-q)]/(a+b)=x(1-xy)/(2(x+y)),
using p(a^2+4)=y(1+x^2), q(b^2+4)=x(1+y^2). Thus h n+h' tau is exactly the opposite-excircle point, not just some envelope point. The variation-of-constants identity h(phi)-n(phi) dot X(theta)=integral_theta^phi (h+h'')(s) sin(phi-s) ds is positive for both orientations of integration when 0<|phi-theta|<pi.

The three-point argument sets origin at the extouch (in the candidate polygon). Consequently f,g>=0 regardless of edge length, a crucial difference from assuming a long base segment. On the exact box 461/1000<x<462/1000,193/1000<y<194/1000, independent rational endpoint substitution gives p in (.0338,.0342),q in (.0165,.0168), z=(1-xy)/(x+y) in (1.38,1.40), left X in (-.295,-.288), right X in (.091,.095). For s<=q, f_L(q)-1>.576+.0338(1/.0168-.0168)-1>0. The positive zero c of f_L satisfies c>16.8, while G(c)>2*.091-1+2*.526>0 since .0165(16.8-.0168)>.526^2. Also G(q)>0 and G(x)=G'(x)=0 with G''(x)>0 by the Schur complement. The derivative-shape lemma gives the unique zero on [q,c], and the increasing right lower term after c excludes the rest. No dependence on short-edge length appears.

For any finite fan choose nearby normals strictly between C and E and intersect the original polygon with their halfplanes. Their distinct envelope points are strict witnesses inside all other new and old halfplanes. The five retained original vertices remain; W lies to the left of the original C extouch, so every inserted normal has strict slack at W by the sine sign; the other retained vertices have original strict C slack. The old E edge persists at B; its new endpoint converges uniformly to Y0 because all C-like lines approach C and are uniformly transverse to E. In particular the old E extouch stays strictly inside E. Its strict small-s, switched-tail and endpoint margins persist; exact stationary equal cost is unchanged because the contact lines are fixed and f+g is invariant under translation of base origin. The four untouched bases retain endpoints and their supporting vertices; the new and C bases use the uniform three-point proof. Every old triangle still contains the cut polygon and retains its supports. Every new candidate has strict unique nonbase contacts, so no double-flush collision. Exactly 7+k=N+1 minima. At fixed shape there are at most six ordered half-angle pairs; stationarity fixes p-q=n dot(R-L), strictly increasing along the C arc since its derivative is Delta>0. Excluding finitely many angles separates every new shape.

To prescribe fewer minima at fixed N, raise the selected new offsets slightly, still intersecting P. Their displaced stationary extouch points remain strict witnesses in all other halfplanes by continuity for this fixed finite set. The cost derivative at stationarity is (a(x)+a(y))/(1-xy)>0. After rescaling by its new cost, the same three-point box and strict support proof excludes every cost-one triangle on a moved base. Unmoved base proofs and old E uniform margins persist. Exactly the desired 7<=m<=N+1 remain. This is an analytic proof with the arithmetic seed/box obligations separated; it makes no full Lean claim.

## 5. Three-peak diameter obstruction: elimination of the two-run residual

**New lemma.** Let T1,T2,S be three high-high optimal peaks of a convex polygon, all with semiperimeter one. Suppose T1 and T2 have distinct alternating short-arc endpoints a1<a2<b1<b2 and a common free contact W. Write their free normals pi+t1, pi+t2 with a2<t1<=t2<b1. Suppose the free vertex of S has incident outward normals a2,b1. These hypotheses are impossible.

This is exactly the residual incidence pattern in case 2 of Section 2: choose the first and last A peaks and any B peak, not necessarily consecutive in the full cyclic optimum sequence. No assumption on lengths of path components is needed.

### Exact common normalization and contact lengths

For each peak i use U_i=cot((b_i-a_i)/2)>sqrt(5/2), p_i=tan((t_i-a_i)/2), q_i=tan((b_i-t_i)/2), and
```
x_i=p_i q_i,   y_i=U_i q_i,   z_i=U_i p_i,   x_i+y_i+z_i=1.
```
Use analogous U_s,p_s,q_s,x_s,y_s,z_s for S with its own local normal coordinates. All lengths are positive. Since y_i z_i=U_i^2 x_i and y_i+z_i=1-x_i,
```
(1-x_i)^2 >= 4 U_i^2 x_i > 10 x_i,
0 < x_i < 17/200.
```
The last inequality follows by evaluating the two sides at 17/200 and monotonicity on [0,1]. Each peak has unique obtuse apex, so its diameter is the length 1-x_i of its longest side. In coordinates relative to W, with e_theta=(-sin theta,cos theta), the two leg extouches of Ti are
```
N_i=-z_i e_(t_i)+x_i e_(a_i),
F_i= y_i e_(t_i)-x_i e_(b_i).
```
These are the actual opposite-excircle contacts, hence belong to P and every optimal enclosing triangle. Equivalently their distances from the apex are y_i,z_i along the two rays. The cosine law gives
```
|N_i-F_i|^2=(1-x_i)^2-4 U_i^2 x_i/(1+U_i^2)>1-6x_i+x_i^2
             >= (1-(7/2)x_i)^2,
```
because the last difference is x_i(1-(45/4)x_i)>0 for x_i<17/200<4/45. Both sides after taking square roots are positive. Since S contains N_i,F_i and has diameter 1-x_s, we obtain
```
x_i > (2/7)x_s                    (i=1,2).           (5.1)
```

### The narrow cone imposes a uniform small-angle bound

Let w=b1-a2>0. This is the angular width of S's free-vertex normal cone. The exact free-extouch angle formula of Section 1 implies w<=epsilon_s=pi-phi_s<pi/12. Writing T=U_s^2>5/2, it yields
```
tan(epsilon_s)=4 T^(3/2) x_s /
                [(T^2-1)(1-x_s)+4 T x_s].
```
In particular
```
k=tan(w/2) < (31/20)x_s.                              (5.2)
```
Indeed tan(w/2)<=tan(epsilon_s/2)<tan(epsilon_s)/2. The function g(T)=2 T^(3/2)/(T^2-1) is strictly decreasing for T>1 (differentiate). For 5/2<T<=4 the denominator divided by x_s's coefficient is bounded using (T^2-1)(1-x_s)+4T x_s >= T^2-1. Thus tan(epsilon_s)/(2x_s)<=g(5/2), whose square is 1000/441 < (31/20)^2. For T>=4 the same ratio is at most g(4)/(1-x_s)<(16/15)(200/183)<31/20. This proves (5.2) with a rational constant independent of shape and scale.

Put Delta=t2-t1 in [0,w). Because N1 lies inside T2's free supporting halfplane through W, n_(t2) dot N1>=0. Consequently
```
sin Delta <= (q1/U1) sin(t2-a1) <= q1/U1
           <= sin w/[U1(1+cos w)] < (sin w)/3.
```
Here q1<=tan(w/2)=sin w/(1+cos w); U1>31/20 and cos w>24/25 follow from U1^2>5/2 and w<pi/12<4/15. Concavity of sine on [0,w] now gives Delta<w/3 (also immediate at Delta=0), and cos Delta>99/100. Define beta1=b1-t1 and alpha2=t2-a2. They satisfy 0<beta1,alpha2<w and beta1+alpha2=w+Delta<4w/3. Convexity of tan on [0,w/2] bounds q1<=k beta1/w and p2<=k alpha2/w. Hence
```
q1+p2 <= (4/3)k,
q1^2+p2^2 <= (10/9)k^2.                              (5.3)
```
For the latter, two numbers in [0,k] with sum at most 4k/3 attain their largest squared sum at k,k/3; equivalently maximize a convex quadratic on the indicated polygon.

### A mixed extouch span exceeds S's diameter

Let X=x1+x2 and Y=y1+z2. Since U_i p_i,U_i q_i<1 and U_i>3/2, p1,q2<2/3. By (5.2)-(5.3),
```
X=p1 q1+p2 q2 < (2/3)(q1+p2) <= (8/9)k < (62/45)x_s.
```
Also U1 p1<1 and U2 q2<1 give y1=U1 q1<q1^2/x1 and z2=U2 p2<p2^2/x2. By (5.1)-(5.3),
```
Y < (7/2)(q1^2+p2^2)/x_s
  <= (7/2)(10/9) k^2/x_s < (6727/720)x_s.
```
The two points N1 and F2 have the same origin W in their extouch formulas. Project their difference onto e_(t1):
```
|F2-N1| >= e_(t1) dot (F2-N1)
         >= (z1+y2)cos Delta - X
          = (2-X-Y)cos Delta - X.
```
Both N1,F2 belong to S, so this is <=1-x_s. Rearrangement gives
```
Y + (1+1/cos Delta)X >= 2-(1-x_s)/cos Delta
                        > (98+100x_s)/99.
```
On the other hand the strict upper bounds and cos Delta>99/100 imply
```
Y + (1+1/cos Delta)X
 < [6727/720+(1+100/99)(62/45)] x_s
 = (863381/71280)x_s.
```
These are incompatible for 0<x_s<17/200, since the coefficient difference is positive and
```
98/99 - (863381/71280-100/99)*(17/200)
 = 658523/14256000 > 0.
```
The rational constant checks are executable in [the exact-arithmetic companion](../sims/peak_diameter34.py). The proof itself is analytic, with no numerical search or interval coverage claim.

### Improved unrestricted bound

The three-peak obstruction eliminates the two-run residual at every order, not just N=8. Consequently **if b>=2 and N=2b+2, every chosen peak has a common free vertex with the two unmatched labels, and at least one of those labels is unused by every optimum**. For even N>=6 either b<=(N-4)/2, giving M<=E+b<=3N/2-2, or b=(N-2)/2, where the unused label gives M<=N-1+b=3N/2-2. The prior odd bound remains unchanged. Thus for every N>=5,
```
f(P) <= M(P) <= N+floor((N-3)/2).
```
For N>=6 the A86 uniform N+1 lower bound and this upper bound place both unrestricted maxima in [N+1,N+floor((N-3)/2)]. The hexagon maximum remains exactly seven; the heptagon range is 8--9 and the octagon range is now 9--10 (not an exact octagon solution). This strengthens the unrestricted even-order upper bound by one at every even N>=6. All new upper results are author-level pending independent review; there is no change to the original-area verified count.

## 6. Next frontier

Exclude configurations with three unmatched labels at odd order or four unmatched labels at even order, or construct more than N+1 genuinely distinct geometric/shape minima. The exact three-peak diameter obstruction also applies beyond the extremal deficit whenever its shared-free-vertex and incident-overlap hypotheses hold; whether it forces new charging inequalities at m>=3 is open. The old all-order lower construction remains independently ACCEPTED on its explicit dependencies. The previous relaxed abstract-order diagnostic is deliberately retained; its two-run orders satisfy combinatorial incidence alone, not the new geometric inequality.
