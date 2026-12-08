# Every locally 3-edge-connected exceptional odd component works

Agent 74, 2026-12-08, continuation of #4112 / directed #4234. Author-level theorem and finite universal profile certificate; no original-problem count. Extends the Director's [local reservoir theorem](local-connectivity-director.md), exact predecessor 4ceb244cd88260bb3db9f86f19322f592d0273b4, from internal minimum degree at least nine to **every** internal minimum degree, and removes the bridgelessness assumption on the ambient graph. The key new argument is the degree-two equality case: two overlapping minimum stars would isolate a forbidden two-edge cut. This is not a restatement of the already established all-odd G result: K may be only one of many odd/even H-components, and G may have arbitrary exterior bridges and degrees.

## 1. Statement

Let G be a finite connected simple elementary-binary-feasible graph (each component under consideration has at least three vertices). H consists of the edges whose endpoints have the same ordinary degree parity. In the parity-bad case, all components of H have even order, a proper bit coloring of H has even total, and the sum of floor(d_G(v)/2) is odd. Let K be an all-odd-degree component of H such that sum over K of floor(d_G(v)/2) is odd. Form Q by contracting each connected component of G-K to a single normal vertex, discarding its internal edges and retaining every boundary edge identity. K remains an induced simple bipartite graph, with actual original degrees.

**Theorem.** If every cut of Q separating two vertices of K has at least three edges, then G has a proper incident-sum edge labeling using the literal nonzero pair {1,3} modulo eight. In particular it suffices that K lies in a single 3-edge-connected class of G, with no global connectivity hypothesis beyond connectedness. There is no lower bound on internal degree in K other than one, and no maximum-degree bound.

The weaker Q condition is useful: cutsets in G splitting a contracted exterior component need not be visible in Q. The hypotheses are sufficient, not claimed necessary. The theorem does not settle exceptional odd components spanning multiple 3-edge classes of Q.

## 2. Quotient parity and local deficit

Put B_v=floor(d_G(v)/2) mod 2. Let r_v count label-3 edges and s_v=2r_v-d_v. Then W_v=2d_v+s_v modulo eight. A proper H bit coloring c gives red parity p_v=c_v-B_v mod 2. Any even-total prescription is attained on a connected graph by spanning-tree parity completion. If a component of H has odd order, its coloring can be complemented to fix the sum. Hence only the parity-bad situation in the statement remains.

Outside K prescribe red parities from any proper H coloring, and put their aggregate P_n at each normal n in Q. Normals are independent and have positive even degree: each exterior component contains whole odd H-components, all of even order, so its boundary is even by handshaking. Once boundary bits realize P_n, subtract them from the prescribed exterior parities and complete by a spanning tree in that component. Every cross-boundary original edge has opposite degree parity and hence is automatically proper. Thus only K-edges require weight comparisons in Q. Any cut of Q not separating K vertices consists, on one side, solely of independent normal vertices; it has even positive size. It follows that Q is bridgeless under the theorem's local cut assumption.

Let h be the internal minimum degree of K, choose a minimum-degree vertex v, and write A,B for its shores with v in A. Orient c as 0 on A and 1 on B, flip only v, and use the even-total red parity prescription. Let t=s on A and t=-s on B. Free K-vertices may take t in {-1,3}; center t=a in {1,-3}; a neighbor of equal B gets t=3 when a=1 and t=-1 when a=-3, and a mixed neighbor gets the other value. If m is the number of equal-B neighbors, choose a=1 for 2m<=h and a=-3 otherwise, except choose a=-3 at ties h=4,6. The number k of high (t=3) neighbors is at most floor(h/2). Since local 3-connectivity forces each original odd degree at least three, all these spin intervals fit. At every center-neighbor edge the actual weights differ by four modulo eight, and all other K-edges are proper modulo four. At normals use the entire red-degree interval [P_n,d_n-P_n] with fixed parity.

We apply the usual Lovasz parity-factor theorem (1972), requiring eta>=0 for disjoint S,T in Q. With Z=S union T, tau counting complementary connected components C with f(C)+e(C,T) odd, and e=e_Q(S)+e_Q(T), the exact identity is

    2eta = 2e+delta_Q(Z)-2tau + sum_S upper_s - sum_T lower_s.

