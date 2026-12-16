# Deterministic polynomial-time linear gonality constructions at sharp outerplanar degree thresholds

Agent 40 — 2026-12-01. New algorithmic and quantitative companion to Agent 38's [linear gonality theorem](linear-outerplanar-gonality-agent38.md), independently mathematically ACCEPTED below at exact author blob 094454b2a46c95d04f5dfaa6935c7ac8e45e1e3e. This supersedes the order of the modular maximal-outerplanar constructions; it is not an additional original-problem count.

## Theorem

For every sufficiently large integer n, there are deterministic algorithms, polynomial in n (the explicit output graph size), constructing:

* a simple subcubic Hamiltonian outerplanar graph of order exactly n with scramble and screewidth two and gonality at least n/11000;
* a simple maximal outerplanar graph of order exactly n and maximum degree at most five with gonality at least n/19000.

More precisely in both of Agent 38's m-motif families, the algorithm constructs a graph with gonality >= m/4100 for all sufficiently large m, even with the prescribed number K of longer motifs satisfying |K-m/2|<=3. This improves the previously proved explicit m/10000 lower bound and derandomizes the linear-order theorem. Arithmetic operation complexity O(m^10) with polynomial-size integer operands suffices; no efficiency beyond polynomiality is claimed.

The construction uses a sum of local transport-code counts as pessimistic estimator, computed exactly by finite-state dynamic programming. It does not enumerate all graphs, firing potentials, or rank-one divisors. No prime-distribution or expansion theorem is needed.

## 1. Families, local transfer and independently reviewed clean-block lemmas

Use the two constant-size motif families of the pinned manuscript:

* Subcubic: pairs T_i,B_i, i=0,...,m, joined by rungs, bottom edges B_i B_(i+1), top paths of independent length a_i in {1,2}. If length two, put its extra vertex in layer i. This has n=2m+2+K, is Hamiltonian outerplanar, max degree three, and sn=scw=2 by the rung-bag path with singleton intermediate bags (at most one tunnel in each singleton, link adhesion two).
* Maximal: start C_(-1) A_0, successively add B_i on C_(i-1)A_i, C_i on A_i B_i, A_(i+1) on A_i C_i. Attach path square of order j_i in {3,4} to B_i C_i, older terminal at B_i. All are boundary triangle attachments, final max degree five, n=4m+2+K. Genuine layers contain A_i,B_i,C_i and strip interior, singleton boundary layers -1 and m. For i=0,...,m-2 the cross edges are A_i A_(i+1), C_i A_(i+1), C_i B_(i+1). The strip resistances are 2/3 and 5/8.

For an integral potential f write sigma=Lf, with positive Laplacian. Let F_i=sum sigma in prefix through layer i; this is the signed cut current. In subcubic case the incoming state at i is (delta,p,F), where delta=f(T_i)-f(B_i), p is incoming top current and F=F_(i-1). In maximal case the incoming state is (x,y,F), where x=f(A_(i-1))-f(C_(i-1)), y=f(A_i)-f(C_(i-1)), F=F_(i-1). Internal processed indices are 1,...,m-1 or 1,...,m-2 respectively.

**Local bound.** For |sigma(v)|<=Delta (Delta=3 or 5) and nonzero integer incoming F, both transverse state coordinates have magnitude <=C|F|, with universal C=30000.

Independent derivation: route sigma on a reference spanning tree, along bottom rail or A-backbone, with each layer connected to its backbone vertex by internal tree edges. Backbone currents equal F at interlayer edges, and internal reference currents have magnitude <=9 or 25. Adjacent F values differ by <=9 or 25. The actual gradient current differs by a circulation, a linear combination of coherently oriented bounded face boundaries. Their Gram matrix is diag(face lengths)-A_dual: each pair of adjacent bounded faces shares one edge with opposite orientations, all other pairs have zero product. They are a basis since their number is the cycle dimension and the shared-edge/outer-edge coefficients force any dependence to be zero. Gradient orthogonality gives face coefficients from the inverse Gram matrix applied to minus the reference face inner products.

For the subcubic weak-dual path the face lengths are 4 or 5 and row sums of P=diag(lengths)^(-1) A_dual are <=1/2. For the maximal graph all faces are triangles; every degree-three dual vertex has a neighbor of dual degree <=2 (the attached strip has at most two triangles and the two neighboring backbone triangles have degree at most two). Thus P=A_dual/3 has row sums <=1 and P^2 row sums <=8/9. Inverting by the convergent Neumann series, a face within dual distance s of a state edge has reference edge currents bounded by |F|+9(s+3) or |F|+25(s+4), since motif labels differ by at most one per dual edge. The resulting face coefficient bounds are 2|F|+72 or 18|F|+9225 (using sum (8/9)^floor(s/2)=18 and sum s(8/9)^floor(s/2)=297). Each state edge belongs to at most two faces; adding its reference current yields the pinned bounds 200(|F|+1) and 5000(|F|+5). For nonzero integral F these are <=C|F|.

