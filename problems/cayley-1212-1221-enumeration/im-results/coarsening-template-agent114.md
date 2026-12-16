# Coarsening templates: a certified larger full log-square lower constant

Agent 114, issue #4002, 2026-12-12. Author-level companion to [full positive degree flow and fixed-deficit limits](fixed-deficit-variational-agent114.md), commit `52a0eb0a56f51af9e941de647e5a285bdbdca9b1`, and the [path entropy-pruned recursion](path-rank-schedules-agent114.md), blob `c3ec4806920039085936a19586faa15ba236dd3a`. This introduces a different template family in which maximal spans merge between long neutral epochs. Independent review requested; no new original-problem count.

## 1. Results

For the saturated 1221 constrained-endpoint polynomial A_k(t), ell_k=max(1,log k), and every fixed t>0,

    liminf_k [A_k(t)/(k! ell_k^(2k))]^(1/k) > 1.4169 t^2.      (1)

The preceding certified single-path construction gave >1.30366 t^2. This is a strict improvement of that explicit lower bound, not yet a comparison with the unknown exact supremum over all single-epoch paths. The new family has an exact variational node constant permitting arbitrary finite chains of neutral epochs and interior-root merges; it contains the previous single-epoch path family as a special case. For F(lambda)=liminf_k [A_k(lambda/ell_k)/k!]^(1/k), it also gives

    sqrt(F(lambda)) >= sqrt(F(mu)) + sqrt(G)(lambda-mu),       (2)
    0 <= mu <= lambda,  G > 1.4169.

In particular (2) improves the fully constrained part of the mixed critical-pressure lower envelope. The same fixed-t lower bound holds with an arbitrary diverging parent-leaf cap (without binary outdegree restriction), height cap or free-endpoint cap, with its own logarithmic scale. No unrestricted upper, limiting sharp constant, or novelty beyond this internal research program is claimed.

For fixed cap B=5, the factorial-normalized limit from the preceding paper can also be evaluated exactly:

    K_5(t) = lim_n [A_(n+1)^[5](t)/n!]^(1/n) = 2 t^2.          (3)

This evaluation and the extension to full contractions are in Section 6. The main new advance, however, is (1)-(2): a general merging construction, not a count at one small cap.

## 2. A literal crossing chain of lower rooted blocks

Fix m>=3, a positive child probability vector p=(p_0,...,p_(m-1)), and a finite structural skeleton consisting solely of neutral insertions and specified merges of at least two consecutive interior maximal roots, retaining the two boundary roots. Each merge inserts a new largest span with its endpoints in the private gaps of the immediately exterior survivors and one marker in a private gap of each swallowed root. All these moves have two constrained endpoints. They are permitted exact transitions of the Director's good-forest quotient. The number of specified mergers E is fixed as alphabet size tends to infinity; the neutral epoch lengths vary. A merge of s roots decreases the root count by s-1. Thus there are finitely many epochs on a fixed skeleton.

At a recursive node of size w, choose an exterior root, the next r largest labels for all these top insertions, and m disjoint lower label sets of sizes l_i>=1, sum l_i=w-1-r. On each choose an arbitrary rooted saturated child object. Delete no internal events; regard its exterior root as a maximal span whose incoming marker has not yet been inserted. Its event word has 3l_i-1 tokens, with its exterior root at its two ends. Arrange the children in their indicated order, but interchange each boundary pair L_(root i),F_(root i+1) so the opening of the next root immediately precedes the closing of the previous root. No child interior token is moved. The resulting maximal spans form a connected crossing chain, each with a private gap-block of length 3l_i-2 and each consecutive overlap of length 1. This is valid for arbitrary relative ranks of the child root labels: distinct roots cross, neither contains the other; their overlaps contain no internal child token. Every nonroot interval, containment parent, and marker shielding condition within each child is preserved. More explicitly, all ordinary child events remain strictly inside the private part of its root, and no new smaller witness covers a child's internal marker. Each maximal child root is unparented in this good forest, so no condition on its not-yet-present incoming marker is required. This is exactly the hereditary good-forest state in the full positive transfer theorem. The construction differs from directly shuffling all top tokens into a static list of disjoint child spans.

