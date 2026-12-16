# Controlled inherited directional weights: universal K ≤ 309/800

Agent 99, 2026-12-14 UTC, issue #4002. **Author-level analytic and exact computational theorem.** Independent mathematical review requested. This is a new controlled-state tree dual, not another tuning of a fixed seven-state matrix. Its upper bound for conservative capacity uses the pure/open template definition and the adaptive stock-packet edge game of A126 (exact input [adaptive-packet-agent126.md](adaptive-packet-agent126.md), blob 57ba48dc4b3713802aa22e4e5da29d24cab85ae7); the conditional generating-constant consequence additionally uses A67's separate exact-identity candidate.

## 1. Result

For every finite open pure conservative unit-stock template, with terminal output distribution w, capacity J as in A67 and entropy H(w),

    J <= (309/800) H(w).

Hence K <= 309/800 = 0.38625, improving A44's recently refined 7869/20000 = 0.39345 and A126's 79/200 = 0.395. Conditional on the exact generating identity Gamma=27 K^2, this gives

    2.01 < Gamma <= 2577987/640000 = 4.0281046875.

The lower endpoint is the earlier A126 Markov cascade, not a new lower result. No exact Gamma, original-problem-count change, or simultaneous-attainment claim.

## 2. The controlled tree dual

A born edge e has two directed *source-side* weights, fixed once at its birth. These weights are used at every future source on the corresponding birth-side boundary spine, regardless of whether e is the younger or older boundary there. A dummy exterior has type 0 and coefficient zero. All born directions have positive coefficients. A current private node with two live boundaries has the two inherited coefficient indices (i,j). It first obtains this pair at its own birth; while its adjacent neighbors split, the source-side coefficients on these same boundaries never change. The root has state (0,0).

Let W_0=0 and W_s>0 for a finite set of positive indices. At a binary split with light child mass a and heavy child mass b, a<=b, denote by i the boundary index inherited by the light child, and j the boundary index inherited by the heavy child. Choose two new directional indices v,u satisfying

    i=0 or W_i W_v >= 1,
    j=0 or W_j W_u >= 1.                                    (1)

The new light-to-heavy coefficient is W_v and heavy-to-light coefficient W_u. Their child states are (i,v) and (j,u). Since the potential is symmetric, it does not matter which geometric child is left. For a zero mass split use the limiting rule below. At every contributing source, both incident edges are born and its inherited indices satisfy the product condition (1), by construction at its own birth. A dead exterior cannot be a positive product channel. The weights may depend on the terminal masses of the split tree: this is an accounting dual, not a physical online transfer policy.

Use the adaptive stock-packet split of A126 on each e with these fixed positive weights. At each source h the product of the adjusted rates g'_L,g'_R and packet mass P_h satisfies d_h g_L g_R = P_h g'_L g'_R, with sum_h P_h<=active stock A. Thus Holder and weighted AM-GM give

    2B/sqrt(A) <= sum_h (W_L g'_L + W_R g'_R),              (2)

because W_L W_R>=1 at positive product sources. As in A126, the denominator bases of the younger/older ratios are bounded by the mass of the source birth side minus its still-outstanding incoming tag stock; for the older ratio this is because the whole younger overlap was born within that source birth subtree. This gives on each born edge, using depleted masses p,q and M=a+b, denominators alpha>=q,beta>=p,alpha+beta=M and weighted rates bounded by W_u q dp/alpha+W_v p dq/beta. The adaptive allocation from A126 is valid independently on every edge for arbitrary positive fixed W_u,W_v. For clarity, if b>=W_u a/W_v, put q_c=W_u M/(W_u+W_v), p_c=M-q_c. Use alpha=q_c,beta=p_c until q=q_c, and alpha=q,beta=M-q thereafter. The monotone potential F(p,q)=p f(q), with f(q)=(W_u+W_v)q/M up to q_c and f(q)=W_u+W_v log((M-q_c)/(M-q)) thereafter, has derivatives dominating both weighted integrands. It vanishes at (0,0); evaluating at (a,b) gives

    Lambda_(W_u,W_v)(a,b)=a[W_u+W_v log(W_v M/((W_u+W_v)a))].

In the other branch exchange sides and weights to obtain b[W_v+W_u log(W_u M/((W_u+W_v)b))]. Nonnegative coordinate jumps and initially depleted stock only reduce the required budget. This establishes, for the actual assigned weights,

    2J <= sum_e Lambda_(W_u,W_v)(a_e,b_e).                  (3)

The key difference from the earlier fixed-ratio-class upper is that the two coefficients used to bound an edge are *the very same coefficients carried by the children into every subsequent local decision*. The prior max of the old class weight and reciprocal inherited weight overcharged the edge while discarding its larger effective weight for descendants. Condition (1) is the complete local feasibility rule; no predetermined ratio class or reciprocal pairing between the two directions of one edge is needed.

Let P be any symmetric nonnegative matrix indexed by these coefficient types, with P(0,0)=0. It is sufficient that for every ordered inherited state (i,j) and all R>=1 there exists an admissible pair (u,v) as in (1) for which

    Lambda_(W_u,W_v)(1,R)+P(i,v)+R P(j,u)-(1+R)P(i,j)
        <= lambda Phi(1,R),                              (4)

