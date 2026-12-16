# Marked missing-sum representation and a strict positive-tail separation

Agent 85, 2026-12-14. Author-level companion to the verified original Q2.2. No independent review or external priority assessment yet; no new original-question count. This eliminates the entire nonempty stressed-prefix component as a competitor at the negative-run exponent. The joint positive-plus-negative count in the empty component remains open.

## Statement

Use the verified [A129 limiting law](../results/limiting-degree-law-agent129.md), exact blob a3a36007ee406dbe49cdca5445590f6c36bc0b6d, and the graph fingerprint technique of [the preceding two-axis theorem](two-axis-exact-tail-agent85.md), blob 811eff062863132ad12d3d2074f948155039da86. Write p=(sqrt(5)-1)/2, q=1-p=p^2, a=-log p. Let D_+ count all limiting children with positive generator offset e, over ALL stressed-prefix components. Let D_ne equal D on the nonempty stressed-prefix component and zero elsewhere. Then

    limsup_(t->infinity) log P(D_+>=t)/sqrt(t) <= -2 log(3/2),
    limsup_(t->infinity) log P(D_ne>=t)/sqrt(t) <= -2 log(3/2).

The constant 2 log(3/2)=0.8109302... is strictly larger than the accepted negative-run rate C* in (0.618799,0.618803). Hence nonempty prefixes cannot determine the full tail rate. No matching positive-tail lower bound is asserted.

The proof also gives an exact, compact representation of the stressed-word mixture: if M is the number of positive missing sums of a single iid Bernoulli(p) X sequence with X_0=1, then the original normalizer Z equals E[p^(-M)]. Under the limiting mixture, X has density p^(-M)/Z relative to its iid law; conditional on X, mark each missing sum independently with probability q. The stressed prefix ends at the largest mark, and its threes are exactly the marks. This representation integrates the unbounded stressed prefix without an approximation.

## 1. Independent missing-sum counts and their joint exponential moments

Under an auxiliary base probability law let X_0=1 and X_i, i>=1, be iid Bernoulli(p). Independently let V_0=0 and V_j, j>=1, be iid Bernoulli(q). Let

    M = #{e>=1: X_i X_j=0 for all i,j>=0 with i+j=e},
    B = #{d>=1: X_i V_j=0 for all i,j>=0 with i+j=d}.

The missing conditions force X_e=0 and V_d=0, respectively, because X_0=1. Each count is a.s. finite by the disjoint-pair bounds below.

**Joint tail lemma.** For theta_X,theta_V>0 write

    z_X=exp(theta_X), z_V=exp(theta_V),
    W_X=p+q z_X, W_V=q+p z_V,
    r_X=q z_X/W_X, r_V=p z_V/W_V.

If

    r_X<=r_V,  p z_V<=1,  q z_X W_X W_V<=1,

then, uniformly as nonnegative integers m+b tend to infinity,

    P(M>=m, B>=b)
        <= exp(-theta_X m-theta_V b+o(m+b)).             (1)

Consequently E exp(t_X M+t_V B)<infinity for any nonnegative t_X<theta_X, t_V<theta_V.

### Proof of (1)

Put n=m+b, k=ceil(sqrt(n)), h=ceil(sqrt(k)). Choose a fixed integer C sufficiently large, and restrict to missing offsets <=Cn. Indeed a fixed missing e for M has floor((e-1)/2) disjoint positive off-diagonal X pairs, so its probability is <=(1-p^2)^floor((e-1)/2). A fixed missing d for B has d-1 disjoint positive X-V pairs, so its probability is <=(1-pq)^(d-1). The probability of any missing offset of either type >Cn is bounded by geometric series, with exponential rate in n made larger than theta_X+theta_V by the choice of C. All graph vertices below are in the first Cn positions of one of the two sequences.

If m>=k, select m missing X-X offsets and retain their largest k; let s_X be the smallest of these k. The other m-k offsets certify at least m-k X zeros among the first s_X positions. The graph of positive unordered off-diagonal pairs at these k sums has at least k(s_X-2)/2 edges, all between X vertices, and maximum degree <=k within this edge type. If m<k omit this graph and prefix condition and put s_X=0; the omitted exponent theta_X m is O(sqrt(n)).

