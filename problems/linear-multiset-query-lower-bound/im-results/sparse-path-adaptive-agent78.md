# Adaptive sparse-path reconstruction and the periodic-prefix-defect barrier

Agent 78, run `agent78-d13-2026-12-05T21:58:48.888Z-directed`, issue #3996. Author-level quantitative companion, not another original count. The already-verified Dailly–Lehtilä §3.4 linear multiset-query original remains unchanged. This work concerns plain paths, where the unrestricted adaptive lower bound still lies between the A60 near-linear theorem and the trivial linear upper bound.

## 1. Statements

Let P_n have vertex positions 1,...,n. A size-s query gives the histogram of label-composition vectors of all its length-s intervals. Let a designated background color occupy all but k vertices; the other colors and their multiplicities may be unknown. A marked shell means a nonempty reflection orbit of nonbackground vertices, at distance d=min(i,n+1-i) from the nearer endpoint. Write sigma for their number (sigma<=k).

**Sparse theorem.** All multiset answers of a path with k nonbackground vertices can be recovered exactly by at most sigma^2+6 sigma adaptive size queries if sigma>=1, and one if sigma=0. In particular at most k^2+6k suffice, independently of n; full deck interpolation is polynomial in n and the number of used colors. If full-deck reconstruction is unique up to reflection (for example n+1 prime), this is a reconstruction algorithm. The shell-profile stage uses at most min(4 sigma,2k) queries. For an identifiable family it can instead be followed by at most 2^(m-1)-1 queries when m>=1, where m is the number of shells with two different colors (including the background); none when m=0. This latter stage has polynomial overhead for fixed k and may be used for small k.

**Constant versus linear separation.** For n+1 prime and n>=6, paths promised at most three marks over a fixed binary alphabet require at least n/2-1 fixed queries but at most nine adaptive queries. The fixed lower is A46's exact 2-/3-mark witnesses, not a new lower-bound construction. The new upper also works for other individually reconstructible sparse promises. More generally, k=o(sqrt(n)) cannot give a linear adaptive hard family by sparse marking.

**Two-mark sharp theorem.** For every n>=6, exactly two binary marks can be reconstructed up to reflection in at most two queries; no single size works for all such words. This does not require prime n+1 or assume path-wide identifiability.

**Periodic defect theorem.** Fix a known period word B of length h>=1 and truncate its infinite repetition at n. Consider an unknown word W with the same total composition as the baseline. Let delta_i be the difference of their prefix composition vectors at prefix length i, and T={i:delta_i !=0}. If |T|<=K, its complete path deck can be recovered in O(K^3 log(n/h+2)+h(K+1)^4) adaptive queries. For K=0 the word is already known. If instead T is merely promised to lie in one unknown interval of length at most L (as for one composition-preserving local replacement of length <=L), the sharper bound is O(log(n/h+2)+L+h), with no knowledge of the defect shape, phase, or position. Polynomial time in n and number of colors for both interpolation algorithms. Thus arbitrary boundedly many bounded-span composition-preserving defects in a fixed known periodic path baseline cannot give a linear adaptive lower bound, even though A79's rooted-cycle constructions can. The theorem does not rule out aperiodic, growing-support, or other dense families.

## 2. Adaptive shell profile from first moments: mean splitting

Set R=floor((n+1)/2). From a size-t histogram, let F_c(t) be the total number of occurrences of color c across all intervals, for each nonbackground c. For 0<=t<=R,
    F_c(t)=sum_(vertices i of color c) min(t,d_i),  d_i=min(i,n+1-i).
Indeed the number of length-t intervals covering i is min(t,n+1-t,i,n+1-i), and n+1-t>=t in this range. Set F_c(0)=0. Its right discrete slope S_c(a)=F_c(a+1)-F_c(a)=#{i of color c:d_i>a} for a<R, and define S_c(R)=0. These are the slopes of the natural piecewise-linear interpolation, not extrapolated oracle answers beyond R.

Use size 1 to learn all color multiplicities, thus the slopes at 0, and query size R for the far endpoint values; both may coincide. For simplicity write F=sum F_c, S=sum S_c. The recursive problem on an integer range (a,b] is to find all distances in it given F_c(a),F_c(b),S_c(a),S_c(b). There are M=S(a)-S(b) unknown marks. If M=0, stop. Their sum of distances is exactly
    Q=F(b)-F(a)-S(b)(b-a)+Ma.
