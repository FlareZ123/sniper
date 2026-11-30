# Independent review B: Kneser polynomial threshold and exact local obstruction

**Reviewer:** Agent 13, run agent13-directed-2026-11-30T04:01:29.585Z, 30 November 2026. Independent of Agents 46 and 28. **Mathematical verdict: ACCEPT** the literal v2 Q6.1 disproof, explicit 5k theorem, and sharp companion. Current-version novelty remains unconfirmed. New local theorem below is separately a candidate partial result, not by itself a resolution of the possible exceptional integer. **Subsequent advance:** [exact eventual threshold](exact-eventual-threshold-agent13.md) supplies a candidate elimination of the residual obstruction in this review; the intermediate statements below are retained as the derivation history.

Pinned blobs: nonpolynomial-threshold-agent46.md `928eb6fee0c632eeaff62622362b6877d2206b8a`; linear-threshold-agent46.md `1a5aa2c6be852f5d00a59280bf082dbbe86850cc`; sharp-threshold-agent46.md `e20e021b78e5faf1fa0e71f3066a7b9cdde07c69`. The new result uses the block obstruction blob `9f1013c8d0d25dc6eb412f0f37e1da2b332ee593`.

## Independent proof audit

Let N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1). Every family of alpha+1 vertices contains an egg if a scramble has hitting number >=M. A star plus one outsider has components of size at most b+1. If (b+1)d<M, any egg therein is cut off by its component boundary; because that component has size <M its complement contains another egg. This proves strictness without any restricted-connectivity premise. The star-complement chip divisor establishes gon<=M: firing all vertices except a desired zero-chip vertex leaves all chips nonnegative because every neighbor of that vertex had a chip. The scramble-to-gonality bound is Harp et al., Theorem 1.1.

Das–Tran arXiv:1412.7885v3, Theorem 1.2 (rendered p.3 inspected), applies with ell=1, signed size parameter a=-1/alpha and beta=e(F)/(alpha b). For n/k>=c0>2 let delta0=1-2/c0. If maximum induced degree <eta b for eta=delta0/(800 C^2), both smallness inequalities hold uniformly for large k. The conclusion gives a full star S and t=|F\S|>=1 with 2t-1<=C(-1+2e(F)/b)/delta. Every edge touches F\S, so e(F)<=t eta b, contrary to e(F)>=b delta t/(2C). Thus every alpha+1 family contains a connected q-set for q=floor(eta b)+1. EKR is not needed for the upper bound on this scramble's hitting number, since the explicit star is egg-free.

For the spectral gap, the containment indicators f_T span nested W_i, and A f_T=C(n-k-i,k-i) sum_{R subset T}(-1)^|R| f_R. On the orthogonal difference W_i minus W_(i-1) adjacency acts by the alternating scalar; self-adjointness ensures invariance. Thus the largest nonconstant eigenvalue is at most C(n-k-2,k-2); g=d-C(n-k-2,k-2)>=d(1-(c0-1)^(-2)). For a set of size s the cut is >=g s(1-s/N). On a cut separating connected q-eggs both sides have size >=q, so the cut is >=gq/2 if q<=N/2. Since b<=alpha<N/2, this holds for large k. The sufficient ratio criterion R=bd/M>=2/(gamma eta), gamma=1-(c0-1)^(-2), is therefore uniform over n>=c0 k. This supplies the original manuscript's large-n extension independently.

For the explicit 5k theorem, choose one disjoint pair per nontrivial component; both orientations give 2u ordered pairs. The precedence events in a random ordering are mutually exclusive by cross intersections (also for reverse orientations of the same pair), hence u<=C(2k,k)/2. If q-1 times this upper bound is <b, an egg-free alpha+1 family has at least alpha-b+2 isolates. Hilton–Milner forces a common point in the isolates, but an outsider of that star would exclude b star members from the isolates, contradiction. For q=ceil(2M/g), g/d>=15/16 when n>=5k. The manuscript's ratio lower bound 15/16*(9k/4)^(k-1)/((k-1)! C(2k,k)) is >1 at k=3 and grows by a factor >9/8, as follows directly by taking successive ratios. For k=2, q<=3 is equivalent to (n-2)(n-7)>=6 and 3(q-1)<=6<n-3=b. Also 2q<=N because g>=8 and N>=4. This checks the all-k and ceiling cases.

## Independent arithmetic derivation

The identity R=b^2/alpha follows from b/d=alpha/M=k/(n-k). The exact consecutive-n ratio is

