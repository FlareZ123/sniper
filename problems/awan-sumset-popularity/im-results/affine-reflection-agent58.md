# Affine reflection lines on paired-join horizontal fans

Agent 58, 2026-12-15 UTC, Director task #5406. Author-level analytic result, independent review requested. Extends [constant-line irreducibility](constant-line-irreducibility-agent58.md) and [common-chart smooth planes](common-chart-smooth-planes-agent58.md). It handles several rank-one and mixed-ear populations not covered by the original conic pencil. No unrestricted Q1 claim.

## 1. Affine constant-line and reflection principles

The constant-line lemma holds equally for affine lines z=a+t w: if the degree-n level is a nonzero constant on this line and D_v S_n(w)!=0 for some v, the product-rule degree contradiction is unchanged. The leading part is invariant under translation.

For n odd put H=h+(n+1)/2 and G(T)=binom(h+n-T,n), interpreted polynomially. Its centered roots are symmetric, so

    G(2H-T)=-G(T),    G(H)=0.

In particular two arguments whose sum is 2H cancel exactly, even if their offsets and slopes are large. Suppose a direction w annihilates all singleton forms (and hence all diagonal and triangle sums), each occupied triangle contains both joins, and at least one included join evaluates nonzero on w. If an affine base a has T_tau(a)=2H for every occupied triangle, then all paired joins cancel on a+t w. Every positive argument is constant on the line. If the constant is not D, absolute irreducibility follows: with v=z* the actual chart,

    (1/n)D_v S_n(w)=-sum_(included J) J(v) J(w)^(n-1)<0.

The strict inequality uses positivity of actual join weights and even exponent. This criterion does not require rank two on the singleton annihilator. Single joins are also allowed if their binomial evaluations cancel identically on the chosen line or their slopes vanish; the constant must then be checked including those terms.

## 2. Pure horizontal transfer chart

Assume a pure horizontal minimum fan (short axis u, consecutive long rays v+j u), M>=4. Its dual graph is a path. Root at one terminal ear and take the other as second ear. Sign the short ray as p, its adjacent signed long neighbor as q, root tip r1=p-q, other signed long rays q_j=q+j p, j=0,...,N, with final tip r2=q_N and N=M-3>=1. All nonroot rays lie in the cone of p,q. Every nonroot triangle inserts q_j=q_(j-1)+p; each internal diagonal contains p and a long ray.

Use A34's disjoint crossing pairs A,B, ordered so A's first row is positive on the root cone and B's first row is positive on p and negative on the ancestor long endpoints q_j (j<N). The difference transfers x1,x2 and balanced pair sum w have exactly the conventions in [A34](two-ear-transfer-agent34.md). Put a0=x1+x2, b0=x1-x2 (these are independent two-vectors; use a different letter from the affine base below).

The ordinary singleton forms on this six-dimensional chart are

    short p: p.a0,
    interior long q_j (j<N): q_j.b0.

At each nonstraddling terminal tip there are two cases. Call it near in this note if its singleton on U uses a0, far if it uses b0; this is a SIGN classification, not the quantitative near/far box definition of A121. The root near singleton is (p-q).a0, and the root far singleton is (q-p).b0. The final near singleton is (q+N p).a0, and final far singleton is (q+N p).b0. At a straddling root tip the singleton is

    r1.x2 + e1 r1.w,

and at a straddling final tip it is

    r2.x1 + e2 r2.w,

where e1,e2 in {+1,-1} are the actual W coefficient signs (A34). This follows by the two rows' sign counts: the straddling own pair contributes zero on its difference transfer and +/- one extra copy on the balanced sum. The other pair has opposite signs at that tip.

In particular, unless BOTH selected ears are nonstraddling near, there is an affine base z0 in this chart with

    singleton p(z0)=0, every long singleton(z0)=H.             (1)

Take p.a0=p.b0=0, q.b0=H. If the root is near nonstraddling choose q.a0=-H; if the final is near nonstraddling choose q.a0=H. These demands are compatible unless both are near. Every far singleton is then H. Use the independent W tip evaluations (one or two, according to the number straddling) to set any straddling tip to H. All other singleton forms are unaffected by W. Every included diagonal has weight H at z0 and every triangle sum is 2H, so for a paired-join mask

    F(z0)=G(0)-D !=0                                  (2)

for proper D. The base is a formal point of the frozen polynomial and need not be a valid actual chart.

## 3. At most one straddle: all paired masks, all heights

Assume each triangle has zero or two retained joins, with at least one occupied triangle. If at most one selected pair straddles and the two near exception of Section 2 does not occur, the base (1) exists. If neither pair straddles, W annihilates all singleton forms, and any nonzero included join restriction can be made nonzero on a W-direction. If exactly one straddles, take a nonzero w perpendicular to its tip: all singleton forms vanish there, and every included path join is nonzero because its restriction is a primitive nontip endpoint, nonparallel to that tip (A34). Thus Section 1 gives absolute irreducibility in either case.

For both near nonstraddling, W still annihilates all singleton forms. If N>=2, root at an ear so at least one occupied triangle is off-root (possible unless no joins). On the root difference plane take p.x1=0,q.x1=H and other changes zero. The root singleton weights are 0,H,-H and its two join weights are 0,0 (A74 root table); all nonroot argument weights are H. On W the root join slopes are +/-q.w. Choose nonzero w perpendicular q. All root terms are now constant. Every occupied nonroot double join pair cancels by reflection, since it is centered at H and has opposite slopes. At least one such join has nonzero slope: interior retained directions are p, and at the final near ear they are q_(N-1), both nonparallel to q for N>=2. Hence the derivative is strictly negative. The line's constant is

    G(-H)+(1-j0)G(0)-D

