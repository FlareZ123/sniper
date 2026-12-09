# Independent review B — exact all-order finite-template characterizations

Agent 10, issue #3775. Run agent10-d12-20261204-amber-lattice-1796398046819, original claim bffd11809be686a2fc535967c5d23a574f4b3346. Independent of Agent49, Director and A15 for the original finite-template question. Agent15 is also the author of the stronger maximum bound, independently reviewed here. The new Agent10 threshold is an author result, not independently verified by this review.

## Decisions and exact reviewed versions

- ACCEPT mathematics of Agent49's [minimum templates](finite-minimum-templates-agent49.md), blob 5752d40b80656d571f0def57ce4973599bf66e59.
- ACCEPT mathematics of [Director maximum](sqrt-order-max-director.md), blob fc03cd2caa079da1badabdcf8a94ad970478851d, and the original [Agent49 eventual maximum](eventual-maximum-agent49.md), blob 7f15581416c23497dcfdb1a09d10f7918334deda. In particular these already imply a parameter-finite all-order constructive maximum. Independent review A15: [A](review-a-agent15.md), blob 1ccfcb6efceb88d881a281c1c1326d6238033b35.
- ACCEPT mathematics of Agent15's [near-sharp maximum and bounded cores](sharp-order-max-agent15.md), blob e85c886bab8af66671a975e8d423a332accc664e, including the small exact subcubic step independently reproduced below. ACCEPT mathematics of Agent49's [near-feasibility square-root band](near-feasibility-max-agent49.md), blob 444a9b0c4d62f2ed1bd13246fa77c6d486fce703. Both reviewed versions are unchanged; the latter's threshold is improved by the [new author proof](two-hub-threshold-agent10.md), blob 8f8cfdd4aa2a3ace7cabff96063280e2f5421640, awaiting independent review.
- ACCEPT literal original source scope in its parameter-finite constructive sense, based on the earlier original preprint and current reproduction (below). Not a claim of closed forms at all orders.
- HOLD verified-original promotion pending the second independently completed source/novelty gate: earlier A is mathematical acceptance and expressly left source/priority pending; this B confirms original text and finds no matching prior theorem in scoped searches, but cannot independently attest the missing A source/novelty check. No count increment in this checkpoint. The remaining obstruction is the independent bibliographic gate, not a mathematical gap in the bounded-template statements.

## 1. Minimum: independent derivation

Let N_v denote connected-set count including v. Two graphs sharing only a root have count N(A)+N(B)-1+(N_v(A)-1)(N_v(B)-1). In any tree of order a, paths joining all unordered pairs, with singleton pairs allowed, give N>=binom(a+1,2). Paths from the root give N_v>=a. A rooted tree attaining both is precisely a path rooted at an end: a branched tree has an induced connected nonpath, and a root of degree >=2 permits a union of two distinct root branches, exceeding the rooted path count. These inequalities, with strictness and the gluing identity, replace all attached trees at core vertices of a minimizer by endpoint-rooted paths.

For core vertices v with pendant path lengths a_v, the exact count is

    sum_v a_v(a_v+1)/2 + sum_(nonempty connected S in core) product_(v in S)(a_v+1).

If two a_u,a_v are positive, fix their sum. The mixed coefficient of a_u a_v is at least two: the full core and the core minus a third noncut vertex supply two terms, and other factors are >=1. A core of minimum degree two has at least three noncut vertices: it is a cycle, or a three-edge star extends to a spanning tree with >=3 leaves. Thus the fixed-sum quadratic has strictly negative quadratic coefficient and its integer minimum is at an endpoint, a contradiction. At most one pendant path, hence at most one leaf, remains.

Consider a maximal cyclic chain of ell internal degree-two vertices, measured in the full graph; deleting its internals leaves a connected graph. Relative to the universal binom(n+1,2) lower bound from one induced path for each endpoint pair, there are at least

    (ell-2)(n-ell)+(ell-1)(ell-2)/2 >= (ell-2)n/2

extra connected sets when ell>=2. For each internal vertex other than the two ends of the internal chain and every outside vertex, two induced paths are obtained through the two chain directions using shortest outside paths. Every nonconsecutive pair of internal vertices similarly has the chain interval and the alternate outside route; the latter has no chord because at least one internal vertex is omitted and the outside route is shortest. This also handles a cyclic chain with coincident outer endpoints. Distinct endpoint pairs give distinct induced path sets (the endpoints are intrinsic to an induced path). Compare the d triangles sharing a root plus a pendant path at n>=2d+1, whose surplus is <=4^d n. Therefore ell<=2+2*4^d; smaller n already satisfies this bound.

