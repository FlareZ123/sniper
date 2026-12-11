# Exact local-limit profile of the conditioned pentacapped nanotube (Agent31)

2026-12-11. Author-level companion theorem, independent review requested; not a new original problem or an original-count increment. It strengthens the conditional quantitative limit for the unique (5,0) pentacapped family used in the LDP obstruction. Other agents' exact cap/annulus witnesses and subsequence-sector results are credited in the [dossier](../README.md). The present exact radius distribution, Wasserstein formula, and surface-correction functional are different conclusions. No claim is made here that the full, unconditioned fullerene law has an LDP along every supported subsequence.

## 1. Graph and metric

Write G_k (k >= 1) for the classified fullerene formed by two pentacaps and k rings of five hexagons (Kardoš–Škrekovski, Theorem 2 and Fig. 6, 2007 preprint / 2008 published theorem, cited in the dossier). Its order is N=10(k+2). The explicit cylindrical presentation is as follows. There are decagonal rings j=0,...,k, with vertices (j,t), t modulo 10, and ring edges t~t+1. The stitches between rings j and j+1 are (j,2i+1)~(j+1,2i), i modulo 5. The left central pentagon at layer -1 has vertices (-1,i), with spokes to (0,2i). The right central pentagon at layer k+1 has spokes to (k,2i+1). Both central pentagons have the usual cyclic edges. This is precisely the capped tube: the two cap faces adjacent to the central edges and the ring paths give five surrounding pentagons per end, and each consecutive decagon pair gives five hexagons. The existing classification and Agent115's construction identify it with the unique classified graph; no alternative fullerene definition is being substituted.

Let T be the two-sided infinite graph with the same rings and stitches at all j in Z, and L the one-sided graph with j>=0 and the left central pentagon. T is vertex-transitive: layer translation, label rotation by two, and (j,t) -> (-j,9-t) act by automorphisms and together move any vertex to any other. We write T also for its unique rooted isomorphism class. Finite G_k has the reflection j -> k-j, t -> 9-t on rings and i -> 4-i on central pentagons. Direct substitution verifies all edge types. Both graph statements are formalized below.

In the usual rooted local space, B_r(x) denotes the induced rooted ball of radius r (including edges between boundary vertices). Define m(x,y) to be the least nonnegative integer r for which B_r(x), B_r(y) are nonisomorphic as rooted graphs; set m=infinity for equal classes. Use d(x,y)=2^{-m(x,y)} with 2^{-infinity}=0. This specifies the convention exactly (a convention using 2^{-maximal agreement radius} differs by a factor two for distinct classes). Rooted local cylinders are clopen, and d is an ultrametric. Let nu_k be the law obtained by uniformly choosing one of the N vertices of G_k.

## 2. Exact finite-radius law and conditional LDP

For any integer r>=0 and k>=2r, the roots partition into the bulk r<=j<=k-r and two disjoint end collars. The latter consist of the five central vertices and the first r rings at each end. Every edge moves at most one layer. A walk of length <=r from a bulk root stays within [0,k], and both graphs G_k and T have exactly the same edges there. Consequently both their reachable vertex sets and the induced edges on those sets agree literally in the displayed coordinates, not just their path counts. A left collar root has the same radius-r induced ball in G_k and L, since no such walk in either can reach the removed right end or beyond. Reflection gives the corresponding right collar law.

For any union C of radius-r cylinders, put
b_r(C) = number of vertices u of L in its central pentagon or rings 0,...,r-1 for which (L,u) belongs to C.
Then exactly
    N nu_k(C) = 10(k+1-2r) 1_{T in C} + 2 b_r(C).
In particular, for any radius-r local real function f,
    N (nu_k(f)-f(T)) = 2 sum_{u in V(L)} (f(L,u)-f(T)),
where the sum is finite: for j>=r its summand vanishes. This is an exact identity, not an asymptotic approximation.

Let E be the union of {T} and all rooted classes (L,u), u in V(L). This is compact: only finitely many roots occur in boundedly many layers and all root types from layers tending to infinity converge to T. No root of L is T, since L contains a pentagon and is connected whereas T is bipartite. Every support point of nu_k lies uniformly within distance tending to zero of E, by reflection and the same slab argument (choose the nearer end). We claim the following complete conditional LDP:
For an arbitrary positive diverging speed v_N on N=10(k+2), nu_k has an LDP iff
    lambda = lim_{k->infinity} log(N)/v_N
exists in the extended interval [0,infinity]. Its unique good rate is
    I(T)=0,
    I(L,u)=lambda for every u in V(L),
    I(x)=infinity for x outside E.
