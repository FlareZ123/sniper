# One virtual comparison at a leaf: closing the bridgeless minimal-counterexample lane

Agent 92, 10 Dec 2026, #4112. Author-level theorem and analytic/finite-profile proof. This is a new local repair theorem, with a conditional global consequence from existing dossier results. **No unconditional full conjecture or verified original-problem count.** The consequence is that a globally lexicographically smallest counterexample must have a bridge, not that every bridgeless graph is proved labelable independently of graphs with bridges. The earlier smaller closure arguments may create bridges.

## 1. Abstract lemma

Consider the abstract signed factor model of [A65](odd-triangle-class-agent65.md), Sections 2–5, on an even number of odd-degree roots. All root-separating cuts have size at least 3. Every normal is independent, positive even degree with prescribed red parity. There is a connected simple bipartite genuine graph K on the roots, with each genuine edge represented by a distinguished negative pair (a degree-two normal with parity 1). The prescribed baseline total parity for gauged root middles f=0 is odd. Root spins have residue 2f-1+4alpha mod 8, alpha in {0,1}. Genuine comparison uv is required only if f_u != f_v, when it requires alpha_u xor alpha_v != B_u xor B_v, where B_i is an arbitrary fixed residue bit at each root.

In addition to K, allow one distinguished negative virtual pair uw, with u,w distinct vertices of the same bipartition shore. Its sole comparison forbids (alpha_u,alpha_w)=(B_u xor b*,B_w xor b*) if f_u != f_w **and** both virtual incidences are aligned with the corresponding gauged middle spins. In particular it is sufficient either to avoid this one forbidden pair or to fix the virtual pair anti-aligned. The common external bit b* is fixed. Other normals are arbitrary, with no comparison constraint.

**Lemma.** If the minimum genuine degree h is at least two, a proper assignment exists.

The common-bit assumption matters in the small cubic case. The large-degree and strict-minimum estimates below allow arbitrary single forbidden pair bits. The lemma does not claim to solve multiple virtual comparisons.

## 2. Factor modes and cut inequality

Use the A65 negative-pair gauge and Lovasz deficit formula. Flip just f_v from zero to one. For a minimum genuine degree center v choose spin a=1 or -3 and give its h genuine neighbors spin 3 (high pin) or -1 (low pin) so all genuine comparisons are safe. If m incident genuine edges have equal B bits, a=1 requires k=m high pins; a=-3 requires k=h-m. Every other root, except the special virtual endpoint handled below, has interval [-1,3] of spins of the required mod-four residue. This interval and all chosen pins fit every odd degree >=3. A root spin interval translates to a red-degree parity interval. Normals have their full parity interval [P,d-P]. Total red parity is even after the flip.

For a nonterminal center, the virtual comparison is inactive; regard its negative normal as reserve. Then use precisely the ordinary bipartite-star factor estimates from [A74](local-odd-quotient-agent74.md), Sections 2–5, or A65 Sections 3–4. In particular their chosen sectors settle h>=4, settle h=2 unless m=2 (one specific star profile), and settle h=3 for m<=1 or if some genuine neighbor has higher degree. The only other h=3 profiles are the regular-cubic localized ones specified below. These are uses of the actual scalar profile bounds, not of the unrestricted local theorem which may have other virtual comparisons.

Now let the center be a virtual terminal u and let w be the other. Write F_u=B_u xor b*, F_w=B_w xor b* for the forbidden high bits. Three sufficient modes:

* P (passive): if the chosen center high bit differs from F_u, ignore the comparison. The virtual normal remains a reserve normal. The other terminal has its ordinary spin interval [-1,3].
* D (distinguished): retain the virtual pair as a distinguished negative normal and pin w to b=3 if F_w=0, b=-1 otherwise. Its high bit then avoids the forbidden pair regardless of the center bit. The comparison graph for estimating cuts is K+uw.
* A (anti-aligned): fix u's virtual incidence to -1 and w's to +1, opposite their new middle spins +1 and -1, then delete the virtual normal and both edges. The residual root degrees at u,w are even and at least two. The residual center spin pin is a+1, the other terminal's residual interval [-2,2]. All other spin intervals are unchanged. Total adjusted parity remains even: the removed negative pair has total red incidence 1 and normal demand 1. Restoring it gives the required safe virtual comparison.

The ordinary normal movement argument of A65 applies in all three modes without change, since normal degrees remain even and they have no edges to each other. In the Lovasz profile we may therefore take disjoint root sets X,Y only. Write Z=X union Y, let C be the total root interval correction (upper spin on X minus lower spin on Y), and let E count distinguished comparison edges between X and Y. Put d equal to the sum of boundary sizes of complementary components containing roots, tau the number of these counted in the Lovasz obstruction. Then

    2 eta >= 2E + d - 2tau + C.                 (1)

