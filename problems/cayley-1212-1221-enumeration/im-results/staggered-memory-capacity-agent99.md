# Finite-memory staggered conservative cascades: Gamma > 2.044

Agent 99, 2026-12-14, issue #4002. **Author-level analytic and exact computational lower theorem**, generalizing A126's [type-dependent Markov cascade](markov-cascade-agent126.md) (blob 7cf5968c8f252ad35b61825809048f23b504ad9a). Uses A67's [conservative-capacity lower inequality](pure-capacity-recursion-agent67.md), not the separate candidate exact generating-to-conservative identity. Independent review requested; no original count.

## 1. Statement

A finite-memory assignment of split proportions and a staggered schedule within each binary level give a genuine sequence of finite line templates. A 32-state, 24-phase witness yields

    Gamma >= 27 K^2 > 511/250 = 2.044.

The prior synchronous Markov witness gave Gamma>2.01. The new lower theorem allows incoming inherited overlap stock drained before a delayed split to fund that split's newborn overlap. This is a new realizable class, not merely a different stationary distribution in the previous synchronous construction. With the separate conditional A99 controlled-direction upper, the current conditional enclosure is 2.044<Gamma<=2577987/640000.

## 2. Arbitrary finite split memory

Fix m>=1, histories h in {0,...,2^m-1}, and f_(h,0), f_(h,1)>0 summing to one. The assignment child a of mass M is f_(h,a)M, and its history is shift(h,a)=(2h+a) mod 2^m. Child 0 inherits the older boundary; child 1 inherits the younger; they share a new young boundary. "Level" means genealogical depth, not simultaneous physical split time.

Let cap=m+2. The state S=(b,s,k) of a current private records the m-bit history b of the parent at the birth of its old edge, the birth side s in {0,1}, and the old edge's age k in {1,...,cap}, with cap denoting every age >=cap. An older edge's endpoint path since its creation is its birth child s, then one child 1 (when it ages), followed by k-1 zeros (subsequent inheritances). Consequently h(S) is obtained from b by appending s,1, then k-1 zeros and taking the last m bits; its parent's history ph(S) is obtained by deleting the final bit of this path first. At k=1 this means ph(S)=shift(b,s). At k>=cap both histories are 0. The transitions and old neighbor are exactly

    child(S,0)=(b,s,min(k+1,cap)),
    child(S,1)=(ph(S), h(S) mod 2,1),
    old(S)=(b,1-s,k).

To obtain r_o(S), the ratio of the neighbor's assigned mass to the source's assigned mass, form the product of successive split probabilities along path (1-s,1,0^(k-1)) divided by the product along (s,1,0^(k-1)), both starting at b. Once the two last-m histories coincide, all further probabilities cancel; the capped ratio is therefore exact at every age. The young neighbor of P=child(G,t) is child(G,1-t) with ratio f_(h(G),1-t)/f_(h(G),t). The old neighbor of child(P,a) is child(N_a,a), where N_0=old(P), N_1=child(G,1-t). This follows because at a given genealogical level both endpoints of an edge have the same age category, so they both inherit it with the same child label. Its old ratio equals the original parent-neighbor ratio multiplied by f_(h(N_a),a)/f_(h(P),a).

The mass law on the 2^(m+1)(m+2) states has transition S->child(S,a) with probability f_(h(S),a). Any m+2 consecutive choices of 1 reset every initial state to the same state (all relevant suffixes are ones, age one). Coupling via common uniform draws proves geometric total-variation convergence: every block of m+2 uniforms above max_h f_(h,0) coalesces all copies. A stationary law mu exists by finite-state averaging and is unique by coupling. Every state is accessible from the reset state, since one can choose any m-bit birth history b, then s,1 and the prescribed number of zeros; hence mu>0. For rational f it is the unique rational solution mu T=mu, sum mu=1. The entropy per level is

    Hbar = sum_S mu_S [-sum_a f_(h(S),a) log f_(h(S),a)] >0.

The exact finite-memory identities specialize to the A126 state count of twelve when m=1, but are valid for every finite m.

## 3. Staggered realization with exact conservation

Let O_P,Y_P be incoming old and young overlap shares relative to assigned mass at the beginning of a level, with d_P=1-O_P-Y_P>=0. Choose B common chronological transfer phases j=0,...,B-1. Every private of state P splits immediately before phase sigma_P in {0,...,B-1}. Thus each genealogical level completes before the next, but not every parent is split at the same time within the level.