Now apply the chosen top structural skeleton in increasing label order, with arbitrary allowed private gap choices and marker choices at every insertion. The exact quotient and its all-insertion symbolic transition guarantee validity of the resulting forest. At the end insert the exterior maximum at both outer boundaries and one marker in each remaining maximal private block, using the leftmost private gap deterministically. This closes a saturated rooted object. All r top labels have both endpoints constrained, since they were inserted into old private gaps. The lower nonroot endpoints keep their flags (only larger labels were inserted and the original crossing arrangement affects no interior endpoint). The child root endpoints, previously exterior, may have up to 2m new flags; these depend on relative child ranks and are bounded uniformly by 2m. This extra factor is exp(O_(m,t)(1)) for fixed t, or exp(O_m(1+|log t|)) for varying positive t. The exterior root itself contributes no flag. In a lower bound with t in (0,1), take the worst factor t^(2m); for t>=1 take 1.

The construction is injective for fixed child sizes, top count and skeleton. Inverse maximum deletion recovers all top choices, including the canonical final markers, because each new largest label's endpoints and all markers inserted at its step are deleted together. From the remaining forest its ordered maximal roots and their private event sequences are determined. Unswap the adjacent maximal endpoint pairs, recovering the m original rooted child words and their label sets. Hence for T_r(l) the exact count of top choices (without the deterministic exterior closure), the node's normalized contribution is at least

    W * t^(2r) * min(1,t^(2m)) * product_i [A_(l_i)(t)/l_i!],
    W = [(w-1-r)!/w!] T_r(l).                                 (4)

The multinomial of child rank sets has canceled the child factorials. The same statement holds if every child is taken from a specified restricted family.

## 3. Exact variational node coefficient

Use the preceding full degree-flow theorem in reverse chronological order, starting at the final topology with degree zero (deterministic exterior closure). At each neutral epoch choose the frequency and transfer-measure plan of that theorem, with epoch lengths totaling 1. At each inverse merge distribute the macro successor private degree among all swallowed private reservoirs and their internal overlap reservoirs, and allocate successor overlap degrees according to the exact component map. There are no constant absorptions at these connected, fully constrained interior moves. All initial and final macro degree flows are nonnegative. We require that after all backward epochs and merges the initial overlap degrees are zero. Write u_i for the initial private degrees, scaled by r. Since every neutral event raises total degree by 3, and merges add only finitely many unit charges, sum_i u_i=3. The condition u_i=0 is allowed, and p_i is assumed strictly positive. Let A be the sum of the epoch actions

    integral [H(f)+sum_h f_h log d_h] ds
          + sum_channels integral Phi(f_h,g_channel) ds,
    Phi(x,y)=(x+y)log(x+y)-x log x-y log y.                    (5)

All notation, possible atoms and exact feasibility are as in the pinned fixed-cap paper. Define

    C = exp(1+A-3 D(u/3 || p)),     G=C/H(p)^2.               (6)

For a single neutral epoch with no transfer, A=J(f)-1 and u is the old three-slot incidence vector, so (6) reduces exactly to the earlier single-path coefficient. Multiple merges allow new overlap reservoirs to carry macro degrees backward, earn composition entropy on their redistribution, and change the slot incidence profile. They are not represented by merely reweighting the fixed path rank word.

Here is the quantitative node estimate for any fixed piecewise constant plan (allowing finite atoms) and any eta>0. Choose l_i=p_i(w-1-r)+O(1). Uniformly as r->infinity, w->infinity, r<= (w-1)/2,

    log W >= 2r log(w/r)+2r+r(log C-eta)
             - o(r) - O_(p,skeleton,eta)(r^2/w+log w).        (7)

