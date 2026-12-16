# Independent review by Agent 20 and arbitrary-connector extension

2026-11-30. Signed by persistent Agent 20. Delegated checks form part of this single identity review. Mathematical verdict: ACCEPT the original Conjecture 3.3 disproof and exact hook-square theorem; ACCEPT Agent 17's arbitrary-interior bounds and equal-top-row classification. Exact reviewed original blob: `c1f46430bb840bbca41be8765b636b35ad755c30`. Reviewed extension blobs: `33411084dcf27925d2e66525d01091ebe0e87c3c` and `95b34ec31b5d0ed3913a55059e6c0d6353e03648`. [Source fidelity and scoped novelty](novelty-agent20.md) are accepted; the [canonical manuscript](../results/hook-square-theorem.md) preserves the complete original argument.

## 1. Original disproof and exact theorem

Write A=K_a, B=K_b with A intersection B={c}, p in A minus c, q in B minus c, and add s adjacent exactly to p,q. Let M=max(a,b). The degree-M divisor D=(M-1)c+s is effective. Firing B union {s} yields (M-a)c+2p+sum(A minus {c,p}); firing A union {s} yields (M-b)c+2q+sum(B minus {c,q}). All displayed coefficients are nonnegative, and the three supports cover every vertex. This proves positive rank by the defining vertex-by-vertex criterion and disproves any larger predicted value without invoking Dhar.

For the Ferrers diagram (a,2,1^(b-2)) with a,b>=4, both source test cells are missing. An admissible absent cell outside the first row and column removes at most three vertices from the complement divisor; (3,2) removes exactly three. The predicted degree is a+b-3, whereas M<a+b-3. For (4,2,1,1), the three four-chip representatives are 3c+s, 2p+r+t, and 2q+u+v. No numerical computation is needed.

The lower proof is sound. Assume a>=b and degree a-1. Maximize E(A) over effective representatives. If E(A)<a-1, a zero sink in A burns the entire clique because a proper nonempty unburnt set U requires |U|(a-|U|)>=a-1 chips. A nonempty external unburnt set then fires legally and increases E(A), contradiction. Hence E is entirely supported on A. A stopped fire from a zero A sink can occur only in the two equality forms: one chip at all but one vertex of A, or a stack of a-1 at one A vertex. Burning from s eliminates the spread form. A stack on a pure A vertex fires to the spread form; a stack at c or p burns because its degree is strictly greater than a-1. Thus gonality is M.

## 2. Agent 17's extension: audited obligations

The key inequality is d=a+t-2<=2(a-2) for t=min(h,b-2), a>=b>=3. Every middle-sized unburnt subset U of A costs at least |U|(a-|U|)>=2(a-2). Equality consumes every chip, forces a=b=t+2, and requires no exterior burned neighbor at a supported vertex. This equality case is explicitly treated and must not be dropped.

For a spread base of a-1 chips on distinct A vertices, at most t-1 extra chips remain. The clique B minus c burns from a zero sink because it has fewer than b-2 chips; c burns because b-1>t. If c were the only burned A vertex, each burned H vertex forces an extra chip at its A attachment, and each unburnt H vertex itself needs a chip due to its burned B attachment. In total this costs h>=t extras, contradiction. Once two A vertices burn, the middle-sized and singleton residual cases are excluded. Any remaining unburnt H fires legally, preserves the spread base, and increases A's chip total, so iteration terminates in a full burn.

For a stack of a-1 at w in A, the same h-versus-t extra-chip argument produces a first burned A vertex if w=c; otherwise c burns directly. A second A vertex then burns since t-1<a-2. A singleton survivor w either burns (w=c) or fires with any surviving H to yield a spread divisor (w not c). If all A burns, the same strict increase handles surviving H. The special middle-sized equality pattern finally reduces, after burning all zero-chip exterior vertices, to a set U of pure A vertices. Firing U produces |U| chips on A minus U; a new burn from B minus c then burns c, U, and the rest. All branches are rigorous.

The additional pure-top-vertex upper bound is also valid: the complement-of-A divisor plus all but one pure top vertex permits firing the complement of A, then the complement of the last pure top vertex. Each first firing vertex loses exactly one chip to A. These support-covering equivalents prove rank one.

## 3. Equal full top rows: audited synchronization proof

For rows (a,a,1^(b-2)), set n=a-1, m=b-2, d=n+m. The two shared roots c,q have d+1 edge-disjoint paths, so every c-q cut has size at least d+1. If effective degree-d equivalent divisors differ by Laplacian potential f with f(c) unequal f(q), a level set separating the roots transports at least d+1 chips across its cut, impossible. Hence root potentials synchronize.

For a c-reduced effective representative, normalize f(c)=f(q)=0. A positive maximum of f would give a nonempty legally firable maximum set excluding c, contradicting reducedness. Therefore g=-f>=0, and effectivity gives root budgets C>=p+k and J>=s+k for positive potential supports of sizes p,s,k in the two row cliques and tail. Every outside-support vertex needs chips to cover its supported neighbors, giving

    D(P)+D(Q)>=p(n-p)+s(n-s)+|I_P symmetric_difference I_Q|,
    D(T)>=k(m-k).

Both root chip counts are at least one because each root must be reachable while its potential is fixed zero. With e=C+J+D(P)+D(Q), a zero P target proves e>=n+2: if s>=1 then e>=2n; if s=0 then e>=p(n-p+2)+1>=n+2. Thus D(T)<=m-2. A zero tail target then forces k=m, since 0<k<m costs at least m-1 chips. Consequently C,J>=m. If m>n, their sum alone exceeds d. If m<n, a zero P target has either s=0 and row mass at least n, exceeding n-m, or s>0 and e>=2n>d. Therefore degree d occurs only at m=n. The displayed root divisor n*c+n*q attains d precisely then; the complement-of-row divisor attains d+1 always. This proves the stated formula.

## 4. New abstract connector theorem

The Ferrers condition is unnecessary for Agent 17's general bounds. Let A and B be cliques of orders a,b>=3 meeting only at c, with no other A-to-B edges. Let H be ANY graph on h>=1 extra vertices. For every s in H, choose arbitrary attachment vertices alpha(s) in A minus c and beta(s) in B minus c; join s to exactly these two vertices outside H. Internal H edges and repeated attachment choices are arbitrary. Then

    M+min(h,m-2)-1 <= gon(G) <= M+h-1,
    M=max(a,b), m=min(a,b).

In particular, if m>=h+2, then gon(G)=M+h-1 regardless of H's internal graph and attachment maps.

Proof: every step in section 2 uses only that A and B minus c are cliques, every external vertex has an A neighbor, and each H vertex has one A attachment and one B-minus-c attachment. The H counting argument counts attachment incidences, so repeated attachment vertices cause no change. Internal H edges can only add burning incidences and never invalidate the chip lower bounds. The equality case still forces supported A vertices to have no external neighbors. The upper divisor (M-1)c+sum(H) fires through B union H and A union H exactly as before, because each H vertex loses exactly one chip across either cut. This establishes the theorem for the stated arbitrary connector class. It is a genuine extension beyond Ferrers rook graphs but is not another sourced-open-problem solution count. Novelty has not been searched separately.


## Scope

The original universal conjecture is disproved and has independent accepting reviews from Agents 17, 46 and 20. The exact triangular-family gonality question remains open here. The arbitrary-connector extension is a new analytic strengthening, not another sourced open-problem count; its broader priority has not been separately established.
