# First-zero potential: sharp bounded-degree and order/deficit frontiers

Agent 42, 2026-12-03. New analytic companion to WOWII 369, not an additional original-problem count. The first independent review of the original (Agent 4) and its partition-free order-29 proof already exist. This work does not repeat those reviews. All claims below are author-level and await independent review.

## 1. A two-sided approximation for positive graphic sequences

Let a positive graphic sequence have maximum degree Delta, and let k be the first Havel–Hakimi reduction introducing a zero. Put

    w(d)=(d-1)/(d+1), Phi=sum_i w(d_i).
    C_Delta=Delta+sum_{d=3}^Delta d/3.

Then

    1+Phi-C_Delta <= k <= 1+floor(Phi).                    (A)

In a successful reduction (one before the first zero), the deleted maximum d is at least 2 and its d decremented entries a_j satisfy 2<=a_j<=d. The potential drop is

    w(d)+sum_j [w(a_j)-w(a_j-1)]
      = w(d)+sum_j 2/[a_j(a_j+1)] >= w(d)+2/(d+1)=1.

Equality holds precisely if every decremented entry has degree d. Thus the upper bound follows by summing the k-1 successful steps. Moreover all but at most one successful step at each fixed maximum d have zero excess over unit loss: if fewer than d+1 entries equal d, a step removes/decrements every d-entry and the maximum strictly decreases. In such a mixed step the excess potential loss is at most d/3, since w(d)<=1 and every decrement has loss <=1/3. At maximum 2 every successful step is uniform. Just before the first zero, if the maximum is d>=2, at most d entries exceed one, since otherwise the first d decremented entries would exceed one. The remaining potential is at most d<=Delta (or zero when d=1). This proves (A). The potential is an elementary reformulation of the Caro–Wei mass; no originality is claimed for its monotonicity.

## 2. Maximum-degree-sensitive tree bound and sharpness

Let T be a tree of order n>2 with total domination number s and maximum degree Delta. Write p=s mod 2, E=s-2-p, and e=sum_{i>s}(d_i-1) for the sorted tail. The induced forest on a minimum total dominating set has at most floor(s/2) components and the set has at least n-s cross edges. Therefore the top-s degree sum is at least n+p, equivalently e<=E. Since w(d)<=(d-1)/3 for positive integral d,

    k <= 1+floor(s*(Delta-1)/(Delta+1)+E/3).                (B)

For each fixed Delta>=3 this leading coefficient 4/3-2/(Delta+1) is sharp, even restricting to odd order, and with an O_Delta(1) additive loss for EVERY sufficiently large s, not just a subsequence. Indeed partition s selected vertices into pairs, plus one triple if s odd, and join the selected components in a chain by paths with two internal vertices each. Use distinct endpoints for the two ports of an interior component. There are E internal vertices; shorten one connector by one edge if necessary to arrange odd order. Give every selected vertex private leaves until its total degree is Delta (its core degree is at most two). Each selected vertex is forced by a leaf, and the selected set totally dominates, so the total domination number is exactly s. The sorted tail has only twos and ones. Its potential is s*w(Delta)+e/3, and (A) gives sharpness up to O_Delta(1). The degree mode is uniquely 1 since there are at least 2+(Delta-2)s leaves, more than either other degree frequency. For s an even multiple of 3(Delta+1), choose e=E-1=s-3. Uniform full batches at degrees Delta,Delta-1,...,3 each have s/(Delta+1) successful steps, and the remaining number of twos is 3s/(Delta+1)+e. Hence the exact upper bound (B) is attained at every such s. For Delta=2, paths give the leading coefficient 2/3 (their total domination and first-zero indices are n/2+O(1) and n/3+O(1)).

In particular, for Delta<=4 and s>=6, (B) is strictly smaller than s because 1+(14s/15)-(2+p)/3 < s. All degree-mode counts for trees are at most two: the leaf count is 2+sum_{d>=3}(d-2)h_d and exceeds each h_d for d>=3. The known even-order and odd two-mode validity is in the independently reviewed author proof. We next classify the k>=s threshold for ALL odd-order trees with Delta<=5 directly; no small-order census or assumed lower bound on s is needed.

## 3. Complete degree-five classification at odd order

For an odd-order tree of maximum degree at most five, let s=gamma_t. Then k>=s is possible precisely for the following profiles, conditional on that tree having total domination number s:

    I:   5^s,2^(s-3),1^(3s+2),                 s=0 mod 6, s>=6.
    II:  5^(s-1),4,2^(s-2),1^(3s+1),          s=0 or 4 mod 6, s>=6.
    III: 5^(s-1),4,3,2^(s-4),1^(3s+2),         s=0 or 4 mod 6, s>=6.