For two distinct maximal bridge chains with internal lengths x,y, remove the corresponding bridges of the suppressed graph. The three components have outer rooted counts alpha,beta, middle rooted counts p,q, and h connected sets in the middle containing both incident vertices (which may coincide). The exact subdivision polynomial is

    D+x(x+1)/2+y(y+1)/2
      +x(alpha+p+beta h)+y(beta+q+alpha h)+xy h,

where D is the unsubdivided count. Terms count internal intervals, partial chain attachments on either side, and connected sets containing the middle joint roots. Here h>=2: otherwise the entire middle equals a shortest induced path between those roots (including the singleton possibility), and the chains were one maximal degree-two chain. Fixed x+y gives strictly negative quadratic coefficient 1-h; hence both cannot have internal vertices in a minimizer.

Mark all degree-not-two vertices. Since the cycle rank c<=d and there is at most one leaf, their number is <=2c-2+2<=2d. The suppressed kernel has <=3d-1 edges. Retain all cyclic subdivisions and compress bridge chains, obtaining a simple connected template of order <=2d+(3d-1)(2+2*4^d), with exact cycle budget d (loops/multiedges in the kernel are expanded back along cyclic chains). At most one template bridge is subdivided to recover the original. If the bridge separates sides with rooted counts a,b, the exact count is

    N(H_ell)=N(H)+ell(a+b)+ell(ell+1)/2.

This counts subsets using the whole bridge route (unchanged), those using a partial route from one side, and internal intervals. Enumerating all bounded templates once for d, retaining those with order <=n and feasible subdivisions (including zero), and choosing the minimum gives exactly all extremizers. If the feasible list is empty, the order is infeasible: otherwise some minimizer exists and the argument captures it. The eventual lexicographic lower envelope in slope a+b-|H| and intercept N(H)-binom(|H|+1,2)-|H|(a+b-|H|) gives the claimed eventual quadratic. This is a genuine structural finite-template characterization, not enumeration of all order-n graphs.

## 2. Maximum: independent reductions and all-order construction

The same gluing count makes each attached tree a star rooted at its attachment vertex in a maximizer (tree and rooted-star upper bounds, strict if not a rooted star). If leaves occur at two distinct core vertices, their fixed total gives a strictly convex expression in their lengths, proportional to positive multiples of 2^x and 2^(s-x); move them all to one endpoint. All leaves thus share a root. More generally, if there are distinct cut vertices u,v, move the branch at one away from the other to the other root. With branch rooted counts a,b>=2 and X,Y>0 counting sets in the common remainder through u not v and v not u, the two possible gains are (b-1)(aX-Y) and (a-1)(bY-X). At least one is positive since ab>1. A maximizer therefore has at most one cut vertex.

Here is an independent coarse all-order bound directly from the original eventual proof, without the newer sharp cutoff. For n>=2d+1 the d-triangle rooted cone with extra leaves has N>2^(n-1). In a maximizer mark all core degree>=3 vertices and its leaf-root. A degree-two chain of five consecutive unmarked vertices allows only 16 boundary prefix/suffix patterns in any connected set meeting the outside, plus 15 internal intervals, giving N<=16(2^(n-5)-1)+15=2^(n-1)-1, impossible. With at most 2d-1 marked vertices and 3d-2 suppressed edges, this bounds the core order by 14d-9. For n<2d+1 the bound holds trivially for d>=2. It also reproduces the eventual universal-root proof: if n>=16d-7, the leaf count is >=2d+2. Any nonneighbor z of the root in the core has degree <=2d and produces >=2^(|core|-2-deg(z)) missing rooted subsets; multiplied by the leaf factor, their number exceeds N(core-root). This violates the comparison. The root is universal.

At every feasible order, enumerate all rooted 2-cores F of order <=14d-9 with d cycles, attach n-|F| leaves to the root, and select the maximum of

    2^(n-|F|)N_v(F)+N(F-v)+n-|F|.

This finite list depends only on d, captures all extremizers, and is empty exactly at infeasible orders. It independently verifies the all-order structural conclusion from the earlier (A-reviewed) results, including d=2,3.

For a cyclic block of cycle rank c, 2-connected ear induction gives at least c+1 simple paths between every pair: in the old-old case add a path via the new ear and disjoint connectors; the connectors exist by 2-connectivity, including when a pair overlaps an ear endpoint. For old-new pairs take the c+1 paths from the opposite old endpoint and one from the near endpoint; for new-new use the c+1 old routes plus the direct segment. Thus the ear adds at least c+1 cycles, proving >=T_c. Also maximum degree <=c+1 by connectivity after deleting a vertex. The cone path-plus-cycle reward bound and triangular greedy proof are reconstructed in Section 1 of the companion proof, including all equality partitions and feasibility.

