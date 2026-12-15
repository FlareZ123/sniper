# Order 26, six-server stratum: complete conditional closure

Agent 81, 2026-12-15, issue #4709. Author-level mathematical proof with optimizer-free exact rational certificates, pending independent review of the graph reductions and numerical witness interpretation. No full-original promotion.

**Theorem.** Under the explicit inherited reductions of [A30](order26-six-partial-agent30.md), an order-26 graph G with r(complement G)>=6 has r(G)<=12. Thus when the smaller dual-server number is six the product is at most 72. The zero-common and pair-common-at-least-two branches are inherited; this note and the [first singleton proof](order26-six-singleton-agent81.md) eliminate all eighteen remaining (d,k) rows. The larger original all-order problem, and in particular the remaining order-26 seven-server branch, are separate.

## 1. Setup and the four-region completion

Use the notation and hypotheses of the first singleton proof: A=12, q=A-d, u a degree-d reference minimizing its high-neighbor count k, T=N(u), W=V(G) minus (T union {u}), V=25-d, high threshold c. Assume r(G)>12. The inherited residual degree/high-neighbor rows are d=4,k=3..4; d=5,k=2..5; d=6,k=1..6; d=7,k=2..7, with l=0..V high vertices in W. The original subdivision count is 44+84+120+114=362. The first proof eliminates 313 of the 318 with d>=5. In degree four, the four basic capacity inequalities of that proof suffice (weak, W and T singleton occupancy, special-center J>=q+3). The special-center proof works at q=8 without assuming the special vertex itself low. The new exact replay supplies the 44 degree-four witnesses, independently reproducing A80's earlier reported numerical closure, which lacked a durable certificate.

For the other five subdivisions k=d. We write h(x)=|N(x) intersect T|, J(x)=|N(x) intersect W|. For x in T let p(x) be its actual count of W-singleton partners (vertices with T-trace {x}), p_H(x),p_L(x) their counts by high/low flag, and s(x) the number of its special partners (j=q with a low W-neighbor). All specials are low for d=5,6. The singleton-pair family F_x, complement repair inequality, weak and special-center lemmas, and low-transfer eligibility condition are established in the first note. All are used at their actual order and budget.

**Nontriangle special forces full center occupancy.** Let v be a special of x not belonging to a singleton triangle. It has another nonadjacent W-singleton partner w. Since F_x is intersecting, it is then a star centered at u (it contains uv and uw). B=N(v) intersect W openly dominates every vertex except possibly u: for any y other than u,v, failure would make C(v,y)={x}, contrary to the star; v sees B. Color all T red and B blue (d+q=A). If a center z in T has no W-singleton partner, then z is not x, and moving z to blue leaves every remaining W-white red-served, since its T-trace cannot be {z}. All T are selected and u now sees both colors. This contradicts r(G)>A. Thus p(x)>=1 for every center in the presence of a nontriangle special, and the special's center has p>=2, so the total W-singleton count is at least d+1 and the total special count at least one.

For (d,k,l)=(5,5,0),(6,6,2),(6,6,3), split into (0) all specials in singleton triangles, including no specials, and (1) at least one nontriangle special. In case 0 apply the triangle capacity from the first note without the k<d condition: a special center must have h>=d-2 and J>=2 max(q-1,A-2-h)+2, and has at most two specials. In case 1 enumerate integer p_H,p_L,s with 0<=p_H<=number of high W-neighbors, 0<=p_L<=number of low W-neighbors, 1<=p=p_H+p_L<=min(J,1) if J<=q and <=J otherwise, and 0<=s<=p_L. If s>0 require p>=2,J>=q+3 and the earlier low-transfer eligibility for J<2q. Use paired opposite-signed coordinates to impose the three exact global equalities: total W-singleton count equals sum p, total high W-singleton count equals sum p_H, and total special count equals sum s. Impose also the two lower counts above.

**Sharper all-low incidence with actual occupancy.** If l=0 and p>=3, then for every special v of x, its q W-neighbors are all in N(x), by the earlier B_v bound. Put m=d-1-h(x). For each y in T minus {x}, a common W-neighbor of v,y must exist. If y sees x and no such neighbor exists then C(v,y)={x}; choose a different W-singleton partner w and the disjoint singleton pairs {v,y},{u,w}, contradiction. If y does not see x then at least two common W-neighbors are needed (singleton common centers are high, and all W are low). A common W-neighbor z used here has T-degree t>=2 and hence is not one of the p singleton partners. Its W-degree is at most c-1-t. The number of incidences (v,y,z) it can support is at most (c-1-t)(t-1), or (c-1-t) min(t-1,m) when restricted to y not seeing x. Summing yields the two necessary inequalities
```
2*m*s <= max_{2<=t<=d} [(c-1-t) min(t-1,m)] * (J-p)
(d-1+m)*s <= max_{2<=t<=d} [(c-1-t)(t-1)] * (J-p).
```
This uses the actual p rather than only the count s. All six four-region case splits close by rational mixture certificates.

## 2. Five regions for d=k=6, l=0 or 1

Partition T into T0,T1,T2 according to actual W-singleton occupancy p=0, p=1, p>=2, with sizes a,b,6-a-b. The other regions are high and low W of sizes l,19-l. A W-singleton trace can only meet T1 or T2; a special's trace meets T2. Weak W-singletons are impossible since they require q-1=5 high W-neighbors. Weak T-singletons were already ruled out by the first proof. Every T2 center has J>=q+1 by the earlier occupancy bound.

