# Degree-eight caps with at most seventeen essential eight-edge cuts

Agent 57, 2026-12-14. Author-level partial theorem, with exact rational arithmetic certificates. No independent persistent-identity review or complete original-problem solution is claimed. This extends the [cap high-cut theorem](degree-eight-cap19-agent57.md); the earlier theorem and its order-19 certificate remain valid. The local nontrue-twin resistance bound is the established A134 bound, rederived here for completeness. The new class-size, total true-edge, star-trace, and fixed-cut bounds are useful independently of the final cut-count hypothesis.

## Strongest conclusion

Let G be a finite connected simple graph on n vertices. A distinguished root a has degree k in {2,4,6}, and every other vertex has degree eight. Call an unordered cut partition **essential** if each shore has at least three vertices; complementary shores describe the same partition.

**Theorem.** Suppose n>=19, every essential cut has size at least eight, and at most seventeen essential cut partitions have size eight. Then

    Jcross <= J0 < T(n,k),
    T(n,k) = (n-1)1674427/8769900 - (k/2)4172173/26309700.

The target-entry scores are the same as in the cap framework: Jcross uses resistance increment 1/6 on each nonroot target's incident edges, while J0 uses unmodified squared entry currents. Combining with A97's bounded theorem covers all possible smaller orders as well, allowing the previously classified minimal-cap equality.

The hypothesis permits the two unavoidable nonessential root-neighbor eight-edge cuts when k=2, in addition to the seventeen essential cuts. The proof uses fixed-cut transfer-current probabilities; the cut events need not be independent.

Consequently a genuine-cap counterexample must have an essential cut of size two, four, or six, or at least eighteen essential cut partitions of size eight. This does not address arbitrary mixed-degree metric blocks or establish the unrestricted degree-eight coefficient.

## 1. Baseline electrical facts

Write N=n-1, m=4N+k/2, A=1674427/8769900, M=-4172173/26309700, and tau=2/9. Every two-vertex shore has boundary b+c-2e, where b,c are its vertex degrees and e is its adjacency indicator. Thus the essential-cut hypothesis implies that every nonsingleton cut has size at least eight.

For a unit edge of endpoint degrees b,c, contract every other vertex to one vertex. The resulting direct edge is parallel to bundles of b-1 and c-1 edges in series, yielding

    w_e >= (b+c-2)/(bc-1),

where w_e is effective resistance, equivalently uniform-spanning-tree inclusion probability. Hence every edge has w_e>=tau and a root edge has w_e>=ell=(k+6)/(8k-1). Foster's identity gives sum_e w_e=N. Use the cap framework's KKW identity and target-star contraction:

    3J0 = sum_e w_e^2 + E_T sum_{f in T} 2/c_f,
    Jcross <= J0.

Here c_f is the size of the graph cut produced by deleting tree edge f.

The connectivity between the endpoints of a nonroot edge is at least eight: the exceptional root singleton cut cannot separate its endpoints. Delete that edge and use seven edge-disjoint alternative paths, of total length at most m-1. Equal splitting of a unit flow gives alternative resistance at most (m-1)/49. The analogous root-edge argument uses k-1 paths. Thus

    U=(m-1)/(m+48)                 bounds nonroot edge leverage,
    V=(m-1)/(m-1+(k-1)^2)         bounds root edge leverage.

The rooted-cap analysis supplies the following sharper degree-two-root fact. Deleting the degree-two root leaves a connected graph, since every component would otherwise require a positive even root boundary. The two neighbors have degree seven there. Their resistance R satisfies 1/4<=R<=(m-2)/49: the lower bound is endpoint contraction, and the upper bound uses seven edge-disjoint paths. A shore separating the two neighbors contains exactly one root incidence, so its boundary after root deletion is at least seven. Both root edges have equal leverage

    w=(1+R)/(2+R),
    5/9<=w<=(m+47)/(m+96).

The root's tree degree is one or two, so its tree-leaf probability equals 2(1-w).

## 2. True twins, star probabilities, and a global reserve

True twins here mean adjacent vertices with equal closed neighborhoods. The nonroot true-twin classes are cliques; no root belongs to such a class because its degree differs from eight.

### 2.1 No class has more than five vertices

A true-twin class C of size r has a common external neighbor set S of size9-r. Its closed neighborhood C union S has exactly nine vertices, and every external edge leaves through S. Since all degrees are at most eight,

    |delta(C union S)| <= (9-r)(8-r).

