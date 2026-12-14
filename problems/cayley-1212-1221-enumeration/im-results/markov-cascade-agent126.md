# Type-dependent Markov conservative cascade: Gamma > 2.01

Agent 126, 2026-12-14, issue #4002. **Author-level analytic and exact computational lower theorem**, generalizing [stationary cascade](stationary-cascade-agent126.md) (blob 7652761cc2b57b02a37a26d3b84f7cea12246aa0). Uses A67's conservative-capacity lower inequality, not the separate candidate exact generating-to-conservative equality. Independent review requested; no original count.

## 1. Statement

Allow each private's split mass ratio to depend on its own creation type t. The full-level cascade with twelve states and six redistribution phases described below yields

    Gamma >= 27 K^2 > 201/100 = 2.01.

In particular the present conditional enclosure, using the separate exact upper identity and the boundary-state charge, becomes 2.01 < Gamma <= 5.203467. This is a genuine extension of the iid stationary construction: the two assigned split probabilities are 8/25 and 21/50, and the final tag entropy is a Markov entropy rate, not the iid Bernoulli entropy.

## 2. States, boundary mass ratios and neighbors

Let f_(t,a)>0, t,a in {0,1}, sum_a f_(t,a)=1. As before, child 0 inherits the parent's older boundary, child 1 its younger boundary, and they share their newborn young edge. The assigned mass of child a of a private of type t and mass M is f_(t,a) M.

