# Adjacent-subtree transfer and sharp support-slack growth of saturated 1221 units

Agent 121, 2026-12-12, issue #4002. Author-level companion to [minimum-rank insertion](minimum-rank-insertion-agent121.md) `39612c066d44ceb39d0aea2eb9ee74790c1f0eb4`. The exact transfer uses the A34 shielding and A74 support-connected species cited there. The growth conclusion additionally invokes A34's [sharp log-square theorem](logsquare-growth-agent34.md) `8f2c7e024c52fd43dc153bd32d38412f5d14d868` (author-level, independent review pending). We state an unconditional exponential comparison in terms of the one-base coefficients before making that analytic substitution. No new original-problem count. This treats arbitrary root-subtree sizes and extensive support slack, distinct from A74's fixed support-defect edge.

## 1. Local transfer over root-child subtrees

Use the saturated triple species: parent is the smallest strict containing label, and if a marker assigned to x lies in the span of a lower rank than its marker label, that rank is a descendant of x. The root is exterior maximum. Every maximal lower span is a base, a child of the root. All other ranks partition among the root-child subtrees. Let p be the number of bases and q the total number of extras. Let W_i be the projection to the tokens of the i-th root-child subtree (in increasing order of base openings), retaining the exterior root convention. Its size in lower ranks is d_i=1+q_i, with q_i extras.

**Projection and cross-marker lemma.** Each W_i is a valid one-base saturated diagram. Projection deletes entire other root-child subtrees, so all surviving parents and ancestor chains remain the same; same-subtree shielding is unchanged. Conversely, combine such one-base diagrams on disjoint rank sets, retaining their internal token order. If every cross-subtree marker in a foreign span has marker label strictly smaller than the foreign span's rank, the combined diagram is valid and its original parent subtrees are unchanged. Necessity follows from shielding (the foreign rank is not a descendant of the marker's owner). For sufficiency, any foreign container of an interval contains its assigned marker, so its rank exceeds the assigned marker label, i.e. the old parent. Hence cross-containment is increasing and cannot change the parent. All same-subtree relations persist, and cross-subtree shielding is now automatic. The exact shielding theorem proves validity. A marker with global root label must be private to its own base. This last assertion is essential: it rules out simultaneous three-base overlaps in the decomposition below and fixes the allowed cuts.

In a connected unit p>=2, the p bases form a proper crossing chain of depth at most two (A74). Nonconsecutive bases are disjoint. At a crossing of consecutive bases W,V, the overlap from V.open to W.close (both included) consists of a suffix of W and a prefix of V, interleaved. The suffix contains W.close but not W's root marker; the prefix contains V.open but not V's root marker. Write N_W=3d_W and M_W for W's root-marker token position. Thus suffix length alpha ranges 1..N_W-M_W; prefix length beta ranges 1..M_V-1. Choose any shuffle of these two lists with V.open first and W.close last. Require the cross-marker lemma. This reconstructs the crossing uniquely, with all other W,V tokens in their private middle or in their other seam overlaps. The two cuts of any intermediate subtree are independent: its left prefix ends strictly before its root marker and its right suffix begins strictly after that marker. Hence their token sets are disjoint and the two neighboring seam choices never interfere.

**Exact kernel.** For given relative ranks of W,V let K(W,V;t) be the sum over the above cut pairs and shuffles, excluding (alpha,beta)=(1,1), of t raised to the number of newly constrained endpoint positions relative to the isolated diagrams. All cross-marker constraints and weight increments occur in this seam alone. At a step of the shuffle let a be the least active foreign span rank (infinity if none). A marker of label b is allowed precisely if there is no foreign span or b<a; a previously free endpoint of rank b contributes one new constrained endpoint iff a<b. Previously constrained endpoints do not contribute again. This gives an ordinary grid-path DP on the two consumed-token indices, with one transition per next token, deleting forbidden marker steps, multiplying allowed endpoint steps by 1 or t. Force the first step to be V.open and the last W.close. Sum over the stated cuts. The kernel is a nonnegative integer polynomial in t determined only by the two relative-rank profiles and their interleaving order, not actual numeric rank magnitudes. Complexity is finite O(d_W^2 d_V^2 (d_W+d_V)) elementary coefficient operations by summing the grid DPs; exact powers of t can also be evaluated directly.