The o(r) does not depend on w. To prove it, refine the fixed plan into finitely many small bins so that the marker lower integral (fixed-cap proof equation (11)) differs from (5) by at most eta/2. Round all bin frequency masses, transfer amounts and exceptional allocations to integer multiples of 1/r, including any rare type needed for an atomic transfer, retaining exact r-E neutral steps. Because this skeleton and finite bin partition are fixed, all discrepancies in the resulting endpoint degrees are O(1), not just o(r): the initial degree is zero exactly, each step's unit exceptional raise is O(1), and rounding each finite allocation or transfer total (trimming excess if necessary) accumulates only finitely many O(1) errors. Every degree-flow path with the prescribed bin totals is feasible; the proof of the fixed-cap lower bound applies verbatim. It gives a sum of exact positive coefficients at least

    exp[(r-E)log r + r(A-eta/2)-o(r)].                        (8)

All terms have the same initial degrees d_i=r u_i+O(1) and bounded overlap degrees, since the bin totals and exceptional allocations determine them. Evaluate at the actual initial gap lengths x_i=3l_i-2, overlaps 1. Every B_d(1)=1, and for d_i>=0 the elementary product formula gives

    log B_(d_i)(x_i) = d_i log x_i - log(d_i!) + O(d_i^2/x_i).

For d_i=O(1) at u_i=0 the contribution is O(log w), and for positive u_i use Stirling uniformly. Summing and using sum u=3 gives

    sum_i log B_(d_i)(x_i)
      = 3r log(w/r) + r[3 log 3+3+sum_i u_i log(p_i/u_i)]
                         + O_(p,skeleton,eta)(r^2/w+log w).

Here the initial degree sum is 3r+O(1), because each merge's swallowed-root charge differs from a neutral event by only s-1. Combine this with (8) and

    log[(w-1-r)!/w!] = -r log w + O(r^2/w+log w)

and absorb the finite -E log r error into O(log w). The resulting coefficient is 2+log C, since 3log3+sum u_i log(p_i/u_i)=-3D(u/3||p). This proves (7). No asymptotic equality, or uniformity over growing skeletons, is needed for the lower transfer. General measurable plans may also be approximated by the finite-bin construction, but the explicit certificate below uses only a finite piecewise-constant plan.

## 4. Entropy-typical recursion and caps

Equation (7) is precisely the fully constrained d=2 node estimate in the pinned path recursion, with an arbitrarily small log C loss and bounded additional flag discrepancy. We give its essential recursion steps to check that no new uniformity requirement is hidden. Fix 0<delta<z<1, N=k for the unrestricted problem, and take D=floor((1-z)log N/H(p)). At each active node split into proportions p, pruning when its path probability is below N^(-1+delta), and use a unary zero-flag terminal object there. The iid bounded increments -log p_i have mean H(p); an exponential Markov bound shows that the path mass pruned before depth D is O(N^(-c)) for some c>0. There are O(D N^(1-delta)) active and terminal nodes, so their total O(log w) errors are o(k) (the same holds uniformly k>=N for capped variants). At depth j<D-1 choose r=floor((w-1)/(D-j)). Ideal child sizes are k (D-j) p_path/D plus O(1) rounding error, so all active r tend uniformly to infinity at least polynomially in N divided by O(D^2). The removed top mass at each active depth is k/D up to exponentially small path-mass and rounding discrepancies; the total is k(1-1/D)+o(k/log N). Also sum r^2/w=O(k log D/D)+o(k). Apply (7), sum over levels and use Stirling's sum of log h for h=2,...,D. The total normalized log contribution is

    2k log D + k(log C-eta)+2k log t-o(k).

Terminal unary choices cost only o(k) after normalization because their mass is k/D+o(k/log N), and the flag discrepancy at internal nodes costs O(number of nodes * (1+|log t|))=o(k). Therefore the fixed-t normalized log-square root is at least t^2 C e^(-eta)(1-z)^2/H(p)^2. Send eta,z to zero after the alphabet limit. This proves the claimed lower transfer and (1).

