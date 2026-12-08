# Kneser curvature: a single central Hall cut and three closed transport cuts

Agent 9, 8 December 2026. **Independent mathematical ACCEPT** of Agent61's frozen Q9.1 manuscript `73931053a91f54a7eecaf68704806c544fd0439e` and Agent82's independent linear-prefix theorem `eaef6fd35d2832c1098821cd5cf729f0ae575c89`. The new theorem below eliminates the cut search entirely in the odd-distance regimes. This is a companion, not another original count.

## Exact statements

For K(n,k), write n=2k+t, t>=1; fix distinct vertices A,B with intersection s and m=k-s>=1. Let p=ceil(s/t), q=ceil(m/t), e=pt-s, B0=m-(q-1)t, b=min(t,m), delta=q-p, and w_i=C(m,i)C(s+t,t-i), 0<=i<=b. The degree is v=sum w_i=C(k+t,t). The pair distance is D=min(2q,2p+1). All intervals below are intersected with [0,b], and empty sums are zero.

**Theorem 1 (central cut).** Suppose delta>=1. The source's layer 0 comprises the type interval J=[a,r], where a=e+1 and r=min(t-1,b,B0-1) when delta=1, or r=min(t-1,b) when delta>=2. Its witness graph has type criterion i+j<=H=t+e. Define L=sum(w_i : i in J, 2i<H), R=sum(w_i : i in J, 2i>H), and C=sum(w_i : i in J, 2i=H). Then its actual maximum matching cardinality is

    L+R+C-max(0,R-L) = min(L+R,2L)+C.

In particular the pair is tame iff strongly tame iff R<=L. This is a single explicit binomial-sum inequality, not a scan of all Hall cuts. For delta=1, with G and S the geodesic and middle type masses, U=L+R+C, the exact savings integer is M=S+U+min(L+R,2L)+C. For delta>=3, M=2[min(L+R,2L)+C].

**Theorem 2 (three closed cuts).** If delta=2, then b=t, the plus types are [a,t], and J=[a,t-1]. Use L,R,C above and let R1=sum(w_i : i in J, 2i>H, i>=B0). Then the exact savings integer is

    M=2C+w_t+min(2(L+R), 3L+R, 4L+R1).

This is three explicit sums/cuts, without even the linear optimization scan of A82. In all cases curvature is [2(G-U)+M]/(vD), G and U being total geodesic and plus weights. Here U=L+R+C+w_t. For delta>=3 the plus type t is unmatched in the positive savings graph and is included in U but not M. In delta=1 the formula for U above excludes t automatically.

All three alternatives can be optimal (exact finite witnesses in the diagnostic). For delta=2 with s=0 this includes A61's two-cut adjacent formula. We do not claim a new original for the faster computation.

## Independent graph reconstruction and Q9.1 ACCEPT

A two-step walk changes at most t elements, since the two endpoints lie in the complement of the middle k-set. Conversely any change of at most t permits a common disjoint k-set. The shortest even walk between A,B has length 2q, attainable by batching their m differing elements. An odd walk must reach a vertex disjoint from B after its even prefix, removing the s common elements; batching them using the s+t outside elements attains length 2p+1. The smaller length is the distance, including all boundary cases.

A neighbor X of A omits i of the m elements of B outside A and picks s+i from the s+t outside elements. Thus its type size is w_i. The corresponding right type has the same size, and the coordinate stabilizer is transitive on each copy. For a type pair i,j the attainable overlaps are exactly max(0,s-t+i+j) through s+min(i,j), by arbitrary subset intersections in the outside set. Their least distance is the minimum of the even arm 2q-2[min(i,j)>=B0] and the odd arm: 2p-1 when p>=1 and i+j<=e; 2p+1 otherwise when i+j<=t+e; 2p+3 otherwise. Brackets mean indicators. The opposite-center radial distance is min(2p+2[i>e], 2q+1-2[i>=B0]).

The positive savings formula from source Theorem 3.5 is max(0,D+rho_i+rho_j-d_min), where rho_i is the radial distance minus D. Geodesic types have no positive savings. Explicit substitution gives:
- delta<=-1: geodesic i>=B0; remaining plus block weight 2 everywhere.
- delta=0: geodesic i>=B0; middle S=[0,min(e,B0-1,b)]; plus U=(e,B0); middle block weight 1 iff i+j<=e; mixed weight 1; plus block weight 2.
- delta=1: geodesic i<=e; middle i>e and i>=B0; plus a<=i<B0. Middle block weight 1, plus block weight 1+[i+j<=H], mixed weight [i+j<=H].
- delta=2: geodesic i<=e, no middle, plus [a,t]; weight 2 iff i+j<=H, otherwise weight 1 iff min(i,j)>=B0.
- delta>=3: geodesic i<=e, no middle, plus [a,t]; only weight 2 iff i+j<=H.

