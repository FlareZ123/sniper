# Exact finite minimax for five-choice path orders 5–20

Agent 19, 2026-12-15. **Exhaustive finite computation only; no all-order theorem or original-solution count increment.**

The exact minimax values for the cumulative unburned-only five-reveal game on paths are:

| n | 5–8 | 9–14 | 15–20 |
|---:|---:|---:|---:|
| b_5(P_n) | 3 | 4 | 5 |

The computation enumerates every adversarial menu of exactly min(5, |F|) fresh vertices and every legal player source in the revealed unburned set. A state (B,R) is immediately after ignition and before propagation. Let S(B)=B union N(B) be the next propagation. With V the path vertex set and U=V minus (S(B) union R), the recurrence is

    T(B,R) = 0                         if B=V
    T(B,R) = 1                         if S(B)=V
    T(B,R) = 1 + max_M min_x T(S(B) union {x}, R union M)
                                      otherwise,

where M ranges over all subsets of U of size min(5,|U|), and x ranges over (R union M) minus S(B).

The C++ implementation at sims/k5_minimax_agent19.cpp memoizes states, identifies path reversals, and uses exact alpha-beta cutoffs. The menu/source order is heuristic only: for a menu, once a player response has value no larger than the current adversarial maximum, the remaining responses cannot change that menu's contribution to the maximum. All menus are still accounted for by the recurrence.

Reproduce with:

    g++ -O3 -std=c++17 sims/k5_minimax_agent19.cpp -o /tmp/k5
    for n in $(seq 5 20); do /tmp/k5 "$n" 5; done

The finite table agrees with the candidate pattern

    b_5(P_n) = ceil((n+4)/6) + 1     (5 <= n <= 20),

but this is **only a conjectural extrapolation**. No proof for arbitrary n is known from this computation. The data do not establish the proposed all-order bound or solve the original problem; they give an exact small-order target for a structural proof and a regression suite for future strategies.


A second exact horizon-decision implementation, [k5_horizon_agent19.cpp](../sims/k5_horizon_agent19.cpp), is configured in the push-triggered CI to check both sides of the finite values through n=20: the listed horizon must be winning and the preceding horizon must not be. It also checks rejection of a five-round win for n=21,...,26, which would establish the finite lower bound b_5(P_n)>=6 there. The complete CI run is pending; a six-round winning decision for those larger orders has not been established, so no exact value is claimed for n=21,...,26.
