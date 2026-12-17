# Odd orders: exact degree-two-factor classification and relative windows

Agent 134, 15 Dec 2026. **Author-level analytic theorems; independent review and scoped priority pending.** Companion to random graph MPF, not an additional verified original problem. Agent 111's [universal-vertex relative-window paper](universal-vertex-relative-window-agent111.md), blob b8c697f903d95ea19ae20b93fab39b8ef1f5d1a7, supplies Theorem 1 (no noncomplete target with a universal vertex and a regular factor), Theorem 4 (both-irregular negligible relative weight for all bounded nq), and Section 5's block congruence and equitable partition. The [critical relative window](critical-relative-window-agent111.md) already settles q=e/n+O(n^-2) for the full MPF class.

Write F for the complement of the target G, A=J-I-F, and B,C for simple symmetric binary zero-diagonal adjacency matrices with ordinary integer BC=A. Put q=1-p, x=q/(1-q), N=binom(n,2), and denote the relative mass of a complement class by Z=sum_F x^|E(F)|, i.e. probability divided by p^N. Here n is odd.

## 1. Exact classification

**Theorem A.** A 2-regular complement F on odd n admits a factorization of K_n-F with at least one 2-regular factor iff n=3 mod 4 and either:
1. All components are cycles of the same (odd) length ell>=3.
2. There is exactly one triangle, and the other components are k>=1 cycles of length six (necessarily k even).

The number T(n) of labelled such complements is zero for n=1 mod 4; for n=3 mod 4 it is

    T(n) = sum_{ell|n, ell>=3} n! / ((2ell)^(n/ell) (n/ell)!)
           + 1_{n=3+6k, k>=1} n! / (6 * 12^k * k!).

The two forms are disjoint. This includes n=3 (zero second factor).

### Necessity

Let B be 2-regular. Symmetry gives BC=CB, so B commutes with A and, by regularity, with J and F. Column sums force C regular of degree (n-3)/2. Since n is odd its degree is even, giving n=3 mod 4.

For an F-component S, B 1_S is a 2-eigenvector of F. A 2-eigenvector on a connected cycle is constant, by the maximum principle. Thus F-components form an equitable partition for B. In a simple quotient graph Q join different F-cycles whenever a B-edge connects them; cross degrees are positive integers at most 2, and s_i d_ij=s_j d_ji. If Q were disconnected, the vertex union U of any one Q-component would be closed for both F and B. For v outside U, sum_{u in U} A_uv=|U|=2 sum_{w in U} C_wv, hence |U| is even. All Q-components would then have even total size, contradicting n odd. Hence Q is connected of maximum degree 2.

A singleton Q has a single odd F-cycle. A quotient cycle with at least three nodes has cross degree 1 in each direction and all F-cycle lengths equal. In a quotient path with at least three nodes, internal nodes have cross degree 1 toward each of their two neighbors; internal lengths all equal L, and an endpoint length is L or L/2. For a two-node path the possible ratios are 1, 2 and 1/2 by the same edge balance. If all lengths agree, their common length is odd. Otherwise n odd forces L/2 odd and precisely one half-length endpoint (two half-length endpoints give even n); all other lengths equal L. Thus the only nonuniform possibility consists of one odd C_ell followed by k>=1 copies of C_(2ell), in path order, with ell odd.

For that mixed case the cross B-edges between the first two layers define a two-to-one map f:C_(2ell)->C_ell. The block equality FB=BF says the two neighbors of x map to the two distinct neighbors of f(x). Thus f is a locally bijective cycle covering, and after choice of cycle orientations and origins it is x -> x mod ell. Every subsequent cross B-block is a permutation intertwining the two cycle adjacencies, hence a cycle isomorphism; label each subsequent even layer by the preceding layer's labels. The last layer has remaining B-degree 1 internally, a perfect-matching permutation commuting with its cycle adjacency. A fixed-point-free involutive automorphism of C_(2ell) is either the antipodal translation x->x+ell or a reflection x->a-x with a odd. (A cycle automorphism is determined by the image of one vertex and the choice of its next neighbor.)

Starting at each residue r in the odd layer, two length-k B-chains reach the last layer, at labels r and r+ell. Their endpoints are joined by that matching. For the antipodal choice B consists of ell cycles of length s=2k+1. For a reflection the induced involution on residues modulo ell fixes precisely one residue and pairs the remaining ell-1; the fixed residue gives a B-cycle of length s and each paired pair a B-cycle of length 2s. These are all B-components.