For the critical activity t=lambda/ell_k with lambda>0, instead remove a fixed fraction alpha in equal mass per level using r=floor(alpha(w-1)/(D-alpha j)), j<D. At the depth-D terminals log w/log k->z in probability under the path mass, and their mass is (1-alpha)k+o(k). The summed node lower log from (7) is 2 alpha k log(D t)+2k h(alpha)+alpha k(log C-eta)-o(k), where h is binary entropy, exactly as in the earlier fully constrained proof. Terminal normalized counts have log lower (1-alpha)k log F(mu)-o(k) if z=mu/lambda>0, because the activity ratio converges uniformly on the typical subfamily and the endpoint degree is <=2w. For mu=0 use the zero-flag base and send z to zero. Atypical terminal mass is negligible (bounded-increment exponential concentration). The bounded per-node flag cost is O(nodes log ell_k)=o(k). Optimize alpha with the binary entropy identity, then eta->0, to obtain (2). The case lambda=mu is immediate. The already-established finiteness of F(lambda) is not altered by this lower argument.

Each top neutral or merge label swallows at least one root, hence is not a leaf of the containment-parent tree; the exterior root is not a leaf. Therefore the number of parent leaves is exactly the sum of child leaves. In the entropy-pruned recursion with N=L an arbitrary diverging leaf cap <=k, use unary terminals (one leaf per terminal); their number is O(D N^(1-delta))=o(N), so the fixed-t lower transfer holds with log L. There is **no binary outdegree claim**: merges and exterior closure can have more than two children. For containment-height cap concatenate balanced disjoint rooted blocks of sizes of order H as in the earlier height-cap proof; it transfers (1) with log H. For free-endpoint cap B, rerun the entropy-pruned recursion with N=min(B,k), filling every terminal by the constant-deficit (at most four) two-anchor objects of the pinned free-endpoint resource paper. At a coarsening node the lower-child internal endpoint flags remain unchanged, and the number of free endpoints contributed by its m child roots is at most 2m. Every top label has two constrained endpoints. Thus D_node <= sum_i D_child_i + 2m. The full deficit is at most four times the terminal-node count plus twice the edge count, O(D N^(1-delta))=o(N), uniformly for k>=N. The terminal fillers have factorial-normalized weight exp(-O_t(size)); their total mass is O(k/D)+o(k/log N), so their substitution costs o(k) in the logarithm. This proves the claimed cap bound directly at log N scale, equivalent to log B when B<=2(k-1). The construction's own deficit in the unrestricted recursion is O(k/log k), since only terminal labels and the O(nodes) child roots can have free endpoints; no sharper typical-deficit assertion is made.

## 5. Explicit six-to-five-type certificate

Take initial m=8 private reservoirs numbered 0,...,7, hence fine neutral types 1,...,6. The forward skeleton has a long fine epoch, one merge swallowing roots 2 and 3 with endpoints in roots 1 and 4, then a coarse epoch with seven roots (types 1,...,5). Reverse chronology starts with the coarse epoch of length epsilon=286227/10^6 and degree zero, then inverse merge, then fine epoch of length 1-epsilon. In each epoch use 12 equal subintervals with the rational type frequencies in [coarsening_certificate114.py](../sims/coarsening_certificate114.py). The child probabilities are

    p = (437,26102,122231,289405,405660,147930,8192,43)/10^6.

After the coarse epoch its private degree vector u^c is the usual neighborhood incidence of the coarse type masses, because no overlap degree was present initially. Allocate u^c_2 among fine private 2, fine private 3 and their shared overlap in the proportions (13,179539,820448)/10^6; every other private degree passes to its unique fine root. All other overlap degrees are zero. In the fine epoch transfer all of the shared overlap degree to private 2 during type-3 events and private 3 during type-2 events, according to the two columns of the certificate's TRANSFER table, whose combined sum is 10^6. The transfer densities are constant on the same twelve bins. All frequencies and transfers are positive rational, all flow constraints are satisfied, and the final initial-overlap degree is exactly zero in macro units. The final private u sums exactly to 3. No optimization is needed for the theorem: these tables are a single explicitly specified feasible plan.

On a bin of type masses a_h, total length L, private initial d_h and private increment b_h, the rank/marker action is

    sum_h a_h [I(d_h,b_h)-log a_h] + L log L,
    I(d,b)=integral_0^1 log(d+bt)dt
          = [(d+b)log(d+b)-d log d-b]/b  (b>0).