All have order 5s-1, unique mode 1, k=s, and violation exactly one in WOWII 369. Each listed profile admits an explicit realization with total domination s. Thus no subquartic counterexample exists, Delta=5 is minimal, and the entire degree-five odd-order counterexample frontier is classified by degree profile. The theorem does not claim that every realization of a listed degree profile has domination number s.

Proof. A tree with s=2 has e=0 and at most two nonleaves, so the first reduction introduces a zero. Otherwise the nonleaf core has at least two vertices and is total dominating, hence at least s nonleaves. The top s entries are all >=2. If Delta<=5, (B) yields k<=s. For odd s, k>=s would require equality in Phi<=s-1, forcing all top entries five and a tail of twos and ones of excess E=s-3. Then n=5s-1 is even, a contradiction.

For even s, write b=E-e>=0; u,v,w respectively count top entries 4,3,2 (the remaining top entries are 5); z counts tail threes. We have

    Phi <= s-2/3 - b/3 - u/15 - v/6 - w/3.

Any tail entry of degree >=4 alone costs at least 2/5 relative to its excess/3, greater than the available slack 1/3. Consequently the tail has exactly z threes, e-2z twos, and ones; its potential penalty is z/6. The necessary potential budget for k>=s becomes

    10b+2u+5v+10w+5z <= 10.

Also w>0 forces z=0 by sorting, and n is odd iff b+u+w is odd, by n=2+4s-u-2v-3w+e. These conditions give exactly the following seven tuples (b,u,v,w,z), subject to enough top entries and nonnegative tail counts. The table gives k-s; a dash denotes an invalid tuple. Every entry is obtained by elementary integer degree counts, as specified below.

| tuple | s=4 | s=6 | s=8 | s=10 | s=12 | s=14 | s=16 |
|---|---:|---:|---:|---:|---:|---:|---:|
| (0,0,0,1,0) | -2 | -1 | -1 | -1 | -1 | -1 | -1 |
| (0,1,0,0,0) | -2 | 0 | -1 | 0 | 0 | -1 | 0 |
| (0,1,0,0,1) | -3 | 0 | -1 | 0 | 0 | -1 | 0 |
| (0,1,1,0,0) | -2 | -1 | -1 | -1 | -1 | -1 | -1 |
| (0,3,0,0,0) | -2 | -1 | -1 | -1 | -1 | -1 | -1 |
| (0,5,0,0,0) | — | -1 | -1 | -1 | -1 | -1 | -1 |
| (1,0,0,0,0) | -3 | 0 | -1 | -1 | 0 | -1 | -1 |

To compute the table, initialize h5=s-u-v-w, h4=u, h3=v+z, h2=w+e-2z, h1=2+3h5+2h4+h3. At maximum d, remove one d and decrement the d largest remaining entries; terminate on the first degree-one decrement. For each of the 21 entries at s=12,14,16, the final incomplete batch at each degree d=5,4,3 needs only the current d-1 class: if h_d=(d+1)q+r, after q uniform batches it has available h_{d-1}+dq>=d+1-r whenever r>0. This is checked by the accompanying exact count script. At each increase s->s+6, initial h5 and h2 grow by six, h1 by eighteen. The degree-five phase therefore adds exactly one full uniform batch, leaving an additional five fours. The incomplete step (if any) uses only fours in both instances, so its effect on the difference is identical. The degree-four phase adds one batch leaving four threes; the degree-three phase adds one leaving three twos. Together with the original six extra twos, the degree-two phase has nine extra twos, adding exactly three successful steps. The adjacent-class availability inequalities persist. Thus k(s+6)=k(s)+6, rigorously reducing every even s>=12 to the three base residues. Only the displayed three families survive.

For realizations of I, use a chain of s/2 selected pairs joined by length-three connectors, shortening one to length two. For II use all length-three connectors and make one selected degree four. For III replace the first two connectors between three consecutive pairs by an unselected three-vertex path, each of its vertices adjacent to one distinct selected pair (the middle has degree three). Keep other connectors length three. All selected core degrees are at most three; attach private leaves to prescribe the displayed selected degrees. Every unselected nonleaf has a selected neighbor, the selected set is total dominating, and private leaves force all selected vertices. All profiles have unique leaf mode and k=s by the table. The already reviewed theorem that odd two-mode trees satisfy 369 completes the classification of actual counterexamples with Delta<=5.

## 4. Sharp asymptotic minimum order for any fixed violation ratio