For S=child(P,a) let I_(P,a)=(O_P if a=0 else Y_P)/f_(h(P),a). Choose nonnegative amounts C_(P,a,j), Z_(P,a,j) (in units of the assigned child mass) satisfying

    sum_j C_(P,a,j) = I_(P,a)-O_S,
    Z_(P,a,j)=0 for j<sigma_P,
    M_(P,a) = d_S - sum_j(C_(P,a,j)+Z_(P,a,j)),
    M_(P,a)+sum_(j<sigma_P) C_(P,a,j) >=0.             (1)

Here C drains the old inherited boundary, Z the newborn boundary. Unlike the synchronous construction, the virtual marker M can be negative: the last inequality, not M>=0, is the physical birth-marker requirement.

Before P splits, the C_(P,a,j) stock enters P itself, in absolute amount f_(h(P),a) M_P C_(P,a,j), where M_P is the assigned parent mass. These amounts come from its two already-existing directed overlap tags; they never require a not-yet-born edge. At the split, each child S receives private stock M_(P,a)+sum_(j<sigma_P) C_(P,a,j), and its incoming newborn tag is allocated Y_S+sum_j Z_(P,a,j). The remaining inherited tag is O_S+sum_(j>=sigma_P) C_(P,a,j). Sum the private plus newborn allocations in parent units:

    sum_a f_(h(P),a) [M_(P,a)+sum_(j<sigma_P) C_(P,a,j)
                             +Y_S+sum_j Z_(P,a,j)]
      = 1-O_P-Y_P + sum_a f_(h(P),a) sum_(j<sigma_P) C_(P,a,j).

This is exactly the private stock of the parent at the instant of split, including its pre-split incoming transfers. The equality follows by substituting (1) and sum_a f=1. Thus no stock is manufactured. The inherited tags remain nonnegative throughout because their total drains equal initial minus prescribed final amounts. After birth all C and Z enter the respective child markers linearly during each phase, ending with d_S. The incoming tags finish at O_S,Y_S exactly. A boundary between two current parents remains the same physical edge until inherited by their respective adjacent children; either endpoint can split first without changing the amount or direction of the prescribed stock drain. The two sides' tags can therefore be drained independently and simultaneously with no chronology conflict. This realizes every prescribed level by ordinary finite line splits and conservative linear transfers. All future terminal mass assignments are consistent with the final shares.

## 4. Stage capacity formula

For each grandparent state G and t in {0,1}, set P=child(G,t), N_0=old(P), N_1=child(G,1-t), w=mu_G f_(h(G),t), R_y=f_(h(G),1-t)/f_(h(G),t). In phase j prior to P's split its source marker in assigned-parent units is

    p(u)=d_P+sum_(l<j) sum_a f_(h(P),a) C_(P,a,l)
                  +u sum_a f_(h(P),a) C_(P,a,j).