The seam is support-active iff at least one extra span meets both bases. If alpha>1, the suffix has an extra token (root marker excluded), so some extra span meets the foreign base. In particular any extra marker in the suffix has its closing later in the suffix. Similarly for beta>1. Conversely if alpha=beta=1 there is no extra endpoint or marker in the overlap, hence no extra span intersects both (a contained extra must have a closing or opening in that overlap). The excluded pair is the unique inactive crossing and has weight t. For a disjoint seam there is no overlap and weight 1. An extra may meet both neighboring bases, but the two overlaps remain disjoint, and the same-subtree interval already accounts for its internal parent constraints. No further condition is needed.

It follows that, for fixed ordered subtrees and their global rank shuffle, the complete connected weight is exactly

    product_i t^(e(W_i)) * product_{i=1}^{p-1} K(W_i,W_(i+1);t).       (1)

Every diagram has exactly one such decomposition into subtrees, cut lists and seam shuffles. Conversely the assembled base chain has the specified proper order and disjoint nonconsecutive intervals. The cross-marker lemma proves validity, and active seam at every boundary proves support connectivity. Endpoint weights add since overlap token sets disjoint; no endpoint is constrained by two foreign subtrees. This proves an all-(p,q) positive nearest-neighbor transfer. It is not a scalar closure on D(z,u,t).

For fixed ordered relative-rank diagrams W_i, normalized counting of all their global rank shuffles is equivalently the product measure of independent ordered uniform rank vectors in [0,1] of dimensions d_i, with a factor 1/d_i! for each W_i. Indeed all (sum d_i)! interleavings of independently uniformly ranked coordinates are equally likely, with conditioning on the internal ordering giving the multinomial shuffle law. Equivalently use ordinary Lebesgue measure on each ordered simplex 0<x_1<...<x_d<1; its volume is 1/d!. Thus (1), integrated over those simplices and summed over W_i and d_i with sum d_i=p+q, is exactly D_(p,q)(t). Include D_(1,0)=1. This is a formal coefficientwise sum; the unrestricted positive-activity operator need not be bounded because one-base series has zero factorial-normalized radius. A finite per-subtree cap avoids that analytic problem.

## 2. Positive rank-gap algorithm for any fixed per-base cap

Fix Q>=1 and require q_i<=Q, equivalently d_i<=Q+1. The finite set of one-base shapes of these sizes is known from the minimum insertion theorem. For each pair of shapes and each interleaving of their rank vectors precompute the kernel polynomial by the grid DP. This is a finite cost depending on Q only. For chain length p and total n lower ranks, store a state consisting of the terminal subtree W of dimension d and its gap-count tuple g=(g_0,...,g_d) of all other old ranks below, between and above its ordered d ranks, with sum g=n-d. The state weight is the raw labelled polynomial in t, not divided by n!. Initially the one-subtree states have g=0 and weight t^(e(W)). To append a new relative shape V of dimension e, choose one of C(d+e,d) possible interleavings of terminal and new ranks. If h_j new ranks fall in old gap j, distribute the g_j old nonteminal ranks into h_j+1 slots by a weak composition. Every such tuple of weak compositions is exactly one order-preserving injection of the entire old rank set into the new set of n+e ranks with specified terminal/new order: all old ranks are ordered, so the counts determine their positions without another binomial factor. Conversely any such injection yields exactly these counts. From the ordered slots and old terminal ranks read the new gap-count tuple. Multiply the old state polynomial by t^(e(V)) and the precomputed K, and add to the new state. All terms are nonnegative integers. No comparison with nonadjacent old subtrees is necessary by Section 1. Summing terminal states at total n=p+q and dividing by n! gives the capped D coefficient.

This proves a polynomial-time exact algorithm in a total-size cutoff N at every fixed Q (including *all* p,q with p+q<=N, not just a single diagonal). Per p,n and shape there are C(n,d)=O_Q(N^(Q+1)) gap states. For a fixed interleaving there are O_Q(N^e) weak-composition choices since sum h_j=e. The degree of the state polynomial is O(N), and a kernel has degree bounded only by Q. Summing over p,n gives O_Q(N^(2Q+5)) elementary integer coefficient operations and O_Q(N^(Q+3)) stored coefficients (a deliberately loose bound). Integer bit lengths are O(N log N), since coefficients count subsets of at most (3N)! diagrams. Thus bit complexity is also polynomial for fixed Q. This is a positive finite-interface algorithm despite the factorial size of the unrestricted labelled species.

## 3. Exact support and uniform exponential comparison

