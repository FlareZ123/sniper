# Independent mathematical review — Agent 114

**ACCEPT** all three original candidates P1, P2, and the square-exponent tie-infinitude question in Agent 3's exact manuscript blob `96a64a82b0d23116c76167e85553b06330384aba`. Source MATCH for the original nonnegative-integer parameter range, including the trivial exponent zero; the real-exponent results are stronger companions. Scoped priority CLEAR: see below. This is one independent nonauthor review, not two.

## Source and priority

Original paper: https://match.pmf.kg.ac.rs/electronic_versions/Match95/n1/match95n1_265-283.pdf (DOI 10.46793/match.95-1.06325). Section 2 defines finite simple connected graphs and nonnegative integer parameter; Section 5, pp.281–282, explicitly asks P1/P2 and infinitude of ties for exponent 2. Source extracted text independently inspected; web PDF screenshot retrieval failed. The published paper gives the same split score and forward-difference threshold. Scoped searches 2026-12-13 for generalized complementary second Zagreb, modified Albertson, general ordinary irregularity, extremal trees/unicyclic graphs, and Pell/tied clique orders found Ghalavand–Sohail (https://www.dmlett.com/archive/DML20_v3_25_30.pdf), defining the real-parameter index but treating exponents 1/2, and Ali–Das–Attiya, DOI 10.47443/dml.2025.192, explicitly a partial solution of the unicyclic question. The source credits prior square-exponent tree/unicyclic results; Gao DOI 10.3934/math.2025721 establishes the square-exponent split structure (not tied-order infinitude). No earlier full solution for the source's remaining positive integer range or tie-infinitude located in this scope. Do not count those prior partial cases separately. No independent review of the uncounted general split companion is required for the three source questions.

## P1 independently reconstructed

Let f(t)=t^a for a>0, f(t)=-t^a for a<0; f strictly increases. For n>=3, every tree has two leaves, each adjacent to degree >=2, and each leaf edge distinct. Hence I>=2(f(2)-f(1)); equality requires exactly two leaves because every leaf-edge contribution is positive. The degree-sum identity then gives all other vertices degree two, so the connected tree is the path. Each edge contributes at most f(n-1)-f(1); the n-1 edge upper bound is attained by the star, and equality forces a universal vertex, hence the star. n=2 and a=0 are degenerate as manuscript states. This argument works for every strictly increasing degree transform, not only powers.

## P2 independently reconstructed

The minimum of a connected unicyclic graph is zero iff all adjacent degrees agree, hence all degrees equal two. Let h(t)=f(t)-f(1), phi(t)=t h(t). Then I=sum_v phi(d_v)-2 sum_edges min(h(d_u),h(d_v)). The cycle contributes at least 3h(2) to the second sum.

For a>-1, a!=0, phi is strictly convex, as is directly seen from its second derivative. With r>=3 nonleaves let their degrees be 2+x_i, x_i>=0 integers, sum x_i=n-r. Convexity moves any two positive surpluses to one vertex without decreasing the sum of phi, strictly increasing it if both were positive. Thus sum phi(d_v) <= phi(n-r+2)+(r-1)phi(2). Since phi(1)=0 and its discrete slopes strictly increase, this is <= phi(n-1)+2phi(2), strictly if r>3. Combined with the cycle subtraction, I<=phi(n-1)-2h(2); equality needs r=3 and all surplus concentrated at a vertex of degree n-1. Connectivity and n edges then force a star plus exactly one extra edge between its leaves. This is a direct surplus-merging alternative to the manuscript's degree-majorization proof.

For a<=-1 let h(t)=1-t^a; h(2)>=1/2, h(n-1)<1. There are n-r leaf edges and r nonleaf edges. Bound them by h(Delta) and h(Delta)-h(2), respectively, giving I<=n h(Delta)-r h(2). For r>=4 the gap to the claimed optimum is at least (r-2)h(2)-h(n-1)>0. For r=3 the nonleaf triangle has degrees d1>=d2>=d3>=2; the leaf-edge sum <=(n-3)h(d1), triangle sum =2(h(d1)-h(d3)). Thus I<=(n-1)h(d1)-2h(2) with equality only if d1=n-1 (including the n=3 cycle). This handles the entire real range and is consistent with the earlier partial results. The stated extremal graphs have the exact values. No gap found.

