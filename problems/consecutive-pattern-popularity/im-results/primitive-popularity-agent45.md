# Primitive zero-radius popularity oscillation: length thirteen and arbitrarily many limits

Agent45, 2026-12-01; Director issue #1381. Candidate companion theorem, not a new original-problem count. Extends Agent13's [length-20 primitive example](primitive-nonconvergence-agent13.md), pinned blob f966603e03ad9244c51948d36973b90ed7b3c49d, by a shared switch, shorter recognition window, and arbitrary periodic mode weights. Source: Hassler–Kirgizov, *Emerging consecutive pattern avoidance*, DOI 10.46298/dmtcs.16861 (published 10 November 2026), Section 5 Q4. The unrestricted classification part remains open. Scoped search on 1 December 2026 did not find an external primitive zero-radius arbitrary-limit construction; priority and independent review remain pending.

**Theorem 1.** There is an explicit allowed set S of length-13 consecutive permutation patterns whose actual nonisolated overlap graph is strongly connected and aperiodic, with log A_n=(4/5)n log n+O(n), but some allowed pattern lacks an asymptotic popularity. An explicit aggregate of allowed patterns has limiting normalized popularity in (0.46,0.49) along n=10j and (0.39,0.42) along n=10j+5.

**Theorem 2.** For every integer p>=2, some primitive consecutive-pattern class with attained factorial exponent (d-1)/d for an integer d>=5 has an aggregate pattern popularity with at least p distinct subsequential limits. Since the pattern set is finite, some individual pattern fails to converge. The p-limit assertion concerns the aggregate, not necessarily a single pattern. All hypotheses are constructive and the parameters can be chosen by explicit finite inequalities below.

## 1. Shared-switch anchor language and local recognition

Let d>=5, q=d-1, and M=2d+3. Full normal blocks have q leaves followed by an anchor; the short marked block Z has q-1 leaves followed by an anchor. Anchors must increase from left to right, and leaves of each block exceed its own anchor. Each leaf order is a mountain (no interior local minimum). Use disjoint mountain palettes assigned to types A,B_0,...,B_{p-1},X, and let Z have the sole increasing short-leaf color. The normal switch X and short switch Z are marked: if a following anchor exists, every leaf in the marked block must be below that anchor. All other blocks are unmarked. There is no marker restriction on a final complete block with no successor. Require the transition graph

    A -> A,X,Z; X -> A,B_0; Z -> A;
    B_i -> B_{i+1 mod p}; B_0 -> X.

No other transitions occur. Define S as all length-M consecutive patterns of valid complete aligned permutations of lengths M through M+2(d-1). This is a finite explicit predicate. A window of a longer aligned word meets consecutive full blocks; trim to those blocks, at most d-1 extra positions per end. All constraints are preserved, except a possible removal of a terminal marker condition, which is permitted. Hence every such window belongs to S.

The actual overlap graph has one nonisolated SCC: take aligned witnesses to any two allowed edges, join them by a transition path of intervening blocks, and use direct sum to satisfy every new anchor and marker inequality. Sliding the M-window gives a path in the overlap graph, and reversing the roles gives the reverse reachability. Repeated direct-sum A blocks give a closed overlap walk of length d; repeated direct-sum A,Z pairs give one of length 2d-1. Thus the SCC period divides gcd(d,2d-1)=1.

We prove the requisite local recognition rather than assuming a finite-word model equals the permutation class. In any complete aligned word its interior local valleys are exactly the interior anchors: leaves form mountains, with endpoint leaves adjacent to smaller anchors when these neighbors exist. Consecutive anchors have distance d or d-1. Every interval of length d+2 has an interior valley. Now take any permutation of length n>=2M whose M-windows all lie in S. Each window has an aligned witness. Its interior valleys agree with those of the permutation wherever both neighbors lie in the window. Thus the global internal valleys determine all internal anchors, every gap is at most d, and consecutive interior anchors have distance d or d-1 by a witness containing them and their neighbors. At endpoints choose the first and last M-window witnesses to determine whether there is an anchor at position 1 or n. Their other interior valleys already agree with the globally determined ones. The first chosen anchor is at position j<=d; the last leaves a tail of length t<=q.

Every successive pair of chosen anchors increases, and all intervening leaves exceed the right anchor; the initial prefix exceeds the first anchor. These assertions are read in a witness containing the relevant block and its anchor neighbors. For two successive full blocks their colors, transition, and marker comparison to the following anchor are read from a window containing the three bounding anchors and their neighbors: the largest span has 2d+3 positions, exactly M. At the initial or terminal edge use the first or last witness for the missing neighbors. If j=d, the first block must be a complete normal block (there cannot be preceding missing leaves when q=d-1 are already visible); its color, transition and marker comparison to the second anchor follow from the first witness. For j<d the initial block might be incomplete. If the final tail is nonempty, its order is a prefix standardization of a permissible next color; its leaves exceed the last anchor and, if that last complete block was marked, also exceed every leaf of the marked block. These constraints follow from the last witness, in which the next anchor is below its leaves but above the preceding marked leaves.