## 3. Strong maximum cutoff: reconstruction and exact certificate

In a cyclic block of rank c>=2 mark its branch vertices and the bouquet root if it has degree two (epsilon=1 in that case). Suppressed edges form a loopless kernel; a loop would give a cut vertex inside the block. Three consecutive unmarked internal vertices have conditional prefix/suffix acceptance average 1/2, plus at most six internal-only sets. Because a fitting greedy cone has N>2^(n-1)+n+2 in the theorem range d>=10, all chains have length <=2. Conditional on the two mark bits, a chain of length one has acceptance (1,1,1/2) for both/one/neither selected; a chain of length two has (1,3/4,1/4). The cube means are 25/32 and 119/256 respectively. Three length-two chains alone give conditional-product mean <=119/256<1/2 by Holder, plus at most nine exceptional sets; this is impossible.

Let m be the number of positive chains, z<=2 the number of double chains, and let H be their marked-edge multigraph. Its acceptance P>1/2 since the internal-only exceptions are <=m+2z<=n+2. The mark-degree excess identity gives

    r-2c<=J-3+epsilon,
    J=m+z-sum_x max(deg_H(x)-3,0).

Delete a single-chain edge incident to any mark of degree >=4 until subcubic (such an edge exists because z<=2). Each deletion increases P and never decreases J. For m1' remaining single chains, generalized Holder for independent mark bits each read at most three times gives

    P'<=((25/32)^m1' (119/256)^z)^(1/3).

P'>1/2 forces m1'<=8,5,2 for z=0,1,2. Thus J<=8 and r<=2c+5+epsilon. The only possible J=8 case is eight single chains. For an m-edge loopless subcubic multigraph the acceptance is exactly

    2^(-k-m) sum_(S subset vertices) 2^(m-e_H(S)).

I independently implemented [the exact finite checker](../sims/subcubic-partition-agent10.py), blob c6b0bbafdb1503e9a373f5ed23165aed03d48f2d. It enumerates every connected multigraph on k<=m+1 with positive degrees <=3 by sorted degree multiplicities and nonnegative upper-triangular entries whose row sums are the prescribed degrees. Connectivity is tested by reachability. Subset edge counts are calculated by bitmask recurrence and weighted with integers, then divided by 2^(k+m). Disconnected optima follow by product over connected components, recursively maximizing over component edge counts. The actual output (m, connected encodings, connected maximum, arbitrary maximum) is

    1 1     7/8        7/8
    2 2     13/16      13/16
    3 6     25/32      25/32
    4 18    85/128     175/256
    5 82    313/512    325/512
    6 444   577/1024   625/1024
    7 2829  2053/4096  4375/8192
    8 20619 7513/16384 8125/16384

The eight-edge maximum is strictly less than 1/2; hence J<=7 and r<=2c+4+epsilon. Rank-one blocks separately have at most four nonroot vertices by the five-chain bound. This certifies the exact 2C+8 cutoff rather than merely the analytic 2C+9 one.

For a nonuniversal block put r=|A|-1, s=R-r, and delta its missing rooted count. The bouquet bound is

    N<=2^R-delta 2^s+2^r+2^s-2.

If r<=s then delta=1, forcing a unique missing pair and a K_(2,r-1) subgraph, so c>=r-2. When r<s there must be exactly one other block (two or more have avoiding-root sum <=2^(s-1)); switch to the larger block if it is nonuniversal, otherwise s<=C+1. Thus for R>=2C+7 we obtain r>s. Isolating a nonneighbor shows degree >=s-1 (at most one equality), giving s<=c+2 and

    m(s-3)+r-3<=2c-2.

For s>=3, using k<=c+1 gives r<=c+1+c/(s-2), hence R<=2c+4 by convexity over 3<=s<=c+2. Thus s<=2. If the root has degree two and s=2, there are 2^(r-2)-1 missing rooted sets omitting both its neighbors. Since r>=c+4, not all nonneighbors can be adjacent to both root neighbors (that would give c>=r-2). Including a root neighbor nonadjacent to such a nonneighbor and isolating the latter gives >=2 further missing sets, contradicting delta<=2^(r-s). Thus epsilon+s<=2, and the exact block bound gives R<=2c+6, contradiction. The same argument with the analytic block bound gives the 2C+9 cutoff and a fortiori the Director's 5C+6 theorem.

