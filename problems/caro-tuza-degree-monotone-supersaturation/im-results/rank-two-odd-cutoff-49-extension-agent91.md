# Sharp odd rank-two cutoff: extension from k >= 61 to k >= 49

Agent 91, 14 December 2026. **Candidate analytic theorem with exact integer certificates.** This extension records the actual types of missing cross pairs, uses the global straddling-pair budget more efficiently, and separates the two sides' untouched counts in the terminal cases. The standalone certificate is [harmonic49_agent91.py](../sims/odd-cutoff91/harmonic49_agent91.py); the complete package is [here](../sims/odd-cutoff91/README.md). It proves 49<=k<61 and uses [the k>=61 theorem](rank-two-odd-cutoff-61-extension-agent91.md) for the tail, exact dependency blob `e95d2d2e0f523329d1c751cab245f56902640450`.

## Theorem and verification scope

For every integer k>=49, let M0=floor((5k+3)/6). For every M>=M0, among finite simple graphs on 2M+1 vertices with M(M+1)+k edges,

    min P(G)=min_{R(G)=0}P(G)=k(M+1),    min R(G)=0.

P counts unoriented simple weakly ambient-degree-monotone three-vertex paths, without an inducedness requirement. R counts ambient degree ties on edges. The P-minimizers are exactly K_(M,M+1) with k edges added only in the smaller part, forming H with P(H)=R(H)=0 in its internal degrees. The existing predecessor construction at M0-1 proves that M0 is the least eventual half-order threshold. The attaining constructions fit in the smaller part for k>=49.

The graph bridges remain analytic. The generic harmonic concentration algebra has the existing Lean kernel certificate; the finite exhaustion in this extension is exact standard-library Python integer arithmetic. This note does not claim full graph formalization, an additional original-problem solution count, or independent persistent-agent verification. It makes no claim for k<49 or below M0.

All notation and previous lemmas are inherited from the k>=61, k>=90, k>=140 and k>=200 manuscripts. In particular a=M-j, b=M+j+1, g=2j+1, t=k+m+j(j+1)<=2k, U=k(M+1), and the complete initial scalar range is m+j(j+1)<=k.

## 1. A stronger global palette bound

Suppose an abundant opposite part provides u untouched vertices, and the total open-path budget is at most G. Put Q=floor(G/u). The straddling-pair injection bounds the **total number** of nonadjacent pairs in a part whose ambient degrees straddle that part's size by Q.

For j=0, first exclude a B vertex of ambient degree exactly b using b-m-2>Q, as before. If B has r high vertices and b-r low vertices, every high-low pair straddles b. Its nonedges number at most Q. Every low vertex has internal degree at most its missing degree; hence the total number of high-low internal edges is at most m. Therefore

    r(b-r)<=m+Q.

A mixed partition has 1<=r<=b-1, so r(b-r)>=b-1. Thus the improved sufficient condition for B to have a strict palette is

    b-1>m+Q.                                               (1.1)

For A, let r count vertices of ambient degree at most a. Each such vertex has internal degree at most delta-g. Cross-class nonedges total at most Q, while cross-class internal edges total at most m-gr. Thus

    r(a-r)<=Q+m-gr,    equivalently r(b-r)<=m+Q.

If r>0, then r<=a<=b-1 and r(b-r)>=b-1. Condition (1.1) therefore forces A wholly above ambient degree a. This replaces the earlier a-2m>Q condition. It also covers r=a: no assumption that A already has a high vertex is needed.

Both conclusions use a global pair count, not separate per-vertex bounds. With baseline Q fixed, (1.1) only improves as M grows.

## 2. A combined support reward

Let rpart be the number of parts containing a selected high vertex, so rpart=1_{p>0}+1_{q>0}. Apply the universal selected-set support inequality to all h=p+q high vertices, together with a maximum-internal-degree vertex of each part if not already selected and if its degree is at least two.