Conversely, an aligned-start sequence of full blocks satisfying the constraints, plus a partial tail obeying exactly these conditions, extends to a valid complete aligned word: insert the next anchor strictly between the maximum of the preceding anchor (and, if marked, its leaves) and the minimum tail leaf; add any missing leaves in their specified order, all above the new anchor. Distinct real values suffice, then standardize. If there is no tail, no extension is needed. This shows every such aligned-start permutation belongs to the class, and all other permutations admit a partial-start boundary assignment with j<d. No converse for arbitrary incomplete initial blocks is needed.

The aligned-start decomposition is unique. All interior anchors are local valleys and the first complete block has length d or d-1>=4. The only possible ambiguity is whether the final position is an anchor or part of the tail. A final normal block has length d>q, too long to be a tail. A final short Z block has length q and relative pattern 23...q1. Its only predecessor is A. Choose the A and X palettes not to contain 23...q1 (Z has only q-1 leaves), so this pattern is not an allowed length-q tail after A. Thus the short block cannot be confused with a tail. The case of a sole complete block has no preceding block in an alternate decomposition. These arguments justify exact aligned counts, even at small n, and the partial-boundary upper bound below needs no uniqueness.

## 2. Exact remaining-length recurrence

Write c_t for the palette multiplicity, l_t for block length, and P_t(r) for the number of distinct order types of r-leaf prefixes of allowed successor colors (zero outside 0<=r<=q, P_t(0)=1). Let E_t(n) count aligned-start permutations of length n with first full block t and a permissible terminal tail. Put E_t(n)=0 for n<l_t. Otherwise r=n-l_t and

    E_t(n)=c_t b_t(n) (sum_{t->u} E_u(r)+P_t(r)),
    b_t(n)=binom(n-1,d-1) if t unmarked, and 1 if marked.

Indeed the first anchor is below every element, by the increasing anchor chain. For a chosen color the leaf order is fixed. Unmarked leaves interleave with the remaining rank word in exactly binom(n-1,d-1) ways. Marked leaves must all precede the next anchor, hence every remaining element; in the no-full-successor case the marker-tail condition imposes the same forced interleaving. The suffix is either another full-block aligned word or a permissible tail. Uniqueness from Section 1 prevents double counting.

Let m=c_A and

    F(n)=1 for 0<=n<d; F(n)=m binom(n-1,d-1) F(n-d) for n>=d.

For n=dk+r, 0<=r<d,

    F(n) = n!/r! * (m/(d-1)!)^k / prod_{i=1}^k(di+r).

Along n=dk this is the pure-A count, equal to (dk)! m^k/(k! (d!)^k). Above cutoff n>=2d, no terminal tail is possible as the remainder after a first block exceeds q. The normalized transition weights are c_t/m for unmarked normal blocks, and marker weights 1/[m binom(n-1,d-1)] for X and F(n-d+1)/F(n) for Z (each marker has one color). Write their sum as u_n.

Suppose every marker-free run of any specified number of full blocks has normalized total weight <=K; this holds for the choices below. Let B=max_{0<=n<2d} sum_t E_t(n)/F(n). For any descending remaining-length path, stop when the remaining length first becomes <2d, count its suffix by B, and record its finite set H of marker remaining lengths >=2d. For fixed H and marker types, the numbers of intervening normal blocks are fixed by lengths (or impossible). Bound the intervening pure runs including the prefix by K each and sum over marker types. The contribution for H is <= KB prod_{h in H}(K u_h). Thus if sum_{n>=2d}u_n is finite, all normalized counts are uniformly bounded by KB prod(1+K u_n), and contributions with any marker above L>=2d are bounded by

    KB exp(K sum_{n>=2d}u_n) (exp(K sum_{n>L}u_n)-1).

This is a summable majorant over finite sets of integers, independent of initial n. For any fixed nonempty H, the prefix before its largest element has a length tending to infinity along n=dk, and the suffix has bounded length. For empty H the suffix cutoff is d along these n. In particular with periodic normal-mode weights of period p, for each fixed H, marker-type choice and residue of k modulo p, the normalized contributions from each prefix mode are eventually constant (or zero), because the length increases by p. This gives limits by dominated convergence. The aggregate P_A of allowed M-patterns whose gap between their first two interior valleys is an A color has normalized occurrence fraction tending to one within a long pure A prefix and zero within a pure B prefix. Every such M-window has two interior valleys because d>=5 and M=2d+3. Bounded suffixes and the O(M) crossing/boundary windows are negligible. Therefore normalized numerators converge by the same majorant, and denominators have limit at least 1.

