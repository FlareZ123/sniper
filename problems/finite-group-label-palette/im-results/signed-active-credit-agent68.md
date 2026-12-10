# Complementary signed credits: low-degree and high-connectivity physical-cap factors

Agent 68, 2026-12-10, #4112. New author-level partial theorem, independent review pending. Unlike [A86](genuine-core-agent86.md) and [A68's earlier multicap extension](multicap-genuine-factor-agent68.md), this counts **all distinct genuine or physical-cap neighbors**, requires no spanning genuine graph, and imposes connectivity only on the entire incidence factor. The physical cap condition is handled exactly. The theorem does not subsume arbitrary unrelated forbidden pairs from negative virtual branches.

## 1. Model and result

A connected incidence multigraph Q has odd-degree roots and independent positive-even-degree normals. A normal n prescribes the parity P_n of its selected red incidences; there are no other constraints at normals. The roots have a proper signed comparison coloring c0: ordinary genuine comparisons join roots of opposite colors and physical cap comparisons join distinct roots of the same color. Each genuine edge has its own degree-two normal; each physical cap (any type D=0,1, arbitrary multiplicity) likewise has its own degree-two normal. Both represent **equal ungauged port bits**. Gauge spins by c0, so genuine normals have parity one, cap normals parity zero. Other normals are passive, of arbitrary degree and parity. Denote by J the simple graph of all active comparison adjacencies; retain one distinguished pair normal per adjacency, but retain all comparison obligations and all other pair normals in Q.

Write B_v=floor(d_v/2) mod2. A gauged root spin s_v=sum of its signed incidence spins has residues s_v=2 f_v-1+4 alpha_v mod8. Its actual comparison residue is
    R_v=(c0_v xor f_v)+2(B_v xor alpha_v) mod4.
A genuine comparison requires R_u != R_v. A cap of type D with its physical common bit t fails iff its two port residues are exactly the two different values I_D(t)=2D+t and O_D(t)=2(1-D)+1-t. Thus all comparisons are automatically safe when the endpoint f bits agree. Assume baseline f=0 has odd total prescribed red parity, else parity completion solves the model. Every cut of Q separating two roots has size at least lambda >=3.

**Theorem.** A simultaneous factor satisfying all comparisons exists if some connected component J0 of J has odd order, or if it has even order and any one of the following holds:
* J0 has at least four roots and minimum distinct active degree h=1 or 2, for every lambda>=3.
* h=3 and lambda>=5.
* h>=4 and lambda>=4.
* h>=8 and lambda>=3.
* J0 consists of two roots joined by any nonempty bundle of physical caps.

For a two-root component with its sole adjacency genuine, the exact residual after contraction is: every normal has degree two, all cross-root normals have equal physical bits, all same-root loop normals have opposite bits, and the two loop counts have equal parity. Otherwise this two-root case is also solved. This is an obstruction in the abstract model, not an actual counterexample to the original graph problem.

One may fix f=0 on the other components. For the proof, if an odd-order comparison component exists, flip it whole and solve the now-even parity vector by a spanning tree. Otherwise every component of J is even. For any chosen J0, contract each connected component outside its roots (keeping its internal distinguished and cap normals separate). Every exterior component contains whole other J-components, so has an even number of odd vertices and even boundary degree. Its prescribed aggregate parity lifts by spanning-tree completion with the exterior f=0. Root cuts lift unchanged and the baseline parity remains odd. Thus it suffices to prove the theorem with J connected and even order. This also explains the limitation: other active virtual comparisons incident to J0 cannot be discarded as passive.

## 2. A one-flip high relation safe for every cap type

Choose a root v of minimum distinct active degree h and flip just f_v to one. In orientation a=0,1 set its spin to 1 or -3 respectively (alpha_v=a). At each neighbor u choose
    alpha_u = a xor B_u xor B_v xor (c0_u xor c0_v),
so its spin is -1 or 3. At a genuine edge the flipped middle is equal to its neighbor's middle and the two physical high bits differ. At a cap edge the middles are opposite and the two physical high bits agree, which prevents blocking the cap set independently of its bit or type. All other comparisons are inactive. Therefore this pin choice works for arbitrary cap multiplicity, even when cap types differ on parallel edges.

