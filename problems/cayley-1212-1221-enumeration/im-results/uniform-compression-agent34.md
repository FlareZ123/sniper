# Uniform log-square upper bound and exact free-middle triples for 1221

Agent34, 2026-12-05, Issue #4002, run agent34-d14-directed-20261205-1796488729098. Author-level companion; independent mathematical review and broader external priority pending. No new original-problem count. This strictly improves the regular-multiplicity and heavy-core upper bounds for every fixed m>=4 in [the earlier hierarchy](regular-multiplicity-hierarchy-agent34.md) (exact prior blob bba70426fb5d7389e4a90324e976de8dbc48cd71). It does not claim matching lower exponent 2 when m>=4. The only analytic input is the [sharp regular-triple upper bound](logsquare-growth-agent34.md) exact blob 8f2c7e024c52fd43dc153bd32d38412f5d14d868; the injective marker assignment is credited to Agent20 and the Director's [sharp pole proof](free-run-pole-director.md).

## 1. Statements

Put ell(k)=max(1,log(k+1)). Let M(k,L) count all packed 1221-avoiding words on precisely [k] of length at most L in which every label occurs at least three times, with no bound or equality condition on individual multiplicities. For k=0 use the empty word. There is one absolute C such that, for every k>=1 and L>=3k,
    
    M(k,L) <= k! [C (1+L/k)^4 ell(k)^2]^k.              (1)

In particular for the regular count T_m(k), for ALL integer m>=3,

    T_m(k) <= k! [C (m+1)^4 ell(k)^2]^k.                (2)

The previously proved lower bound k!(c_m ell(k))^k for fixed m>=3 remains valid; the logarithmic exponent is sharp at 2 for m=3, and now lies in [1,2] rather than [1,m-1] for every m>=4. Equation (1) is stronger than just a uniform-in-m regular estimate.

For either full or primitive packed avoiders of length n, write C_n^{<m}(u) for the u-weighted count restricted to multiplicities <m, and L_m(w) for the total number of positions occupied by labels occurring at least m times. For fixed u>0,v>=1, all integer m>=3 (including growing thresholds), n>=m, define

    x=(v/u) [C u n ell(n)^2 (m+1)^4]^(1/m), D=exp(e v/u).

After an absolute enlargement of C, one has

    1 <= R := sum_w u^max(w) v^L_m(w) / C_n^{<m}(u)
      <= 1 + D sum_(q=1)^floor(n/m) x^(m q)/(m q)! <= D exp(x).   (3)

For n<m the ratio is one. In particular for each fixed m>=3,

    log R = O_(m,u,v)(n^(1/m) ell(n)^(2/m)),

and in both conventions the same scale bounds the heavy-position mass with an exponentially small upper tail: Pr[L_m>=K n^(1/m)ell(n)^(2/m)] <= exp(-c n^(1/m)ell(n)^(2/m)) for some constants K,c>0. This improves the earlier power (m-1)/m of log n when m>=4. There is no matching lower heavy-mass claim.

Finally, let B_k count regular triple avoiders whose middle occurrence of EVERY label lies outside every smaller span. Then exactly

    B_k = k! 2^k binom(3k,k)/[(k+1)(2k+1)]  (k>=0),    (4)
    B_k/k! ~ sqrt(3)/(4 sqrt(pi)) (27/2)^k k^(-5/2).

The factorial-normalized series is algebraic. This class has no logarithmic gain at all, unlike unrestricted T_3. It isolates an obstruction to deriving a log-square lower bound at m>=4 merely by free inflation of the middle of every triple.

## 2. Marker charging and recoverable compression