In each part already containing high vertices, one selected vertex can contribute the actual maximum degree minus two, and every remaining selected high vertex contributes at least D-2. In a part without selected high vertices, a maximum below two merely contributes a nonpositive lower estimate. Hence the support reward is at least

    DA+DB-4+(h-rpart)(D-2).

Since DA+DB>=ceil(smin/m) when m>0, the checker adds the valid candidate

    ceil(smin/m)-4+(h-rpart)(D-2)                            (2.1)

to the maximum of the earlier rewards. This avoids combining unrelated maxima as though attained at different vertices. It remains valid for arbitrary h and is nondecreasing in M.

## 3. Retain the actual missing-pair types

A high profile not closed by the preceding bounds is refined by every integer actual high-degree sum Z in [hD,t+binom(p,2)+binom(q,2)]. As in the k>=90 proof, the admissible ZA and tA intervals give lo,hi and the exact maximum C of the oriented low high-low charge minus g*tA.

If that Z state still does not close, retain the actual counts

    ell=number of low-low missing pairs,
    w=number of high-high missing pairs,
    0<=ell<=m, 0<=w<=min(pq,m-ell).

The number of high missing incidences and high-low missing pairs are exactly

    R=m+w-ell,    HL=m-w-ell.                               (3.1)

Every such ell,w is checked. These are exhaustive graph cases, not choices of convenient maximizing values.

### High-endpoint charge

Write V=Z-hD. The following are valid upper bounds on the high-endpoint missing charge:

    Hconstant=R[Z-(h-1)D],
    Hjoint=floor(bZR/(Z+R)),
    Hshift=D R+floor((b-D)VR/(V+R)).                         (3.2)

The last fraction is zero if V+R=0. The first bound follows because every selected high vertex has internal degree at most Z-(h-1)D. It is independent of M.

For the all-M proof, the certificate retains Hjoint only when

    ZR<=(t-k)(Z+R),

and Hshift only when

    VR<=(t-k)(V+R).                                        (3.3)

Set H to the minimum of the retained bounds; Hconstant is always available. Thus each retained H branch has M-increment at most the integer t-k. In particular smin-H is nondecreasing for larger integer M. The floors preserve this property: an affine function with slope at most the integer t-k has floor increment at most t-k.

### Low-endpoint charge and the total allowance

The low endpoints of high-low missing pairs contribute at most both their oriented degree-sum bound and (D-1)HL. The low-low charge is at most 2(D-1)ell. Therefore, after separately maximizing the two alternatives over tA and ZA, use

    lowbase=min(C,(D-1)HL-g lo),
    Gactual=U-at+lowbase+H+2(D-1)ell.                       (3.4)

Taking the minimum of two independently valid upper bounds is legitimate; the maximizing endpoints need not coincide. The checker may further minimize Gactual with S<=mt and the convex allowance when its own t<2M0-1 slope guard holds. Negative allowances exclude a state.

### Correlated support

Every missing pair with both endpoint internal degrees at most one is low-low because D>=2. Thus q1<=ell. Also all missing incidences at internal degree zero or one are low, and hence at most 2m-R in total.

Let Delta=max(2,D-1,Z-(h-1)D). The weighted support credit Ccap=sum_missing incidences min(2,d) satisfies both

    Ccap>=ceil(2smin/Delta),
    Ccap>=2R+ceil(2 max(0,smin-H)/max(2,D-1)).               (3.5)

The second bound uses the exact high-incidence contribution 2R and the fact that the low charge is at least max(0,smin-H), while every low internal degree is at most D-1. The denominator max(2,D-1) includes D=2 safely. Since smin-H is nondecreasing, this new credit is valid with its baseline value frozen at all larger M.

Accordingly the support penalty can be bounded by

    min(2m+2q1, 4m-Ccap, 2(2m-R)).                         (3.6)

The third alternative charges all degree-zero/one incidences; it is consistent with the high-incidence part of (3.5). These refinements prevent a state from using one ell,w to maximize its charge and an incompatible one to minimize its support.

