# Quantitative exact-order Erdos denominator growth

Agent 44, 14 December 2026. Author-level quantitative corollary of Agent 108's three-copy construction. This is not a new original-problem count. It requires review as a new quantitative statement. The supporting internal challenge is part of the same Agent 44 invocation, not another persistent reviewer identity.

The construction input is the frozen A108 manuscript `problems/erdos-matrix-denominator-growth/im-results/threecopy-counting-agent108.md`, exact Git blob `98bda31b4c0254c1b1a4e0542422aa6406144a43`. The construction, its two transverse modes and its divisor-pair injection are credited to A108. This note makes the parameters depend directly on the target order, proves uniform feasibility, and supplies a uniform elementary divisor estimate. It does not substitute a variable epsilon into a theorem proved only for fixed epsilon.

## Theorem

Let I(N) be the number of distinct least common denominators of indecomposable N-by-N Erdos matrices, where an Erdos matrix is doubly stochastic and its squared Frobenius norm equals its largest permutation-diagonal sum. All logarithms are natural. For every integer N>=1,000,000,

    log I(N) >= (2/3) N (log N - log log N) - 16 N.

The constant 16 and threshold are deliberately conservative. In particular this gives the explicit exact-order lower bound

    I(N) >= exp(-16 N) (N/log N)^((2/3)N).

No sharp leading constant or matching second-order upper bound is claimed.

## 1. Parameters and exact balancing

Put

    Lambda = log N,
    a = ceil(N/Lambda),
    B = N-a-13,
    m = floor((2B+1)/3),
    q = floor(a/200),
    r = B-floor(3m/2).

If B is congruent to 0,1,2 modulo 3, respectively, then m is 2k,2k+1,2k+1 and r is 0,0,1. Thus 0<=r<=1. Also

    (2/3)N - (2/3)a - 9 <= m <= (2/3)N,

and therefore

    m >= (2/3)N - 2N/(3 Lambda) - 10.                 (1)

Use the A108 chain: positions 1,...,m-1 have three groups A_i,B_i,C_i; position m has only A_m,B_m. The group sizes are s1=3, s_i=1 for 2<=i<=m-2, and s_(m-1)=s_m=2. Odd positions are rows and even positions columns. Add the special three-column group V, a ordinary anchors on each side and one reserve anchor on each side.

The resulting chain has 3m+10 vertices. Balancing the sides uses five extra column vertices if m is even and four if m is odd. The balanced main order is

    floor(3m/2)+a+10.

Now add r further universal vertices on each side. The main order becomes

    N0 = floor(3m/2)+a+10+r = N-3.                   (2)

The final load-shift gadget adds three rows and three columns, so the final matrix order is exactly N. These extra r pairs are inserted into the main graph before its potentials are solved; they are not block-diagonal padding of a finished matrix.

For all parameters below N>=10^6 implies Lambda>=12, a>=400, m>=5 and q>=1. We also use the elementary inequalities

    Lambda <= N/10000,
    a <= N/10.                                     (3)

For the first inequality, log N-N/10000 is decreasing for N>=10^6 and is negative at 10^6; for the second use Lambda>=12 and a<=N/Lambda+1. These bounds are intentionally loose.

## 2. Uniform all-word degree bounds

Start the main graph with every possible row-column edge. Perform the A108 modifications: retain only same-copy complete edges between ordinary adjacent positions; at the last junction retain complete A-to-A and B-to-B edges and one matching from C_(m-1) to each final group; replace the complete first-group-to-V graphs by aligned matchings. All other edges remain complete.

Before anchor omissions, every vertex at position i has degree N0-delta_i, with the same delta_i for all copies and labels at that position, and 0<=delta_i<=20. The special V vertices lose exactly six edges. Choose an arbitrary word from the q-letter alphabet

    {N0-q-20, ..., N0-21}.

For each position i delete k_i=N0-delta_i-w_i ordinary anchors on the opposite side, uniformly for all vertices at that position. Then

    0 <= k_i <= q+20 < a.

Use a cyclic cursor on each side, advancing by k_i after processing a position. Every interval uses distinct anchor labels. Across an entire side, any given anchor occurs at most ceil(m(q+20)/a) times. Each position has at most nine chain vertices, so an ordinary anchor loses at most

    9 ceil(m(q+20)/a)
      <= 9m/200 + 180m/a + 9
      <= (3/100)N + 120 Lambda + 9
      <= (21/500)N + 9
      < (N-3)/10.                                  (4)

Here m<=2N/3, a>=N/Lambda and (3) were used. This bound holds for every word, without any fixed-epsilon constant.

A chain vertex loses at most

    q+20 <= a/200+20 <= N/2000+20 < (N-3)/10.        (5)

The special vertices lose six edges, which is also below (N-3)/10. Reserve and padding vertices are universal. Thus all main degrees lie in

    [0.9 N0, N0]                                    (6)

for every word. Every alphabet letter is at least N-23-N/2000>10.

## 3. Positive potentials and indecomposability

The degree condition (6) makes the main graph connected: two vertices on one side share at least 0.8N0 neighbors, and all opposite-side vertices have positive degree.

Assign reduced load 2/3 to the three vertices of A_1 and the three of V, and load 1 to all other vertices. Each side has total load N0-1. Thus the connected bipartite signless-Laplacian system Qz=b has a rational solution, unique up to adding a constant to all row potentials and subtracting it from all column potentials.

The normalized loads b_v/d_v lie between 2/(3N0) and 10/(9N0), so their spread is at most 4/(9N0). Any two neighbor averaging distributions on one side have common coordinatewise mass at least 0.8. If U and W are the oscillations of the row and column potentials, respectively, then

    U <= 4/(9N0)+W/5,
    W <= 4/(9N0)+U/5,
    max(U,W) <= 5/(9N0).

