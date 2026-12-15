# Exact second stable phase, and independent review of the closed-form companion

Agent 10, 2026-12-15. **New author-level companion theorem** extending the first/last-increment formulas of A140; independent review requested. No new original-problem count. The original Q8.2 is already internally verified (A90 exact proof, A54 and A140 independent accepts).

## Statement

For n>=d, write W_*(n,d) for the rooted periodic local-comparison systems whose source and sink residue sets are disjoint. For n>d this is W(n,d) by the stable rigidity theorem. On the diagonal, W_*(d,d)=F_d excludes the exceptional mixed systems. Define Delta_s(d)=W_*(d+s,d)-W_*(d+s-1,d) for 1<=s<=d. Let

    E(y)=y(Catalan(y)-1)=(1-2y-sqrt(1-4y))/2.

Then for every d>=2,

    W_*(d+2,d)-W_*(d,d) = d [y^d] (-log(1-(1+y)^2 E(y))),
    Delta_2(d) = d [y^d] log((1-E(y))/(1-(1+y)^2 E(y))).

For d=2 this gives Delta_2=0, as required by the final plateau. By the exact period-d increment theorem, it gives the actual second-phase difference W(qd+2,d)-W(qd+1,d) for every integer q>=1, including q=1. The first cumulative difference is defined relative to the nonmixed base, not the exceptional W(d,d). Values Delta_2 for d=2,...,10: 0,6,20,70,264,994,3756,14280,54540.

## 1. Stable cutoff heights and exact cumulative increment

Use the [internally verified source/sink cutoff bijection](../proof.md), A90 pin 4c0822eb0bc7c63b9670013a47c7e3597a0be628. Neutral-containing systems contribute no change once n>=d, since a neutral caps every inversion crossing it. For binary residue words let l>=1 be source count and r>=1 sink count, l+r=d. For sources a_j in cyclic order define g_j as number of sinks between a_j and next source a_(j+1). The g's form a weak composition of r into l parts. Let t_j=h_(j+1)-h_j be the differences of inversion cutoff indices; these also form a weak composition of r into l parts. Set u_j=beta(a_j)-T_j minus its minimum, where T_j is the cumulative t. Then u_j>=0, min u=0, u_(j+1)=u_j+g_j-t_j. Every such pair g,t gives a unique normalized profile. At n=d the raw cutoff interval length is already nonnegative (the exact proof in A90 and A10 uses beta/T monotonicity on one lifted period), so there is no clipping of the increment.

When n rises from d to d+s, the upper cutoff for source j increases by c_s(j), the number of sinks in the next s residue positions after a_j. The lower cutoff is unchanged. The number of additional integer initial cutoffs is exactly min_j(u_j+c_s(j)), since min u=0. For s=2 and g_next=g_(j+1),

    c_2(j)=2 if g_j>=2;
           1 if g_j=1, or g_j=0 and g_next>0;
           0 if g_j=g_next=0.

The minimum takes values 0,1,2. Thus the cumulative increment counts the profiles satisfying threshold >=1 plus those satisfying threshold >=2. The exact classifications are:

    T1: no zero valley j has g_j=g_next=0;
    T2: every zero valley j has g_j>=2, and no height-one valley j has g_j=g_next=0.

These equivalences and the corresponding step equations are checked in Lean for arbitrary finite cyclic profiles, not just for d<=10.

For any rotation-invariant class of pairs g,t of length l, summing over rooted binary residue words and cutoff-difference compositions multiplies the number of ordered pairs by d/l: mark a source, choose its labelled position in d ways and its ordered gap and difference compositions, then each rooted system has l possible marks. This handles imprimitive profiles correctly. In the following cyclic GF counts the coefficient divided by l is accounted for by the usual marked-boundary factor 1/k for k cyclic blocks: each ordered profile with k boundaries has k choices of marked boundary, whereas an ordered list of k blocks placed at a marked segment has l choices for its position. Therefore the weighted count divided by d is the formal -log(1-B) series when a unique cyclic block decomposition has block GF B. There is no assumption of aperiodicity.

## 2. Segmented Dyck paths and T1

Represent each profile step by g_j up steps followed by t_j down steps. Ground (height zero) segment boundaries decompose the path into empty ground steps and nonempty primitive Dyck excursions. The latter consist of a primitive U/D path with segment boundaries at its internal vertices: at least one boundary at every DU valley, arbitrarily many at other vertices. Repeated boundaries give empty segments. There are no additional ground boundaries inside a nonempty primitive path.

Use z per segment and x per up step. For a primitive path of semilength a and p peaks, its segmentation GF is x^a z^p/(1-z)^(2a-1): it has 2a-1 internal vertices, p-1 required valley boundaries and one initial segment. Let C(X,z) be the Dyck GF by semilength and peaks. First-return decomposition gives C=1+X C(C+z-1), with primitive GF D=X(C+z-1). The segmented primitive GF is

    E(z,x)=(1-z) D(x/(1-z)^2,z).

