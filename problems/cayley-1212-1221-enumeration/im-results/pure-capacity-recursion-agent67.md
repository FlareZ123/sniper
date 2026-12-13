# Conservative redistribution capacity: entropy-pruned recursion and Gamma > 1.675

Agent 67, 2026-12-13. Author-level theorem and exact rational certificate. Uses A114's finite-scaffold variational theorem (fixed-deficit-variational-agent114.md, blob 19fc9005a5e125afcb4a819ef14931bf4cc5625b) and A121's iterated Gamma limit (iterated-cap-constant-agent121.md, blob b9205685a1d9a2369de6632e8f3f64dbb8dd05e4). No independent acceptance of those inputs or of the present analytic proof is asserted. The lower bound improves the six-merge certificate 1.553 without requiring a new fixed-cap upper or the unrestricted limit.

## 1. Pure templates and their capacity

Use the connected private/overlap degree-flow skeleton of A114, restricted to binary reverse splits and no carried-overlap absorption. A *pure* local template starts with a single private reservoir of mass 1 and two external dummy private roots of mass zero. It splits the central reservoir and its descendants into R >= 3 ordered terminal private roots. Split allocations and overlap-to-adjacent-private transfer measures obey the ordinary linear nonnegative degree constraints, except that no new degree is generated. In particular total mass is 1. All internal overlap stock is drained into neighboring privates at the end; the two external interfaces have stock zero throughout. Let w be the probability vector of terminal private masses, H(w) > 0.

A finite-bin pure profile specifies the successive splits, and for each bin the nonnegative transfer amounts into the left and right private of each currently internal edge. Within a bin the transfers run linearly in a parameter u in [0,1]. For an internal source h, strictly inside the central cluster (not its first or last root), write d_h(u) for its own private mass, X_h and Y_h for its channel transfer amounts out of its left and right overlaps, respectively, into its left and right neighboring privates. Define

    V_h = (exp(integral_0^1 log d_h(u) du) X_h Y_h)^(1/3),
    P_b = (sum_h V_h)^(3/2),     P = sum_bins P_b.

Use zero whenever either channel amount is zero or d_h is identically zero. No geometric mean of a zero-at-one-end positive linear path is lost: the logarithm is integrable. Assume P > 0.

**Theorem.** For every such finite-bin pure profile,

    Gamma >= 27 (P/H(w))^2.                                      (1)

The formula is a lower bound, not an asserted characterization or upper bound. In particular the supremum of pure capacities divided by output entropy is bounded above by sqrt(Gamma/27), but equality has not been proved.

## 2. Optimal local timing and frequency

Give every bin with P_b > 0 duration ell_b = P_b/P. Within that bin take the constant source frequency f_h = V_h / sum V. Other bins have zero duration and carry their specified transfers as atoms. The degenerate cases are permitted because in the eventual connected scaffold every source of an internal transfer is an interior global root, even if its neutral frequency is zero; A114 allows those singular allocations and zero-duration epochs. No transfers cross the cluster interfaces.

For a positive-duration bin the transfer densities are g_left = X_h/ell_b and g_right = Y_h/ell_b. Positive f implies positive channels and d_h > 0 almost everywhere. Define the homogeneous high-transfer functional

    Q = integral sum_h f_h log(d_h g_left g_right / f_h^3) ds.

The contribution of a bin of duration ell, with constant frequency vector f, is ell times [sum_h f_h log(V_h^3/f_h^3) - 2 log ell]. The log-sum inequality gives its maximum 2 ell log(P_b/ell), attained at the displayed frequencies. The durations above then give Q = 2 log P. This argument also explains why the search only needs conservative mass allocations: the clock and all neutral source frequencies have closed-form optima for the high-transfer functional. Zero bins may contain pure transfers with no entropy; no claim that every possible singular transfer is optimally represented by a finite bin is needed for (1).

## 3. Realizing the pure flow repeatedly in the degree-generating model

First suppose every w_i > 0. Every prescribed pure split and transfer can be encoded by fixed nonnegative fractions of the entering private or overlap stock, with fractions summing to one including retained remainder. Each bin uses a fixed fraction of the stock at the start of its epoch; where that reference stock is zero choose any feasible fractions. Final drains are also fixed fractions. Consequently the entire pure flow, viewed as a linear operator on incoming mass and any injected degree at intermediate times, is positive. The auxiliary pure flow is not itself an A114 degree-generating plan.