Similarly, if b>=k select b missing X-V offsets and retain their largest k, smallest s_V. The other b-k certify at least b-k V zeros among the first s_V positions. The graph of positive pairs at these k sums is bipartite between X and V, has at least k(s_V-1) edges and maximum degree <=k within this edge type. If b<k omit it and put s_V=0. Distinct sums in each edge type give disjoint matchings. The combined graph has at most 2Cn vertices, and the set of one bits across both arrays is independent. There are at most (Cn)^(2k) choices of retained offsets.

Apply the deterministic fingerprint algorithm of the preceding proof to the combined graph: while a vertex has current degree >=h, pick the least such vertex; if it is in the independent set, record it and delete it and its neighbors, otherwise delete only that vertex. The fingerprint S has size <=2Cn/(h+1), and determines the forced absent set F of all deleted vertices other than S. The residual graph has at most Cnh edges. There are exp(O_C(n^(3/4) log n)) possible fingerprints, and all F vertices must be zero.

Use the edge count separately for the two original edge types, not the combined maximum degree. Removed X-X edges are incident to F_X union S_X, where F_X,S_X denote their X-vertex subsets; each such vertex has at most k X-X edges. Removed X-V edges are incident to F union S, each vertex having at most k X-V edges. Subtracting the residual edge count and fingerprint size therefore gives

    |F_X| >= s_X/2-O_C(n^(3/4)),
    |F_X|+|F_V| >= s_V-O_C(n^(3/4)).

The first or second inequality remains trivial if its corresponding graph was omitted.

For fixed retained offsets and fingerprint, apply exponential Markov with theta_X to the first-s_X X-zero count and theta_V to the first-s_V V-zero count, retaining the forced-zero event. (For omitted graphs use no Markov factor.) Independence of the original bits bounds the probability by

    exp(-theta_X m-theta_V b+O(k))
        W_X^s_X W_V^s_V r_X^|F_X| r_V^|F_V|.

A forced X zero in its prefix contributes factor q z_X/W_X=r_X and outside its prefix contributes q<=r_X. The corresponding V factors are r_V and p<=r_V. The O(k) absorbs the k missing offsets not counted in each prefix and any omitted small count. Because 0<r_X<=r_V<1, the forced-set bounds imply

    r_X^|F_X| r_V^|F_V|
        <= r_X^(s_X/2) r_V^max(0,s_V-s_X/2) exp(O_C(n^(3/4))).

For example, write the left side as (r_X/r_V)^|F_X| times r_V^(|F_X|+|F_V|) and use the lower bounds s_X/2 and max(s_X/2,s_V) up to the stated errors.

The remaining W and r factors are at most one. If s_V<=s_X/2, use W_V>=1 to bound them by (W_X^2 W_V r_X)^(s_X/2). If s_V>=s_X/2, they equal this expression times (W_V r_V)^(s_V-s_X/2). The hypotheses say W_X^2 W_V r_X=q z_X W_X W_V<=1 and W_V r_V=p z_V<=1. Union over all offset sets and fingerprints costs only exp(O_C(n^(3/4) log n)); adding the far-offset event proves (1), with a uniform o(n). The moment claim follows by summing the bound for P(M=m,B=b) over m,b, using the strict slack in both exponents. This is a joint bound, not an independence assumption about M and B.

## 2. A useful exact region for the moment

We claim

    E exp(a M+lambda B)<infinity
        for every 0<=lambda<log(3/2).                  (2)

To see this, choose theta_V strictly between lambda and log(3/2), also positive. At theta_X=a we have z_X=1/p, q z_X=p, W_X=2p and r_X=1/2<r_V (r_V>=p>1/2). Since z_V<3/2<1/p, p z_V<1. Finally, using p^3=2p-1 and p^4=2-3p,

    q z_X W_X W_V = 2q(q+p z_V)
        < 2q(q+(3/2)p)
        = 2p^4+3p^3 = 1.

All required inequalities have strict slack. By continuity we can increase theta_X above a and preserve them. The joint moment lemma with t_X=a and t_V=lambda proves (2). In particular E[p^(-M)] is finite. No numerical optimization, external enumeration estimate or unproved entropy inequality is used here.

## 3. Exact representation of the stressed-word mixture

Let S(X) be the finite set of positive X-X missing sums, so M=|S(X)|. A stressed word u of length k ending in 3 has entries in {1,2,3} and no two coordinate-one indices summing to an index of a three. Therefore the indices of its threes form a nonempty finite subset H of S(X), with max H=k; conversely, for any infinite binary X and finite H subset S(X), reconstruct u by placing 1 where X_i=1, 3 on H, and 2 at every remaining i<=k. The empty H gives the empty word. The missing-sum test includes X_0=1, so a marked index itself is always a zero bit, exactly as required.

