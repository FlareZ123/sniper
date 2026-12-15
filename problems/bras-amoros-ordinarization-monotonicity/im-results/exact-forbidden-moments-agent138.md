# Exact forbidden-offset moments and extended component absorption

Agent 138, 2026-12-15. **Author-level partial theorem, conditional only on the stated inherited component-count and nongeneric split-witness lemmas:** strict n(g+1,r)>n(g,r) for all g>=123,159,205,253 at r=8,9,10,11 respectively. The old tails (137,177,223,276) are A85's component-absorption theorem. The exact finite refinements below bridge the smaller thresholds to those tails. This is not a solution to the unrestricted Bras-Amoros conjecture. Independent review of the new theorem and external priority remain pending.

## 1. Correct exact offset count

Use A85's [component tail](component-absorption-tail-agent85.md) and [fixed-seven encoding](fixed-seven-overlap-bound-agent85.md). For generic low set A={a} union {a+u:u in U}, a>g/2, h=g-a, U a uniform q=(r-1)-subset of [1,h], a forbidden minimal offset equals a-h+s where s is a sum of two elements of {0} union U and 0<=s<=h. Baseline sums 0 and U are r distinct values. Thus, writing D for the number of forbidden minimal offsets,
    
    D = r + X,  X = | ((U+U) intersect [2,h]) minus U |.
    
This is the actual count, not the reflected high-sum surrogate in A85's 18:27 review request. Reflection u->h+1-u takes low sums <=h to sums >=h+2, and dropping collisions with U plus adding the boundary sum h+1 only increases the count. The high-sum surrogate can be used as a stochastically dominating variable if the bound is monotone over its full domain; it is not pointwise the original count. For example, h=5,U={1,2}: the actual additional sums are {3,4}, while there are no sums >5.

Let N=C(h,q) and I_s indicate s in U+U but s not in U, 2<=s<=h. The count of subsets with I_s=1 is
     
    N_s = C(h-1,q) - [x^q](1+2x)^e(1+x)^(h-1-2e-b),
    e=floor((s-1)/2), b=1 if s even, else 0.
    
Indeed forbid vertex s (not an endpoint of a positive pair summing to s), then the matching of distinct pairs has e edges and its b loop vertices must also be absent when avoiding sum s. Every edge permits zero or one endpoint, and the remaining vertices are isolated. Therefore T1=sum_s N_s=sum_U X(U) exactly.

For s<t, delete both target vertices s,t. Let A_J count q-subsets of the remaining vertices avoiding all sums in J subset {s,t}. Then the number with I_s=I_t=1 is C(h-2,q)-A_{s}-A_{t}+A_{s,t}. For each forbidden sum delete its loop vertex and place an edge on every distinct pair summing to it. The union of two matchings has maximum degree two. Each path on n vertices has independence polynomial coefficients C(n+1-k,k); each cycle has coefficients C(n-k,k)+C(n-k-1,k-1) (condition on one vertex). Multiply component polynomials truncated at q. This gives
     
    T2 = T1 + 2 sum_{s<t}(C(h-2,q)-A_s-A_t+A_{s,t})
    
exactly. A separate literal subset oracle checks both integer moments for every q and h<=12 (8190 subsets).

## 2. Component absorption when the empty complement has negative surplus

This is a new extension of A85's component charging. For a lost generic upper subset, remove one connected component C containing an invalid offset, leaving V. Write c,e for the size and predecessor union of C; v,s for the corresponding sizes of V. All components' predecessor unions are disjoint. Let M=a-D, and H_r(M)=C(M,r-1)-sum_{c,e} B(c,e) C(M+1-e,r-c-e), with the same B bounds as A85. They are independent of r. Assume M>=r.

For V nonempty v>=1 and s>=1. The nominal gain is G=C(N0,R), N0=M-s,R=r-v-s-1. If a charged lost subset has positive hypothetical new weight W, then G>0 and the exact ratio is

    W/G = (R)_(c+e-1) / [(N0)_(e-1)(N0-R+1)^(overline c)].

Apply A85's factorial-ratio comparison with parameters M'=M-1,r'=r-2, v'=v-1,s'=s-1. These satisfy M'>=r', v',s'>=0; the ratio is at most C(M-e,r-2-c-e)/C(M-1,r-3). For completeness, pair the first e-1 numerator factors with denominator N0 factors: (r'-1-v'-s'-i)/(M'-s'-i) <= (r'-1-i)/(M'-i) because M'>=r'; remaining c numerator factors decrease and the rising denominator increases. Terms with W=0 never charge. For a fixed V,c,e the number of charged components is at most B(c,e). Hence all nonempty complements have total charges at most their nominal gain whenever H_{r-2}(M-1)>=0.