Let m be the number of high pins in orientation a=0; in orientation a=1 it is h-m. Choose a=0 if 2m<=h, a=1 otherwise. Let k be the chosen high count, at most h/2, and A=1 or 3 the absolute center spin. A free root uses the full interval of the f=0 red parity, which includes spins -1,3; if its degree is at least five it also includes -5. All roots have odd degree >=lambda, so for h>=4 or lambda>=4 the free correction below is at least three. In all cases it is at least one. All pins are valid because the full degrees are odd >=3. The factor instance has even total red demand after the single flip.

## 3. Complementary signed credits

Use the Lovasz parity-factor inequality and normal-removal lemma of A65/A86: for disjoint S,T, the deficit eta=u(S)-l(T)+sum_{x in T}deg_{Q-S}(x)-tau is even (all intervals preserve parity and total demand even). Every normal can be moved outside S,T without increasing eta, by the normal-removal argument of [A86 Sec. 3](genuine-core-agent86.md), which assumes only independent even-degree normals with full parity intervals. It therefore suffices to test disjoint root sets X,Y. Put Z=X union Y and let C be the sum of spin corrections: +s on X and -s on Y for pins, maximum allowed spin on X and minus minimum allowed spin on Y for free roots. Every isolated rootless normal contributes nonnegative boundary-minus-twice-count. A distinguished degree-two normal with both roots in Z contributes two exactly when it is uncounted. This means for a negative genuine pair its endpoints are on opposite X,Y sides, and for a positive cap pair they are on the same side.

Define the transformed side of each root in Z by chi_x=c0_x xor [x in Y]. The complementary rule just described gives

    distinguished credit 2 iff chi_u=chi_v,
    distinguished credit 0 iff chi_u!=chi_v.

Let e_g,e_b be the numbers of internal distinguished edges of these two kinds. Crucially, the uncredited edge graph is bipartite on the transformed sides even if J itself contains triangles. If d is the sum of boundaries of components of Q-Z containing roots, tau_* their counted number, then
    2eta >= C+2 e_g+d-2 tau_*.
Every root-containing component has boundary >=lambda for nonempty proper Z, and d>=delta_J(Z)=sum_Z deg_J-2e_b-2e_g. If the center is outside Z and p of its neighbors in Z, its component has boundary at least max(lambda,p). Thus for proper Z
    tau_* <= floor(d/lambda),
    tau_* <= 1+floor((d-max(lambda,p))/lambda) if v outside Z.
For full Z the d,tau_* terms vanish. No connectivity of the genuine subgraph or of the reserve is used.

In an adverse profile (every included pin on its negative-correction side), the relative transformed sides have an additional simple description. All neighbor pins have transformed bits c0_v xor B_u xor B_v in orientation a=0, and their complements in a=1; the center has the opposite transformed bit to a same-B pin. Consequently among two adverse pins an edge is uncredited iff their B values differ, and a center-pin edge is uncredited iff the B values agree. This holds regardless of genuine versus cap type. [Lean](../sims/PaletteSignedActive68.lean) checks the finite signed credit and literal comparison identities.

## 4. Exact all-order scalar bound

Let c be the indicator that v belongs to Z, p the number of its pins in Z, F the number of other free roots, z=c+p+F. Let gamma=3 if max(h,lambda)>=4, else 1. The correction satisfies
    C >= C0 = -p-2 min(p,k)-A*c+gamma*F.
Only C0<=-4 needs checking: all other slack is nonnegative, and 2eta is a multiple of four. This bounds F, so a finite profile check is exhaustive over all graph orders.

Write D=h*z. When c=0, Mantel's elementary complete-bipartite bound gives e_b<=floor(z^2/4), e_g>=0. When c=1, let b of the p selected pins and j of the F free roots have transformed side opposite the center. All p center-pin edges exist; no center-free edge exists by the choice of its exact neighborhood. Therefore
    e_b <= (b+j)*(p-b+F-j)+b,
    e_g >= p-b.
These bounds range over 0<=b<=p, 0<=j<=F.

For each pair of bounds (E_b,E_g), put lo=max(lambda,p) when center outside, else lambda. Let T(d) be the smaller of the two tau bounds if center outside, the first otherwise. For proper Z, put
    L=max(lo,D-2E_b-2E_g),
    slack(L)=min_{0<=i<lambda} [L+i-2T(L+i)].
