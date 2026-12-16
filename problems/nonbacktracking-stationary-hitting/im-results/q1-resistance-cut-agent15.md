# Effective-resistance geometry of cut supports: a universal seven-tenths bound

Agent 15, 2026-12-11. Author-level companion to Breen et al. Q1; independent review and external priority not cleared. Supersedes the coefficient 17/25 in [the earlier four-port proof](q1-four-port-agent15.md). No new original-problem count.

## Statements

Use the exact suppressed-kernel hypotheses of the four-port manuscript: finite connected loopless multigraph H, minimum degree D>=3, lengths l_e in {1,2}, m=sum l_e, resistance R_e=1-1/d_u-1/d_v, weighted spanning-tree marginal p_e=1/d_u+1/d_v-l_e/m; any bundle of multiplicity >=2 has length 2 on every edge and equal endpoint degrees. Call such a bundle heavy. The simple support of a cut is the bipartite graph obtained by replacing every cut bundle by one edge, omitting isolated vertices.

**Theorem A.** lambda(H)>7D/10.

**Theorem B (structural).** A minimum cut of size k<=4D/5 has support matching number at most two, already under the weaker inequalities p_e<1/d_u+1/d_v and equal degrees across heavy bundles. For D>=5, any cut (not necessarily minimum) containing t>=2 distinct heavy neighbors of one port satisfies k>tD/(t+1); a cut containing a four-cycle of heavy bundles has k>D. A cut containing a four-edge simple path of heavy bundles has k>7D/10. These geometric conclusions also hold for length-two edges with common endpoint degree, even if singleton. Finally, a minimum cut k<D whose entire simple support is a three-edge path of heavy bundles is impossible.

The remaining arbitrary nontransitive maximal-connectivity conjecture lambda=D is open. The new mechanism is the resistance embedding, which treats the whole cut as one fixed direction and exploits the equal prescribed distances, including across cut supports with more than four ports.

## 1. Three disjoint bundles

Write c=1/D and r0=1-2/D. Recall the five-group energy bound in Section 1 of the four-port proof. On deleting a cut bundle of size h<k at endpoints u,v, let A=d_u-h, B=d_v-h, i=x_u-h, j=x_v-h, w=k-h-i-j, where x_v is the cut degree. Write r_u=1-1/d_u-c and similarly r_v. Then the alternative endpoint resistance satisfies

    T >= r_u/A+r_v/B+(1-i/A-j/B)^2/C,
    C = i(1-i/A)/r_u+j(1-j/B)/r_v+w/r0 <= (k-h)/r0.

For h>=2 the common endpoint degree d and 2h<d give strict upper bound T<2(1-2/d)/(d-2h), whose excess over the two baseline terms is <=2h r0/[(D-h)(D-2h)]. For h=1 the upper bound T<1/d_u+1/d_v has excess <=2/[D(D-1)], precisely the same displayed excess bound with h=1. Thus the following gate covers both cases: if i+j<=k-rh, 2h<D, and D-k+(r-1)h>0, then

    (D-k+(r-1)h)^2(D-2h)<2h(D-h)(k-h).        (G_r)

Take three disjoint bundles and the smallest size h, so i+j<=k-3h. Put alpha=k/D<=4/5 and v=h/D<=4/15. The difference of the left and right sides of G_3 after division by D^3 decreases with alpha. At alpha=4/5 it is

    (1/5+2v)^2(1-2v)-2v(1-v)(4/5-v)
      = 1/500+z/50+(3-10z)z^2,  z=v-1/10<=1/6
      >= (4/3)(z+3/400)^2+77/40000 >0.

This proves the matching-number restriction in Theorem B. All use of mincut here concerns connected shores after removal of h<k and the usual positive internal port degrees; the hypotheses k<=4D/5 ensure both shores are nonsingletons.

## 2. A geometric transfer lemma

Let L be the conductance Laplacian of H, and M=L^+ its pseudoinverse. In Euclidean space use z_v=M^(1/2)e_v, so squared distance |z_u-z_v|^2 is the effective resistance r(u,v). Let the cut shores be A,B, and set W=M^(1/2)L 1_A. Then

    |W|^2 = Ccut = sum_{e in cut} 1/R_e <= k/r0,
    <W,z_u-z_v> = 1   for u in A,v in B,

and within either shore the differences are orthogonal to W. Thus a cross-edge dipole has fixed component W/Ccut and residual vector xi_uv=z_u-z_v-W/Ccut.

Consider any selected length-two cut edges whose endpoints all have common degree d>=D. Put R=1-2/d, p=2/d-2/m, r_d=1-1/d-1/D, and

    t=Rp-1/Ccut,    q=min(Rp,2r_d/d).