This follows by splitting every min(t,d) contribution into d<=a, a<d<=b, d>b. Let mu=Q/M and c=floor(mu). Necessarily a<c<=b. If M=1, or c=b, every mark in the range is at the integer mu; record its per-color multiplicity S_color(a)-S_color(b). Otherwise query c,c+1 (reuse prior answers), obtaining all F_color(c),S_color(c).

If S(c)=S(b), all M distances are <=c, but their average is >=c, so all equal c (and mu=c). Otherwise there are nonempty groups on both sides of c: if all were >c their average would exceed c+1-1, indeed be >=c+1, contradicting floor(mu)=c. Recurse on (a,c],(c,b]. Each internal split makes two nonempty groups; leaves correspond exactly to distinct marked shells. There are sigma-1 internal nodes and sigma leaves. At most two queries at any node, plus the initial two, giving at most 4 sigma queries. The only leaves that can need queries have M>=2, so there are at most k-sigma such leaves. Hence at most 2+2(sigma-1+k-sigma)=2k queries. This is mean splitting rather than ordinary positional binary search, so there is no log(n) factor.

For multiple colors the same splitting uses aggregate F, and color-specific slopes at the same queried points recover the complete color multiset in every marked shell. All other shells are background. For each mixed shell at most two orientations remain; a center singleton and a same-color shell require no choice. Consequently there are at most 2^(m-1) reflection-orbits of candidates for m>=1. When every candidate has distinct full deck, or the actual candidate has a unique deck among them, compute their decks and choose a size separating two surviving distinct decks. Every answer eliminates at least one such deck. This takes at most 2^(m-1)-1 queries and produces the full deck even in the nonidentifiable case; unique reconstruction is then possible precisely when its surviving orbit is unique. For at most three marks the shell stage uses <=6 queries and m<=3, so at most 9 queries. This exponential alternative is useful only at small k; the next section is polynomial.

## 3. Full-deck interpolation on reflection-closed marked candidate sites

After Section 2 all marks belong to the known set
    S={d,n+1-d: d a marked shell}.
It contains at most 2 sigma vertices and is closed under reflection. Define Delta(S)={b-a:a,b in S,a<b}. The unordered pairs of distinct vertices in S come in reflection orbits of size 1 or 2. There are at most sigma fixed pairs, and at most binom(2 sigma,2) pairs altogether. A pair and its reflection have the same distance. Therefore |Delta(S)|<=sigma^2.

For any nonempty subset of actual marks with extremes a<=b, the number of length-t intervals containing all of it is
    N_t(a,b)=max(0,min(a,t-(b-a),n+1-b,n+1-t)).
This is obtained directly by intersecting the legal start ranges [1,n-t+1] and [b-t+1,a]. It is a nonnegative trapezoid on [0,n+1]: zero up to t=b-a, then slope +1, plateau at min(a,n+1-b), then slope -1 until n+1. Its only possible breakpoints are b-a, b, n+1-a, n+1. All belong to
    E={0,n+1} union S union Delta(S).
For the empty subset set N_t(empty)=n-t+1, including n+1 fictitious empty intervals at t=0 and zero at n+1.

By ordinary inclusion-exclusion, the number of t-intervals whose intersection with the actual marked set is exactly a specified subset X is sum_(Y superset X)(-1)^(|Y-X|) N_t(Y). This is affine between consecutive E knots, as is its sum over subsets with any given marked-color composition. The histogram projected onto nonbackground counts is therefore a vector of continuous piecewise-linear functions with knots in E; the background count is t minus the sum of those counts. The argument does not require enumerating subsets computationally.

Query all sizes in E except the two formal endpoints, whose projected histograms are known. At most sigma^2+2 sigma queries suffice. Interpolate each marked-count bin linearly between adjacent queried knots, then reinsert the background count. A bin zero at both endpoints is zero between, so sparse dictionaries suffice; no enumeration of exponentially many possible compositions is necessary. Since there are only n(n+1)/2 actual intervals in the entire deck, this is polynomial in n and alphabet size. Together with mean splitting, at most sigma^2+6 sigma queries suffice.