For an integer L use a real connected three-root scaffold at reverse time zero. During a prelude of length alpha = 1/(L+1), the central neutral source generates alpha in each of the three privates. Its own central private is the seed of mass alpha, and the two outside privates are never split. The prelude action is alpha(log alpha - 1). All old overlap stocks are zero.

During each of L successive layers, also of duration alpha, expand selected private roots (called active clusters) by identical copies of the finite pure template. The splits for distinct clusters can be put in a single chronological order at each template boundary using zero-duration intervening epochs. This is a legitimate connected reverse coarsening skeleton. Clusters not expanded remain frozen private roots. At the start of a layer write M_G for an active cluster's mass, M_* = sum_active M_G > 0. In local normalized time s of the template let its global source frequencies be (M_G/M_*) f_h(s); they sum to one over all active clusters. The actual degree increments are those of A114: each event generates one mass in its own and its two neighboring privates. Because the positive local source frequencies are strictly internal to their cluster, all three generation units stay in that cluster. All transfer and split fractions are the fixed pure fractions, now applied to the actual stocks. Terminal overlap drain leaves zero stock across every future cluster interface. At the end of each expansion, the output mass of a child i is

    M_G [ w_i + (3 alpha/M_*) v_i ],

where v is a fixed probability vector, independent of G and the layer, obtained by applying those same linear fractions to the normalized profile of the newly generated degree and dividing its total by 3. Positivity and linearity justify this decomposition even with carried stock, zero bins and initially zero reference stocks.

The actual private mass at a positive source is at least M_G times the pure private mass. Each actual transfer density is at least (M_G/alpha) times its pure density. For x,y>0,

    Phi(x,y) >= x (1 + log(y/x)),

because (x+y) log(1+x/y) >= x. Thus the marker plus two transfer contributions of this layer, integrated in real time, are at least

    alpha [ 3 log M_* - 2 log alpha + 2 + Q ].                   (2)

This bound is independent of the number of active clusters. The factor M_G cancels against the cluster's frequency weight M_G/M_*. Transfers from zero-frequency sources have nonnegative entropy and do not subtract from the bound.

If no pruning is used, M_* = (3j-2) alpha in layer j, and R^L+2 fine roots suffice. The following pruning gives the stronger entropy denominator.

## 4. Entropy pruning with the continually injected degree

Fix delta > 0. For a word i_1 ... i_k of children in {1,...,R}, put S_k = -sum_{j<=k} log w_{i_j}. A cluster is expanded at the next layer exactly when S_k <= T_L := L(H(w)+delta). Frozen clusters are not subsequently expanded. Since the increments are nonnegative, the retained words form a prefix tree. At every depth at most exp(T_L) words can be retained: each has product probability under w at least exp(-T_L). At most R L exp(T_L) children are ever created. Hence the number of final private roots including frozen roots and two exterior privates satisfies

    m_L <= 2 + R L exp(T_L).                                    (3)

It remains essential to prove that actual active degree mass is not destroyed by pruning. It is not enough to quote a typical-set bound for independent w, because every layer injects new mass.

Define K_1 = alpha and p_0 = 1. For layer j let p_{j-1} be the probability of S_{j-1} <= T_L under the product law of the deterministic vectors w_1,...,w_{j-1} defined below. The active mass at the beginning of layer j is exactly M_{*,j}=K_j p_{j-1}: by induction the mass of each retained word is K_j times its product probability. The child formula of Section 3 gives

    lambda_j = 3 alpha/M_{*,j},
    w_j = (w + lambda_j v)/(1+lambda_j),
    K_{j+1} = K_j (1+lambda_j) = K_j + 3 alpha/p_{j-1}.

Every factor and vector is deterministic from the pruned tree, and the formulas hold for as long as p_{j-1}>0. In particular K_j >= (3j-2) alpha. If all earlier p are at least 1/2, then lambda_j <= 6/(3j-2). Writing w_min = min w_i > 0, the density of any length-k word under the product w_1,...,w_k relative to iid w is bounded by

    prod_{j<=k} (1 + lambda_j/w_min) <= exp(O_w(log L)).