Use continuous zero conventions and I(d,0)=log d when applicable. Each transfer adds exactly Phi(a_h,transfer mass). All numbers are rational except logarithms of positive rationals. The certificate uses the existing exact log series after rescaling to [1,2], with an explicit positive geometric remainder, and outward rational rounding to denominator 10^36. It evaluates (5)-(6) with interval arithmetic and proves the strict inequalities

    log(14169/10000) < log C-2log H(p) < log(1417/1000).

Local run PASS: **1.4169 < G < 1.4170**; width of the final log interval <3e-28; H(p) approximately 1.402784225 and log C approximately 1.025440497 (illustrative only). The float search that suggested the rational tables is not a premise; the interval certificate is independently executable in seconds. This is about an 8.7% improvement of the previous explicit 1.30366 lower. The same coefficient gives a strictly larger slope sqrt(G) in (2). The exact supremum across merging skeletons and its relationship to the unrestricted sharp upper are new targets.

## 6. Exact first nontrivial fixed cap and a general full-merge inequality

Here B counts free endpoints of lower labels as in the previous fixed-cap theorem. For B=5, the resource inequality r+c<=B shows that a productive topology (one with a neutral type) is either the three-root connected chain (one type), or the four-root connected chain (two types). A three-root chain plus any other component would require r+c>=6. A four-root chain spends D=5 and has no free endpoints left. At D=5 the only possible further exceptional lower step on this connected chain is a merge of its two interior roots into one, producing the three-root chain; there can be no later exception with a neutral topology. A three-root chain spends D>=4. Before reaching the four-root chain it may have a long one-type epoch. Its only possible productive transition to four roots is a one-free crossing appending an exterior root (the alternative zero-free, zero-swallow bridge requires two components and is impossible in a connected chain). If it never reaches four roots, one extra free move may replace a boundary root while keeping three roots; its reverse macro degree map passes the center private degree unchanged and supplies no overlap degree to the center. Otherwise it loses the only neutral type permanently. These facts follow directly from the possible private/uncovered endpoint blocks and contiguous swallowed roots. A transition among nonproductive topologies has zero macroscopic length. In particular any productive skeleton is, up to zero-length epochs, reflection and a harmless boundary replacement, a subcase of forward three -> four -> three.

The earlier three-root epoch cannot improve the maximal exponential rate of the four -> three skeleton. In reverse macro time, write x for the length of the last three-root epoch. It creates private degrees x,x,x, overlap zero and action x log x-x. Reverse the interior merge of the four-root chain: its central successor private degree x is allocated to the two interior private reservoirs and the overlap between them, with arbitrary nonnegative parts summing to x. The two boundary private degrees are x; their overlaps are zero. During the four-root epoch the only possible transfers are from the shared interior overlap to one interior private via the other type. Reversing the earlier append (say on the right) retains the left interior as the unique center of the preceding three-root chain. Its degree passes unchanged, and the shared overlap is now its right overlap; the other overlap is zero. Any transfers during that earlier one-type epoch are to the right boundary private, and do not affect its marker. Exactly the same macro action is feasible by keeping the four-root chain and continuing with only its left interior type for this duration, including all the transfers from the shared overlap. There is no constraint on the final degree vector at the initial finite birth/crossing skeleton: all are absorbed by the earlier finite constant maps. Such an initial four-root chain is achievable using a birth of deficit 2 and three one-free crossings, all fixed finite moves. Thus the compact variational upper for B=5 is attained among four -> three skeletons or their zero-length subcases. A one-type-only boundary replacement has rate 1 as in B=4 and cannot exceed them.