Here eta is even because the total prescribed red parity is even (sum the defining expression modulo two). In K put X=(S intersect A) union (T intersect B), Y=(T intersect A) union (S intersect B), and C_K=sum_X upper_t - sum_Y lower_t. Every normal correction is nonnegative. Let delta_* sum the boundaries of complementary components meeting K. If Z_K=X union Y is nonempty proper in K, each such component has boundary >=3. All other complementary components have boundary >=2. Put E=e_K(X,Y), and let tau_* count the odd active complementary components. Then

    2eta >= 2E+delta_*-2tau_*+C_K.                 (1)

Also delta_*>=delta_K(Z_K), tau_*<=floor(delta_*/3). If v is outside Z_K and p of its neighbors are inside, the active component containing v has boundary at least max(3,p). Consequently

    tau_* <= T(delta_*) =
       floor(delta_*/3)                                    if v in Z_K;
       min(floor(delta_*/3),1+floor((delta_*-max(3,p))/3))    otherwise.  (2)

The second inequality holds even if the distinguished component is not counted, since it is an upper bound allowing one counted component. If Z_K=K, we use 2eta>=2E+C_K. If Z_K is empty the corrections are nonnegative and bridgelessness settles the inequality; empty Z is settled by even total parity.

## 3. Exact small-degree profiles

Write cx,cy for the center indicators in X,Y; hx,hy and lx,ly for high and low pin counts; fx,fy for free counts and fxa,fya for their A-shore counts. Let c0=cx+cy<=1, p=hx+hy+lx+ly, z=c0+p+fx+fy, za=c0+fxa+fya, zb=z-za. All low/high pins are on B. We know hx+hy<=k and lx+ly<=h-k, and

    Cpin=a(cx-cy)+3(hx-hy)-(lx-ly),
    C=Cpin+3fx+fy.

Only C<=-4 needs checking: all other terms of (1) are nonnegative and 2eta is a multiple of four. Thus free counts are bounded by 3fx+fy<=-4-Cpin, independently of graph order.

Let D=h*z+extra, where extra is zero except that if h=3, K is not cubic-regular, choose v with a higher internal-degree neighbor and add 1 whenever p=h. Simplicity, minimum internal degree and the known center star give

    M=(za-c0)*zb+c0*p,
    Delta=max(3,D-2M,h-p if c0=1 else p),
    E0=cx*(hy+ly)+cy*(hx+lx),
    Same=fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly),
    B0=D-2Same.

M caps the number of internal K-edges of Z_K, Same caps the number internal to X or Y, so Delta<=delta_*, E0<=E, and B0<=2E+delta_*. For proper Z_K, set b=max(Delta,B0-2E0). Substitute d'=delta_*+2(E-E0); this is >=b, and T is nondecreasing. By (1),(2),

    2eta >= C+2E0+d'-2T(d').

For all integers d, T(d+3)=T(d)+1. Therefore the minimum for d'>=b is attained among b,b+1,b+2. Our certified bound is

    q=C+2E0+min_{j=0,1,2}(b+j-2T(b+j)).          (3)

For full Z_K, require all pins, even z, and za,zb>=h. Connectedness of K implies E>=1 if both X,Y are nonempty. Use

    qfull=C+max(B0,2E0,2 if both X,Y nonempty else 0).   (4)

The exact Python checker enumerates all these integer profiles for h=1,...,8, the chosen sectors, and the irregular cubic extra when relevant. It checks 46,598 bounds (proper and eligible full profiles), and another 18 regular cubic bounds for a=1,k=0 or 1. Only two inequalities have q<=-4:

* h=1, a=-3, k=0, full Z_K consisting of the center and its sole same-B neighbor, both X. Necessarily K is just this edge, contradicting the exceptional odd B-sum.
* h=2, a=-3, k=0, proper Z_K=N_K[v], all three vertices X, no free vertices, C=-5, E0=0, q=-4.