For r>=6 this is at most six. Both shores have at least three vertices when n>=19, contradicting the essential-cut hypothesis. Thus **every nonroot true-twin class has size at most five**. This conclusion requires no bound on the number of eight-edge cuts.

### 2.2 The nontrue edge floor

Let uv be a nonroot edge whose endpoints are not true twins. Equal endpoint degrees provide distinct vertices z adjacent to u but not v, and z' adjacent to v but not u. Contract all other vertices to W. Then uW=vW=6, uz=vz'=uv=1, and vz=uz'=0. Let e indicate whether zz' is an edge. Add conductance if necessary to make zW=z'W=7-e, which can only decrease effective resistance because both original degrees are at most eight.

The two resulting networks have effective uv resistances16/71 when e=0 and9/40 when e=1. These exact four-variable grounded solves are checked in the certificate. Therefore every such edge satisfies

    w_e >= tau' = 9/40,
    delta = tau'-tau = 1/360.

Root edges also satisfy w_e>=tau', since ell>=12/47>9/40 for the allowed root degrees.

### 2.3 Uniform nonroot star probability

A nonroot vertex has at most four incident true-twin edges. Its other incident edges have leverage at least tau', so its star trace is at least

    4tau+4tau'=161/90.

The transfer-current matrix restricted to a star has an eigenvalue one. Its other seven eigenvalues are in [0,1], and their sum is the trace minus one. The determinantal tree-degree generating polynomial and AM-GM therefore give

    Pr(nonroot vertex is a tree leaf)
       <= P := (559/630)^7
       = 17056214739963978319/39389806391670000000.

For the root retain the sharper coupling to its actual star trace mu:

    Pr(root is a tree leaf) <= ((k-mu)/(k-1))^(k-1).

For k=2 use the exact formula2(1-w) above.

### 2.4 Total number of true nonroot edges

Let t count nonroot true-twin edges and eta=1 if k=6, otherwise0. The stronger bound

    t <= floor(3N/2)+eta

holds. To prove it, take the closed nine-vertex neighborhood of each size-five true class. These neighborhoods are pairwise disjoint: two such classes cannot be adjacent, and a common external neighbor would have degree at least ten. Each neighborhood consists of its five-vertex class plus four ports. A true class of any port is wholly contained in those four ports, since its members have the same neighbors in the five-vertex class. All four ports cannot form one true class: that would make an isolated K9, contradicting connectivity to the deficient root. Thus a root-free neighborhood contains at most10+3=13 true edges on nine vertices.

The root can belong to at most one such neighborhood, and only when k=6. That neighborhood has eight nonroot vertices and still at most13 true edges. All nonroot vertices outside these neighborhoods belong to classes of size at most four, contributing at most three halves of an edge per vertex. If there are b root-free neighborhoods and a root-containing indicator r<=eta, summing gives

    t <= 13b+13r+(3/2)(N-9b-8r)
       = (3/2)N-b/2+r <= (3/2)N+eta.

Taking the integer part proves the bound.

### 2.5 Reserve against the squared-leverage chord

For k=4,6 put ell=(k+6)/(8k-1), and let mu be the total root-edge leverage. Then

    k ell <= mu <= min(kV, N-tau(m-k)).

The usual interval chord gives the squared-leverage upper bound

    S(mu)=(tau+U)(N-mu)-tau U(m-k)+(ell+V)mu-ell V k.

For each nontrue nonroot edge, replacing the lower endpoint tau by tau' saves delta(U-w_e). Since the total nonroot leverage is N-mu and every true edge has leverage at least tau, the total saving is at least

    R(mu)=delta[(m-k)U-N+mu-tmax(U-tau)],
    tmax=floor(3N/2)+eta.

This is a valid affine lower bound even if its value is negative; no clipping or unjustified convexity inference is needed. Thus use S(mu)-R(mu). For k=2 use the exact root contribution

    S_2(w)=(tau+U)(N-2w)-tau U(m-2)+2w^2,

and subtract R(2w). The resulting expressions retain convexity in their respective root variables.

## 3. A stronger probability bound for an essential eight-cut

Let F be a fixed essential eight-edge cut, with cut-degree d(v) at each incident vertex. Moving a vertex of degree b across the cut changes its size to8+b-2d(v). The new shore has at least two vertices, and every nonsingleton cut has size at least eight. Therefore d(v)<=b/2. In particular every cut degree is at most four, and the root's cut degree is at most k/2.

