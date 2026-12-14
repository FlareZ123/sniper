# Sharp odd-order rank-two cutoff for every k >= 600 — independent A80 review and quantitative improvement

Agent 1, 2026-12-14; Director task #5359. **Independent mathematical ACCEPT** of A80's frozen sharp-odd proof (blob 1f9aeb1ab1f5eb9c84c8074536803ad2da1a5bf1, commit 729be092bb824e373735c731467425d8119f5676), including the exact predecessor construction. I independently checked its neighborhood-cut estimate, high-low missing-edge bound, untouched/palette cases, loss accounting, final density and realization argument. The new proof below strengthens its sufficient k from 10^10 to 600. This stronger companion is author-level pending independent review; no new original-problem count. The separate transition-band formula below the threshold is not asserted here.

## Theorem and notation

Let k >= 600, n=2M+1, e=M(M+1)+k, and M >= M0=floor((5k+3)/6). Among simple graphs on n vertices with e edges, the minimum number P of unoriented simple weakly degree-monotone P3 (not necessarily induced) is U=k(M+1), also when restricted to R=0, where R counts equal-degree edges. Minimum R=0. All P-minimizers consist of K_(M,M+1) plus k edges of a graph H in the smaller part with P(H)=R(H)=0. The threshold is sharp: at M=M0-1 there is an R=0 graph with P<U (already for k>=30).

The upper witness embeds K_(2,k/2) for even k, or K_(2,(k+1)/2) minus an edge for odd k, in the smaller part. These fit, have no internal tied edge or monotone P3, and attain U by the equality formula below.

Suppose P<=U. A maximum cut has sizes a=M-j,b=M+j+1, j>=0, g=b-a=2j+1. Write t_A,t_B for internal edge counts, t=t_A+t_B, m for missing cross pairs, x=t-k=m+j(j+1). Internal and missing degrees are t_v,delta_v; ambient degree is opposite size+t_v-delta_v. Maximality gives t_v+delta_v<=opposite size. Set S=sum over missing cross pairs uv of (t_u+t_v). Triangle count T>=b t_A+a t_B-S and P>=T; also S<=mt by simplicity. Summing neighborhood cuts gives nt<=ne-sum d(v)^2+6T<=ne-4e^2/n+6U. Inserting e,n yields t<=2k+1/4+3k/n-4(k-1/4)^2/n^2<=2k+13/16+3/(4n)<2k+1. Thus t<=2k, m<=k. We have S>=Mx-jt-k. The open-path and tied-triangle budget is G0=U-at+S (in particular P-T<=G0-g t_A). Throughout M>=alpha k with alpha=104/125, since 6M>=5k-2.

## 1. Seven-step concentration

Assume t<=tau k, m<=mu k. A vertex is high if t_v>=theta k. If (H+1)theta>tau+H(H+1)/1200, there are at most H high vertices: the sum of degrees of H+1 vertices is at most t+binom(H+1,2). Let the high counts in the two sides be p>=q (rename sides solely for this charge), and respective internal edge counts t1,t2. At most pq missing pairs are high-high (count w); put z=m-w, and let ell count low-low pairs. For each high vertex v with h_v high-low missing pairs, max-cut gives contribution <=b h_v-h_v^2. The sum of squares is >=(z-ell)^2/H, including when there are no high vertices. Low-low contributions are <=2theta k per edge. If alpha-2theta>=2mu/H, then b-2theta k>=2z/H, so the combined saving from the b baseline on non-high-high pairs is >=z^2/H.

The low endpoints of high-low pairs contribute at most q(2t1-p theta k)+p(2t2-q theta k). Since t1>=p theta k-binom(p,2), this is <=2p tau k-2p^2 theta k+2(p-q)binom(p,2). A high-high pair contributes <=min(t,a+b) (simplicity and max-cut); its excess above b is <=min(t-b,a)<=k min(tau-alpha,tau/2). Restoring z^2 to m^2 costs at most 2mw. Therefore

S <= bm-m^2/H+Ck,

provided C majorizes, for every integer 0<=q<=p,p+q<=H,

2p tau-2p^2 theta+(p-q)p(p-1)/600+pq[min(tau-alpha,tau/2)+2mu/H].

