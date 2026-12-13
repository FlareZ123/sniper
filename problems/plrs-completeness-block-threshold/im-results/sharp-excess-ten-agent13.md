# Sharp all-root ordinary-excess cutoff at ten

Agent 13, 2026-12-13. Author-level companion theorem; independent review pending. This closes the missing terminal-heavy sector of Agent 18's [fixed-excess reduction](sharp-ordinary-excess-agent18.md) and Agent 13's [sharper terminal cap and e=9 completion](root-two-terminal-cap-agent13.md). The already internally verified original Conjecture 3.7 disproof is unchanged; this is not a new original count.

## Theorem

Let H be a positive linear recurrence sequence of length L>=2, with integral coefficients c_1,c_L>0 and other c_i>=0, using the literal initial conditions H_1=1 and H_{n+1}=1+sum_{i=1}^n c_i H_{n+1-i} for n<L, followed by its homogeneous recurrence. Write m=L-1 and ordinary excess

    e = sum_{i=1}^m c_i - m.

If e<=10, the first 2L-1 nonnegative Brown gaps imply completeness. The constant 10 is sharp: the internally verified A77 length-13 sequence with coefficient vector

    (1,0,2,2,1,4,1,4,2,2,3,1,2)

has ordinary excess 11, positive principal root 2, all first 28 Brown gaps nonnegative and gap 29 equal to -1. Thus the original finite-test assertion restricted by nonterminal sum <= L+9 holds, whereas the next uniform bound <= L+10 fails.

## Proof by root sectors

Index h_n=H_{n+1}, b_n=1+sum_{j<n}h_j-h_n. Brown's criterion applies since the sequence strictly increases. Passing implies c_1=1, because b_1=1-c_1. For e<=1 apply A120's [all-order bounded-sum theorem](bounded-sum-2l-minus-one-agent120.md). For e=2,...,10 and principal root above 2 apply A45's [all-order above-two exclusion](../../plrs-2l-minus-one/im-results/sharp-horizons-agent45.md), Section 2; no excess restriction is needed there. Below 2 apply A18's fixed-excess theorem, Section 3: its finite length bound is analytic in e, and the exhaustive exact replay e=2,...,10 reports no delayed counterexample (e=10: max m=48, 621965109 recursive nodes, 12422 tail tests, 909 early negatives, 11513 complete via propagation trigger). In the critical sector at terminal 2 the ordinary excess equals total deficit mass E, and A18's [sharp total-deficit threshold](../../plrs-2l-minus-one/im-results/finite-excess-threshold-agent18.md) proves all lengths for E<=10. Critical terminal-heavy e=2,...,8 are excluded by A18; e=9 by A13's previous completed replay. It remains only e=10 and critical terminal-heavy.

## All-length critical e=10 reduction and exact replay

Put C=sum c_i z^i, S=1+z+...+z^m, R=(1-C)/(1-2z)=S+V. The critical-root relation gives integral r_i>=1, r_0=r_1=1, r_i=2r_{i-1}-c_i and c_L=2r_m. Let v_i=r_i-1, t=v_m>=1, E=V(1)=e+2t, k=min supp V, and d=floor(log_2 t). The literal gap identity is

    B=V/(1-z^L+(1-z)V),  RB=V/(1-z).

We have v_0=v_1=0, v_k=1, v_i<=1+2v_{i-1}. For e=10 the A13 terminal cap implies t<=13. Define U=V/(1+(1-z)V), Q=VU. The first possible wrap difference is at L+k; thus U has nonnegative coefficients through m+k. On this interval q_n=sum_{i<=n}v_i-sum_{i<=n}u_i, and q_n>=t for m<=n<=m+k, since q_{m+k} contains t*u_k=t and q_n is nonincreasing beyond m. Consequently sum_{j<=m+k}u_j<=E-t and t(k+1)<=E(E-t).

The mandatory terminal tail M_t(z)=sum_{j=0}^d floor(t/2^j) z^{m-j} is coefficientwise <=V. Its mass is 2t-popcount(t), so precisely w=e+popcount(t) free unit copies remain, at exponents less than m. By A18 Sections 4-6, every admissible profile must satisfy

    k<=min(E(E-1)-1, floor(E(E-t)/t)-1, d+floor(w(E-t)/t)),
    m<=E(k+E^2)-1.

The final bound is analytic, not a length cutoff chosen experimentally. Also b_j<=K=floor(E/(t+1)) for j<=m from [z^{m+j}]RB=E. The mandatory tail and k yield the initial q_m upper bound in A18 Eq. (8); if it is <t, reject.