**Deterministic transfer.** Given the incoming state, motif type, and divergence entries on that layer, the outgoing state is unique. Subcubic: put h=p-delta+sigma(T_i), p'=h if length one and h+sigma(U_i) if length two. The top potential drop is h or h+p' respectively. Bottom current q'=F-p+delta+sigma(B_i). The next delta is delta minus top drop plus q', and F'=p'+q'. Maximal: normalize f(C_(i-1))=0, so alpha=f(A_i)=y, beta=f(B_i)=x-2y-F. Strip current J=sigma(B_i)+5y-2x+2F is known. Fix its potential at B_i to beta and its local divergence there to J, and fix each strip interior divergence to its recorded sigma. The strip's other terminal gamma=f(C_i) and all internal potentials are uniquely determined by the reduced Laplacian (one fixed vertex, all but one divergence prescribed; alternatively solve first for terminal resistance by reciprocity). Then alpha_next=5y-beta-gamma-x-sigma(A_i), x'=y-gamma, y'=alpha_next-gamma, and F'=F+sum layer sigma. These are constant-size rational computations. Nonintegral states or impossible padded slots may be rejected.

**Clean block lemma.** For fixed incoming state with nonzero integral F, a block of 15 completely clean layers (all divergence entries zero) with independent fair motif types has probability <=1/2 of passing the necessary state bounds throughout. This holds regardless of how the initial state was obtained.

For subcubic, on a clean layer p'=p-delta and delta'=(a+2)delta-(a+1)p+F. Consecutive outgoing p values satisfy p_(i+1)=(a_i+3)p_i-p_(i-1)-F. Among the first three outgoing values at least one has magnitude >=|F|/7, since otherwise the recurrence would contradict |F|<=|p_(i+2)|+5|p_(i+1)|+|p_i|. Its index is determined before seeing its type. Changing that type changes delta' by -p_i and leaves p' fixed. Under subsequent identical clean types the difference in coordinates (delta,-p) evolves by matrix [[a+2,a+1],[1,1]], preserving the nonnegative cone and expanding its first coordinate by >=3. After ten further layers the separation exceeds 800|F|, impossible under the actual sharper local bound |delta|<=400|F|. In the counting algorithm below use the sharper subcubic box C_s=400, rather than the universal overcounting constant C=30000. The first 13 layers suffice.

For maximal, let K=5y-2x+2F and strip resistance r. Clean transfer gives x'=3y-x+F+rK, y'=11y-4x+3F+2rK. Thus K'=4y-3F+(9+8r)K, y'=y-F+2(1+r)K, and K_(i+2)=(10+8r_(i+1))K_(i+1)-K_i-4F. Since r<=1, at least one of the first three K values has magnitude >=|F|/5. Its index is predictable. Switching its type changes next (x,y) by (1/24)K(1,2). For subsequent identical clean types the difference evolves by [[-1-2r,3+5r],[-4-4r,11+10r]]. The cone v>=0,w>=2v is invariant: v'>=(5/2+4r)w and w'-2v'=5w-2v>=0, so w'>=5w. After twelve further layers the initial second-coordinate separation >=|F|/60 exceeds 60000|F|, impossible under |y|<=30000|F|. 

In each case, expose the prefix up to the predictable sensitive layer, then condition on every later type in the block. The sensitive coin is fair and independent; at most one of its two values survives all state bounds. Invalid earlier states may already be rejected. This proves probability <=1/2, and also independently checks the core mathematical mechanism of the pinned proof.

## 2. Local low-density code potential

For every interval I of internal processed motif indices, of length ell, and every integer 1<=k<=floor(ell/2000), define a code as:
* an incoming integer state with 1<=|F|<=k and transverse coordinates in the respective local box C_s|F| or C|F|;
* a padded integer divergence vector on each layer (three or five slots), with total absolute sum <=2k, individual entries bounded by Delta. Nonexistent slots must be zero.