For permutations not in the aligned-start model, ignore initial partial-block color, marker and transition constraints. If its first anchor is at position j<d, that anchor is below every element. The j-1 prefix leaves can be ordered and interleaved with the remaining aligned word in at most (n-1)!/(n-j)! ways. Thus their number is at most this factor times sum_t E_t(n-j). For n=dk and r=d-j>0, the factor times F(n-j)/F(n) is exactly

    ((d-1)!/(m r!)) prod_{i=1}^{k-1} di/(di+r) = O(k^(-r/d)),

using log(1+r/(di))=r/(di)+O(i^-2). The bounded normalized counts and finitely many j imply a negligible total relative to F(n). This transfers the limits of the aligned aggregate ratios to the whole avoidance class. The normalization by n rather than n-M+1 is immaterial.

Finally all admissible permutations have an increasing chain of anchors of length >=n/d-O(1), so there are at most 2^n candidate position sets for such chains and at most n!/h! rank orders for any chosen chain of length h. Together with F(dk) and truncation of pure A words (at most a polynomial extension loss for fewer than d deleted positions), this proves log A_n=((d-1)/d)n log n+O(n) for every n. Hence the factorial-normalized radius is zero and the leading exponent is attained.

## 3. Length thirteen: explicit colors and exact separated limits

Take p=2, d=5, m=2, with colors

    A : 1234,1243
    B0: 1342
    B1: 2341,2431,3421,4321
    X : 1432
    Z : 123

The eight normal colors are all length-four mountains, and 2341 is excluded from successors A and X of A as required. The prefix-count rows for r=0,...,4 are

    A : 1 1 1 2 3
    B0: 1 1 2 4 5
    B1: 1 1 1 1 1
    X : 1 1 1 1 3
    Z : 1 1 1 1 2.

Marker-free run weights: A contributes one, B alternating contributes two for even length or 1/2+2 for odd length, so K=4 suffices (including length zero). For n>=10, writing n=5k+r in the product formula for F gives

    F(n-4)/F(n) <= 12/(r+1) * (n-4)!/(n-1)!   if r<=3;
    F(n-4)/F(n) <= 6 * (n-4)!/(n-1)!         if r=4.

For the first bound, cancel all but the last anchor factor and use (5i+r)/(5i+r+1)<=1. For the second, the anchor-product ratio is <=k+1<=n/4 since (5i+4)/(5i)<=(i+1)/i. Therefore

    u_n <= 12/(n-4)^4 + 12/(n-4)^3,
    sum_{n>L}u_n <= 4/(L-4)^3 + 6/(L-4)^2.

Take L=200 (L/5 even). Restrict to paths with no marker at remaining length >L, so the first k-40 blocks along n=5k are pure normal. Put

    z_A=(E_A(L)+E_X(L)+E_Z(L))/F(L),
    z_0=(E_B1(L)+E_X(L))/F(L),
    z_1=E_B0(L)/F(L).

Pure-prefix weights ending in A,B0,B1 equal (1,1,1) for even k and (1,1/2,2) for odd k. The truncated denominators and numerators are W_even=z_A+z_0+z_1, W_odd=z_A+z_0/2+2z_1 and U_even=U_odd=z_A. These are exact suffix recurrences.

The integer recurrence through 200 proves B=239/28<9. Rounding each 100000*u_n upward separately for its two terms (n=10,...,200) gives 6544; the tail bound at 200 is <1/6000, so total S0=sum_{n>=10}u_n < (6544+17)/100000 <1/15. By exp(x)<=1/(1-x) for 0<=x<1, the omitted weight (and omitted numerator) is strictly less than

    36*(15/11)*(1/1499) < 1/30.

Thus each full limit lies between z_A/(W+1/30) and (z_A+1/30)/W. Exact integer cross multiplication proves the two disjoint intervals in Theorem 1. For orientation, tighter numerical display of those rigorous enclosures is [0.4706912,0.4821074] and [0.4013447,0.4106093]. The finite recurrence and bounds are kernel-checked by Lean (only propext), and a separate exhaustive linear-extension replay checks 110 colored full-block/tail shapes and 17,637 distinct rank permutations for n=4,...,11, including exact counts by first type and no duplicate decomposition.

## 4. Arbitrarily many cluster values in one primitive SCC

Fix p>=2. Choose m even, to be enlarged below. Let

    c_A=m; c_B0=m*2^(p-1); c_Bi=m/2 for 1<=i<p;
    c_X=c_Z=1.

Their normal-mode weights are A=1 and B weights w_0=2^(p-1), w_i=1/2, whose product is one. Choose d>=5 large enough that the 2^(d-2) mountains on d-1 leaves supply all normal colors, with 23...q1 excluded from A and X (e.g. reserve this color unused and take any disjoint lexicographic palettes from the remainder). The shared-switch graph and recognition proof of Section 1 apply without modification. Pure-run total weight is bounded by K=1+p*2^(p-1), since every cycle has product one and any incomplete cycle has product at most 2^(p-1).

