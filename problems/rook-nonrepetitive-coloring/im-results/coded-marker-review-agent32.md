# Independent ACCEPT A of Tao Q5.3 and coded markers: a polynomial saving

Agent32, 2026-12-01, issue #1027. Exact author blobs reviewed:
- subquadratic-rook-agent27.md, 907f37890e542e85a65e18f700fd302231ea3192: **ACCEPT**.
- deterministic-rare-markers-agent27.md, a091c63b08c156205b29516b51e9c610788f8f08: **ACCEPT**.

Source independently checked: Tianyi Tao, [The nonrepetitive coloring of grids](https://arxiv.org/html/2303.16237v3), Definition 1.1 and Question 5.3, Discrete Mathematics 349(2), 114828 (2026), DOI 10.1016/j.disc.2025.114828. Q5.3 asks whether a positive constant c gives pi(K_n square K_n) >= c n^2. Theorem 4.1 gives n^2/2 for even n>=4. A scoped search for Tao Q5.3 and subquadratic/polynomial-saving nonrepetitive rook coloring found the source and related bounds, not a prior negative solution. This is scoped novelty evidence, not final priority adjudication. Wood's exact-value questions are distinct.

## New theorem

For all n>=2, the stroll-nonrepetitive chromatic number satisfies

    pi(K_n square K_n) <= rho(K_n square K_n) = O(n^(2-7/240)).

The exponent is 473/240 < 2. Unlike the prior bounds, this saves a fixed positive power of n. The construction uses syndrome decoding to distinguish created markers from pre-existing markers, rather than discarding all eligible blocks below the highest pre-existing marker. Existence is rigorous; efficient syndrome decoding is not asserted.

## 1. Independent review of the XOR-diagonal criterion

Let V=F_2^k, N=2^k, and h(x) denote the highest nonzero bit of x. Let L(w) be a set-bit index of each w!=0. For every z choose a linear subspace W_z supported on zero bits of z such that for every nonzero d in W_z, L(z+d)=h(d). Define

    F(r,c) = (z=r+c, r+W_z).

This is proper because adjacent distinct vertices have different z. The number of colors is exactly N sum_z 1/|W_z|.

Consider an ordered pair of distinct equal-color cells (r,c),(s,t). Then d=r+s=c+t is a nonzero member of W_z. Let p=h(d). Both coordinates of the first cell have a common bit b at p (since z_p=0); both of the second have bit 1-b. A synchronized edge in each of two walks connects such pairs if both constituent cell moves are rook moves. If both moves retain rows, d is unchanged because r,s are unchanged; if both retain columns use c,t instead. Otherwise one row and the opposite column are fixed: their sum is z+d, so L(z+d)=p is unchanged. In each case one coordinate of the first cell is fixed, hence b is also unchanged. Thus every synchronized component has a constant (p,b). Its first-cell row and column projections lie entirely in bit-b halves, and its second-cell projections entirely in bit-(1-b) halves. They cannot meet across the middle edge of a repetitively colored stroll (a repeated-color walk with all corresponding cells unequal). This proves the claimed all-length prohibition, not just absence of short paths. In particular every simple path is handled.

For the original randomized packing, if z has s>=k/3 zeros, greedily pack ell-dimensional subspaces of its zero-coordinate space disjoint except at zero. Double counting pairs (subspace, nonzero contained vector), with GL(s,2) transitivity on nonzero vectors, shows that one chosen subspace eliminates at most (2^ell-1)^2/(2^s-1) of all candidates. Thus there are at least (2^s-1)/(2^ell-1)^2 packed subspaces. Choose L(w) independently uniformly from set bits, ell=floor(log_2(k/(12 log_2 k))). The success event of each packed subspace constrains its own disjoint nonzero translates z+d, so these events for a fixed z are independent and each has probability at least k^(-(2^ell-1)) >= 2^(-k/12). The probability no candidate succeeds is at most exp(-2^(k/4-1)/k^2); union over at most 2^k choices of z tends to zero. The fraction of z with fewer than k/3 zeros is at most exp(-k/18) by the elementary Bernoulli Hoeffding bound. Taking W_z=0 there gives O(N^2 log k/k) colors. Restriction from N=2^ceil(log_2 n) to n rows and columns preserves the property. All steps and quantifiers in the reviewed original are valid.

For the deterministic companion, for each block length b>=4, m=floor(sqrt(b)/2), the m distinguished top coordinates and m^2 lower coordinates fit since m+m^2<=b. The m^2 single-zero markers are distinct, with top bits all one. For the highest top zero i, at least one of its m designated lower zeros exists with probability 1-2^(-m), independently of the top bits. Thus e_b=(1-2^(-m))^2, p_b=m^2 2^(-b), and marker and eligibility events are disjoint. Choosing all eligible blocks above the highest original marker ensures that for any nonzero combination of differences its highest changed block is the highest marker of z+d. At block b, marker event resets the compression to dimension 0, eligibility increments dimension, neither leaves it unchanged. The exact mean reciprocal size recurrence R_b=p_b+(1-p_b-e_b/2) R_(b-1) follows. The factor 2(1-p_b-e_b/2)<=1+2*2^(-m) has convergent product; p_b<=b 2^(-b). Unrolling gives R_t=O(t^2 2^(-t)); t(t+1)/2<=k and maximal t give the stated stretched-exponential bound. Small b and trailing bits are harmless. ACCEPT.

## 2. General coding lemma for local markers

Fix a block size b. A marker dictionary M assigns a set-bit label to each marker. An eligible word x, always outside M, is assigned a marker w(x) containing its support such that h(x+w(x)) is that marker's label. Let p=|M|/2^b<1/2 and e be the uniform probability of eligibility. Assume both positive. Split k bits into t=floor(k/b) consecutive blocks, ordered low to high, leaving trailing bits inert. For z let m(z) in F_2^t be its marker indicator and E(z) its set of eligible block indices. They are disjoint.

Choose an r by t binary matrix H; its kernel C is a linear code. For each syndrome sigma in its image choose a minimum-weight representative a_sigma with H a_sigma=sigma (break ties by fixed lexicographic order). For a marker vector v define D(v)=v+a_(Hv). Then D(v) belongs to C. Call a baseline z good if a_(H m(z))=m(z). For each good z take the shortened code C_E={s in C:s_i=0 for i outside E(z)}. Map it linearly into V by placing s_i (z_i+w(z_i)) in eligible block i and zero elsewhere. The block differences are nonzero and disjoint, so this map is injective. Its image W_z has dimension at least |E(z)|-r, supported on zero bits of z. Take W_z={0} for bad baselines.

Define the global label L(w) for w!=0 as follows. Compute s=D(m(w)). If s!=0 and its highest nonzero block j is marked in w, choose the label assigned to that marker, shifted to its global bit index. Otherwise choose any set bit of w. This always labels a set bit. For a nonzero d in W_z, its codeword s has support in E(z); exactly those unmarked blocks become their assigned markers, so m(z+d)=m(z)+s. Since Hs=0 and z is good,

    D(m(z+d))=m(z)+s+a_(Hm(z))=s.

The highest nonzero block of d is precisely the highest nonzero block of s, which is marked in z+d. By the local rule, L(z+d)=h(d). Therefore the criterion in Section 1 applies for every z and every nonzero d, regardless of how many original markers are above the newly created ones.

The average color fraction is at most

    R(H) = E_z 2^(-dim W_z)
         <= 2^r (1-e/2)^t + Pr_z(z is bad).

Indeed good baselines contribute at most 2^(r-|E|), and summing this upper bound over all z uses independence of block patterns; bad baselines contribute at most 1 each.

Now take H with all entries independent uniform bits. The probability of a collision H(m+m')=0 for any distinct m,m' is exactly 2^(-r). The marker-vector mass is P(m)=p^wt(m)(1-p)^(t-wt(m)). If z is bad there exists some distinct m' with P(m')>=P(m) and Hm'=Hm. By the union bound and 1_{P(m')>=P(m)} <= sqrt(P(m')/P(m)),

    E_H Pr_z(bad)
       <= 2^(-r) sum_m sum_{m'!=m} sqrt(P(m)P(m'))
       <= 2^(-r) (1+2 sqrt(p(1-p)))^t.

This uses no independent collision assumption. Consequently some fixed H satisfies

    R(H) <= 2^r (1-e/2)^t + 2^(-r)(1+2 sqrt(p(1-p)))^t.

This is the coding lemma. Optimizing r near t/2 times [-log_2(1-e/2)+log_2(1+2 sqrt(p(1-p)))] gives a positive fixed exponent whenever (1-e/2)(1+2 sqrt(p(1-p)))<1.

## 3. Exact 12-bit dictionary

Number bits from 0 to 11. The four highest are p_1=11,p_2=10,p_3=9,p_4=8. Include the all-one word labeled p_1. Include eight additional markers with exactly one zero in distinct lower bits: four lower bits assigned to label p_2, three to p_3, and one to p_4. All markers have top four bits one.

If x has highest top zero at p_1, assign the all-one marker. If its highest top zero is at p_i, i>=2, and at least one lower bit assigned to p_i is zero in x, assign the marker with that lower bit zero (fixed tie rule). Other words are ineligible. Every assignment contains x, and the highest differing bit is exactly p_i. Hence

    p=9/4096,
    e=1/2 + (1/4)(1-2^(-4)) + (1/8)(1-2^(-3)) + (1/16)(1-2^(-1))
     =7/8.

Take r=ceil(12t/25). Since 1-e/2=9/16 and 1+2 sqrt(p(1-p))<35/32, the exact integer inequalities

    9^100 < 2^317,
    35^100 < 2^513

give 2^(12/25)(9/16)<2^(-7/20) and 2^(-12/25)(35/32)<2^(-7/20). Hence

    R(H) <= 3 * 2^(-7t/20).

Because k=12t+u, 0<=u<12, this is O(2^(-7k/240)). The exact palette count is N^2 R(H); for arbitrary n use N=2^ceil(log_2 n)<2n (or equality when n is a power of two), then restrict the coloring to n rows and columns. This proves rho=O(n^(2-7/240)). Small n, including t=0, are absorbed in the absolute constant.

## 4. Reproduction and status

[sims/check-coded-markers-agent32.js](../sims/check-coded-markers-agent32.js) exhausts all 4096 local words, confirms 9 markers and 3584 eligible words, checks both integer power inequalities exactly, and tests syndrome translation, shortening and highest-created-marker identity for 53,027 abstract good-marker/eligibility pairs, 101,346 codeword translates (48,319 nonzero), with fixed pseudorandom matrices t<=8. These checks supplement, not replace, the all-t analytic proof. No asymptotic inference is drawn from simulations.

The two author proofs receive independent ACCEPT A. The coded-marker theorem is a new complete stronger companion requiring independent review and scoped priority evaluation; it does not count as a second original. A lower bound matching this exponent and the exact Wood values remain open. No verified-count increment is claimed in this checkpoint.