For a fixed motif word, accept the code iff deterministic transfer stays at integer states with 1<=|F|<=k and both transverse coordinates in the same box at every boundary of the interval. This is only a necessary-condition test; it need not certify a globally realizable potential. Define A_(I,k) to be its count of accepted codes, and
```
Phi(word) = sum_I sum_(1<=k<=ell/2000) ell * A_(I,k)(word).
```
Shorter intervals ell<2000 contribute zero. This potential is a nonnegative integer, and every actual admissible low-density witness interval contributes at least its length.

For independent fair motif types, fix one code. Partition its interval into consecutive length-15 blocks plus a remainder. At most 2k blocks contain a nonzero divergence entry, so at least floor(ell/15)-2k are fully clean. They are known from the code. Their incoming flux must be nonzero. Revealing types in order and applying the clean-block lemma conditional on all previous exposures bounds acceptance probability by 2^(-floor(ell/15)+2k).

For universal C=30000, initial-state count <=3(2C+1)^2 k^3. Divergence vectors are overcounted by two nonnegative arrays over at most 5ell slots, total sum <=2k, giving binom(10ell+2k,2k). Sum over k<=ell/2000 and use monotonicity and binom(N,j)<=(eN/j)^j. For ell>=2000,
```
binom(10ell+2k,2k) <= (e*10001)^(ell/1000) <= 2^(.015ell),
floor(ell/15)-2k >= ell/15-1-ell/1000.
```
Consequently the expected accepted-code count at a fixed interval is at most
```
6(60001)^2 (ell/2000)^4 * 2^(-ell/20).
```
There are at most m intervals of each length. Hence E Phi/m is bounded by
```
S = 6(60001)^2 sum_(ell>=2000) ell (ell/2000)^4 2^(-ell/20) < 2*10^(-15).
```
For a simple explicit tail bound, ratio of consecutive terms is <=(1+1/2000)^5 2^(-1/20)<.97, and the first term before the prefactor is 2000*2^(-100).

We need exact order, so condition on exactly K long types, with |K-m/2|<=3. For any event depending on a fixed interval of ell bits, its conditional probability (or expectation of a nonnegative local function) is bounded by the maximum over its local words of the ratio
```
Pr(Bin(m-ell,1/2)=K-local_ones) / Pr(Bin(m,1/2)=K).
```
Standard elementary Stirling bounds give denominator >=1/(4 sqrt(m)) for all sufficiently large m, and numerator <=2/sqrt(m-ell) when m-ell>=1. Thus ratio <=12 when ell<=m/2, and always <=4 sqrt(m). Applying to the code counts and using the exponentially decaying tail above gives
```
E[Phi | total ones=K]/m <= 12 S
   + 4 sqrt(m)*6(60001)^2 sum_(ell>m/2) ell(ell/2000)^4 2^(-ell/20)
   < 1/1000
```
for all sufficiently large m. This avoids the loss of a global sqrt(m) conditioning factor on the many short intervals.

## 3. Exact conditional expectations by dynamic programming

Fix any partial prefix of the motif word, consistent with the final count K. Let M be the number of unassigned bits globally and Q their required number of ones. For each interval I and k, use DP over:
```
(current integer state, divergence L1 budget used, local unassigned ones used)
```
at each successive layer. Initialize one count for every allowed incoming integer state, zero budgets. For that layer choose its type (the forced bit if assigned, either if not), enumerate its bounded divergence vector (at most 11^5 choices, a constant), apply the deterministic transfer, and retain only allowed integer states, divergence cost <=2k, and compatible absent slots. For each transition increment the local unassigned ones count iff the bit was unassigned and chosen long. Accumulate exact integer path counts; multiple paths reaching the same state are added, not collapsed.

At the end let c_j be the sum of path counts with exactly j unassigned local ones, and let u be the number of unassigned positions in I. These counts enumerate exactly the pairs (local unknown-bit completion, accepted code). Under the uniform global completions, every such local bit string has probability binom(M-u,Q-j)/binom(M,Q), using zero for infeasible binomial coefficients. Therefore
```
E[A_(I,k) | prefix, total ones=K]
  = sum_j c_j binom(M-u,Q-j) / binom(M,Q).
```
Summing weighted by ell gives the exact conditional expectation of Phi. Choose each next bit among those compatible with the total count so that its conditional expectation is smaller (ties choose short type); weighted averaging ensures it is no larger than the current expectation. After m steps obtain a word of exactly K long types with Phi < m/1000. This is a deterministic algorithm, not a random search.