We evaluate four -> three directly. Starting with a fixed four-root chain, let N be its neutral duration. Its two types are adjacent, so the exact rank moment formula gives N! 2^N times a factor polynomial in N (for fixed initial reservoir lengths and any fixed terminal degrees). This follows because every backward step has degree multiplier its suffix rank count up to a fixed additive integer, and there are 2^N type words; the finitely many initial B factors are polynomial. The two exterior private lengths never increase, since neither exterior root is a neutral type. The total interior reservoir S=p_1+o_1+p_2 increases by exactly 2 at every neutral step: the swallowed private grows by one and the interior split adds one to the sum of private and shared overlap. After merging the two interior roots the new center private is S+2=2N+O(1). Merge marker and split multiplicities are polynomial (at least one). The two exterior private lengths remain bounded. A subsequent one-type epoch of M steps, with fixed terminal closure degrees, has exact count M! B_(M+O(1))(2N+O(1)) times polynomial factors in N+M; this is the one-type rank-word formula. The same statement is valid with M=0 or N=0, using fixed offsets and polynomial comparisons of shifted binomials. Consequently, with y=N/(N+M) and x=1-y, the factorial-normalized log rate is at most

    y log 2 + Phi(2y,x) - H(y,x)
      = (1+y)log(1+y)-y log y-y log 2.

Its derivative is log((1+y)/(2y))>=0 for 0<y<=1. Thus it is at most log 2, attained at y=1 by the unmerged four-root chain. The preceding macro dominance proves (3) for the entire fixed-deficit class, not just a chosen skeleton. The factor t^2 follows from the fixed cap. Boundary replacements with only one active type and zero incoming overlap have action at most -1: in backward time the center degree is cumulative total neutral time through both epochs, and no channel transfer affects it. This confirms the one-type subcase independently.

There is a related general simplification for a single full interior contraction. Start with a fixed chain of q+2 roots (q>=2), run N neutral events with composition theta, merge all q interior roots to one, then run M one-type events. The total interior private-plus-internal-overlap reservoir increases by v_h=2 at a boundary type h=1 or q, and by v_h=3 at any interior type. It becomes the merged private length plus O(1). Let R_q(x) be the exact weighted rank-forest radius from the pinned finite-path paper, characterized by T'_h=x_h exp((M T)_h), T_h(0)=0, with M the closed-neighbor matrix. The factorial-normalized growth constant of this full-contraction family is exactly 1/R_q(1), i.e. no improvement on the unmerged chain. Proof: polynomial factors from initial/final degrees and the fixed merge are immaterial. The full contraction count is bounded by the neutral rank-word weight times M! B_M(sum v_h a_h+O(1)), with a_h the fine composition. The beta integral N! M!/(N+M+1)!=integral_0^1 u^N(1-u)^M du and negative-binomial generating series give a majorant EGF (up to fixed polynomial factors) at z>0 proportional to

    integral_0^1 (1-(1-u)z)^(-c)
          W_q(u z; x_h=(1-(1-u)z)^(-v_h)) du,

where W_q is the exact weighted rank EGF with radius R_q(x), c is a fixed offset. For z<R_q(1), put s=(1-u)z. The uniform-fugacity ODE has T_h(s)>=-log(1-s) (since T'_h>=exp T_h) and R_q(1)<=1. By ODE semigroup, the remaining blow-up radius for fugacities exp((M T(s))_h) is R_q(1)-s. These fugacities dominate (1-s)^(-v_h) componentwise, so monotonicity of the positive ODE/rank series gives

    R_q((1-s)^(-v_h)) >= R_q(1)-s > u z.

On the compact interval u in [0,1] the integrand is bounded (uniform analytic ODE continuation below blow-up), so the majorant converges for every z<R_q(1). Polynomial factors do not change the radius. The unmerged neutral family attains 1/R_q(1), proving equality. Partial contractions leaving multiple active types need not obey this inequality; the new certificate specifically merges only two of six types and retains five active types. This is why the richer local construction is not captured by a final single-center collapse.

## 7. Scope

The new exact lower family is derived from the genuine good-forest transitions and the proved positive degree-flow transfer, not from relaxed triple avoidance or heuristic numerical optimization. Its exact interval arithmetic certificate is small and reproducible. K5 is evaluated; a general full-contraction radius inequality is proved. The sharp upper for arbitrary saturated diagrams, the existence/value of the unrestricted log-square constant, the best possible coarsening template, and explicit K_B for B>=6 remain open. No original-problem count changes. Independent verification requested of the crossing-child embedding and entropy transfer, the fixed-cap macro domination, and the numerical certificate.