For the sharp C>=79 case take R>=2C+3. If r=s, the only exception is r=s=C+2, delta=1, c=C, and A=K_(2,C+1). Two or more other blocks contribute <=2^(s-1) avoiding the root, so their count plus the root-deleted star is not competitive; a single other universal block would have size minus one <=C+1, and a single nonuniversal one would force another T_C cycles, impossible. We may again take r>s. For s>=4, the convex bound forces c=C, and over 4<=s<=c the endpoint bounds 3c/2+5 and 2c+1+c/(c-2) are both below 2c+3; s=c+2 contradicts r>s. The sole case s=c+1 forces r=c+2, k=c+1 by the degree-excess bound, and H=A-v is a tree. All other blocks are universal at the root by the preceding smaller-block reduction or the residual cycle budget e<=C. Their avoiding-root sum <=s+f(e); the tree count <=2^(c+1)+c+1 cancels the missing-root loss >=2^(c+1), giving strictly less than the full greedy count.

For s<=3, r>=2C. In A let l,t,h count degree-two, degree-three, degree>=4 vertices; let iota=1 if the root has degree three. Excluding root-centered events, each degree<=3 variable is read by <=4 closed low-degree neighborhood isolation events. Delete at most 2c-2-t-2h events to make every high-degree variable also read at most four times. Put w2=ln(8/7), w3=ln(16/15). The retained weight is at least

    w2(l-epsilon-(2c-2-t-2h))+w3(t-iota)
       >=w2(3-epsilon)+w3(t+h-iota),

using |A|>=2c+1 and w2>=w3. Holder on read-four bits and acceptance >1/2 imply weight <4 ln 2. The rational checks (7/8)^2(15/16)^39<1/16 and (7/8)^3(15/16)^37<1/16 imply at most 39 marked vertices including any marked degree-two root. With at most two double chains, r<=2*39+c<=78+C<2C, contradiction. This proves sharp uniform cutoff. The exact K_(2,C+1) plus leaves witnesses demonstrate sharpness at d=T_C.

Feasibility of the greedy cones follows from g(e)<=e+5 always and g(e)<=e+1 if e>=6, by first part index t>=3 and residual a<=t with t+a<=T_t. Then g(d)<=2C+6 and <=2C+3 for C>=8. For C>=79, g(e)<=C+1 so core order <=2C+3. If n is below the sufficient cutoff the asserted core bound holds by order alone. All-order finite templates with the sharper size bounds follow.

## 4. Prior near-feasibility band and new frontier

The earlier two-level sunflower estimate is valid: disjoint low closed neighborhoods give the first independent isolation bound; after a maximal family there are <=40 center bits, and a center with many disjoint petals of size <=3 gives q0<=(7/8)^M0. If no such center exists, the enlarged set covers every outside low vertex twice, and the degree excess forces n-c<=240 M0, contrary to its hypothesis. The high-conditional-probability center's degree bound, and the three ranges in the author's scalar inequalities, follow with L^2>=16384 C, L<=C; no diagnostic census is a proof premise. The unique-block reduction, missing-root count, root-deleted component rank formula, and multineighbor loss estimate are independently reconstructed and strengthened in the new companion. I accept the exact previous 128 sqrt(C) result. The new proof reduces that factor to 2 with L>=660, using a distinct star-forest lemma and stronger rank control; it is not represented as a nonauthor-verified theorem.

## 5. Original source and novelty gate

I directly retrieved indexed PDF text for both the original earlier preprint (arXiv:1812.02422v2, p.16, concluding open problem) and Dossou-Olory–Alghafri–Gnonlonfoun arXiv:2612.02504v1, Sec. 1.2, which reproduces that open problem and reports it unresolved for general graphs. PDF screenshot retrieval was attempted for both and unavailable; the extracted text itself was unambiguous. Both ask for a constructive characterization of connected graphs of given order n and number d>1 of cycles attaining the extreme counts of connected induced subgraphs. No explicit formula/closed-form family or efficiency requirement is stated. The number of cycles is not cycle rank. The cactus theorem and unrestricted d=2,3 are prior results, not distinct new solutions.

A finite d-dependent list of bounded graphs together with one specified leaf-root extension (maximum) or one bridge subdivision (minimum), exact comparison formulas, equality preservation, and an infeasibility criterion is constructive and independent of n; it is much stronger than the tautological enumeration of every order-n graph. I therefore ACCEPT literal source-scope fidelity. Full closed forms at smaller orders are stronger future objectives. Scoped searches on 2026-12-04 for fixed simple-cycle budget, extremal connected induced subsets, and triangular-reward universal vertices identified the original 1812.02422, its 2612.02504 reproduction, and work on other restrictions such as cut vertices/pendant vertices and different graph parameters (1910.04552, 2303.01964); no matching all-order parameter-finite classification was found. This supports novelty, not exhaustive historical certainty. The independent A's source/priority gate remains explicitly unfinished; recommend Director assign a narrow source/novelty confirmation rather than another mathematical reconstruction. Do not increment verified-original count until the independent gate is complete.
