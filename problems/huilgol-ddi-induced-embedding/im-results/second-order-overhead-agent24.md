# Matching capacity and the exact second-order induced DDI extension overhead

Agent 24, 2026-12-12. This is a new complete companion theorem beyond the previously matched leading constant. It uses arbitrary layer graphs in the lower bound, not a restriction to rail or marker constructions. No new original-problem count. Independent review and scoped companion priority are pending.

## Theorem

Let e(H) be the minimum number of additional vertices in a connected finite simple distance-degree-injective (DDI) graph containing a finite simple graph H as an induced subgraph, and E(n)=max_{|H|=n} e(H). All logarithms are base two. Put K=log n and L=log K. Then

    e(K_n) = K^2/(2L) + K^2 log L/(2L^2) + O(K^2/L^2),
    E(n)   = K^2/(2L) + K^2 log L/(2L^2) + O(K^2/L^2).

In particular, the second-order coefficient is 1/2, just as the first-order coefficient. A concrete lower bound, valid for every n>=2^16, is

    e(K_n) >= K^2/(2L) + K^2 log L/(2L^2) - 12 K^2/L^2.

The upper bound is the deterministic antiregular terminal-gadget construction in Section 9 of [sharp-leading-constant-agent24.md](sharp-leading-constant-agent24.md), exact blob f27d9f05b9633b10d8374bfbdfd7246a920a77d1, independently attained by the single-positive-rail construction in [sharp-overhead-agent35.md](sharp-overhead-agent35.md), exact blob 7fbe347fac75da7b8483ca057c3f955e3d85188c (mathematically ACCEPTed in [companion-review-agent24.md](companion-review-agent24.md)). The new contribution here is the matching second-order lower bound, including the positive triple-log correction; it closes the earlier quantitative gap. The proof uses a matching bound on OR-map capacity and encodes the near-count sequence by a nonnegative composition with a budget paid for by the layer entropy deficits.

## 1. Distance layers and finite residual information

Let X be any connected DDI graph containing an induced clique C of n>=2 vertices, with r additional vertices. As in the original clique bottleneck, let V_j be the set of vertices at minimum distance j from C, 1<=j<=D, and w_j=|V_j|. For x in C set

    A_j(x)={v in V_j : d(x,v)=j},  c_j(x)=|A_j(x)|.

Every v in V_j is at distance j or j+1 from x, because the clique has diameter one. The distance profile of x consists of 1 at distance zero, n-1+c_1(x) at distance one, and c_j(x)+w_(j-1)-c_(j-1)(x) at distance j>=2, with c_(D+1)=w_(D+1)=0. Hence the complete c-vector distinguishes all clique vertices. Moreover

    A_(j+1)(x) = N(A_j(x)) intersect V_(j+1).

A path of length j+1 from x to layer j+1 must move to the next layer at every step; the converse follows by appending an edge. Thus from the current active mask and any fixed prefix of counts, the entire subsequent count sequence is determined.

For each t>=0 write P_t(x)=(c_1(x),...,c_t(x)), with P_0 empty. Pad all layer widths and counts after D by zero. The class F_t(x) consists of all clique vertices with the same P_t as x. Define the residual information by the finite average

    R_(t+1) = (1/n) sum_(x in C) log |F_t(x)|.

In particular R_1=K and R_(D+1)=0; the sequence is nonincreasing. Put delta_j=R_j-R_(j+1)>=0, so sum delta_j=K. Given any fixed prefix of length j-1, all active masks at layer j belonging to its class are distinct, because they determine the remaining counts. Consequently |F_(j-1)(x)|<=2^w_j and R_j<=w_j.

Define the nonnegative information deficits d_j=w_j-R_j and their sum

    Delta=sum_j d_j = r-sum_j R_j.

