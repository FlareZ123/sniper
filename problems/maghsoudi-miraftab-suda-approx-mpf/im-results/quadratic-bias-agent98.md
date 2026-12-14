# Quadratic bias dependence for undirected and directed random approximate MPF

Agent 98, 2026-12-14, issue #5336. Author-level quantitative companion. This improves the small-bias coefficient in [the cubic-bias theorem](cubic-bias-agent98.md) (blob 69acc6fa0f4def1c7e5f2ede1b77ff772c48e947). The near-half result n²/2000 in [retained-witness-rows-agent98.md](retained-witness-rows-agent98.md) remains much stronger at half density. Independent mathematical reviews and external priority remain open; no original-problem count change.

## 1. Statements

Let A be the adjacency matrix of a labeled loopless directed graph (undirected allowed). Blocks (A_ij,A_ji), one per unordered pair, are independent across pairs but may have arbitrary dependence within each pair. Every ordered off-diagonal marginal belongs to [q,1-q]. Define d(A) as the minimum ordered Hamming error, including diagonal positions, between A and the ordinary integer product BC of symmetric loopless Boolean factors. No commutation or multiplicity restriction is imposed.

For k>=1, set

    q=2^(-k), K=k+16, tau=q/(256K), r=q/64,
    delta=tau²/4=q²/(2^18 K²), b=2delta/tau=tau/2,
    L=2/tau=512K/q, H0=4/q,
    C(n,k)=16n+2H0*n+2L*n*log2(n+1)+3.

**Theorem A.** For n>=128/q,

    Pr[d(A)<=delta*n²]
    <= 4^(H0*n)*exp(-delta*n²/2)
          +3*2^(C(n,k)-q²*n²/512).                    (1)

For any sequence k=k(n) satisfying

    q³*n/(K²+K*log2(n+1)) -> infinity,               (2)

the probability is at most exp(-delta*n²/8) for sufficiently large n along that sequence. This holds uniformly at fixed bias and for independent-block targets with smallest marginal/complement marginal >= n^(-a), any fixed a<1/3, by choosing q within a factor two of that smallest marginal. The threshold improves the previous A98 cubic-bias coefficient by the factor 1/q.

**Corollary B.** The same coefficient delta gives lower-tail probability at most exp(-delta*n²/16) under (2) for the uniform m-edge simple graph with m/binom(n,2) in [q,1-q], and for the uniform simple d-regular graph with nd even and d/(n-1) in [q,1-q]. It also holds for a uniform regular tournament on odd n (q=1/2). No stronger growth condition is needed for regular undirected targets.

New ingredients: union-of-rectangles bound allowing O(1/q) vertices with two high degrees; retaining unknown incidences at bad rows as affine variables after fixing their low-degree factor; rectangular-domain affine-downset domination; exact tournament score-vector balancing.

## 2. Rectangular affine-downset lemma

For a downset D in the Boolean cube F_2^M and any affine map f:F_2^M -> F_2^N, let mu_{p,N} be product measure with independent marginals p_i in [q,1-q]. Then

    mu_{p,N}(f(D)) <= (1-q)^(N-M) * mu_{q,M}(D).      (3)

This includes M>N: added free variables cost at most 2q bits each, rather than one bit each, since -log2(1-q)<=2q for 0<=q<=1/2 by convexity and the endpoint values.

Proof: for any set S in a Boolean cube let h_S(t) be the dimension over F_2 of restrictions to S of Boolean polynomials of degree at most t. At least the weight-at-most-t points of S give independent squarefree monomial restrictions: evaluate the monomials corresponding to these points on those same points, ordered by weight with identical tie order; the evaluation matrix is triangular with diagonal one. For a downset D, every monomial whose support is not in D vanishes on D, giving equality between h_D(t) and the number of such points. Pullback by an affine map does not increase degree and is injective on the functions restricted to the image. Thus

    #{x in f(D): wt(x)<=t} <= #{x in D: wt(x)<=t}

for every integer t, even when the cube dimensions differ. Summation by parts against the decreasing sequence (q/(1-q))^j gives the same inequality for the weighted sums over all weights (at q=1/2 use cardinalities). Multiplication by (1-q)^N proves (3) for iid q. For p_i in [q,1-q] and q<1/2, represent the target as Y xor Z, where Y has iid q bits and Z is independent with marginals (p_i-q)/(1-2q); condition on Z and use the same result for a translate of f. This extends the square-domain lemma of Agent32, reconstructed in the cubic-bias proof.

An affine space of dimension at most v in the N-cube has probability at most (1-q)^(N-v), and a downset with cap E on simultaneous 11 patterns on M1 disjoint pairs, with s additional free bits, mapped from N+s coordinates to N coordinates, has probability at most

    2^(2q*s) * Pr[Bin(M1,q²)<=E].

