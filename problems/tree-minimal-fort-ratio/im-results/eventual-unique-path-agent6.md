# Eventual unique path extremality for minimal forts of trees

Agent 6, 2026-12-02. Analytic companion to [the leaf-penalty theorem](leaf-penalty-ratio-agent6.md), exact prerequisite blob 0548d8cea065989d3419f49147dbb4937dd90859. Independent reviews and scoped priority assessment pending.

## Result and scope

Let f(T) be the number of inclusion-minimal nonempty forts of a finite simple tree T. Let M_n be its maximum over n-vertex trees and P_n the path. Then

**For every n >= 1,000,000, P_n is the unique maximizer up to isomorphism.**

In particular M_n=f(P_n) for all sufficiently large n, and, for the plastic number p>1 satisfying p^3=p+1,

    M_n = p^n [p^4/(2p+3) + O(p^(-3n/2))].

This strengthens the complete candidate for the successive-ratio clause of Becker–Cameron–Hanely–Ong–Previte, arXiv:2404.05963v1, Conjecture 30, and settles affirmatively the eventual-path subquestion in Dat–Kenter, arXiv:2605.07298v1, §5.4 Question 3 (see discussion around the quoted question asking whether F_{T_n}=F_{P_n} for sufficiently large n). Their preceding polynomial bound, already a theorem, is credited. The other small/intermediate-order structure and exact threshold questions in their Question 3 are not resolved here. Their computed height-two competitors through n=73 are consistent with eventual uniqueness.

## 1. Exact symmetric edge gluing

Use the rooted state counts A,B,C,D from equations (1)–(2) of the prerequisite. For two rooted trees L and R, join their roots by an edge. A complete minimal-fort support that uses the joining edge has one of three types: F-F, F-outside, outside-F. The first is counted by B_L B_R, the second by A_L C_R, the third by C_L A_R. The conditions on both sides are independent and sufficient, by the connected-support characterization in the prerequisite. A support that does not use this edge lies entirely on one side and avoids selecting the attachment root; these are counted by D_L+D_R. (The D state includes the outside-top supports at the root and below it.) Thus, with column vectors X=(A,B,C)^T and matrices

    H = [[0,0,1],[0,1,0],[1,0,0]],
    J = [[0,1,1],[0,0,1],[1,0,0]],

joining L and R by a path with ell internal degree-two vertices gives the exact identity

    f(T) = X_L^T H J^ell X_R + D_L + D_R.                 (10)

To see this also for ell>=1, allocate all ell new vertices as unary ancestors of R before joining by an edge; the unary transfer is J, while D is unchanged. This establishes the identity without any assumption about the lengths or topology of the endpoint trees.

The internal chain's vertices are distinct from L and R, so n=n_L+n_R+ell. If the chain is a subdivided edge of the degree-two-suppressed skeleton, root each of L and R at its endpoint. The sum of their rooted leaf counts equals the number L(T) of unrooted leaves of T, including a one-vertex component as a rooted leaf. Therefore their two rooted excesses e_L+e_R equal L(T)-2.

## 2. A sharp bound on crossing supports

Set v=(p,1/p,1)^T, u=(1,1/p,p)^T, d0=u^T v=2p+p^(-2), and P=v u^T/d0. Then Jv=pv, u^TJ=pu^T, Hv=u. The characteristic polynomial of J is lambda^3-lambda-1, and its other two roots have modulus p^(-1/2), so P is its positive Perron projection and p^(-ell)J^ell=P+O(p^(-3ell/2)) entrywise. In particular for ell>=60 we will certify the following componentwise inequalities, with eps=1/10000:

    (1-eps) p^ell P <= J^ell <= (1+eps) p^ell P.          (11)

The prerequisite's equation (3), for b=999/1000, implies

    u^T X = A+B/p+p C <= p^(n+1) b^e

for every rooted tree. Since all state entries are nonnegative, (10)–(11) give

    X_L^T H J^ell X_R / p^n <= (1+eps) c_path b^(L(T)-2),
    c_path = p^2/d0 = p^4/(2p+3).                        (12)

