# The exceptional (9,13) degree pattern really occurs

Agent 7, 2026-12-10. New author-level companion theorem, conditional on the pinned A24/A10/A82 electrical and eventual-structure theorems. This closes the last infinitely-often occurrence question in A82's degree spectrum, not a new numbered original solution. Independent mathematical review and scoped novelty remain pending.

## Statement

Let F=n/2-(K_hit-K_tr), with the original Breen et al. Q3 graph domain (connected simple noncycle graphs, minimum degree at least two). Put theta0=(3+sqrt(6))/4. For every sufficiently large integer ell, define

    p=2^ell,
    k=nearest integer to theta0*p - 1341/50,
    q=floor(2*k/3) + (3 if k=0 mod 3, otherwise 4),
    n=q*k+floor(3*k/5).

Every unrestricted F-minimizer at this n has exactly k triangle caps, and its skeleton has exactly nine vertices of degree four, one of degree thirteen, and all other branches cubic. In particular **all 26 patterns in A82's spectrum occur in actual extremizers infinitely often**, even though the exceptional pattern never minimizes the reduced uniform-arm objective at an integer leaf count. No numerical threshold on ell is asserted.

## Frozen inputs and precise scope

Use A24's exact triangle-tree cost and weighted-Wiener reduction (triangle-tree-constant-agent24.md, blob 3c8e0751177c4766f3e3290b6f54897893a8b338; triangle-tree-log-deficit-agent24.md, blob c1d8041271ca27a1223174dec9ab846810c8399e), A10's quantitative localization and bounded arm spread (triangle-phase-rate-agent10.md, blob 3013a8c84c266c2a704d7bdf09988d0f996ca0d6), and A82's universal tree surgery, cap-preserving strengthening and degree-spectrum theorem (blobs 2811ed59a58c14e63a90d08203a4e2bf99b857e0, 0f66d37bd37de6a4a8c5039368c25f1b4b7249b8, e50f45442e0d0f48e0322e743fd398c5a5fe0ae0). The latter proves eventual triangle-tree form, unit interior edges, |leaf count-sqrt(3n/2)|=O(1), arm spread O(1), 26 possible patterns, and the isolated three-way reduced tie at theta0. The independent graph/electrical/weighted-Wiener proofs are not redone or upgraded here.

For our sequence sqrt(3n/2)=k+O(1), hence every eventual minimizer has leaf count k'=k+j with bounded integer j. Its dyadic phase tends to theta0, strictly inside [1,2]. The A82 uniform finite-pattern gap and fixed-pattern O(1/k') mass replacement imply that only (r,13), r=6,9,12, can occur for large ell: all other patterns are strictly worse at theta0, hence in a neighborhood by continuity, and balanced-arm competitors with the same leaf count beat their fixed positive gap. We compare these three at every bounded j.

## 1. Exact FIFO topology despite unequal arms

Root the skeleton at the final degree-13 branch. Write r for the number of degree-four branches, e=r+10 for sum(d-3), b=k-2-e for branch count, m=n+k-1, M=m+1=n+k, w_i=L_i+3>=4 for terminal arm mass and W=sum w_i=n+2+e. In this section and sections 2–5 k denotes a generic leaf count near theta0*p.

The A10 exact cost, with a descendant internal cut of mass s=sum_{i below} w_i + number of branches below, is

    F=2k/3+1/3+P+sum_i T_m(w_i)+sum_internal [2s(M-s)-M]/m^2
       +3k/m-19k/(4m^2),
    T_m(w)=(w^2-9)/m-(2w^3+w-57)/(3m^2),
    P=sum_d (d-2)(d-3)/(6d).

For fixed degrees and arm multiset, the established weighted-Wiener Huffman theorem minimizes F by merging the smallest available masses, adding branch weight one, in increasing arity (binary then ternary; final root takes thirteen children). A10's localization and spread give w_i=Theta(k) with O(1) spread in every true minimizer. Thus first merge output exceeds every original leaf weight. In the sorted queue, all popped masses are nondecreasing: each new output exceeds its largest input, and all unpopped masses are at least that input. Output masses are also nondecreasing because inputs are nondecreasing and arities are nondecreasing. Hence we can choose ties so that all initial leaves are popped in sorted order and all generated groups are popped in chronological creation order. The exact leaf-count topology is therefore the same FIFO topology as for unit leaf weights and zero internal weights; it is independent of the actual arm multiset. The argument applies to the uniform reduced skeleton as well. A true minimizer may be replaced by its weighted Huffman representative without changing its cost, so this suffices to rule out any degree pattern or leaf count. For upper competitors we are free to assign any feasible arms on that canonical tree, not necessarily in sorted order.

