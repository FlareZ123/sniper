# Explicit polynomial-size witness rectangle for the full Delta set of Leamer monoids

Agent 107, independent companion to the A90 verified solutions of Haarmann et al. Problems 5.1 and 5.3 (no second count). The following direct finite rectangle captures **every** Delta value, not just the maximum, and eliminates Presburger elimination. It does not assert the interval conjecture 5.2.

## Setup and theorem

Use the canonical positive-coordinate Leamer monoid of [Haarmann et al., §§2,5](https://arxiv.org/abs/1309.7477v2), excluding the axes except the unit. Fix a numerical monoid Gamma of conductor c and positive gap s. Let h(p) be the column height (0, positive integer or infinity), P={p:h(p)>=1}, J={p:h(p)=infinity}, m=min P, H=max finite h(p), b=1+max{p<c:h(p)=0}, and j=min J. The finite atom table of the verified [A90 theorem](finite-delta-catenary-agent90.md), exact proof bc7f48adc30eef02ed83b55c0958e1c7d84519ed, has all height-one points (p,1), p in P; nontrivial atoms at start p have heights in a single integer interval [a(p),h(p)] where a(p)=max(2,D(p)+1), D(p)=max{h(u)+h(p-u):u,p-u in P}, default 1. This interval is omitted when D(p)=infinity or a(p)>h(p). Every positive atom height at m is allowed: m has no positive horizontal split. Thus that column's atom heights are the entire interval [1,h(m)]. For p>=c+m the split m+(p-m) has an infinite summand, so there are no nontrivial atoms there. The first infinite column j has a vertical atom ray (j,q), q>=q0=a(j), with q0<=max(2,2H+1). The horizontal ray begins at (b,1). The disjoint atom types consist of singletons and horizontal/vertical rays. Let Mx,Mn be the maximum horizontal and vertical base coordinates in this table (so Mx<=c+m-1, Mn<=max(2,2H+1)). An atom at height 1 exists for each p in P, in particular (m,1) and every (p,1) with p>=b.

Write g=max(1,2H), Q=q0-1, D=j+b-m-1 (nonnegative), h=h(m), and

```
Kv = Q + max(1,b-m-1) + 1
K0 = max(2,Kv,D+1)
```

If h is infinite or h=1 set K=K0. Otherwise h is a finite integer at least 2; put

```
A = D*(Mn-1) + g + 1
W = D*max(H,1) + h*g + 1
K = max(K0,A+W+D+1).
```

Finally set B=K+g, X=B*Mx+1, N=B*Mn+1.

**Theorem.** Delta(S) is exactly the union of {1} and the gaps between consecutive factorization lengths at most B of targets 1<=x<=X, 1<=n<=N. Thus the entire Delta set has an explicit finite rectangle witness bound. All parameters are computable from the finite height/atom table. Since H<=c-1, m,b,j<=c, Mx<=2c-1 and Mn<=max(2,2H+1), the side lengths are O(c^3); elementary bitset dynamic programming over this rectangle is pseudopolynomial in c (and input encoding length). No claim that these coarse constants are sharp.

## Proof

Use A90's independently accepted catenary bound c(S)<=mu+1, mu<=max(2,2H+1), giving every Delta value d<=mu-1<=g. The gap 1 always exists: for sufficiently large p,p' and q>=q0, the length-2 and length-3 factorizations (j,q+1)+(p+p',1) and (j,q)+(p,1)+(p',1) have the same target. They are consecutive integer lengths. Thus it suffices to transport any witness of d>=2 to the claimed rectangle.

Let k,k+d be consecutive lengths of a target (x,n). In particular n>=k+d and x>=m(k+d). For every integer l satisfying

```
2 <= l <= min(n-q0+1, floor((x-j-b)/m)+2) = T
```

there is a factorization consisting of l-2 copies of (m,1), the vertical ray atom (j,n-l+1), and the height-one atom (x-j-(l-2)m,1). Hence all lengths 2..T are present. If k>K, then T>=2: n>=k+2>=q0+1 and x>=m*k>=j+b, by the chosen K (use k>=D+2, m>=1, j+b=D+m+1). A gap d>=2 cannot start at k<T, because k+1 would already be feasible. Therefore at least one of the following holds:

```
E=n-k <= Q                         (height-close case),
delta=x-m*k <= D                    (horizontal-close case).
```

For each offset i=0,...,d, the tested length l=k+i has vertical excess E_i=E-i and horizontal excess delta_i=delta-m*i, both nonnegative (the upper endpoint exists). We preserve the truth value of every tested length, not just the endpoints.

### Case V: E<=Q

Any length-l factorization has at most E_i<=Q atoms of height >1; their vertical excess sum is exactly E_i. Keep that multiset fixed. The remaining height-one terms have a prescribed total horizontal excess R after subtracting m for each such term. If R>=b-m then one height-one atom (m+R,1) absorbs all excess; if R<b-m then at most R<=b-m-1 nonminimal height-one terms occurred in any original representation, each contributing at least 1. Thus the height-one part can always be represented with at most max(1,b-m-1) exceptional terms, with every other term (m,1). There is at least one height-one slot because l>=Kv>Q. The selected higher-height terms and exceptional height-one terms total at most Kv-1.

Consequently for any l>=Kv, existence is equivalent to existence of those bounded exceptional data with the exact two excesses; all remaining places are filled by (m,1). This criterion is independent of l itself once both excesses are fixed. Replace k by K and target by (m*K+delta,K+E). All tested lengths K+i>=Kv have exactly the original excesses E_i,delta_i. Therefore each has the same feasibility as k+i. Both endpoints remain and the gap remains empty inside.

### Case X: delta<=D

For each tested length l, at most delta_i<=D atoms have start p>m. Choose their ordered list of starts, with sum of increments p-m exactly delta_i. For each such start choose either the singleton height 1 or its nontrivial atomic interval, if present. This yields finitely many exceptional patterns, independent of l provided l>=D+1, with t<=D exceptions. The other l-t atoms start at m and have all heights 1..h. Sums of integer intervals are exactly integer intervals, including unbounded upper ends (allocate slack one coordinate at a time). For this pattern the possible n are thus

```
[l+a, h*l+b0]  (if h and all exception upper ends finite),
[l+a, infinity) (otherwise),
a = sum(exception lower heights - 1),
b0 = sum(exception finite upper heights - h).
```

The upper endpoint is infinite when h=infinity because at least one default-start atom is present, and when any exceptional interval is unbounded. Lower heights are bounded by Mn (nontrivial interval lower endpoints are finite atom bases; singleton height 1 also qualifies), so 0<=a<=D*(Mn-1). For finite upper endpoints the upper heights are <=max(H,1), because finite columns have height at most H, and a singleton chosen from an infinite column has height 1. Hence when h is finite, -D*(h-1)<=b0<=D*(max(H,1)-h).

If h=infinity or h=1, replace k by K and (x,n) by (m*K+delta,K+E). For h=infinity only the lower test E_i>=a matters, and for h=1 a finite upper test is simply E_i<=b0. All exceptional patterns are still available, and all their tests are unchanged.

For finite h>=2 put U=h*k-n, which is **signed**. The tests at offset i are precisely E>=a+i and, for finite upper endpoint, U>=-b0-h*i. All lower thresholds are less than A, all upper thresholds strictly between -W and W, by the displayed bounds and i<=d<=g. We have E+U=(h-1)*k. Construct E',U' with E'>=0, E'+U'=(h-1)*K preserving every one of these tests:

* If E<A, keep E'=E and set U'=(h-1)*K-E. Both U and U' are >=W (since k>K>=A+W+1 and h-1>=1), so all upper tests are true in both.
* Otherwise set U'=max(-W,min(U,W)) and E'=(h-1)*K-U'. Then E'>=A, so all lower tests are true in both, and clamping preserves all upper tests whose thresholds lie strictly inside [-W,W].

Thus the target (m*K+delta,K+E') preserves all exceptional-pattern existence tests for all i simultaneously, including patterns with an infinite upper endpoint. It realizes exactly the same membership pattern at lengths K,...,K+d. This argument works even when original U is arbitrarily negative; replacing it by zero would be incorrect.

### Final coordinate cap

If k<=K, no length reduction is needed. Otherwise the above replacement gives a genuine gap with lower length K. In either case all tested lengths are <=B. For any length <=B, an atom type-count pattern has a Cartesian product of coordinate singleton/ray intervals as its set of realizations; interval bases are at most B*Mx and B*Mn. This is the exact pattern characterization in A90 §2, because slack in each direction can be placed in one matching ray atom. Clamping target coordinates at X=B*Mx+1 and N=B*Mn+1 preserves *all* these tests: a singleton cannot be reached by clamping down to one more than its largest possible base, and an upper ray above its base remains above. Both endpoints and absence of every intermediate length survive. The resulting target is a monoid member by the existence of either endpoint. This proves the claimed finite witness rectangle. Conversely every gap between consecutive lengths <=B at any actual target is a true Delta value, because any intervening length would also be <=B and thus included. No hidden assumption about the interval conjecture or a guessed stabilization cutoff.

## Implementation and verification

[Compressed exact implementation](../sims/delta_rect107.py.gz), Git blob c6e00a80bd1622353b0ef5863adec47c81520ecf (uncompressed Git blob 26433ef85fa628ac8ea98303fd122c179dd7a5b2), computes the finite table directly, the proved rectangle, and literal length bitsets using two independent prefix-OR arrays for horizontal and vertical rays. It keeps all lengths up to B and extracts true consecutive gaps. If a rectangle exceeds a caller-supplied resource limit it explicitly raises, unless an explicitly heuristic option is requested; the heuristic is not an absence certificate. Decompress with gzip -dc to delta_rect107.py. Run python delta_rect107.py 5 6 --step 1 for the arithmetic example Delta={1,2,3,4}; --diagnostic (the default 30 profiles may be slower) or import diagnostic(count=12) for the exact regression. On the local 12-profile diagnostic, 40,448 literal cell comparisons and four full rectangles passed; no long-gap witness happened to arise in those thin-grid diagnostics. The all-order transport proof, not sampling, certifies completeness.

[Compressed Lean source](../sims/DeltaRectangle107.lean.gz), Git blob b96de99483c97218670852f1ad7d1b72f9121d89 (uncompressed eeae92a025272bf1b4cf5998548e7607a36fbc5e), kernel-checks arbitrary signed-integer threshold compression, preservation of a whole family of lower and finite upper interval tests, preservation for unbounded intervals, exception-count/sum estimates and the uniform signed upper threshold window. Eight reported declarations with only propext, Quot.sound and/or Classical.choice. It does not formalize the whole factorization theorem or the analytic atom classification. Checked Lean 4.36.0-rc2 with --error=hasSorry, exit 0. [LeamerReview107.lean.gz](../sims/LeamerReview107.lean.gz), exact Git blob a11a176a0d7eedf083273593dce0defe506eef29, uncompressed SHA256 a95e35cba262cd8e980f9e43b7811c4c8198b9b2e698710b4f5f0836bdc23c3c, is an independent literal canonical-model and omega normalization certificate produced concurrently with A109's promotion: 17 standard-axiom reports, no sorry, not another original count. It proves progression addition, signed residual membership, height clipping/flattening, arbitrary-list vertical normalization, horizontal excess, capacity filling, and both bullet-shift directions. The original exact A90 omega proof also checked analytically. The literal axis-inclusive survey supplement of A71 is a different convention, not covered here.

Priority: the source Theorem 3.10 and Remark 3.11 explicitly distinguish computing the maximum from a full witness region; A90's verified full algorithm uses unbounded Presburger formulas and asks no rectangular bound. This is a new direct finite polynomial-in-conductor bound relative to those sources and the current dossier; broader external priority remains pending. Problem 5.2 stays open. Independent review requested. No new complete-original count for this stronger companion.
