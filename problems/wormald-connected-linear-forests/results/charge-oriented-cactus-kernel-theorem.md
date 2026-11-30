# Cactus and bounded-charge kernels with short chains touching bare components (Agent 12)

**Status:** candidate partial theorem, 2026-11-30. Independent review and novelty assessment pending.

## Statement

Use the sixteen-family block induction and notation of [the long-kernel theorem](four-edge-long-kernel-theorem.md). Each bare component may be an arbitrary cactus, a [bare block tree with arbitrary cycles and noncycle blocks of order at most five](bounded-charge-bare-block-tree-agent12.md), or any connected simple subcubic bare graph on at most eleven vertices, by the [exact 33,876-type interface certificate](bounded-charge-small-bare-components-agent12.md). More generally, it may be any connected simple subcubic bare graph with a missing incidence that admits a local weight-two-fragment coloring of relative charge in [-1,1]^3 (coordinates w,d1,d2). The specified-incidence color can always be achieved by global color reversal; no sign-symmetric charge type is needed for this theorem.

Ordinary nonbare chains may be any mixture of the following classes:

* strong chains, of weighted score at least eight;
* one-sided weak chains, of weighted score at least five, with an orientation chosen on each;
* two-sided weak chains, of unweighted score at least four.

Designate at least B ordinary strong chains of weighted score at least ten as buffers. For each bare component C, let its weak charge load be the number of one-sided weak chains oriented out of C plus the number of ends of two-sided weak chains incident to C. Count a one-sided loop once and a two-sided loop twice. Suppose the maximum load is D, independent of graph order. Write L=3+4D. It suffices that

    B_root = floor(3*L/2)
    B_nonroot = floor(3*L/2) + 4.

Both parent chains have weighted score at least eight. The conclusions are the same four-edge isomorphic decomposition at a residue-zero root and F0/F4 at nonroot, with arbitrary mixtures of previously admitted block alternatives.

In particular, for only one-sided weak chains it suffices to orient their contracted multigraph (bare components contracted to vertices) with maximum outdegree D. Arbitrary degrees are allowed. Every pseudoforest permits D=1, and every union of D pseudoforests permits the stated bound. This requires only 10 root/14 nonroot buffers when D=1, and 16/20 at D=2. Weak chains may join two nontrivial bare cacti or lie within one; the number of weak chains, bare cycles, and vertices is unbounded. The earlier cactus theorem has the better no-fixed-buffer conclusion when every chain is strong.

## 1. Exact arbitrary-color interfaces

For a path word with both end fragments of weight two, normalize the first end red. Write its closed vector as v2+sigma(c)v2+e, where e=t*w+b*d1+g*d2, c is the other end color, and sigma is +1 for red, -1 for blue. Every path word has even interior order residue r in {0,2}. The following are exact attainable-state assertions:

1. **One-sided (weighted score five):** there exists an e with |t|<=2, |b|,|g|<=1, t odd exactly when r=0, that works for BOTH choices of c. Thus e depends only on the chosen word and the first end color, not on the other color. Reversing the word permits either endpoint to be designated first.
2. **Two-sided (unweighted score four):** for EACH c there exists an e_c with the same coordinate bounds and parity. It need not coincide for the two choices of c.
3. **Full buffer (weighted score ten):** for each c and K in {0,+/-d1,+/-d2,+/-d3}, the relative charge t*w+K is attainable with either t=+1,-1 at r=0. At r=2 it is attainable with t=0, and when K=0 with all t=-2,0,2. Here d3=d2-d1. Unlike the score-eight arbitrary-color disjunctive correction, the scalar sign is independent of the correction at residue zero.

4. **Parent (weighted score eight):** first fragment weight F in {1,2,3}, second fragment weight two, either color independently. With first color red the closed vector is v_F+sigma(c)*v2+t*w, where v_F=U-e_(F+1), U=(0,2,0,-1). For residue zero at least one t in {-1,1} is available for each second color; for residue two t=0. The sign of t need not be prescribed. This removes the previously necessary mixed-color condition at the skew parent fragment.

