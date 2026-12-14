# Four-cut span charges, conditional atom defects, and small-shore packing (A89)

Author-level partial result in #4444; independent review pending. This is a finite-profile advance, not a complete unrestricted degree-14 proof. Parent A82's unrestricted reserve and A139's six-cut theorem remain the analytic dependencies. See [sharp laminar resistance and class transport](sharp-laminar-four-cut-agent89.md) for the initial A89 theorem, constants and Lean arithmetic. All integer-profile counts below concern abstract metric core profiles, not graph counts.

## 1. First exact profile refinement

The pinned [run 49227811647](https://github.com/FlareZ123/sniper/actions/runs/49227811647) on revision 807199be2f22f64aa29380fb89945867c9d34b9c reproduced the parent 1,705 residual profiles. The new scalar, conditional-defect and long/rich bounds close 349 of them:
- 21 unsplit profiles with no feasible four-cut, by A139's six-cut theorem;
- 7 by the improved original/virtual scalar path bounds;
- 223 by conditioning the internal atom defect budget on omitted special paths;
- 98 by additional certified long/rich unit credits.

The three numerical stages' minimum positive margins in scale 10^7 were respectively 72204, 287 and 32. The residual is 1,356: 999 with p=1,q=0; 335 unsplit with entrance degree 12 and q=0; 22 with p=2,q=0. Only 13 residuals have crossing cuts excluded by the A82 mass test. Thus a further laminar-only improvement cannot resolve most of this frontier.

The exact [checker](../sims/metric14_laminar89.py) and run artifact contain the residual. The no-fourcut test is necessary: each connected shore of size m, boundary c and degree deficit j satisfies j<=6m+1-c/2 and j<=5m, singleton j=(14-c)/2, and requires at least max(0,(m(15-m)-c)/2-j) internal special paths. Check the two shores jointly, including the root's fixed deficit where applicable. For p=0, impossibility of a four-cut suffices by A139; for p>=1 we still prove the A82 compensated target.

For selected K-cuts, let N=Q+1 quotient atoms, M=Q+2+H omitted paths and k omitted special paths out of the s=p+q special paths. At least k specials cannot be internal to any quotient atom. Thus the total internal defect budget is at most u=2(J+s-k), not 2(J+s). In particular H>=max(0,(Pmin(t,N;4)-u)/2), and the K4 penalty uses Z>=max(0,(Pmin(t,N;8)-u)/2). Maximize the deterministic upper correction over feasible Q,H at each k. Any affine majorant A+zk (z>=0) on k=0,...,s yields expected correction at most A+z sum_special x_e, because every omitted event implies exclusion of the path from the tree. Choose the best majorant and keep the prior A82 bounds as alternatives. The strengthened scalar costs are those proved in the first A89 note, with the original root-two joint star credit retained.

At K4 the long-span increment over A82's full cap is beta=299/14640 at span two. In laminar cuts, for 2<=d<=Q, the increment is at least beta+(d-2)(2Q-1)/(3(Q^2+5Q-2)). This follows from R>=d^2/(5d-2), since the ratio (2d-1)/(3(d^2+5d-2)) decreases for d>=2. If L long chords, their total span S=3Q-M+L. At least max(0,L-k,3Q+9-2M-3L-k) ordinary unit paths are long or rich-short, and the total unit long excess span above two is at least max(0,3Q-M-L-k(Q-2)); the latter follows because at most k special long chords can each absorb Q-2 extra span. Minimize the resulting piecewise-linear bound over integer L subject to the proven count constraints; only endpoints and adjacent integers at breakpoints are needed. Without laminarity, L>=ceil((3Q-M)/(Q-1)) when Q>=2 is enough for the basic beta credit. The Q=2,M=4 case is the doubled triangle. These are the first run's bounds, independent of the stronger results below.

## 2. Sharp general span floor and rich-cut counting

Let H be the quotient multigraph of selected four-edge fundamental cuts, Q its tree (also write Q for the number of selected edges). Its minimum cut is at least four. If two tree cuts share y omitted chords, the intervening region has cut 8-2y, so y<=2. For a chord e spanning d selected cuts, delete e, contract off-path components, and shorten remaining metric paths to unit lengths. In the resulting chain of d+1 vertices, the cut-current Gram matrix G for the remaining paths has diagonal 3 and off-diagonal entries in {0,1}; it is positive definite because tree edges survive. Unit current solves G x=1 for the voltage-drop vector. By Cauchy-Schwarz,
   
    R_alt(e) >= 1^T G^-1 1 >= d^2/(1^T G 1) >= d/(d+2).

No laminarity is used. Sharpness: double each edge of a cycle of length d+1, select a spanning path, and delete one of the two closing edges. The remaining closing edge of resistance one is parallel to a path of resistance d/2; the effective resistance is d/(d+2). For d=1 use four parallel edges. More generally if rho is the number of nonconsecutive selected-cut pairs on this span which share a second chord, then 1^T G 1<=5d-2+2rho. The stronger tridiagonal bound of the first A89 note applies when rho=0 and the cuts are laminar.

Call a cut rich if it shares two omitted chords with another cut. Contracting the three regions of that pair of cuts gives the doubled triangle; every path crossing either cut has alternative resistance at least 1/2. Let L>=2 be the number of long omitted chords (span>=2), S their total span, R the number of rich cuts, and n3 the number of cuts crossed by three long chords. Then, **also without laminarity**,

    S <= Q+2L-3+R,       n3 <= 2L-4.

Root the tree. Order long chord paths by nondecreasing depth of their lowest common ancestor (LCA). Their overlap with preceding paths on each arm is a prefix. Every overlap position beyond the first on an arm belongs to two long paths sharing at least two cuts, hence is rich. A cut with three long paths can contribute an extra overlap at most once: the latest of its three paths must have its LCA at the parent of the cut (otherwise all three also cross the preceding tree edge), so its overlap position is the first on that arm. Each rich cut therefore contributes at most one extra. The second path uses at most two arms; if it overlaps on both, the two LCAs coincide and the two first edges are rich. Charge one of those first overlaps as an extra: no later path can charge it again, by the same triple-cut argument. Thus the first two paths contribute at most one ordinary overlap plus distinct rich extras, and subsequent paths at most two ordinary overlaps each plus distinct rich extras. The union has at most Q edges, giving the first inequality. Each triple-cut is created by a path after the second, and only on a first edge of one of its two arms, proving the second inequality.

A rich cut has two or three long chords. Each rich cut with two has one distinct short chord. Hence the number of rich-short ordinary unit chords is at least

    max(0, 3R-S-(k-kL), R-(2L-4)-(k-kL)),

where kL is the number of long special chords and k-kL the number of short specials. For L=2 we also have R>=S-Q if S-Q>=2, since their common segment of that length makes all its cuts rich. Use R>=max(0,2Q+3-M-L) in these inequalities. In laminar cuts additionally use S<=Q+4L-6.

## 3. Direct span and capped endpoint charges

Put tau=w0+e6=42/211, d4=e4-e6=4914/64355, W4=1/6. On an ordinary unit omission event at K4, the total K4 charge available *in addition* to all higher nested charges is at least

    c(1)=d4,
    c(d)=R_d/(1+R_d)-tau   (d>=2, laminar),
    c(d)=d/(2(d+1))-tau    (d>=2, general),

and every rich short has c(2)=85/633. These are charges against (w-w0)x of that ordinary unit path, since the total instantaneous charge on the omission event is bounded by w-w0 and its probability is at most x=1-w. No charge is collected twice. For fixed Q,M,k, sum of c over omitted units gives a direct bound W4 Q - sum c. Alternatively supplement a prior endpoint credit capped at C with increments max(0,c(d)-C) on each long or rich-short unit, for any d4<=C<=c(2).

For a second, enlarged endpoint cap choose g*=c(2)-d4=53/915. For two degree-four quotient atoms and Q>=3, their parallel multiplicity is at most two, and the standard three-node floor is >=1/3. Thus their full cap is c(2). A degree-six atom has at most four omitted incidences; at most two omitted incidences can be in a triple bundle with a degree-four atom (the triple contains a tree edge, and two triples would violate mincut four). On other high-low bundles its endpoint floor is >=3/10, so each loss relative to 1/3 is <=1/30. Assign high-high losses half to each endpoint, also <=g*/2<=1/30. A D=6 atom's assigned loss is <=loss6=2g*+1/15. For D>=8 the crude loss is <=g*(D-2). Write h=(D-4)/2. The latter is <=loss6*h-(h-2)/15, because 3g*<=loss6 and 2g*=loss6-1/15. Summing gives loss at most loss6*H-Z/15. Consequently the enlarged capped correction is

    (W4-c(2))*Q - 2*c(2) + (loss6-c(2))*H - Z/15 + c(2)*k
    - guaranteed span increment over c(2).

Take the minimum with the direct span bound and the old A82 capped bound supplemented by increments over d4+3/80. For Q=1 use W4-3d4+d4*k, and Q=2 use the direct span bound (M=4 is the doubled triangle).

### Exact relaxed minimization of increments

For L long paths, kL long specials, U=L-kL long units, S=3Q-M+L, unit span sum is at least su=max(2U,S-spmax), where spmax=kL*Q (also at most Q+4kL-6 for laminar kL>=2). Lower actual unit spans to reach su; all upper constraints below are preserved. In the general case the concave increasing charge c(d) on integer d>=2 has a minimum at the extreme distribution: as many Q as possible, at most one intermediate, the rest two. The laminar case additionally has the bound for every subfamily of j>=2 long paths: sum spans<=Q+4j-6, and the top two spans sum<=Q+2. Fix the largest span x and put C0=min(x,Q+2-x). The maximum possible top-j prefix sum, jointly for all j>=2, is

    min(x+(j-1)*C0, Q+4j-6, su-2(U-j)).

If su<=min(x+(U-1)*C0,Q+4U-6) and su>=x+2(U-1), this sequence with first prefix x has nonincreasing increments >=2: it is the lower envelope of three affine sequences with slopes C0,4,2, and the first increment after x is at most C0. The final prefix is su. It majorizes every feasible sorted span list with the same largest x. Concavity gives the minimum cost at that vector (integer transfers from a smaller to a larger coordinate can only decrease a concave sum). Minimize over x, L and kL, and include the certified rich-short unit increment. This is a relaxation of graph realization, so its minimum is a valid lower charge. The exact [span checker](../sims/metric14_span89.py) tests monotonicity and discrete concavity of the tridiagonal rational charge up to the finite cutoff 339; general c(d) is analytically concave. It also checks the stated nonpositive net-correction ranges (all-unit laminar Q<=19, all-unit general Q<=8), before any atom mass penalty. The laminar proof and general floors do not need a bounded order.

## 4. Expected two-shores and bounded small-shore packing

For K>=14, separate all selected cuts whose smaller shore has size two. Parent qbound sometimes includes these deterministically when K+u>=56; do not reuse that loose count if the following bound is better. A two-shore contains a unique internal tree edge. For an original unit internal edge with endpoint degrees b,c, special incidences k,k', and z internal special paths, its cut size is C=b+c-2-2z (4<=C<=K). Put L_b=(b+12)/(14b-1). Every crossing unit has leverage >=max(L_b,w0+e_C) at its endpoint. The internal unit has leverage >=(b+c-2)/(bc-1) by contracting all other vertices, including subdivision vertices of nonunits. The conditional transfer-current cut kernel after including the internal edge has eigenvalue one; its trace is at least

    mu=max(1,(b-k-1)*max(L_b,w0+e_C)
            +(c-k'-1)*max(L_c,w0+e_C)-1+(b+c-2)/(bc-1)).

Indeed conditioning on one edge loses trace at most 1 minus its leverage; this is the parent pair-probability argument. AM-GM on the other eigenvalues gives probability of exactly one cut crossing <=((C-mu)/(C-1))^(C-1). Maximize over admissible z. Write this probability bound as P(j,k,j',k') with j=(14-b)/2. P0 is its value at all four arguments zero (zero for K<26). Choose A,B>=0 such that, for every feasible endpoint type,

    P(j,k,j',k') <= P0 + (A*j+B*k)/(b-k) + (A*j'+B*k')/(c-k').

Sum over internal unit edges weighted by their inclusion probability. The total weighted unit inclusion is <=t-1; the incident sum at a vertex is <=b-k. Thus expected two-shore count is at most P0*(t-1)+A*J+2*B*s+s, the last s covering special internal tree edges. Any feasible coefficients give a valid bound; the code checks its finite candidate coefficients exactly. Take the minimum with the parent bound and t/2. When K<26, the distinct smaller two-shores are disjoint, and each requires j+j'+z >= (26-K)/2, so the count is also at most floor((J+s)/((26-K)/2)).

For any mcut in 2..7, remove all smaller shores of size <=mcut from the selected quotient tree. Every leaf shore of the remaining quotient has mass >=mcut+1, and also >=15-S(K+u) if no possible small mass >=mcut+1. Apply the parent's exact degree-two chain marking argument with this stronger leaf minimum. The other small shores of size 3..mcut can be counted jointly: root the original tree at a centroid, so smaller shores are rooted subtrees (choose the away orientation at equal halves). Distinct selected small shores are nested or disjoint, and the maximal proper child shores of a shore of mass m occupy at most m-1 vertices, leaving its top vertex. The additive vertex deficit tokens 14-b+number of special incidences sum to u=2(J+s). Every selected shore of mass m needs at least max(0,f(m)-K) tokens. A small rooted shore of size m and n selected subshores has minimum relaxed token requirement equal to the maximum of its root requirement and the minimum sum of disjoint child requirements. Enumerate these (m,minimum tokens,n) items recursively for m<=7, then pack disjoint maximal shores by integer knapsack with total mass <=t and tokens <=u. This joint count avoids giving every size its own independent defect budget. Add expected two-shores, bounded small shores and the marked-large quotient bound, then minimize over mcut and parent alternatives. No assumption of independence of cut events is used.

The [new checker](../sims/metric14_pair89.py) implements these bounds. The second stage reuses the successful first run's residual artifact; no need to redo the parent sweep. The higher-threshold bound is a rational expectation, not rounded down as if it were a deterministic integer. Dense p>=1 residuals can also reuse the parent's spectral reserve after subtracting at most p*E/16 for the withheld class credit. The second pinned stage [49230495635](https://github.com/FlareZ123/sniper/actions/runs/49230495635) succeeded on prepared commit `51982094f843e6bf8bb8cf94302fdca7bb983ac1`, using the prior 1,356-profile artifact. The relevant proof and checker blobs are identical in the subsequently published commit `83cf1024116e81251ebba425ad8a3af172264489`. It closes 1,301 profiles: 1,076 by the enlarged span/cap reserve, 216 by the separate pair/shore bounds, and 9 by the dense spectral reserve. Minimum positive scaled margins for the first two methods are 2,202 and 1,110, respectively (scale 10^7). Exactly 55 remain, 54 single-virtual and one unsplit degree-12 entrance, all with no original nonunit paths. The verified worst all-unit net correction for general Q<=8 is -24101/579195, and for laminar Q<=19 it is -267347917/7170627165.