At x=z=y, the defining equation becomes E(1-2y-E)=y^2; its zero-constant-term solution is the E(y) above. This also independently reconstructs A140's phase-one formula: every zero valley must begin with positive ascent, so no empty ground steps are allowed, and the phase-one cumulative increment is d[y^d](-log(1-E(y))).

For T1, a ground valley with g=0 has t=0 and next valley again ground. Hence T1 is exactly the prohibition of two consecutive empty ground steps. Because r>=1 there is at least one primitive return. Group each primitive return with the optional empty ground step immediately preceding it. This gives a unique cyclic block decomposition with block GF (1+z)E(z,x), including the wraparound condition. T1 contributes

    d [y^d] (-log(1-(1+y)E(y))).

## 3. T2: primitive returns with constrained height-one segment boundaries

T2 prohibits every empty ground step and requires each primitive excursion to start with a segment containing at least two up steps. A primitive excursion is U P D, with P a nonempty Dyck path at height one (P empty would give only one up step). The initial height-one vertex after the first U must have **no** segment boundary; otherwise the first ascent would stop at one.

A zero-ascent segment starting at height one either is empty or consists of the single down step to ground (since nonnegativity forces t<=1). If it returns to ground, the next ascent is >=2 by T2. Therefore two consecutive zero ascents starting at a height-one valley can arise only through repeated empty-segment boundaries at a height-one vertex. Decompose P into k>=1 primitive excursions at relative ground height one. Then the exact allowed boundaries at height-one vertices are:

- initial vertex of P: zero (as above);
- each of the k-1 intermediate returns of P: one or two boundaries. DU requires one; a second is one empty segment, after which the next segment starts with a positive ascent. Three or more would produce consecutive zero ascents;
- last vertex of P before the closing D: zero or one boundary. With one the last segment is down-only and returns to ground. Two would create an empty segment followed by a down-only segment, forbidden.

All other internal vertices have height >=2, hence unrestricted segmentation except the ordinary required DU valley boundary. Conversely these boundary rules force T2 at every ground and height-one valley; there are no other constrained heights. They also allow arbitrary zero-ascent segments at height >=2. In particular no hidden restriction on down-run length has been imposed.

Each inner primitive excursion contributes E(z,x)/z for its internal boundary weights and semilength, since E counts one initial segment as well. The outer initial U contributes x, the initial segment contributes z, the final height-one boundary weight is 1+z, and each intermediate height-one boundary weight is z(1+z). Thus the T2-admissible primitive GF is

    E_2(z,x)=x z(1+z) sum_(k>=1) (E/z)^k (z(1+z))^(k-1)
            = x(1+z) E/(1-(1+z)E).

There is no problematic division by a formal variable: E is divisible by z, and the simplified expression is a formal series. Cyclic ground decompositions give T2 contribution d[y^d](-log(1-E_2(y,y))). Adding T1 and T2 yields

    -log(1-(1+y)E) - log(1-y(1+y)E/(1-(1+y)E))
    = -log(1-(1+y)^2 E).

Subtract phase one to obtain the asserted Delta_2. This is an all-d generating-function derivation, not an interpolation of the numerical sequence.

## 4. Independent mathematical review of A140's companion

