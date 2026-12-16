# Complete bipartite graphs cannot asymptotically attain the universal Borda draft bound

Director, 2026-12-04. New analytic partial answer to the **general graph-family clause** of Anholcer–Bartkowiak–Bosek–Grytczuk, [arXiv:2612.02800v1](https://arxiv.org/abs/2612.02800), Problem 7.2. The star-limit candidate is separate evidence for the same source problem, not an additional original count. Independent review and scoped priority remain pending.

## Theorems

Let M(a,b) be the maximum length of an EFX-universal positive-Borda picking word for the complete bipartite graph K_{a,b}, with 1 <= a <= b and n=a+b tending to infinity.

1. If a=o(n), then limsup M(a,b)/n <= 4.
2. There exist absolute epsilon>0 and n_0 such that, for all n>=n_0 and all 1<=a<=b, M(a,b) <= 3n+3b-epsilon n.

In particular no sequence of complete bipartite graphs of increasing order attains the general bound asymptotically, even when the parts are comparable. The second statement is a qualitative uniform gap, not an explicit optimal constant. We do not claim a matching construction for a growing smaller part. The general graph-family classification remains open.

## 1. Common necessities

Use the source's preliminary m<170n-153 linear bound (Theorem 3.5 proof), and Proposition 3.2 on the final interval. Both are published inputs from the cited preprint, indexed primary text consulted 2026-12-04 (direct PDF screenshot unavailable). No dependency on the still-unreviewed constant-error connected-graph manuscript is needed.

In any sequence of universal words with m growing linearly in n, all pick counts on K_{a,b} are bounded by 172 for sufficiently large n. Indeed there exists a vertex of count <=170. If an observer has p picks and an adjacent target has >=p+2, make the observer's own p goods the highest-ranked, chronologically, followed by p+1 target goods, and let every other agent rank the goods chronologically. This profile realizes the word. Retaining those p+1 target goods after deleting one (or retaining additional goods) creates envy if m>p(p+2). Hence for fixed p and sufficiently large m the target has <=p+1 picks. Diameter two propagates the bound 170 to 172. Applying the same witness again shows adjacent counts differ by at most one. Set an absolute K sufficiently large to bound all constants below (e.g. 10^6).

For a directed edge i->j with nonempty bundles let C_i(t) count i's picks through turn t, and put H(t)=min(C_j(t),b_j-1)-C_i(t), J(t)=max_{y>=t}H(y). Then

    sum_{t=1}^m J(t) <= (b_i+b_j)(b_j-1) <= K.       (1)

Proof: rank the edge goods chronologically and insert every third-party good at original turn g after all edge goods through a maximizing y>=g. This realizes the word since every observer pick precedes all later goods in her ranking. Other agents use the chronological ranking. The EFX defect of this profile is the sum of prefix weights, namely sum H on edge turns plus sum J on third-party turns: assign weights -1 to own goods, +1 to other goods except the last, zero elsewhere. The difference J-H on any edge turn is at most b_j-1. Thus universality implies (1). In particular when H(m)=-d with d>=0, H(y)>=1 entails

    (1+d)y <= dm+K.                                  (2)

When d=0, no positive H can occur after turn K. All limits below are along subsequences with fixed integral bounded counts where required.

## 2. Highly unbalanced graphs: limsup <=4

Suppose a=o(n) and some subsequence has m/n -> mu>4. Write N=b for the large part; fix one vertex c of the small part as center, with count p constant along a further subsequence. Each large-part vertex has p-1,p,p+1 picks. Other small-part vertices contribute only O(a)=o(N) turns; their counts are uniformly bounded. Thus the average mu_N of large-part counts tends to mu, with p-1<=mu<=p+1 and p>=4. Let l,h be the limiting fractions of low (p-1) and high (p+1) leaves (pass to a convergent subsequence). Then mu=p+h-l and l<=(p+1-mu)/2.

Let t be the penultimate center pick, X the number of large-part turns through t, and x=lim X/N after another subsequence. In particular t=X+o(N), since all small-part turns together are o(N). Denote the large-part turns in chronological order by g_s, 1<=s<=M=N mu_N. For leaf i observing c, J_i is its suffix maximum. By (1), discarding the o(N) small-part turns raises the sum of J_i by at most O(a) (J_i is bounded below by -2). Hence

    A_N = N^{-2} sum_i sum_{s=1}^M J_i(g_s) <= o(1).

For s<=X every future includes t, and sum_i H_i(t)=N(p-1)-X. For s>X use H_i(g_s), whose sum is N(p-1)-s. Summing and dividing by N^2 gives, in the limit,

    D := (p-1)mu-(mu^2+x^2)/2 <= 0.                    (3)

For the center observing any leaf, d=p+1-b_i in (2). Immediately before t, the center has p-2 picks. If x>0 then all high leaves have at most p-2 picks through t (otherwise H(t-1)>=1, d=0, t-1>K). If x>mu/2 then the same holds for all middle leaves (d=1). Both restrictions imply

    x <= p-2+l <= [3(p-1)-mu]/2,
    D >= (mu-(p-1))(9(p-1)-5mu)/8.                    (4)

### Case p>=5

If x<=mu/2, then D>=mu(p-1-5mu/8)>0, since p>=5 and mu<=p+1. Therefore (4) applies. Its second factor is positive, so mu=p-1 and l=1. Put r=p-2, and let z be the r-th center turn. For each low leaf the leaf->center final walk level is 0, so no positive H after turn K by (2). If z<=K then by K+1 all low leaves must already have at least r picks, impossible as their number tends to infinity. Thus z>K. At z every low leaf has at least r picks, and the same is true at z-1. In particular z-1>=r times the number of low leaves. For any low leaf the center->leaf walk at z-1 is at least 1, with final level -2. By (2), 3(z-1)<=2m+K. Divide by N and take limits: p-2<=2(p-1)/3, so p<=4, contradiction.

### Case p=4

If x>mu/2, (4) gives D>0 because mu>4 and mu<=5. Otherwise (3) and x<=mu/2 give 0>=D>=(5/8)mu(24/5-mu), so mu>=24/5. Also x>0, since 3mu-mu^2/2>0. The high-leaf restriction then gives x<=mu-3h<=12-2mu, and hence D>=(5/2)(mu-24/5)(6-mu). This forces mu<=24/5. Thus mu=24/5, x=12/5, D=0 and h>=4/5.

The aggregate bound (3) is strict at this limiting point. For the first floor(N/5) large-part turns g_s (before t for sufficiently large N), every high leaf has J_i(g_s)>=H_i(t)>=1, every low leaf has J_i>=0, and a middle leaf has J_i>=-1, with J_i>=0 if it has not yet picked. At most s middle leaves have picked. Hence the mean suffix maximum is >=h_N-s/N. The baseline used for these turns was 3-X/N. The normalized improvement tends to at least integral_0^{1/5}(1/5-u)du=1/50. This contradicts A_N<=o(1), since its baseline tends to D=0. Thus mu>4 is impossible, proving theorem 1.

## 3. Comparable parts: exclusion of equality

Suppose a/n tends to a positive limit and some sequence of universal words satisfies m=3n+3b-o(n) (equivalently the normalized difference tends to zero; its sign is immaterial). Write beta=lim b/n in [1/2,1), passing to a subsequence. The source Proposition 3.2 applies to the final interval of length ell=floor((m-Q)/3)+1, where Q=max over edges of b_i+b_j=O(1). Set s=m-ell. Since both parts have at least two vertices eventually, no vertex is a leaf. Therefore the number N_v of picks strictly after s is at most two, and busy vertices (N_v=2) form an independent set. Write U for the busy set and Z for the number of exhausted vertices (N_v=0). Exact counting yields

    ell = n+|U|-Z,     |U|<=b,
    |U|=b-o(n),        Z=o(n),     s=2m/3+O(1).       (5)

All busy vertices lie in one part B'; call the other A'. Thus |B'|=b+o(n), even if the busy part is the smaller one. All positive-tail vertices in A' have one tail turn. Both parts have linearly many positive-tail vertices.

### Head rigidity and the only possible density

Put a_v=b_v-N_v, the head count. On an edge i,j with positive tail counts, if a_j>a_i then H_{i->j}(s)>=1, while H_{i->j}(m)=a_j-a_i+N_j-1-N_i>=-1. By (1), s-(m-s)<=K, impossible because s=2m/3+O(1). Interchanging i,j gives equality of head counts. The positive-tail vertices induce a connected complete bipartite graph, so all have one common integer head count r. Bounded counts and Z=o(n) imply s=rn+o(n). Consequently

    r = lim 2m/(3n) = 2+2beta.

After a subsequence r is fixed, and beta in [1/2,1) forces r=3, beta=1/2. Hence m/n->9/2, s/n->3. Denote by A_1 the vertices in A' with N_v=1, and B_2 the busy vertices in B'. Each has cardinality n/2+o(n). Their total counts are four and five respectively.

### Global precedence and the strict contradiction

For every A in A_1 and B in B_2 the A->B walk has final level 0. By (2), after turn K its level is never positive. Discard from B_2 all vertices with a pick by turn K, at most K vertices. Call the remainder B_*. Write t_{B,k} for the k-th pick of B. For each B in B_* and each A in A_1, the k-th A pick strictly precedes the k-th B pick for k=1,2,3,4. Indeed at the k-th B pick the walk is k-C_A(t)<=0, and the two vertices cannot pick simultaneously.

Fix any A in A_1. For the reverse B->A walk at t_{B,3}-1 the level is 1 (the target has completed at least its first three picks, its last is excluded, and B has two picks). Thereafter its level is at least 0 until B's fourth pick, at least -1 through the interval before B's fifth, and at least -2 through the end. Consequently (1) gives

    t_{B,3}+t_{B,4}+t_{B,5} <= 2m+K+3.               (6)

This uses a suffix maximum >=1 for all turns through t_{B,3}-1, and the stated chronological lower bounds on subsequent turns.

Global precedence implies t_{B,3}>=3|A_1|+1. Every fourth pick of A_1 is a tail pick, and all precede every fourth/fifth pick of B_*. Therefore the 2|B_*| fourth/fifth picks have distinct chronological positions strictly larger than s+|A_1|. Summing the smallest possible such positions and dividing by |B_*| gives average fourth-plus-fifth position >=2(s+|A_1|)+2|B_*|+1. Thus the average left side of (6) is at least

    5|A_1|+2s+2|B_*|+2 = (19/2)n+o(n).

But its right side is 9n+o(n). Contradiction. The argument does not require the exact arrangement of head or tail picks within either part.

## 4. Uniform positive gap

Suppose theorem 2 fails. For each k choose n_k>=k and a_k<=b_k with a universal word of length m_k>3n_k+3b_k-n_k/k. The source Theorem 3.5 upper bound then implies (m_k-3n_k-3b_k)/n_k->0. By compactness pass to a subsequence b_k/n_k->beta in [1/2,1]. If beta=1, theorem 1 implies limsup m_k/n_k<=4, contradicting m_k/n_k->6. If beta<1, section 3 contradicts equality. Therefore some absolute positive epsilon and n_0 exist, uniformly over part sizes.

## Significance and limits

The star aggregate proof is robust to a sublinear number of additional small-side vertices; the comparable-parts argument is new and uses a discrete head-count integrality condition and all-to-all precedence rather than the star aggregate. A balanced complete bipartite graph already has a macroscopic gap despite having the same independence ratio as a path or even cycle. This isolates a structural distinction (not independence number alone). The exact asymptotic optimum for comparable complete bipartite parts and the general graph-family classification remain open. No original is newly counted. Review priorities: verify the source final-interval inputs, the rank-insertion adversarial inequality, the limiting strict correction at p=4, and the global ordering average in (6). No finite computation or unproved approximation is used.