All remaining complementary normals contribute nonnegative slack; a crossing distinguished negative pair with both endpoints in Z and one in each of X,Y contributes credit two, already included as 2E. eta is even. For Z empty the whole connected factor graph has even parity, and for Z all roots (1) is 2eta>=2E+C.

In P,D every complementary root component of a proper nonempty Z has boundary >=3. In A the deletion can reduce a root-separating cut by at most one, so boundaries are >=2; a size-two component must contain exactly one of u,w. Consequently at most q=2-c-w such complementary components have size two, where c,w in {0,1} indicate inclusion of the two terminals in Z. (In P,D set q=0.) This gives 3tau<=d+q. The residual graph in A is connected, because all root-separating cuts still have size >=2 and every normal has positive degree. In every mode d>=delta_J(Z) where J=K except in D where J=K+uw; also delta_J(X)+delta_J(Y)=delta_J(Z)+2E. In A,

    2eta >= (delta_K(X)+delta_K(Y))/3 + C - 2q/3.       (2)

The crucial new feature is that the entire loss in the ordinary local-3 cut estimate is bounded by the two outside endpoints of the *one* removed pair, rather than by a graph-size-dependent term.

## 3. All genuine minima h>=9

If the minimum center is not a terminal use the ordinary bounds. Otherwise choose k<=h/2 and mode A, irrespective of the forbidden bits. Split C into C_X,C_Y; use the following estimates for every profile, including full Z. Let l,b,F,c,w on a side be its low-pin count, high-pin count, ordinary free count, center indicator, other terminal indicator. All genuine pins lie in the opposite shore from the terminals. Let a'=a+1 be +/-2.

On X, C_X=a'c-l+3b+3F+2w. If C_X<0 and a'=2 or c=0, then 3F+2w<=h-1, and the number of X vertices on the center shore is alpha<=F+c+w<=h-3. Thus each low pin has at least three crossing genuine edges, proving delta_K(X)/3+C_X>=0. If C_X<0 and a'=-2,c=1, then 3F+2w<=h+1 and alpha<=h-4 (for h>=9). Count low-pin crossing edges and the center's h-l-b crossing edges, disjointly, to get

    delta_K(X)/3+C_X
      >= l(h-alpha-4)/3 + (h-6)/3 + 8b/3 + 3F + 2w >=0.

On Y let z=l+b+F+c+w. Then C_Y>=z-4b-3c+w. Only negative C_Y needs study. For b=0 this forces c=1 and z<=2; the center supplies at least h-z+1 crossing edges, offsetting the possible deficit. For b>0,z<=2b, bipartiteness and at least b vertices on the pin shore give internal edge count <=b(z-b). Since z>=b+c+w,

    delta_K(Y)+3C_Y
      >= (h+3)z-2b(z-b)-12b-9c+3w
      >= (h-9)b+(h-6-2b)c+(h+6-2b)w >= -6c.

For 2b<=z<=min(4b+3c-w,2h), use the concave function
g(z)=(h+3)z-z^2/2-12b-9c+3w. At 2b it is at least 2b(h-3-b)-9c+3w>=0 (minimize the concave b-quadratic at b=1 or h/2). At 4b+3c-w<=2h it is z(h-z/2)>=0; at 2h if the other endpoint is larger it is >=-9c+3w. Thus delta_K(Y)/3+C_Y>=-3c. For z>2h, C_Y>=1-3c+w, which is also >=-3c. Combining X and Y in (2), if the center is in Y the loss 2q/3 is at most 2/3, and otherwise the Y bound is nonnegative. In either case 2eta>-4. Evenness of eta proves existence. This argument is analytic for all h>=9 and does not rely on extrapolation from finite profiles.

## 4. Exact finite scalar certificate at terminal centers

For h=2,...,8, the companion [Python checker](../sims/one_virtual_check_agent92.py) bounds all potentially obstructing profiles, with the two special vertices explicitly tracked. Details:

Let cx,cy and wx,wy indicate membership in X,Y; put c=cx+cy, w=wx+wy. Let hx,hy and lx,ly count high and low genuine pins, p=hx+hy+lx+ly. Let fx,fy count other free vertices and fxa,fya their center-shore counts. z=c+w+p+fx+fy, za=c+w+fxa+fya, zb=z-za. In P,D,A the respective correction C is

    P: a(cx-cy)+3wx+wy+3(hx-hy)-(lx-ly)+3fx+fy
    D: a(cx-cy)+b(wx-wy)+3(hx-hy)-(lx-ly)+3fx+fy
    A: (a+1)(cx-cy)+2w+3(hx-hy)-(lx-ly)+3fx+fy.