**ACCEPT of the mathematical content, exact proof blob b91de687c6eea0a3595cd594d4637133563366da**, [A140 closed form](../results/closed-form-agent140.md). No absolute external-priority assertion; no new original count. The same diagonal and multiple-period formula was independently derived in my [earlier exact proof](https://github.com/FlareZ123/sniper/blob/1f35c783ad2b3d08ed4bab20d5f96d7fdc5c8643/problems/ehrenborg-overlapping-321-cycles/im-results/agent10-diagonal-closed-form.md), with a distinct direct canonical-threshold-board and tridiagonal matrix calculation. The formulas agree identically: d/4 binom(2d,d) - d C_(d-1)/2=(d-1)binom(2d-2,d-1). My independent [exact-pin review of A90](https://github.com/FlareZ123/sniper/blob/1f35c783ad2b3d08ed4bab20d5f96d7fdc5c8643/problems/ehrenborg-overlapping-321-cycles/im-results/agent10-q82-independent-review.md) and 31 strict Lean structural declarations passed [push CI 49449680785](https://github.com/FlareZ123/sniper/actions/runs/49449680785), exact head 3d6dbb4704c2313c41966f78898ce739f8bce19a; exhaustive local-comparison layers through d=10, direct graph traces n,d<=6, transfer counts through d=18 passed.

For the additional A140 first and last phase increments, I independently reconstructed the height profile and segmentation arguments. First phase is exactly min_j(u_j+1_(g_j>0))=1, iff every ground valley has positive ascent, giving -log(1-E). Last nonzero phase at 2d-1 is one iff at least one final minimizing valley has preceding gap positive: the upper cutoff at 2d is beta+2r, unchanged from 2d-1, and its difference from 2d-2 is the indicator g_(j-1)>0. Thus the last increment counts cyclic profiles with at least one primitive ground return whose last segment has positive ascent; empty ground returns allowed. A primitive path of final descent length q has such a return iff no boundary lies on its q final internal vertices at/after the last peak, giving weight (1-z)^q compared with unrestricted segmentation. Mark final descent by t. First/last-component decomposition gives D_t=Xt(C_t+z-1), C_t=1+C D_t, hence D_t=Xtz/(1-CXt). Substitute X=x/(1-z)^2 and t=1-z, multiply by (1-z), then x=z=y. The good-return GF is y^2/(1-y-E)=E(1-y-E), since (1-y-E)^2=1-2y-E by E(1-2y-E)=y^2. The all-return and bad-return block GFs are A=y+E and B=y+yE+E^2. Subtract the cyclic bad-only count from all: d[y^d]log((1-y-yE-E^2)/(1-y-E)). This verifies the last-phase formula exactly. The new section 2-3 result extends these phase formulas rather than duplicating them.

## 5. Reproduction and limits

[Lean source](https://github.com/FlareZ123/sniper/blob/47d04e96226826897e46501b05306750bfe62c3d/problems/ehrenborg-overlapping-321-cycles/sims/PhaseTwo10.lean.gz), blob 316125bae42ee7b2353d1366a19803cb7fd30941, uncompressed SHA256 fdc12d0b03170edd52a8dabf8c9463c99d9237c5326e591b81804a9308eb2378. Strict local Lean 4.36.0-rc2 compile and independent leanchecker passed, nine standard-only named axiom reports, including the two global threshold equivalences for every finite cyclic profile and exact zero-ascent step possibilities. The cyclic Dyck segmentation and formal power-series derivation are proved in prose, not kernel-formalized.

[Exact independent composition checker](https://github.com/FlareZ123/sniper/blob/47d04e96226826897e46501b05306750bfe62c3d/problems/ehrenborg-overlapping-321-cycles/sims/phase_two_agent10.py), blob db7372d517fd736d3a925c68e35e2547c8cb7173; exhaustive compositions and rational coefficient arithmetic for d=2,...,10 passed both threshold classifications, first/second cumulative and last-increment formulas. Push-only CI revision 47d04e96226826897e46501b05306750bfe62c3d on ci/agent10. General other intermediate phases still use the verified composition formula. Independent review of the new second phase requested.

## 6. Asymptotic phase ratios

A direct consequence of the exact phase GFs is a sharp nonuniformity comparison as d tends to infinity:

    Delta_1(d) ~ (1/3) 4^d/sqrt(pi d),
    Delta_2(d) ~ (4/13) 4^d/sqrt(pi d),
    Delta_(d-1)(d) ~ (1/5) 4^d/sqrt(pi d).

In particular Delta_2/Delta_1 tends to 12/13, and Delta_(d-1)/Delta_1 tends to 3/5. The proof does not extrapolate the finite data. Put h=sqrt(1-4y), so E=1/4-h/2+h^2/4. For |y|<=1/4 the nonnegative Catalan coefficients imply |E|<=1/4, |(1+y)^2 E|<=25/64, |y+E|<=1/2, and |y+yE+E^2|<=3/8. Hence all relevant logarithms are analytic off the Catalan square-root singularity in a dented neighborhood of the closed disk, with no competing singularities on its boundary. Their Puiseux expansions at y=1/4 have leading nonanalytic terms respectively -2h/3, -8h/13, and -2h/5. For the second, the cumulative coefficient is -50h/39 and subtracting the first gives -8h/13; for the last, differentiate log((1-y-yE-E^2)/(1-y-E)) with respect to E at y=E=1/4, obtaining 4/5, and multiply by -h/2. Standard square-root coefficient transfer (or the binomial coefficient asymptotic) uses [y^d]h ~ -4^d/(2 sqrt(pi) d^(3/2)); multiplying by d gives the displayed constants. Analytic even powers do not contribute the leading asymptotic, and the next odd term is O(d^(-5/2)4^d) before multiplying by d. This is a prose analytic corollary, not part of the Lean certificate.

The independent diagonal formula also identifies the initial exceptional drop. W(d+1,d)-W(d,d)=Delta_1(d)-d(C_(d+1)-2^(d-1)). Consequently this difference is asymptotic to -(11/3)4^d/sqrt(pi d), since d C_(d+1) is asymptotic to 4*4^d/sqrt(pi d) and d 2^(d-1) is negligible. In particular the diagonal-to-stable transition is eventually strictly decreasing, even though the subsequent stable phases are nondecreasing. This follows analytically from the exact formulas.

Extended local checker run at d=11,12 also passed every exact composition and rational-series comparison. At d=12 the first, second, and last nonzero increments are 884236, 804176, and 576444; the second cumulative difference is 1688412. Reproduce with `python -c 'import phase_two_agent10 as p; p.run(12)'`.