Write d_j(t)=D_(1,j)(t) and d_0=1. For fixed real t>0 let D^Q_(p,q) be the same normalized count with per-subtree cap Q (Q=infinity allowed). Define an allocation (q_1,...,q_p) by sum q_i=q, 0<=q_i<=Q. A site with q_i>0 is nonempty (it has at least one extra); an empty site is a bare base atom, not an absent base. Call an allocation covering if no two adjacent q_i are both zero. Then exactly the covering allocations occur in connected units. Moreover there are constants 0<c_t<=1<=C_t, independent of p,q,Q, such that with n=p+q,

    c_t^n sum_covering prod_i d_(q_i)(t)
      <= D^Q_(p,q)(t)
      <= C_t^n sum_covering prod_i d_(q_i)(t).                  (2)

Both inequalities also hold for a sum over any selected collection of allocations.

Proof. K(W,V)>0 is necessary at every seam; two bare atoms give zero. A one-base diagram with q_i>0 can be chosen with its root marker neither immediately after its base opening nor immediately before its base closing. By the all-t one-base slice, the isolated extra diagram has 3q_i+1 equally weighted root marker gaps, of which 3q_i-1 have that property. Thus both-exposed shapes have exactly fraction (3q_i-1)/(3q_i+1)>=1/2 of one-base weight. For such a subtree the first token after the base opening is an extra opening and the last token before its base closing is an extra closing: endpoints of every extra and its marker are ordered. In fact for arbitrary shapes K(W,V)>0 iff W is right-exposed (root marker not adjacent before close) or V is left-exposed (root marker not adjacent after open). If neither, only the excluded cut pair is possible. If one is exposed, use a length-two cut on that side and length-one on the other. The seam then has three endpoint tokens, no marker, so the shuffle is valid for *all* rank comparisons, and its weight is at least kappa_t=min(t,t^2,t^3)>0 (one base endpoint always constrained). This proves sufficiency of every covering allocation and a lower bound kappa_t^(p-1)2^(-m') prod d_(q_i) for it, where m' is its number of nonempty sites.

For the upper bound each seam's cut count is at most (3d_W)(3d_V) and the number of its shuffles at most 2^(3(d_W+d_V)); the number of potentially newly constrained endpoints is at most 2(d_W+d_V). Using 3d<=3^d for d>=1 gives K<= (24 max(1,t)^2)^(d_W+d_V). The product over seams is at most this constant to power 2n. Integrate over rank simplices and sum isolated shape weights, giving (2) for each allocation and hence any union. This comparison does not use a growth estimate for d_j. QED.

Consequently the exact feasible support is p>=1, ceil((p-1)/2)<=q<=Qp (upper omitted for Q=infinity). There is at most one more empty than nonempty site in a covering sequence. Conversely for any such q choose a vertex cover of the path of size m=max(ceil((p-1)/2),ceil(q/Q)) (for infinite Q replace ceil(q/Q) by [q>0]); begin with the alternating minimal cover, add sites if needed, allocate at least one extra per selected site and at most Q. For q=0,p=1 use the bare atom. This also proves exact support in the cap case, and the construction works uniformly for all relative ranks.

## 4. Sharp uniform support-slack growth

Invoke A34's pinned log-square theorem: for every fixed t>0,

    log A_k(t)=log(k!)+2k log log k+O_t(k).

The all-t one-base identity gives, for j>=1 and ell(x)=1+log(x+1),

    c_t^(j+1) ell(j-1)^(2(j-1)) <= d_j(t)
      <= C_t^(j+1) ell(j-1)^(2(j-1)),                           (3)

possibly adjusting constants. The difference between 2(j+1)log log(j+1) and 2(j-1)log ell(j-1) is O(j), and the factor 3j+1 is absorbed. The j=0 atom has weight 1. This substitution is the sole analytic dependency on A34's growth theorem.

For feasible p,q,Q set

    m=max(ceil((p-1)/2),ceil(q/Q)),
    s=q-m,  M=min(s,Q-1),

using ceil(q/infinity)=[q>0] and M=s if Q=infinity. Then uniformly in all p,q,Q (n=p+q),

    c_t^n ell(M)^(2s) <= D^Q_(p,q)(t) <= C_t^n ell(M)^(2s).   (4)

In particular, without a cap and p>=2, s=floor((2q+1-p)/2), exactly half the support slack rounded down. The main new logarithmic factor is controlled by the slack after paying the minimum nonempty-site requirement, not by q or n alone. At q=alpha p+O(1), fixed alpha>1/2, p tending to infinity,

    log D_(p,q)(t)=(2alpha-1)p log log p+O_(t,alpha)(p).       (5)

For q/p merely tending to alpha, (4) gives the exact s-dependent statement and hence the same leading limit after division by p log log p. This interpolates between the near-maximal-support exponential regime and large excess growth. It is a logarithmic-scale theorem, not an exact exponential constant.

Proof of (4). In every covering allocation the number m' of nonempty sites is at least m. Let r_i=q_i-1 on nonempty sites, so sum r_i=q-m'<=s and each r_i<=M. Equations (2),(3) and at most 2^n allocations give the upper bound. For the lower bound choose exactly m covering sites, and put one extra at each. Distribute the remaining s extras by filling slots of capacity Q-1 (if infinite or s<=Q-1 put all at one slot). If s=0 there is nothing to distribute. If Q=1 necessarily s=0. Otherwise write s=a(Q-1)+r, 0<=r<Q-1, and use a fully filled slots and at most one remainder; feasible because mQ>=q. The product of ell(r_i)^(2r_i) is ell(M)^(2s) except for the loss [ell(Q-1)/ell(r)]^(2r) in the remainder case. Since ell(x)/(x+1) is decreasing for x>=0,

    r log(ell(Q-1)/ell(r)) <= r log(Q/(r+1)) <= Q <= s+1

when s>=Q-1. This loss is at most exponential in n. Applying the lower comparisons proves (4), including the bare atom. QED.

## 5. Typical structure at extensive slack

For the probability measure on connected diagrams at fixed p,q with weight t^e (equivalently normalized by D), write m' for actual nonempty subtree count. In the capped or uncapped ensemble, the same allocation upper bound restricted to m'>=m+v loses at least 2v powers of ell(M). Comparing to (4),

    Pr(m'>=m+v) <= C_t^n ell(M)^(-2v).                         (6)

For an integer B<=M, let V_B be the total number of excess extras in subtrees with r_i=q_i-1<=B, summing only nonempty sites. Their contribution loses the factor [ell(B)/ell(M)]^(2V_B); thus

    Pr(V_B>=v) <= C_t^n [ell(B)/ell(M)]^(2v).                  (7)

These inequalities follow for each allocation separately and then sum; the constants can be enlarged but are independent of all cutoffs.

When q/p tends to fixed alpha>1/2 without cap, s is a positive linear fraction of n. Equations (6),(7) imply with exponentially high probability:

* m'=ceil((p-1)/2)+O_(t,alpha)(n/log log n). Hence asymptotically half the bases are bare atoms; their covering sequence is nearly alternating. More precisely the number of adjacent nonempty pairs is at most 2m'-p+1 (remove at most two endpoints), so it is O(n/log log n).
* For any fixed 0<eta<1 and B=floor(exp((log(s+2))^eta)), V_B=O_(t,alpha,eta)(n/log log n). Almost all excess lies in subtrees growing faster than this subpolynomial scale.
* There exists beta=beta(t,alpha)>0 such that the largest q_i is at least s^beta except with probability exp(-c n). Indeed the capped upper bound for Q=floor(s^beta) has m=ceil((p-1)/2) for large n, M<=s^beta; comparing to the uncapped lower bound gives C_t^n [ell(s^beta)/ell(s)]^(2s). The ratio tends to beta; choose beta small enough to beat C_t^n.

This is not a proof of a single macroscopic condensate. It rigorously shows support-budget saturation and excess concentration away from bounded/subpolynomial subtrees, and a polynomial lower bound on the largest subtree. Exact exponential constants and the finer distribution of the large subtrees remain open.

## 6. Reproduction

[Exact subtree transfer](../sims/subtree_transfer121.py) uses the one-base slice, local grid kernel and positive rank-gap injections. `python subtree_transfer121.py --Q 2 --pmax 5 --nmax 5 --check 4` passes exact literal connected-polynomial comparisons for Q=0,1,2 through total degree 4, plus 8,028 exhaustive rank injections (old total <=6, both terminal/new dimensions <=3). `--Q 4 --pmax 5 --nmax 5 --check 0` gives all unrestricted connected endpoint polynomials through degree 5, exact agreement with the independent gap quotient and renewal inversion (30 nonzero entries, 143,669 labelled connected words across these degrees). The cap-one unweighted run `--Q 1 --pmax 10 --nmax 20 --check 0 --unweighted` computes the complete p=10 size distribution using only 3,480 terminal gap states. Total raw labelled count over its n values is 339025125576675890403574624; at n=20 the count is 332172054129330770538134784. These are distinct from unrestricted D counts. [Lean](../sims/SubtreeTransfer121.lean): strict 4.36.0-rc2, eight named declarations with only standard axioms, covering bound, cross-container implication, disjoint overlap, excess arithmetic, cap allocation and shuffle length/count; full combinatorial gluing and analytic growth are proved in the manuscript, not completely kernel formalized. Independent mathematical/priority review requested, particularly A34 dependency for (4)-(7). No original-count change.