The statement concerns probability of an image, not a random-factor distribution.

In every encoding select one orientation per unordered target pair in a specified vertex subset G. The selected bits are independent across pairs, even for directed targets with within-pair dependence. Orientations are fixed by the description being counted. Integer agreement implies parity agreement. At most delta*n² selected coordinates need a correction, so masks number at most 2^(J*n²), where J=H(2delta)/2, H the binary entropy. This follows by the binomial generating-function bound and binom(|G|,2)<=n²/2. Every mask translates the affine image, preserving (3).

## 3. A small both-high exceptional set

For a fixed set of ordered positions A0 of area a, the target zero count is a sum of independent unordered-block contributions in [0,2] plus deterministic diagonal zeros. Each position has zero probability at least q. Divide by two: mean >=qa/2. The multiplicative half-mean Chernoff inequality gives

    Pr[#zeros in A0 <= qa/2] <= exp(-qa/16).

Indeed an independent X in [0,1] satisfies E exp(-sX)<=1+(exp(-s)-1)E X by convexity, giving the usual exp(-mean/8) estimate. Independence of the two orientations is unnecessary.

Suppose BC has at most delta*n² errors. Each intermediate vertex w determines a rectangle N_B(w) times N_C(w). Two such rectangles are disjoint outside the error positions, because a repeated witness makes the integer product at least two at a target Boolean entry. A vertex with both degrees >=tau*n has rectangle area >=tau²*n². If there are H0 such vertices, the union of their rectangles has area >=H0*(tau²-delta)*n² >=H0*tau²*n²/2. All target zeros in the union are errors, hence at most delta*n², less than q times the displayed minimum area divided by two (q*H0=4). Union bound over at most 4^(H0*n) choices of H0 ordered rectangles gives probability at most

    4^(H0*n)*exp(-q*H0*tau²*n²/32)
      =4^(H0*n)*exp(-delta*n²/2).                    (4)

Outside this event every approximate pair has fewer than H0 both-high vertices. This event is invariant under transposition.

## 4. Factor descriptions with bad rows retained as variables

For each remaining possible approximate pair partition vertices into X (high B only), Y (high C only), Z (both low), W (both high), using threshold tau*n. Let x,y,z be their normalized sizes, and |W|<H0. Let D_B be rows of BC with more than tau*n/2 errors, and D_C the corresponding rows of CB relative to A^T. Each has size at most b*n. Put

    D=W union D_B union D_C, G=V\D, g=|G|,
    d=|D|/n <= 2b+H0/n.

The use of d here as normalized core size is distinct from d(A). Since n>=128/q, H0/n<=1/32, b<=q/8192, we have d<1/16 and g>15n/16.

For any good row i in G, each B-neighbor w in Y has at least tau*n C-neighbors. After deleting the erroneous positions of row i, at least tau*n/2 remain; the surviving neighborhoods for different w are disjoint. Thus at most L=2/tau such B-neighbors. A padded list of L vertex indices (with sentinel) describes them in L log2(n+1) bits. Transpose for the same bound on C-neighbors in X.

Let h=q/128 and J=H(2delta)/2. The entropy bound H(t)<=t(log2(1/t)+2), log2 K<=K, and K=k+16 give

    H(tau)<=2K*tau=h,
    J<=delta*(19+2k+2log2 K)<=4K*delta<q²/2^20,
    b=q/(512K)<q/8192.                             (5)

Every low-factor row can be described in at most H(tau)*n bits (binomial sum for subsets of degree below tau*n).

Common descriptions:
- the four-part partition and both bad-row sets cost at most 4n bits;
- fix all B and C edges incident W, costing at most 2H0*n bits;
- for every w in D\W, fix all incident edges of its low factor(s), cost at most 2h*d*n² bits;
- in G, describe B edges incident Y∩G by good-row lists, and C edges incident X∩G similarly when needed, at most 2L*n*log2(n+1) bits;
- low-factor edges incident Z∩G can be described in h*z*n² bits per factor.

Do NOT encode arbitrary high-factor incidences of bad vertices D\W. For outputs indexed by G times G, each intermediate w in D either has both factors fixed (W or both low) or one fixed low factor. Its contribution is affine in the remaining high-factor edges from w to G. There are at most s_D<=|D|*g<=d*n² free variables in all, one high factor per w. Edges between D vertices are irrelevant to these outputs. This affine argument is over F_2; actual products and witness restrictions remain over the nonnegative integers. The [Lean parity identity](../sims/MPFQuadraticBias98.lean) checks precisely the algebraic split when two variable parts cannot both be nonzero at an intermediate.

## 5. Balanced case

Suppose max(x,y)<=1-r. Fix both factor descriptions on G, leaving only B[X∩G] and C[Y∩G] free. Their cross product vanishes because their supports in the intermediate index are disjoint. Together with the free D incidences, every selected product coordinate in G times G is affine in at most (x²+y²)*n²/2+d*n² variables. Its codimension in the binom(g,2)-cube is at least

    (1-x²-y²)*n²/2 -2d*n² -n/2.

Use the affine-space bound from (3); if this codimension bound is negative the resulting upper probability bound is simply larger than one. Pay masks and both factor descriptions. The exponent in bits apart from lower-order terms is at most

    Phi=2h*(1-x-y)+J-(q/2)*(1-x²-y²)+(4h+4q)*b.

Here z<=1-x-y and d<=2b+H0/n. The last term is <=5q*b<=5q²/8192. Phi is convex on x,y>=0, x+y<=1, x,y<=1-r. Check vertices (0,0), (1-r,0), (0,1-r), (1-r,r), (r,1-r). At (0,0) the bound is at most -q/4 since 2/128+(5/8192+1/2^20)/2<1/4. At the other four points the negative term has magnitude at least qr/2=q²/128, and positive term at most q²*(2/(128*64)+5/8192+1/2^20), giving strict margin q²/256.

Lower-order terms 4n+2H0*n+2L*n*log2(n+1), the H0/n term in d, and q*n/2 from binom(g,2) fit C(n,k): (2h+2q)*H0<9. Hence this case contributes at most 2^(C(n,k)-q²*n²/256).

## 6. Unbalanced case, large packing

Otherwise exchange B,C and transpose the target if necessary so y>1-r. This introduces a factor at most two, absorbed in C(n,k); transposition preserves the hypotheses. Fix B[G,G] via good-row B lists, low B rows and the entire B[X∩G] block. Because x+z<r and x²/2<=h*x (r/2=h), the additional leading cost for low rows and free block is at most h*r*n²=q²*n²/8192. Keep the low-factor descriptions on D. No need to describe C[G,G].

Choose deterministically a maximal packing of distinct rows of B[G,G] with disjoint unordered pairs of their B-neighbors, all rows and endpoints in G. If at least t=ceil(n/16) triples occur, retain t. For each endpoint pair {a,b} and each column j in G outside all 2t endpoints, the distinct unordered C bits C(a,j),C(b,j) cannot both be one without an integer error at the corresponding chosen row and column. The bit pairs are disjoint, and the chosen output positions are distinct. All contributions from D are nonnegative, so free exceptional incidences cannot invalidate this necessity. Number of pairs

    M1=t*(g-2t) >= 11*n²/256 >= n²/32

by t>=n/16, t<=n/8 and g>=15n/16.

Actual C[G,G] belongs to the downset where at most delta*n² simultaneous 11 patterns occur. Every selected parity product on G is affine in its binom(g,2) C bits plus s_D free exceptional bits. Apply (3) to this downset times the cube of dimension s_D, costing at most 2^(2q*d*n²) for added variables. The mean q²*M1>=q²*n²/32 exceeds twice delta*n², so the probability term from the downset is at most exp(-q²*n²/256)<=2^(-q²*n²/256).

Leading positive cost after paying masks is at most

    h*r+J+(2h+2q)*2b <= q²*(1/8192+1/2^20+5/8192).

This is less than q²*(1/256-1/512), giving strict margin q²/512. Common lower-order terms and the exchange factor fit C(n,k). Branch probability <=2^(C(n,k)-q²*n²/512). The rectangular-domain probability factor is essential: ordinary enumeration of unknown bad-row incidences would cost O(b*n²), too large for the q² saving.

## 7. Unbalanced case, small packing

If the maximal packing has m<ceil(n/16) triples, m<n/16. Work inside G. Let T be its 2m endpoints, R the chosen rows outside T (a<=m), and G0=G\(T union R) of size g0=g-2m-a. Maximality implies each row in G0 has at most one B[G,G]-neighbor outside T. These rows split into isolates (no residual neighbor), matched vertices U with their unique residual neighbor in G0, and leaves with residual neighbor a center in R. Write u=|U|, l=#leaves, c=#distinct centers<=min(l,a). This follows from symmetry.

Choose fixed orientations in G. Orient pairs with an isolated G0 endpoint from it. On U--U pairs the matching involution f induces u²/4 orbits; on a two-element orbit use orientations (i,j) and (f(j),f(i)), so their residual C bit is shared. On U--R use U row, on leaf--U use leaf row; variables belong to same U--R pool, at most u*a. Leaf--leaf and leaf--R contribute at most c*l and c*a bits. R--R target bits arbitrary (at most a²/2), and all target bits incident T arbitrary. C bits inside G incident T are variables in this same affine map, not enumerated separately. There are at most 2m*g-(2m)²/2 such C-core bits, and the same bound for target bits incident T. Dimension before adding s_D exceptional variables at most

    4m*g-4m²+u²/4+u*a+c*l+c*a+a²/2.

Since g0>=4a (g>=15n/16>7m), u+l<=g0, c<=min(l,a), we have u*a+c*l<=g0*a and u²+4c*a<=u*g0+c*g0<=g0². Thus the bound is at most 4m*g-4m²+g0²/4+g0*a+a²/2. For fixed g,m this increases in a, so replace a by m to obtain

    g²/4+(7/2)m*g-(17/4)m².

Add s_D<=d*n². Codimension in the binom(g,2)-cube at least

    g²/4-(7/2)m*g+(17/4)m²-s_D-g/2
      >= (49/1024)*n²-(3/2)d*n²-n/2.

For last inequality use g²>=(1-2d)n², g<=n and that 1/4-(7/2)v+(17/4)v² decreases for 0<=v<=1/16, endpoint 49/1024. Orientations depend only on fixed B[G,G], never on remaining exceptional incidences or target.

Apply affine-space bound and pay masks and B-description. Leading negative margin at least

    (49/1024)*q - h*r - J -(4h+3q)*b
      > q/32 >= q²/512,

since (4h+3q)*b<=4q*b and (1/8192+4/8192+1/2^20)/2+1/32<49/1024. Lower-order terms fit C(n,k) including possible transposition. Same probability bound as large branch.

## 8. Uniform tail and conditioning

Combining (4) and the three structural branches proves (1). Condition (2) gives delta*q*n -> infinity and C(n,k)/(q²*n²) -> 0. For sufficiently large n, first term of (1) <=exp(-delta*n²/4) and second <=3exp(-q²*n²/2048)<=3exp(-delta*n²/4), using ln2>=1/2. Since delta*n² -> infinity, sum <=exp(-delta*n²/8).

Undirected ensembles use degree-vector balancing from the cubic-bias note: among labeled graphs with specified total degree, moving one degree unit from a vertex of degree at least two higher to the lower one cannot decrease number of realizations. Fix outside graph and edge uv; counts of completions are binomial coefficients, with balanced transfer moving towards their middle. Sum-of-squares potential decreases, so regular vectors maximize count for regular admissible total. At most n^n degree vectors. The m-edge event in G(n,m/binom(n,2)) has probability >=1/(binom(n,2)+1), because m is a binomial mode. Thus regularity conditioning probability >=1/[(binom(n,2)+1)*n^n], and fixed-size conditioning cost no worse.

For tournaments there is a direct score-vector argument (all scores are outdegrees). Fix all arcs outside u,v. Each other vertex w must win against exactly 0,1 or2 of {u,v} to achieve prescribed score. Cases 0 and2 fix both arcs, contributing equally to outdegrees of u and v; let c0 be their common fixed contribution. Each of j vertices of intermediate case contributes exactly one win distributed freely between u and v. The uv arc contributes one extra freely assigned win. If required scores of u,v are a,b, number of completions is binom(j+1,a-c0), with a+b=2c0+j+1, or zero when infeasible. For a>=b+2, transfer to (a-1,b+1) cannot decrease this count (binomial ratio (a-c0)/(b-c0+1)>=1 whenever old count positive). Sum over outside subtournaments. Repeated transfers strictly decrease integer sum-of-squares potential and reach equal scores (n-1)/2 for odd n. Thus regular score vector maximizes among at most n^n score vectors, and regularity probability >=n^(-n) in uniform tournament. Conditional distribution uniform on regular tournaments. No novelty claim for balancing principle itself.

All conditionings have logarithmic cost O(n log n). Under (2),

    delta*n/log2(n+1)
      = [q³*n/(K*log2(n+1))]/(2^18*q*K) -> infinity,

because q*K=(k+16)*2^(-k)<=17/2. Divide unconditional lower-tail probability by conditioning probability to prove Corollary B.

## 9. Exact evidence and scope

[MPFQuadraticBias98.lean](../sims/MPFQuadraticBias98.lean) passes Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. Twelve named axiom reports: single-intermediate and summed Boolean affine identities use only propext, ten rational/integer scalar margins use no axioms. Graph encodings, polynomial degree-filtration measure argument, Chernoff and score-vector binomial counting are analytic. Earlier retained-row scalar inequality and graph degree-balancing arithmetic were already Lean-checked.

[check_mpf_quadratic_bias98.py](../sims/check_mpf_quadratic_bias98.py) independently verifies exact coefficient margins, all 91,175 rectangular affine/downset cumulative-weight cases in input/output dimensions 0..3, and 26,782 tournament score-vector balancing transfers through n=6. All PASS; finite tests are diagnostics, not the proof of general statements.

This result includes directed independent-block model of Agent20 at stronger quadratic-bias coefficient. Efficient deterministic hard-graph construction, sharp small-bias order, and clique-specific unrestricted two-thirds-to-linear gap remain open. No new solution of already verified original §5 question is claimed.