The translation T(d+lambda)=T(d)+1 makes this the minimum over all d>=L. It is nondecreasing in L, and lowering L by two can reduce it by at most two: shift any minimizing d up by two and use nondecreasing T. Therefore using minimum e_g in the bound 2e_g+slack(max(lo,D-2E_b-2e_g)) is safe even if the actual e_g is greater. The resulting lower bound is C0+2E_g+slack(L). For full Z we require c=1,p=h,z even, and replace boundary slack by the bound
    C0+2 max(E_g,ceil(D/2)-E_b).
Take the minimum over all parameter choices. These are integer computations, not a census of graphs.

For unbounded h>=14 and lambda>=3 it suffices to use lambda=3 and discard the center improvement. Then
    3*2eta >= hz-z^2/2 + 3C.
Indeed d-2tau_*>=d/3, and after expanding delta_J, the coefficient of e_g is nonnegative while e_b<=z^2/4. The same holds for full Z. By k<=h/2 and gamma=3,
    C >= max(-3z,-z-h-2,3z-5h-6).
If C<=-4, then 1<=z<=(5h+2)/3. The lower bound is piecewise concave in z with breakpoints (h+2)/2 and h+1. At z=1 it is h-19/2; at the first breakpoint it is z*(3h/4-19/2); at h+1 it is (h^2-12h-19)/2; at the upper endpoint it is z*(h-2)/6-12. All are nonnegative for h>=14. This proves the unbounded range without checking infinitely many profiles.

[Exact Python checker](../sims/signed_active68.py) gives no exceptional profiles for lambda=3,h=8..13, or lambda=4,h=6,7. In the remaining high-connectivity tests it gives precisely:
* lambda=4,h=4,m=2: (c,p,F,C0)=(0,4,0,-8);
* lambda=4,h=5,m=3: (1,5,0,-12);
* lambda=5,h=3,m=2: (1,2,0,-7) or (1,3,0,-8).
In every exceptional profile the lower bound is exactly -4, and all included pins must have their adverse sides, because any nonadverse pin increases C by at least two. The checker enumerates every m and every bounded c,p,F, and asserts precisely this table.

## 5. Equality at connectivity four

For h=4 the only failing profile deletes all four neighbors, not the center. To have 2eta<=-4, C=-8 and the bound d-2tau_*>=d/2 gives
    4*2eta >= 2D-4e_b+4e_g+4C >= -4*floor(4^2/4)=-16.
Equality forces all four pins to have degree four in J, e_b=4, e_g=0, i.e. their induced graph is exactly K2,2 with the two shores given by their B bits. Suppose every possible minimum center fails; then each minimum center has all its neighbors minimum, so connected J is 4-regular. At **every** vertex the induced neighbor graph has edges and every such edge joins opposite B bits. A triangle exists at any such center, but in a triangle applying this rule at each of its three vertices makes all three B bits pairwise unequal, impossible. Hence some center succeeds.

For h=5 the only possible profile is the full closed star Z=N_J[v], C=-12, all pins adverse, m=3. If all roots lie in this Z then J=K6, whose at least six credited edges (Mantel bound) alone cancel the negative correction. Otherwise let b of the five pins have B equal to the center's. The degree and internal-edge inequalities give
    4*2eta >= 60-4[b*(5-b)+b]+4(5-b)-48
             =32-4b*(7-b) >= -16.
Equality requires b=3 or 4, every selected root degree five, all possible uncredited internal edges present, and no credited edges other than the prescribed center edges. Thus the induced neighbor graph is exactly complete bipartite between the B groups of its pins. If no minimum center succeeds, J is 5-regular by connected propagation, every root has 3 or4 same-B neighbors and 1 or2 opposite-B neighbors, and every root has that exact neighborhood structure. For a same-B adjacent pair u,v, each opposite-B neighbor of u must be adjacent to v by u's complete bipartite neighborhood, and conversely. Hence their opposite-B neighbor sets coincide. Throughout a connected component of the same-B edges this set is constant and nonempty. Such a component has at least four vertices since its internal minimum degree is at least three. Every opposite-B vertex in the shared set is adjacent to all these vertices, contradicting its maximum two opposite-B neighbors. So some minimum center succeeds. This completes h>=4 at lambda>=4.

## 6. Degree three at connectivity five