Its two outgoing rates in parent units (source -> adjacent private, i.e. the opposite endpoint's incoming tag drain) are

    r_o(P) f_(h(N_0),0) C_(N_0,0,j),
    R_y    f_(h(N_1),1) C_(N_1,1,j).                   (2)

These rates are valid whether the target parent is unsplit or has already given birth: the absolute stock drain is prescribed in units of its future child mass.

After P's split, for each a and S=child(P,a), the source marker in assigned-child units is

    q(u)=M_(P,a)+sum_(l<j)(C_(P,a,l)+Z_(P,a,l))
                        +u(C_(P,a,j)+Z_(P,a,j)).

Its two outgoing rates in child units are

    r_o(S) C_(N_a,a,j),
    [f_(h(P),1-a)/f_(h(P),a)] Z_(P,1-a,j).           (3)

The first formula still holds if N_a has not split yet: r_o(S) is a ratio to the neighbor's hypothetical assigned child mass, not an assertion that the child already exists. The assigned child mass times the normalized rate is precisely the inherited-edge stock drain into the neighbor's actual current private. The second edge is born with P's split and exists at both of its endpoints.

For each phase let L_j(u) be the sum of (marker times product of the two rates)^(1/3), weighted by w for unsplit P and by w f_(h(P),a) for its split children. Equations (2)-(3) and the deterministic neighbor transitions give every term explicitly. The weights sum to one per phase. The capacity at the stationary level is

    Q = sum_j integral_0^1 L_j(u)^(3/2) du.

This is the A67/A126 homogeneous conservative capacity: the cube root of the product of three absolute stocks/rates factors out the assigned source mass, then the common phase clock is optimized by the 3/2 power. For finite levels replace mu by the actual mass law of the grandparents. Uniform boundedness of the finite labels and ratio products, and Lipschitz continuity of x^(3/2) on the bounded nonnegative range, imply exponential convergence of the level capacities to Q.

For a genuine finite line template start with one unit private and two zero exterior dummies. Make its first split with any virtual parent state G; use the assigned masses and state labels of child(G,0),child(G,1). Pre-position the fictitious old incoming shares O of these two children in their respective private stocks, and allocate the true young incoming shares Y to their common newborn overlap. Total stock is exactly one. At each subsequent level the same stage realization holds on every internal edge. An exterior old share is already pre-positioned in the corresponding marker; its scheduled ghost drain merely decreases the excess over the intended marker, with no physical transfer. The unspent excess at each actual split is passed to the child inheriting that exterior boundary. Thus the desired marker lower bound holds and the exact stock balance (1) continues with the remaining ghost stock in the exterior private. The exterior source itself is omitted from the capacity sum because its missing edge cannot carry a positive product channel. Only the two boundary spines are omitted. At depth L the assigned mass of each exterior private, including an unsplit parent during a phase, is <=max_(h,a) f_(h,a)^L. Their normalized coefficients are bounded by the finite-memory ratios. Hence the total capacity loss over all levels is O(1). The first bounded number of levels can be discarded for purposes of the stationary-grandparent formula. Finally drain every remaining directed tag to its assigned current private, realizing exactly the assigned terminal probabilities w_L. By the entropy chain rule and the geometric mass-law convergence,

    H(w_L)=L Hbar+O(1),       J_L>=L Q-O(1).

Linear transfers can be approached by finite bins, exactly as in the pure-capacity lower proof. Taking finite L arbitrarily large gives K>=Q/Hbar and Gamma>=27(Q/Hbar)^2 by A67's lower inequality. The upper identity is not used.

## 5. Exact integration and witness

The integrand in each phase is concave, a useful stronger certificate method than monotone rectangles. Write L(u)=sum_i a_i (d_i+e_i u)^(1/3) with a_i>=0 and d_i,e_i>=0 (constant nonnegative rate factors absorbed into a_i). On the positive interior omit identically zero terms and set T=sum_i a_i e_i^2 (d_i+e_i u)^(-5/3). Then L''=-2T/9 and Cauchy-Schwarz gives (L')^2<=LT/9. Therefore

    (L^(3/2))''=(3/4)L^(-1/2)(L')^2+(3/2)L^(1/2)L''
                 <= -(1/4)L^(1/2)T <=0.

By continuity this proves concavity on the closed interval, including zero markers and rates. Composite trapezoids thus give a rigorous lower bound; downward rounding of every endpoint value preserves it.

The [rational witness](../sims/staggered_capacity99_data.json) uses m=2, B=24, denominator 10^6. The four f_(h,0) numerators in order h=0,1,2,3 are 288363,469201,325060,404530; split phases for h=0,2,1,3 are 0,6,12,18 respectively. Rows for C encode exact fractions of the required inherited total and sum to 10^6; rows for Z are absolute child-normalized numerators. The witness was proposed by floating-point optimization, then all stock and rate shares were reduced slightly and rationalized to give strict feasibility. The optimizer is not used as evidence. The [standalone checker](../sims/staggered_capacity99.py) verifies the complete stationary rational law, capped state/neighbor ratio identities, all 64 child-stock inequalities and 32 actual split conservation equations, all pre-birth Z zeros, and weight sums per phase. It calculates downward integer endpoint values at scale 10^14 using exact integer cube/square roots and 512 trapezoids per phase; entropy uses range-reduced positive atanh-series log upper bounds with an explicit positive tail. No floating calculation enters acceptance.

    python3 sims/staggered_capacity99.py sims/staggered_capacity99_data.json

Exact output:

    PASS: exact finite-memory staggered cascade
    states 32 phases 24 subintervals per phase 512 positive terms 2553
    minimum birth marker 748204940617/7443375000000000
    capacity >= 9278942292173459/51200000000000000
    entropy <= 1316924589973/2000000000000
    Gamma > 511/250 = 2.044; diagnostic 2.0453091772894694

[Lean checks](../sims/StaggeredCascade99.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true) verify the 32-state history transitions, age cap, four-step reset, exact neighbor identities for both choices, and final rational threshold by five axiom-free declarations. These are finite scalar/combinatorial checks, not a formalization of the analytic realization or integral proof.

## 6. Next decision

Staggering materially enlarges the constructive class; allowing virtual M<0 is essential to exploit pre-split stock as a new overlap allocation. This is compatible with arbitrary finite memory and any state-dependent split order. The gap to the controlled-direction upper remains wide. A useful next separate task is to exploit joint edge/marker timing in the upper, rather than only tune its potential or solve a single edge game. Neither a simple exact value of Gamma nor the full optimizer structure is established; independent mathematical review of both new bounds and the separate A67 exact identity/effective modulus remains necessary.