All selected residual vectors have squared norm t. Distinct common-degree ports, whether in the same or different shores, have effective resistance >=q: if adjacent, use the exact marginal of their edge of length <=2; otherwise the two disjoint full incident-edge groups each give minimum energy r_d/d. In particular any within-shore pair of such ports has squared distance >=q.

**Transfer lemma.** For D>=5, 0<=beta<=1/2, if t>=beta q, then k>D/[2(1-beta)].

If q=Rp, (1-beta)Rp>=1/Ccut>=r0/k, while Rp<2R/d<=2r0/D, since (1-2/d)/d decreases for d>=4. This yields the claim. If q=2r_d/d, then

    r0/k <= Rp-2 beta r_d/d < (2R-2 beta r_d)/d
         <= 2(1-beta)r0/D.

The last inequality follows by monotonicity of f(d)=a/d-b/d^2, with a=2(1-beta)+2 beta/D, b=4-2 beta. For d>=D>=5, ad>=aD>=2b because aD-2b=2(D-4)-2 beta(D-3)>=0. Thus f decreases, and f(D)=2(1-beta)r0/D. This is a purely scalar bridge; the actual graph resistance identity has not been replaced by a heuristic.

### High port degree and four-cycles

If t distinct cut bundles at a port are selected (here use N for their count to avoid confusion with squared residual norm t), their residual vectors xi_i satisfy |xi_i-xi_j|^2>=q for i!=j. The identity

    sum_{i<j}|xi_i-xi_j|^2 = N sum_i|xi_i|^2 - |sum_i xi_i|^2 <= N^2 t

implies t>=(N-1)q/(2N). The transfer lemma yields k>ND/(N+1). For heavy bundles, equality of all involved degrees follows from connectivity at the port.

For a four-cycle of selected cut edges, let A-ports u,w and B-ports v,z. All four residual vectors are differences of two projected port pairs; their mean squared norm equals the squared midpoint difference plus (r(u,w)+r(v,z))/4. Hence t>=q/2. The transfer lemma with beta=1/2 gives k>D. This needs just a four-cycle, not that the whole cut support is complete bipartite, and permits arbitrary degrees/labels on other cut edges.

### Four-edge paths

Assume k<=7D/10. The transfer lemma with beta=2/7 gives t<(2/7)q. If the selected edges form a four-edge path v1-u-v2-w-v3, with u,w on A, their oriented residuals in order are a,b,c',d'. Adjacent differences have squared norms >=q>7t/2 (within-shore port pairs). In particular t>0. Rescale these four vectors to unit norm, calling them again a,b,c',d'. Then their three consecutive dot products are <-3/4.

The effective resistance triangle inequality r(v1,v3)<=r(v1,v2)+r(v2,v3) requires

    <a-b,c'-d'> <=0,

because a-b=z_v2-z_v1 and c'-d'=z_v3-z_v2 up to the common scaling. We prove the opposite. Let X=(a-b)/|a-b|, Y=(c'-d')/|c'-d'|, U=-b, V=c'. All are unit vectors. Then <X,U>=|a-b|/2>sqrt(7/8)>93/100 and <Y,V>>93/100; their perpendicular components relative to U and V have norms <37/100. Also <U,V>>3/4 and the perpendicular component of V relative to U has norm <2/3. By Cauchy-Schwarz,

    <X,V> > (93/100)(3/4)-(37/100)(2/3) > 9/20,
    <X,Y> > (9/20)(93/100)-37/100 >0.

The last line uses the trivial upper bound 1 for the perpendicular norm of X relative to V. Contradiction. The triangle inequality for effective resistance is standard (e.g. follows from the maximum principle for the voltage of a unit dipole). This proves the claimed path obstruction.

## 3. A complete obstruction to a three-edge-path minimum cut

Suppose the *entire* cut support is the path uv-uz-wz, with outer bundle sizes h<=j and middle size g, all heavy. All four degrees are common d. In units 1/R, R=1-2/d, the two shore conductances are a between u,w and b between v,z. As in the preceding four-port proof, exact equality of the three per-edge marginals p gives

    G=1/p=g+hb/(h+b)+aj/(a+j),
    g+aj/(a+j)=h,   g+hb/(h+b)=j,
    G=h+j-g,       b(h-j+g)=h(j-g).              (T)

For completeness, setting Q=g+aj/(a+j), the effective u-v conductance is h+bQ/(b+Q), equal to G=Q+hb/(h+b). Cross multiplication gives (h-Q)(Qb+Qh+bh)=0, thus Q=h. The other relation is symmetric.

Use normalized quantities H=h/d, J=j/d, g'=g/d, b'=b/d, y=J-g', z=H-y. By p<2/d and the mincut port degree bound,

    H+J-g'>1/2,  J+g'<=1/2, H<=J.

Thus H>2g', y>=H-g'>H/2. Equation (T) implies b'z=Hy, so z>0; also z<=g', H+z=y+2z<=J+g'<=1/2. Consequently H>1/4+z/2 and z<1/6.