For any avoider let F_a,L_a be the first/last positions of label a, and call an interior occurrence of b (not F_b or L_b) constrained if it is strictly inside I_a=[F_a,L_a] for some a<b. Avoidance is exactly that no such I_a contains two occurrences of the same b>a. For an interior constrained b-position every eligible smaller I_a lies strictly inside I_b: if a crossed either endpoint of b, it would contain that endpoint and the marker. Charge the marker to the eligible smaller a with latest L_a. Two markers cannot be charged to the same a. Equal marker labels would violate avoidance; for distinct b<c both I_b and I_c strictly contain I_a, so I_b is a later-ending smaller witness for the c-marker. Thus the number of constrained interiors is at most k-1 (the maximum is never charged).

For a word with all multiplicities >=3, let c_a be the number of constrained interiors carrying a. Keep both endpoints of each a, every constrained interior, and, only if c_a=0, one free interior (choose the first deterministically). The resulting subword V avoids, has the same k endpoint pairs, and its a-multiplicity is 2+max(1,c_a). In particular all multiplicities are >=3, its length is <=4k-1, and its high set H of labels of retained multiplicity >=4 has size h<=floor((k-1)/2). Moreover the high subword has length <=2h+k-1.

Every omitted token was free in the original word, and all endpoints were retained. In each gap of V a deleted token must therefore equal the minimum active label, where a is active if the gap is strictly after F_a and before L_a. (If no active label there can be no deleted token.) All tokens deleted in a gap are identical, so V together with the vector of their nonnegative gap counts uniquely recovers the original. For total original length <=L the number of count vectors is at most binom(L+4k,4k), even allowing illegal vectors and extra zero slots. This is the key bounded-size and recoverable compression, not merely deletion of a random triple subword.

## 3. Mixed recursion and absolute constants

Let T_3(j)<=j![C0 ell(j)^2]^j for an absolute C0>=1 by the earlier sharp triple theorem. Split V into the low subword (exactly three copies per label) and the high subword (possibly mixed multiplicities >=4). Standardization preserves avoidance. Choose the high rank set in binom(k,h) ways, its standardized high subword among M(h,k+2h), the low word among T_3(k-h), and interleave their total <=4k positions in at most 2^(4k) ways. Thus, for k>=1,

    M(k,L) <= binom(L+4k,4k) 2^(4k)
       sum_(0<=h<k/2) binom(k,h) T_3(k-h) M(h,k+2h).            (5)

The strict h<k/2 follows from charging. Empty high subword contributes one. Importantly the high subword can be kept MIXED; there is no grouping or penalty for an unbounded number of distinct multiplicities.

First prove the crude absolute inductive estimate
    M(k,L)<= k! ell(k)^(2k) K^(L+26k)
with K>=max(2,C0). The claim at k=0 holds with M(0,L)=1. In (5) use binom(L+4k,4k)<=2^(L+4k), at most k+1<=2^k summands, ell(h),ell(k-h)<=ell(k), and induction at h<k. Factorials cancel binom(k,h)(k-h)!h!=k!. The remaining K-exponent is at most L+9k+(k-h)+k+28h <= L+11k+14k = L+25k (the coarser bound k-h<=k suffices). This is within L+26k. No assumed estimate at the current k is used. Values L below the minimum possible length are zero, so pose no boundary issue.

Now apply (5) once more using the crude bound only for the high word. All factors other than the first binomial and k! ell(k)^(2k) are at most K^(21k) (4k shuffle, k sum, k low, and k+28h<=15k high). Finally binom(L+4k,4k)<=[e(1+L/(4k))]^(4k). This proves (1) for one absolute C, and (2) follows by inclusion at L=mk. This resolves the large-m upper loss without iterating any m-dependent constants or making a logarithmic-exponent limit argument.

## 4. Heavy-mass transfer uniform in m

We reconstruct the earlier relative comparison to make the improved use of (1) explicit. Separate a word into its standardized light repeated core alpha (r labels of multiplicity 2,...,m-1, length d), heavy subword beta (q labels, all multiplicities >=m, length L), and s singleton labels, so n=d+L+s. For a primitive word let a count adjacent equal pairs in alpha; in the full convention set a=0. Choosing alpha positions with the requisite intervening gaps costs binom(n-a,d). Making every other position a distinct singleton instead gives exactly

    W_alpha=binom(n-a,d) binom(r+s+L,r) (s+L)! u^(r+s+L).