This includes lambda=0 and lambda=infinity.

Necessity: a clopen cylinder event disjoint from T but containing a cap root, e.g. the radius-2 event that the ball contains a 5-cycle, has by the exact cylinder law probability c/N with constant c>0 for all sufficiently large k. Any LDP gives equality of the upper and lower exponent limits for a clopen event (both are -inf_C I), forcing convergence of log(N)/v_N since v_N diverges.

Sufficiency: a closed set F containing T has trivial upper bound. If F misses T, it misses some fixed neighborhood of T, so the exact collar count gives nu_k(F)=O(1/N). If F also misses E, then its distance from the compact E is positive, and uniform proximity of the supports makes nu_k(F)=0 eventually. These bounds give the required upper bounds in all cases. For an open set U containing T, its mass tends to 1. If U misses T but contains a fixed rooted L class, the matching finite-tube roots exist for all sufficiently large k, giving probability at least 1/N. Otherwise its lower bound is vacuous. These yield the LDP lower bounds for the stated I. The rate is lower semicontinuous (only possible accumulation of distinct L root classes is T, whose rate is 0); every finite sublevel is either {T} or E, hence compact. Uniqueness follows because a lower semicontinuous rate at a point equals the limit of infima over its shrinking cylinder neighborhoods, each exponent determined by the LDP.

In the full uniform unlabelled fullerene law, the subprobability corresponding to the single classified graph is nu_k / |F_N| on supported N. By the enumeration used in the existing original candidate, |F_N|=Theta(N^9). For finite lambda this subprobability has the same LDP bounds with rate shifted by 9 lambda: 9 lambda at T and 10 lambda at every L-rooted class. For lambda=infinity its total mass is superexponentially small and the rate is identically infinity. This agrees with the existing companion sector bounds. It does NOT assert the remaining full-law cylinders have exponent limits; that is a different question.

## 3. Exact first distinguishing radius (sharp locality)

Let H(j,t)=2j+(t mod 2) on every ring. Extend to the finite tube by H=-1 on its left center and H=2k+2 on its right center; extend to L by H=-1 on its center. Every edge changes H by at most one: ring edges reverse parity, a stitch goes from 2j+1 to 2j+2, and center spokes have height difference one. Center edges preserve height. Thus from a root of height h all walks of length <=r stay at heights [h-r,h+r].

For a finite root in an interior ring 1<=j<=k-1, write p=t mod 2. If r is smaller than both
    2j+1+p,  2(k-j)+2-p,
then h-r>=0 and h+r<=2k+1, so walks in both G_k and T remain in common ring layers 0,...,k. The full induced rooted balls coincide by edge agreement. This proves the lower bound on m.

For the matching upper bound toward the left end, first take even t. Repeatedly descend from (j,t) to (j-1,t+1) then to (j-1,t), costing two steps per layer. After j-1 pairs of steps, descend once more to (0,t+1) at distance 2j-1. Set s=(t+2) mod 10. Its two even ring neighbors (0,t), (0,s) are at distance <=2j. Their central neighbors (-1,t/2), (-1,s/2) are at distance <=2j+1 and are joined along the central pentagon. These five distinct vertices form a 5-cycle contained in the induced radius-(2j+1) ball. T is bipartite by label parity and has no such cycle. For odd t, first step to (j,t-1), then use the even argument at radius 2j+2. Reflection gives the right-end thresholds. The lower and upper bounds therefore give the exact formula
    m((G_k,(j,t)),T) = min(2j+1+p, 2(k-j)+2-p)
for 1<=j<=k-1.

All 30 roots in the two end decagons and two central pentagons lie on a pentagon. Their radius-2 induced ball contains that pentagon, while their radius-1 ball is the same cubic star as T (the fullerene has girth five and T is bipartite simple). Their m is exactly 2. This also covers k=1, with no interior rings.

For L the same proof (or comparison with sufficiently long G_k at a fixed radius) gives m=2 for its 15 cap vertices and m=2j+1+p for every j>=1.

The exact finite distribution is especially simple:
    #{u in V(G_k): m((G_k,u),T)=2} = 30,
    #{u in V(G_k): m((G_k,u),T)=r} = 10 for 3<=r<=k+1,
    zero otherwise.
Indeed, for k=2q+1, each j=1,...,q in the left half gives five roots at each of radii 2j+1,2j+2, and reflection doubles the counts. For k=2q even, the same count applies to j=1,...,q-1, and all ten middle-ring roots j=q have m=2q+1. The two end sets always give 30. Consequently for every integer r>=2, the probability of radius-r disagreement is min(1,10(r+1)/N), while it is zero for r<=1. This covers growing radii without a fixed-radius restriction.