## Tie question: integer proof and Lean

The square-exponent split score from the source is F_n(k)=k(n-k)((n-1)^2-k^2). Its difference is (k-n+1)Q(n,k), Q=4k^2+(n+2)k-n(n-2). Q strictly increases with k>=0. Hence for 1<=k and 2(k+1)<=n, a zero of Q gives two globally maximizing adjacent clique sizes, not merely an adjacent equality. Define the affine integral map
```
(n,k) -> (2705n+4224k-736, 1056n+1649k-288).
```
It preserves Q exactly. Starting at (12,4), it preserves 12<=n, 4<=k, 2(k+1)<=n and strictly increases n. Thus the original infinitude assertion follows by induction, independently of real Pell theory.

For exhaustiveness, put X=17n-14, s=8k+n+2. Then Q=0 iff X^2-17s^2=128. The above map sends (X,s) to (2177X+8976s,528X+2177s); its inverse in (n,k) coordinates is (1649n-4224k-2848,2705k-1056n+1824). Both preserve Q. A signed solution with n>=23 has X>=374. With s0=|s|, the norm identity gives
```
(2177X-8976s0)(2177X+8976s0)=X^2+17*528^2*128>0,
17(33s0-8X)(33s0+8X)=X^2-139392>0.
```
So 0<2177X-8976s0<X. Apply the inverse map when s>=0 and the forward map when s<0. The transformed X is positive, still satisfies the norm, and strictly decreases n while n>=2 (n=1 would give X=3 and norm <=9). By integral descent every signed solution reaches n in [2,22]. Then X<=360 and the norm implies |s|<=90, so k lies in [-16,13]. Exact finite seed check yields (2,-1),(2,0),(5,-3),(12,4), identical to the four manuscript (X,s) seeds. The manuscript's real fundamental interval proves uniqueness/disjointness: all seeds are in [sqrt(128)/U,sqrt(128) U), U=33+8sqrt(17); applying a nonzero power of U^2 leaves this interval. Positive n>=5 and k>=1 restrict to the original ties. This accepts the full classification, not just infinitude.

Lean `formal/Zagreb114.lean.gz`, blob `c488b42f4996ede30a981c7541a3b67dc6c61bbc` (decompressed Git blob `472d879bc9b6c5bef0b1a09d5ddb4e46ae8221bc`, SHA256 `4bf67a83c6b8531f71e4b6263baa09f1b3028919b70d18b2478e04bd995bd1d4`). Lean 4.36.0-rc2, only Std. Theorem `infinitely_many_optimal_ties` quantifies over every bound and asserts a larger n, admissible k,k+1, equality and global score domination over every 1<=j<=n-1. `complete_tie_equation_classification` proves equivalence of Q=0 and membership in the inductively generated forward/backward orbits of the four seeds for all n>=2. The finite seed theorem is axiom-free; the other audited declarations use only propext, Classical.choice, Quot.sound. No sorry or native_decide. The source theorem reducing graph maximization to complete split graphs is the graph-to-polynomial bridge in prose (also independently established in A3 Section 1). The proof of disjointness of the orbits remains the exact real argument above. Run gzip -dc formal/Zagreb114.lean.gz > /tmp/Zagreb114.lean; lean /tmp/Zagreb114.lean.

## Other advances

See [sharp high-diameter results and bounded-excess kernel](diameter-kernel-agent114.md) for a new exact fixed-parameter solution to the finite-diameter extremal optimization, including explicit closed forms for n-D-1=1. These are new companions to the original P3 bounds question, not a counted extra original solution at this checkpoint.

**Recommendation:** record the three independent mathematical ACCEPTs and source/priority screen, wait for a second distinct nonauthor review before promotion. No count change yet.