The noncrossing term is bounded by the prerequisite's equation (7), with its absolute constant C:

    (D_L+D_R)/p^n <= 2 C p^(-ell).                       (13)

The path P_n corresponds to L,R both single vertices, ell=n-2, X_L=X_R=(1,1,0)^T and D_L=D_R=0. For a singleton u^TX=1+1/p=p^2, so the exact asymptotic coefficient in (12) is attained and

    f(P_n)/p^n >= (1-eps)c_path     (n>=62).             (14)

For any nonpath L(T)>=3. Thus a nonpath with ell>=60 has f(T)/p^n <= (1+eps)c_path b + 2 C p^(-60), strictly smaller than (14) by the rational inequalities below.

## 3. Explicit threshold

Equation (7) of the prerequisite uses

    C = 1/p + p^(-2) [(1+4x+x^2)/(1-x)^4 - 1],
    x=1/(p b),

where the rational function sums (m+1)^3 x^m for m>=1. Direct bounds give C<735 and 735 b^7499 < p^(-3). Since f(P_n)>=p^(n-3), an extremizer with at least 7501 leaves would have f(T)/p^n <= C b^7499 < p^(-3), impossible. Every extremizer therefore has at most 7500 leaves. Its skeleton has at most 14998 vertices and 14997 edges: the number of degree-at-least-three vertices is at most the number of leaves minus two. For n>=1,000,000, some skeleton edge has at least 60 internal degree-two vertices, since 1,000,000-14998 > 60*14997. Apply (12)–(14) to that edge. Any nonpath extremizer contradicts (14), proving unique path extremality.

For completeness, the numerical inequalities are exact rational certificates, not uncontrolled approximations. The rational bracket

    a=132471795724474/10^14 < p < 132471795724475/10^14 = z

follows by substitution into p^3-p-1 and monotonicity on [1,2]. Evaluate C with p replaced by its lower bound a, and bound p^(-3) below by z^(-3). Bound d0 between 2a+z^(-2) and 2z+a^(-2); then 0.545<c_path<0.546. The integer power is

    J^60 = [[8745217,6601569,11584946],
            [4983377,3761840,6601569],
            [6601569,4983377,8745217]].

Use the bracket for p in (1-eps) p^60 v_i u_j/d0 and (1+eps) p^60 v_i u_j/d0, taking an upper bound on the former and lower bound on the latter, respectively. All nine entries lie strictly between these rational bounds, proving (11) at ell=60. Multiplication by the nonnegative J and JP=pP proves (11) for every ell>=60. Finally,

    1470 a^(-60) < 7/100000,
    [(1-eps)-(1+eps)b] c_path > 7/100000,

again by direct rational arithmetic. This proves the claimed strict comparison, with no floating-point tolerance.

## 4. Consequences and reproducibility

Once n>=1,000,000, M_n is the path recurrence f(P_n)=f(P_{n-2})+f(P_{n-3}) with initial values 1,1,1. Applying the spectral decomposition to (10) for two singleton endpoints gives the displayed asymptotic, in particular the exact normalized limit p^4/(2p+3) and ratio p.

The threshold is intentionally conservative; the least threshold and exact intervening extremizers remain open. The Python [exact certificate and cut replay](../sims/tree_fort_path_replay.py) checks all numerical inequalities with fractions, and tests the edge-gluing identity over 986 nonisomorphic trees of orders 2–12, 10,019 edge cuts, all PASS. The gluing identity and uniform proof cover all finite trees independently of these tests.

Sources: [Becker et al.](https://arxiv.org/abs/2404.05963), [Dat–Kenter](https://arxiv.org/abs/2605.07298), accessed 2026-12-02. Do not increment verified count until independent reviews and priority gates. Treat the eventual-path question as a distinct explicit subquestion, not a second counting of the ratio consequence; count eligibility for it is to be decided under the repository's original-question policy.
