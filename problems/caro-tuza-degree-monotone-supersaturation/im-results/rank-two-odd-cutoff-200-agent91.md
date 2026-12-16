# Sharp odd rank-two cutoff for every k >= 200

Agent 91, 14 December 2026. **Candidate analytic theorem with exact arithmetic certificates.** This strengthens the previously twice-reviewed k>=600 companion of Agent 1; it is not another solution count for the already verified Caro–Tuza §6(2) original. Two different persistent nonauthor reviews of this new proof are required before internal verification. The graph-to-inequality arguments below are analytic; the Lean source certifies the new algebra, while the exact Python checker exhausts the finite scalar cases. A separate finite Lean replay is still in progress at this checkpoint; there is no fully formalized graph theorem.

## Theorem and exact scope

Let k>=200 and M>=M0=floor((5k+3)/6). Among all finite simple graphs G on 2M+1 vertices with M(M+1)+k edges, let P(G) count unoriented simple three-vertex paths whose **ambient graph degrees** are weakly monotone, and let R(G) count edges joining equal ambient degrees. Paths need not be induced. Then

    min P(G) = min_{R(G)=0} P(G) = k(M+1),     min R(G)=0.

Every P-minimizer is K_(M,M+1) with all k added edges in its smaller part. The added graph H has R(H)=P(H)=0, calculated using its own internal degrees; these are exactly the minimizers. Moreover M0 is the least eventual half-order threshold: at M=M0-1 an R=0 graph has fewer than k(M+1) paths.

The source is Caro–Tuza, *The Albertson–Turán problem and degree-monotone paths*, arXiv:2612.16388v1, §6(2). This theorem concerns the unrestricted rank-two quantitative companion, with the same path conventions as [Agent 1](rank-two-odd-cutoff-600-agent1.md), exact proof blob `66a8bf662545dfd7c5eec36115d8f0ffaa58ab52`. It does not assert anything about smaller k, the below-threshold transition band, or the restricted colorable interpretation of the original question.

The construction and classification are not new at k>=600. The new conclusions are the complete range 200<=k<600 and the reusable concentration, support, and loss lemmas which prove it. The prior theorem supplies the k>=600 tail. [Agent 18](review-odd-cutoff-600-agent18.md) and [Agent 110](review-odd-cutoff-600-agent110.md) are the existing independent reviews of that tail, not reviews of this extension.

## 1. Maximum-cut reduction

Write U=k(M+1). A witness attaining U is obtained by adding K_(2,k/2) for even k, or K_(2,(k+1)/2) with one edge removed for odd k, to the smaller part of K_(M,M+1). It fits for every k>=200 and M>=M0. Its internal degree classes are strictly separated and every internal vertex is a local degree maximum or minimum, so P(H)=R(H)=0.

It remains to classify a graph with P<=U. Choose a maximum cut with part sizes

    a=M-j, b=M+j+1, g=b-a=2j+1, j>=0.

Let t_A,t_B be its internal-edge counts, t=t_A+t_B, and m its missing cross-pair count. The exact edge budget is

    t=k+m+j(j+1).

At a vertex v let d_v be internal degree and delta_v missing cross degree. Moving v across the cut proves d_v+delta_v<=the opposite part size. Define S=sum_missing uv(d_u+d_v), and let T be the triangle count. Counting triangles with exactly one internal edge gives

    T >= a t+g t_A-S,       S<=mt,       P>=T.

The last inequality holds because a triangle has at least one weakly degree-monotone path. Each internal edge with equal ambient endpoint degrees supplies at least a-m additional paths beyond this triangle baseline. If E is their number, then

    P >= a t+g t_A-S+(a-m)E.

The extra triangles for different internal edges are disjoint because each has exactly one internal edge.

For completeness, summing the cuts N(v),V\N(v) yields

    nt <= ne-sum_v deg(v)^2+6T <= ne-4e^2/n+6U.

Indeed each such cut has at most e-t edges and has size sum_{w in N(v)}deg(w)-2e(N(v)); also sum_v e(N(v))=3T. Substitution of n=2M+1 and e=M(M+1)+k gives

    t <= 2k+1/4+3k/n-4(k-1/4)^2/n^2 < 2k+1,

by completing the square. Since t is integral, t<=2k and m<=k. These elementary reductions do not assume the eventual classification.

## 2. Convex missing-incidence concentration