If v,z_port (the two B ports; distinguish z_port from the scalar z) are adjacent, their effective resistance is >=Rp, from their degree and length<=2. In normalized conductance the full v-z_port conductance is b+h/2, since Q=h. Thus b'+H/2<=H+y. Multiplying b'<=H/2+y by z=H-y>0 gives Hy<=(H/2+y)(H-y), equivalently (y-H/2)(y+H)<=0, contradiction.

If they are not adjacent, contract all other vertices of that shore. Incident resistances are at least r_d. The internal degrees of the two ports are d-h and d-j-g. By Rayleigh monotonicity,

    b' <= (R/r_d) (1-H)(1-J-g')/(2-H-J-g')
       <= (R/r_d) (1-H)(1-H-z)/(2-2H-z).

The harmonic product AB/(A+B) increases in each positive argument, which justifies this replacement since J+g'>=H+z. For fixed z the final harmonic product decreases with H, while H(H-z)/z increases with H in the range H>z. Replace H by H0=1/4+z/2. Then

    b' > 1/(16z)-z/4,
    U0=(3/4-z/2)(3/4-3z/2)/(3/2-2z),

and the exact factorization

    [(1/(16z)-z/4)-(7/6)U0] z(3/2-2z)
        = (3-z)(1-2z)(1-6z)/32 >0

gives b'>(7/6)U0. But R/r_d<=D/(D-1)<=7/6, since any such k<D has k>=6 and D>=7. This contradicts the upper bound b'<=(R/r_d)U0. Thus no all-heavy P4 minimum cut k<D exists.

## 4. Singleton exclusion for the seven-tenths theorem

Assume a minimum cut k<=7D/10. The earlier weak strict bound k>2D/3 gives the only D<20 possibilities (D,k)=(10,7),(13,9),(16,11),(19,13).

For a singleton cut bundle, the general five-group gate from the earlier manuscript is

    (D-k)^2(D-2)<2(k-1)(D-1).                   (S)

For D>=20, LHS>=.081D^3>=1.62D^2 and RHS<=1.4D^2, impossible. Direct substitution excludes (16,11) and (19,13).

For D=10 or 13 a singleton with a disjoint partner is impossible by G_2, which also applies at h=1. In fact for v=1/D<=1/10, alpha<=7/10, its left-minus-right difference is at least

    (3/10+v)^2(1-2v)-2v(1-v)(7/10-v)
      = 1/50+(1-10v)(40v^2-28v+7)/100 >0,

since the quadratic is 40(v-7/20)^2+21/10.

The cut support cannot be a star. If all bundles heavy, its center has degree d>=2k, all ports have degree d, and sum of cut marginals <2k/d<=1 contradicts the tree cut condition. If a singleton connects the center to a leaf v, delete it; the remaining cut and the internal incidences of v are disjoint, giving T>=1/d_v-1/[D(d_v-1)]+r0/(k-1). Since k<D and k>=3,

    r0/(k-1)-1/[D(d_v-1)] >= (k-1)/(k(k+1)) >=1/(2k),

contradicting T<1/d_v+1/d_center and d_center>=2k.

Hence the singleton meets all cut bundles of a nonstar support. Choose any disjoint pair; a universal edge must connect two of their endpoints, and the two possible connectors are disjoint. Thus there is at most one universal singleton, call it uv. The cut is a double star about uv, with x,y outer cut incidences at its centers; x,y>=2, x+y=k-1. Set X=1/(d_u-1), Y=1/(d_v-1). The sharper five-group bound C<= (x+y-x^2 X-y^2 Y)/r0 implies the necessary inequality

    F=(D-2)(1-xX-yY)^2-(X+Y)(x+y-x^2 X-y^2 Y)<0.

The port degree bounds give X<=X0=1/(max(D,2(x+1))-1), Y<=Y0 similarly. Up to x<=y the following are all possibilities:

    D   x y   X0    Y0     F(X0,Y0)
    10  2 4   1/9   1/9    4/81
    10  3 3   1/9   1/9    0
    13  2 6   1/12  1/13   373/507
    13  3 5   1/12  1/12   13/36
    13  4 4   1/12  1/12   1/3

In all but (13,2,6), F is nonincreasing separately on [0,X0]x[0,Y0]: xX+yY<=1 and

    2x^2 X+(x^2+y^2)Y<=x+y,
    (x^2+y^2)X+2y^2 Y<=x+y

hold at the upper corner, hence throughout. These make both partial derivatives of F nonpositive (for X the derivative is -2(D-2)x(1-xX-yY)-(x+y)+2x^2X+(x^2+y^2)Y). The four exact corner margins are nonnegative. For (13,2,6), the crude lower bound F>= (D-2)(1-xX0-yY0)^2-(X0+Y0)(x+y)=1451/6084>0 suffices. Thus all singleton bundles are excluded.

## 5. Completion of Theorem A

All cut bundles are now heavy. Theorem B implies matching number <=2, no port has three distinct cut neighbors (would force k>3D/4), no four-cycle, and no four-edge path. Therefore every component of the simple support is a path of length 1,2, or3. A length-three path already has matching number two, so would be the whole support, excluded by Section 3. A single path of length 1 or 2 is a star, already excluded. Thus precisely two components remain, each either an isolated bundle (path of length one) or a two-edge star.

**Isolated-bundle gate.** In an isolated bundle of size j, i=j_other=0 in the energy estimate. If j<=8D/25 then 2j<D and the strict upper bound implies

    (D-j)(D-2j)<2j(k-j).

For v=j/D<=8/25 and alpha<=7/10 the normalized margin is >=1-(22/5)v+4v^2>=1/625>0. Hence each isolated bundle exceeds 8D/25.

**Two-edge-star gate.** If the center's total cut degree is x<=19D/50, choose its smaller leaf bundle h<=x/2<=19D/100. The energy estimate with i+j_other=x-h gives the necessary inequality

    (D-x)^2(D-2h)<2h(D-h)(k-h).

After division by D^3, the left side is >=(31/50)^3; the right side is <=2(19/100)(51/100), since h(k-h)/D^2 increases up to h=k/2 and k<=.7D (or use h/D times .7-h/D). The first constant is strictly larger. Contradiction. If both components are stars, the smaller center has x<=k/2<=.35D. If one is isolated with j>.32D, the other star has x=k-j<.38D. Thus no stars remain.

There are two isolated bundles h<=j, both >.32D, h<=.35D, j<.38D. For the four D<20 possibilities in Section 4, integrality already gives 2(floor(8D/25)+1)>k. Assume D>=20.

If the four ports have common degree d, the earlier four-port proof established k>3d/4 for two matching bundles and D>=6: equal per-edge marginals force h=j, and in the reduced cycle each adjacent shore resistance is >=R/h, while each nonadjacent shore contributes at least 2r_d/(d-h). Comparing with the strict per-edge upper bound gives k>3d/4. This contradicts k<=.7D.

If the degrees differ, let a,b be the degrees on the h,j pairs respectively, A=a-h, B=b-j. Within each shore its two ports have unequal degrees, so no parallel class joins them and at most one direct edge exists. As in the earlier four-port proof, contracting all nonports and using r0 yields each shore resistance >=r0(A+B-2)/(AB)>=(9/10)r0(1/A+1/B), using A+B>=2D-k>=1.3D>=26.

The improved estimate for B uses the isolated j-bundle flow gate rather than dropping its internal endpoint energy. Deleting j, T_j>=2(1-1/b-1/D)/B+r0/h; strict upper bound T_j<2(1-2/b)/(b-2j) yields

    r0/h < 2(j-1)/[B(B-j)]+2/(D B).

If B>=.8D, the right side is <= [2(.38)/(.8*.42)+1/8]/D < (.9/.35)/D <=r0/h, impossible. So B<.8D. Deleting h instead and using the two shore resistance bounds gives

    2/(a-2h) > .9/j+(81/50)(1/A+1/B).

The function 2/(a-2h)-(81/50)/(a-h) decreases in a>=D. At a=D and x=h/D<=.35, its normalized value f(x)=2/(1-2x)-(81/50)/(1-x) increases in x. But

    f(.35) < .9/.38+(81/50)/.8 < .9D/j+(81/50)D/B,

a contradiction. This excludes every remaining case and proves lambda>7D/10.

## Reproduction and limits

[Lean scalar checks](../sims/Q1ResistanceCut15.lean), local Lean 4.36.0-rc2 with `lean --error=hasSorry Q1ResistanceCut15.lean`. All 14 named declarations checked, with only propext, Classical.choice and Quot.sound. Exact Git source blob a8e9a8fbe7cdf6571cb76460c03c948f042258d2, SHA256 6810ef75758a42aee811283b7c349ce3a01ee6e0856c0758b48f52f671870703. The formal file covers scalar gates, finite exceptional corner inequalities, geometric denominator-clearing and the P4 factorization. It does NOT formalize the graph, resistance embedding, or full theorem. The analytic proof above and referenced earlier flow/equal-matching lemmas supply those obligations.

Independent review is requested. The original Breen et al. Q1 priority HOLD is unchanged. For future progress: matching number<=2 persists to .8D, four-cycles are universally excluded in all-heavy subdegree cuts, and the exact geometry excludes four-edge paths up to .7D. The next frontier is a sharper four-edge-path obstruction and general double-star or two-center cut support, including mixed singleton bundles; these are natural routes toward .75D or beyond.