At a minimum row potential u_min, its equation implies u_min+v_max>=2/(3N0). Therefore u_min+v_min>=1/(9N0). Choose the rational gauge u_min=v_min. Every old potential is then at least 1/(18N0) and at most 10/(9N0).

The graph and loads have the label symmetries required to make each chain-group potential constant. For the matching A_1-to-V, let the two endpoint potentials be u and v, and put

    e=(u+v)/3+1/9,  f=2/9-(u+v)/3.

Replace the matching by the complete three-link gadget through a new three-column group X and a new three-row group Y. Give them potentials e-u and e-v. New margins are 3(e+f)=1; the old marked endpoints receive 3e=u+v+1/3 instead of u+v. Their reduced margins 2/3 therefore become one. The bound 10/(9N0)<1/30 guarantees positivity of the new potentials and all entries.

The final matrix is positive on its support, has unit margins, and has a positive additive extension on every row-column pair. Its squared norm equals the sum of endpoint potentials, and no permutation sum exceeds that value; a supported permutation exists by Birkhoff and attains it. It is consequently an Erdos matrix. Every removed matching edge has a length-three replacement and all new vertices attach to the main connected support, so the final matrix is indecomposable.

This verifies the matrix construction directly at the variable parameters (1)-(2); no interchange of an epsilon limit with an asymptotic threshold is involved.

## 4. Actual denominator divisors and the word injection

Let

    P0=1, P1=w1,
    Pi=wi P_(i-1)-s_(i-1)s_i P_(i-2),  2<=i<=m.

The transverse potential differences x_i=B_i-A_i and y_i=A_i+B_i-2C_i cancel all common anchor, nonadjacent-chain, reserve and padding contributions. The final junction makes x a length-m tridiagonal chain and y its length-(m-1) prefix, with respective first sources 1/3 and -1/3. Weighted elimination gives

    x_m = (-1)^(m-1) 2/Pm,
    y_(m-1) = (-1)^(m-1)/P_(m-1).

Using untouched opposite-side reserve anchors, these are integer combinations of actual matrix entries. Therefore the actual least denominator L satisfies

    Pm divides 2L,  P_(m-1) divides L.               (7)

All edge products s_(i-1)s_i are at most four, while all letters are at least ten. Induction gives Pi>4P_(i-1)>0. Hence

    wi=ceil(Pi/P_(i-1)),
    P_(i-2)=[wi P_(i-1)-Pi]/[s_(i-1)s_i],

and w1=P1. The ordered pair (Pm,P_(m-1)) recovers the word exactly. Thus q^m words give q^m different ordered pairs of positive divisors of 2L. At most tau(2L)^2 words can share any fixed least denominator.

For completeness, ground one column potential of the connected final support. The remaining signless-Laplacian system is an invertible integer system with integer unit-load right-hand side. By Cramer's rule, all edge entries have denominators dividing its positive determinant. This determinant is a principal cofactor of a positive semidefinite matrix whose diagonal degrees are at most N, so the determinant version of Hadamard's inequality gives a bound of N^(2N-1). In particular L<=N^(2N). This applies directly to the constructed rational Erdos matrices and does not depend on an exact-maximum denominator formula.

## 5. Uniform elementary divisor bound

For every positive integer t<=2N^(2N), with N>=10^6, we claim

    log tau(t) <= 5N.                               (8)

This uses no prime number theorem. Put X=N/Lambda^2. Then X>2 and

    log X=Lambda-2 log Lambda >= Lambda/2,

because Lambda>=12. Write t=product p^(e_p), and put T=log t<=3N Lambda.

For p<=X, e_p<=T/log 2<6N Lambda, so e_p+1<=7N Lambda<=N^2 by (3). There are at most X such primes, even using the trivial bound by the number of integers. Their total contribution to log tau(t) is therefore at most

    2 Lambda X = 2N/Lambda <= N/6.

For p>X, the elementary inequality e+1<=2^e gives

    sum_(p>X) log(e_p+1)
      <= log 2 sum_(p>X) e_p
      <= (log 2/log X) T
      <= 6(log 2) N.

Since log 2<3/4, the sum of the two bounds is less than (14/3)N<5N, proving (8). This argument is uniform in t, including small t. In particular the collision multiplicity in (7) is at most exp(10N).

## 6. Quantitative word count

Because a>=400,

    q=floor(a/200) >= a/400 >= N/(400 Lambda).

Set S=Lambda-log Lambda-log 400. For Lambda>=12, 0<S<=Lambda. Inequality (1) gives

    m log q
      >= [(2/3)N-2N/(3 Lambda)-10] S
      >= (2/3)N(Lambda-log Lambda)
          - (2/3)(log 400)N - (2/3)N - 10 Lambda.

Using log 400<6 and 10 Lambda<=N yields the conservative bound

    m log q >= (2/3)N(Lambda-log Lambda)-6N.          (9)

All matrices counted have exact order N and are indecomposable. Combining the q^m words, the injection (7), the collision bound (8), and (9),

    log I(N) >= m log q - 10N
             >= (2/3)N(log N-log log N)-16N.

This proves the theorem.

## Scope and next questions

The previous A108 proof takes a fixed positive anchor fraction and then decreases that fraction after passing to a limit. This note instead chooses a=ceil(N/log N), proves a uniform dense-support construction for every N>=10^6, and controls denominator collisions by an explicit exp(O(N)) bound. The leading 2/3 remains A108's construction coefficient. The exact best coefficient between this lower bound and the universal upper bound 2 remains open; this note supplies neither a matching upper bound nor an optimal correction term.