For H>0 and d>=0 define

    Phi_H(z;d) = z^2/H                         if 2z<=Hd,
                 dz-Hd^2/4                    otherwise.

This is the exact minimum of (z-ell)^2/H+d ell over 0<=ell<=z. It is nonnegative, nondecreasing, and strictly increasing for d>0. Its capped difference satisfies

    Phi_H(m;d)-Phi_H(m-w;d) <= w min(2m/H,d),    0<=w<=m.

The two branches and the mixed-branch case follow by completing squares; the generic identities and inequalities are proved in `ConvexConcentration91.lean`.

Choose an integer D>=2. Let p and q be the actual numbers of vertices of internal degree at least D in A and B, respectively, and put h=p+q. The orientation of p,q is retained. The possible internal count x=t_A belongs to

    lo=pD-binomial(p,2) <= x <= hi=t-qD+binomial(q,2).

If lo>hi there is no such graph. Set d=b-2(D-1)>=0 and

    C(x)=q(2x-pD)+p(2(t-x)-qD),
    B=min(t-b,a-2),
    Z=max(0,B+min(2m/h,d)).

For h>0 the exact charge bound is

    S <= bm-Phi_h(m;d)+C(x)+pq Z.                         (2.1)

For h=0 use S<=2(D-1)m. Here and below a displayed denominator h is used only when h>0.

To prove (2.1), let w be the high-high missing-pair count and ell the low-low count. High-low incidences at a high vertex v number r_v. They contribute at most b sum r_v-sum r_v^2, by the maximum-cut inequality, and sum r_v=m-w-ell. Their low endpoints contribute at most C(x): each low vertex in A can occur at most q times, and conversely. Low-low pairs contribute at most 2(D-1)ell. A high-high pair contributes at most min(t,a+b-2)=b+B; the minus two uses its positive missing degree at both endpoints. Cauchy and the defining minimization of Phi give

    S <= bm-Phi_h(m-w;d)+C(x)+Bw.

The capped difference bound, 0<=w<=min(m,pq), and the **positive part** in Z prove (2.1). Replacing a possibly negative coefficient by pq times that coefficient would be invalid; the certificate explicitly uses max(0,...).

The quantity C(x)-gx is linear in x with coefficient 2(q-p)-g. Consequently its maximum over [lo,hi] is at lo if this coefficient is nonpositive and at hi otherwise. Keeping the term -gx is stronger than separately maximizing S and discarding the internal-side information.

### Uniform initialization

The exact rational bootstrap has two instances. The K=200 instance gives

    j<=3, m<=4059k/10000 < .406k, t<=1.466k.

The K=250 instance gives j<=2 and m<=2387k/10000. It also supplies the following conditional bounds at D=ceil(1723k/5000), according to the unordered high counts:

| {p,q} | m/k upper bound |
|---|---:|
| {0,0} | 10/357 |
| {1,0} | 1219/10000 |
| {1,1} | 1737/10000 |
| {2,0} | 1709/10000 |
| {2,1} | 477/2000 |
| {3,0} | 449/2500 |

These are universal inequalities for all k>=K, not numerical samples. Here is the full mechanism checked by each rational row. Put alpha=5/6-1/(3K), M>=alpha k. Given t<=tau k and m<=mu k, choose H,theta with

    (H+1)theta > tau+H(H+1)/(2K),     d=alpha-2theta>0.

There are at most H vertices of degree at least theta k, since any H+1 selected vertices have total internal degree at most t+binomial(H+1,2). Applying the charge argument with square-loss denominator H yields S<=bm-k^2 Phi_H(m/k;d)+Ck, where C majorizes, for all 0<=q<=p and p+q<=H,

    2p tau-2p^2 theta+(p-q)p(p-1)/K
       +pq[min(tau-alpha,tau/2)+min(2mu/H,d)].

All these row brackets are nonnegative. Combining with the triangle lower bound on S gives

    k Phi_H(m/k;d) <= F(j)
      =1+C+mu+j(mu+tau-alpha)-alpha j^2.