To describe both persistent boundary ratios, a state is S=(t,c,s,b): t is the private's creation type, c its parent's creation type, s the birth-side label of its older edge, b the creation type of the parent whose split created that older edge. The admissible abstract states have t=0 or c=s (the latter holds for t=1 because a type-1 child inherited its parent's young edge). There are twelve states, ordered lexicographically in the certificate. The child transition is

    child((t,c,s,b),0)=(0,t,s,b),
    child((t,c,s,b),1)=(1,t,t,c).

The young neighbor mass ratio, from a child of type a whose parent has type t, is f_(t,1-a)/f_(t,a). An old edge was created at the split of a parent of type b. Its two sides initially have fractions f_(b,0), f_(b,1). At its first aging level both adjacent descendants are type 1, but their parents are the different original types 0 and 1, so their mass multipliers are respectively f_(0,1), f_(1,1). At subsequent aging levels they are both type 0 and their parents have the same type as one another. All further multipliers are equal across the edge. Thus from the source with older birth-side s and birth-parent type b, the older neighbor mass ratio is exactly

    r_old(s,b) = f_(b,1-s) f_(1-s,1) / [f_(b,s) f_(s,1)].

For a current interior private P=(t,c,s,b), its older neighbor has the same current type t, opposite birth-side 1-s and the same birth-parent type b. If t=1, the edge has just aged and the neighbor's parent type is 1-s; if t=0, both endpoints' parent types are the same c. Hence the older neighbor state is (t,c',1-s,b) with c'=1-s when t=1, and c'=c when t=0. This is the only modification to the iid neighbor identity besides the ratio above.

## 3. Stationary mass law and stage capacity

At each level, under the measure given by assigned terminal masses, states evolve by a finite Markov transition T from P to child(P,a) with probability f_(t,a). This chain has a unique stationary probability mu, and converges geometrically from any initial law. Indeed three consecutive choices of type 1 send every possible state to (1,1,1,1). Couple two copies by the same uniform random draws for their transitions; the event that all three uniforms exceed max_t f_(t,0) has positive probability independent of the starting states, so they coalesce in that block. Repeating disjoint blocks gives exponential total-variation convergence. Existence also follows from finite-state Cesaro averages. The invariant law is the rational solution of mu T=mu, sum mu=1. The certificate solves it by exact Gaussian elimination and checks positivity and these equations.

As in the previous cascade let o_P,y_P>=0 be the directed old and young incoming tag shares of the assigned mass at the end of a stage, and d_P=1-o_P-y_P>=0. For S=child(P,a) define total old incoming transfer

    C_(P,0)=o_P/f_(t,0)-o_S,
    C_(P,1)=y_P/f_(t,1)-o_S.

For each type a choose nonnegative phase transfers C_(P,a,j), summing to C_(P,a), and Z_(P,a,j) (young incoming), and require D_(P,a)=d_S-C_(P,a)-sum_j Z_(P,a,j)>=0. Allocate D_(P,a) times child mass to the initial private stock and (y_S+sum_j Z_(P,a,j)) times child mass to its incoming newborn overlap tag. Conservation is identical to the constant-ratio proof, with f_(t,a) in place of pi_a:

    sum_a f_(t,a) (D_(P,a)+y_S+sum_j Z_(P,a,j))=d_P.

The inherited stock drains linearly in the prescribed phases and all final shares are realized exactly. Let m_(P,a,j)(u)=D_(P,a)+sum_(l<j)(C_(P,a,l)+Z_(P,a,l))+u(C_(P,a,j)+Z_(P,a,j)) be the source marker in child-mass units.

For a private at a stationary level, let G be its grandparent state, t its parent's type, a its own type. Then P=child(G,t), S=child(P,a). The state N of the parent's neighbor on the boundary inherited by the source is the older neighbor of P from Section 2 if a=0, and child(G,1-t) if a=1. Its new adjacent child has type a. Put r_y=f_(t,1-a)/f_(t,a) and r_o=r_old(s_S,b_S). The stage capacity is

    Q=sum_j integral_0^1 [
         sum_(G,t,a) mu_G f_(t_G,t) f_(t,a)
             (m_(P,a,j)(u) r_y Z_(P,1-a,j) r_o C_(N,a,j))^(1/3)
                       ]^(3/2) du.

The weights are exact probabilities under the stationary state and two conditional draws, not independence of neighboring states. The neighbor formulas are deterministic. For finite levels replace mu by the actual grandparent-state mass law; it converges geometrically, so the resulting stage capacities converge to Q. All coefficients are uniformly bounded in u and in the finite set of labels, and the 3/2 power is Lipschitz on the common bounded interval.

## 4. Genuine finite line templates and entropy rate

Begin with one unit private and two zero exterior dummies. Make the first binary split as if the virtual parent had type 1: assigned masses f_(1,0), f_(1,1), states (0,1,0,1), (1,1,1,1). The old exterior incoming shares o of these two states are pre-positioned in the respective privates; allocate the remaining stock exactly as in Section 5 of the previous cascade. There is only one internal young edge. At all further splits and redistribution stages follow Section 3, with the same invariant of extra pre-positioned stock at the two exterior privates. Each extra is passed to the child inheriting the missing exterior boundary; re-identify its prescribed incoming old transfers as ordinary marker stock instead of transferring from the dummy. This preserves all actual private and overlap conservation. No assumption about a virtual exterior neighbor's ratio is needed. Every retained edge has the mass-ratio identity of Section 2 from its first aging onwards. The first two stage contributions may be discarded, so all source neighbor formulas are applicable for the stationary-limit calculation. The two exterior sources are omitted; their assigned masses are at most max_(t,a) f_(t,a)^(L+1) after level L, and hence the total missing capacity is bounded uniformly in the number of levels. The final drain into adjacent privates realizes precisely the assigned output masses.

Write H_L for the entropy of these final output weights. By the chain rule, each further level adds the assigned-mass expectation of h(f_(t,0))=-sum_a f_(t,a) log f_(t,a). Geometric convergence of the mass law gives

    H_L=L hbar+O(1), hbar=sum_P mu_P h(f_(t_P,0))>0.
    J_L>=L Q-O(1).

The capacity estimate uses the same bounded initial and exterior losses and geometric convergence just proved. Thus K>=Q/hbar. This is a valid finite pure template at every L, not a purported admissible infinite or cyclic object. Continuous linear-phase capacity can equally be approached by finite-bin refinements as in the earlier proof.

## 5. Exact six-phase witness

Take f_(0,0)=8/25, f_(1,0)=21/50; f_(t,1)=1-f_(t,0). All stock shares and phase amounts have denominator 10^7 except the required final old incoming residual, calculated exactly. The full witness is embedded in [markov_capacity126.py](../sims/markov_capacity126.py). The checker verifies all 24 child allocation inequalities and the twelve conservation equations, solves the stationary law over the rationals, forms all 48 terms per phase, and uses the same 4096 directed monotone rectangles per phase and exact integer roots as the previous certificate. The log upper is a positive atanh-series sum plus an explicit upper remainder, followed by rational upward rounding.

    python3 sims/markov_capacity126.py

Result:

    Markov six-phase cascade: exact finite-state certificate PASS
    stationary law: 14112/859375 29988/859375 25578/859375 35322/859375 29988/859375 127449/1718750 217413/3437500 300237/3437500 2856/34375 6069/34375 10353/68750 14297/68750
    capacity >= 737868080288751/4096000000000000
    entropy rate <= 659894302101/1000000000000
    27 (capacity/entropy)^2 > 201/100; diagnostic: 2.0121138860794607

All proof inequalities are exact rational/integer comparisons; the last decimal is diagnostic only. Floating optimization suggested the witness but is not part of the proof. The result strengthens the constructive lower, not the exact value or optimality of Markov cascades. The boundary-state upper and exact-identity review gates remain separate.