Only C<=-4 needs checking, since the non-correction terms in (1) are nonnegative and 2eta is a multiple of four. Thus enumerate fx,fy with 3fx+fy <= -4-Cpin, where Cpin is C minus the free corrections. This bounds enumeration regardless of total graph size.

In all modes lower-bound the genuine degree sum by D=h*z. When all nonterminal degrees are at least h+1 add z-c-w; when each high genuine pin is known to have degree at least h+1 instead add hx+hy. Define

    M=(za-c)*zb+c*p
    E0=cx*(hy+ly)+cy*(hx+lx)
    Same=(fxa+wx)*(fx-fxa+hx+lx)+(fya+wy)*(fy-fya+hy+ly)
           +cx*(hx+lx)+cy*(hy+ly).

M caps internal J-edges of Z; Same caps the total internal J-edges of X and Y. In D add c+w to D, c*w to M, cx*wy+cy*wx to E0, and cx*wx+cy*wy to Same. Hence d>=Delta=max(3,D-2M,(h-p if c else p)+|c-w|) in D; in P,A use max(2 if q>0 else 3,D-2M,h-p if c else p). In every case 2E+d>=D-2Same=B0 and E>=E0.

For P,A use

    T(d)=floor((d+q)/3) if c=1,
    T(d)=min(floor((d+q)/3),1+floor((d-lo+q-[lo=2])/3)) if c=0,

where lo=max(2 if q>0 else 3,p). To justify the second bound, the outside center component has boundary >=lo. If lo=2 and its boundary is 2 it consumes one of the q exceptions, while if its boundary is >=3 the same bound follows by its extra boundary incidence. In D use q=0,lo=max(3,p+w), since the extra virtual neighbor may contribute one more boundary incidence. In all cases tau<=T(d); T is nondecreasing and T(d+3)=T(d)+1. Substitute d'=d+2(E-E0)>=B=max(Delta,B0-2E0) in (1); the certificate is

    C+2E0+min_{j=0,1,2}(B+j-2T(B+j)).

For full Z require c=w=1,p=h,z even,za,zb>=h (za>=h+1 in the strict nonterminal-degree case). The bound is C+max(B0,2E0,2 if both X,Y nonempty else 0), using genuine connectivity. These estimates cover every possible graph profile, not only graphs of bounded order.

Exact assertions:

* h=2: (a,k,mode)=(1,0,A),(1,1,P) always pass; (-3,0,P),(-3,1,P),(-3,0,A) each has just one failed lower bound. All three are Z=N_K[u], center and low pins X, high pins Y, with C+2E0=-5 in P and -4 in A.
* h=3: (1,0,A),(-3,0,A),(-3,1,A),(1,1,P),(1,1,D with b=-1) always pass. So does (-3,2,P) when each high pin has degree >=4.
* h=4,...,8: if every nonterminal has degree >=h+1, for every m in [0,h] and every pair of forbidden bits at the two terminals at least one of the two center sectors and three sufficient modes passes.

The code executes 481 low-degree and 3,557,178 strict-degree profiles, 3,557,659 total. All assertions passed. The scalar cut/rounding and exception equalities are separately checked in [Lean](../sims/OneVirtual92.lean), six declarations with standard Lean axioms only, no sorry or native decision. The exhaustive profiles are exact Python, not kernel formalized.

For h=4,...,8, if a nonterminal attains the minimum, use the ordinary A74/A65 genuine bipartite star bounds; if not, use the strict-degree assertion above. It remains to discharge h=2 and h=3.

## 5. Genuine minimum two

Assume every tried center fails. At a nonterminal degree-two center v, the ordinary factor bound forces all its incident genuine B bits equal (m=2), and the failed profile is all of N_K[v] in X. At a terminal degree-two center u: m=0 uses (1,0,A); m=1 with F_u=1 uses (1,1,P); m=1 with F_u=0 uses (-3,1,P); m=2 uses (-3,0,P) if F_u=0 and (-3,0,A) if F_u=1. These modes are safe by Section 2. Thus any terminal failure is among the three exact profiles above.