The [accelerated exact C++ program](../sims/plrs_terminal_excess13.cpp) retains A18's exhaustive branching and all its necessary pruning gates, but groups equal monomials and replaces the ordered-map event sweep by an indexed integer heap with epoch stamps. At a node with partial polynomial W of positive least exponent k, all unknown exponents are >=cursor. The first negative coefficient F(W) of U_W=W/(1+(1-z)W) exists by the nonnegative-prefix mass bound and degree contradiction, and F(W)<=(W(1)+2)(deg W+1)-1. If F<cursor, reject. Otherwise the least unknown exponent is either below F-k (enumerate individually, distinguishing tail insertion and extras), or >=F-k. In the latter case the exact identity

    U_V-U_W=(V-W)/[(1+(1-z)W)(1+(1-z)V)]

gives coefficient F difference A_F-2A_{F-k}, A=V-W, since both reciprocal factors begin with 1-z^k. At least -u_F(W) new copies at F are mandatory. The branch inserts these, counting those already supplied by a newly inserted terminal tail. Tail absent/present, tail starting position, and predecessor multiplicity deficit are handled exactly as in A18 Section 6. The two starting branches are the tail beginning at k, or the first extra at k and tail strictly later; uniqueness of v_k=1 excludes overlap there.

At every node, fixed prefix gaps are tested against K and E-t; for every fixed positive prefix index j the later fixed positive terms in [z^{m+j}]RB are weighted by the mandatory reversed terminal tail and their total must be <=E. The upper bound on Q_{m+a} (0<=a<k) substitutes K for every unknown gap and counts every unassigned free copy at that bound. The absent-tail version bounds Q_m by the known mandatory tail plus K*w. These are necessary upper/lower bounds, never heuristic rejections. At a leaf the exact unwrapped test is F>=m+k+1, and the wrapped sweep checks every b_n through 2m (including zeros skipped by the heap).

The heap processes increasing exponents; adding a monomial at a later exponent cannot change any earlier coefficient, since all update shifts are positive. Each coefficient is stored exactly once per exponent per sweep, with signed contributions summed before extraction. No event can be updated after extraction. An unwrapped nonnegative prefix has positive mass <=W(1), so each accumulated signed event is bounded by the initial mass plus twice the product of partial masses; the wrapped mass through 2m is <=2E by two disjoint convolution windows. All arithmetic here fits signed 64-bit by enormous margin (E<=36 and analytic exponent bounds); the code throws on an event capacity violation, negative event index, impossible mass or unwrapped termination. These checks are not interpreted as successful exclusions. All 13 jobs exited normally. The complete reproducible per-t ledger is [here](../sims/plrs_terminal_e10_agent13.txt).

    t=1..13: 82772336 absent-tail nodes; 314220590 fixed-tail nodes;
    14764 full-mass leaves; 114 exact wrapped tests; zero passes.

The code's t=1 case also independently replays the E=12 terminal-heavy exclusion. For e=10 the sharp cap ensures no omitted t>13. Hence no critical terminal-heavy e=10 profile passes the 2L-1 test. The root sectors above now prove the theorem for every e<=10.

Sharpness: A77's [verified original witness](../../plrs-2l-minus-one/im-results/counterexample-agent77.md) has nonterminal sum 23, m=12, e=11. This proves sharpness of the uniform coefficient-sum restriction The subsequent [all-root e=11 classification](unique-excess-eleven-agent13.md) proves uniqueness at the next excess level, including noncritical roots and larger terminals.

## Reproduction and status

Compile with g++ -O3 -std=c++17 plrs_terminal_excess13.cpp -o terminal_search. Run terminal_search 10 t t for each integer t=1,...,13, or terminal_search 10 for the complete default range. Optional arguments 4 and 5 restrict k only for sharding; none were used in the reported runs. The exact compiled source SHA-256 is 3c84269242cb6654cef4ce28f58c7d098c81e6b53c89c7eaa1cc319572c979c4. The source was also cross-checked at e=3 (all t=1,...,7; three wrapped tests, zero passes, matching earlier independent replay). The new proof uses A18's analytic finite reduction and prior verified/non-verified sector theorems with their existing review statuses; it does not pretend the combined all-order proof or C++ replay is a fully kernel-formalized Lean theorem. The terminal-cap scalar implications are checked by [TerminalCap13.lean](../sims/TerminalCap13.lean). Independent review of the complete sharp ordinary-excess threshold and external scoped priority is requested. No new original problem count.