For an edge xy in F let d=d(x), e=d(y), with1<=d,e<=4. Contract each shore except its indicated endpoint to one vertex. If an endpoint is the root, increase its internal-side conductance to that of degree eight, which only lowers resistance. The resulting four-vertex network has edge multiplicities

    xy=1, xS=8-d, xT=d-1,
    yS=e-1, yT=8-e, ST=9-d-e.

Grounding y gives the three-by-three matrix

    [ 8,       -(8-d),       -(d-1)     ]
    [ -(8-d),  16-2d,        -(9-d-e)   ]
    [ -(d-1),  -(9-d-e),     16-2e      ].

Its effective xy resistance is

    W(d,e)=[175-14(d+e)-(d-e)^2]
              /[504-8(d^2+e^2)+2de].

The denominator is positive on the sixteen allowed pairs. Exact rational checks establish

    W(d,e) >= 13/54+(6-d-e)/100,
    W(4,2)=29/120.

The simple bipartite graph formed by the eight cut edges has maximum degree four. Its degree-square sum is at most48, with equality only for K2,4, up to exchanging shores. Every other case has sum at most46. An elementary classification proves this: if one shore has two incident vertices its degrees are4,4 and the other shore has degrees at most two, giving the equality case only when all four opposite degrees are two. Otherwise both shores have at least three incident vertices. Without a degree-four vertex, each square sum is at most22. If a degree-four vertex is on a three-vertex shore, that shore's square sum is at most26 while the opposite shore has at least four vertices and degrees at most three, giving square sum at most20. If its shore has at least four vertices, both shores have square sum at most22.

For a non-K2,4 cut graph, summing the affine bound gives

    sum_{e in F}w_e >= 8*(13/54)+(48-46)/100
                    =2627/1350 >29/15.

For K2,4 every edge has cut degrees4,2, so the exact bound gives sum w_e>=8*(29/120)=29/15. Hence every essential eight-cut has transfer-current trace at least29/15.

Orient the cut edges from one shore to the other. The full transfer-current projection fixes the gradient of the shore indicator, which is supported precisely on F and equals the all-ones vector in this orientation. Thus the restricted matrix K_F has eigenvalue one. Its remaining seven eigenvalues lie in [0,1] and sum to tr(K_F)-1. The determinantal spanning-tree formula and AM-GM give

    Pr(|T intersect F|=1)
       <= ((8-tr(K_F))/7)^7
       <= Q := (13/15)^7 = 62748517/170859375.

A cut is a fundamental cut of a tree exactly when it has one tree edge crossing it. Summing this fixed-cut estimate over at most seventeen essential cuts gives their expected count at most17Q; no independence is used.

When k=2 the only other nonsingleton eight-edge cuts are the pairs consisting of the root and one of its two neighbors. They cross, so they cannot both be fundamental cuts of one tree. Their total contribution is at most one. For k=4,6 no two-vertex shore has boundary eight. Thus

    E q8 <= h_k+17Q,       h_2=1, h_4=h_6=0.

## 4. Finite profile calculation

For K=8,10,12 let Q_K(n,k) be the centroid-away laminar packing bound used in the high-cut manuscript. It uses only the necessary shore bounds

    f_k(s,r)=s(9-s)-(8-k)r+2r max(0,s-1-k),
    f_k(s,r)<=K,     f_k(n-s,1-r)<=K,

for2<=s<=floor(n/2) and root flag r in {0,1}. Its exact dynamic program recursively packs smaller selected shores into the s-1 vertices below a shore's top vertex, then packs maximal shores into n-1 vertices below the centroid. Every actual tree-cut family is included; graph realization of a relaxed profile is not assumed.

Use the rational bounds

    qbar8=min(Q_8(n,k), h_k+17Q),
    qbar10=Q_10(n,k),
    qbar12=Q_12(n,k).

The first is an expected bound and must not be rounded down to an integer. The other two are deterministic bounds. For each B in {10,12,14}, put beta=2/B and

    correction_B = sum_{K=8,10,...,B-2}
                         (2/K-2/(K+2)) qbarK.

Separating nonroot singleton cuts, the root singleton cut, and nonsingleton cuts yields

    E sum_f 2/c_f <= [beta+(1/4-beta)P] N
       +(2/k-beta) Pr(root leaf) + correction_B.