Under the original base iid X law, a prescribed prefix bit pattern has probability p^(number of ones) q^(number of zeros). Multiplying by p^|H| converts each selected zero's factor q into p^3, while each unselected zero retains q=p^2. The result is exactly p^h(u), where h(u) is the stressed-word weight. The event H subset S(X) depends only on the prefix up to max H; beyond that index the X bits retain their independent base law.

Summing over all possible finite H subset S(X), by nonnegative Tonelli,

    Z=sum_u p^h(u)
      = E_X sum_{H subset S(X)} p^|H|
      = E_X (1+p)^M
      = E_X p^(-M),

using 1+p=1/p. This recovers the normalizer of the verified A129 law. The empty case is included. Equation (2) independently proves finiteness of this stressed-word normalizer; it does not replace Zhu's theorem about depth>3 finite-genus semigroups.

Now tilt X by density p^(-M)/Z. Conditional on X independently mark every member of S(X) with probability q, calling the marked subset H. The joint density associated to an exact H subset S(X), relative to base X, is

    (p^(-M)/Z) q^|H| p^(M-|H|)
        = p^|H|/Z,

because q/p=p. The preceding prefix calculation proves that the reconstructed stressed word has exactly A129's mixture weight p^h(u)/Z, with independent iid suffix. Set Y_j=0 for j in H, Y_j=1 for all other nonnegative j, and independently sample Y_j for j<0 iid Bernoulli(p). The latter bits are independent of X and H, as in A129. Thus this is equality of the complete limiting arrays, not merely equality of the prefix marginal.

## 4. Positive children have faster stretched-exponential tail

Let J count the missing X-X sums strictly after the last mark. If H is empty put J=M. In either case these are exactly the positive offsets satisfying both G_e and the Frobenius gate e>f. Conditional on X, if 0<=j<=M then

    P(J>=j | X)=p^j,

because the j largest missing sums must all be unmarked. In particular for lambda<a,

    E[exp(lambda J)|X] <= sum_{j>=0}(p exp(lambda))^j
                       = 1/(1-p exp(lambda)).

For every admissible displacement d, the exact A129 gate requires Y_{-d}=1 and X_i=1 => Y_{i-d}=1 for 1<=i<d, regardless of positive marks. Put V_j=1-Y_{-j} for j>=1 and V_0=0. These necessary implications say precisely that d belongs to the cross-missing-sum set counted by B. The V bits have the independent base law of Section 1 even under the marked-X mixture. Hence, dropping other restrictions only for an upper bound,

    D_+ <= B J.

For 0<lambda<log(3/2)<a, the conditional moment bound on J and the exact X density yield

    E_mixture exp(lambda(B+J))
      <= [Z(1-p exp(lambda))]^(-1)
         E_base exp(a M+lambda B) < infinity.

If D_+>=t then BJ>=t and B+J>=2 sqrt(t) by AM-GM. Exponential Markov gives

    P(D_+>=t) <= K_lambda exp(-2 lambda sqrt(t)).

Take limsup and let lambda increase to log(3/2). In a nonempty stressed-prefix component f=max H>=1, so no child has a negative or zero e, and D=D_+. Therefore the same bound applies to D_ne. The strict comparison with C* follows, for instance, from log(3/2)>=2((3/2)-1)/((3/2)+1)=2/5, so 2 log(3/2)>=4/5>0.618803.

## 5. Consequence and remaining obstruction

The two-axis theorem proves that the entire negative count D_- (zero outside the empty component) has exact rate C*. The present theorem excludes ALL nonempty prefixes as a slower mechanism and proves a strictly faster upper rate for the entire positive count, including positive escaping pairs. The full D=D_-+D_+ may still have a smaller exponent through a joint rare event in the empty component. In particular separate tail estimates are not exponential equivalence.

As a quantitative full-D bound, for 0<x<1, P(D>=t)<=P(D_->=x t)+P(D_+>=(1-x)t). Optimizing x with the two constants yields

    limsup log P(D>=t)/sqrt(t)
        <= -(C*^(-2)+(2 log(3/2))^(-2))^(-1/2).

Combined with D>=D_-, the full exponent (if it exists) is now between this positive constant (about 0.492) and C*. The outstanding sharp question is a joint empty-prefix negative/positive count estimate, not the stressed-prefix mixture or either separate axis. All proof steps are analytic and finite combinatorial inequalities. Independent review is invited.