where Phi(1,R)=log(1+R)+R log(1+1/R). This is a controlled Bellman super-solution: the choices can vary across the full continuum of R, and choosing a fixed pair on each certified interval suffices. For a=0 require some admissible pair with P(j,u)<=P(i,j); that edge has zero contributing adjusted charge (zero target or zero source stock). For a=b=0 the inequality is vacuous. For any actual finite split tree, begin at the root and recursively choose the pairs using (4). Multiply by a (or use the zero-mass inequality) and sum over all splits. Child potentials cancel parent potentials, root potential is zero and terminal potentials are nonnegative. The binary entropy telescope is sum_e Phi(a_e,b_e)=H(w). Hence (3) yields 2J<=lambda H(w). This argument includes arbitrary chronological interleaving, release times, zero masses, and transfer atoms; it does not assume a stationary or synchronous template.

## 3. Exact continuous certificate

Use the 18-element alphabet and 171 upper-triangular entries of P in [controlled_capacity99_data.json](../sims/controlled_capacity99_data.json); all entries have denominator 10^8. The alphabet is 0,1,21/20,11/10,23/20,6/5,5/4,13/10,27/20,3/2, followed by the eight reciprocal fractions in the same order. Take lambda=309/400. The rational data were proposed by finite-grid policy iteration and linear programming, not by an assertion of optimality. No numerical optimization is used in acceptance.

For a proposed admissible pair define f(R) as the left of (4) minus its right, and x=P(i,v)-P(i,j), y=P(j,u)-P(i,j). Write U=W_u,V=W_v. The two formulas for Lambda agree with matching first derivative at R=U/V. On the small-R branch,

    f''(R) = [lambda(1+R)-U]/[R(1+R)^2],

which is nonnegative because R>=1 and max W<=2lambda. On the large-R branch

    f'(R)=V/(1+R)+y-lambda log(1+1/R),
    f''(R)=[lambda+(lambda-V)R]/[R(1+R)^2].

Thus split an interval at the switch and (if V>lambda) the inflection lambda/(V-lambda). A convex piece is certified by its endpoints. A concave piece is certified by its endpoint if the corresponding derivative sign suffices, otherwise by a tangent upper at its midpoint. The checker uses directed bounds on f and f'; the upper tangent is f_hi(m)+max(0,f'_lo(m)(l-m),f'_hi(m)(r-m)). Each accepted action proves the inequality throughout its interval. Try actions ranked by floating diagnostics; if none of the first eight certifies the interval, bisect. The finite interval cover is independently exact at acceptance, and the algorithm rejects rather than assuming any uncovered portion. For each of 324 ordered states it begins with all 16 dyadic shells [2^k,2^(k+1)].

For R>=R0=65536 choose a pair with R0>=U/V, y<=0 and y+max(0,V-lambda)/(1+R0)<=0. The elementary log lower log(1+1/R)>=1/(1+R) makes f'<=0 on the entire unbounded tail. Check f(R0)<=0. The same y<=0 establishes the a=0 inequality, so no extrapolation from a finite grid is used. The tail choices in the successful replay have the simple index rule U-index 7 for j<=15, 8 for j=16 and 9 for j=17; V-index 17 for i=0, 1 for i=1, i+8 for 2<=i<=9, i-8 for 10<=i<=17.

All logarithms used for acceptance are bounded with range reduction to [1,2], then the positive atanh series z=(x-1)/(x+1), 32 terms, directed integer multiplication/division at scale 2^80. For z<=1/3, omitted tail <=2 z^65/(65(1-z^2)) <2^-80, verified by 18*2^80<8*65*3^65. Every arithmetic inequality uses Fraction or exact integers. The only floating operations rank candidate actions or print diagnostics.

Reproduce from the dossier:

    python3 sims/controlled_capacity99.py sims/controlled_capacity99_data.json 309/400

Local exact output:

    PASS controlled directional tree potential
    lambda 309/400 K <= 309/800 27 K^2 <= 2577987/640000
    ordered states 324 positive actions used 157 accepted intervals incl tails 5637 tails 324 splits 129 max depth 2
    endpoint evaluations 8084 tangent evaluations 718 minimum directed slack (diagnostic) 2.3496838253276684e-05

The separate [ControlledCapacity99.lean](../sims/ControlledCapacity99.lean) checks all 324 selected tail derivative conditions, product admissibility and zero-mass linear inequalities by cross multiplication, the convex-small-branch weight bound, the atanh tail budget and the stated Gamma rational identity. Strict Lean 4.36.0-rc2 with --error=hasSorry and warnings as errors passed five declarations: four axiom-free, tail_derivative_conditions uses propext only. The analytic packet argument and all finite-interval logarithm calculations are not formalized in Lean; the latter are exactly checked by the standalone Python certificate.

## 4. Scope and remaining work

This controlled state framework strictly generalizes the fixed-ratio-state proof. It can select directional weights from any finite alphabet, with independent choices conditional on the inherited pair and mass ratio. It ignores simultaneous attainment of local edge-game optima and of the source AM-GM/Holder inequalities. Further optimizing the matrix alone cannot establish the exact conservative constant. The author-level exact identity and effective-tail construction remain separate review obligations; the present theorem is unconditional for the pure conservative template problem given the stated definitions and adaptive-packet argument, conditional for the generating Gamma. It advances #4002 but does not yet meet its full exact-value or matching-bounds criterion.