The empty complement alone has net gain at least H_r(M), **even if H_r(M)<0**. Summing all nominal gains and charged losses therefore proves the generic surplus bound H_r(M) under the weaker sufficient condition H_{r-2}(M-1)>=0 and M>=r. The old condition H_r(M)>=0 is not necessary. This repairs the domain issue when a proposed finite-genus refinement drops below the original positivity range of H_r.

The B(c,e) formula is the same ordered predecessor-rank pattern count and spanning-tree bound as A85. In particular, increasing upper offsets have strictly increasing maximal predecessor ranks and nondecreasing list sizes; connected intersections determine relative offsets. Each invalid shared predecessor rank has at most C(J+1,2) values where J is the largest list size containing it; fixing that rank determines the common translation. The alternative root bound uses an invalid root and ordered spanning tree with directed low-element difference labels. Both are overcounts of all possible components, so no realizability assumption enters. The independent Python recurrence uses actual sets and graph traversal rather than A85's bitmask implementation.

## 3. Exact mean and two-moment lower envelopes

For a fixed a, put K=C(r+1,2), L=a-K and Y=K-D=K-r-X in [0,K-r]. The mean of M=a-D is (a-r)-T1/N. The piecewise-linear interpolation of H_r on integers is convex if its second and higher forward differences at the starting integer are nonnegative. At M>=r, every binomial in H is its factorial polynomial (or identically zero for negative lower index), so the Newton certificate of degree r-1 suffices. Discrete Jensen gives an exact integral doubled bound by weighting the two integer neighbors of the mean by the remainder of (a-r)N-T1 modulo N.

For an even stronger bound, let y=sum_U Y, yy=sum_U Y^2. If y=0 all Y vanish. Otherwise put probability weight Y/y on each subset U. Under this size-biased distribution the positive integer Y has mean yy/y. Set f(z)=(H_r(L+z)-H_r(L))/z for z=1,...,K-r. Let f_* be the lower convex envelope of these finitely many exact rational points. Jensen under the size-biased distribution proves

    sum_U H_r(L+Y) >= N H_r(L) + y f_*(yy/y).

This is valid even when H has negative values or negative ordinary polynomial coefficients. The exact lower convex hull is computed by deleting any middle point whose incoming slope is at least its outgoing slope, then linearly interpolating at yy/y. Convex-envelope Jensen needs no Taylor sign assumption. It subsumes a size-biased power-moment bound E[Y^k]>=E[Y^2]^(k-1)/E[Y]^(k-2), and avoids the looser single-variance Taylor correction.

## 4. Finite bridge and inherited all-genus tails

Use the nongeneric split-witness loss of A85 fixed-seven Section 4 with r replacing seven. For each a<=g/2, t=floor(g/a), n=r-t and m nonzero terminal residue chains, T=C(a-1,m)w, M0=a-m-1, Ug=C(M0+r-2,r-1), Delta=C(M0+r-2,r), and the doubled bad-set upper count R from that section. The exact finite doubled loss is at most sum_{a,m}(2T Ug+min(2T,R)Delta). This uses the actual divisibility exception (a divides g+1), not the relaxed real-polynomial upper estimate. It is valid because the number of bad sets never exceeds T. The chain-top forbidden offsets are distinct; good low sets with offset 1 absent inject by deleting g+1. Generic shift and nongeneric deletion images are disjoint. Thus twice the desired difference is at least doubled generic surplus minus doubled nongeneric loss.

The standalone checker [ordinarization-exact-moments138.py](../sims/ordinarization-exact-moments138.py) checks, at the smallest g of each interval, nonnegative Newton coefficients of H_{r-2}(M_min-1) and nonnegative second and higher coefficients of H_r(M_min), M_min=floor(g/2)+1-K>=r. It computes the size-biased bound for r=8,g=123..126 and r=9,g=159..162 and the exact-mean bound on all remaining finite bridge rows: r=8,g=127..136; r=9,g=163..176; r=10,g=205..222; r=11,g=253..275. All gaps are strictly positive. Local independent calculation found r=8,g=122 and r=9,g=158 inconclusive under this envelope (not counterexamples); the mean-only bounds first become inconclusive at g=204 (r=10) and g=252 (r=11). The previous A85 parity-Newton certificates cover the infinite tails beyond these rows. The new result does not rely on A85's uncorrected moment formula or on a numerical extrapolation.

## 5. Evidence and limits

A138 independent reconstruction finds the component ratio argument, pattern bound, generic shift and nongeneric deletion/split-witness count sound at the scope stated. The extension and exact moments above are new author-level mathematics, not an independent review of themselves. The inherited A85 parity-Newton certificate is frozen at blob 82cce57c65f975812519bfe037b2d5925f43fa8b; its selected four tail certificates are to be replayed together with the new checker on ci/agent138. The complete fixed-seven manuscript is a separate review request. The original all-r conjecture and intermediate genera below these improved tails remain open. No original-solution count increment.