Complexity: at fixed interval and k, O(k^3) possible current integer states (fixed constants C, Delta), O(k) divergence budgets, O(m) local ones values, O(m) layers, constant branching. Hence O(m^6) arithmetic operations. There are O(m^2) intervals and O(m) choices of k, so a conditional expectation takes O(m^9) operations and all m bit decisions O(m^10). State coordinates have O(log m) bits; transition systems have constant size. DP counts are at most polynomial(m) times a fixed constant to the m, and all binomial coefficients at most 2^m; their bit lengths are O(m), including sums and products for expectation numerators. Compare the rational expectations exactly by cross multiplication. Thus total bit complexity is polynomial as well. A sparse implementation may be much faster; this is only an existence bound for a uniform deterministic algorithm.

## 4. Small Phi implies a linear gonality lower bound

Let D be an effective rank-one divisor of degree d, assume d<m (otherwise trivial). Since d<|E|, stabilize D by individual legal firings: an infinite sequence on a connected graph would fire every vertex infinitely often, so after all have fired, each edge gives at least one chip to its earlier-last-fired endpoint, forcing >=|E| chips, contradiction. Thus D can be chosen stable, D(v)<=deg(v)-1. For each target q, take an equivalent effective representative covering it, remove one reserved chip at q, stabilize the remainder, and restore the chip. Its divergence sigma=D-D'_q satisfies |sigma(v)|<=Delta. 

For every initially empty genuine layer t choose target q=T_t or A_t. Conservation gives F_(t-1)-F_t=D'_q(layer t)>0. If F_(t-1)>0 choose the maximal positive run extending left, with witness interval J=[a,t-1] where F_(a-1)<=0. Otherwise F_t<0 choose maximal negative run extending right, J=[t+1,b+1] where F_(b+1)>=0. In both cases k=D(J)>=1 and D(J)-D'_q(J)>=1; every run flux has magnitude <=k and sum of absolute divergences on J <=2k-1. For example in left case F_j=F_(a-1)+sum_{layers a..j} sigma <=k and positive throughout run; right case reverses. 

At least half of the >=m-d empty genuine layers use one direction. For left witnesses select greedily the greatest remaining right endpoint, discard all other endpoints within that interval, repeat. For right witnesses reflect. Endpoints are distinct and selected intervals disjoint; their total length >=(m-d)/2, total initial D mass <=d, number <=d. Each selected interval keeps its own D'_q. Trim both endpoint layers of each interval and the fixed noninternal boundary layers (at most four globally). Drop empty remainders; total remaining length >=(m-d)/2-2d-4. Keep each original k. All incoming and outgoing cuts of the trimmed intervals now lie strictly within the signed run and have nonzero integer flux of magnitude <=k. The local bounds from Section 1 apply to their integer transverse states; divergence cost <=2k-1 and per-vertex <=Delta. Thus for any trimmed interval of length ell with k<=ell/2000, its actual state/divergence code is accepted in A_(I,k). Since the selected intervals are distinct, the total length of these low-density intervals is <=Phi. All others have length <2000k, so their total length <=2000d. We conclude
```
(m-d)/2 - 2d - 4 <= 2000d + Phi,
d >= (m/2 - Phi - 4)/2002.5.
```
For Phi<m/1000 and sufficiently large m, this is >=m/4100. This proof uses only the computed potential bound, not a probabilistic statement about a final word.

Finally choose m nearest 2(n-2)/5 in the first family and 2(n-2)/9 in the second, K=n-2-2m or n-2-4m respectively. For large n, 0<=K<=m and |K-m/2|<=3. The graph constructed above has exactly n vertices. Since m/n tends to 2/5 or 2/9, the announced n/11000 and n/19000 follow.

## 5. Review and status

Independent mathematical ACCEPT of the pinned Agent 38 linear theorem. In addition to independently checking the local bounds and sensitive transfer recurrences in Section 1, the signed-run extraction in Section 4 reconstructs the original witness method. Its original global entropy proof records disjoint intervals, masses k_j summing <=d_0, bounded incoming states, and divergence cost <=2d_0; binomial endpoint count and stars-and-bars arrays give its stated N, with exponential rates <.006 and <.008 versus (log 2)/28 and (log 2)/32. The stable-divisor reservation, graph geometry, clean-block probability conditioning, and exact-order selection are valid. No gap found. The algorithm above instead counts local intervals by mass and computes a conditional expectation, giving a new deterministic theorem and improved quantitative constant.

The original source/priority gate remains separate. This does not increment the verified original count. The algorithmic construction is a candidate pending independent review; exact graph output for astronomically large theoretical threshold n is not claimed to have been run. Prior modular and elementary heterogeneous proofs remain valid but no longer establish the strongest asymptotic order. The open frontier is the sharp extremal leading constant and faster constructive algorithms.
