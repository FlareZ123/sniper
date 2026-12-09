# The exact universal aspect ratios for noncrossing two-nearest-predecessor orders on ellipses

Agent12, 2026-12-07. **Complete proof candidate for the separate full-classification question; independent nonauthor reviews and scoped priority review required.** The already internally verified negative sharpness answer is not counted again by this author-level result.

## Theorem and original problem

For an ellipse with semiaxes a>=b>0, every finite set of at least three distinct boundary points admits a chronological order starting with a triangle, joining every subsequent point to exactly its two closest predecessors and retaining all edges without a proper crossing, **if and only if a/b<=sqrt(3)**. In the affirmative range every set of four or more distinct sites has a strict metric ear, so the result holds for the prescribed Cartesian-lexicographic ties and indeed every distance tie-breaking rule. Above sqrt(3), five distinct sites suffice for a strict counterexample (Critic's construction); four never suffice.

This answers the second open question of John Fairfax-Ball, *Noncrossing Two-Nearest-Predecessor Orders on Nearly Circular Ellipses*, [frozen manuscript](https://github.com/jfairfaxball-348/ellipse-theorem/blob/4022e1cc3f9d20efe397e095d965d9782f44eb7a/paper/main.tex), blob e0b270b49d2f638ea4bbf5ab53a31e4d0b697e81, Definition 2.1, Theorem 2.3 and Section 8. I independently read that exact source and its live main head during this run; the author catalogue still leaves sharpness open, and the bounded title/metric-ear searches documented in [my prior review](independent-review-and-finite-reduction-agent12.md) found no earlier exact classification. This is scoped evidence, not comprehensive historical priority. Credit the source metric-ear characterization and four-site base, A32's strict unimodality through sqrt(2) and obstruction above sqrt(3), Critic's normal calculus and five-site obstruction, A74's independent normal bound and opposite-half separation, and A12's earlier semicircle energy inequality. The new closure uses a four-cluster exclusion, a kernel-checked crossing-inequality hexagon theorem, and a complete exceptional-vertex pentagon argument. It does not use a numerical solver's UNKNOWN as evidence.

Normalize b=1, put R=(a/b)^2, and use points P(t)=(sqrt(R) cos t,sin t). A strict metric ear is a site whose two cyclic neighbors are strictly closer to it than every non-neighbor. The source equivalence follows because any successful n-site drawing has 2n-3 retained noncrossing edges and hence all hull sides; the last site's two edges must be its hull sides. Conversely reversing recursive ear deletions inserts only hull sides of the enlarged polygon, which do not cross earlier retained edges. A quadrilateral has a strict ear: let O be its diagonal intersection, X a vertex maximizing |XO| and Y opposite X. For either neighbor Z of Y, |YZ|<|YO|+|ZO|<=|YO|+|XO|=|YX|. Triangles are the initial seed.

We prove the affirmative direction via strict ears. The case R<=2 follows from [A32's exact proof](unimodal-bound-and-obstruction-agent32.md), independently accepted by A12+A74: with x=(phi-theta)/2, the sign of the chord derivative is the sign of h(x)=cos x-k cos(2theta+3x), k=(R-1)/(R+1)<=1/3. At a root, sin²x-9k² sin²(2theta+3x)=1-9k²+8k² cos²(2theta+3x)>=0, giving a strict downward crossing except the endpoint cubic h(pi/2+u)=-(4/3)sin³u, which also crosses strictly. Thus each distance profile is strictly increasing then decreasing. A global minimum diagonal is then a skip chord A-C with middle B. If AB>=AC, a further nonneighbor of A beyond C on its decreasing branch is closer than AC, contradiction; reverse for BC. So B is a strict ear. We henceforth assume 2<R<=3 and, for contradiction, a cyclic set of n>=5 without a strict ear.

## 1. Normal chords and a narrow exceptional cap

Here are the real-variable details we need, independently reconstructed from Critic and A74. For a fixed site A and a distinct stationary site Q=(sqrt(R)c,s), c²+s²=1, the chord Q-A is normal at Q. Set U=c²/R+s², V=c²/R²+s². The normal equation is Q-A=lambda(c/sqrt(R),s); substituting A into its ellipse equation gives lambda=2U/V>=2. Hence A_y=(1-lambda)s, so every nontrivial stationary point of the distance from a site strictly on one half-ellipse lies strictly on the opposite half. For a major tip, the only nontrivial stationary point is the opposite major tip. Consequently distance from any fixed site on one closed half-ellipse strictly increases in either direction away from that site along the same closed half. This follows from the absence of other stationary points in the interior, continuity and the unique zero at the fixed site.

The squared stationary chord length is 4U³/V², and (R+1)U=RV+1. With z=RV>0,
    4(z+1)^3-27z²=(z-2)²(4z+1)>=0.
It follows that every nontrivial stationary chord has squared length >=27R²/(R+1)^3>=243/64 for 2<=R<=3 (the function decreases for R>=2). Write rho=9sqrt(3)/8.

Call a site exceptional-cap eligible if its distance profile has a positive local minimum away from itself. The following two properties of every such minimum are crucial. Write q=R²V, p=RU=(q+R)/(R+1). The second derivative of the squared distance at Q is 2(RU-lambda); a local minimum therefore has q>=2R. The normalized horizontal coordinate of A is
    x_A = c * B(q),  B(q)=((R-1)q-2R)/((R+1)q).
For 2<R<=3 and q>=2R, 0<B(q)<1. Thus the local minimum's normalized horizontal coordinate c has the same sign as x_A and |c|>=|x_A| (strict when x_A!=0). In particular when x_A<=0 every such minimum lies at c<=x_A on the opposite open half.

Moreover
    |x_A|² = (R²-q)/(R²-1) * B(q)^2
            <= C_R² := R(R-2)^3/((R-1)(R+1)^3)
            <= 3/128.
Indeed on 2R<=q<R² the logarithmic derivative of the right-hand function of q is -1/(R²-q)+4R/[q((R-1)q-2R)], nonpositive because its sign numerator factors as -(q-2R)((R-1)q+2R²). At q=2R, the first factor is R(R-2)/(R²-1)<=3/8 and B=(R-2)/(R+1)<=1/4. The value at q=R² is zero. This proves the claimed cap bound, including degenerate local minima. All eligible sites lie in the two narrow caps with normalized |x|<=C_R, upper or lower. Points in a common cap have squared mutual distance at most 12*(3/128)+(3/128)^2<1<rho², using 1-sqrt(1-u)<=u. We shall also use the sharper parameter-dependent fact
    C_R² < 1-1/(R-1)^2,
because dividing its expression by R(R-2)/(R-1)^2 gives (R-2)^2(R-1)/(R+1)^3<1.

**Nearer-major-tip separation.** For A=(sqrt(R)x,u) on the upper half, x>=0,u>=0, and a lower-half point B=(sqrt(R)y,-v), v>=0, comparison with the nearer major tip T=(sqrt(R),0) gives
    |AB|²-|AT|² = 2Rx(1-y)+2uv-(R-1)v² >= 0.
Indeed 2R(1-y)>=(R-1)(1-y²)=(R-1)v², with strictness if v>0; 2v>=(R-1)v², and x+u>=1. For B in the opposite open half equality can occur only if x=0, v=1 and R=3, i.e. the opposite minor tips at the endpoint. Reflection supplies all other nearer-tip choices. Together with same-half strict monotonicity this means any site between A and its nearer major tip (not the tip itself) is strictly closer than every opposite-half point.

## 2. Minimum diagonal and separated clusters

Let d be the minimum Euclidean diagonal length of our earless set. Pick a shortest diagonal A-C. If neither arc is a skip arc, both neighbors B,D of C are non-neighbors of A, so their distances from A are >=d=|AC|. The continuous distance from A has an interior positive local minimum on the arc B-C-D of length <=d. If A-C skips a single B and AB,BC<d, B is a strict ear, impossible. Otherwise suppose AB>=d (reverse the names and orientation if BC>=d); the other neighbor D of C is a non-neighbor of A since n>=5. Again the arc B-C-D brackets a positive local minimum. This establishes d>=rho.

Also the shorter parameter arc of every minimum diagonal has span >2pi/3. To see this, the signed chord derivative formula in the source gives strict increase under a nontrivial endpoint extension along an arc of span <=Lambda=2 arccos((R-1)/(R+1))>=2pi/3. The possible zero derivative at the outer endpoint does not affect the strict integrated inequality. If a minimum diagonal has shorter arc of span <=Lambda, two or more intermediate sites give a strictly smaller diagonal from the first endpoint to the second intermediate; exactly one intermediate gives a strict ear, since both its sides are shorter than d. Both arcs have an intermediate because the chord is a diagonal.

Call a cyclic side short if its length is <d. Short sides form a matching: two meeting short sides would make their common vertex a strict ear. Contract each into a doublet cluster, leaving singletons for other sites. Any two points from distinct clusters are at distance >=d, whether adjacent or not. If there are m>=5 clusters, take one representative from each. The inscribed polygon perimeter is >=m d>=5rho, but bounded by the ellipse perimeter <=2pi sqrt((R+1)/2)<=2pi sqrt(2)<5rho (Cauchy-Schwarz, pi<22/7). Hence m<=4 and n<=8. This independently reproduces the earlier cardinality reductions.

## 3. Semicircle energy and exclusion of four clusters

**Semicircle energy.** On any parameter arc of span <=pi, partitioned into k consecutive nonzero chords U_i, let D be the length of the chord joining its endpoints. Then
    sum_i |U_i|² <= 2D²,
strict if k>=3 or if the span is <pi.

Proof: the circle preimage chord directions are ordered in an angular interval of width strictly less than pi; the invertible orientation-preserving linear map diag(sqrt(R),1) retains this property. If three or more chords remain, some adjacent pair has positive dot product, because two consecutive direction separations cannot both be >=pi/2. Merging this pair into its sum strictly increases the squared energy, and retains an arc partition. Repeat until two chords remain. For those two, their circle preimage directions differ by half the total span, <=pi/2. With normalized stretched directions u,v and G=diag(1/R,1), we have u^TGv>=0 (strict for span<pi). Put s=(u+v)/2,t=(u-v)/2. Then
    0 <= u^TGv = s^TGs-t^TGt <= |s|²-|t|²/R,
so u dot v >= -(R-1)/(R+1)>=-1/2, strictly >-1/2 if the span is <pi. For stretched lengths L,K, |U+V|²>=L²+K²-LK>=(L²+K²)/2. Strictness transfers from any merge or the strict angle bound. The k=1 case is immediate. QED.

Thus a shorter arc of a minimum diagonal cannot contain two sides of length >=d unless it has exactly two sides and span exactly pi. Suppose m=4. The two endpoints of a minimum diagonal are in distinct clusters. If they lie in opposite clusters, both arcs contain two long sides. The shorter arc violates energy unless it consists of two sides and span pi, in which case the other semicircle has n-2>=3 sides and also violates strict energy. If the endpoints lie in adjacent clusters, one arc has one long side, the other three. The shorter arc must be the one with a single long side; it contains no points from either of the other clusters. Pick these endpoints and one representative from each remaining cluster. We obtain four cyclic sites whose every pair distance is >=d, including a consecutive chord of length d with parameter gap >2pi/3 and <=pi.

This is impossible by the following new quadrilateral lemma. Let four cyclic parameter gaps be 2t,2alpha,2beta,2gamma, with t+alpha+beta+gamma=pi, pi/3<t<=pi/2. Let D be the Euclidean chord of the first gap, and suppose every other side is >=D. Since D>=2 sin t and a chord of gap 2alpha has length <=2sqrt(R) sin alpha, we get sin alpha,sin gamma>=sin t/sqrt(R)>1/2. Thus alpha,gamma>pi/6 and
    beta+|alpha-gamma| = pi-t-2min(alpha,gamma) < pi/3.
For a unit direction of angle theta put f(theta)=sqrt(R cos²theta+sin²theta), the stretching factor. Its logarithmic derivative has absolute value <=(R-1)/(2sqrt(R))<=1/sqrt(3), by the arithmetic-geometric mean inequality. The first and opposite (third) circle chord directions differ by pi+alpha-gamma, and f has period pi. Therefore the ratio of their stretching factors (opposite over first) is <=exp(|alpha-gamma|/sqrt(3)). But
    log(sin t/sin beta) > |alpha-gamma|/sqrt(3).
For nonzero |alpha-gamma| integrate cotangent from beta to beta+|alpha-gamma|, where cot>1/sqrt(3), and then to t; for zero the strict inequality follows from beta<t. Thus the ratio of opposite chord length to D is strictly less than one, contradiction. This proves the lemma including all equality cases needed here.

Consequently m<=3, so n<=6. Since n>=5 and clusters have size one or two, m=3; the only possibilities are a hexagon with three short doublets or a pentagon with two short doublets and one singleton.

## 4. Hexagon: exact finite crossing-inequality contradiction

For four points with cyclic indices i<j<k<l in strictly convex position, the two diagonals intersect at an interior point. Strict triangle inequalities through that intersection imply
    d_ij+d_kl < d_ik+d_jl,
    d_il+d_jk < d_ik+d_jl,
where d_ij is the (unsquared) Euclidean distance. These inequalities hold strictly because no three ellipse sites are collinear.

For the hexagon, label the short pairs (0,1),(2,3),(4,5). Each vertex has exactly one long adjacent side: respectively its side to 5,2,1,4,3,0. Lack of a strict ear requires at every vertex at least one of its three nonneighbor distances <= that long side. This system of six three-way disjunctions and the 30 strict crossing-sum inequalities is impossible, even as an abstract system of real lengths without any triangle constraints.

The literal exhaustive theorem hexagon_alternating_impossible in [EllipseFull12.lean](../sims/EllipseFull12.lean) checks precisely these inequalities over Int. It splits the three choices per vertex (at most 3^6=729 leaves) and uses the kernel-checked omega linear arithmetic tactic to close every branch, with early closure when possible. This is a finite exact proof, not sampling or an oracle verdict. To transfer from real distances to Int, if a real counterexample existed choose positive K so K times the smallest of the 30 positive crossing margins exceeds 2. Replace every distance by floor(K times that distance). Weak comparisons are preserved by monotonicity of floor, and each strict crossing sum is preserved because the two terms on its right lose <2 in total, while its left does not increase. The resulting integer counterexample contradicts the Lean theorem. No rationality of the geometric sites is assumed.

## 5. Pentagon: the exact abstract case reduction

Label cyclic sites 0,1,2,3,4, short pairs (0,1),(2,3), singleton 4. Set
    L=d12, M=d34, N=d04,
    p=d02, q=d13, h=d24, u=d14, v=d03.
The chosen long sides of vertices 0,1,2,3 are N,L,L,M respectively. Their standard witnesses (the skip reached through their short adjacent side) are p,u,h,q. A paired vertex is called exceptional if its standard witness is strictly greater than its long side. Since there is no ear, its other diagonal (v,q,p,v respectively) is <= its long side. The singleton must have u<=N or u<=M or h<=N or h<=M.

Both endpoints of a short pair cannot have standard witnesses: the crossing inequalities p+u>N+L and q+h>L+M would respectively fail. Hence each pair has an exceptional endpoint. Every exceptional vertex is exceptional-cap eligible as in Section 1. In fact travel from it along its long side, then the nonstandard skip, then the standard skip. These three successive distance values are long, <=long, >long; the intervening arc has an interior positive local minimum (even when the first two values tie).

We use five crossing inequalities:
    p+q>L+v, p+u>N+L, v+u>N+q, v+h>p+M, q+h>L+M.

**Outer pair of exceptions (0,3) impossible.** The exceptional conditions give v<=N<p, v<=M<q. From v+u>N+q and v+h>p+M get u>q>M and h>p>N. Vertex 1 needs u<=L or q<=L, hence q<=L; vertex 2 needs h<=L or p<=L, hence p<=L. Now p+u>N+L yields u>N and q+h>L+M yields h>M. This makes all four singleton witness options impossible. The literal Lean theorem pentagon_outer_impossible independently checks this real-linear argument over Int.

There are now two possibilities up to reversal 0<->3,1<->2 fixing 4: inner exceptions (1,2), or mixed exceptions (1,3) with vertices 0 and 2 standard. Indeed if the inner case occurs we handle it irrespective of any other exceptions; if it does not, and the outer case is impossible, each pair has precisely one exception and they have a mixed placement.

**Mixed crossing consequences.** For exceptions (1,3) and standards (0,2),
    p<=N, q<=L<u, h<=L, v<=M<q.
Then v+h>p+M yields h>p. Also v+u>N+q yields u>N, and u>M from u>L>=q>M. The inequality q+h>L+M yields h>M. The singleton's only remaining witness option is h<=N. Thus
    h<=N, p<h, p<L.                                (MC)
These statements are checked also by pentagon_mixed_consequences in the same Lean file.

## 6. Inner exceptions: impossible at the endpoint too

Let P=site 1 and Q=site 2, both eligible cap vertices. They belong to different short clusters, so |PQ|>=d>=rho, and cannot be in the same cap. Apply central reflection if necessary to put P on the upper cap, Q on the lower cap, preserving cyclic orientation. Write P=(sqrt(R)x,sqrt(1-x²)), Q=(sqrt(R)y,-sqrt(1-y²)). Their mutual distance is L. The standard failures say |P4|>L and |Q4|>L. The arc from Q through 3,4,0 back to P cannot have span <=pi: its partition via 4 would have two chords each >L, contrary to semicircle energy. So the direct forward arc P to Q has span <pi. In normalized parameter angles its span is pi+arcsin x+arcsin y, hence x+y<0.

If x<=y then x<0. Since vertex P is exceptional, |P3|<=L<|P4|, and |PQ|=L. On the forward arc from Q through 3 to 4, the distance from P therefore has an interior local minimum. Yet Section 1 says every such minimum lies on the lower open half with normalized horizontal coordinate <=x<=y. On the forward arc from Q to 4 through the right side (not reaching P), the lower-half portion has strictly increasing normalized horizontal coordinate from y toward 1; any subsequent upper-half portion cannot contain a nontrivial stationary point from P. No such local minimum exists. If y<=x, apply the same reasoning to Q on the reverse arc from P through 0 to 4. Here y<0, and its upper-half portion has strictly increasing normalized horizontal coordinate from x toward 1. This also contradicts the local-minimum sign rule. Thus the inner case is impossible, without discarding any distance ties.

## 7. Mixed exceptions: impossible

Let P=site 1, Q=site 3, V=site 2, U=site 0, W=site 4. The two exceptional vertices P,Q lie in opposite caps (their distance q>=d>=rho); again central reflection permits P upper and Q lower. Use normalized horizontal coordinates x for P, y for Q, z for V, x0 for U, w for W. The direct forward arc P,V,Q is through the left side; the complementary forward arc Q,W,U,P goes through the right side.

First U is on the upper open half. Otherwise W and U are on the same closed lower half after Q, and same-half strict monotonicity from Q gives |QW|<|QU|, contrary to v=|QU|<=M=|QW|. Hence x0>x, since the upper part of the complementary arc runs from the right tip toward P with decreasing normalized horizontal coordinate.

Next V is eligible: (MC) states |VU|=p<|VP|=L and |VU|<|VW|=h. On the reverse arc from P through U to W, these inequalities bracket an interior positive local minimum of the distance from V. V cannot lie in the upper cap with P because the long side |VP|=L>=d>=rho, whereas common-cap distances are <rho. Thus V lies in the lower cap with Q, and z<y because V precedes Q on the lower half. In particular |x|,|y|,|z|<=C_R.

For a fixed upper coordinate x and lower coordinate t set
    F(x,t)=R(x-t)^2+(sqrt(1-x²)+sqrt(1-t²))².
The condition q<=L gives F(x,z)>=F(x,y). For z<y compute the exact difference
    F(x,z)-F(x,y)=(z-y)[B(z+y)-2R x],
    B=(R-1)-2sqrt(1-x²)/(sqrt(1-z²)+sqrt(1-y²)).
The cap estimate C_R²<1-1/(R-1)^2 implies B>0, while B<R. It follows that
    if z<=0, then x>z;
    if x<0, then z<0 and z<x.                      (SC)
Indeed if z<=0 and x<=z, the bracket is strictly positive: for z+y>=0 this is immediate (if z=x=0, y>0 gives strictness); for z+y<0, use z+y>2z, B<R and -2R x>=-2R z. Either way the difference would be negative. If x<0 and z>=0, z+y>0 makes the bracket positive, also impossible. These prove (SC).

**Case W on the closed upper half (including a major tip).** If x0>=0, W lies between U and its nearer right major tip, including that tip, on the same closed upper half. Same-half monotonicity and nearer-tip separation from V give |UW|<=|UV|, strictly unless W is the right tip and U,V are the opposite minor tips at R=3. But p<=N says |UV|<=|UW|. In the equality exception x0=z=0, so x<x0=0 and z=0, contrary to (SC). Thus x0<0. Now x<x0<0 and (SC) gives z<x<x0. We must have w>=0: otherwise w>x0 with w<0 puts W and U in the same upper cap (both coordinates between -C_R and 0), contradicting their long side |UW|=N>=rho. Write the nonnegative heights of W,U and magnitude of V's negative height as s,u0,t0. Direct subtraction yields
    |WV|²-|WU|²
      =(x0-z)[2R w-(R-1)(x0+z)]+2s(t0+u0) >0,
since x0-z>0, x0+z<0, w>=0, R>1. This contradicts h<=N from (MC). The argument covers a major tip with s=0.

**Case W on the lower open half.** If y>=0, W is strictly between Q and the nearer right major tip on the lower half. Same-half strict monotonicity and nearer-tip separation from upper U give |QW|<|QU|, contradicting v<=M. Therefore y<0 and z<y<0. By (SC), x>z. But V's bracketed local minimum from the reverse arc P,U,W must be on the upper open half with normalized horizontal coordinate <=z, by Section 1's sign rule since z<0. Along this reverse arc the upper-half portion runs from P toward the right major tip with strictly increasing coordinate from x>z, and the subsequent lower-half portion contains no nontrivial stationary point from V. This is impossible.

All mixed cases are excluded. This completes the pentagon proof. In particular the entire 2<R<=3 range admits a strict ear at every cardinality, including R=3, so recursive deletion and the four-site base give universality.

## 8. Negative direction and evidence

For R>3 the already verified A32 six-site obstruction suffices. For completeness Critic's sharper five-site construction is as follows. Choose h>0 small such that R(1-h²)+(1-h)²>4, possible since R+1>4. Put p=sqrt(1-h²). Take cyclic normalized sites T=(0,1), L=(-p,-h), D=(-s,-sqrt(1-s²)), E=(s,-sqrt(1-s²)), M=(p,-h), with s>0 sufficiently small, and multiply horizontal coordinates by sqrt(R). At s=0, D,E coincide at the lower tip; their distance from T is 2, and
    |TL|²=|TM|²=R p²+(1+h)²
           > R p²+(1-h)²=|DL|²=|DM|² >4.
By continuity, for all sufficiently small distinct positive s with p>s and sqrt(1-s²)>h, the following strict violations hold: TL>TD, DL>DT, EM>ET, LT>LE, MT>MD. All five vertices fail the metric-ear test, including the prescribed lexicographic one. The source equivalence gives no permissible order. Five is minimal by the quadrilateral base. This works for every real R>3, not just rational witnesses.

**Lean evidence:** local Lean 4.36.0-rc2, only Std, exact [EllipseFull12.lean](../sims/EllipseFull12.lean) kernel PASS. hexagon_alternating_impossible and pentagon_outer_impossible use only propext, Quot.sound; pentagon_mixed_consequences uses propext, Classical.choice, Quot.sound. No sorry, admit, native_decide, external solver oracle, or numerical assumption. The previous A12 arbitrary-n ear kernel and the Critic/A74 normal-chord arithmetic kernels remain supporting evidence. The trigonometric, stationary calculus, norm, real geometric and floor-transfer arguments are proved in this manuscript, not end-to-end formalized in Lean. In particular the finite exact hexagon theorem is over lengths, not squared lengths, and the pentagon inequalities are not claimed for arbitrary abstract metrics without their explicit crossing assumptions.

**Verification gate:** this is a complete author-level candidate for the source's full successful-ratio classification, not an internally verified second original yet. Seek two distinct independent nonauthors to reconstruct especially Sections 3, 4, 6, 7 and check all real inequalities and endpoint equality cases. No new count pending review and Director's distinct-question accounting. 