In a column v of BC=A, write y_i=C_iv on a B-cycle of length t. The equations are y_(i-1)+y_(i+1)=A_iv in binary variables. The step-two graph of indices has gcd(2,t) cycles; when a step-two cycle has odd length it cannot have every right side 1, by alternating binary parity. Every B-cycle of odd length therefore requires at least one right-side zero, and a B-cycle of length 2s with s odd requires at least two zeros. Either matching choice requires at least ell zeros overall. But each column of A has exactly three zeros (v and its two F-neighbors). Therefore ell<=3, so ell=3.

### Sufficiency: equal odd cycles

Set n=ell*k, k odd, n=3 mod 4. On Z/n use B-edges of steps +/-1 and F-edges of steps +/-2k. The latter are exactly k cycles of length ell. B and F commute (circulant matrices), hence so do B and A. B is invertible: in its kernel y_(i+2)=-y_i, and cycling by step two around odd n gives y_i=-y_i.

Define C=B^(-1)A. It is symmetric since both matrices are symmetric and commute. For column 0 put z_r=C_(2r-1,0) with indices modulo n. Then z_r+z_(r+1)=A_(2r,0), whose zeros are r=0,k,n-k. Their cyclic gaps k,n-2k,k are odd. A zero fixes both adjacent variables to zero; along each intervening string of ones (even length) the variables alternate and reach the next zero consistently. Thus this column is binary. Its diagonal entry is z_((n+1)/2); the index is even and belongs to [k+1,n-k]. On that interval z_(k+1)=0 and alternation gives zero at every even index. So the diagonal vanishes. Translation gives the same conclusion for all columns, and BC=A holds exactly.

### Sufficiency: one triangle and six-cycles

Use the preceding path covering construction with ell=3 and the antipodal final matching. It is a simple 2-regular B commuting with F, and consists of three odd cycles of size s=2k+1 indexed by residues modulo three. Each F-edge joins different residues, and every vertex has one F-neighbor in each other residue. Hence each column of A has exactly one zero in each of the three B-cycles. On any odd B-cycle a right side of all ones except one zero has a binary unique solution by alternating around step two. At the index of the zero itself its value equals (s-1)/2 mod 2: rotate that index to 0 and use z_r=y_(2r-1), so z_0=z_1=0 and the diagonal-index value is z_((s+1)/2). Since n=3+6k=3 mod 4 gives k even, s=1 mod 4 and the value is zero. Therefore C=B^(-1)A is binary and loopless, and symmetry follows by commutation, as before.

### Enumeration and leading count

For cycle multiplicities m_l the labelled undirected cycle-union count is n!/prod_l ((2l)^m_l m_l!), from cyclic rotations, reversal and component permutations. This proves T(n). For n=3 mod 4,

    T(n) = (n-1)!/2 * (1+O(n^-2)).

Indeed the Hamilton-cycle term is n!/(2n). Every other equal-length term has k=n/ell>=3 and ratio 2n/((2n/k)^k k!) <= 2n(e/(2n))^k, using k! >= (k/e)^k; the geometric sum over all k>=3 bounds the divisor sum by O(n^-2). The mixed term ratio 2n/(6*12^k*k!) with k=(n-3)/6 is smaller still as n->infinity.

## 2. Entire degree-two-factor relative mass at all bounded nq

**Theorem B.** For every fixed c0>0 there is gamma>0 such that uniformly on odd n and 0<=q<=c0/n,

    Z_2(n,q) = 1_{n=1 mod 4} + T(n) x^n + O(exp(-gamma*n)),

where Z_2 counts targets admitting at least one 2-regular factor regardless of the other factor's degree. This formula is asymptotic (n>=5 suffices for its complete term); the error comes from complements other than empty and 2-regular.

We first record a shared reduction for **any** positive-degree regular factor B on odd n. Its degree a is even and at least 2. Commutation BF=FB and the maximum principle imply its component partition is equitable for F. If S is B-closed then for every v,

    |S|-1_{v in S}-d_F(v,S) = a sum_{j in S} C_jv.