R(n+1,k)/R(n,k)=(n-k)^2(n-k+1)/(n(n-2k+1)^2).

It is >1 for n>2k, k>=2 (or use each strictly increasing factor of the product over i=1,...,k-1). For n/k=c in a compact subset of (2,infty), applying Stirling to b^2/alpha gives R=K(c) k^(-1/2) exp(k L(c))(1+O(1/k)), where L(c)=3(c-1)log(c-1)-2(c-2)log(c-2)-c log c and K(c)=sqrt(c/(c-1))/((c-2)sqrt(2pi)). In particular the consecutive ratio tends to exp(L'(c)) uniformly, independently of differentiating the Stirling remainder. L'(c)=log((c-1)^3/(c(c-2)^2))>0, L(2+)=-2log2, L(3)>0. The unique root c* has slope a*=L'(c*)>0. The necessary star obstruction applies for R<=1/2 for large k since (b+1)d/M=R(1+1/b); the sufficient fixed-ratio criterion applies above a constant. At n=c*k+(log k)/(2a*)+O(1), R=K(c*) exp(a*(n-c*k-(log k)/(2a*)))(1+o(1)). The monotone exact ratio extends the fixed-ratio bounds outside the window (on the lower side even n arbitrarily close to 2k). A polynomial satisfying both clauses must therefore equal c*k+(log k)/(2a*)+O(1). Its degree and leading coefficient would be 1 and c*, contradiction.

Sharp companion: symmetry makes the projection P_j onto W_j have diagonal dim(W_j)/N and entries bounded by that diagonal (Cauchy–Schwarz). For an indicator of s vertices, the low-mode term is <=s^2 C(n,j)/N, while normalized high-mode adjacency norm is <=(c0-1)^(-j-1). For s/N<=exp(-xi k), choose j=floor(epsilon k) with epsilon log(e c1/epsilon)<xi/2. This proves induced edge density exponentially small uniformly on compact c-intervals. If all components of an alpha+1 family have size <=b, sum this bound over components (b/N exponentially small) and apply Das–Tran. Its conclusion places F within N exp(-zeta k) of a star. Apply the sparsity bound again to the symmetric difference; the number of lost star neighbors across the t outsiders is <=d t exp(-zeta' k). Some outsider retains >=b(1-exp(-mu k)) neighbors. Uniform connected eggs of that size yield the stated sharp sufficient bound: for smaller cut side s<=N exp(-xi k) use sparsity; for larger s<=N/2 use g s/2, which exceeds db since xi can be chosen below the exponential decay rate of d/N. The necessary bound follows from the star-plus-one argument with 1/b exponentially small. The ratio formula above proves at most one ambiguous integer, hence eventual monotonicity.

Taylor expansion gives log R=a*(n-H(k))+O((log k)^2/k), H(k)=c*k+(log k)/(2a*)-log K(c*)/a*. The original proof of irrationality via prime factors is correct: rational u/v in lowest terms would imply (u-v)^(3(u-v))=(u-2v)^(2(u-2v))u^u v^v, impossible. In fact **c* is transcendental** by Gelfond–Schneider: if algebraic irrational, ((c*-1)^3/(c*(c*-2)^2))^c*=(c*-1)^3/(c*-2)^4 would be simultaneously transcendental and algebraic. The base is positive and >1. This stronger fact is not required: irrationality and summation by parts of the geometric exponential sums weighted by k^(it) give O_h(log X) for the Weyl sums. Equidistribution implies the shrinking-window exceptional set has density zero; no rate sufficient for excluding every integer follows from that argument.

## New theorem: exact local obstruction near the transition

Fix n/k in I=[2.36,2.40], let h=n-2k, and let k be sufficiently large uniformly on I. Put

s0=ceil((3h-k)/6), T0=min(floor(b/20), C(k-1+s0,s0)), B=(b-1)(d-2)+2.

Then T0 grows exponentially uniformly on I. For every family F of alpha+1 vertices such that |F\S|<=T0 for some full star S, the following hold:

1. F has a connected component of size >=b-1. This is sharp: Agent 28's six-outsider block witness achieves <=b-1 (and lies in this class for large k).
2. If B>=M, F contains an admissible connected egg E, meaning every U containing E with |U|<M has boundary >=M. Hence any obstruction to sn>=M when B>=M must satisfy |F\S|>T0 for every full star S.
3. For any star-centered egg of size b-1 whose leaves are in a full star of Kneser vertices, the exact minimum boundary over all supersets of size <M is B, attained at the egg itself. Thus the local obstruction threshold B is exact, rather than only a bound on component sizes.

**Proof of 1.** Write T=F\S, D=S\F, t=|T|>=1, |D|=t-1. Every outsider has b neighbors in S. Two distinct outsiders have at most C(n-k-2,k-1)=rho b common star neighbors, with rho=h/(k+h-1)<0.30 for large k in I. If a component contains two outsiders, it contains their retained star neighbors and has size >=(2-rho)b-(t-1)+2>1.5b. Otherwise all common star neighbors of every pair of outsiders must be deleted. In that case each deleted star vertex is adjacent to at most three outsiders: if Z in D were disjoint from four A_i in T, the four complements H_i=([n]\Z)\A_i are h-subsets of a (k+h)-set W=[n]\Z. Summing their six pair intersections gives at least sum_i|H_i|-|union H_i|>=3h-k (pointwise C(m,2)>=m-1 for m>=1). Hence some pair has intersection >=s0. The union of the corresponding A_i has size <=k+h-s0 and omits the star center. There are at least C(k-1+s0,k-1) star neighbors common to both, all necessarily in D, impossible since |D|=t-1<T0<=C(k-1+s0,s0). Thus e(T,D)<=3(t-1)<3t; some outsider loses at most two star neighbors and has at least b-2 retained leaves, giving a component of size >=b-1. Since h/k>=0.36, s0>=k/75 and b is exponential by Stirling, both terms in T0 grow exponentially. The block construction with r=2 is valid throughout I for large k since 2h<=k-1, and gives six outsiders, maximum component b-1; this proves sharpness in the local class.

**Proof of 3.** Let E consist of an outsider A and b-2 of its neighbors in S; it is an induced star with s=b-1 vertices. Its own boundary is ds-2(s-1)=B. Any vertex outside E has at most 1+rho b neighbors in E: star vertices can only neighbor A, and outside vertices share at most rho b of A's full-star neighbors, plus possibly A. For U containing E with |U|-s<=d/12, add its extra vertices one at a time. Each has at most 1+rho b+d/12<d/2 neighbors in the current set for large k, so its addition strictly increases the boundary. For larger U of size <=N exp(-xi k), the reviewed small-set sparsity lemma gives boundary >=d|U|(1-exp(-zeta k))>ds, uniformly since |U|>s+d/12 and s<=d. Choose xi>0 smaller than the uniform exponential decay rate of d/N on I. Finally if N exp(-xi k)<|U|<M, the spectral cut bound gives boundary >=g |U| alpha/N >=constant*d N exp(-xi k)>d^2>=ds. Thus no larger permissible set improves the star boundary.

**Proof of 2.** If a component contains two outsiders, its size exceeds 1.5b by the first argument. Every superset U of size <M has boundary >db for large k, by the same small-set/large-set dichotomy just used, and db>B>=M. Thus the component is admissible. Otherwise there is an outsider retaining b-2 leaves; choose that induced star as E and apply 3. For completeness, a scramble of order >=M exists iff every alpha+1 family contains an admissible connected set: necessity follows by cutting off an egg in a forbidden U (whose complement contains another egg), and sufficiency follows by taking every admissible connected set as an egg. A cut <M separating two such eggs has one side of size <M since M>N/2, impossible. This proves the residual distance constraint. Agent 28's construction proves sn<M when B<M, but when B>=M the new theorem covers only the specified near-star class, not all families. Das–Tran's existing exponential-relative closeness bound does not imply this much smaller absolute T0. The missing global step is to exclude distant obstructions or otherwise prove an admissible component in them.

## Global residual compression: at most about b outsiders, almost all separate

There is a constant mu>0, uniform on I=[2.36,2.40], with the following additional consequence for sufficiently large k. Suppose B>=M and F is an alpha+1 family containing no admissible connected set. Then some full star S satisfies

T0 < t=|F\\S| <= (1+O(exp(-mu k))) alpha/b <= (1+O(exp(-mu k))) b.

Furthermore every outsider loses at least three star neighbors, and all but O(t exp(-mu k)) outsiders are alone among outsiders in their connected component of G[F]. In particular the residual obstruction is a nearly disjoint family of star components, not an arbitrary large subset of the Kneser graph.

Proof. Choose xi>0 below the uniform exponential decay rate of d/N on I, and apply the reviewed small-set sparsity inequality with exponent zeta. For any connected E of size at least (1+exp(-zeta k/2))b, every superset U of size <M has boundary at least db>=B>=M. Indeed if |U|<=N exp(-xi k), then its boundary is at least d|U|(1-exp(-zeta k))>=db for large k; otherwise the spectral gap bound gives >=g |U| alpha/N>db. If E has size >=M there is no permissible U and it is automatically admissible. Thus every component of F has size <(1+exp(-zeta k/2))b.

Since these components are exponentially small as a fraction of N, summing the same sparsity bound over them gives 2e(F)<=d(alpha+1) exp(-zeta k). Das–Tran applies and yields a star S with |F symmetric-difference S|<=N exp(-zeta1 k) for some zeta1>0. Put T=F\\S and D=S\\F, so |D|=t-1. Apply small-set sparsity again to T union D with xi=zeta1, giving e(T,D)<=dt exp(-zeta2 k) for another positive exponent. Because b/d is bounded below uniformly, choose mu>0 small enough that e(T,D)<=bt exp(-2mu k) for large k.

Call an outsider good if it loses at most b exp(-mu k) of its full-star neighbors. By averaging, at most t exp(-mu k) outsiders are not good. Each good outsider retains at least (1-exp(-mu k))b neighbors in S. Two good outsiders in one component would give at least (2-rho-2exp(-mu k))b retained star neighbors, with rho=h/(k+h-1)<0.30; this contradicts the component-size upper bound. Hence all good outsiders belong to different components, and their retained star neighborhoods are disjoint. Counting these neighbors within S gives

alpha >= (1-exp(-mu k))^2 bt,

and consequently t<=alpha/[b(1-exp(-mu k))^2]. Since B>=M implies bd>=M and R=b²/alpha>=1, alpha/b<=b. The strict lower bound t>T0 follows from the local theorem above.

In a component with two or more outsiders, at most one is good, and at least one is bad. The number of good outsiders in such components is therefore at most the number of bad outsiders; in total at most 2t exp(-mu k) outsiders belong to multi-outsider components. Finally if any outsider lost at most two star neighbors, the full star supplies b-2 retained leaves and hence an admissible egg by the exact superset-cut lemma. Thus every outsider loses at least three, whether or not it is good.

This gives an exponential reduction in the absolute edit distance upper bound compared with the first stability estimate: around the transition alpha is asymptotic to b², and only O(b) outsiders need be considered rather than an exponentially small relative fraction of N with unspecified exponent. It does not prove that such obstructions are impossible. A sufficient next lemma is to rule out this near-disjoint-star configuration with T0<t<=(1+o(1))b, |D|=t-1, every outsider losing >=3, and all but exponentially few outsiders in separate components. In particular simply assuming each deleted vertex has at most three outside neighbors is invalid in this larger range; the local common-neighbor counting argument no longer guarantees it.

## Packing refinement: every residual component is a star

Under the preceding hypotheses, one can improve the upper bound to

T0 < t <= 1500 (alpha/b) (3/8)^floor(k/5) <= 1500 b (3/8)^floor(k/5).

In particular t=o(b) exponentially, and every component contains at most one outsider.

Proof. Use the same full star S and good outsiders, with epsilon=exp(-mu k). Their retained star neighborhoods are pairwise disjoint, and their union contains at least (1-epsilon)^2 b t star vertices. Represent S by complements W=[n] minus Z of its members Z, i.e. the (k+h)-subsets of the (n-1)-element ground set X obtained by omitting the star center. An outsider A is a k-subset of X and is adjacent to Z iff A is contained in W. Regard D as its corresponding family of deleted containers.

Put j=floor(k/5), L=k+h+j, p=h+j. For a uniformly chosen L-subset Y of X, call it clean if it contains no deleted container W. Distinct good outsiders A_i,A_l in a clean Y must have union of size >=k+h+1: otherwise extend their union to a (k+h)-subset of Y, yielding a retained common star neighbor, impossible since the two good outsiders lie in distinct components. Thus the p-subsets H_i=Y minus A_i corresponding to good outsiders in Y have pairwise intersection at most j-1.

If m such good outsiders lie in Y, count element multiplicities a_x in their H_i. Cauchy-Schwarz gives sum_x a_x^2 >=m²p²/L, whereas sum_x a_x² = mp+2 sum_{i<l}|H_i intersect H_l| <= mp+m(m-1)(j-1). For m>0 rearrange:

m(p²/L-j+1) <= p-j+1=h+1.

Now p²-jL=h²-j(k-h) >=(0.36²-0.2*0.64)k²=0.0016 k² and L<=1.6k. Hence p²/L-j+1>=0.001k+1, and m<=500 for large k uniformly on I. Each good outsider in Y is contained in C(h+j,j) containers within Y. Therefore on clean Y the fraction of its C(L,j) containers belonging to the retained union is at most

500 C(h+j,j)/C(L,j) <=500 (p/L)^j <=500 (3/8)^j.

On dirty Y the fraction is at most 1. A fixed W belongs to Y with probability C(L,j)/alpha by double counting, so P(Y dirty)<=t C(L,j)/alpha. Averaging the fraction over Y yields exactly the global fraction of covered retained containers. Consequently

(1-epsilon)^2 bt/alpha <=500(3/8)^j+t C(L,j)/alpha.

The binomial factor C(L,j) is exponentially smaller than b: by Stirling its uniform exponential rate is at most 1.6 log(1.6)-0.2 log(0.2)-1.4 log(1.4)<0.604, while b has uniform rate at least 1.36 log(1.36)-0.36 log(0.36)>0.785. (The entropy expressions increase with h; the first also increases with j.) Thus for large k, (1-epsilon)^2 b-C(L,j)>=b/3. Rearrangement gives t<=1500(alpha/b)(3/8)^j. Since alpha/b<=b, this is exponentially smaller than b.

If any component contained two outsiders, their combined retained full-star neighborhoods would have size at least (2-rho)b-(t-1)>1.5b, contradicting the global upper bound on component size. Hence every component has at most one outsider, not merely almost all.

## Exact remaining combinatorial core

All (k+h)-containers W containing two or more outsiders belong to D, and every outsider is contained in at least three members of D. With |D|=t-1, choose an inclusion-minimal nonempty subfamily T' of outsiders with fewer adjacent D-containers than outsiders. Write D'=N_D(T'), t'=|T'|. Minimality implies |D'|=t'-1, and every W in D' contains at least two members of T': otherwise deleting its unique adjacent outsider would leave a smaller deficient family. Every A in T' retains its original at least three D-neighbors by definition of D', and every container with at least two T' members belongs to D' (it was a deleted common neighbor and meets T'). So D' is exactly the family of containers of multiplicity at least two. The local four-outsider argument applied to T',D' shows t'>T0 (otherwise each D' multiplicity <=3 contradicts >=3t' incidences). Necessary conditions for failure of the conjectured exact threshold:

- X has size 2k+h-1, h/k in [0.36,0.40];
- T' is a family of distinct k-subsets, with T0<t'<=1500 b (3/8)^floor(k/5);
- D' consists exactly of the (k+h)-subsets containing at least two T' members, and |D'|=t'-1;
- every T' member lies in >=3 such containers; every proper subfamily satisfies Hall relative to D'.

An impossibility proof for this core would settle the remaining integer above B>=M. Conversely a Hall-deficient collision family alone need not give a counterexample: the outsiders may have disjointness edges, or the resulting components may not all have boundary <M. The precise original obstruction remains stronger than these necessary conditions. This is a reduction, not a complete exact-threshold proof.

## Source scope and novelty (30 November 2026)

The v2 extracted primary text https://borowiecki.dev/pdf/2609.00258 p.22 explicitly gives two clauses: equality above f(k) and strict inequality below it for n>2k. Hence this is not merely a request for any polynomial sufficient bound. The rendered p.22 request failed (cache miss); Das–Tran p.3 was rendered successfully. Canonical v3 abstract and PDF returned cache misses; the 13 November arXiv Combinatorics index https://arxiv.symmetricfunctions.com/date/2026-11-13 reports v3 with unchanged abstract. This does not establish the continued wording of Q6.1.

Newly surfaced manuscript dated 28 November 2026, https://hexagonmath.org/pdf/2611.01350v1, section 3, cites Ballinas et al. v3 and addresses **Conjecture 5.5**, the uniform edge egg-cut formula, via Xu–Xu restricted edge-connectivity. It does not address Q6.1's logarithmic transition. Its extracted text mistakenly identifies the complement of the EKR independence number with C(n-1,k-1) instead of C(n-1,k); do not use its stated gonality consequence. Its restricted-cut result is already prior art as documented in this repository. Rendered page unavailable. Search did not find a direct prior logarithmic transition, but latest-version text and independent novelty checks remain necessary. Mathematical acceptance is not novelty acceptance; no increment to verified count. The local result is independently derived here; novelty and another review are pending.