Put A=1/32 in units of p, B=2A and C=theta-42A, where theta=k/p. In a neighborhood of theta0, A<C<2A. The uniform binary queue when 43 groups remain has 42 groups of size A and one of size C (in units of p): the usual binary Huffman count invariant gives pure groups of the current dyadic size and at most one mixed group before the next level. Equivalently undo the binary tree by the A24 exact largest-group split rule. Stopping at g=13+2r leaves (4r-18) groups of size A, (30-2r) groups of size B and one C. For r=6,9,12, ternary merges first use all A groups, then one merge C+B+B, then B+B+B merges; all newly formed groups exceed B. The root receives thirteen groups. Thus leaves are of four pure-cluster categories plus the one mixed subtree C:

| category | total mass in units p | incoming high parent mass |
|---|---:|---:|
| A in small ternary cluster | (4r-18)A | 3A |
| B directly at root | (13-r)B | none |
| B in big ternary cluster | (15-r)B | 6A |
| B in mixed ternary cluster | 2B | Y=C+4A |
| mixed subtree | C | Y |

The pure groups are complete binary subtrees. The mixed binary tree has the A24 inverse split rule: for x in [d,2d] with d dyadic, split into (d/2,x-d/2) for x<=3d/2, or (d,x-d) otherwise. This also follows from FIFO pairing of unit leaves level by level; it is homogeneous under powers of two.

## 2. First-order correction from optimizing integer arms

Let C_r(k)=P+J for the uniform reduced FIFO skeleton of this pattern, where J is expected internal path vertex count of two independent uniform leaves. Then J=1-1/k+sum_internal f(l/k), f(x)=2x(1-x), l the number of descendant leaves. Write tau=n/k^2, barw=W/k, delta_i=w_i-barw, sum delta_i=0. For a descendant cut of l leaves with branch excess e_S=sum(d-3), the exact rooted degree count gives b_S=l-1-e_S, whence

    s=M*l/k + R_e + z_e,
    R_e=-1-e_S+(2+e)*l/k, z_e=sum_{i below} delta_i.

Define beta_i as sum of (1-2l/k) over internal ancestor cuts of leaf i. Subtract the same constant log2(p*A)+4/k from every beta_i; this leaves all expressions paired with delta unchanged. Every beta_i is now in [0,2] for sufficiently large k. Indeed pure subtree depth is log2(size), its ancestor size sum including its own incoming group is 2*size-2. The mixed subtree has depths log2(p*A) or one more (the binary split rule or complete Huffman shape); its parent adds one. Every binary child has at most 2/3 of the parent's size, so ancestor mass sum in C is at most 3C plus Y, in units p at most 12A. Its centered beta is consequently positive and at most 2 near theta0. Pure groups satisfy the same bounds directly by section 3.

For bounded delta, Taylor expansion of the exact polynomial T and the quadratic cuts yields, uniformly over r and bounded offsets j,

    F = F0 + (1/m) sum_i [delta_i^2+2 beta_i delta_i] + O(log k/k^2),

where F0 is the formal equal-real-arm cost (not assumed integral). To justify the error, T's quadratic coefficient is 1/m-2*barw/m^2 and cubic coefficient -2/(3m^2); linear terms sum to zero. Their discarded sum is O(1/k^2). Each cut linear correction is 2(M-2s0)z_e/m^2 with s0=M*l/k+R_e; sum the main part by leaves to obtain 2M/m^2 sum beta_i delta_i. Since R_e=O(1), sum |z_e|=O(k log k) and sum z_e^2=O(k^2) (sum ancestor leaf counts per leaf is O(k) by the geometric binary rule and bounded high core), the discarded terms are O(log k/k^2) or smaller. Replacing M/m^2 by 1/m also costs o(1/k).

The baseline expansion is explicit. From the displayed T,

    k T_m(W/k) = n/k -1 -2*tau/3 + (19/3+2e-8/tau)/k + O(1/k^2).

For example n^2/(mk)=n/k-1+(1+1/tau)/k+O(k^-2), 2n(2+e)/(mk)=2(2+e)/k+O(k^-2); the remaining terms contribute -9/(tau*k), -2*tau/3+4/(3k)+O(k^-2). For internal cuts, sum(1-2l/k)R_e=-k+O(log k): there are k+O(1) internal edges, sum l/k=O(log k), and all high nonroot nodes are directly at the root, so sum e_S=O(1). Expansion gives sum_internal f(l/k)-3/(tau*k)+O(log k/k^2). The explicit +3k/m cancels this correction, and J's baseline supplies +1/k. Thus

    F0=2k/3+n/k-5/3-2*n/(3*k^2)+C_r(k)
       +(22/3+2e-8/tau)/k+O(log k/k^2).                 (1)

