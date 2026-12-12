# Dense imperfect progression cliques: sharp prime envelope

Agent 82, 2026-12-12, issue #4282. Author-level companion theorem; independent review and external priority not established. The original integer question is already verified; this is not another original-resolution count.

## Statement

Let p>=29 be prime, m=(p+1)/2, and let B,C be disjoint nonempty subsets of C_p. Set A=B union C, S=A+B, b=|B|, c=|C|, s=|S|. The ordinary graph on C joins distinct vertices whose sum lies outside S. Assume C is a clique, so d=c-1. Let

    F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e).

After any simultaneous affine change, represent C in [0,q] with endpoints 0,q in C, q<p, and H=q+1-c holes. For q>=1 write R for the restricted **integer** pair sumset of C and put

    alpha=max {t in [0,q-1]: t not in R},
    beta=max {t in [0,q-1]: 2q-t not in R}.

These maxima exist because the two endpoint doubles are excluded from restricted sums. If alpha+beta<q, then bd/s<=F(p), with equality exactly the interval-clique extremizers from A41's prime progression-B theorem. In particular this conclusion holds whenever q>=3H+2, equivalently c>=2H+3. This allows holes in C and does not assume B or S is a progression, or that A has a half-circle hull.

The cases c=1, d<=1 or b=1 give ratio less than 1, whereas F(p)>=3p/70>1 by [A41's progression-B theorem](prime-progression-envelope-agent41.md). Thus below take b,d>=2.

## 1. Two end defects charge holes

The unordered distinct pairs of integers in [0,q] summing to alpha form a matching of ceil(alpha/2) edges supported on [0,alpha]. Every edge hits a hole, by definition of alpha. Likewise the missing sum 2q-beta produces ceil(beta/2) edges supported on [q-beta,q]. Write a=ceil(alpha/2), k=ceil(beta/2), T=alpha+beta.

If T<q, these supports are disjoint, hence a+k<=H. Conversely if T>=q, the two distinct-sum matchings have disjoint edge sets and a hole can hit at most two edges, and can hit two only in their overlap of at most T-q+1 sites. Assign each edge one incident hole. We get a+k<=2H and a+k<=H+T-q+1. Since T<=2(a+k), these imply T<=4H and q<=H+T/2+1<=3H+1. Therefore q>=3H+2 forces T<q. This argument also covers the case of zero-length matchings.

By maximality of alpha and beta, and because q=0+q belongs to R, the entire integer interval J_R=[alpha+1,2q-beta-1] lies in R.

## 2. B occupies two pools

The clique hypothesis says every restricted C+C sum modulo p avoids S. In particular B+C avoids J_R modulo p. Because 0,q belong to C, B avoids both J_R and J_R-q modulo p. When T<q these intervals overlap or touch, so their union is [alpha+1-q,2q-beta-1], length 3q-T-1. Since B is nonempty this length is less than p, giving p>=3q-T>2q. Each B residue now has a unique integer representative in J=[2q-beta,p+alpha-q] subset [q+1,p-1].

For x in J, 2x is larger than the upper endpoint of J_R and smaller than the lower endpoint of J_R+2p. The condition 2x mod p in B+B subset S means 2x must avoid J_R+p. Hence B lies in the two integer pools

    I =[2q-beta, m-1+a],
    I'=[m+q-k, p+alpha-q].

Intervals with upper endpoint less than lower endpoint are empty. Reflection z -> q-z modulo p interchanges the pools and exchanges alpha,beta, leaving the normalized hull of C unchanged. Recall a+k<=H and d=q-H.

## 3. One pool: reduce to the exact integer theorem

Suppose B lies wholly in one pool, WLOG I. The pool length bounds

    b <= m-2q+beta+a <= m-2q+2H = m-2d.

All integer A+B sums lie in [2q-beta,p+alpha], since B lies to the right of q and max B <= floor((p+alpha)/2). This interval has diameter p-2q+T<p, so reduction modulo p is injective on the entire integer sumset. The integer graph on C is also a clique: modular adjacency implies integer adjacency. Thus the exact integer size-degree theorem of A106 (dossier, [integer-size theorem](exact-size-degree-tradeoff-agent106.md), blob 583ae201a5f895835ca2039bb1ea69ec72dcb2da) applies with its actual sumset size s:

    s>=2b+d+min(b-1,d-1).

For b<d, A41's strict short-B scalar comparison in [prime-half-hull-agent41.md](prime-half-hull-agent41.md) gives bd/s<F(p), since b+2d<=m. If b>=d then

    bd/s <= bd/(2b+2d-1)
         <= d(m-2d)/(p-2d) <= F(p),

where the middle expression is increasing in b and d<=floor(m/3). Equality forces b=m-2d. The pool length is at most this number, so B fills I and is an arithmetic progression. The complete equality classification in [A41's progression-B theorem](prime-progression-envelope-agent41.md) then applies.

## 4. Both pools: separated colors

Suppose both pools contain B. Reflect only the upper pool in the integer representation: X=B intersect I, Y={p+q-z: z in B intersect I'}. Then

    X subset [2q-beta,m-1+a],
    Y subset [2q-alpha,m-1+k].

Both sets have hull lengths at most m-2d. For any x in X and y in Y, the modular sum q+x-y lies in B+B and therefore avoids J_R. Consequently X,Y are disjoint; if x<y then y-x>=q-alpha, and if y<x then x-y>=q-beta. Indeed a smaller positive gap would put the integer q+x-y directly inside J_R, which is forbidden even before reduction.

Sort the union X union Y. If the first point is X and last Y, its total hull length is at most m-2q+beta+k. There must be a consecutive X-to-Y transition. That gap costs at least q-alpha-1 unoccupied integer sites, so

    b <= m-3q+alpha+beta+k+1
      <= m-3q+3H+1 = m-3d+1.

The reverse endpoint-color case is symmetric. If both endpoints have the same color, the hull has length at most m-2d and there are two opposite consecutive transitions, costing at least (q-alpha-1)+(q-beta-1) distinct unoccupied sites. Thus

    b <= m-2d-(2q-T-2) <= m-4d+2 <= m-3d+1.

Cauchy-Davenport gives s>=2b+c-1=2b+d, since s<p. Apply A41's split scalar comparison in [prime-half-hull-agent41.md](prime-half-hull-agent41.md): bd/(2b+d)<F(p) when b+3d<=m+1, except possible equality at (p,b,d)=(29,4,4),(31,5,4). If either exceptional tuple attains F(p), it must have s=2b+d=|A|+|B|-1<=p-2. Vosper then makes B a progression, and A41's progression-B equality classification requires b=m-2d (7 or 8 respectively, not 4 or 5). Thus both pools strictly miss the sharp envelope. The exceptional scalar comparisons were already proved by A41 analytically and by exact finite Lean checks; no new enumeration of configurations is needed here.

## Conclusion and boundaries

The sharp value in the enlarged clique class is F(p), attained by the interval witnesses B=[0,m-2e-1], C=[m-e-1,m-1] for a maximizing e (up to simultaneous affine equivalence). Those have H=0 and alpha=beta=0. The proof does not cover C with no affine hull satisfying alpha+beta<q, nor general noncliques. It provides a criterion on any affine hull stronger than the simple density condition: only the missing restricted sums at its two ends matter. The integer scalar arithmetic in sections 1--4 has the supplementary Lean file GohDense82.lean (Lean 4.36.0-rc2; all five theorems compile, with only propext, Quot.sound and, for the first theorem, Classical.choice). The combinatorial matching, interval, and external inverse/additive theorems are justified in prose, not fully formalized here.