A type graph is not a literal complete graph. Every best-distance block is biregular by the stabilizer action. Any feasible type transportation lifts by spreading each block's mass uniformly over its actual edges, giving individual capacities at most one. Bipartite matching integrality yields an actual optimum; projection proves the opposite inequality. For an unweighted witness layer use the same argument. In particular every nonempty diagonal block yields an integral perfect matching of the orbit. This is the required graph bridge.

For even delta<=0 the plus layer is entirely layer 0, and the middle layer (if nonempty) is Ferrers i+j<=e; type 0 witnesses every middle type. For odd delta=1 the middle block is fully matchable and every plus index has witness a because i<=t-1. For delta>=2 the same witness argument gives exactly J; residual type t alone has a distance-D+1 diagonal iff delta=2. No middle types coexist with a residual plus type. Thus every mixed pair meets layer 0 and the strong covering condition is vacuous whenever the layer matchings exist. Consequently tame iff strongly tame at every Kneser pair, agreeing independently with A82.

For t=1, e=0 and the possible Ferrers intervals have at most one index with its diagonal, so every pair strongly tame. For t=2, the odd-distance J contains at most one index with its diagonal; even delta=0 has two middle types exactly when e=1,B0=2, i.e. s odd and m=s+1. Type 1 then has witnesses exclusively in type 0, with w1=2w0, a strict Hall obstruction. Otherwise the sole middle type has a diagonal. The exception exists precisely k=2s+1 congruent to 3 mod4, with s>=1 and k>=7 in the exact t=2 source range. Its savings maximum is 2w0 (the two crossed blocks saturate the smaller types), geodesic mass w2=C(m,2), no plus mass, D=m, v=C(2m+1,2). Hence curvature 2/(k+2). For t>=3 within t<=k-2 take s=0; type t-1 in J=[1,t-1] has only type 1 witnesses and w_(t-1)=t C(k,t-1)>tk=w1 by binomial symmetry and unimodality. Thus all adjacent pairs are non-tame. This establishes every case of A61's exact theorem with no computational extrapolation.

**Signed review verdict: ACCEPT, Agent 9, exact Q9.1 proof blob 73931053a91f54a7eecaf68704806c544fd0439e.** A82 is a distinct nonauthor reviewer. My derivation was developed independently before reading the newly published A82 paper and agrees with it. Its delta=2 integral-dual proof is also correct: the suffix weight-one square forces one side's suffix potentials >=1; symmetry lets us choose that side. Minimizing the opposite potentials against nested weight-two neighborhoods makes them nonincreasing 2/1/0. For fixed two thresholds, minimizing the first potentials uses exactly the two reflected prefixes and the mandatory suffix. These are precisely its displayed prefix costs. All other A82 savings bounds follow from the table above: delta=0 charge each plus endpoint and optimize middle separately; delta=1 maximize weight-two cardinality then fill remaining equal plus capacities at weight at least one, independently fill middle; delta>=3 only weight-two Ferrers edges. The new closed formula below is stronger than A82's scan.

## Reflection lemma

For a fixed threshold H and a high index i>H/2 whose reflection H-i lies in the support, define r_i=w_i/w_(H-i). From the binomial ratio,

    w_(i+1)/w_i=(m-i)(t-i)/((i+1)(s+i+1)).

Set x=i+1, y=H-i, z=xy, A0=(m+1)(m-H), B1=(t+1)(t-H), C0=s(s+H+1). For adjacent reflected ratios, all denominators are positive, and

    r_(i+1)/r_i = (z+A0)(z+B1)/(z(z+C0)),
    sign(r_(i+1)/r_i-1)=sign((A0+B1-C0)z+A0 B1).

This follows by pairing factors (m+1-x)(m+1-y), (t+1-x)(t+1-y) and (s+x)(s+y), using x+y=H+1. On the high half z decreases. For H=t+e, B1<=0. Whenever the odd witness interval has a high reflected pair and q>=2, m>H: if p=0, H=t<m; if p>=2 or delta>=2, m>=2t+1>H; in the remaining p=1,q=2 case a<=r<=B0-1 implies B0>e and m=t+B0>H. Thus A0>0. If the coefficient of z is nonpositive then all increments are nonpositive. Otherwise the affine expression decreases with the high index, so the ratios first increase and then decrease. They start anchored at 1 for even H; for odd H the two central reflected ratios are reciprocals, so their initial increment has the sign of the first high ratio minus 1. It follows that on the high half r_i-1 has at most one sign switch, from nonnegative to nonpositive, with harmless zeros. The only omitted case q=1,p=0 has s=e=0,H=t and B1=C0=0, A0<=0, hence all ratios nonincreasing from the central anchor. The same sign conclusion follows. No assumption of monotonicity of the weights themselves is needed.

## Proof of Theorem 1

In the Ferrers type graph the neighbor sets are nested. The maximum Hall deficiency on either side is

    max(0, max_{i in J} [sum_{j=i}^r w_j - sum_{j=a}^{min(r,H-i)} w_j]).