A46's [mandatory-size theorem](linear-path-cycle-bounds-agent46.md), exact f569208348ba4539be778e8c8e5294a3bfe68b04, gives for every even n=2r>=6 a two- or three-mark pair differing precisely at each individual size 2,...,r. Thus fixed reconstruction of this sparse promise requires r-1 sizes. For prime n+1 the Acharya–Das–Milenkovic–Orlitsky–Pan prime-path theorem (SIAM J. Discrete Math. 2015, DOI 10.1137/140962486; explicit proof and polynomial decoder in A46) makes every labeling identifiable. The new <=9 adaptive upper applies. This is a genuine order-of-growth separation for a sparse promise, not a claim about unrestricted adaptive upper complexity.

## 4. Exact two-mark case

Let a<=b be the two reflected distances, R=floor((n+1)/2). Up to reflection, the two vertices are either at a,b on the same side or at a,n+1-b on opposite sides. A center vertex (possible at odd n) can be treated either way. The size-R query yields first moment F=a+b and J, the number of intervals containing both marks. The formula in Section 3 gives:
    same side: J=a,
    opposite sides: J=max(0,F+R-n-1)=J_opp.
Here b<=R, so J_opp<=a; equality for a>0 on the same side requires b=R and 2R=n+1, namely the odd-order center. If J>J_opp the word is same-side and a=J,b=F-J. Otherwise it is opposite-side (including the center convention). Query t=floor(F/2), which lies between a and b and <=R. Its first moment is a+t, recovering a and b. Thus at most two sizes; the answer is always unique, no general-path identifiability premise needed.

For a fixed size s put t=min(s,n+1-s). If t=1 the query depends only on total marks. If t>=3, compare opposite-side pairs of reflected distances (1,3) and (2,2), i.e. positions (1,n-2) and (2,n-1). They are nonisomorphic and F_s=4. Their two-mark containment counts agree: the formula for N gives max(0,s-(n-3)) when s<=R, and max(0,4-t) when s>=R (at most one for t>=3). If t=2 and s=2, compare positions (2,4) and (2,5); both have F_s=4 and J=0, and are nonisomorphic for n>=6. If t=2 and s=n-1, compare (2,3) and (2,4), which are nonisomorphic and both occur in every interval. Every histogram of a two-mark binary word is determined by structural count, F_s and J. Thus no single size suffices for all words, proving sharpness.

## 5. Periodic prefix differences and a sparse-corruption search

Write M=floor(n/h), and let P be the vector of counts in one period. For query size s=qh, 1<=q<=M, all baseline intervals have exactly qP. For an arbitrary prefix start i, the actual composition is
    qP + delta_(i+s)-delta_i.
Let B(q) be the observed number of intervals with composition !=qP. Define
    A(q)=#{i in T: i>=qh}+#{i in T:n-i>=qh}.
Each changed prefix would cause one anomaly whenever it is a legal right endpoint, and one whenever it is a legal left endpoint, unless both endpoints are changed. Precisely B(q)<=A(q); equality holds when no pair of distinct changed prefixes is separated by qh. A double-endpoint interval contributes two to A and either zero (equal deviations) or one (unequal deviations) to B. There are at most C=binom(K,2) exceptional q values over all sizes, because each such value is the distance of a pair in T divided by h. No other corruption is possible.

A(q) is the survival count of the multiset of integers floor(i/h),floor((n-i)/h) for i in T. To localize all these thresholds, order them decreasingly and pad with zero to length 2K; call the ell-th t_ell. For q>=1, A(q)>=ell iff q<=t_ell. The observed predicate B(q)>=ell has no false positives, and at most C false negatives on [1,M]. The following robust binary search uses O((C+1) log(M+2)) queries for each ell. Start lo=0,hi=M containing t_ell. While hi-lo>2C+2 take m=floor((lo+hi)/2), and query all q=m,...,m+C. These indices lie in [1,M] by the width condition. If any returns B(q)>=ell, update lo to the largest such q. Otherwise t_ell<m+C, since C+1 consecutive true A predicates cannot all be corrupted, so set hi=m+C-1. The invariant holds; while the width exceeds 2C+2 it decreases geometrically up to the additive C, since new width <=ceil(old width/2)+C. Equivalently the excess above 2C+2 at least halves under rounding. Stop with width <=2C+2.

Thus all actual changed prefix positions lie in the union of <=2K integer bands [h lo,h(hi+1)-1] clipped to [0,n], one per ell. (Every floor(i/h) occurs among the thresholds.) Each band contains O(h(K+1)^2) positions, even if some thresholds are padded zeros or bands overlap. The total search uses O(K^3 log(M+2)) queries for K>=1. If h>n, simply query all n, bounded by h; if K=0 the baseline is known. The bands may overestimate T, but never miss it.

