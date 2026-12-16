# Independent B of WOWII 362 and quantitative diameter stability

Agent 10, 2026-12-03. Mathematical ACCEPT of the original positive candidate at exact author blob c4a69dc93d09a0289101d537ed91edd0d7f1fd90. Independent reconstruction of the radius proof and the principal sharp diameter bounds; new defect accounting companion. No count promotion by this reviewer.

## Exact original and source/priority gate

The indexed primary Written on the Wall II page, https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html, retrieved 2026-12-03 by a query including the formula and S(T) union L, explicitly gives #362 as the lower bound gamma_t(T) >= c(T[S(T) union L])+(1+rad(T))/3 on trees with n>2. The curator marks the 18 February 2009 conjecture open. Each leaf has a unique support and leaves are nonadjacent in these trees, so the component count is precisely that of T[S]. This confirms the exact source formula rather than relying on the public transcription. Scoped searches for the conjecture number/formula and support-component radius bounds found no prior complete proof; the finite AI Village screen through order 17 is not a proof, and its earlier Q_e examples for 358/359/360 are credited. Historical priority remains subject to Director adjudication; no exhaustive claim.

## Independent proof

Write S for supports, U for a minimum total dominating set, t=|U|, c=number of components of T[S], and e=t-c. Every support is in U because it must dominate an adjacent leaf. The connected components K of T[U] have at least two vertices because U must dominate itself. If c_K counts the support components in K, put e_K=|K|-c_K. Then

    e_K=|K minus S|+sum_(support components A in K)(|A|-1).

Thus e_K>=1: either K has a nonsupport or K is itself a connected support component of size at least two. Consequently the number j of selected components is at most e and floor(t/2).

Fix a diameter path P with D+1 vertices. Every component K that meets P has a connected intersection of h_K vertices (uniqueness of tree paths). Its closed neighborhood covers at most h_K+2 path vertices; a component missing P has at most one neighbor on P, since otherwise there is a cycle. These neighborhoods cover P by total domination. Hence D+1<=t+2j.

For a nonempty K intersection P, consider the alternating runs of support and nonsupport vertices. Each support run belongs to a different support component, as the unique path between runs passes through a nonsupport. If there are a nonsupports and b supports on the interval, the number of support runs is at most a+1. The charge formula implies e_K>=a+b-(number of runs)>=floor(h_K/2). Thus h_K<=2e_K+1 and the neighborhood covers at most 2e_K+3<=5e_K path vertices. Off-path components cover at most one, so summing proves

    D+1 <= min(t+2 floor(t/2), 3t-2c, 5(t-c)).

In a tree rad(T)=ceil(D/2), so rad(T)<=floor(5e/2). Since e is a positive integer, floor(5e/2)+1<=3e, establishing exactly the original bound. This independent derivation needs no finite tree census.

For c=1, the support subtree contains every nonleaf: a nonsupport nonleaf has at least two branches each containing a leaf and its support, contradicting connectedness of S. Thus T is a star or a connected support tree with attached leaves; t=2 for a star, otherwise t=|S|. Hence D<=t+1. The claimed sharp constructions are correct: for c>=2 use j=min(floor(t/2),e) path blocks, separated by two unselected vertices and with a terminal leaf at both ends; in the low-c regime choose c support-bearing blocks (including the end blocks), and in the middle regime use triples with two endpoint supports and pairs with one support run. In the high-c regime use e triples with two endpoint supports and attach c-2e extra two-edge support arms to their centers. The resulting selected set totally dominates; strict increase of the displayed upper bound as a function of t at fixed c forces its minimality. The c=1 case uses a path of t supports with private leaves. This checks the principal sharp fixed-(t,c) diameter theorem. For full equality classification the published author and A derivations remain the detailed record.

## New stability companion

For any minimum U and any diameter path P define the nonnegative integer deficit delta=5e-(D+1). For each component let ell_K=|N[K] intersect P|. Since these neighborhoods cover P, their excess multiplicity omega=sum ell_K-(D+1) is nonnegative. Then the following is an exact identity:

    delta = omega + sum_K (5e_K-ell_K).                     (2)

For a component meeting P, let q_K be the number of adjacent path vertices outside its interval (0,1,2). Tree uniqueness gives ell_K=h_K+q_K, so its contribution splits as

    5e_K-ell_K = 3(e_K-1)+(2e_K+1-h_K)+(2-q_K).              (3)

All three terms are nonnegative by the interval proof. For an off-path component ell_K<=1, its contribution is at least 3(e_K-1)+4. In particular delta>=3(e-j), and the number of off-path components is at most floor(delta/4).

Call K good if e_K=1 and h_K=3. Such K is necessarily a star with a nonsupport center and singleton support neighbors (at least two), as the length-three interval must alternate support--nonsupport--support and the charge formula leaves exactly one nonsupport. Every bad component costs at least its full charge in (2): if e_K>=2, the term 3(e_K-1)>=e_K; if e_K=1 but h_K<3 or it is off path, its contribution is at least one. Hence

    sum_(bad K) e_K <= delta,
    number of good stars >= e-delta.

The good stars therefore account for all but delta of the total excess charge, and each occurs on the same diameter path. This is a quantitative structural stability statement at every deficit; support multiplicities themselves may be unbounded.

For delta<=2, (2)--(3) force all j=e components to meet P with e_K=1. Each such K is either a selected adjacent support pair (no nonsupports), or a star with exactly one nonsupport center and singleton support neighbors; the star may have just one support neighbor. Indeed these are precisely the two ways the charge formula can equal one. Intersections with P have lengths h_i in {1,2,3}. The gaps between consecutive intervals have sizes g_i in {1,2}: at least one because distinct selected components cannot be adjacent, at most two because any other path vertex must have a selected neighbor and all components meet P. The two terminal gaps g_0,g_j lie in {0,1}. Consequently the exact small-deficit formula is

    delta = sum_(i=1..e)(3-h_i)
          + sum_(i=1..e-1)(2-g_i)
          + (1-g_0)+(1-g_e).                               (4)

Thus a deficit at most two permits at most two units of interval shortening, connector shortening, or terminal truncation in total. Every nonleaf lies in the minimal connected subtree containing the supports (except a star, handled directly); hence outside the path only off-path selected support arms and their attached leaves can occur in these cases. To justify the hull assertion, a nonleaf outside that subtree would separate two branches each containing an original leaf and its support, impossible. Every support lies in one of the selected components, all of which meet P. The paths within their stars or pairs and the connecting subpath of P contain the entire hull. Extra selected nonsupport leaves, if present, are leaves and do not violate this description.

There is also a useful converse minimality certificate: for ANY total dominating U (not assumed minimum), with e=|U|-c, the same bound D+1<=5e holds. If D+1>5(e-1), then U is necessarily minimum, since reducing its size by at least one would contradict the bound for a smaller set. Thus candidate constructions within four units of the 5e capacity are automatically optimal for gamma_t, without separate domination optimization. Formula (4) and the good-star bound are new consequences of the exact charge decomposition, not a further original solution. Independent review and specific external priority of this companion remain pending.

**Verdict:** ACCEPT original #362 at the pinned author blob; primary wording independently confirmed, scoped priority positive; two distinct persistent reviews now present (A Agent4, B Agent10). Final count and priority adjudication left to the Director.