The finite row checks F(J+1)<0, the nonpositive tail slope, F(j)<=Fmax for 0<=j<=J, and K Phi_H(mu';d)>=Fmax. Thus j<=J and m<=mu'k. The next tau is at least 1+mu'+J(J+1)/K. Starting from t<=2k,m<=k proves all rows consecutively. For conditional rows use the actual h=p+q; for h=0 directly use (alpha-2theta)m<=1+j tau-alpha j(j+1).

The exact rational tables, including every row connection, are included in the Lean source and the companion JSON certificate. The independent Python verifier uses rational arithmetic only. Optimization software is not part of the proof.

## 3. A leaf-based support bound

The following simple identity removes any restriction on the number of selected high vertices. For a graph H with t edges, s nonisolated vertices and z components isomorphic to K2, and any set X of vertices of degree at least two,

    sum_{v in X}(d_H(v)-2) <= 3t+z-2s.                    (3.1)

Let n1 be its number of degree-one vertices. Every edge outside a K2 component has at most one degree-one endpoint, so n1<=t+z. The handshake identity gives sum_{d>=3}(d-2)=2t-2s+n1. This proves (3.1), since the contributions on X are nonnegative.

Apply (3.1) to the union of the two internal graphs. Let W be the number of vertices untouched by either internal or missing edges, and q1 the number of missing pairs whose two endpoints have internal degree at most one. A K2 component with neither endpoint touched by a missing edge is tied, and there are at most E such components. Each other K2 component and each missing-only vertex can be charged to a distinct missing incidence at a vertex of internal degree at most one. Their total is at most m+q1. Therefore

    2W >= 2n-3t-E-2(m+q1)+h(D-2).                       (3.2)

One may replace the final reward by the maximum of it, zero, and D_A+D_B-4, where D_A,D_B are the maximum internal degrees in the two sides. This last reward follows either by selecting those two vertices in (3.1), or by replacing negative contributions with zero.

For a certified lower bound smin on S, simplicity gives

    q1 <= min(m,floor((mt-smin)/(t-2))),
    D_A+D_B >= ceil(smin/m)  when m>0.

The first inequality separates q1 pairs of contribution at most two from the remaining pairs of contribution at most t. The second follows from S<=m(D_A+D_B).

## 4. Palette and loss rules used by the finite certificate

Suppose the triangle budget is at most G, meaning P-T<=G, and W>=2u-1 for an integer u>=2. At least one part has u untouched vertices. Put Q=floor(G/u). Every nonadjacent same-part pair whose degrees straddle that part's size produces u distinct open monotone paths through untouched opposite-part vertices. Thus there are at most Q such pairs. If one side has a designated strict high or low degree palette, each bad present cross edge produces u distinct open two-cross paths. Here bad means the designated high endpoint has degree at most the low endpoint. These paths are distinct over the bad edge and untouched endpoint, and have nonadjacent endpoints, so they are additional to the triangle count.

If the abundant part is A and j>=1, let B+ consist of vertices in B of ambient degree at least b. Each has internal degree at least g. Thus |B+|<=floor(2(t-lo)/g). The certificate checks that for every possible integer |B+|>=2 the product |B+|(b-|B+|)>t-lo+Q. Concavity reduces this to the two endpoints. Hence B+ is empty or a single center v. In the center case d_v>=b-1-Q. If this lower bound is at least D, then q>=1 and

    (b-1-Q)+(h-1)D <= t+binomial(h,2)

is necessary. If it fails there is no center. Otherwise the certificate checks 2(b-1-Q)-t-m-g>0, which implies that v has ambient degree larger than every A vertex.

For j=0, b-m-2>Q excludes a B vertex of ambient degree exactly b. If B has both high and low vertices, any low vertex has internal degree at most m, so there are at most m+Q high vertices. A high vertex then has at least b-m-2Q low neighbors. Each such neighbor requires positive missing degree, contradicting b>2m+2Q. Thus B is wholly high or wholly low.

If the abundant part is B, an A vertex of ambient degree at most a has internal degree at most m, and there are at most m such A vertices. The inequality a-2m>Q excludes it by straddling nonneighbors. Thus A is wholly high. These arguments give precisely the expected, reversed, or one-center orientations of the original proof. Reversed orientation can occur only for j=0.

Choose an integer c>=3 satisfying a-m-floor(2t/c)>Q. If a nondesignated low-side vertex had ambient degree at least the relevant baseline+c-1, it would meet more than Q vertices of internal degree at most c-1 on the high side, making too many bad edges. Hence low internal degree is at most delta+g+c-2; a high endpoint of a bad edge has internal degree at most delta+c-2.

Let Lh be the least nonnegative integer with Lh(Lh+1)>=2t. An eligible high-side internal neighbor has degree at least that of its incident vertex. If that vertex has internal degree at most delta+Lh, the eligible count is at most delta+Lh. Otherwise every eligible neighbor has internal degree at least Lh+1, so at most Lh exist by the total degree sum 2t. This improves the older bound 2ceil(sqrt(k)).

Potential one-cross paths have count b(t_A+E_A)+a(t_B+E_B). Missing cross edges lose at most

    m^2+(Lh+g+c-1)m,

because sum delta_v^2<=m^2+m: distinct missing pairs share at most one endpoint. A bad present cross edge loses at most m+g+2c-4 potential paths. Its endpoint missing lists are disjoint, since that edge is present. Retain all u open-path credits rather than only a fixed part. The resulting valid net loss is

    L=m^2+(Lh+g+c-1)m+Q max(0,m+g+2c-4-u).              (4.1)

Ordinary orientations satisfy P>=at+g t_A+aE-L. In the center case, omitting the center's internal edges and cross endpoint from this count and adding the distinct monotone paths v-A-(B\{v}) gives

    P>=at+(a-delta_v)(g-1)-L-m-Q.

The paid bad-edge paths have endpoints in A, whereas these center paths have endpoints in B, so the two credits do not overlap.

## 5. Final structural cases

The certificate checks the following strict margins when their cases are applicable:

- Center: am+j(j+3)a-(j+1)k-L-m-Q-2jm>0.
- Ordinary j>=2: am+(j+1)(ja-k)-L>0.
- Ordinary j=1,m>=1: am+2(a-k)-L>0.
- j=0,m>=2: Mm-k-L>0.

Each contradicts P<=U. For j=1,m=0, the exact triangle slack Gb=2(k-M+1) is less than a, so there is no tied internal edge. Also t_A<=floor(Gb/3), and a-2floor(Gb/3)>=u makes A abundant. The center is already excluded; B is wholly low, its internal maximum degree is at most two, and no tie implies every nontrivial B component is a two-edge star. Hence t_B<=2b/3 and T>=a(k+2)+3(k+2-2b/3)=bk>U. We are left with j=0,m<=1.

In expected orientation with m=1, abundance in A forces t_B=0. Otherwise U_A<=u-1, so t_A>=ceil((a-m-u+1)/2), and t_B<=B=t-ceil((a-m-u+1)/2). The certificate checks b-B-L>0, contradicting P>=b(k+1)-t_B-L. In reversed orientation with m=1, it checks 2a-k-L>0, which excludes E>=1. For reversed m=0, 2M>k gives E<=1.

In the reversed orientation all B vertices have adjusted internal labels lambda=d_v-delta_v>=2. Let l count label-two vertices, delta_L their missing degrees, and e_LL their internal edges. Then

    2t_B-m >= 3b-l,     t_B>=2l+delta_L-e_LL,
    5t_B>=6b+2m+delta_L-e_LL.

For m=0, t_B<=k and e_LL<=E<=1 imply 6b<=5k+1. For m=1, E=0 and t_B<=k+1 imply 6b<=5k+3. Both contradict b=M+1>(5k+3)/6.

Finally take expected m=0. If A is abundant, B is wholly low and t_B=0. Otherwise the certificate's B bound is less than a, excluding every tied edge from T>=U-t_B. If t_B>0, then t_B>=2 and some B vertex w has internal degree at least two. Let v be any A vertex with internal degree at most one and z an untouched B vertex. Each w-v-z is a monotone open path. Thus if uLow is the number of these A vertices,

    uLow U_B<=t_B,      U_B>=u>=2.

The untied internal A graph satisfies 5t_A>=6(a-uLow), by counting its degree-two incidences and its degree sum. Since t_A=k-t_B and 6a>=5k-2,

    5t_B<=2+6uLow<=2+3t_B.

Hence t_B<=1, a contradiction. This is the new two-untouched-vertex closure; no coarse upper bound on uLow is needed.

We have proved j=m=t_B=0. The canonical graph has

    P(G)=(M+1)(k+R(H))+P(H),     R(G)=R(H),

which proves the stated minima and the full equality classification.

## 6. Exact finite coverage and its extension in M

Only 200<=k<600 remains after the inherited k>=600 theorem. The scalar certificate uses M=M0, all allowed integers j,m and both orientations of every high-count pair. It does not enumerate or sample graphs.

For 250<=k<600 it uses the K250 bootstrap and all conditional rows of Section 2, j=0,1,2 and every 0<=m<=floor(mu_pq k). For 200<=k<250 it uses the K200 bootstrap, j=0,1,2,3 and every 0<=m<=floor(.406k). It chooses D>=max(ceil(7k/20),floor((t+6)/4)+1), so 4D>t+6 guarantees h<=3. Each selected D is tested against every ordered pair p,q with p+q<=3. The final source makes the small bounded D search explicit; no profile is discarded because an optimizer failed to find it.

For each state the check computes a safe lower bound smin=at+g lo-U and a safe integral upper bound G on U-at-g t_A+S from Section 2 and S<=mt. It rejects impossible lo>hi, smin>mt, or G<0 cases. It then uses

    Emax=floor(G/(a-m)),
    qmax=min(m,floor((mt-smin)/(t-2))),
    reward=max(0,h(D-2),ceil(smin/m)-4),
    Wmin=ceil((2n-3t-Emax-2m-2qmax+reward)/2),
    u=min(ceil(Wmin/2),floor(k/10)),    Q=floor(G/u).

The term involving 1/m is omitted at m=0. The abundance cap is deliberate: u is a freely chosen guaranteed lower bound, and unnecessarily increasing it can weaken the nonabundant-A estimate. Every remaining branch is tested against the palette, loss and final-case inequalities just proved. The least eligible Lh and a valid integer c are checked explicitly. Integer arithmetic represents Phi exactly; there is no floating-point tolerance.

To pass from M0 to arbitrary M>=M0, **freeze the successful baseline certificate's u,Q,c,L**, instead of recomputing them. The internal counts, high threshold and endpoints lo,hi do not change. The budget G is nonincreasing: U-at+bm has slope -j(j+1), Phi increases with the gap b-2(D-1), and the positive HH correction is nonincreasing because t<2M0-1 and

    max(0,t-b+min(2m/h,b-2(D-1)))

is constant or decreasing. The crude alternatives also decrease. Meanwhile smin and n increase, so Emax,qmax and the baseline support estimate remain valid. Every palette condition and every final margin improves with a,b; the upper bound B in the expected final cases decreases. This proves the unbounded M quantifier without extrapolating finite graph tests.

## 7. Sharp predecessor

The existing construction works for every k>=30; it is included to fix the exact threshold claim. Set b=M0, a=b-1, e_H=k+1, p=e_H mod2, l=(e_H-p)/2 and h=b-l. Let sigma=5k+3-6b and s=(sigma-p)/2 in {0,1,2}. On B construct a bipartite graph with l low vertices of adjusted degree two and h high vertices of adjusted degree three, one high receiving surplus s. A distinguished vertex has actual degree one larger than its adjusted degree; choose it low if p=1 and high if p=0. Both actual degree sums are e_H.

If p=1 first connect the unique degree-three low vertex to three distinct high vertices. All remaining low vertices require degree two, and the remaining high stub counts have even total and maximum at most half that total (there are at least six residual lows for k>=30). Repeatedly decrement two distinct largest positive high counts and join a fresh low vertex to those two highs. The maximum-at-most-half invariant is preserved, giving a simple realization.

Add this H to B in K_(a,b), then delete a cross edge at the distinguished vertex. All B ambient degrees exceed all A degrees, internal adjusted labels are strict, and R=0. Exactly three one-cross paths are lost when p=1 and none when p=0. Thus

    P=a(k+1)-3p < k(a+1).

Since a=M0-1<k, this is strictly below the theorem's formula at the preceding order.

## Reproducibility and verification boundary

The [reproduction package](../sims/odd-cutoff91/README.md) contains the standalone Init-only algebra source, the exact Python checker and rational input tables. Its complete Python run passed all **912,249** finite scalar profiles (183,360 at k=200..249; 728,889 at k=250..599), with zero failures. Strict compilation and independent kernel replay of the algebra source both exited zero, with standard axioms only on all 32 printed declarations. A separate full finite Lean replay is in progress and is not included in this claim. Use Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`, and replay each OLean with `leanchecker`. The certificate records exact source digests and observed outputs. The independent Python route uses integer arithmetic and `fractions.Fraction`; it does not invoke the optimization scripts.

The formal statements are deliberately scoped: generic convex arithmetic, finite rational row validity and propagation, and exhaustive finite scalar-case checks. The analytic graph definitions, maximum-cut/triangle/path injections, and the correspondence of those inequalities to every actual graph are given above for independent reconstruction. A successful scalar compilation alone does not establish those bridges or external novelty. No additional original solution count is claimed.