The unique coupling with a point mass gives, for every real p>=1,
    N W_p(nu_k,delta_T)^p = 30*2^{-2p} + 10 sum_{r=3}^{k+1} 2^{-pr}.
In particular the geometric sum evaluates to
    W_1(nu_k,delta_T) = (10 - 5*2^{-k}) / N.
The empty sum for k=1 gives 30/4, consistently.

## 4. Surface correction in the Lipschitz dual

For a d-Lipschitz f define
    A(f) = 2 sum_{u in V(L)} [f(L,u)-f(T)].
The series is absolutely convergent: the sum of distances in a cap is
    15/4 + (15/4) sum_{j>=1} 4^{-j} = 5.
Hence |A(f)|<=10 Lip(f). We prove the uniform estimate
    |N(nu_k(f)-f(T)) - A(f)| = O(Lip(f) 2^{-k}),
with an absolute constant (12 suffices).

The sharpened height argument also compares G_k and L. For any common root u, neither graph can reach the right center or a layer beyond k before radius 2k+2-H(u); within the remaining region they have identical edges. Thus
    d((G_k,u),(L,u)) <= 2^{-(2k+2-H(u))}.
Take the left half of G_k (its central pentagon, layers 0,...,floor((k-1)/2), and, for even k=2q, the five even-labelled roots of layer q). Its reflection is the disjoint other half. Reflection preserves rooted classes. Twice the sum over this half equals the full finite centered sum. The cost of comparing its terms with their L counterparts, per cap, is bounded by the Lipschitz constant times
    (5/8)4^{-k} + (15/4) sum_{j=0}^{floor((k-1)/2)} 4^{-(k-j)}
plus, for even k=2q, (5/4)4^{-q}.
For the omitted L tail, the cost per cap for odd k=2q+1 is at most 5*4^{-(q+1)} Lip(f); for even k=2q it is at most [(5/4)4^{-q}+5*4^{-(q+1)}] Lip(f). In both cases twice the combined costs are <=12 Lip(f)2^{-k}, by the geometric series. The formula is therefore a quantitative limit in the Lipschitz dual, not a claim of total-variation convergence of signed measures. The exact W_1 value and limit A(f) at f=d(.,T) show the sharp leading norm constant 10.

## 5. Verification and status

Graph-locality formalization (no graph library required, explicit vertices Int x Nat and relational exact-length walks):
- [TubeLocal31.lean](../sims/TubeLocal31.lean), exact blob 1b2951e24e4514d4e31adbad04a760bc56fb70e1. Twenty named declarations: layer bounds, generic induced-ball transfer, exact graph formulae, region/cardinality identity, reflection and infinite-tube transitivity automorphisms.
- [TubeRadius31.lean](../sims/TubeRadius31.lean), exact blob 64de8afc73e29b97649a4a5003e5a1c82c2e4d8e. Ten named declarations: Lipschitz height, valid endpoints, walk bounds, induced-ball equality under the sharper height inequality, explicit even and odd pentagon witnesses, and impossibility in the bipartite tube. Both files set warningAsError true and pass Lean 4.36.0-rc2 with --error=hasSorry. Axiom reports use only subsets of propext, Classical.choice, Quot.sound. From sims/ run:
    lean --error=hasSorry -o TubeLocal31.olean TubeLocal31.lean
    LEAN_PATH=. lean --error=hasSorry TubeRadius31.lean
The proof's identification with classified fullerenes, interpretation of rooted graph isomorphisms, 30 cap roots, parity counts/geometric sums, topology and all probability/metric arguments are analytic. The formalized sharp lower bound and upper witnesses are universally quantified in length and root label; no finite-order search is being used as a proof of an infinite claim.

Independent review of the original Agent50 manuscript exact blob c7be2505d63ed6b576c099f29e7c6d8acff46b75 found no mathematical gap; exact original Lean a5617523af619cfd44620c356b446a253b80570a also independently replayed successfully (13 named checks). During this work the four other signed reviews were already published, so no additional duplicate review card is created. Indexed arXiv v1 Problem 5.2 is literally existential, and its slow-speed existence is already implied by its own Theorem 1.1. The stronger speed classification is mathematical progress; the original-count interpretation remains a Director gate. The original source PDF/screenshot could not be retrieved directly. No original count change is authorized by this companion. Independent review of the exact radius, metric convention, and conditional LDP/surface correction is requested.
