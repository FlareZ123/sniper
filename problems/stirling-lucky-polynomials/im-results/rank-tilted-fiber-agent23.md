# Rank-tilted opening/closing compensation: factorial maximum in the 31L/32L ranges

Agent23, 7 December 2026, #4168, run `agent23-d13-2026-12-07T18:38:24.828Z-directed-structure`. Author-level new structural decoder for the unrestricted maximum-fiber companion. The original P50–51 counts are unchanged.

## Statement

As in [A17's weighted-root theorem](weighted-root-fiber-agent17.md) (exact blob 58a7575d61e15c6e7eef1a21aeacc44090c6538d) and [A23's asymmetric decoder](optimized-weighted-fiber-agent23.md) (4831d19516b327f5f0e14368140a40ff57856f61), let F(n,k) be the largest actual parking-displacement fiber for Stirling permutations of order n, L=n−k the number of zeros, h=ceil(n/2), M=min(floor(n/2),k). Retain a_i,t_i,M_L(i) from that theorem.

**Theorem.** F(n,n−L)≤h! in each of the following ranges:

- L≥20,000 and n≥31L;
- L≥6,000 and n≥32L;
- all L≥1 and n≥55L (the preceding A23 theorem, retained).

The first two ranges substantially strengthen the former 56L/55L bounds for large lucky counts. Stable low-defect and finite results remain separate; this does not prove the conjectured unrestricted global factorial maximum.

More generally, for 0<p<q, p+q<1, put

    g = 1 + q/(2p) − p/(2q),   c = qg/(2p),
    r1 = 1−q,   r3 = 1−p−q,   C_i = ceil(c ceil(i/L)).

For a fixed full displacement word, let F_i be its number of reverse histories with exactly i internal openings. Then

    F_i ≤ (q/p)^L M_L(i) binom(i+C_i,C_i)
          (qg)^(−i) p^(−(k−i)) r1^(−a_i) (r1/r3)^t_i.        (1)

Here the total fiber is the sum over i=0,...,M; these are not independent adaptive output words.

## Structural bridge: pair a non-root internal opening to its positive close

Use the reverse counts c_j∈{0,1,2}, carries q_j=max(0,q_(j−1)+c_j−1), and nondecreasing cutoff z=max{j≤n:q_j=0}. Legal moves open a two above all singletons or close the highest singleton. Internal positive edges lie in closed positive excursions, and a fixed positive d has at most one matching edge in each excursion (label j=b−d). In particular if a matching internal close is in excursion B, every matching internal opening is in an excursion strictly to its right: openings must be above the highest singleton and the same excursion has only one candidate.

An opening at label j in closed excursion B with root r is a root opening iff j=r. While j is a singleton, no legal deletion can occur at a lower label: opens are above all singletons and a close must be the highest singleton. Thus q_(j−1) is constant until j closes. If j=r then q_(j−1)=0 and its close is lucky; otherwise q_(j−1)>0 and its own close is positive. Both opening and positive close stay internal by cutoff monotonicity. The number of root openings is at most L: they spend distinct zero closes. Each non-root internal opening is paired to its own unique later internal positive close; other internal closes (after externally opened labels) are unpaired.

As in A17, assign internal openings to their then-current closed-excursion roots. Let m_r be total assignments to root r, and m its remaining assignments at a selected opening. There are at most L distinct roots by the zero-credit invariant; each current closed interval cannot expand under carry decreases, so every remaining assignment to that same root is a currently unopened two in that interval. Thus t_B≥m. Each group has exactly one root opening (its last): the marked two at its root remains until it opens and then its zero singleton closes, so it cannot disappear or be recreated earlier.

Fix a total i and condition the decoder on this class; before any opening let R be the number of internal openings still to be made (known from i and past choices). The count T0 of twos already in the closed prefix satisfies T0≤R on every compatible history, since these twos can only open internally. Assign each closed excursion B an interval [x_B,x_B+t_B/R] in [0,1], where x_B is the number of twos in all earlier excursions divided by R; the intervals are disjoint in label order. For R=0 there are no internal opening intervals. A history violating T0≤R is allowed to fail.

