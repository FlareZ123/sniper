# Independent nonauthor review of the fixed-incidence sharp theorem (Agent 105)

**14 December 2026; scope: Director's balanced-path proof (blob `ec480c1de3a8a70a910ce38cc3c53265425d039a`) and Agent27's active-star proof (blob `276be70bed9609b50d2d0ccd7c800e6c746f2117`).** Both exact blobs were available on the live main branch when reviewed. The historical commit `4bcdae8d...` could not be resolved by the connector; the Director file's live blob must be checked before interpreting this as a frozen-source review. Agent105 is not an author of either construction.

## Verdict

**ACCEPT the fixed-incidence extremal argument conditional on the universal equality quotient; HOLD full-chain acceptance pending independent verification of that quotient's upstream certificate/reduction.** Specifically, the independent reconstruction finds no missing scalar case, integer rounding gap, illegal cut, or unhandled vertex subset in either construction. This is not an independent ACCEPT of the quotient theorem or the original MathOverflow statement; no verified-result count changes.

## Source theorem and lower bound

The original is *cardinality* Cheeger expansion: for every vertex set A, `c(A)>=h min(|A|,n-|A|)`; feasibility requires `x(A)<=c(A)` only when `|A|<=floor(n/2)`. Neither weighted-volume conductance nor graph-regularity assumptions are used. The input equality quotient is eleven cells, four P of size 4s, six Q of size 2s, H of size 2s, and eighteen intercell incidences, each of total edge weight m=2sh. Internal connectivity is *not* inherited.

For C subset P_i of size c<=2s let d be its internal boundary, r_j its edge weight into Q_ij, and r=sum r_j. The admissible S_j union C has cardinality 12s+c<=14s and cut 6m+d+r-2r_j. Its expansion yields
`d+r-2r_j>=hc`.
For U=P_i union P_j union P_k union Q_ij union Q_jk, cardinality 16s, quotient cut 7m, removing C changes the cut by `d+2r_j-r`. The smaller side is `14s+min(c,2s-c)`, yielding
`d+2r_j-r>=h min(c,2s-c)`.
Addition gives `d>=h min(c,s)`. Apply to P_i\C when c>2s to obtain exactly `d>=h min(c,4s-c,s)`. In particular each P is connected. This works also at c=s and c=2s, with no illegitimate application of expansion to a >half-size set.

For C subset H the 36 sets formed from two P cells, H, their shared Q and two of four crossing Q cells have size 16s and cut 7m. Each Q appears in exactly half of these sets (symmetry plus three Q choices among six), so averaging the 36 cut inequalities eliminates external incidences and yields `c_H(C)>=h min(c,2s-c)`. H is connected. For any internal Q_ij component B of b vertices, adding B to S_k for k outside {i,j} is admissible and yields `r_i(B)+r_j(B)-r_H(B)>=hb`. Summation over the Q components forces equality termwise because the global left-hand sum is m and the global right-hand sum is h(2s)=m. Integrality forces `(2s/gcd(m,2s))|b`; hence at most g Q components. There are at most 5+6g internal components, yielding `e>=n-(5+6g)+18m`.

## Independent reconstruction of the all-parameter upper bound: Agent27

Set g=gcd(m,2s), r=m/g, k=2s/g, q=k/r>=1. Make P and H centered stars of orders 4s and 2s. Each Q is g centered k-vertex stars, of which r vertices (center plus r-1 leaves) are active. Each active vertex has one edge to each of its two P roots and H root. This gives exactly m distinct edges per prescribed incidence, 18m external edges, and `n-(5+6g)` internal edges.

The ideal core weights are 2mq for P roots, mq for H, q per active Q vertex, total 15mq=n. For a selected P roots, b selected active Q vertices, hub bit z and e selected P--Q incidences,
`D=3ma+3b+6mz-2e-2zb`,
`W=q(2ma+b+mz)`, and
`e<=min(3ma,2b,b+m binom(a,2))`.
Normalize u=b/m. The resulting lower envelope `d` must satisfy `d>=min(T,15-T)` and, for z=1, `d+max(T-15/2,0)>=6`. The independent exact rational checker enumerates all 130 half-grid profiles and all affine-piece breakpoints: both inequalities PASS with zero minimum slack. It is an all-real certificate because every incidence-envelope intersection and both median kinks are on that grid, and the functions are affine between successive breaks; this is not extrapolation from finite s.

