# Stationary four-state conservative cascade: Gamma > 1.98

Agent 126, 2026-12-14, issue #4002. **Author-level new analytic lower theorem with exact rational certificate.** Uses A67's conservative-capacity lower theorem (pure-capacity-recursion-agent67.md blob 2424d5e7ac38736a87eb527114620c70213aac7f, and pure-capacity-sandwich-agent67.md blob 769e7d886a57aa39a5c6b3114e7d98808fb34bfc). The generating-to-conservative equality is not required for this lower bound. Independent review requested; no original-problem count change.

## 1. Statement

There is a four-state, four-phase stationary binary conservative cascade whose finite realizations have closed pure capacity-to-entropy ratios tending from below to at least a constant k with

    27 k^2 > 99/50 = 1.98.

Consequently K >= k, and Gamma >= 27 K^2 > 1.98 under the previously proved conservative lower inequality. This improves the 128-output numerical witness Gamma > 1.81 by a structural, reproducible infinite-depth construction rather than a larger optimized finite tree. Conditional on the separate candidate exact identity Gamma=27K^2, the current enclosure is

    1.98 < Gamma <= 5.203467.

## 2. Bookkeeping geometry and stationary mass law

Fix p in (0,1), q=1-p, pi=(p,q), and rho_t=pi_(1-t)/pi_t. Work first with an ideal circular two-private diagram, in which the two parallel edges are called young and old. This diagram is only a way to define the construction and count the interior contributions. Section 5 realizes it as an ordinary finite pure binary tree with zero exterior dummies; no cycle or parallel edges are assumed to be allowed in the original problem.

Each private has an assigned terminal mass M, type t in {0,1} at its creation, and older-boundary birth-side label sigma in {0,1}. Its state is (t,sigma). Initially the two privates have masses p,q and states (0,0),(1,1). At each full level, split every current private. Its child of type 0 has mass pM and inherits its parent's older boundary; its child of type 1 has mass qM and inherits its parent's younger boundary. Put the children on the appropriate sides in the line/circle order. They are joined by a newly born edge, their youngest boundary. Therefore the state transition is

    child((t,sigma),0)=(0,sigma), child((t,sigma),1)=(1,t).

The old birth-side label sigma records which side of that boundary was adjacent at its birth: type 0 or type 1. Across a young edge the neighboring mass is rho_t M. At the first simultaneous level after an edge birth, both adjacent descendants are type 1, inheriting the formerly young edge. At each subsequent level they are both type 0, inheriting a formerly old edge. Thus, for all older edges after the first level, both endpoints have the same current type, opposite sigma, and neighboring mass ratio rho_sigma. This also holds for the initial old ghost edge after one level. The ratio is preserved because the two endpoint masses are multiplied by the same factor.

The mass of a state means the probability of observing it when choosing a unit terminal-mass tag. At each level a new type is an independent pi-distributed draw. Initially both marginals of t,sigma are pi; the stated transition implies the two coordinates are independent with law pi x pi after one level, and this product law is stationary. For a contributing source after at least three full refinements, write G=(g,tau) for its grandparent state, t for its parent's type, and a for its own type. The probability of these labels is exactly pi_g pi_tau pi_t pi_a. The parent P=(t,sigma), where sigma=tau if t=0 and sigma=g if t=1. The source state is S=child(P,a). The parent's neighbor on the boundary inherited by the source is

    N=(t,1-sigma) if a=0;
    N=(1-t,g if t=0 else tau) if a=1.

The second expression is just the parent's young sibling state. Both adjacent new children inheriting this boundary have type a, and the source's neighboring mass across it is rho_(second coordinate of S) times its own. Its new sibling across the young edge has mass rho_a times its own. These statements follow from the deterministic order rule, not from an independence assumption about neighboring states.

## 3. Feasible stationary stocks and phases

Choose nonnegative old incoming share o_S and young incoming share y_S for each state S, with d_S=1-o_S-y_S>=0. A share refers to stock physically in the associated overlap *tagged toward this private*, not the whole overlap. Immediately after each redistribution stage the private stock is d_S M and the two directed tag stocks toward it are o_S M and y_S M.

For parent P and child type a, put S=child(P,a). The total incoming stock from its inherited old boundary to be drained in this next redistribution stage, in units of the child's assigned terminal mass, is

    C_(P,0)=o_P/p-o_child(P,0);
    C_(P,1)=y_P/q-o_child(P,1).

Require C>=0. Specify B nonnegative phase amounts C_(P,a,b) summing to C_(P,a), and B nonnegative phase amounts Z_(P,a,b) for stock to be drained from the newly born young boundary toward this child. Write Z_(P,a) for their sum. Require

    D_(P,a)=d_S-C_(P,a)-Z_(P,a) >= 0.

At the split give child a initial private stock D_(P,a) times its assigned mass, and give the newborn edge tagged stock (y_S+Z_(P,a)) times that same mass toward child a. Conservation of the parent's physical private stock is exact:

    sum_a pi_a [D_(P,a)+y_child(P,a)+Z_(P,a)]
      = sum_a pi_a [1-o_child(P,a)-C_(P,a)]
      = 1-o_P-y_P=d_P.

Retain the inherited overlap stocks across the split. After all splits of this level, use B unit time phases with constant rates in each phase to transfer the specified incoming amounts into the respective private endpoints. Each edge has two directed tag stocks which decrease by their respective drains; no stock is transported through another private. Nonnegativity of the remaining stocks follows from nonnegative phase amounts and the final shares. At the end of the stage, the private and tag stock shares are precisely d_S,o_S,y_S. Thus the same allocation is feasible at every level.

## 4. Exact stage capacity