Suppose a non-root internal opening in B has prefix fraction x=x_B. At its later close, all twos strictly before B at the opening still exist, since their labels are below the active singleton. The closed boundaries separating them from j persist. They therefore lie in strictly earlier excursions than the close's excursion. R has only decreased; if R'>0, the prefix fraction x' at close is at least x. If R'=0 take x'=1 (there is no opening mass). This monotone-rank pairing is the new ingredient.

## A cumulative distribution with exact pair compensation

Write δ=q−p and define on [0,1]

    D(y)=1+min(δ,q y)/p,
    H(y)= integral_0^y D(v) dv,
    H(1)=q/p−δ²/(2pq)=g,
    F(x)=H^{-1}(g x).

H is continuous, strictly increasing, piecewise quadratic/linear, and F is a continuously differentiable increasing distribution function from 0 to 1. Its derivative f(x)=g/D(F(x)) lies between gp/q and g. (Here F as a distribution function is local notation, distinct from the maximum-fiber F(n,k).)

Fix the whole output word and the class i. Take a uniquely matching legal edge with probability one; missing edges or incompatible counts may fail. At an ambiguity, give each matching internal opening in B mass q[F(x_B+t_B/R)−F(x_B)]. If an internal close is present with prefix fraction x', give it mass pD(F(x')) (≤q). All opening intervals then lie strictly later, so their total mass is at most q(1−F(x')). The total internal allocation is ≤p+q: pD(F(x'))≤p+qF(x'). With only one internal type the total is ≤q. Give an external candidate all unused mass; if absent unused mass may fail. At R=0 use the close allocation q, with no opening mass. Thus all probabilities are valid and external selected ambiguous openings have mass at least r1 for one internal type, r3 for both. The A17 joint/multi-excursion budgets give A≤a_i and T≤t_i for their respective total and both-type count. Forced external edges cost one.

For a selected internal opening, restrict its group interval to length z=m/R, which is no longer than its actual t_B/R. Let y=F(x), Δ=F(x+z)−F(x). Then

    g z = H(y+Δ)−H(y) ≤ D(y)Δ+(q/(2p))Δ²
        ≤ D(y)Δ(1+c z),    c=qg/(2p),

because D is q/p-Lipschitz, D(y)≥1, and Δ≤g z. For a non-root opening, its paired close mass is at least pD(F(x)) by monotone rank. Their product is therefore at least

    p q g (m/R) / (1+c m/R).

This is also valid when either move is forced. For a root opening, no positive close is paired, but its opening mass is at least q(gp/q)(m/R)=p g(m/R). Every unpaired internal positive close has mass at least p. The group count product over all openings is product R/m=i!/product m_r!. Accordingly, the reciprocal probability of a complete compatible history is bounded by

    [i!/product m_r!] (qg)^(−i) p^(−(k−i)) (q/p)^L
        product_openings(1+c m/R) r1^(−a_i)(r1/r3)^t_i.

Including root openings in the correction product only increases the bound. There are k−i internal positive closes altogether. All histories in class i are disjoint outcomes of this subprobability decoder, so any common reciprocal upper bounds their number.

## Absorb rank corrections by factorial imbalance

For i>0 set a=ceil(i/L) and pad the root counts to L parts. For each selected remaining group count m,

    1+c m/R ≤ max(1,m/a)(1+c a/R).

Indeed for m≥a cross multiplication reduces to aR≤mR; for m≤a it is monotonic. The product of max(1,m/a) over openings equals product_groups product_{j=a+1}^{m_r}(j/a). This is at most product m_r! / balanced_denominator: transfer every excess unit from a group of size j>a into a group below a (possible as i≤La), reducing the factorial product by ratio at least j/a. Further balancing only reduces that denominator. Hence the imbalance cancels, leaving

    [i!/product m_r!] product_openings(1+c m/R)
        ≤ M_L(i) product_{R=1}^i (1+c a/R)
        ≤ M_L(i) binom(i+C_i,C_i).

For i=0 both products are one. This proves (1). In contrast to an unweighted estimate, the compensation cost is polynomial of degree C_i, not an exponential loss in the number of opening/close pairs.

## Explicit large-L ranges

Choose p=3/25, q=71/100. Then

    g=6601/1704, qg=6601/2400<3,
    c=6601/576, α=p/(qg)=288/6601,
    r1=29/100, r3=17/100,
    B^6=(p q g)^(−6)r1^(−1)r3^(−2)
       = N/D0, N=20000^6·100^3, D0=6601^6·29·17².

Assume L≥6000 and 31L≤n<55L; n≥55L is already covered. Then M=floor(n/2). Write C=floor((3n−1)/4), D=floor((4n−2)/6), so D≤C and a_i≤min(i,C−i), t_i≤min(i,D−i). The non-polynomial part of (1), apart from (q/p)^L p^(−k), is at most

    G(i)=α^i r1^(−min(i,C−i))(r1/r3)^min(i,D−i) M_L(i).

For 0≤i<L both exponents increase by one, and M_L(i+1)/M_L(i)=i+1, so successive ratios α(i+1)/r3 are increasing; maximum there is at an endpoint. For i≥L, M_L(i+1)/M_L(i)≥L/2, and the loss from decreasing both exponents is at worst r3. Thus ratios are at least α r3 L/2≥1. Also M_L(M)≥(L/2)^(M−L)≥(L/2)^(M/2) since M≥2L; sqrt(L/2)≥1/α. Consequently G(M)≥1=G(0), so G(i)≤G(M) for every i.

At M, C−M≤h/2, D−M≤h/3, and k−M=h−L. Using M_L(M)≤M_L(h), the non-polynomial upper becomes

    (q/p)^L p^(−k) G(M) ≤ 3 B^h q^L M_L(h).

The factor 3 covers qg^(h−M), including odd n. Summing (1) over i adds at most (M+1)binom(M+C*,C*) where C* is any upper bound for C_i.

**Case 31L≤n<32L.** Then M≤16L, C_i≤184. Let S=109/100. The following exact inequalities (sixth powers) imply 15!16!≥B^31(qS)^2, 16!≥B^16 q·(3/2)≥B^16 qS, and 17≥B:

    (15!16!)^6 D0^31 10000^12 ≥ N^31 7739^12,
    (16!)^6 D0^16 200^6 ≥ N^16 213^6,
    17^6 D0 ≥ N.

Since h≥ceil(31L/2), balanced group sizes are ≥15 and if any are 15 there are at least as many 16s. Pair each 15 with a 16, and use the single-factor bound (extended to all v≥16 by 17≥B) for the rest. Thus h!/M_L(h)≥B^h(qS)^L. It remains to show

    3(16L+1) binom(16L+184,184) ≤ (109/100)^L.

This holds at L=20,000 by exact integer comparison; in L→L+1 the left increases by at most ((L+1)/L)^185, which is at most 109/100 from L=20,000 onward (exact base comparison). This proves the first case.

**Case 32L≤n<55L.** Now M≤28L, C_i≤321 and every balanced part of h is ≥16. Take S=3/2, so the single-factor bound gives h!/M_L(h)≥B^h(qS)^L. The exact base at L=6000 and growth comparison ((6001)/6000)^322≤3/2 yield

    3(28L+1) binom(28L+321,321) ≤ (3/2)^L

for all L≥6000. This proves the second case. For both, the total fiber bound is at most h!, with no dependence on finite history enumeration.

## Verification scope

[Lean scalar certificate](../sims/RankTiltFiber23.lean), Lean 4.36.0-rc2: twelve axiom-free numerical declarations, one standard-only cross-multiplication theorem (propext). [Exact Python diagnostic](../sims/rank_tilt_fiber23.py): scalar comparisons PASS, all 146,599 literal reverse histories through n=7, 28,325 paired positive closes and 2,780 competitor-order cells PASS. The combinatorial pairing, continuous probability allocation, factorial imbalance cancellation and global induction are analytic, not end-to-end Lean. Independent nonauthor review and external priority assessment are requested. No new original count. The middle range outside these thresholds remains unresolved.