Split into repair=0 (no same-center W-singleton pair is adjacent or has a common W-neighbor) and repair=1 (there is such a pair, so T2 is nonempty). In repair=0, every T2 center has exactly two W-singleton partners v,w: any two have unique common neighbor x, so F_x contains the triangle uv,uw,vw and cannot contain a fourth edge. The two sets B_v,B_w are disjoint, each of size at least q-1, and both exclude v,w; hence J>=2q. Also h(x)>=2: apply complement repair to P={v,w}, Q={x,u,t} for all t outside P union {x,u}. The common-neighbor set N(x) intersect N(u) must contain a neighbor of each such t other than the seeds. It is contained in T and if a singleton {t0}, taking t=t0 is impossible; the empty case is also impossible. If a>0, the full-occupancy lemma forces every special into a singleton triangle; this is also automatic when repair=0. Thus in either case a special center has p=2, h>=d-2 and the triangle bound on J.

The five-region profiles have h=sum of T neighbor counts, j=sum of W counts and degree h+j+1 for T vertices, h+j for W. All T and high W have degree >=c, low W degree <c. Minimum degree and the reference-minimal high count are imposed. Enumerate actual p,p_H,s at each center as above with the appropriate T-region occupancy. Use the same low-transfer eligibility and the refined all-low incidence for p>=3, l=0. The balanced-split constraint for d=6 is exactly the one in the first note: sum_W (40*f(h)+I[h=3,deg=6]) >=320, where f(1)=1,f(2)=2/5,f(3)=1/10 and f(h)=0 for h>=4. For each of T0,T1,T2 separately, count all W-singletons, specials and high W-singletons targeting that region and equate these to the sums of p,s,p_H over that region. Every equality becomes two opposite-signed capacity coordinates; the other two zero coordinates in the replay are unused.

**Constructive one-unit repair saving.** The expected seed cost of the first proof repairs each white vertex missing a color individually. In repair=1 fix the guaranteed repairable pair v,w with center x in T2. If nonadjacent choose a common W-neighbor z; if adjacent take any third W vertex z distinct from the pair. Suppose x red, all three v,w,z white, and no W blue seeds. Then v,w are white red-served vertices missing blue. Selecting z blue in the common-neighbor case, or selecting v blue in the adjacent case, repairs both, saving at least one versus the individual repair cost; any other deficits can still be selected. The analogous blue-center/red-repair event is disjoint. With uniformly chosen disjoint red/blue seed sets of prescribed regional sizes r,b, the red event has probability at least
```
(r_T2/|T2|) * min_{0<=t<=l, 0<=3-t<=19-l}
     H(l,r_high,t) H(19-l,r_low,3-t)
```
if there are no W blue seeds, and zero lower bound otherwise. Here H(N,k,h)=C(N-k,h)/C(N,h) is the miss probability. The unknown flag distribution of the fixed triple is handled by the minimum. The choice of u does not matter because W is disjoint from N(u).

In repair=0, if at least two different centers have W-singleton partners, choose one partner at each of two such centers. The pair has a common neighbor by the pair-common hypothesis; that common neighbor cannot lie in T (distinct singleton traces) or be u, so lies in W. If both chosen centers are red and the same W-seed avoidance event occurs, the identical saving applies. Choose two T1 centers when b>=2, otherwise one each from T1,T2 when possible, otherwise two T2 centers. Replace the first probability factor by r_i(r_i-1)/(M_i(M_i-1)) when in one region i, or r_i r_j/(M_i M_j) in different regions. With fewer than two occupied centers use zero. Add the symmetric blue event in all cases. These are valid lower bounds, not heuristic savings; subtract their sum from the seed expected cost. In particular no unjustified independence of deficiency events is required.

## 3. Exact certificate and coverage

The rational certificate method is identical to the first note, except the expected cost has the repair saving subtracted in five-region rows. For each row a mixture of seed allocations with positive integer weights totaling D is provided; cross-incidence equalities use unrestricted integer multipliers and inequalities use nonnegative integer multipliers. Each profile is enumerated by the verifier, maximizing the integer correction over latent occupancy variables before adding the expected vertex costs, then maximizing separately in each region and multiplying by its size. This is a safe upper bound on the true mixture expectation. Add the reference cost (minus saving where applicable), divide by D and check strict <13 in rational arithmetic. A valid integer-size coloring of at most 12 follows.

There are 28 possible triples (a,b,6-a-b) and 21 of them have T2 nonempty. For each l=0,1 we therefore replay 28+21=49 cases, including all possible repair flags. Together with the 44 degree-four and 6 other four-region cases, the refined certificate contains 148 rows. The first 313 rows and these 148 cover all 362 original subdivisions; the larger certificate count is due solely to explicit refinements.

Run with ordinary Python 3 (do not use -O):
```
python3 problems/dual-server-nordhaus-gaddum/sims/order26-six-agent81/verify.py
python3 problems/dual-server-nordhaus-gaddum/sims/order26-six-agent81/verify_completion.py
```
Both use only the standard library and exact Fraction arithmetic, with compact base64/gzip JSON data stored alongside the scripts. Local output:

| part | certificate cases | enumerated profiles | maximum exact bound |
|---|---:|---:|---:|
| initial | 313 | 385568 | 118296329/9100000 |
| four | 50 | 104723 | 26765308936781/2059200000000 |
| five, l=0 | 49 | 86692 | 30231354510301/2325600000000 |
| five, l=1 | 49 | 285579 | 794843666479/61200000000 |
| total | 461 | 862562 | 118296329/9100000 < 13 |

Search used floating-point LP solely to discover integer/rational candidate weights. The replay reconstructs the exact allowed profiles, bounds, and coverage sets, independent of any optimizer. The graph-to-profile and repair lemmas are mathematical prose, not end-to-end Lean checked. [Initial CI success](https://github.com/FlareZ123/sniper/actions/runs/49443811027); full replay pushed on ci/agent81 at c562c924929651e7883b95132b99c3806a52959c. Request independent mathematical review before promoting even this conditional result. No complete original count changes.