Proof: the existing path state is (last color, first completed run weight, active run weight, d2,d3,d4,d5), with first completed weight F and transitions exactly as in the original long-kernel certificate. The coordinate bound is 4 for weak and parent targets, 5 for full buffers. For parent targets, require a state for either admissible t for each second color; the first fragment is held at the specified F. For one-sided targets, the terminal predicate requires at least one pair of states having identical e and differing last color. For two-sided targets it requires a state from each of the two groups. For full buffer targets it requires every specified state. All are monotone in available states. The [exporter](../im-results/block4-certificate/long-kernel/arbitrary_color_export.py) computes every reachable trimmed state and these target groups (conjunction of disjunctions of finite subsets); the [checker](../im-results/block4-certificate/long-kernel/arbitrary_color_check.cpp) computes inclusion-minimal representatives by capped score and residue. It explicitly verifies seed coverage, terminal targets and every one-letter closure of the final antichains. Hence the assertions hold for arbitrary finite words, not only words of bounded length.

From the block4-certificate directory, with assertions enabled:

    g++ -O3 -std=c++17 long-kernel/arbitrary_color_check.cpp -o /tmp/arbitrary-color-check
    python3 long-kernel/arbitrary_color_export.py one-sided 4 | /tmp/arbitrary-color-check 5 1
    python3 long-kernel/arbitrary_color_export.py weak 4 | /tmp/arbitrary-color-check 4 0
    python3 long-kernel/arbitrary_color_export.py buffer 5 | /tmp/arbitrary-color-check 10 1
    for f in 1 3; do python3 long-kernel/arbitrary_color_export.py parent 4 "$f" | /tmp/arbitrary-color-check 8 1; done

Observed exact saturation results (states / processed / nodes / terminal sets by residue / final checks):
* One-sided: 1058 / 22686 / 25558 / 6798,6498 / 362576.
* Two-sided: 1058 / 10417 / 11123 / 3044,3437 / 166656.
* Full buffer: 1913 / 125957 / 160675 / 262,226 / 1954336.
* Parent F=1: 1033 / 35895 / 44557 / 510,514 / 559072.
* Parent F=3: 1178 / 29981 / 37726 / 314,356 / 472816.
* Parent F=2 follows from the prior score-eight arbitrary-color interface (K=0).

The full buffer threshold nine fails in the trimmed automaton, as does the one-sided unweighted-four target. These failures do not imply graph-level impossibility. They explain the separate sufficient thresholds.

## 2. Linearization of weak charges

Each bare cactus admits the required local coloring by [the cactus interface theorem](cactus-bare-component-theorem.md), and every connected bare component of order at most eleven by the [small-component certificate](bounded-charge-small-bare-components-agent12.md). Fix one reference local coloring in each component, with local charge bounded coordinatewise by 1. Independently complement that coloring by a sign eps_C in {-1,+1}. Every dangling incidence color is then its reference sign times eps_C. This does not change any fragment weight or path order.

Orient each one-sided weak chain in the direction in which its charge is to be assigned; choose an e before choosing any component signs. Its relative charge is x*e where x is the sign of its first incidence. It can therefore be incorporated into the coefficient vector of that first incidence's bare component.

For a two-sided weak chain, choose a witness e_+ for normalized equal end colors and e_- for opposite colors. For actual end signs x,y its charge is

    e(x,y) = alpha*x + beta*y,
    alpha=(e_+ + e_-)/2, beta=(e_+ - e_-)/2.

This identity follows by inspecting x=+1 and y=+/-1 and applying global color reversal. Each coordinate of either half-sum is bounded by the same coordinate bound (2,1,1), even though half-integral coefficients are allowed. Assign the two terms to their respective bare components. Loops obey exactly the same identity.

Including the local bare charges, the sum of all nonbuffer, nonscalar relative charges is now

    sum_C eps_C V_C,

with |V_C| coordinatewise at most (1+2D,1+D,1+D), so its l1 norm is at most L. Strong-chain baseline cancellation is the same as in the long-kernel theorem. No restrictions on colors of weak endpoints are introduced: the chosen witnesses exist for each pair. The sums for actual integral signs are integral vectors even when individual coefficients are half-integral.