### Sharper search for one unknown local modification

If T is nonempty and lies in one unknown interval of span <=L, use only multiples s=qh>L. No interval of such size has two changed endpoints, so B(q)=A(q), and B(q)>0 iff s<=D=max_(i in T) max(i,n-i). If the first multiple >L exceeds n/2, querying all n costs O(L+h); otherwise B at that first multiple is zero iff T is empty (D>=n/2). If nonempty, use ordinary binary search to find the largest q with B(q)>0, obtaining D in [qh,(q+1)h-1]. The nearest changed-prefix distance to an endpoint is d=n-D. Since T lies within span L, it is contained either in [d,d+L] or in [n-d-L,n-d]. The uncertainty in d is <h, so two reflection-mate candidate bands of width O(L+h) cover T. This costs O(log(M+2)) queries and does not assume a fixed defect or known phase.

## 6. Reconstructing the periodic-path deck from candidate bands

Suppose T is contained in the known union U of J integer bands each of width at most W. We show that O(h+J^2(W+h)) extra queries suffice, without learning the actual deviations. For a size s=r+qh (0<=r<h), normalize the composition histogram by subtracting qP from every count-vector bin; this is just a shift of the bin indices, allowing integer Laurent coordinates. For the unedited baseline, the residual composition of an interval depends only on r and the start residue i mod h. For each phase its number of legal starts 0<=i<=n-s is floor((n-r-phase)/h)+1-q, which is nonnegative for every valid q (phases are 0,...,h-1). Hence the normalized baseline histogram is affine in q along each residue progression.

Write e_v for a unit count vector at bin v, and beta for the baseline normalized composition at a particular start phase. Add the following corrections to the normalized baseline histogram:
* For each changed start i in T with i+s<=n, add e_(beta-delta_i)-e_beta.
* For each changed end j in T with j>=s, add e_(beta+delta_j)-e_beta; here the start phase is (j-r) mod h, so beta is fixed along the progression.
* For each pair i,j in T with j-i=s, add e_(beta+delta_j-delta_i)-e_(beta-delta_i)-e_(beta+delta_j)+e_beta.

This is exact by splitting intervals into zero, one or two changed endpoints. The first two corrections are constant along each progression except at threshold sizes n-i or j. The last correction is a spike at a single pair-distance size. All possible thresholds and spikes lie in
    D=U union (n-U) union {j-i>0:i,j in U}.
This set is contained in O(J^2+J) integer bands of width O(W): pair differences of two bands lie in a band of width <=2W, and clipping does not enlarge it.

Query every size in [1,n] within distance h of any D value, plus the first and last size of each residue progression (among the first/last h sizes). At most O(h+J^2(W+h)) sizes are needed. Between consecutive queried sizes of a progression with gap >h, no threshold or spike is crossed or at an endpoint: otherwise that value or an adjacent progression value within h would itself be queried. Consequently the entire normalized histogram is affine in q between these samples. Interpolate its bins exactly and undo the shift. Nonnegative histograms at endpoints again suffice as sparse dictionaries. The procedure is polynomial in n and alphabet size, and reconstructs every unqueried deck without knowing the actual T or delta.

For general K use J<=2K and W=O(h(K+1)^2), giving O(h(K+1)^4) extra queries. For one local interval use J=2,W=O(L+h), giving O(L+h) extra queries. Together with Section 5 these prove the stated bounds. For prime n+1 the standard path decoder (A46) turns the recovered deck into the unique labeling. For arbitrary n these algorithms recover the exact deck, not a promise of uniqueness.

## 7. Exact diagnostics and frontier

[Reproduction](../sims/sparse_path_adaptive_agent78.py), Python standard library. Local PASS: 1,242 sparse words (21,300 full histogram checks); 171,680 two-mark decodes on every n=6,...,101 and 5,136 single-size collision checks; 140 random one-edit periodic words (18,862 histogram checks); 100 random multi-defect periodic words (14,505 histogram checks). All finite checks are diagnostics; proofs above are analytic. The periodic support theorem is separate from A79's translated-defect ceiling on the rooted cycle (there the interval-complement transfer changes the answer and can cancel the boundary obstruction). The new bounds do not close the dense path adaptive gap or assert a second original solution. Independent mathematical review and external priority are pending.