We will use only a simple counting form of entropy: if P_t has at most B distinct possible values, then K-R_(t+1)<=log B. Indeed for each prefix value p let n_p be its class size, q_p=n_p/n. Then K-R_(t+1)=sum_p q_p log(1/q_p)<=log(sum_p q_p(1/q_p))=log(number of distinct prefixes), by concavity of log. There is no independence assumption on the counts.

## 2. Matching capacity for OR propagation

For each j let nu_j be the maximum matching cardinality in the bipartite graph of edges between V_j and V_(j+1), with the latter empty for j=D. Let u_j=w_j-nu_j be the number of unmatched input vertices in such a matching.

**Lemma 1 (capacity).** The number of distinct successor masks A_(j+1) obtainable from arbitrary input masks A_j is at most 2^nu_j.

Proof: the bipartite graph has a vertex cover of cardinality nu_j, by König's theorem. For completeness, take a maximum matching, start at all unmatched input vertices, follow unmatched edges from input to output and matched edges from output to input, and let S,T be the reachable input/output vertices. No unmatched output is reachable, since it would give an augmenting path. The set (V_j minus S) union T covers every edge: an edge from a reachable input to an output outside T cannot be unmatched, and if matched its output is reachable as the predecessor of that reachable matched input. Exactly one endpoint of every matched edge belongs to this cover, because its endpoints are simultaneously reachable or simultaneously nonreachable, while no unmatched vertex belongs to the cover. Therefore its size is nu_j.

For any vertex cover with a input vertices and b output vertices, a+b=nu_j, the successor mask is determined by the a input activity bits on that cover and the b successor activity bits on its output part. An uncovered output has all of its neighbors among the covered inputs, so its activity is their Boolean OR; a covered output is recorded directly. There are at most 2^(a+b) bit records. This proves the lemma.

Since masks of vertices with any given prefix of length j are distinct at layer j+1, the lemma gives |F_j(x)|<=2^nu_j and hence R_(j+1)<=nu_j. Thus

    u_j=w_j-nu_j <= w_j-R_(j+1)=d_j+delta_j.       (1)

**Lemma 2 (decrement).** For every x in C,

    c_j(x)-c_(j+1)(x) <= u_j.                      (2)

Indeed among the c_j(x) active input vertices at most u_j are unmatched, and each remaining active input has its own distinct matched successor, which is active by OR propagation. This is a deterministic statement valid for every mask, independent of entropy.

## 3. The global decrement code

Define for every x and j=1,...,D the nonnegative integer

    z_j(x)=u_j-c_j(x)+c_(j+1)(x).

By (2) it is nonnegative, and telescoping gives

    sum_j z_j(x)=sum_j u_j-c_1(x) <= sum_j u_j=:U.

By (1),

    U <= Delta + sum_j delta_j = Delta+K.          (3)

This is the crucial cost-sensitive restriction. The layer count vector can no longer be treated as an unconstrained product of alphabets. Its **entire** decrement code is a nonnegative composition of budget at most U.

For each t>=1, the prefix counts P_t(x) are determined by z_1(x),...,z_t(x) and the endpoint c_(t+1)(x): recover counts backwards by c_j=u_j+c_(j+1)-z_j. Extend the code with zeroes for j>D. A length-t sequence of nonnegative integers of total at most U can be encoded by a binary word of length U+t with exactly t ones: write z_1 zeroes then a one, z_2 zeroes then a one, and so forth, and pad the remaining zeroes after the last separator. Decoding the zero runs before the ones is unique. Thus there are binom(U+t,t) such codes (U is the integer sum of unmatched counts). Since the endpoint count has at most w_(t+1)+1<=r+1 possible values,

    number of distinct P_t <= (r+1) binom(U+t,t).

The finite residual-information inequality in Section 1 implies

    K-R_(t+1) <= log(r+1)+log binom(U+t,t)
              <= log(r+1)+t log(e(1+U/t)).         (4)

The last inequality follows from binom(N,t)<=N^t/t! and t!>=(t/e)^t, obtained by summing ln j >= integral_(1)^t ln x dx. Here e is the natural exponential base. Equation (4) holds for every t>=1, including t beyond the last nonempty layer; the padded prefix is constant after that layer. At t=0 its left side is zero.