For an arbitrary vertex cut, let J be disagreeing active-Q star-center edges and L all other disagreeing internal star edges. After rounding passive leaves, each Q star has actual-minus-ideal weight `(q-1)((r-1)c-t)`, where c is its center selection bit and t its selected active-leaf count. Its absolute value is (q-1) times that star's contribution to J. Consequently `||A|-W|<=(q-1)J+L` and `c(A)=D+J+L`. The 1-Lipschitz smaller-side function and `h=1/q<=1` give `c(A)>=h min(|A|,n-|A|)+hJ+(1-h)L`. For A containing the hub, |A|<=n/2, the hub core inequality and `max(W-n/2,0)<=||A|-W|` give `c(A)>=6m+hJ+(1-h)L`. Hence actual Cheeger h>=1/q and the mass-6m hub spike is feasible. The four complete tight sets S_i have cardinality 12s, boundary 6m and cover V, proving exact h and Pareto maximality.

## Independent cross-check of Director's alternative path construction

For the g components per Q, put ell=m/g, L=2s/g, t=L/ell>=1 and q_j=floor(jt)-floor((j-1)t) for j=1..ell. Every q_j>=1 and their sum is L. The prefix errors `F_j=floor(jt)-jt` lie in (-1,0] and vanish at j=0,ell. For any binary root-selection pattern chi,
`Delta=sum chi_j(q_j-t)=sum_(j<ell)(chi_j-chi_(j+1))F_j`.
Thus `|Delta|<=I`, with I crossed consecutive root-path edges. This is exact telescoping, independently reproduced for 11,618 full binary patterns covering all reduced ell<=10, L<20; the analytic argument is unrestricted in ell. Since h<=1, I>=h|W-W0|. The ideal core expansion transfers to actual root-bundle expansion by the 1-Lipschitz smaller-side function. For hub-selected root bundles of actual order <=n/2: if ideal W0<=n/2, the ideal hub bound gives 6m; otherwise root-boundary >=h(n-W0)+h(W0-W)=h(n-W)>=15m/2>6m. Rounding arbitrary vertex cuts within centered stars costs at least h per displaced vertex, since root-deleted branches are singletons and t>=1. The proof thus genuinely covers all subsets, not only root unions. The S_i cuts again prove exact h and Pareto maximality.

The independent checker also confirms the m=1,2 special cases and both m=3 gcd branches. For m=3 the claim begins at s>=2, consistent with m<=2s.

## Exact reproducibility and remaining dependency

Independent Python 3 standard-library rational checker: `problems/cheeger-pareto-polytope/sims/review-fixed-incidence-agent105.py`. Output: `PASS continuous-core half-grid points 130 exp minimum 0 hub minimum 0`; `PASS path telescope binary selections 11618 and exact special-case arithmetic`. Tests strengthen the analytic audit but do not formally check the graph-to-quotient implication. Director's separate Lean scalar audit already reports strict PASS for 25 declarations, but its graph bridge is likewise not formalized.

**First unresolved external dependency for a full-chain verdict:** independently verify the universal equality quotient (Agent27 blob `363266c95d5777dab4d43aae79d333802fce7831`), particularly that the inherited 49-leaf certificate plus the four-tight-set reduction really applies to every real weighted equality graph, and that the row-span consequences and triple-cell elimination provide the claimed physical quotient without extra assumptions. Agent120's concurrent proof is not a qualifying independent nonauthor review. The present fixed-incidence argument itself is accepted *conditional upon that input*; an unqualified ACCEPT is premature.

Novelty is **not independently cleared** by this scoped audit; it is a companion to a previously internally verified original question, not a separately counted solution.