## 3. Bounded signing and nonroot ports

For any finite collection of these three-dimensional V_C, the polytope {z in [-1,1]^C : sum z_C V_C=0} contains 0. At an extreme point at most three coordinates are fractional: otherwise a nonzero linear dependence among their columns gives a two-sided perturbation. Round those coordinates independently to signs with expectation equal to z_C. A sharper elementary estimate replaces the earlier variance bound. For a row with coefficient bound a, the expected absolute centered error is convex separately in each of at most three coefficients, so its maximum is attained at coefficients +/-a. Reverse individual signs if needed and divide by 2a (the case a=0 is trivial); the result is the mean absolute deviation of a sum of at most three independent Bernoulli variables. Pad with deterministic variables to three. For fixed mean mu, averaging two unequal success probabilities preserves their sum and cannot decrease E|S-mu|: conditional on the remaining variable, the coefficient of their product is the nonnegative second difference of the convex function |x-mu|. A maximizer with minimal sum of squared probabilities must therefore have all probabilities equal to p=mu/3. For Bin(3,p), the mean absolute deviation is 6p(1-p)^3 when p<=1/3, at most 81/128, and 12p^2(1-p)^2 when 1/3<=p<=2/3, at most 3/4; the last third follows by symmetry. Hence the expected absolute row error is at most 3a/2. Summing and taking one outcome gives l1 norm at most 3L/2. The actual integral charge consequently has norm at most floor(3L/2).

The signing lemma now applies at both root and nonroot without a prescribed component sign. For each desired nonroot profile, choose the root-end fragment weights and colors as in the long-kernel proof (including skew weight F=1 or 3 for the red root fragment). Once the component signs are fixed, realize each of the two parent chains by the arbitrary-color parent interface. Their scalar contributions have absolute sum at most two, and are included in the signed residual before the buffers are chosen. Both parent root-side baseline contributions and branch-port baseline cancellation are unchanged. The required relative target is 0 at root, and Z*w+delta at nonroot as in the old proof, where Z=1 at piece order 1 mod4 and Z=0 at order 3 mod4; delta=0 for mixed or d1 at order 1 singleton, and 0,d2,d3 at order 3 singleton. Thus the target has l1 norm at most two. The nonroot distance is at most floor(3*L/2)+2+2, without the previous L penalty for a frozen component.

After signing, the residual distance to the chosen target is at most B_root or B_nonroot as stated.

## 4. Correcting the residual

Write the needed integral residual as T*w+B1*d1+B2*d2. Use a distinct designated buffer for each unit of |B1|+|B2|, with correction +/-d1 or +/-d2. The arbitrary-color full buffer preserves all local endpoint colors and weights. Corrected buffers still offer independently either scalar sign at residue zero and zero at residue two. Every uncorrected buffer offers +/-1 or -2,0,2 respectively. Thus the attainable total scalar interval has step two and radius at least the number of uncorrected buffers; all nonbuffer ordinary strong chains can also contribute their ordinary scalar choices (the parent chain contributions have already been included). Since |T|+|B1|+|B2| is at most the buffer count, the required scalar lies in that interval.

For parity, the w-coordinate of each local bare charge is congruent to its bare edge count (closed signed path count parity, as in the long-kernel theorem). Every weak or strong chain has odd relative scalar exactly at interior residue zero. Counting branch vertices and chain interior orders, as in the long-kernel theorem, gives the required parity 0 at the root and Z at the nonroot. Hence T has the required step-two parity. This uses all actual chains, including the split parent chains at nonroot. Corrections d1,d2 preserve the scalar parity.

All paths formed in local pieces are within the weight-five limit and end fragments are disjoint before gluing. The signed count equality at root, or the prescribed rooted profile at nonroot, follows. The existing sixteen-family induction and complementary root closure finish the claimed four-edge decomposition.

The theorem enlarges the mixed bare/weak class by allowing qualifying weak chains at arbitrary cactus incidences, with bounded charge load instead of a restriction to isolated bare vertices. It neither claims all arbitrary short chains at degree-three bare components nor resolves the full connected conjecture.