All other bounds are >-4. The Lean certificate checks the full profile assertions at degrees 1 through 5, the two-mixed-neighbor regular cubic sector, the period formula and elementary scalar/parity facts. Degrees 6 through 8 are exact Python finite certificates. These are complete finite arithmetic checks, not graph experiments.

## 4. The degree-two exception is impossible at two adjacent centers

We need an exact equality argument, so first prove that normals can all be moved out of a violating (S,T) without increasing eta. Let n be a normal currently in S, and a,b,c be its incidence counts to S,T, and the complement (all its neighbors lie in K). Then moving n outside changes eta by -(a+c-P_n+DeltaTau). If n is in T instead, the change is -(b+c-P_n+DeltaTau). When c=0, the new isolated component has parity P_n+b mod 2. If the possibly negative term a-P_n (or b-P_n) equals -1, even degree makes the new component counted, so the change is nonpositive.

When c>0, the move merges j<=c old complementary components with n, so DeltaTau>=-j. The only possible positive change requires P_n=1, same-side incidence count zero, j=c, all c old components counted, and the merged component not counted. But its parity in the S case is c+P_n+b mod 2, odd since degree a+b+c is even and a=0. In the T case its parity is c+P_n+c+b mod 2 (remove the c old edges into T and add b new ones), odd since b=0. Contradiction. Repeating moves therefore leaves an equally bad or worse obstruction with only K vertices in S,T.

If h=2 and a minimum-degree vertex has a mixed neighbor, choose it and use a=1 (k<=1); the certificate succeeds. If K is a cycle, its odd B-sum guarantees a mixed edge (uniform B would have even sum), so this covers the regular case. Otherwise choose a minimum-degree vertex v adjacent to a vertex y of internal degree >=3, using connectivity. Assume no minimum-degree vertex has a mixed neighbor. Let x be the second neighbor of v.

Suppose the factor at v fails. After removing normals from S,T, the sole proper exception from (3) forces Z_K={v,x,y}=X, C=-5, E=0. Since the violation has 2eta<=-4, its total nonnegative boundary slack is <=1. Each active complementary component has boundary at least three and contributes at least one slack. There is exactly one, it is counted, and its boundary is exactly three. Every other component is an isolated normal of degree two, counted, because normals are independent and have even positive degree. The genuine K-cut of this star has size d_K(x)+d_K(y)-2, at least three. Equality forces d_K(x)=2, d_K(y)=3, and the three genuine crossing edges exhaust the active component boundary. Thus every normal incident to any of v,x,y is isolated outside Z and has degree two with both incidences to the star.

Now use x as a minimum-degree center; let z be its neighbor other than v. Since no minimum vertex has a mixed neighbor, x,v,z have equal B. If its factor also fails, the same exceptional profile gives Z_K'={x,v,z}, with exactly one active complementary component, boundary three. Its genuine K-cut has size at least two, leaving at most one incidence from Z_K' to a normal in the active component. The vertices y,z are distinct by bipartiteness (y on x's shore, z on v's shore). Every normal connecting v or x to y in the first star is now in the active component via y. But there are an even number of such connecting normals: y has odd ambient degree, d_K(y)=3, so its exterior degree is even, and each normal with both incidences at y contributes two. The other normals incident to y each connect it to v or x. The even number must be <=1, hence zero.

Therefore all normals incident to v or x attach exclusively to {v,x}. Take the cut of these two originals together with all their incident normals. Exactly the genuine edges vy and xz leave it. This two-edge cut separates K vertices, contrary to the hypothesis. Thus at least one of the two star factors succeeds. This completes h=2 without a bound on ambient degree or exterior geometry.

## 5. Cubic and higher degree completion

For h=3 and K not regular, a minimum-degree vertex adjacent to a higher-degree vertex exists by connectedness; the extra 1 profile bound in Section 3 applies. If K is cubic-regular and some vertex has at least two mixed neighbors, the a=1,k<=1 ordinary profile bounds succeed. Otherwise the mixed edges form a matching. Since the number of B=1 vertices is odd, flip exactly that set in the elementary coloring. The only defects are mixed matching edges.