For phase b and phase time u in [0,1], the private marker coefficient for a source with labels P,a is

    m_(P,a,b)(u)=D_(P,a)+sum_(l<b)(C_(P,a,l)+Z_(P,a,l))
                             +u(C_(P,a,b)+Z_(P,a,b)).

All its actual marker and transfer factors include its assigned mass M. The two capacity channels are the rates into its neighboring privates (not its own incoming rates). Into the young sibling the rate is M rho_a Z_(P,1-a,b). Into the older neighbor the rate is M rho_(second coordinate of S) C_(N,a,b). Consequently the sum of cube roots of the marker times the two rates in the stationary circular diagram is

    S_b(u)=sum_(g,tau,t,a) pi_g pi_tau pi_t pi_a
       [m_(P,a,b)(u) rho_a Z_(P,1-a,b)
           rho_(second coordinate of S) C_(N,a,b)]^(1/3).

Since the diagram's total assigned mass is 1, the unnormalized closed capacity in a full stationary stage is

    Q=sum_b integral_0^1 S_b(u)^(3/2) du.

This expression uses the actual marker within each phase, not its arithmetic mean. It is valid after the initial two refinements regardless of the initial joint state distribution. Each S_b is nonnegative, bounded and nondecreasing. All quantities are finite for the fixed witness.

## 5. Cut the ghost edge: exact finite admissible templates

Begin with one unit in a private root, two zero exterior dummies. Make the initial binary split into masses p and q. Give initial private t the stock (d_(t,t)+o_(t,t)) pi_t and the sole internal newborn overlap the two tagged stocks y_(t,t) pi_t. These allocations sum to 1. Equivalently cut the ideal diagram's older parallel ghost edge and pre-position its two directed stocks in the boundary privates. The initial newborn overlap is precisely the diagram's young edge.

At every subsequent level follow the ideal allocation and transfer scheme on the ordinary line. The sole difference is an extra private stock at each of the two exterior privates, equal to the ideal remaining incoming tag stock from the removed ghost edge. Allocate this extra at splitting to the child inheriting that missing older boundary. This preserves the exact physical private stock conservation and leaves every retained overlap allocation unchanged. During the ideal incoming transfer from the removed edge, merely re-identify that amount of the pre-positioned extra as ordinary private stock; there is no actual transfer from a dummy and no negative physical stock. The extra decreases exactly with the ideal tag stock. Every interior private has the ideal stock and every retained edge has the ideal directional stocks and transfers. In particular every source not touching the missing boundary has exactly the ideal positive-channel contributions. The two exterior sources can simply be omitted. This maintains a valid pure binary skeleton: the finite set of splits at each level can be ordered at zero elapsed time, and all indicated transfers then take place between the actual adjacent private endpoints.

The exterior privates each have assigned mass at most max(p,q)^(ell+1) after level ell. Each term in the cube-root sum is its source mass times one of finitely many uniformly bounded coefficients (including the continuous phase parameter). Omitting the two exterior sources thus lowers the stationary S_b(u) by at most a fixed constant times max(p,q)^(ell+1), uniformly in u,b. The map x -> x^(3/2) is Lipschitz on the common bounded interval containing all these sums. Summing the resulting loss across the levels gives O(1), since max(p,q)<1. Initial nonstationary levels contribute nonnegative capacity, and their number is bounded.

After L full refinements following the initial split, drain all retained overlap stocks into their respective adjacent private outputs (as ordered atoms, if desired). The removed ghost stocks were already in the exterior privates. All final output masses are exactly the assigned product masses of L+1 independent pi choices. Therefore the finite closed pure template has entropy H_L=(L+1) h(p), with h(p)=-p log p-q log q, and capacity J_L >= L Q-O(1). Since no early release was used, active mass is 1 throughout. The finite-template definition of K implies

    K >= liminf_L J_L/H_L >= Q/h(p).

This establishes the construction without introducing an infinite admissible skeleton, without optimizing over a circular geometry, and without presuming global stationarity or optimality of general templates. Transfer atoms and zero elapsed-time split orders are permitted by the pure-template definition. If using the finite-bin geometric-mean version of the capacity, approximate each phase by finite equal sub-bins; for the nonnegative linear markers the geometric-mean lower sums converge to the continuous integral by bounded convergence (a zero left endpoint is harmless). Thus the same bound follows directly from finite-bin pure recursion, without needing a stronger regularity premise.

## 6. Exact witness and verification

Take p=19/50, B=4. The full integer table of o,y, Z and the first B-1 incoming old transfer amounts is in [stationary_capacity126.py](../sims/stationary_capacity126.py). All are divided by 10^7; the last incoming amount is computed exactly from the required total. The checker verifies every share, private stock, nonnegative phase transfer, and the exact split conservation equation. It forms the 16 terms per phase using the state formula of Section 4. It then lower bounds Q by 4096 left rectangles in each phase, rounding cube roots downward at scale 10^12 by integer cube-root Newton iteration and the 3/2 power downward via integer square root. The exact root comparisons and rational weighted sums certify the lower independently of any floating optimizer. For h(p), an upper atanh-series remainder and rational upward rounding give an entropy upper.

Run:

    python3 sims/stationary_capacity126.py

Result:

    stationary four-phase cascade: exact finite-state certificate PASS
    capacity >= 184247536568389/1024000000000000
    entropy <= 132812825313/200000000000
    27 (capacity/entropy)^2 > 99/50; diagnostic: 1.9821987189238368

The last strict inequality is checked as an exact rational comparison. The decimal is only a diagnostic. The parameters were suggested by a constrained floating optimization; no claim about that optimizer is used in the proof. The result is a constructive lower theorem valid for arbitrary finite depths followed by a justified limit, not a purported solution of the entire constant. Richer stationary state rules, other split ratios, and nonsynchronous optimal templates remain open.