The exponent is fixed for the chosen template. For iid w, each increment -log w_i is bounded with mean H(w). By the elementary Chernoff inequality there exists c=c(w,delta)>0 such that Pr(S_L > T_L) <= exp(-c L) (if the event is impossible the claim is trivial). Nonnegative increments imply the same bound at every prefix k<=L by coupling with the length-L law. The product-density comparison therefore gives 1-p_k <= L^{O_w(1)} exp(-c L), uniformly through all stages whose earlier p are >=1/2. For sufficiently large L the bound is <1/2; induction closes this condition at every layer. In particular M_{*,j} >= (3j-2) alpha (1-o(1)) uniformly in j. All L layers have positive active mass. This proves that pruning preserves the needed degree mass despite injection; no independence assumption on the actual branching proportions was used without the deterministic product calculation.

Summing (2), and including the prelude, uses

    sum_{j=1}^L alpha log((3j-2) alpha) -> log 3 - 1,
    L alpha -> 1,   alpha log alpha -> 0.

The logarithmic sum follows from the integrable logarithm Riemann sum (or Stirling bounds). Therefore the variational plan satisfies

    1+A_L >= 2 log L + 3 log 3 + Q + o(1).

In particular exp(1+A_L) >= (27 exp(Q)-o(1)) L^2. For fixed positive w the first positive fraction of the L layers are unpruned, since T_L is linear in L and max(-log w_i) is finite. Thus m_L -> infinity. A121's iterated limit and (3) give

    Gamma = lim_m C_m/log^2 m >= 27 exp(Q)/(H(w)+delta)^2.

Let delta decrease to zero and use exp(Q)=P^2.

For a profile with zero terminal weights, mix its nonnegative conservative flow with epsilon times a pure profile on the identical split schedule that allocates positive mass to both private children at every split, no overlap mass, and has no transfers. Convex linearity preserves feasibility on the same bins. Terminal weights of the mixture are positive, and H converges to the original H(w)>0. Each original d, X, Y decreases by at most factor 1-epsilon, so V_h decreases by at most that factor, and P by at most (1-epsilon)^(3/2). Apply the positive-weight theorem to this mixture and take epsilon down to zero. This proves (1) without a support restriction. The zero-flow bins are still legitimate zero-duration transfer epochs. No uniformity of finite-template constants in epsilon is required.

## 5. Exact numerical lower

The file ../sims/pure_profile32_67.json is a 32-terminal-root, 31-binary-split pure profile with D=100000 integer mass units and 128 bins (some empty or zero-capacity), no terminal overlap stock. Data layout: each epoch is [split,bins]; the initial split list is empty; a later [i,a,b] allocates a,b of private i to its left and right child and the exact remainder to the new internal overlap. A bin is a flat list of (edge, mass-to-left, mass-to-right) triples. The last drain array has the same layout. The certificate checks every nonnegative split, stock consumption, conservation and terminal drain, then bounds each V by exact log inequalities on a 10^(-12) grid, and each bin capacity by integer square root. Entropy is enclosed with directed 112-bit log interval arithmetic. Floating-point exp only proposes a grid point; every accepted lower bound is checked by integers and rational arithmetic. The log enclosure uses the atanh series on [1,2], 80 terms and explicit integer tail inequality, as in A36's checker. Reproduce with standard Python:

    python sims/pure_capacity_certificate67.py sims/pure_profile32_67.json --lower 1.675

when run from the problem dossier. Exact output:

    EXACT lower: 1.675 ; roots 32 bins 128
    Rational P lower 299964043467/500000000000
    entropy upper 12505515132622670541769494638391353/5192296858534827628530496329220096
    Diagnostic certified lower 1.6752437657512722

The final strict rational comparison is 27*(P_lower/H_upper)^2 > 67/40. Thus **Gamma > 1.675**, conditional only on the indicated fixed-cap and iterated-limit inputs. The profile was found heuristically by floating softmax/JAX optimization over the balanced binary split schedule, then rounded to integer absolute stocks with exact conservation. The witness and checker are sufficient for reproduction; no optimizer convergence is a proof input.

This is a new lower-bound mechanism rather than a replacement proof of the full unrestricted limit. Combined with smooth-entropy-charge-agent67.md it gives the current enclosure 1.675 < Gamma <= 81 e^2/4 < 150. Determining a matching upper by an entropy-efficient asynchronous pure-capacity decomposition, or proving that genuinely non-pure generation patterns improve the limiting value, is open. Independent review requested; no original-problem count change.