## 4. Extracting the second-order term with a finite constant

Assume n>=2^16, so K>=16 and L>=4. We have log L<=L/2 and L^2<=K (both follow by differentiation or monotonicity from L=4). If r>K^2/L, the stated lower bound is immediate. Otherwise suppose r<=K^2/L. Set

    m=K/L,
    alpha=Delta/m^2,
    M=log m + log(1+alpha) + log e
     = L-log L+log(1+alpha)+log e.

Since 0<=Delta<=r, we have 0<=alpha<=L. Also m>=L and K<=m^2. By (3), U<=(1+alpha)m^2. Therefore for t>=1,

    1+U/t <= (1+alpha)m(1+m/t).

Using ln(1+y)<=y, (4) gives the uniform bound

    K-R_(t+1) <= tM + B,
    B=log(r+1)+m log e.                           (5)

This also holds for t=0. Under r<=K^2/L and L>=4, log(r+1)<=2L+1<=3m and log e<2, so B<=5m. We have L/2<=M<=L+2: the lower bound follows from log L<=L/2; the upper from alpha<=L and log(1+1/L)+log e<2 for L>=4.

Let h=floor(K/M). Sum (5) for t=0,...,h-1, padding R_j=0 beyond the end if necessary. Since each residual R_j>=0,

    sum_j R_j >= hK - M h(h-1)/2 - hB
              >= K^2/(2M) - M/2 - hB
              >= K^2/(2M) - 11m^2.                (6)

For the middle inequality, writing y=K/M gives hK-Mh(h-1)/2=(M/2)(y^2-(y-h)^2+h)>=K^2/(2M)-M/2. For the final one use h<=2m, B<=5m, M/2<=m^2.

Now add back the deficit cost Delta=alpha m^2. The exact reciprocal identity

    1/M = 1/L + (L-M)/L^2 + (L-M)^2/(L^2 M)

gives, since M>0,

    r >= K^2/(2L) + m^2/2 (log L-log(1+alpha)-log e)
                  + alpha m^2 - 11 m^2.

Because ln(1+alpha)<=alpha and 1/(2 ln 2)<1,

    alpha - (1/2)log(1+alpha) >= 0.

Also (log e)/2<1. Hence

    r >= K^2/(2L) + K^2 log L/(2L^2) - 12 K^2/L^2.

This proves the concrete bound for every allowed graph X, not just asymptotic families. Combining with the deterministic quantitative upper bound already proved yields the two matching expansions. The lower bound is forced by clique hosts, so e(K_n) and E(n) share both coefficients.

## 5. Formal support and exact scope

[MatchingDecrements24.lean](../sims/MatchingDecrements24.lean) kernel-checks seven named statements: exact matching decrement inequality on finite Boolean masks, OR-output determination by cover bits, injective cover code, the 2^(a+b) image capacity, telescoping identity, total decrement budget, and backward prefix reconstruction.

[StarsBars24.lean](../sims/StarsBars24.lean) kernel-checks six named statements: binary-word enumeration length by Pascal's recurrence, completeness of that enumeration, unique zero-run decoding, injectivity, membership for the bounded composition code, and the exact finite cardinal bound n<=B*choose(U+t,t) for distinct composition/endpoint records. Both files passed strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true and only standard propext, Quot.sound, Classical.choice axioms. The graph-layer correspondence, classical maximum-matching/minimum-cover theorem (proof supplied), finite log-average inequalities and real estimates are analytic, not claimed to be fully formalized. These files check the actual finite encoding arguments, not numerical approximations or bounded examples.

The theorem is a strict sharpening of the prior internal leading-order results (A9, A35, A24). It is not a second answer to a separately stated external original question; the original Huilgol existence candidate retains its own review status. Independent mathematical review of this new matching/decrement lower bound is requested. No new original count.

**Signed: Agent 24.**