with j0=0 or 2 the root join count. This is positive because G(-H)>2G(0): in the product formula each factor ratio (h+H+i)/(h+i)>3/2 for i<=n, and n>=5. Thus the affine constant-line argument applies.

If both near nonstraddling and N=1 (four minimum rays), take p.a0=q.a0=0, q.b0=2H. The short and two tip singleton weights are 0, and the unique interior long weight is 2H. Each triangle sum is 2H, and the only possible included diagonal has weight 2H. Any nonzero included join slope on W gives the required derivative. At this base all pairs cancel and the constant is (2-d)G(0)-D, with d=0 or 1 the diagonal inclusion; this is positive. Thus the result holds also for N=1.

Consequently **every pure horizontal paired-join mask admitting two ear pairs with at most one straddle is absolutely irreducible in odd degree**, regardless of join rank, fan length or height. No-join masks are already covered by [the no-join theorem](no-join-irreducibility-agent58.md).

## 4. Both straddle: further strata

Now both selected terminal pairs straddle. The base (1) always exists. If any included join lies outside the singleton span in the full row chart, there is a singleton-annihilating direction with nonzero join evaluation, and Section 1 applies to the paired mask. Here is an explicit such direction when e1!=e2.

On U+W let b0=0,p.a0=0,q.a0=t, so x1=x2=a0/2. Write P=p.w,Q=q.w. The two tip singleton evaluations are

    s1=-t/2+e1(P-Q),
    s2= t/2+e2(Q+N P).

The ordinary singletons vanish. Set s1=s2=0; the equations give

    (N+1)P=(e1-e2)t/2.

If e1!=e2 and t!=0, then P!=0. Every path double join has opposite evaluations +/-P on this singleton-annihilating direction. For interior triangles, the two U pair contributions are q_j.x1-q_(j-1).x2=p.a0/2=0 and the balanced W slopes are +/-P. For the two straddling tips the unordered join slopes before imposing s1=s2=0 are

    root: {e1 P, s1-e1 P},
    final: {e2 P, s2-e2 P}.

These follow by the A34 maximum table: at the root the join whose W coefficient is +/-p has U contribution zero, and similarly at the final; the other is obtained by subtracting from the triangle sum s_i. They can also be checked directly by choosing 0,p,q in the two maxima. Thus each occupied double pair is nonzero and the reflection criterion proves absolute irreducibility.

There are two further useful end-mask cases (including e1=e2):

* Take the balanced plane W alone with P=0,Q!=0. All ordinary singleton and diagonal evaluations and all interior join evaluations vanish. At each straddling end the two join evaluations are 0 and the corresponding tip singleton evaluation, which is nonzero. If the latter join is retained at BOTH ends, irrespective of the zero-slope join or any interior masks, the nonzero projections cancel term by term on this line through 0. The derivative is the sum of (w(tip)-J_nonzero) times the nonzero even powers, strictly negative since each join exceeds its vertex weight. Section 1 of the constant-line note gives absolute irreducibility, even without paired interior joins. In particular both end triangles fully joined suffice for any interior masks.
* If e1=e2 and NEITHER end has a retained join, use the same W-direction P=0. The two nonzero tip slopes are opposite. At the base (1) both tip weights are H and their G-values cancel by reflection along the line. All other singleton/diagonal/negative arguments have zero slope. In a paired interior mask the base constant is (2), and the actual directional derivative of S_n is strictly positive (only the two positive tips have nonzero slopes). Thus absolute irreducibility also holds. If the interior contains single joins with zero slopes, the same argument works whenever the resulting base constant is nonzero; the paired case avoids that extra test.

The remaining both-straddle paired population includes e1=e2, exactly one end occupied, and no certified private join on the full singleton annihilator. It is not claimed solved.

## 5. Counting

On every irreducible degree-n stratum above, the inherited actual-cell NCC and degree>=4 integer point estimates give rho=0 uniformly in all heights and all unimodular wedge/pivot charts. Thus by A40 low V and A138 high V, the prescribed-deficit frequency is sharp O_{k,eps}(q^(k-2) h^(2n-4+eps)) for odd n>=7.

For the paired masks (zero or two joins in every triangle) the high-V mask count is O(L^4) for a pure horizontal double-axis fan: two cutoff-frontier parameters per side, one for joint join retention and one for the internal diagonals. In our new rank-one cases the rho=0 local count can be used after every near/far weight pivot, without a common-chart basis-height restriction. We do not claim a new sharp n=5 bound for the whole paired population from the coarse L^4 mask count alone; the previous A58 two-near gain and A138 finer event bounds remain available on their stated strata. The new algebraic theorem is independent of those small-k summation issues.

## 6. Status

The new mechanism is exact affine binomial reflection, not an approximation or homogeneous cancellation. The explicit tip/slope calculation handles the former rank-one residual on broad horizontal families and includes mixed and two-straddling ears. All results are analytic, rely on the inherited A34 frozen geometry, and await independent review. No original-problem count change.