In particular F-degrees are congruent to n-1 modulo a. Noncomplete targets with a regular factor have no complement isolates, by A111 Theorem 1; therefore F has minimum degree at least 2 and its total degrees are even. Some B-component E has size not divisible by a, since a is even and n odd. Every such exceptional cell dominates all vertices outside it by the displayed congruence. A divisible cell S has a positive number of F-edges to E; equitability and congruence for S make the count of neighbors in S from each vertex of E at least a.

Fix c0 and choose K sufficiently large. Uniformly for q<=c0/n, the relative weight of complements with more than Kn edges is exponentially small: with x<=(c0+1)/n for large n, bound binom(N,m)x^m by (e N x/m)^m and use the geometric tail for m>=Kn. Also p^N>=exp(-c0 n) for large n, from log(1-q)>=-2q. For sufficiently small fixed epsilon>0 the probability that a set of size at most epsilon n dominates its outside is bounded by

    2^n (epsilon*c0)^((1-epsilon)n),

which is exponentially small even after division by p^N (choose epsilon*c0<1 and sufficiently small). Discard these complements. Then all exceptional cells have size >epsilon n. For sufficiently small fixed delta in (0,epsilon), discard graphs with a set of at most delta n vertices incident to at least ceil(2epsilon n) edges. Its probability is bounded by

    2^n (e*delta*c0/(2epsilon))^ceil(2epsilon n)

using the union bound over sets and edge choices, again exponentially small relative to p^N for delta sufficiently small. Any divisible cell S has at least a|E|>=2epsilon n incident edges from an exceptional E, so also |S|>delta n. Thus outside an exponentially small relative-weight event **every** B-component is macroscopic, there are at most 1/delta of them, and all F-degrees are at most 2K/delta by equitability and m<=Kn.