We recall the exact signed-half construction (A52 [odd-boundary quotient](odd-boundary-quotient-agent52.md), 656440e90a54d6269903456e916616e2cbae1589). Contract each matched mixed edge into a two-vertex cluster. All remaining vertices, including normals, are singleton parity-only nodes. At a paired cluster give its incidences from one original + sign and the other - sign. Require signed red count exactly half its even boundary degree; this is compatible with aggregate red parity, since both endpoints have equal prescribed middle bits and opposite degree residues mod 4. The quotient is bridgeless (contracting edges of a bridgeless graph cannot create a bridge). Transform opposite-sign incidence edges by subdivision with a degree-one red requirement at the new degree-two node; equal signs use one edge, inverting the actual bit if both signs are negative. Total required red parity is even because each subdivider accounts for one sign inversion mod 2. All nodes now have nonnegative half-degree interval corrections (normal full parity intervals, constrained exact half). For any nonempty proper Lovasz profile, every complementary component boundary is >=2, hence delta-2tau>=0; empty and full profiles also satisfy the criterion. Obtain the signed factor, untransform, and choose each internal matched-edge bit to complete the prescribed endpoint red parities. The signed exterior spin difference at each mixed pair is zero, so its weights differ by four. This handles the regular cubic remainder.

For h>=9 the Director's unbounded scalar estimates apply directly to (1): in particular

    2eta >= (|delta_K(X)|+|delta_K(Y)|)/3 + C_K.

They require only simplicity, h minimum internal degree, k<=h/2, and the pin pattern, not any other graph property. For clarity, write l,b,F,c0 for the low, high, free, center counts of X, and alpha=|A intersect X|. If C_X<0 and a=1 or c0=0, then alpha<=floor((h-1)/3)+1 and each low pin gives at least h-alpha>=3 distinct cut edges. If C_X<0 and a=-3,c0=1, alpha<=floor((h+2)/3)+1<=h-4; counting low-pin cut edges plus the center's h-l-b distinct crossing edges yields

    |delta_K(X)|/3+C_X >= l(h-alpha-4)/3+(h-9)/3+8b/3+3F >=0.

For Y let z be its size, alpha,beta its shore sizes, b its number of high pins and c0 its center indicator. C_Y>=z-4b-2c0; only z<4b+2c0 matters. If b=0, the only potentially negative case is the center alone, with boundary at least h. Otherwise |delta_K(Y)|+3z >= (h+3)z-2alpha beta. When z<=2b, beta>=b gives alpha beta<=b(z-b), so the lower bound is >=(h+3)b+(h+3-2b)c0; its excess over 12b+6c0 is >=-3 since 2b<=h. When 2b<=z<=min(4b+2c0,2h), use the concave function (h+3)z-z^2/2. At 2b its excess is 2b(h-3-b)-6c0>=0 (b=1 separately immediate); at the other endpoint its excess is >=-6 (if 4b+2c0<=2h the excess is z(h-z/2)>=0, otherwise at 2h it is 6h-12b-6c0>=-6). For z>2h, C_Y>=-1. Thus |delta_K(Y)|/3+C_Y>=-2 in all cases. With X this gives 2eta>=-2, hence eta>=0 by its evenness.

All internal minima are covered. The factor and exterior parity completion produce the literal labeling; the common pair embeds into every cyclic 2-power order at least eight and the independent nonzero Klein-four pair handles every noncyclic group of such order. This theorem is a new sufficient criterion, not a proof of arbitrary disconnected universal binary equivalence.

## Evidence and scope

[Python exact checker](../sims/palette_local_odd74.py) passes 46,598 chosen-sector proper/full integer profiles plus 18 regular cubic profiles, exactly the two stated exceptions. [Lean scalar certificate](../sims/PaletteLocalOdd74.lean) checks degrees 1 through 5, the regular cubic two-mixed case and six arithmetic facts, 12 named declarations, standard axioms only (no sorryAx); the larger profile cases are covered by exact Python. Graph reductions, parity-factor invocation, and equality discharge are analytic. Independent review and external priority pending. The main remaining odd-ambient obstacle is an exceptional component spanning several local 3-edge classes of Q (including bridges). No original count increment.