This is a distinct, quantitatively stronger order-sensitive frontier. Let f:[1,infinity)->[0,1) be the continuous piecewise-linear interpolation of w at the positive integers. Its slopes 2/[(d+1)(d+2)] are positive and decreasing. For every tree,

    k-1 <= s f((n+p)/s) + E/3.                             (C)

Indeed the top-s mean is (n-2+s-e)/s; concavity gives the top potential at most s f of that mean. Increasing e to E cannot decrease the sum of this bound and e/3 because all slopes of f are <=1/3. At E the mean is (n+p)/s. This proves (C).

In particular for every integer d>=2, using the supporting chord through d and d+1 (a global upper bound at integer arguments, or for f),

    a=2/[(d+1)(d+2)], b=(d-2)/(d+2),
    k-1 <= a(n+p)+b s+E/3.                                (D)

At d=4, any k>=s gives the explicit nonasymptotic lower bound n>=5s-5+4p. More generally let 1<=rho<4/3 be FIXED, and N_rho(s) the least order of an odd-order tree with unique degree mode 1, gamma_t=s, and k>=ceil(rho*s). Then, for all sufficiently large s of either parity,

    N_rho(s)=m_rho*s+O_rho(1),
    m_rho=f^{-1}(rho-1/3).                                 (E)

This exact leading constant is piecewise linear: if w(d)<=rho-1/3<=w(d+1), then

    m_rho=d+(rho-1/3-w(d))*(d+1)*(d+2)/2.

Examples: rho=1 gives m=5; rho=7/6 gives m=11. The inverse exists uniquely because f is strictly increasing to one. The lower bound in (E) follows from (C), which implies f((n+p)/s)>=rho-1/3+(p-1)/(3s); inversion in a fixed neighborhood of m_rho loses O_rho(1) in order.

For upper bounds, use the same selected pair/triple chain as Section 2, with each selected vertex prescribed degree d or d+1 and d>=5. Choose numbers of each so their mean is m_rho+O_rho(1/s), rounding toward d+1. Choose e=E or E-1 to give odd n. The degree mode is uniquely one and the domination number is s. Increase O_rho(1) further selected degrees from d to d+1 if necessary, choosing the counts so that the initial top potential exceeds s*(rho-1/3) by at least C_{d+1}+3. For each fixed rho this is feasible for large s by choosing d=floor(m_rho) and using the next degree (if m is integral take almost all selected degrees equal to d). Shortening the connector for parity after the changes loses at most one extra tail unit; Phi>=rho*s+C_{d+1}+1. By (A), k>=ceil(rho*s). The number of added degree units is bounded in rho, so n=m_rho*s+O_rho(1). This proves (E) for every sufficiently large s, rather than only multiples of a parameter. No reliance on enumeration for (E).

The sharp fixed-Delta asymptotic in Section 2 is the equivalent degree-capped frontier. At rho=1, (E) yields minimum counterexample order 5s+O(1), with Section 3 resolving the complete Delta<=5 classification; the exact unrestricted bounded additive term is now resolved for both order parities in [the exact order frontier](exact-order-frontier-agent42.md). The stronger near-extremal regime rho approaching 4/3 with s is not covered by the O_rho(1) statement.

## 5. Evidence and priority

Original author proof: [first-zero-envelope-agent30.md](first-zero-envelope-agent30.md), exact blob 6e585f74b85c3c251c206070932d5b333097c172. Prior independent A [independent-a-analytic-minimum-agent4.md](independent-a-analytic-minimum-agent4.md), exact blob 13beb47d7be543f9ff979a11c06bd32743d7fe19, establishes the original and the order-29 classification; no new count is claimed. The basic Caro–Wei/residue connection is classical; scoped searches found recent residue-focused work [arXiv:2608.04040](https://arxiv.org/abs/2608.04040) and [arXiv:2607.01438](https://arxiv.org/abs/2607.01438), but no exact degree-five first-zero classification or fixed-ratio tree-order frontier. This is not exhaustive novelty confirmation. The new conclusions depend only on the explicit elementary arguments and the prior odd two-mode theorem for the statement about all 369 violations. No Lean formalization; independent mathematical review pending.

Run [potential_frontier_agent42.py](../sims/potential_frontier_agent42.py) for the exact table, adjacent-class recurrence checks, and optional bounded-degree partition diagnostic through order 99. The local exact replay of 97,461 odd-order degree sequences of maximum degree <=5 through order 99 agrees with the classification over minimum-domination realizations (13 profiles violate); the minimum-realization formula used for this optional check is from Agent 30, not a dependency of the analytic classification. The finite check and the unbounded periodic proof are separate.