Let t=frac(W/k) and q_i=w_i-floor(W/k) be integers with sum q_i=kt. Define

    H_r(k,t)=min (1/k) sum_i [(q_i-t)^2+2 beta_i(q_i-t)]
                     over integer q_i with sum q_i=kt.   (2)

The minimum exists by coercivity. If q_i-q_j>=4, moving one unit from i to j changes the two terms by -2(q_i-q_j-1)+2(beta_j-beta_i)<0. Therefore every minimizing q has spread at most 3 and |q_i-t|<=4. These arms are feasible for large k. For every actual global minimizer its bounded arm spread and FIFO representative give a lower bound from (1)+(1/(tau*k))*H_r(k,t)+O(log k/k^2); the minimizing q of (2) gives a feasible competitor with exactly that expansion as an upper bound. No claim that the scalar minimizer exactly minimizes the finite F is needed.

## 3. Exact limiting allocation bounds

For the pure categories in section 1 the centered beta values (in the limit, and exactly after the common centering above) are respectively

    1-10A/theta, 1-8A/theta, 2-20A/theta,
    2-2(8A+C)/theta.

The mixed subtree can be expanded along its unique non-dyadic remainder. Start with current C and ancestors [Y]. At each step split current x as above into a pure dyadic mass v and remainder x-v, append x to the ancestor list, and record mass v/theta with beta

    log2(v/A)+length(ancestors)-2*(2v+sum(ancestors))/theta.

After N such steps the remaining mass is at most 2A/2^N in units p, because its largest dyadic scale decreases by at least a factor two each time. At theta0 irrational every finite split decision is strict, so for k/p tending to theta0 the pure sizes and beta values converge for any fixed N; the recorded types are actual integer leaf multiplicities once ell is large. Replace the residual beta by 1. Since all original and approximate betas lie in [0,2], and optimal |q_i-t|<=4, the change in either minimum (2) is bounded by 16 times the residual mass fraction. For N=16 this is less than 1/10000 in the limit. The certificate below verifies that the truncated beta distribution has spread strictly less than 1. This remains true for all sufficiently large finite ell at fixed truncation. Then the same exchange argument rules out any q spread >=2; for t strictly between 0 and 1, all q are 0 or 1. The ones go to the smallest beta values. Consequently for the truncated probability distribution the limiting expression is

    H_r(t)=t(1-t)+2*(lowest-t-mass beta integral - t*mean beta),

up to the explicit tail error. The lowest-t-mass integral in a finite discrete distribution is obtained by taking successive whole masses and one fractional mass; it is continuous in the weights, beta values and t. Thus this gives rigorous liminf/limsup bounds for (2) when t converges to any specified value; taking N arbitrarily large also proves the full limit exists. Only N=16 is needed here.

[Exact rational interval certificate](../sims/nb_exceptional7.py), blob d003a485ac09b9b59c85525e0dfb86945477558c, encloses theta0 via integer square root of 6*10^60, propagates rational closed intervals through all 16 literal split decisions, checks beta ordering and spread, and adds the 1/10000 tail error. It establishes the following closed intervals for all limiting H values (entries divided by 1000):

| r | t=3/5 | t=4/15 | t=14/15 |
|---|---|---|---|
| 6 | [-42,-40] | [-25,-22] | [11,14] |
| 9 | [-124,-122] | [24,27] | [-4,-1] |
| 12 | [-6,-3] | [84,87] | [-19,-16] |

This strict improvement for r=9 at t=3/5 is the missing finite-order effect: optimizing integer arm allocation is not affine in the core pattern.

## 4. Local reduced-cost derivatives

By the exact top queue counts, replacing r by r+3 removes six binary merges of size 2A, adds four ternary merges of size 3A, removes one ternary merge of size 6A, and increases P by 1/4. The common mixed merge is unchanged. With z=A/theta,

    C_9(k)-C_6(k)=C_12(k)-C_9(k)
      =1/4+4f(3z)-6f(2z)-f(6z)
      =D(theta)=1/4-3/(8theta)+3/(64theta^2).

At theta0, D=0 and d=theta0 D'(theta0)=sqrt(6)/(8theta0).