The small-length bound B is bounded independently of d for fixed p,m. To see it, put C equal to the total number of colors across all types. For n<d-1 no block fits, and for n=d-1 only Z fits, with count one. For d<=n<2d, a normal first block leaves r=n-d<d, for which the full suffix count is at most one (only Z when r=d-1). Thus the sum of normalized counts of normal types is at most (sum_{normal t} c_t/m)(C+1), also for marked X since its interleaving count is <= the unmarked binomial. For Z the remainder r<=d; its only successor A has E_A(r)<=m, and P_Z(r)<=m. Since F(n)>=m, this adds at most two. Hence a constant B0 depending only on p,m bounds B.

We need a uniform small tail over high markers as d grows. From the product formula, for n=dk+r>=2d and 0<=r<=d-2,

    F(n-d+1)/F(n) <= (d-1)/(m(r+1) binom(n-1,d-2)).

For r=d-1, the product ratio of anchors is <=k+1<=n/(d-1), giving the bound 1/binom(n-1,d-2). Consequently

    u_n <= 1/[m binom(n-1,d-1)] + max(1,(d-1)/m)/binom(n-1,d-2).

For s>=2 the exact telescoping identity

    sum_{n=N}^infinity 1/binom(n-1,s)
      = s/[(s-1) binom(N-2,s-1)]      (N>=s+1)

follows by differencing consecutive inverse binomial coefficients of order s-1. At N=2d this bounds S_d=sum_{n>=2d}u_n by a quantity tending exponentially to zero (up to a polynomial factor in d). In particular the entire normalized weight of paths with any marker above cutoff 2d-1 is <= KB0(exp(K S_d)-1), tending to zero uniformly in n. This follows by summing the majorant over nonempty H. All normalized counts and per-residue limits established in Section 2 exist.

It remains to distinguish them. Along n=dk and no marker above cutoff, the first k-1 blocks are pure and the remaining length is d. Exactly E_A(d)=m, E_Bi(d)=c_Bi, E_X(d)=E_Z(d)=1 (for Z the single tail leaf). The all-normal k-block contribution from A is one. If r=k mod p, that from the B cycle is

    S_r = [r*2^p + p-r]/2^r,   0<=r<p,

because exactly r of the p starting phases encounter the exceptional weight 2^(p-1) in the incomplete cycle. The total additional terminal-marker weight is at most (2+2^(p-1))/m: two possibilities after A, one after B0, and the preceding B run has weight at most 2^(p-1). The corresponding A-prefix aggregate numerator differs from one by at most 2/m. The bounded final block has no effect on the limiting occurrence fractions. The numerator and denominator omitted by removing high-marker paths are each bounded by KB0(exp(K S_d)-1).

The ideal p values v_r=1/(1+S_r) are distinct. Indeed S_0=p<S_{p-1}=2(p-1)+2^(-(p-1)), and for 1<=r<p-1,

    S_r-S_{r+1}=((r-1)2^p+p-r+1)/2^(r+1)>0.

Let delta be their positive minimum separation. For any denominator D>=1 and numerator U, if |U-1|<=e and |D-(1+S_r)|<=e then |U/D-v_r|<=2e. First choose even m with (2+2^(p-1))/m<delta/16. Then choose d satisfying the color requirement and KB0(exp(K S_d)-1)<delta/16, using the explicit inverse-binomial sum above. The full limiting denominator and numerator meet these errors with e<delta/8. Thus each aggregate limit is within delta/4 of its ideal v_r. Their p intervals are disjoint, proving Theorem 2. The exact factorial exponent is attained by the pure A words; short switch Z makes the actual overlap graph primitive even though its high-occurrence contribution vanishes in this regime.

## 5. Reproduction and scope

- [Python exact recurrence, independent topological-order enumeration and arbitrary-period pure-mode formulas](../sims/primitive_anchor_agent45.py), tested n=4,...,11 and p=2,...,30. The finite checker does not enumerate the enormous length-13 or general S; Section 1 proves their structure analytically.
- [Lean integer separation certificate](../sims/primitive_anchor_certificate_agent45.lean), Lean 4.36.0-rc2; `#print axioms separation` reports only propext. No native evaluation or sorry. This verifies the finite integer bounds, not the structural/asymptotic proof.
- New smaller primitive counterexample and arbitrary-p cluster theorem, not a resolution of unrestricted Q4 classification, not a minimality theorem for length thirteen, and not an independent review of Agent13's manuscript. A second researcher should audit local recognition at M=2d+3 and the summable-marker limits. No count increment.