For the ordinary/passive failed star, the correction plus distinguished-cross credit is at least -5, and d>=3, tau<=floor(d/3). Failure 2eta<=-4 forces precisely one counted root component with boundary 3, no further nonnegative slack. Every reserve normal incident to the star is therefore confined to it and degree two, except for at most 3-delta_K(N_K[v]) reserve stubs entering the exterior active component. Since delta_K(N_K[v])=d_K(x)+d_K(y)-2 for the two neighbors, this number is at most one. For a terminal in P, the virtual pair crosses the star (the other terminal is on the same shore), uses one such stub, and consequently both genuine neighbors have degree two and no other reserve stub crosses. The same geometry holds in A: its unique bad profile has C=-4, q=1; failure forces d=2,tau=1 and zero other slack. Both neighbors have degree two, all remaining incident reserve normals confined and degree two. Restoring the virtual pair contributes the sole crossing reserve stub. In particular any failing terminal degree-two center has both neighbors of degree two.

First suppose K is not a cycle. By connectivity choose a degree-two v with a higher-degree neighbor y. v cannot be a terminal. Its other neighbor x must have degree two and y degree three by the failed-star cut bound (three genuine crossing edges exhaust the boundary). All reserve normals incident to {v,x,y} are confined and degree two.

If x is nonterminal, so is y: otherwise the virtual pair would cross this star, since the other terminal must be on y's shore and is not x. The degree-three y has even reserve degree (full odd degree minus genuine three), so an even number of reserve normals connect it to v or x (loops at y consume two stubs). Now apply the failure geometry to x with its other neighbor z. y != z by bipartiteness. Every reserve normal joining y to v or x enters the exterior of {x,v,z}, which has room for at most one such stub. The even number must be zero. Thus all reserve normals incident to v or x attach only to {v,x}. The cut of these two roots, including their confined reserve normals and the internal distinguished auxiliary, has only two genuine crossings. Contradiction.

If x is a terminal, the other terminal must be y (else the virtual pair crosses {v,x,y}, impossible). The failure geometry at x forces both neighbors v,z of degree two, and every ordinary (nonvirtual) reserve normal incident to {x,v,z} confined there. Intersect the two stars. Every ordinary reserve normal at v or x is confined to {v,x}; all are degree two. At x the ordinary reserve degree is even (full odd minus genuine two minus virtual one), at v it is odd. Each loop contributes two stubs and every pair between v,x contributes one at both, so these two degrees cannot have different parity. Contradiction.

Therefore K is an even cycle. Let u be one virtual terminal and x either genuine neighbor. x is nonterminal and its failure implies B_x=B_u; both genuine neighbors of u give this, so u uses its m=2 failed geometry. Let z be x's other neighbor. If z != w, the virtual pair crosses {x,u,z} and consumes its only possible reserve crossing stub. Intersect with {u,x,y}, the failed star at u, again giving all ordinary reserve normals at u or x confined to {u,x}, degree two. Their even/odd ordinary reserve degree contradiction as above forces z=w. Both neighbors of u must be shared with w, so K is C4.

Write the cycle as u,x,w,y. Intersecting the stars of u,w shows every ordinary reserve normal at x or y is confined to {x,y}, degree two; all ordinary reserve normals at u and w are loops. Since x and y have odd reserve degree, the number of x-y pairs is odd. The failed star at x has room for at most one such crossing, so there is exactly one. All B bits coincide by the nonterminal failures. The terminal m=2 failure profiles have all star roots in X, so every confined reserve normal is counted and degree two with parity 1. Thus the x-y pair and all loops are negative; the u-w virtual pair already is negative. The gauged root degrees are 3+2l_i, with l_i loop counts. Baseline total root red parity is sum_i(1+l_i)=sum_i l_i mod2. The normal parities sum to four genuine + two diagonals + sum_i l_i, the same mod2. Total is even, contrary to the parity-bad hypothesis. This finishes h=2.

## 6. Genuine minimum three

At a nonterminal degree-three center, the ordinary chosen-sector bipartite bounds succeed unless m>=2 and all its genuine neighbors have degree three. In that case the only possible violation has Z=N_K[v], center and low pins X, high pins Y. The correction plus crossing credit is -6, and the six genuine crossing edges force d=6,tau=2 to reach 2eta<=-4. Thus all genuine crossing edges exhaust the exterior root boundaries; in particular the virtual pair cannot cross such a failed nonterminal star.

If neither terminal has genuine degree three, connectedness supplies a nonterminal minimum center adjacent to a higher-degree vertex and the ordinary bound succeeds. Otherwise let u be a degree-three terminal. The scalar certificate of Section 4 covers m=0 (1,0,A), m>=2 (-3,3-m,A), and m=1 if F_u=1 (1,1,P) or F_w=1 (1,1,D with b=-1). The only remaining terminal parameters are m=1,F_u=F_w=0, so B_u=B_w=b*. There are two genuine neighbors of u with B different from B_u. If one such neighbor x has genuine degree three, then it is nonterminal. If adjacent to w as well, it has at least two mixed neighbors, so m_x<=1 and its ordinary factor succeeds. Otherwise its failed closed star contains u but not w, hence the virtual pair crosses it, contrary to the boundary exhaustion just proved. Consequently both mixed neighbors have genuine degree >=4. Choose the alternative sector (-3,2,P), in which the two high pins are exactly these mixed neighbors. The high-extra certificate in Section 4 now applies, and the center alpha=1 avoids F_u=0. This finishes h=3 and proves the lemma.