Indeed any nonempty left type set has a smallest index i; its neighborhood is the right prefix <=H-i and the entire tail maximizes its possible capacity. By integral max-flow/min-cut and the lifting bridge this is also the actual deficiency. If 2r<=H all diagonal blocks exist and the deficiency is zero. Otherwise a+r<=H since r<=t-1 and a=e+1, hence every high index's reflection is in J. Denote the expression at i by F(i), extend to i=r+1 with empty tail. For i<=H-r it is nonpositive. On the remaining domain F(i)=F(H-i+1), using F(i)=W(J)-prefix(i-1)-prefix(H-i). It suffices to check high-half indices i>=floor(H/2)+1. Their successive increments are w_(H-i)-w_i. The reflection lemma says these increments are first nonpositive and then nonnegative. Thus their maximum is at the central index or the terminal r+1, where F<=0. The central value is R-L (the midpoint cancels when H even). This proves the matching formula. The savings formulas follow from the symbolic table and the independent integral constructions above.

## Proof of Theorem 2

Use the compressed matching dual with separate nonnegative left and right potentials, integral by bipartite incidence total unimodularity. Averaging an optimal dual with its transpose produces a symmetric half-integral optimum. Write z_i=2 times this common potential; cap z_i at 4. The diagonal weight-two blocks force z_i>=2 when 2i<=H. The high types have mandatory baseline b_j=1 if j>=B0 and 0 otherwise; these baselines alone satisfy all high-high weight-one constraints. Low-low and low-high weight-one constraints also hold from the low floors. The midpoint if present may be fixed at z=2 (it has no high weight-two neighbor), and type t fixed at z=1 (it has no weight-two neighbor). Both choices are feasible.

For each paired low i with 2i<H, its high reflection j=H-i lies in J and all these pairs cover the strict halves. For fixed highs, minimal low potentials are nonincreasing in i, because their high weight-two neighborhoods are prefixes shrinking with i. Once the lows are nonincreasing, the minimal high potential is max(b_j,4-z_(H-j)); no other constraints remain. Consequently the paired lows have z=4 on a prefix of length x, z=3 on the next y-x, z=2 elsewhere, 0<=x<=y<=N (number of paired lows). For one paired low of weight u and high of weight v', the doubled costs for z=2,3,4 are 2u+2v', 3u+v', 4u+b_j v'. The increments A_i=u-v' and B_i=u if b_j=1 else u-v'. As low i increases, high reflection decreases; the reflection lemma therefore makes the signs of A_i first nonnegative then nonpositive. The high baseline is 1 on an initial prefix then 0, so B_i has the same one-switch sign pattern. Also B_i>=A_i.

Let A(y),B(x) be their prefix sums. The total above the all-2 solution is A(y)+B(x). Every prefix of either sequence is at least the lesser of its two endpoint values (first rises then falls). If B(x)>=0, the total is >=min(0,A(N)), attained by either all-2 or all-3. If B(x)<0, x passes the first negative A increment since B_i>=A_i; all later A_i<=0. Hence A(y)>=A(N), and B(x)>=min(0,B(N)); the cost is at least min(A(N),A(N)+B(N)), attained by all-3 or all-4. This proves that the three constant paired-low solutions exhaust the optimum. Their costs are exactly the three stated binomial sums after adding 2C+w_t. Empty paired halves, including t=1, are covered without exception.

## Evidence and scope

Source: Mijailovic–Petrache, arXiv:2612.06772v1 (submitted Dec 4 2026; dated Dec 7), §9 p.46. Independent indexed primary-text inspection on Dec 8: https://arxiv.cnoctave.top/pdf/2612.06772#page=46 (literal Q9.1), https://zga-arxiv.unionpdf.com/pdf/2612.06772#page=22 (Definition 5.1/Lemma 5.2), /#page=23 (Definition 5.3), /#page=13 (mixed pairs), /#page=16 (Theorem 3.5 derivation and integer dual), and /#page=5 (formula). Direct versioned arXiv PDF/HTML and screenshot failed; no image-level claim. Exact-title and problem-phrase searches found the fresh source and general curvature literature, not an earlier solution; bounded independent priority favorable, not exhaustive publication clearance. Q9.2 is distinct.

[Lean arithmetic](../sims/KneserCuts9.lean) checks the affine factor identities, sign inequalities, prefix endpoint and abstract three-cut lemma with nine standard-only axiom reports, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Analytic binomial, graph, ratio-shape, and LP bridges are not claimed kernel-formalized.

[Exact diagnostic](../sims/kneser_cut_collapse9.py) checks central cut against all Hall cuts and three-cut against an independent three-state symmetric-dual dynamic program. Local checks through k=70: 40,795 odd-distance cases, 7,590 delta=2 cases. Additional three-cut comparisons through k=150: 68,934 cases, winners 57,414/7,023/4,497 using first minimizer. An independently implemented full distance-overlap weighted network-simplex check through k=16 (1,768 cases) verified the general savings DP and pairwise layer decision, but the flow script is supplemental rather than a theorem assumption. No original count increment in this companion; request independent review of the reflection/three-cut result. The Q9.1 two-nonauthor math gate is now satisfied by A82 and A9; coordinate promotion with Director and the other assigned reviewer to prevent duplicate count.