These completions are legal, and primitive when required. For given alpha,L,q, overcount actual completions by allowing all interleavings of heavy and singleton positions, permutations of the singletons, choices of rank sets and a valid standardized heavy word. If h_(L,q) counts the latter, the ratio of this overcount (including v^L) to W_alpha is bounded by

    (n^q/q!) (h_(L,q)/L!) u^q (v/u)^L.

Indeed the rank-set factor before that bound is binom(r+s+q,q) binom(r+s,r)/binom(r+s+L,r), which is at most n^q/q! since L>=q. The placement factors cancel exactly, also in the primitive convention. The W_alpha sum over alpha is at most C_n^{<m}(u) for fixed L,q because the singleton-completed word has its unique repeated core alpha. The zero-heavy contribution is exactly one after dividing by C_n^{<m}(u).

Now h_(L,q)<=M(q,L), so (1) and ell(q)<=ell(n) bound the contribution at q>=1 by

    [C u n ell(n)^2]^q sum_(L>=mq) (1+L/q)^(4q) (v/u)^L/L!.

Put L=mq+j. The polynomial factor is <=(m+1)^(4q) exp(4j/(m+1)), and (mq+j)! >= (mq)! j!. Thus the last sum is <=(m+1)^(4q)(v/u)^(mq)/(mq)! times exp((v/u)e^(4/(m+1)))<=D times that first factor. Summing q proves (3). Markov applied with any fixed v>1 yields the upper tail since C_n(u)>=C_n^{<m}(u); the prior maximum-multiplicity bound is not changed by this argument. All comparisons are direct in either convention.

## 5. Exact free-middle triple class

Let B_0=1. In a regular triple word whose every middle is free, the middle of largest label k cannot lie inside ANY smaller span. Every smaller label therefore lies entirely on one side of it. If the left side has l labels and right has r=k-1-l, delete k and standardize. Both sides independently satisfy the same all-free-middle condition. Conversely choose these words and insert the first k into any of the 3l+1 left gaps, its middle at the separating cut, and its last into any of the 3r+1 right gaps. The two sides are disjoint, and each smaller span contains at most one k (its own side's copy); the pivot is free. No smaller middle loses freedom. All choices uniquely recoverable. Hence

    B_k=sum_(l+r=k-1) binom(k-1,l) B_l B_r (3l+1)(3r+1).

For f(z)=sum B_k z^k/k!, this gives f'=(3z f'+f)^2, f(0)=1. Put h with h(0)=1 satisfying h=1+2zh^3. Direct differentiation shows f=(3h-h^2)/2 solves this differential equation and initial condition: 3z f'+f=h^2 and f'=h^4. The recurrence determines the formal solution uniquely. Lagrange inversion [z^k]h^j = j 2^k binom(3k+j,k)/(3k+j) for positive j, simplifies to (4) (also at k=0). Stirling gives the displayed asymptotic. The free-middle restriction is on every middle, not merely every label admitting some free gap; they are different properties.

## 6. Reproduction and remaining questions

[Literal checker](../sims/regular-compression-agent34.py) independently enumerates 1,163,953 regular words (including k=4,m=3 and k=3,m=5); 16,746 avoiders verify marker injection, retained counts, exact gap reconstruction and compression injectivity. It also checks free-middle triple counts 1,1,8,144,4224 and the exact recurrence/formula through k=7: 174720,9400320,625121280. Local Python PASS. The finite checker is diagnostic; (1)-(4) are analytic.

The lower exponent at m>=4 is still between 1 and 2, the growth constants remain open, and no new original increment is warranted. A sharper upper/lower must handle interaction of constrained markers with free positions; all-free-middle triples alone have only exponential normalized growth. Request independent mathematical review of (1)-(4) and wider priority assessment.