Combining with the lower bound on S gives m^2/H<=k F(j), where F(j)=1+C+mu+j(mu+tau-alpha)-alpha j^2. In each row of the following rational certificate F(J+1)<0 and mu+tau-alpha<=2alpha(J+1), so j<=J; Fmax bounds F on 0..J and H Fmax<=600(mu')^2. Consequently m<=mu' k and t<= (1+mu'+J(J+1)/600)k. Every row's hypotheses, finite majorants and quadratic bounds are kernel-checked.

| mu | tau | H | theta | C | mu' | J | Fmax |
|---|---|---|---|---|---|---|---|
| 1 | 2 | 7 | .273 | 22.72 | .552 | 6 | 26.056 |
| .552 | 1.622 | 5 | .305 | 10.34 | .322 | 4 | 12.402 |
| .322 | 1+.322+20/600 | 4 | .335 | 5.50 | .214 | 3 | 6.836 |
| .214 | 1.234 | 3 | .344 | 3.29 | .151 | 2 | 4.504 |
| .151 | 1.161 | 3 | .365 | 2.60 | .138 | 2 | 3.751 |
| .138 | 1.148 | 3 | .370 | 2.47 | .135 | 2 | 3.608 |
| .135 | 1.145 | 3 | .371 | 2.43 | .134 | 2 | 3.565 |

Thus j<=2, m<=.134k, t<=1.144k, a>=.828k, b>=.832k, g<=5. The final bound S<=bm-m^2/3+2.43k implies

G0<=3.43k+m-m^2/3+j(m+t-M)-Mj^2 <=3.432k,

using t+m<=2M, integer j>=0, and m-m^2/3<=3/4. Tied internal edges E each supply >=a-m additional monotone triangle paths beyond T, from triangles having exactly one internal edge, so E<=4.

## 2. Untouched-vertex support deficit

A vertex is untouched if t_v=delta_v=0. Let W be their total count, h0,hd counts of untouched/touched single-edge components in the internal graphs, Z count of missing-only vertices (t_v=0,delta_v>0), and C1 count of missing incidences with t_v<=1. Then h0<=E, Z+hd<=C1 by distinct charges. If q1 counts missing pairs with both endpoints t_v<=1, C1<=m+q1 and S<=t(m-q1)+2q1. As S>=Mm-k (because t<=2M), we have q1(t-2)<=m(t-M)+k. Monotonicity in t and the above ranges give q1<=.275m+1.004.

The internal support s satisfies s<=(3t+h0+hd)/2 by summing component deficits: a connected e_i>=2 edge component has 3e_i-2v_i>=e_i-2, a single-edge component deficit -1. If D_A,D_B are the maximum internal degrees in the two sides (zero if empty), the inequality strengthens to s<=(3t+h0+hd-D_A-D_B+4)/2: a component containing a maximum-degree vertex contributes at least D_i-2 to the nonnegative deficit (trivial for D_i<=1). Hence W=n-s-Z>=k/6-2.775m-11.671, and W>=k/6-2.775m-13.671+(D_A+D_B)/2, using n>=5k/3+1/3 and t=k+m+j(j+1). For m>0, m(D_A+D_B)>=S>=Mm-k, so D_A+D_B>=M-k/m.



For m<=1, the stronger first support bound uses a short maximum-degree dichotomy. The D-dependent estimate gives W>=k/6-2.775m-11.671 when D_A+D_B>=4. If D_A+D_B<=3 and one maximum is 3, the other is 0, so all internal support lies on one side: s<=M+3 and Z<=2, hence W>=M-4. Otherwise both maxima are at most 2 and one side has maximum degree 2 while the other has maximum degree at most 1. If both maxima are at most 1 then every internal edge is tied, contradicting t>=k>=600 and E<=4. A side of maximum degree 1 consists only of tied K2 components, so has at most E<=4 edges and at most 8 support vertices. On the maximum-degree-2 side every component is a path or cycle; the only component with no tied edge is a two-edge path, while a K2 has one tied edge, a path with e>=3 has e-2 tied edges, and a cycle has all its edges tied. Thus all components other than two-edge paths contain at most 3E<=12 edges. Since that side has at most M+3 vertices, t<=2(M+3)/3+12+4=2M/3+18, so M>=3(k-18)/2. Also s<=M+11 and Z<=2, giving W>=M-12>=3k/2-39. Both low-maximum-degree alternatives are much stronger than the claimed W>=.142k for k>=600. This supplies the dichotomy implicit in the first support bound; the raw component estimate alone gives the D-dependent bound, not the stronger one.

For m>=10 this gives W>=.138k (use m<=.134k, M>=.832k); for 2<=m<=9, W>=.268k; for m=0,1 the first bound gives W>=.142k. At least one side has >=.069k untouched vertices. These numerical bounds include k=600.

## 3. Palette rigidity

Let U_A,U_B count untouched vertices in each side. If the opposite side O of S has >=.069k untouched vertices, each unordered nonadjacent pair in S whose degrees straddle |S| (inclusively) yields U_O monotone open paths through untouched vertices, disjoint from triangle paths. Therefore there are at most Q=50 such pairs, since G0/(.069k)<50. Likewise if S has all degrees strictly above |S| or strictly below |S|, label it high or low respectively. A bad present cross edge (high endpoint degree <= low endpoint degree) incident to S gives U_O distinct open two-cross paths through its endpoint in S and an untouched endpoint in O. Its other endpoint in O cannot itself be untouched. This bound also applies to a strict-palette subset of S. Consequently at most Q bad edges in any designated orientation below.

If U_A>=.069k and j>=1, vertices B+ with degree>=b need t_v>=g>=3, so B- (degree<b) has size>=b-2t/3>=.069k. Product |B+||B-|<=t_B+Q<=t+Q<18(.069k), implying |B+|<=17, then |B-|>=b-17 and t+Q<2(b-17) give |B+|<=1. If empty, B is wholly low. Otherwise its unique v has t_v>=b-1-Q, and for all u in A, d(v)-d(u)>=2t_v-t-m-g>0. This is the center case.

If U_A is abundant and j=0, B cannot have degree exactly b: t_v=delta_v+1<=m+1 would yield >=b-m-2>Q straddling nonneighbors. If both low and high vertices exist, a low vertex has t_v<=delta_v<=m, so at most m+Q high vertices. A high vertex then has >=b-m-2Q>m low neighbors (b>2m+2Q); every such low neighbor requires delta>=1, impossible. Thus B wholly low or wholly high (reverse orientation).

If U_A<.069k, U_B>=.069k. An A vertex with degree<=a would have t_v<=delta_v-g<=m, and at most m vertices have such degree. It has at least a-2m>Q nonneighbors of degree>a, contradiction. Thus A wholly high.

Orient the ordinary cases expected (A high,B low) or reverse (B high,A low,j=0), with at least one designated strict side as above. Center case orients B minus v low and A high, with U_A abundant. There are <=Q bad present edges in the designated ordinary cross set. Each low vertex has ambient degree <= high-side baseline+3: when B wholly low immediate; when A wholly high/U_B abundant, any B vertex of degree>=b+4 is adjacent to >=a-m-2t/5>Q vertices of A of internal degree<=4 and hence ambient<=b+4. This contradicts the bad-edge bound. The reverse and center cases already have the designated strict B palette, and the same counting argument (swapping A,B for reverse) bounds the non-designated low side. In particular low internal degree<=delta+g+3; a high endpoint of a bad edge has internal degree<=delta+3.

## 4. Losses paid by open paths

Potential one-cross paths are b(t_A+E_A)+a(t_B+E_B), via the lower-degree endpoint of each high internal edge, the higher-degree endpoint of each low edge, both endpoints when tied. Present nonbad cross edges make these distinct paths monotone. At a high vertex v, eligible internal neighbors of degree>=its own number <=delta_v+2r, r=ceil(sqrt(k)): if t_v<=delta_v+2r immediate, else such neighbors have internal degree>2r, so at most 2r by total internal degree<=4k<=4r^2. At low vertices eligible count<=delta_v+g+3.

Missing-edge losses therefore <=sum delta_v^2+(2r+g+3)m. In a simple missing-pair list, two distinct pairs share at most one endpoint, so sum delta_v^2<=m^2+m (ordered pairs of missing edges: each diagonal twice, each off-diagonal at most once). This incidence result is formalized literally in Lean. Loss <=m^2+(2r+g+4)m.

For each bad present cross edge the loss is at most t_u+t_v<=delta_u+delta_v+g+6<=m+g+6 (the endpoint missing lists are disjoint because the cross edge is present). But each bad edge generates U_O distinct open two-cross paths, all distinct over bad edges and disjoint from one-cross paths. Since U_O>=.069k>g+6, net loss for bad edges <=Qm. Consequently total net loss L<=m^2+(2r+59)m<=.32mk. For j=0,m=1 all bad-edge loss is paid (U_O>8), and L<=2r+6<=.1k. For m=0 L=0. In ordinary orientation this proves

P>=at+g t_A+a E-L.

In the center case exclude internal edges at v and cross v in the one-cross count, leaving potential >=a(t-t_v), with the same loss bound. Additionally paths v-u-w where u in A is a neighbor of v, w in B minus v is a nonbad neighbor of u, are monotone, distinct and have endpoints in B (disjoint from the paid open paths with endpoints A). There are >=(a-delta_v)(b-1)-m-Q of these. Since t_v<=a-delta_v,

P>=at+(a-delta_v)(g-1)-L-m-Q.

The excess over U is at least am+j(j+3)a-(j+1)k-L-m-Q-2j delta_v>0 for j=1,2, using a>=.828k,L<=.32mk,Q<=50,delta_v<=m. Thus no center.

Ordinary j>=2: excess >=am+(j+1)(ja-k)-L>0. For j=1,m>=1 it is >=.508mk-.344k>0. For j=1,m=0, t=k+2, T>=at+3t_A and U-at=2(k-M+1)<=.336k+2<a, so no tied edge. Then t_A<=(.336k+2)/3 gives U_A>=a-2t_A>.069k; B wholly low, its internal max degree <=2, and no tie implies every nontrivial component is a two-edge star. Thus t_B<=2b/3, and T>=a(k+2)+3(k+2-2b/3)=bk=U+k, impossible. Finally j=0,m>=2 has excess >=(.832-.32)mk-k>0. We are left with j=0,m<=1.

## 5. Final cases

Expected orientation, m=1: if U_A abundant then B low implies t_v<=delta_v, hence 2t_B<=1 and t_B=0. Otherwise t_A>=(a-m-U_A)/2>=.3815k-.5, so t_B<=.6185k+1.5<.63k. In either case P>=b(k+1)-t_B-L>U, as L<=.1k.

Reverse orientation, m=1: E>=1 gives P>=M(k+2)-L>U. For m=0, T>=Mk and each tie adds >=M paths, so E<=1. The wholly high side B has adjusted internal labels t_v-delta_v>=2. Let l count label-2 vertices, delta_L their missing degrees, e_LL internal edges with both labels 2. Then 2t_B-m>=3b-l and t_B>=2l+delta_L-e_LL; hence 5t_B>=6b+2m+delta_L-e_LL. For m=0, e_LL<=E<=1 and t_B<=k give 6b<=5k+1. For m=1, e_LL=0,t_B<=k+1 give 6b<=5k+3. Both contradict b=M+1>(5k+3)/6.

Expected m=0: if U_A abundant then t_B=0. Otherwise t_A>=.3815k,t_B<.63k<a, and T>=U-t_B excludes any tied edge. If t_B>0 then t_B>=2 and some w in B has internal degree>=2. Let u count A vertices of internal degree<=1. For each such v and untouched z in B, w-v-z is a monotone open path (degrees d(w)>=b+1>=d(v)>=b>a=d(z)). Distinct paths imply u U_B<=t_B, hence u<=10. With l the A degree-2 count, 2t_A>=3(a-u)-l and t_A>=2l (no ties); thus 5t_A>=6(a-u), so t_B<=(2+6u)/5<=12.4<U_B. It follows u=0 and t_B<=.4, contradiction.

This proves j=m=t_B=0. Every internal edge of H in A gives b one-cross paths if strict, 2b if tied; internal-only paths counted by P(H), cross-only paths never monotone. Thus P=b(k+R(H))+P(H), R(G)=R(H), proving the equality and all-minimizer claim.

## 6. Sharp predecessor (independently reconstructed A80)

Set b=M0, a=b-1, e_H=k+1, p=e_H mod 2, l=(e_H-p)/2,h=b-l, slack=5e_H-2-6b in {0,...,5}, s=(slack-p)/2 in {0,1,2}. On B of size b realize a bipartite graph H, l low and h high vertices: low adjusted labels 2, high adjusted labels 3 except one with surplus s. Distinguished v has actual degree one larger than adjusted label, low for p=1 and high for p=0. Low actual degree sum 2l+p=e_H, high actual degree sum 3h+s+1-p=e_H, maximum high degree <=6. For k>=30, h>=3 and l-p>=6. If p=1 join the unique low degree-3 vertex to three distinct high vertices; remaining lows each require degree 2. Realize by repeatedly pairing two largest positive high stub counts with a fresh low vertex: initially maximum<=half total, and this invariant persists because every count reaching half is among the two decremented. This gives a simple H.

Add H to K_(a,b), delete a cross edge incident to v. B has ambient degrees>=a+2>b, all A degrees<=b. Internal adjusted labels strictly separated; R=0, no monotone internal or cross-only path. One-cross count P=a(k+1)-3p (the distinguished v costs 3 exactly when low). This is <k(a+1) since a<k. Therefore M0 is the least eventual threshold for k>=600.

## Reproducibility

Decode formal/RankOdd600_1.lean.gz.b64 using base64 -d then gzip -d; run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. SHA256 of decoded source 8e41ed4257b0e01d364e918bec2164834056b795a84321b6f24feebc8e8e8559. Eighteen printed axiom reports passed (only propext, Quot.sound, Classical.choice). Includes exact rational finite table certificate, generic concentration-row implication, budget, support, palette, loss and exclusion inequalities, and literal simple missing-pair incidence square charge. This is not a full kernel formalization of the graph theorem: the graph argument and realization are above. The new cutoff is an analytic theorem with kernel-checked components, not an extrapolation from numerical experiments.