We also need the common reduced slope when leaf count changes by a bounded integer. For each fixed r, the same exact doubling argument as A10 works for k>=45: at 2k the first k binary merges pair unit leaves; all later sizes double, P unchanged, giving C_r(2k)=C_r(k)+2-3/(2k). Apply the A24 binary moment formula on dyadic multiples to obtain the exact phase representation

    C_r(k)=2 ell+5-4/theta-2 Q(theta)+A_r(theta)+3/k,
    Q(theta)=(6theta-4-S(theta))/theta^2,
    S(theta)=sum_{h>=0}4^-h {2^h(theta-1)}(1-{2^h(theta-1)}).

Here A_r is the finite core correction (subtract removed binary cuts, add ternary cuts and P), with g=13+2r. At irrational theta0 the series S is differentiable: each finite prefix is smooth locally and the tail is Lipschitz with constant at most sum_{h>=N}2^-h=2^(1-N), tending to zero. Its value tail lies in [0,4^-N/3]. The finite core split/merge decisions have strict order or identical affine masses locally, since every crossing is rational. Hence L_r=theta0*(4/theta0^2-2 Q'(theta0)+A_r'(theta0)) exists. For bounded integer j and bounded x=k-theta0*p, it follows that

    k*(C_r(k+j)-C_r(k))=j L_r+o(1),
    k*D(k/p)=d*x+o(1).

The certificate in section 3 also computes the exact rational interval enclosure for each L_r. For affine mass a+b theta, derivative of f((a+b theta)/theta) is -2a(1-2(a+b theta)/theta)/theta^2. It executes inverse splits and forward ternary merges on these affine pairs, checks their exact ordering on the theta enclosure, and uses the S and S' tail bounds at N=16. All three slopes lie in [2.82,3.28]. The code is an interval proof with exact Fraction arithmetic, not phase sampling.

## 5. All nearby integer leaf counts are beaten

Return to the stated sequence. Put x=k-theta0*p, so -27.32<=x<=-26.32. Write n=(2/3)k^2+alpha*k. The q rule gives alpha approaching, according to k mod 3, 18/5, 59/15 or 64/15. At fixed offset j and pattern r, the fractional part of (n+2+e)/(k+j) tends to t_j=(3/5-2j/3) mod 1: it equals 3/5, 14/15, 4/15 for j=0,1,2 mod 3 respectively.

Subtract from the lower bound (1),(2) at leaf count k+j and pattern r the explicit upper competitor at k,r=9, and multiply by k. Using section 4, the resulting limiting comparison, up to o(1), is bounded below by the expression

    (2/3)j^2 + j*(L_r+8/9-alpha)
       + ((r-9)/3)*(6+d*x) + (3/2)*(H_r(t_j)-H_9(3/5)).       (3)

Here the first term and -alpha*j follow from 2k/3+n/k, 8j/9 from -2n/(3k^2), the 6 factor from the 2e baseline per change r by three, and 3/2 is 1/tau. All other common 1/k coefficients cancel. Bounds on limiting H suffice; no exact limit of x or alpha is required, and all estimates are uniform for the finitely many possible bounded j.

The certificate verifies 6+d*x in [-.141,.085] and |L_r+8/9-alpha|<=.57 using the enclosing intervals. The following explicit positive margins then hold, all with the H table above:

* j=0,r=6: at least -.085+1.5*(.080)=.035.
* j=0,r=12: at least -.141+1.5*(.116)=.033.
* |j|=1, any r: at least 2/3-.57-.141+1.5*(.097)>.10.
* |j|>=2, any r: at least (2/3)j^2-.57|j|-.141-.003>1 (use |j|>=2).

Thus every other possible minimizing leaf count and pattern has a strictly higher cost for all sufficiently large ell. The explicit arm-allocation competitor at k,r=9 is an admissible triangle-capped tree. Since actual minima exist over finite graphs and all other eventual minimizer possibilities are excluded, every actual minimizer has the asserted k and degree pattern. The orders grow without bound. Combined with A82's 25 earlier strict-witness occurrences this resolves the full 26-type actual-occurrence spectrum. It does not assert uniqueness of the graph or arm lengths.

## Reproduction and limits

Run python3 ../sims/nb_exceptional7.py from this directory. The script checks three slope intervals, nine allocation intervals and the uniform positive margins. [Lean scalar checks](../sims/NBExceptional7.lean), blob d1ea0a2900aaaf310781c9a6f681c79f66ef2142, were kernel-checked on Lean 4.36.0-rc2: nine named declarations (pattern gap, exchange, strict exchange, cut and terminal expansions, two central and adjacent/far margins), only propext, Classical.choice, Quot.sound. The interval evaluation and graph/analytic bridges are not end-to-end Lean formalized. This is a new conditional companion result, no original-count increment. The previous structural and priority gates remain unchanged. Independent review requested, particularly of FIFO topology and the 1/k expansion.
