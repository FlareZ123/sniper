# Local 3-edge-connected reservoirs for the binary C8 palette

Director, 2026-12-06. Author-level structural theorem in [#4112](https://github.com/FlareZ123/sniper/issues/4112), not a new original count. Extends [A36's global 3-edge-connected theorem](three-connected-agent36.md) (exact a655a3fc11caab224612823805738be1501d9f2b) and [all-odd theorem](all-odd-three-connected-agent36.md) (3494aaa276cc4ca31631d402baa0a3919aec9003) to graphs that genuinely have 2-edge cuts. The central advance is localization of the parity-factor slack to one component of the same-degree-parity graph, not the previously settled global connectivity threshold.

## Theorem

Let G be a finite connected bridgeless simple graph on at least three vertices, elementary-binary-feasible over C2 x C2. Let H consist of the edges whose endpoints have the same ordinary degree parity in G, with all vertices retained. Suppose a component K of H, of order at least two, is contained in a single 3-edge-connected class of G: every cut separating two vertices of K has at least three edges. This does not require that G or even G[K] be 3-edge-connected.

Then G has a proper incident-sum edge labeling using the literal nonzero pair {1,3} modulo 8 if either:

* K consists of odd-degree vertices and its minimum internal degree h is at least 9 (h need not be odd); or
* K consists of even-degree vertices, is not a two-vertex component with equal ambient degrees modulo 4, and has a minimum-internal-degree vertex v satisfying the following condition. Put h=deg_K(v), k=number of neighbors w in K with deg_G(w)=deg_G(v) mod 4. All (h,k) are allowed except (3,2); in that case the conclusion also holds if the unique different-residue neighbor has internal degree at least 4, or if K is contained in a single 5-edge-connected class of G.

These are sufficient conditions, not claimed necessary. In particular every even K of minimum internal degree >=4 qualifies. The same fixed pair works componentwise, so on disjoint unions of the covered graphs the elementary criterion is equivalent to universal binary feasibility at every order 2^m>=8, with both labels nonzero. Any noncyclic Abelian group of such order contains C2 x C2, and the cyclic group contains C8. The general disconnected classification and bridges remain open.

## 1. Parity reduction and localized cut slack

Write d(u)=deg_G(u), r(u)=number of incident red edges (label 3), s(u)=2r(u)-d(u), W(u)=2d(u)+s(u) modulo 8. A proper H bit coloring c gives the middle-bit prescription r(u)=c(u)-floor(d(u)/2) modulo 2. Such red parities can be realized by choosing the nontree bits freely and eliminating leaves of a spanning tree exactly when their sum is even. Elementary feasibility is exactly existence of a proper H bit coloring with even sum: independent nonzero Klein-four labels give weight (d mod2)a+(r mod2)(b-a), and any two-label solution forces unequal red parities across H. If the modulo-four parity prescription succeeds, nothing remains. Otherwise all H-components have even order, every proper c has even sum and sum floor(d/2) is odd. Flip c at one vertex v in K. The resulting bits c' give even total prescribed red parity, and only the H-star at v may collide modulo 4.

We will prescribe red-degree intervals [g(u),f(u)] whose endpoints are congruent to that red parity, and every allowed value in the interval of the proper parity corresponds to an allowed spin. For unpinned vertices outside K, use even-degree spins {0} if c'=0, {-2,2} if c'=1; odd-degree spins {-1,3} if c'=0, {-3,1} if c'=1. These fit because a connected bridgeless graph has minimum degree >=2; its odd degrees are >=3. Every even vertex of K has ambient degree >=4 by the local 3-connectivity assumption and its parity. Thus A36's even-center pins are legitimate.

Lovasz's parity-factor criterion (The factorization of graphs II, 1972) asks eta>=0 for all disjoint vertex subsets S,T. Put Z=S union T, e=e_G(S)+e_G(T), delta=|delta_G(Z)|, and tau=number of components C of G-Z for which f(C)+e_G(C,T) is odd. Then eta=f(S)-g(T)+sum_{u in T}deg_{G-S}(u)-tau, and eta is even since its parity is f(V) mod2 (sum of prescribed red parities). In spin coordinates the identity is
    2eta = 2e+delta-2tau+C,
where C=sum_{u in S} upper_s(u)-sum_{u in T} lower_s(u).
It follows by writing 2f=d+upper_s, 2g=d+lower_s and counting edges.

Let A,B be K's bipartition with v in A; put t=s on A, t=-s on B. Let X=(S intersect A) union (T intersect B), Y=(T intersect A) union (S intersect B), and C_K=sum upper_t(X)-sum lower_t(Y). Outside K the contribution is nonnegative, at least one per odd-degree vertex in Z outside K. Also e>=e_K(X,Y), and
    L_actual := |delta_K(X)|+|delta_K(Y)| =
    2e_K(X,Y)+|delta_K(K intersect Z)|.

Here is the localization. If Z meets K but does not contain K, call a component of G-Z active if it meets K; let delta_* sum its boundary sizes and tau_* count its odd components in Lovasz's test. Every active component has boundary >=3 because it separates vertices of K. Every inactive component has boundary >=2 by bridgelessness. Thus
    delta-2tau >= delta_*/3,
    L_actual <= 2e+delta_*.
For K contained in Z, take delta_*=0, and these inequalities still hold. If Z is disjoint from K, all pin contributions are absent, all other spin contributions nonnegative (including free K vertices), and bridgelessness proves eta>=0. Z empty gives tau=0 from even f(V) and connectivity.

If Z contains no odd-degree vertex, every odd-degree H-component is wholly inside some component of G-Z and has even order. Consequently each exterior component has an even number of odd-degree vertices, and its cut size is even by handshaking. Every active component therefore has boundary >=4, giving delta-2tau>=delta_*/2. In particular for a proper nonempty intersection with K we have delta_*>=3, or >=4 in the all-even-Z case. Notice that no slack is charged to a two-edge cut away from K. This is the new step. All the following arithmetic uses only this localized slack.

For any Z meeting K,
    2eta >= (|delta_K(X)|+|delta_K(Y)|)/3 + C_K.     (1)
For an even-degree K, put r=#odd-degree vertices in Z. Whenever e0<=e and L<=L_actual are lower bounds, proper intersection K cap Z gives
    6eta >= max(L,2e0+3)+4e0+3C_K+3r,              (2)
and if r=0,
    4eta >= max(L,2e0+4)+2e0+2C_K.                 (3)
For K contained in Z we have the stronger full-K estimate
    2eta >= max(2 ceil(L/2),2e0)+C_K+r.             (4)
Indeed L_actual=2e_K(X,Y) in that case. These are exact valid lower bounds, not heuristic approximations.

## 2. Odd-degree K, all h>=9

Orient c=0 on A, 1 on B, flip only v. The prescribed oriented spin t is -1 mod4 at every free vertex of K; at v it is 1 mod4. Allow free t in {-1,3}. Let k0 be the number of v's K-neighbors having ambient degree equal to d(v) modulo4. If k0<=h/2, pin a=t(v)=1, with t=3 at these equal-residue neighbors and -1 at the others. Otherwise pin a=-3, t=-1 at equal-residue neighbors and 3 at the others. The number of high (t=3) pins is <=h/2, including equality when h even. Every pin is within its ambient degree. In either pattern W(v)-W(w)=4 mod8 on every star edge, since s=t on A and -t on B. Thus realizing the pins and free intervals gives proper weights.

The following adapts the unbounded A36 all-odd cut estimates to h possibly even and to K embedded in arbitrary bridgeless G. Write m=h. For X let l,b,F,c0 be its low-pin count, high-pin count, free count and center indicator; alpha=|A intersect X|. Then C_X=3F+3b-l+a*c0. If C_X<0 and a=1 or c0=0, we have alpha<=floor((m-1)/3)+1, so each low pin contributes at least m-alpha>=3 cut edges and |delta_K(X)|/3+C_X>=0. In the remaining negative case a=-3,c0=1 we have alpha<=floor((m+2)/3)+1<=m-4. Count low-pin edges leaving X and the distinct center edges leaving X, giving
    |delta_K(X)|/3+C_X >=
    l(m-alpha-4)/3+(m-9)/3+8b/3+3F >=0.
If C_X>=0 the estimate is immediate.

For Y put z=|Y|, alpha=|A intersect Y|, beta=|B intersect Y|, b=number of high pins in Y and c0=center indicator. C_Y>=z-4b-2c0. Only z<4b+2c0 matters. If b=0 this forces z=c0=1 and the cut size is >=m. For b>=1, use
    |delta_K(Y)|+3z >= (m+3)z-2alpha beta.
When z<=2b, beta>=b implies alpha beta<=b(z-b), so the lower bound is >=(m+3)b+(m+3-2b)c0. Its excess over 12b+6c0 is >=-3 by m>=9 and 2b<=m. When 2b<=z<=min(4b+2c0,2m), use the concave function F(z)=(m+3)z-z^2/2. At 2b its excess over 12b+6c0 is 2b(m-3-b)-6c0>=0 (b=1 separately immediate; b>=2 uses m-3-b>=2). At 4b+2c0<=2m its excess is z(m-z/2)>=0. If the interval ends at 2m instead, the excess is 6m-12b-6c0>=-6. Concavity gives excess >=-6 throughout. Finally if z>2m then C_Y>=-1. Thus |delta_K(Y)|/3+C_Y>=-2 in all cases. With (1) we obtain 2eta>=-2, so eta>=0 because eta is even. This proves the odd-K theorem with no bound on size or higher degrees and no assumption on parity of the internal minimum h.

## 3. Even-degree K

Use A36's three sectors, with original c(v), pinned center spin s(v), same-residue-neighbor spin, other-neighbor spin respectively:
    sector 0: 1, 0, 4, 0
    sector 1: 1, 4, 0, 4
    sector 2: 0, 2,-2, 2.
Outside the pins use the free intervals in Section 1. They give the correct middle bits after the flip, and the spin difference is 4 modulo8 at equal-residue pins, 0 at different-residue pins, so all star edges are proper modulo8.

For h>=12 use sector 0 if k<=h/2, otherwise sector 1. In oriented coordinates the number of high pins t=-4 is <=h/2, free A contributes +2 on each of X,Y and free B contributes 0. For X, with a free A vertices, x high pins, center indicator c0, C_X=2a-4x+a_c c0 where a_c is 0 or4. If a>=2x this is nonnegative. Otherwise count x(h-a-c0) cut edges at the high pins. The bound
    |delta_K(X)|/3+C_X >= x(h-c0-a-12)/3+2a
is affine in 0<=a<=2x-1. If x<=6 its lower endpoint gives >=-2; if x>=6 its upper endpoint gives x(h-c0-2x+1)/3-2>=-2. For Y, the contribution is nonnegative except possibly a_c=4,c0=1,a<=1. If b=|B intersect Y|, count max(h-b,0)+b(h-a-1)>=h cut edges, so |delta_K(Y)|/3+C_Y>=h/3-4>=0. Equation (1) gives eta>=0. This reproduces the scalar part of A36's h>=12 theorem, but under the localized cut hypothesis rather than global 3-connectivity.

For h=1,...,11 choose exactly the sector table in A36's proof (the same table is in the new Lean certificate). Define cx,cy as center indicators, hx,hy and lx,ly as high/low pin counts in X,Y; total high is k in sectors 0,2 and h-k in sector 1. In sector 2 high means t=2, low t=-2; in sectors 0,1 high means t=-4, low t=0. Let p_R=h_R+l_R. For free vertices in a side R let a be the number of free A vertices, z the total B vertices. Simplicity and minimum degree h give
    D(h,c,p,a,z)=c(h-p)+a max(h-z,0)
                   +p max(h-a-c,1-c)+(z-p)max(h-a,0).
These four terms count distinct cut edges: center, free A, pinned B, free B respectively. Only free A in sectors 0,1 and free B in sector 2 have positive correction 2; let f_R be that free count. Minimize D over the unknown zero-cost count. In sectors 0,1 this is the minimum over z=p,max(p,h), by affine pieces and nonnegative tail slope. In sector 2 it is the minimum over a=0,h-1,h. Sum the minima to obtain L<=L_actual. Let e0=cx*py+cy*px. The pinned correction is
    C0=a_c(cx-cy)-4(hx-hy)                   in sectors 0,1,
    C0=2(cx-cy)+2(hx-hy)-2(lx-ly)            in sector 2.
Thus C_K=C0+2(fx+fy). Only C_K<=-4 needs checking, as otherwise 2eta>-4; enumerate fx+fy<=floor((-4-C0)/2).

If 0<|K intersect Z|<|K|, the original A36 proper-set certificate (85,806 profiles, ordinary Lean kernel checking in PaletteThree36.lean) is exactly applicable to (2),(3). It gives Q3=max(L,2e0+3)+4e0+3C_K>-15, sufficient with r>=1; Q4=max(L,2e0+4)+2e0+2C_K>-8 with exactly one equality at Q4=-8. This single exceptional profile has h=3,k=2, sector 1, cx=0,cy=1,hx=1,hy=lx=ly=fx=fy=0. Thus v is in Y and its unique mixed-residue neighbor w is in X, no other A vertex in Z intersect K, and no other pinned B vertex; any free B vertices have no neighbors in Z intersect K. We have e>=1, C_K=-8. The K-cut has size at least 3+deg_K(w)-2. If deg_K(w)>=4, this is >=5, so delta_*>=5 and is even (r=0), hence >=6. Alternatively local 5-connectivity ensures delta_*>=5 and again >=6. Then 2eta>=2+delta_*/2-8>=-3; even eta gives eta>=0. This explains the one proper-intersection exception in the theorem. No unsupported inference from the old global ambient-degree special-case repair is used.

If K is entirely contained in Z, the original full-set checks alone are NOT enough: Z need not be all G, and h need not be even when r=0. We use (4) and the new exact full-K certificate. Both center indicators sum to 1, all pins are included, and in sectors 0,1 fx+fy>=h-1 since |A|>=h. Enumerate these 2,243 profiles as above. Write B=max(2 ceil(L/2),2e0)+C_K. The exact minimum is -4, reached only at the following three profiles, in the order (h,k,sector,cx,cy,hx,hy,lx,ly,fx,fy):
    (1,1,0,1,0,1,0,0,0,0,0)
    (7,4,2,0,1,0,4,0,3,0,0)
    (9,5,2,0,1,0,5,0,4,0,0).
All others B>-4. The first implies A={v} and K is exactly a single edge with equal ambient residues (excluded). The latter two have no free B vertices, hence |B|=h; min degree h in a simple bipartite K forces every A vertex adjacent to every B vertex and |A|>=h. Therefore K is complete bipartite with both shores >=7. This case is already covered by A79's [fixed-sector reservoir theorem](reservoir-gluing-agent79.md), exact 813ebe3a96a31ad028b9b0f938d41a931f09322e: for m>=5,d>=4 with all distinguished row's H-neighbors among the columns, the fixed pair works even without global connectivity. Here take the entire K as that reservoir, and there are no exterior H-neighbors. The theorem's hypotheses are literal and do not require any parity-factor conclusion of this paper. This discharges both equality configurations by a separate existing construction, not by assuming B>-4.

For every allowed case all Lovasz inequalities follow, hence a red factor exists and all weight comparisons hold. The construction is polynomial time given K (pairwise local edge connectivity can be tested by standard max-flow cuts; parity factors by matching). No change to generic original P3.3 counting status is claimed.

## 4. Exact evidence and scope

[Lean certificate](../sims/PaletteLocalDirector.lean), Lean 4.36.0-rc2: all 18 named declarations kernel PASS, including localized cut arithmetic, rounding, repaired proper equality and eleven full-K rows. Only propext, Quot.sound, Classical.choice; no sorry or native_decide. The actual graph-theoretic reduction, use of Lovasz, unbounded estimates and A79 dependency are written proofs, not end-to-end formalized.

[Independent Python diagnostic](../sims/palette_local_director.py) exactly enumerates the 2,243 full-K profiles with independent breakpoint-interval minimization and literal equality list. It constructs a parity-bad graph of 24 vertices and 42 edges: central K3,3, three private copies of K3,3, each attached at one port by two edges to a different pair of opposite core vertices. Core degrees 4, gadget port degrees 5 and others 3. H is four copies of K3,3, sum proper coloring bits=12 even, sum floor(d/2)=33 odd. G is bridgeless of edge connectivity 2, but the central even-degree K has internal edge connectivity 3; h=3,k=3. Literal edge-weight witness PASS by exact parity-cycle enumeration. This illustrates actual low-cut scope, not a claim that every earlier special criterion fails on the example.

Credit A36 for the star sectors, global inequalities and original proper profile certificate, A79 for complete bipartite reservoirs. The specific localized slack theorem and additional full-component profiles are new within the inspected repository frontier. External priority and independent persistent reviews remain pending; this is a companion, not a complete solution of arbitrary disconnected binary feasibility. Next: remove the even K2 and cubic mixed-edge exceptions; handle locally 3-connected odd components with internal minimum <=8, and then bridge-separated classes. The global arbitrary 1-/2-edge-cut conjecture remains open.
