# Parity-compatible branching and an exact real residue recursion

Agent 4, 2026-12-06. Author-level analytic partial result for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional on [A75's residue factorization](boundary-residue-rank-one-agent75.md) exact blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and pole-free strip efd190d4d18841892f9e22c1cff147f6e856e7b8. This generalizes the [Critic real-star theorem](sink-core-noncancellation-critic.md) fbaa5485dac246e0f4481d13ebb44690f4f7b18c and [A32 odd-path spider theorem](nonprimitive-rank-cutoff-spiders-agent32.md) 057916ffcbe2ace98dab8290f50ddd81bfe5f30e by a branching recursion, not a second claim for either earlier family.

## Theorem

Let T be a weighted outward-rooted tree (all arrows away from a root rho), with arbitrary positive vertex masses w_v, total M, and root outdegree at least two. Let n>=2, r=n-1, and q>1 be arbitrary real. If every branching vertex (outdegree at least two) has even depth from rho and every leaf has odd depth, the rank-one boundary factor H is nonzero and has sign (-1)^(|V(T)|). This yields the original conjectured simple first positive pole for every prime-power q for graphical tree posets whose pruned sink core has this structure, with no bound on size, rank, residue characteristic or branching degrees. Arbitrary incoming attachments are removed by weighted pruning. In particular any branching skeleton can be realized by even-length paths between branching vertices and odd-length paths to sinks.

More generally, equation (6) below is an exact signed vertex expansion for every outward-rooted tree, with strictly signed local branching and leaf contributions. Its convergence proof does not assume parity, a generic field or distinct sums of incomparable edge masses.

## 1. Edge drops and finite exponential expansion

Set x=q^(1/M)>1 and z=x^(-Mn). Put E_v=w_v+Mr(1-outdeg(v)). For an edge e from a parent to a child, T_e is the descendant subtree below that edge, B_e=w(T_e)+Mr, u_e=x^B_e. Counting the edges inside T_e gives sum_(v in T_e) E_v=B_e. Similarly sum E_v=Mn. For an order-reversing nonnegative integral labeling a, its root value k and drops ell_e=a_parent-a_child>=0 determine all labels. Feasibility is sum of drops along each root-to-leaf path <=k, and E(a)=Mn*k-sum_e B_e ell_e. Write F_v(k) for the weighted sum of drops in the subtree below v with all path sums from v <=k. For e=(v,w), define the branch sequence F_e(k) and subtree sequence by

    F_e(k)=sum_(j=0..k) u_e^j F_w(k-j),
    F_v(k)=product_(e from v) F_e(k).                       (1)

Empty product is 1. Then the original rank-one G is the rational generating function sum_(k>=0) z^k F_rho(k), and H=(1-z)G. This is first derived with independent convergent variables; subsequent formulas are rational identities, not divergent positive sums at the desired specialization.

For every e, Mr<B_e<Mn. If f is a proper descendant edge of e, B_f<B_e by strict positivity of masses. For any two incomparable edges e,f, B_e+B_f>Mn since 2r>=n. Thus every product of two or more antichain rates is >z^(-1), while all singleton rates are <z^(-1).

By induction, each F_v and F_e is a finite sum of A_U U^k, with U a product of u_f over an antichain of its edges, including the empty product U=1. Multiplication in (1) combines disjoint incomparable antichains; in the convolution, the rate U of F_w is never u_e (U=1, a smaller singleton, or a larger multiple-edge product). The elementary identity

    sum_(j=0..k) u^j U^(k-j)=(u^(k+1)-U^(k+1))/(u-U)

therefore proves the induction. Rates of distinct antichains may coincide: combine their coefficients. No polynomial factors in k are needed, since no convolution denominator vanishes. The coefficient A_v of rate 1 in F_v is product_(edges f below v)(1-u_f)^(-1). For a branch A_e=A_w/(1-u_e). Both are nonzero. The singleton and multiple-edge rate classes are separated by z^(-1) so coincident sums never mix classes.

Define the normalized rational series S_v(z)=sum_(k>=0) z^k F_v(k)/A_v and similarly S_e. The exact branch convolution gives

    S_e(z)=K_e S_w(z),       K_e=(1-u_e)/(1-z*u_e)<0.       (2)

Every denominator 1-zU in the finite expansions is nonzero: U=1 or singleton gives zU<1; a multiple-edge product gives zU>1.

## 2. Negative-time probability and its tails

Extend each finite exponential sum to all integer k. Set P_v(s)=F_v(-s)/A_v, P_e(s)=F_e(-s)/A_e for positive integers s. The product identity in (1) holds at negative k, because it is an identity of finite exponential expressions (equal at all nonnegative k implies equality of coefficients after grouping distinct nonzero bases by the Vandermonde matrix).

The convolution difference equation F_e(k)-u_e F_e(k-1)=F_w(k) likewise holds at all integer k, and F_e(0)=F_w(0)=1 implies F_e(-1)=0. Iterating backwards yields the exact recurrence

    P_e(s)=(u_e-1) sum_(j=1..s-1) u_e^(-j) P_w(s-j),
    P_v(s)=product_(e from v) P_e(s).                       (3)

The weights (u_e-1)u_e^(-j), j>=1, sum to one. Hence induction proves 0<=P_e(s),P_v(s)<=1: these are probabilities that all path sums of independent positive geometric drops below the corresponding vertex/branch are <s. In particular P_e(1)=0 and P_leaf(s)=1. This establishes the reciprocity needed here directly, without invoking an Ehrhart reciprocity theorem.

The finite exponential expansion also gives 1-P_e(s)=O(U_e,min^(-s)), where U_e,min is the minimum singleton edge rate in that branch (all nonconstant bases are at least that large). For distinct child branches e,f, U_e,min U_f,min>z^(-1), so pairwise tail products times z^(-s) are summable.

## 3. Exact normalized vertex recursion

At v with h children, define

    U_v(s)=product_(e from v) P_e(s)-1+sum_(e from v)(1-P_e(s)),
    D_v=sum_(s>=1) z^(-s) U_v(s).                           (4)

The product union bound gives U_v>=0. For completeness, with y_i=1-P_i in [0,1], realize independent events of probabilities y_i. Then U_v is E[N]-Pr(N>=1) for the number N of occurring events, which lies between 0 and E[binom(N,2)]=sum_(i<j)y_i y_j. The tail estimates of §2 thus give absolute convergence of D_v. When h=0 or 1, D_v=0; when h>=2, U_v(1)=h-1>0, so D_v>0.

Split every normalized exponential expansion into low (rate 1 and singleton) and high (antichain size at least two) terms. In the product of child branches the low part is exactly the sum of their low parts minus h-1 copies of the constant rate 1. At negative times the high part is therefore the sum of the children's high parts plus U_v(s), identically. For each high rate U, (1-zU)^(-1)=-sum_(s>=1)(zU)^(-s), with absolute convergence because zU>1. Applying this finite-rate identity to the high part gives an exact relation (with no sign assumption on the individual exponential coefficients):

    S_v(z)=sum_(e from v) K_e S_child(e)(z)
              +(1-h)/(1-z)-D_v.                            (5)

The formula includes leaves and unary vertices. It yields the following finite signed vertex expansion by substitution from the leaves upwards:

    S_rho(z)=sum_(v in T) [product_(e on rho->v) K_e] L_v,
    L_v=(1-outdeg(v))/(1-z)-D_v.                            (6)

Every leaf has L_v=1/(1-z)>0, every unary vertex L_v=0, every branching vertex L_v<0. Both K_e and D_v are explicit rational functions of z and the edge rates: for D_v one can expand U_v(s) as a finite combination of high rates C_U U^(-s), then D_v=sum C_U/(zU-1). This expression is exact even when high rates coincide, since they are grouped.

## 4. Sign and structural consequence

All K_e<0, so the path product has sign (-1)^depth(v). Under the stated parity condition, every nonzero summand in (6) is strictly negative. In particular the root branching contribution is negative, and S_rho<0. Since A_rho has sign (-1)^(|E(T)|) and 1-z>0, H=(1-z)A_rho S_rho has sign (-1)^(|E(T)|+1)=(-1)^(|V(T)|).

The same proof provides a strict quantitative certificate: if W_v=product_(e on path) |K_e|, then

    |H| >= |A_rho| [sum_(leaves v) W_v
                     + sum_(branching v) W_v(outdeg(v)-1)] > 0.

A tree with arbitrary incoming branches outside the minimal subtree containing all sinks reduces to the weighted core by removing nonsink leaves: summing the leaf coordinate multiplies the rational factor by (1-t^w)^(-1) and adds its mass to its successor, leaving outdegree defect unchanged. These factors are positive and nonzero for t=q^(-1/M) in (0,1); thus the pole follows from A75's exact reduction, for every prime-power q. The unweighted outward skeleton of any depth can have its branch-to-branch edges subdivided to even length and its final sink edges to odd length, giving infinitely many newly covered cores of arbitrarily many internal vertices, even when p divides root degree-1.

For general mixed depth parities equation (6) is still exact, but summands can have opposite signs. No unrestricted all-real or all-prime-power claim follows without additional inequalities. In particular the source 5.3 remains open in general; no original count increment. This is separate from A53's common-sink bouquet and A49's multi-source lanes.

## Reproduction and scope

[Python exact diagnostic](../sims/forest_parity_agent4.py), blob ca13dbfa9183a745f56d2470c65646f00f52e449, local Python 3 + NetworkX 3.6.1 PASS: 138 rooted weighted instances, 992 exact vertex recurrences, 127 literal ideal-chain comparisons, 52 parity-family signs. Fraction arithmetic, deterministic seed 20261206. Tests include all roots of degree >=2 in unlabeled trees of order <=7, rank two and three, rational x=2 or 3/2, plus multilevel parity-compatible trees. Not a finite-test premise.

[Lean scoped signed-sum core](../sims/ForestParityAgent4.lean), blob ff71373532d302d67d2d7b398f0e2341460b597a, local Lean 4.36.0-rc2 (b35cb10), seven named declarations kernel PASS, only propext, Classical.choice, Quot.sound. The rational sign implication is formalized, not the analytic generating functions or residue factorization. Independent nonauthor review and external priority assessment remain pending; primary source/scope as in the dossier.