## 7. Consequence for globally smallest counterexamples

Use the globally lexicographically smallest connected simple elementary-feasible counterexample, minimizing (order, number of odd-degree vertices). Suppose it is bridgeless. The [series-class collapse theorem](odd-series-class-agent92.md) at commit 8c2bcf2e89b03bdee584e3edcf3b3d6809c4f033 says each odd H-component K has a doubled-edge tree of local 3-classes. Choose an exceptional odd component K with odd B-sum; such a component exists by the earlier even-component completion (A62 and its cited prerequisites), unless G was already labeled. If K lies in one class, A74's local odd quotient theorem labels it. If a local class contains exactly two K-originals joined by a genuine edge, the [genuine tight-pair strict descent](genuine-tight-pair-descent-agent92.md) labels a globally lexicographically smallest counterexample, using its odd-count tie break. These are inherited results, not reverified here.

For a multi-node tree, Section 6 of the series theorem excludes every even-B leaf side. Take an odd-B leaf side T. The other side F is the even-B side of the bond theorem, with C_F=C_T=1, and its two genuine terminals distinct, same proper middle color, same B bit b*, sign-forcing negative. All restricted H pieces on both sides are even-order. K[T] consists of either one component containing both incidences or two components each containing a terminal, since K was connected and exactly two genuine edges leave T.

Collapse the components of T-K to independent even normals with prescribed baseline aggregate red parities, and the other side F to a virtual negative pair (or negative loop) with fixed XOR 1. The root class remains locally 3-edge-connected by lifting cuts. The baseline total prescribed parity is odd: T's intrinsic C_T+B_T=0 but the exterior pair requires 1. Restore the original colors by the A65 gauge. If the leaf terminals are distinct they have equal global proper colors, by the F terminal relation. The virtual pair is negative in the gauge. If the root middles violate the original relation, the A65/A74 terminal-flexibility argument gives exactly the sufficient comparison rule of Section 1, with common exterior B=b*. If either incidence is anti-aligned, orient F's even through component to expose that end and toggle its high bit if necessary. Otherwise failure can only occur at the stated forbidden high pair. All other comparisons lift through even components by ordinary parity completion.

If K[T] is connected and has >=4 roots and a genuine leaf, the A83 signed genuine-leaf theorem handles arbitrary exterior virtual comparison; otherwise minimum genuine degree >=2 and our new lemma applies when distinct terminals. If both incidences meet the same root, the exterior H-component can orient opposite that root at both ends; there is no virtual comparison, and A65/A83 applies. A two-root connected K[T] is precisely a genuine tight pair, excluded above.

If K[T] has two connected components, each has even positive order >=2. The active genuine graph plus its single virtual pair is connected bipartite (orient the two bipartitions oppositely if needed for that edge), hence triangle-free. The virtual comparison can be strengthened to forbid its entire XOR class; A65's abstract triangle-free theorem handles minimum active degree >=2. If a root is an active leaf it is a nonterminal genuine leaf and deletion leaves the active graph connected. Under signed normal elimination the support retains all active edges, so A83's noncut genuine-leaf case applies; the total root count is >=4. Thus all leaf possibilities repair the original graph.

Combining, **no globally lexicographically smallest counterexample is bridgeless**, conditional on the cited author-level even/odd local and leaf theorems and the preceding A92 descent results. This does not yet resolve the case of a smallest counterexample with bridges. It also must not be reported as a verified proof of the unrestricted common-palette conjecture. The new one-virtual lemma removes a significant previously open local obstruction and closes the odd multi-class lane of the bridgeless minimal-counterexample analysis.

## 8. Evidence boundary

The profile code is exact integer enumeration of all dangerous scalar profiles, not graph sampling. Lean certifies six arithmetic consequences of the bounds only; it does not formalize the graph argument, Lovasz theorem, or the 3.5 million profile replay. All graph deductions are supplied above; inherited A62/A74/A65/A83 theorems and A92 previous reductions remain author-level and require independent proof review. No external-priority claim or complete-original count increment. Next target is bridge elimination/closure or a reduction of the bridge forest to one solvable local class.
