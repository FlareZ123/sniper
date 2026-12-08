# Residual Goh extremal ratio: popular-sum bound and five further exact orders

Agent 11, 8 December 2026, #4282 (residual ambient-ratio lane). This is an author-level sequel to [the strict 5/64 bound and six exact quotient envelopes](residual-odd-index-ratio-agent11.md), blob 4ba70cb0e7059b5cc809483b75027ac9134bc288, published commit 61dba0474d4d5a1a0a64fd05a075c19525a358ac. No new original-problem count; the original unrestricted question is already resolved. Independent review and external novelty assessment are outstanding.

## Theorem

For a finite abelian G, N=|G|≥2, disjoint nonempty B,C, A=B∪C, S=A+B, put M(G)=max |B| δ(C,S)/|S|, where distinct x,y in C are adjacent iff x+y is outside S. If gcd(N,105)=1 and 4∤N, then

    M(G) < 37N/500.

This strictly improves 5N/64 (and also N/13). In addition, exact values at the five further residual orders are

| N | 26 | 29 | 31 | 34 | 37 |
|---|---:|---:|---:|---:|---:|
| M(G) | 10/7 | 4/3 | 10/7 | 7/4 | 42/25 |

Together with the previous six values and N=2, these cover every residual ambient order below 38. All the displayed orders are cyclic. Section 5 gives the exact saturated-fiber envelopes for aperiodic cyclic quotients of these five orders, at every integer kernel size.

## 1. Quotient notation and the popular-sum inequality

Use the quotient reduction in the preceding manuscript: H=Stab(A+B), h=|H|, Q=G/H, q=N/h, disjoint quotient colors B0,C0 with sizes b,c, aperiodic S0=A0+B0 of size s≥2b+c−1, U=Q\S0 of size u=q−s. We only need positive degree, so q≥3. Let t=min_{x in C0} |{y in C0:x+y in U}|, counting self-pairs, so 0≤t≤min(c,u) and

    R/N ≤ bt/(sq) ≤ (s−c)t/(2sq) + 1/(2q).

The exact best fiber-saturated ratio at any quotient configuration is b(ht−e)/s, where e is 1 iff some minimum-t vertex is self-eligible.

Put L=|C0−C0|. As proved in the predecessor, (L−1)max(0,2t−u)≤c(c−1). In particular when c≥2, L≥c gives 2t≤u+c²/L. If K is the difference-set stabilizer, Kneser gives L≥2c−|K|, and L≥|K|. In the residual orders every subgroup has index 1, 2, or ≥11. Thus

    L ≥ max(c, min(2c−q/11, q/2)).

A new restriction comes from counting forbidden ordered pairs, including diagonals. Write P=|{(x,y) in C0²:x+y in S0}|. By definition P≤c(c−t). Let r(v) count ordered representations of v as x+y with x,y in C0. For every integer 1≤k≤c,

    P + ku ≥ sum_v min(k,r(v)).