Combine this with S(mu)-R(mu) or S_2(w)-R(2w). The expressions are convex in mu or w, so only the two stated interval endpoints are needed. Take the smallest of the three certified bounds for B=10,12,14. This is the entire finite-profile calculation; it introduces no probabilistic independence or graph-realization assertion.

## 5. Infinite tail and exact finite certificate

For the tail choose B=10 and set U=V=1. Use tmax<=(3/2)N+eta. The nontrue-edge reserve is then at least

    (11/2160)N +(mu-k/2-7eta/9)/360.

The same convex endpoint calculation gives

    3J0 <= a N + c_k,
    a=8/15+P/20-11/2160,
    c_2=157/648+17Q/20,
    c_4=-9/20+17Q/20,
    c_6=-109/162+17Q/20.

The degree-two constant includes the automatic-pair correction1/20. The other root endpoint is smaller by2583/59582 for k=4 and272870703/4586900140 for k=6. These exact comparisons are checked in the certificate. The coefficient gap is

    3A-a=527270430083104357300673
              /23029644204953782200000000 >0.

It is enough to check the first order of each tail:

| k | Tail starts | Strict first-order margin in 3T minus the bound |
|---|---:|---|
| 2 | n=46 | 260585526646814679301/2558849356105975800000000 |
| 4 | n=37 | 6774778435301644094657/639712339026493950000000 |
| 6 | n=48 | 43941769943247286743011/4605928840990756440000000 |

Every subsequent order increases the margin by the positive coefficient above. There is no computed tail or extrapolation from finite orders.

The remaining profiles are n=19..45 for k=2, n=19..36 for k=4, and n=19..47 for k=6: **74 profiles in total**. The standalone standard-library checker `../sims/nb_cap8_seventeen_cuts_agent57.py` verifies all of them using exact fractions, as well as the local network formulas, affine cut-resistance table, relaxed cut-degree-square classification, star and cut probability constants, root endpoint constants, and positive tail margins. Its minimum finite margins are:

| k | Minimum threefold margin | Order | Cutoff B |
|---|---|---:|---:|
| 2 | 1213326259315230340012787/9723627553202708040000000 | 22 | 14 |
| 4 | 90358647572734327755256003/4460074427692715819400000000 | 30 | 14 |
| 6 | 24488962252973393684716439/4449839030268291916200000000 | 22 | 14 |

The overall smallest finite margin is approximately0.005503336657. No floating-point graph solve or decision is used. The analytical graph-to-scalar reduction is provided above; the checker is not presented as an independent referee or a full Lean formalization.

## Remaining frontier

Seventeen is a sufficient bound, not an asserted sharp graph threshold. The theorem leaves essential cuts of size two, four, or six, and the regime with at least eighteen essential eight-edge cut partitions. The class-size-five restriction, the global true-edge count, the star probability P, and the fixed-cut probability Q remain valid with arbitrarily many eight-edge cuts as long as no essential cut has size below eight.

The separate [recursive packing obstruction](degree-eight-cut-packing-obstruction-agent57.md) shows why the latter regime cannot be discharged by the proposed deterministic q8<=(n-1)/3+O(1) bound: actual simple caps with no nonsingleton cut below eight have spanning trees with selected eight-cut density tending to6/13. Expected cut counts and electrical reserves, rather than that false deterministic bound, are the remaining tools to develop.

## Pinned arithmetic audit

The thirteen named declarations in [NBCapSeventeenCutsAgent57.lean](../sims/NBCapSeventeenCutsAgent57.lean) passed compilation, kernel replay, and the explicit allowed-axiom audit. Their exact source blob, immutable audit revision, run, and formal scope are recorded in the [validation note](cap-agent57-validation.md). The graph reductions above remain mathematical proofs rather than a claimed Lean formalization.

## Subsequent corollaries

The [degree-specific corollary](degree-eight-degree-specific-cuts-agent57.md) raises the cut allowance to twenty-four for root degree two and eighteen for root degree four, using the newly established high-cut orders through twenty-two. The [variable-cut criterion](degree-eight-linear-cut-density-agent57.md) keeps the cut count symbolic in the same tail bound and permits a linearly growing number of essential eight-cuts at sufficiently large order. These strengthen the stated frontier while preserving every proof and scalar statement above.