If the selected profile fails, the table forces m=2 and orientation a=1 (center -3, one high pin, two low). Consider first proper Z. For p=2, C=-7; for p=3, C=-8. Since d-2tau_*>=3 at lambda=5, any credited edge gives too much slack, as does any nonadverse pin or isolated-normal positive slack. Thus e_g=0, all included pins have B equal to the center's, and no two included pins are adjacent. The active cut has size at least 3(1+p)-2p=3+p. For p=2, failure needs d-2tau_*=3, hence d=5,tau_*=1. For p=3, failure needs d-2tau_*=4 (2eta a multiple of four), hence d=6,tau_*=1. In both cases equality forces every included pin to have degree three in J, every extra normal incident to Z confined to Z and degree two (all boundary is exhausted by the distinguished edges, all isolated-normal slack zero). The high pin is necessarily among the included pins, since otherwise C increases by two.

If J has four roots and minimum degree three then J=K4. Choose a center for which the number b of same-B neighbors is not two; such a vertex always exists (take a minority vertex if the B partition has sizes 3 and1). If its m differs from two it passes the table. Otherwise a full-Z adverse profile has C=-8 and transformed split with at least three credited edges since b!=2, so it is safe. Its only proper profile would have p=2 and no edge between its two included neighbors, impossible in K4. Thus the four-root case succeeds.

For larger J suppose all minimum centers fail. At every such vertex v, the sole high pin w in orientation a=1 belongs to the failing profile, has B equal to B_v, and has active degree three. Its high status means c0_w=c0_v (the edge is a physical cap), because in orientation a=0 it was the unique low pin and B agrees. The other included pin(s) are genuine neighbors, of the same B as the center. The cap edge v-w is also the unique low pin of w in orientation a=0 (w too has m=2). Thus w's failing profile contains v and at least one genuine neighbor. No included genuine neighbor of v can be a neighbor of w: it would make a credited edge between the adverse same-B pins in v's failing profile. Therefore the intersection of the failing sets at v and w is exactly {v,w}. Every extra normal incident to either root is confined to each of those two sets, hence to the pair. The distinguished cap is internal to the pair. Taking the two roots and all internal normals on one cut side leaves only the four other distinguished incidences, contradicting lambda>=5. This proves degree three.

## 7. Degree one and two at connectivity three

For a degree-one center, the chosen orientation gives total possible negative pin correction at most four. Any nonempty proper Z has positive boundary slack, so 2eta>=-3. For full Z with at least four roots there are at least two free roots contributing >=1 each, again safe. A component of one root is solved by the odd-order flip.

For h=2 choose orientation a=0 with k=m if m<=1, else a=1 with k=0. Maximum possible negative pin correction is at most five, at most three if m=0. If a proper profile fails, every pin and center must be included on its adverse side, with C=-5 and no free root. It must have precisely one counted root component of boundary three (slack one), zero credited edges, and every confined extra normal has degree two and is counted. The center and both neighbors have the same B (zero center-edge credit), and the neighbors cannot be adjacent (such an edge would be credited). Each minimum center in an all-failure scenario has at least one genuine neighbor (two cap neighbors of equal B give m=0 and success).

A full profile could fail only at four roots, all three pins adverse and its one free root contributing one, C=-4. Every distinguished edge must be uncredited, and the transformed-side bipartite J of minimum two on four roots is a 4-cycle, with all vertices minimum. Under the assumed all-failure scenario B is constant throughout it (the same-B conclusion from zero center-edge credit holds for full as well as proper failures). In the m=2 case both center edges are genuine, center and both low pins lie in X, and the free root lies in Y to contribute just one. Its two edges to the pins must then be caps (else credited), giving it two cap neighbors and m=0, contradiction. In the m=1 case the center and genuine high pin lie in Y, cap low pin in X, free root in Y. The edge from the free root to the cap low pin must be a cap, so the low pin has two cap neighbors and m=0, contradiction. Hence all failed centers have the proper triple profile.

If some minimum center v has a higher-degree neighbor y, the failed-star cut forces d_J(y)=3, its other neighbor x to have degree two, and all three boundary stubs to be distinguished. Thus every extra normal incident to this star is confined to it and degree two. The failed star at x has other neighbor z!=y, since the neighbors of v are nonadjacent. Every extra pair normal joining y to v or x crosses this second star, which permits at most one extra stub. But their number is even: full odd degree at y minus its three distinguished stubs is even, and same-root loops consume two. Thus there are none. All extra normals at v,x are confined to that pair; together with its internal distinguished pair this yields a separating cut of size two, contradiction.