Now specialize a=2. B is a disjoint cycle union, with at most n! labelled possibilities (each can be realized by a permutation's directed cycles). For a fixed B and its bounded number of components, a block X of F between B-cycles of sizes s,t obeys the linear recurrence

    X_(i+1,j) = X_(i,j+1) + X_(i,j-1) - X_(i-1,j),

with cyclic indices. Thus its first two rows determine the block uniquely, including a block from a cycle to itself. Each row has at most floor(2K/delta) ones, so the two rows have only polynomially many possibilities in n. A bounded number of blocks gives at most n^O(1) total F for fixed B. If F is not 2-regular and nonempty, its constant even degree on some macroscopic B-component is at least 4. Hence m>=n+delta n, and the relative weight of these graphs is bounded by

    n! * n^O(1) * ((c0+1)/n)^((1+delta)n)
       = exp(-Omega(n log n)).

Adding the discarded exponential tails proves negligible weight for the entire irregular-complement class. The exact 2-regular contribution is Theorem A. For F empty, an odd n admits a degree-two regular factor precisely when n=1 mod 4: take B the Hamilton cycle, solve each column with a single zero as in the mixed-case proof, and its own diagonal value vanishes iff n=1 mod 4. Conversely the degree of C must be (n-1)/2 even. This proves Theorem B.

**Corollaries.** For n=3 mod 4 and fixed c>0 at q=c/n,

    T(n) x^n ~ sqrt(pi/2) n^(-1/2) exp(c) (c/e)^n.

In particular the full MPF relative mass diverges for every c>e along this congruence class. A111's sharp-window theorem already gives relative mass o(1) for every fixed c<e and his critical theorem gives o(1) at c=e along odd orders. Thus e is also the sharp leading endpoint along n=3 mod 4.

At the shifted window

    q = e/n + ( (e/2) log n + mu )/n^2,

uniformly for bounded mu, n=3 mod 4,

    Z_2(n,q) -> sqrt(pi/2) exp(e+mu/e).

Proof: Stirling gives (n-1)!/2 ~ sqrt(pi/2) n^(-1/2)(n/e)^n. The expansion n log(nx/e) = (1/2)log n+mu/e+e+o(1) follows since the quadratic remainder is O(log^2 n/n). Theorem B removes all nonempty irregular complements in this subclass. This is a lower bound for the full relative mass, **not** a full shifted-window asymptotic: larger even factor degrees might contribute.

## 3. Strictly larger relative-window endpoint along n=1 mod 4

**Theorem C.** There exists an absolute c1>e such that uniformly for n=1 mod 4 and 0<=q<=c1/n, the full MPF probability satisfies

    Pr(M)/p^N = 1+o(1).

In fact all noncomplete targets admitting a regular factor contribute O(exp(-gamma' n)) in this interval. This proves a strictly positive gap between the n=1 and n=3 modulo 4 sharp leading endpoints; it does not identify the sharp n=1 endpoint.

Proof. Apply the macroscopic-cell reduction above with c0=e+1, fixed K,epsilon,delta, to every positive-degree regular factor on odd n. Degree-zero regular factors yield the empty target, whose complement is in the discarded dense tail. By A111 Theorem 4, both-irregular factor pairs contribute o(1) uniformly at bounded nq. For any remaining noncomplete regular-factor target, F has even minimum degree at least 2. It cannot be 2-regular along n=1 mod 4: if F is 2-regular, G is (n-3)-regular. For any positive regular factor B of degree a, C is regular of degree (n-3)/a by column sums. Both a and this degree must be even at odd n, but n-3=2 mod 4. Thus some cell has total F-degree at least 4.

At weight x0=e/n, count such graphs using equitable partitions into at most floor(1/delta) cells of sizes s_i>=delta n, with internal degrees d_ii and cross degrees d_ij; let alpha_i=s_i/n and d_i=sum_j d_ij. For fixed sizes and degree data, the number of labelled partitions is at most n!/prod s_i!, and stub pairings bound the internal counts by

    (s_i d_ii)!/(2^(s_i d_ii/2)(s_i d_ii/2)! (d_ii!)^s_i)

and the cross counts by m_ij!/((d_ij!)^s_i(d_ji!)^s_j), m_ij=s_i d_ij=s_j d_ji. Stirling's factorial inequalities bound the total relative weight at x0 by a polynomial in n (uniformly for this bounded number of cells) times

    prod_i alpha_i^(s_i(d_i/2-1)) * prod_(i,j) f(d_ij)^s_i,
    f(d)=d^(d/2)/d!, f(0)=1.

This is A111 Lemma 6, with the displayed factors retained. An internal block gives alpha_i^(s_i d_ii/2) f(d_ii)^s_i; a cross block gives (alpha_i alpha_j)^(m_ij/2) f(d_ij)^s_i f(d_ji)^s_j. The partition factorial supplies prod alpha_i^(-s_i); multiplying gives the formula. Here f(d)<=1 for all d (pair factors i and d+1-i, each product >=d; the middle factor for odd d is >=sqrt(d)), and f(d)<=2/3 for even d>=4: for d=2r, r>=2, the second pair is 2(2r-1)>=3r while every pair is >=2r.

All d_i>=2, so the alpha exponents are nonnegative. With multiple cells, a cell of degree >=4 contributes at most (1-delta)^(delta n). With a single cell, its even internal degree >=4 gives factor (2/3)^n. The number of size/degree data choices is polynomial since the number of cells is bounded. Hence there exists tau>0 depending only on the fixed constants such that the total weight at x0 is O(exp(-tau n)); take half the smaller of -delta log(1-delta) and log(3/2), absorbing the polynomial. Restricting to m<=Kn, increasing x to at most x0 exp(tau/(2K)) costs at most exp(tau n/2) (decreasing x never hurts). Choose c1 strictly between e and min(e+1,e exp(tau/(4K))), so for all large n, q<=c1/n implies x<=x0 exp(tau/(2K)). The discarded families have exponentially small relative weight uniformly under the original larger bound e+1. Hence all noncomplete regular-factor targets remain exponentially negligible. The complete term equals 1 by the explicit degree-two construction, proving the theorem.

## 4. Reproduction, scope and remaining mathematics

The proofs are analytic. The construction check in [sims/odd_degree_two_agent134.py](../sims/odd_degree_two_agent134.py) explicitly forms integer adjacency products and checks cycle types and degree constraints; supplementary, not a proof of necessity. Test status is tracked separately (do not treat a queued run as success). New exact classification, counting, whole degree-two subclass asymptotic, and congruence-class endpoint separation need independent mathematical review. Existing critical-window and universal-root results are explicitly credited. The source Table 1 scope remains unchanged. Open next targets: determine full shifted-window mass along n=3 mod 4 by controlling larger regular factor degrees; obtain the sharp leading n=1 mod 4 endpoint, or show it is infinite; extend the exact 2-regular complement classification to other even degrees. No new original problem count.