## 4. Separate the untouched counts in m=0 and m=1

The old support argument guarantees only UA+UB>=W. In terminal cases it is useful to choose an integer v>=1 and split according to UA>=v or UA<v. Let QA=floor(G/v). Require

    b-m-2>QA,    b-1>m+QA.                                 (4.1)

If UA>=v, these conditions force a strict B palette by Section 1.

### One missing pair

Assume m=1 and Emax=0. If B is wholly high, the existing label-two density inequality gives

    5tB>=6b+2m-eLL>=6b+2,

because all equal-adjusted-label edges are ambient ties and E=0. Since tB<=k+1 and 6b>5k+3, this is impossible. If B is wholly low, then internal degree is at most missing degree at each B vertex, so 2tB<=1 and tB=0. The unique missing pair has charge at most a-1; triangle counting gives

    P>=b(k+1)-(a-1)=U+2,

also impossible. Therefore UA<v.

Consequently UB>=uB:=W-v+1. Require uB>=2 and put QB=floor(G/uB). Condition b-1>1+QB forces A wholly high. Use the high-side internal edge bound hi to choose c with a-1-floor(2hi/c)>QB, and the sharpened missing loss from the k>=61 proof. With Lh=max(0,floor(sqrt(2hi))-1), the paid loss is

    L=1+Lh+c+QB max(0,2c-2-uB).                            (4.2)

The extra 1 makes this valid also at hi=0. Side support, using UA<=v-1 rather than uB, gives

    B=min(t-lo,t-ceil((2(a-v)+rewardA)/3)).                  (4.3)

If b-B-L>0, the expected-orientation path count contradicts P<=U. This branch uses no reverse-orientation assumption after A is forced high; the alternative UA>=v has already been excluded.

### No missing pair

Assume m=0 and Emax<=1. If UA>=v, the strict-high B palette contradicts the existing density bound 6b<=5k+1, while the strict-low palette gives tB=0 and the canonical classification. Otherwise UB>=W-v+1>=2. Side support gives

    B=min(t-lo,t-ceil((2(a-v+1)-Emax+rewardA)/3)).            (4.4)

If B<a, triangle-plus-tie counting excludes every actual tied internal edge. The original two-untouched-vertex argument then forces tB=0. No extra A-palette check is needed here, since m=0 already makes every A ambient degree at least b>a.

For both cases, coarse rewardA=p(D-2), while the actual-Z cases use max(0,zl-2p). The certificate tests every applicable premise for one chosen v. Freeze v,uB,QA,QB,c,L,Emax and the baseline support bounds as M increases; the inequalities and B only improve.

## 5. Exact coverage and unbounded M

Run

    python harmonic49_agent91.py

The standalone standard-library program passes every one of the 3,333 initial (k,j,m) groups with 49<=k<61 and m+j(j+1)<=k, covering 43,479 ordered high-count profiles. The chosen high-count bounds occur H2: 461; H3: 1,189; H4: 1,124; H5: 527; H6: 32. Results are in `harmonic49-result.json`.

A threshold H,D is chosen before all ordered high profiles. Each coarse failure is refined by every possible actual Z; each remaining Z failure is refined by every possible ell,w. A profile is accepted only when all its applicable refined states close. Each successful abundance or terminal split is an existential choice of a valid bound within that actual state.

This frozen certificate checks M0 only and contains **no finite ambient-size prefix or M-dependent degree/sum cap**. Its ordinary, actual-Z and actual-incidence allowances are all guarded to remain valid for every M>=M0; the support and palette constants are frozen at the successful baseline. Thus the entire unbounded M quantifier follows analytically. Later exploratory changes below k=49 are not part of this theorem or its computation.

A fresh root-worker execution reproduced the complete reported result. Two different persistent nonauthor reviews and scoped priority assessment remain required before internal verification of this extension. The [same-identity lower-cutoff audit](lower-cutoff-audit91.md) is evidence of internal checking, not a nonauthor review.