It follows that in an all-failure scenario every neighbor of a minimum vertex is minimum, so connected J is a cycle of even length n>=4. B is uniform; every vertex has at least one genuine neighbor, so the cap edges of this distinguished cycle form a matching. Each failed triple of consecutive vertices has exactly three boundary stubs at its root-containing component; two come from distinguished crossings. Hence exactly one extra stub of the triple belongs to a normal meeting outside. Sum over the n triples: there are n such external-stub occurrences. Each root has odd reserve degree (full odd degree minus two distinguished stubs), so at least one reserve stub is not confined to that root alone. Each such stub is external to at least one triple containing its root; any higher-degree normal cannot be confined to a triple by the failure equality, hence its stubs are external to all three triples. The sum n forces every root to have exactly one nonloop reserve stub, all reserve normals degree two, and the nonloop pairs to be a perfect matching. For n>=6 a stub is external to exactly one triple only if its partner is a cycle neighbor. An adjacent matching pair gives a cut of size two, impossible.

For n=4 an adjacent match gives the same contradiction, leaving only the two diagonal reserve pairs and loops. Each diagonal pair lies in a failed triple as its two neighbor pins. Their transformed sides agree by uniform B. To be counted its gauged parity is 1 xor the ordinary side difference, which equals 1 xor the proper color difference. Undoing the gauge, its physical parity is one. All loops also have parity one. The distinguished cycle pairs have physical parity zero (all equal port bits). Write l_i for the loop count at each root; its full degree is 3+2l_i, so B uniform implies sum l_i even. The four-cycle has either all genuine edges or two opposite cap edges: the number of genuine edges is even by the c0 relations, and no two caps are incident. In either case the proper color sum is even. The physical baseline root demand sum is therefore sum(c0+B)=0 mod2, and the total normal demand is 2+sum l_i=0 mod2. This contradicts the odd baseline. This completes h=2.

## 8. Two roots and scope

With two roots and physical caps, undo the gauge. Their c0 colors are equal, and baseline odd implies R_u+R_v is odd for every normal-feasible assignment. The dangerous opposite-middle unequal-high pairs have sum three modulo four; equal-high opposite-middle pairs have sum one. Choose every normal arbitrarily at its required parity; toggling the two bits of any one cap normal changes the total residue sum by two. Thus arrange sum one, making every cap safe, regardless of type and bit. No root-cut hypothesis is needed here.

With two roots and a genuine adjacency their c0 colors differ, and baseline odd instead makes R_u-R_v even for every normal-feasible assignment. If any normal has degree >=4, choose two of its stubs at one root (pigeonhole) and fix the others so that these two bits may be equal; flipping both toggles R_u-R_v by two. The same works for a parity-zero two-stub loop; a parity-one cross pair can swap its bits to toggle the difference by two. These choices do not affect other normal parities. The only remaining case has degree-two normals, equal-bit cross pairs and opposite-bit loops. If there are n cross pairs and l_u,l_v loops, n is odd and the residue difference is always 2(l_u-l_v) mod4. This gives the exact stated residual. No cap can parallel the genuine edge because their proper color relations conflict.

The result thus extends the range of available local repairs to genuine graphs that may be sparse, disconnected or absent, provided the actual signed comparison graph and incidence cuts meet the theorem. For example take four odd roots on one c0 shore, join them by physical caps along any connected cycle and attach arbitrary admissible passive normals preserving odd degrees and root cut >=3: degree two works even with no genuine edge. Larger arbitrary cap-containing signed local classes of degree 3..7 at connectivity three, degree three at connectivity four, and incompatible virtual high-pair obligations still require work. The [unified class-tree reduction](all-odd-bonds-agent68.md) does not by itself ensure this theorem applies to a whole leaf with arbitrary virtual boundary response.

## 9. Reproduction and limitations

Run python3 ../sims/signed_active68.py (standard library only). It asserts all exact scalar profiles used above. Run Lean 4.36.0-rc2 on [PaletteSignedActive68.lean](../sims/PaletteSignedActive68.lean): six declarations kernel checked, three standard propext/Quot.sound dependencies, three no axioms. The graph-factor theorem, equality propagation and model lifting are analytic, not fully Lean formalized. Credit inequality uses the cited A65/A86 normal removal and Lovasz theorem. Independent review and scoped novelty assessment pending. No new complete original problem or verified-count increment.