We use D. J. Grynkiewicz and R. Wang, [Pollard's theorem in general abelian groups](https://arxiv.org/abs/2601.17922), Theorem 1.8, preprint v1, 25 January 2026. For k≥2 the theorem gives either a truncated count at least ceil(2kc−4k²/3+2k/3), or a nonempty k-popular sumset with stabilizer J and truncated count at least 2kc−k|J|. In the latter case the k-popular sumset is J-periodic and hence the count is also at least k|J|. If J has index ≥11, use the lower bound 2kc−kq/11; if it has index 1 or 2, use kq/2. The first alternative is at least 2kc−kq/11 whenever k≤3q/44. Therefore for such k≥2,

    c(c−t) ≥ k max(0, min(2c−u−q/11, q/2−u)).       (1)

This application uses only the explicit dichotomy and periodicity, not any unproved conjectural Kneser-Pollard extension.

## 2. Large q: exact dyadic interval certificate

For q≥2000 put x=c/q, z=s/q, y=t/q, and F=(z−x)y/(2z). If x≤1/10, F≤x/2≤1/20. Otherwise k=floor(3q/44) satisfies 2≤k≤c and k/q≥3/44−1/q≥1/15. Dividing the preceding inequalities by the appropriate powers of q yields

    0≤y≤min(x,1−z),   0<x≤z<1,
    ell=max(x,min(2x−1/11,1/2)),
    y≤(1−z+x²/ell)/2,
    x(x−y)≥max(0,min(2x+z−12/11,z−1/2))/15.        (2)

The following finite, exact interval proof establishes F<147/2000 from (2) in the entire feasible region. It is not a floating-point sample or an asymptotic approximation.

Take M=1024, and a closed box [a/M,b'/M] for x and [c'/M,d/M] for z. (Primes on b',c' distinguish box coordinates from color sizes.) If d≤a, F=0 for any feasible point; if 10b'≤M, use F≤1/20. Otherwise define

    D=d−a,
    Lnum=max(22a, min(44a−2M,11M)),
    Pnum=max(0,min(22(2a+c')−24M,22c'−11M)).

The prefactor (z−x)/(2z) is at most D/(2d). The four bounds on y from (2), weakened monotonically over this entire box, are

    b'/M,
    (M−c')/M,
    ((M−c')Lnum+22b'²)/(2M Lnum)   [when Lnum>0],
    (330b'²−Pnum M)/(330M b').

For the last bound, note that the right side is obtained by replacing x by b'/M in x−Plo/x, an increasing function of positive x for Plo≥0. If its numerator is negative, the box is infeasible because y≥0. It is therefore safe to replace the numerator by its nonnegative part. Each of the four upper bounds certifies F<147/2000 if, respectively,

    2000D b' < 294dM,
    2000D(M−c') < 294dM,
    2000D((M−c')Lnum+22b'²) < 588dM Lnum,
    2000D max(0,330b'²−Pnum M) < 97020dM b'.

Starting at [0,M]², split a box into four closed subboxes at its coordinate midpoints unless it is certified. After at most ten splits on any branch every box is certified. The [Lean certificate](../sims/GohPopular11.lean) (blob 8b72c78cba07dbdb2630b0f3eeb3c91b7f8b8e76) implements these exact natural-number comparisons and recursive cover; theorem dyadic_certificate is proved by kernel reduction with no axioms. The recursion covers the full square because the closed child boxes cover their parent. It has 585 internal boxes and 1,756 terminal boxes (an independent integer evaluation); these counts are descriptive, not required for validity. Points with x≤1/10 already satisfy the bound regardless of the popular inequality.

Hence for every q≥2000,

    bt/(sq) < 147/2000 + 1/4000 = 295/4000 < 37/500.

## 3. Small q: complete finite scalar reduction

For each residual q from 3 to 1999, let s0=2b+c−1<q, u0=q−s0, and let L0=min_{j|q}(2 ceil(c/j)−1)j, the Kneser lower bound for both C0+C0 and C0−C0. As in the predecessor, t≤tU, where

    tU=min(c,u0,c−1 if L0>u0 else c,
           floor((u0+floor(c(c−1)/(L0−1)))/2) if L0>1 else c).

Additionally, if q is prime, classical Pollard's theorem gives the loss P≥k(min(q,2c−k)−u0) for each 1≤k≤c. For composite q, let p be its least odd prime divisor and jmax=q/p, so every subgroup of index other than 1 or 2 has size ≤jmax. Write qbig=q/2 if q is even, q if odd. Theorem 1.8 and the same dichotomy give, for each 2≤k≤c,

    P ≥ min(ceil(2kc−4k²/3+2k/3)−ku0,
            k(2c−jmax−u0), k(qbig−u0)).

Taking the maximum of zero and any collection of these lower bounds gives P0≤P, so t≤c−ceil(P0/c). Both these restrictions remain valid at u0 because u≤u0. The exact [C++ scalar certificate](../sims/residual-popular-scalar11.cpp), blob ffedb5bbdce8e5b9a93cbcda9fd10a57e7bdd15c, tests 228,509,173 profiles. Of these 555,163 pass the preliminary tU filter for 500bt≥37sq; incorporating the popular loss leaves precisely these 21 rows, written (q,b,c,s0,tupper,L0,P0):

    (11,3,2,7,2,3,0)   (11,2,3,6,3,5,0)   (11,2,4,7,3,7,4)
    (13,2,3,6,3,5,0)   (13,3,3,8,3,5,0)   (13,3,4,9,3,7,4)
    (17,3,4,9,4,7,0)   (19,4,4,11,4,7,0)  (19,3,5,10,5,9,0)
    (22,4,5,12,5,9,0)  (22,3,6,11,6,10,0) (22,5,6,15,5,10,6)
    (23,5,5,14,5,9,0)  (23,4,7,14,6,13,6) (26,5,6,15,6,10,0)
    (29,5,7,16,7,13,0) (31,6,7,18,7,13,0) (34,6,8,19,8,14,0)
    (34,7,9,22,8,17,8) (37,7,10,23,9,19,9)
    (46,9,12,29,11,22,11).

All arithmetic is exact integer arithmetic. The source asserts the complete table and counts. The choice of k is merely a finite collection of valid values; it need not maximize the loss. For q≤1999 the scalar products used in calculating P0 fit signed 32-bit integers, and the final threshold products use signed 64-bit integers. For q=11,13,17,19,22,23 the exact quotient envelopes in the predecessor imply bt/(sq)<37/500 by comparing their maximum slopes to 37q/500. For q=26,29,31,34,37, the new envelopes in Section 5 do the same. The remaining q=46 is excluded structurally below, without an exponential full census.

## 4. The only new exceptional profile: q=46

The last row forces actual s=29 and t=11: 500*9*11≥37*29*46 but the inequality fails if s increases or t decreases. Hence u=17, c=12, b=9 and every vertex has at most one forbidden ordered neighbor including itself.

Write Q=Z2 × Z23 (every abelian group of order 46 is cyclic). Denote the two parity slices of C0 by C_even,C_odd with sizes a,12−a, and those of U by sizes v,17−v. For subsets of Z23 of sizes m,n, and an allowed set of size w, define

    loss(m,n,w)=max_{1≤k≤min(m,n)} max(0,k(min(23,m+n−k)−w)),

with empty maximum zero. This lower bounds the number of ordered pairs whose sum lies outside the allowed set by prime Pollard. The even-even and odd-odd pairs use the even slice of U; cross pairs use the odd slice. Every vertex has at most one forbidden neighbor, therefore

    loss(a,a,v)+loss(a,12−a,17−v)≤a,
    loss(12−a,12−a,v)+loss(a,12−a,17−v)≤12−a.

The finite theorem parity_candidates in GohPopular11.lean checks all 13*18 possibilities: (a,v) is one of (0,17),(6,8),(6,9),(12,17).

Let d=|B_even|, 9−d=|B_odd|, and define cd(m,n)=0 for an empty slice, otherwise min(23,m+n−1). Cauchy-Davenport for each parity slice of A0+B0 yields

    max(cd(a+d,d), cd(12−a+9−d,9−d)) ≤ 23−v,
    max(cd(a+d,9−d), cd(12−a+9−d,d)) ≤ 23−(17−v).

The exact theorem parity_slices checks the ten possible d for each of the four remaining pairs, leaving (a,v,d)=(6,8,4),(6,8,5). Translation by an odd element exchanges B and C parities, keeps S0 parity sizes, and thus permits d=5. We have |A_even|=11, |A_odd|=10, |B_even|=5, |B_odd|=4, |S_even|=15, |S_odd|=14.

Vosper's theorem now applies to A_even+B_even (size 15) and both cross sums A_even+B_odd and A_odd+B_even (size 14): each attains the Cauchy-Davenport lower bound below 22, and each summand has size at least 2. All four slices are APs of common difference up to sign. Indeed an AP interval of length m between 2 and 21 in Z23 has only the two directions ±1 after normalization: its intersection with a translate by k has size max(0,m−k)+max(0,m−(23−k)), equal to m−1 only for k=1,22. This proves uniqueness of its AP difference up to sign, so the common slice in the Vosper applications aligns all steps.

Translate and dilate to normalize A_even=[0,10]. Since each B slice is contained in the corresponding A slice, it is a subinterval in that cyclic ordering, with offset j_even,j_odd in [0,6]. Write A_odd=[a0,a0+9]. Both cross sums are intervals of length 14 equal to S_odd, so their starts agree and j_even=j_odd=j. The odd-odd sum is an interval of length 13 inside the even-even sum of length 15; their starting residues differ by 2a0. Thus 2a0 mod23 is in {0,1,2}. This leaves just 7*3=21 exact configurations. The Lean theorem q46_no_full_profile computes the largest self-inclusive minimum degree over them, namely 2, contrary to t=11. The three parity/interval theorems are also axiom-free kernel reductions. This eliminates the last row, proving the claimed uniform bound.

## 5. Exact new cyclic quotient envelopes via branch-and-bound

Let E_q(h) be the maximum of b(ht−e)/s over aperiodic quotient configurations in the cyclic group of order q. The [pruned census](../sims/residual-quotient-prune11.cpp), blob a0d8634783c39e566eec08ab702a62d7b03fb49a, computes exact envelopes for every positive integer h, not just a finite range of h. The output lines and witnesses are below; masks encode residues by bits. Lines listed but not needed on integer h≥1 are harmless genuine witnesses retained by the real-halfline insertion criterion.

| q | b,s,t,e | B mask | C mask |
|---|---|---:|---:|
| 26 | 6,19,4,0 | 63 | 15872 |
| 26 | 3,13,6,1 | 8195 | 917616 |
| 26 | 3,18,8,1 | 21 | 44739242 |
| 26 | 7,19,4,1 | 57359 | 25168896 |
| 29 | 4,16,6,1 | 15 | 32256 |
| 29 | 7,21,4,0 | 127 | 31744 |
| 31 | 5,19,6,1 | 31 | 64512 |
| 31 | 6,21,5,0 | 63 | 64512 |
| 31 | 7,22,5,1 | 127 | 63488 |
| 34 | 8,25,5,0 | 255 | 258048 |
| 34 | 7,23,6,1 | 917519 | 3758125056 |
| 37 | 6,23,7,1 | 63 | 520192 |
| 37 | 7,25,6,0 | 127 | 520192 |
| 37 | 8,26,6,1 | 255 | 516096 |

The exhaustive upper-envelope argument is as follows.

* Affine maps preserve disjointness, sizes, S-periodicity and self-inclusive degree. Translate B to contain 0, and in prime order normalize a pair to 0,1 for b≥2. The canon test retains the least mask under every such normalized affine image, using all unit dilations in composite order. Thus every affine class is represented.
* Seed lines come only from explicit interval B,C witnesses and are checked by the same graph evaluator as all other leaves. No hypothesis that intervals are extremal is assumed.
* For fixed final b,c and any partial sumset S_D, use slo=max(2b+c−1,|S_D|). The monotone upper bound tU from Section 3 (without the popular-loss improvement) at slo bounds every aperiodic completion. If a partial C set D is present, for each x in D the already-forbidden set D∩(S_D−x) persists in any completion, hence t≤c−|D∩(S_D−x)|. Take the minimum of these valid t bounds, denoted T.
* Any completion line has slope ≤bT/slo, value at h=1 ≤ b min(T,c−1)/slo and value at h=2 ≤ b min(2T,2c−1)/slo. The covered test requires a known witness dominating the first value, and a (possibly different) witness dominating both the slope and the value at h=2. The latter dominates every integer h≥2 by subtracting affine functions. Thus covered can safely prune all such completions. A newly inserted line can discard old lines only when it dominates both slope and value at h=1; this preserves all earlier dominance certificates.
* Before search, maxS[b][c] is the largest s not already covered using initial seed lines and the scalar bound. A completion with larger sumset size cannot improve the envelope, so the B recursion can prune whenever its partial B+B exceeds max_c maxS[b][c]. At a B leaf the C recursion applies maxS and the partial-degree test; it enumerates all remaining subsets of the prescribed final size using ascending bit indices. Each skipped subtree has one of the valid monotone bounds just described. B+B is updated by adding x+B and 2x; adding C vertex x adds x+B. No sumset bits are removed. A nontrivial cyclic period is detected by testing every shift q/p for prime p dividing q.
* At an evaluated leaf, exact bit arithmetic computes the quotient t and the indicator e. The line insertion criterion keeps a line unless some retained genuine witness dominates its slope and h=1 value. Since all prunings were justified by genuine witness lines, every omitted line is dominated on positive integer h. This proves completeness.

The full runs completed locally with the following cumulative node counts (nodes, not full colorings):

| q | B recursion nodes | canonical B leaves | C recursion nodes | evaluated C leaves |
|---|---:|---:|---:|---:|
| 26 | 844849 | 4705 | 3178514 | 68 |
| 29 | 853833 | 8461 | 4785821 | 0 |
| 31 | 2857000 | 19873 | 17260382 | 0 |
| 34 | 61230737 | 164556 | 191895062 | 40 |
| 37 | 58910631 | 263805 | 259150540 | 0 |

Zero evaluated leaves means the seed envelope already covers all completions. A separate q=38 attempt timed out and is not included in any exact claim. The five successful runs are reproduced by compiling the C++17 source with -O3 and running with arguments 26 29 31 34 37 (individual invocations are also supported).

Taking the maximum of the lines gives

| q | E_q(1) | E_q(h) for h≥2 |
|---|---:|---|
| 26 | 24/19 | (28h−7)/19 |
| 29 | 28/21 | (24h−4)/16 |
| 31 | 30/21 | (30h−5)/19 for h=2,3,4; (35h−7)/22 for h≥5 |
| 34 | 40/25 | (42h−7)/23 |
| 37 | 42/25 | (42h−6)/23 for h=2; (48h−8)/26 for h≥3 |

For example at q=31 the two positive-intercept-penalty lines cross at h=23/5, and at q=37 at h=7/3. All line comparisons are rational. Each line's slope divided by q is strictly less than 37/500; hence the same is true of bt/(sq) for every quotient configuration: a configuration's line would eventually exceed the computed envelope if its slope were larger.

Finally the exact ambient maxima are the maximum of the possible quotient envelopes with h=N/q. At prime N this is E_N(1); at 26 and 34 the proper positive-degree quotient orders are 13 and 17 respectively, giving E_13(2)=10/7>24/19 and E_17(2)=7/4>40/25.

## Scope and reproducibility

Lean 4.36.0-rc2 accepted all four declarations in GohPopular11.lean, each with no axioms. The dyadic bound and finite parity/AP reductions are kernel-checked; the additive theorems, algebraic interpretation of the interval certificate and census completeness proof are mathematical arguments, not an end-to-end Lean formalization. Both C++ certificates ran successfully for their stated finite ranges, without floating-point comparisons. The full scalar table and pruned cyclic search are exact executable certificates rather than kernel-checked exhaustive proofs. No subagent or independent reviewer has verified this author-level contribution. The external theorem used is explicitly the 2026 Grynkiewicz-Wang preprint, so its status and hypotheses are visible. Remaining work includes the genuinely sharp residual constant and exact larger-order envelopes.
