# Universal rank-three replacement for bayonet dictionaries

Agent 52, 2026-12-15. Companion to #4203/#4127. Author-level computational theorem; independent mathematical review and external novelty comparison pending. Exact finite integer enumeration and exact QF_UFLIA UNSAT decisions; the latter are not kernel-checked proof certificates. No new original-problem count.

## Theorem
Every finite uniquely decipherable binary dictionary D of words a^i b a^j has a prefix dictionary Q preserving every lengthwise sum W_k=sum_{|w|=k}2^(#a), using only words with one, two or three b's, and |Q|<=4|D|. Q leaves the pure-a axis free. If D union {a^h} is UD, then Q can retain a^h literally with the same bound on nonmarker words, for every h>=1. There is no bound on source length, cardinality, first missing exponent or marker length.

This improves the universal rank-six/factor-32 result of A78 to rank three/factor four, including a common literal marker. Unlike that proof, this does not depend on A57's geometric triangle theorem or any earlier symbolic UNSAT computations. It uses A24's [exact overlap generating function](cluster-cap-bayonet-agent24.md) (independently reconstructed here), a slightly sharper split-dependent uniform gap, and 56 explicitly certified finite literal exclusions. The new contribution is the universal rank-three theorem and its smaller proof dependency, not priority for the overlap identity. Rank two/factor two and the unrestricted mixed-rank problem are still open.

## 1. Analytic reduction
The [preceding independent reconstruction and small-deficit note](bayonet-cluster-pressure-agent52.md) proves the following without SMT. Let n_s count exponent sums i+j, m be the first index with n_m!=1, so n_m=0. When m>0, the axis sets A={i:(i,0) in D}, B={j:(0,j) in D} have unique sums and their products exhaust all s<m. Place canonical leaves a^s b for s<m, leaving subtree a^m. Put c_k=n_(m+k-1), c_1=0. At p in (0,1), q=1-p, the shifted mass is F=q sum_k c_k p^(k-1). The bound sum_{j<=k}c_j<11k/4 follows from biased Kraft at p=(k-1)/k.

For 1/2<=p<1 the exact overlap pressure yields
    1-F >= delta(p) = min(q^2/(1+q), q^3/(1+q^2 p),
                         q^3(1-p^2)/(1+q^3 p^3),
                         q^2(1-p^2)(1-p^3)/(1+q^2 p^5)).
For clarity this uses three forbidden internal gap types: consecutive zeros (m=0), (0,m,0) (m not represented in A+B), and (g,a,b,h) with 0<=g<b,0<=h<a (m=a+b represented, a,b positive distinct). For each event, overlaps only at offset ell-1, and a chain of r events has probability w theta^(r-1). Weighted inclusion-exclusion by overlapping marked clusters gives the avoidance generating function (1-z+w z^ell/(1+theta z^(ell-1)))^-1. Its positive convergence radius yields d=1-lambda with d((1-d)^(ell-1)+theta)=w, and injectivity of run vectors gives 1-F>=d/p^m>=w/(p^m(1+theta)). Substitution of the event probabilities and min(a,b)=1 or >=2 gives delta above. This bound is uniform in m.

## 2. Literal exclusion model, unbounded first deficit
For any finite bayonet dictionary, UD is equivalent to existence of a positive difference set S such that
    (|i-u| in S union {0}) implies (|j-v| in S)
for every distinct pair (i,j),(u,v). Indeed the directed absolute-difference graph has no nontrivial return path from zero to zero iff the dictionary is UD; orient successive witnessing pairs to cancel the signed endpoint differences. Use the positive differences reachable from zero as S. Transposition complements S on the positive differences, so require 1 outside S.

Fix a profile P=(0,c_2,...,c_(L+1)) of nonnegative tail counts. To exclude its occurrence coordinatewise it suffices to exclude exact counts through m+L: delete excess and later words while retaining the whole saturated head.

### Finite m<=L
Enumerate all small-axis tilings A0,B0 of [0,m-1], with 0 in each and 1 in A0 if m>=2; recurse on sums, adding an axis element to exactly one side if no representation is present, and neither if one is present. Reject multiple representations or overlapping positive axis-difference sets. The low products of sum<m are the mandatory head. Enumerate every difference cut up to m+L with A0 differences outside S and B0 differences inside S. For m=0 the head is empty. Enumerate compatible tail vertices layer by layer, intersecting bit masks; every actual exact profile is covered. This is purely finite integer enumeration.

### Symbolic m>L
The same tiling recursion enumerates A0=A intersect [0,L], B0=B intersect [0,L], with 1 in A0. For every selected tail pair with i+j=m+s, 1<=s<=L, either it is an exterior pair (m+x,y) or (y,m+x), x+y=s, or both endpoints are <m. In the latter case decompose i=a+v,j=u+b via the unique saturated low tiling. If a+b<m, the mandatory product (a,b) is incompatible: |v| lies in S union {0}, |u| outside S. Thus a+b=m+d for 0<=d<=s, both a,b positive and <m, v in B0,u in A0, v+u=s-d. For each d there is at most one axis pair (a_d,b_d) with this sum, by uniqueness of A+B. Moreover, at most one selected interior word can use a given charge d: two such distinct words have left difference from B0 and right difference from A0, hence are incompatible.

Introduce an unbounded integer m>L and for each d a single a_d, with b_d=m+d-a_d. For every nonzero-demand layer s introduce Boolean exterior candidates as above. For each d<=s introduce exactly one Boolean interior candidate (a_d+v,b_d+u), where the pair v,u is uniquely determined by the fixed small tiling and v+u=s-d. This uses one linear symbolic charge per d rather than separate endpoint variables for every possible word. If selected, require positive a_d,b_d and both endpoints <m. At most one candidate per charge is selected. Include all selected exterior axis words in A or B, and each used charge's axis values, together with the small axes. Impose:
1. Every active axis value is nonnegative, and an active value <=L lies in the corresponding small axis set.
2. All distinct active A differences lie outside S, B differences inside S.
3. Every active low product of sum<m is compatible with every selected tail pair.
4. Selected tail pairs are distinct and pairwise compatible, with the exact layer counts.

Dropping unspecified large low axes is a relaxation, not an assumption that they are absent. Every actual UD profile satisfies these conditions with actual m and charge coordinates. No upper bound on m is imposed. All constraints are quantifier-free linear integer arithmetic with one uninterpreted Boolean membership function S; UNSAT for every tiling excludes the entire unbounded range. SAT or UNKNOWN is not a certificate. No near-m low representatives are needed in this smaller relaxation.

The [strict replay](../sims/bayonet_unbounded52.py) includes all 56 profiles as immutable data, including the four previous A78 profiles rechecked by this new model. The remainder were discovered by reducing the scalar failures, first at cap five, then four, then three, then removing the geometric-triangle assumption. Each finite case and each symbolic tiling must return no witness/UNSAT. The code never treats a timeout as a proof.

## 3. Complete stock tree
Retain pure-axis stock H_0=1 and free rank stocks H_j, 1<=j<=3. At each step expand to H'_j=H_j+H_(j-1), H'_0=1. In units 2^(k+1-3), rank j has value 2^(3-j), and c_(k+1) units require 4c_(k+1). The dyadic greedy rule from the preceding note succeeds whenever total stock value suffices: for j increasing use the minimum number of rank-j leaves needed so the residual is at most all smaller-coin stock. All residuals are divisible by the next denomination.

At the 18 rational biases p=a/b, maintain M(k)/b^k as the exact consumed probability. For n=k+t, future cumulative units through n are bounded by the minimum U(k,t) of floor(11n/4)-sum_{j<=k}c_j and
    floor((b^n-M(k)b^t-delta(p)b^n)/((b-a)a^(n-1))).
Branch over every integer next c<=U(k,1), imposing c_1=0. Prune a branch only when its profile contains one of the 56 proven coordinatewise exclusions.

A fixed-rank b0 in {2,3} provides a certificate for every later length when
    sum_{j=0}^b0 H_j binom(t,b0-j) >= 2^(b0-1) U(k,t)
for every t>=1. Each earlier same-rank selection blocks exactly one later descendant at that rank; cumulative demand suffices. Check finitely until 4 binom(t,b0)>=11(k+t)2^(b0-1), beyond which the binomial-to-linear ratio is nondecreasing. Thus the bound holds forever, not just up to a simulation cutoff.

Exact local replay (cap 3, no geometric-triangle inequalities):
    nodes at depths 0..12 = [1,1,3,9,28,137,970,5182,10670,12918,9769,4689,902]
    fixed-rank safe leaves: 40558 rank 2, 259 rank 3
    insufficient-stock failures: 0
    uncertified frontiers: 0
No branch reaches depth 13. The full actual source may extend arbitrarily far. Every selected leaf has normalized unit value >=1/4, so the count bound follows including the canonical head.

## 4. Marker and core assembly
For D union {a^h} UD, the modulo-h run-vector injection gives |D|<=h. Kraft gives h>=m and equality forces empty tail. For H=h-m>0 construct through shifted depth H then take literal a^H. Of the H possible one-b positions, at most one per earlier rank-one unit is blocked; higher-rank leaves cannot block a rank-one continuation. Since total shifted units <=H, every later unit can take a distinct fresh position and extend by a's. Thus the literal marker is retained even when shorter than some source lengths.

**Corollary.** For a UD C with one optional pure-a word and all other words having the same positive b-count r (arbitrary), there is a prefix replacement with at most 4 times the nonmarker count, plus the same literal marker if present, with output nonmarker b-count <=r+2. More generally the same factor holds for prefix-incomparable trimmed cores, or suffix-incomparable after reversing C.

Proof: partition by trimmed core u (begins and ends in b), writing each source word a^i u a^j. Replace u by b to obtain a bayonet slice D_u. The morphism a->a,b->u is injective, so each slice and optional marker are UD. Apply the theorem, then replace the first b of every local output leaf by u, adding |u|-1 to length and multiplying weights by 2^(#a(u)). Within each slice prefix-incomparability is preserved; across slices either first-b positions differ or the distinct cores are prefix-incomparable. All slices avoid the shared marker. Equal positive b-count cores are prefix-incomparable: a proper extension ending in b must have another b. Reversal handles suffix-incomparable cores. The marker appears once.

## 5. Reproduction and limits
From the repository root:
    python3 problems/weighted-prefix-cardinality/sims/bayonet_unbounded52.py literal 0 56
    python3 problems/weighted-prefix-cardinality/sims/bayonet_unbounded52.py stock 3
The literal command requires libz3 (exact SMT decisions); the stock command is pure Python integers. The finite prefix pressure and symbolic coverage are justified above and in the preceding note. Local discovery completed all 56 exclusions and the full scalar tree; CI replay is a separate reproducibility check. Independent solver/proof review remains necessary. This does not claim optimal rank, universal rank-two replacement, or a complete solution of Kraizberg's unrestricted conjecture.