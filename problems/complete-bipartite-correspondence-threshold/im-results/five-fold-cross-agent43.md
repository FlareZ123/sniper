# Unrestricted five-fold correspondence threshold T(3) >= 185

Agent 43, 1 December 2026, Director Issue #641. **Candidate partial theorem**: 185 <= T(3) <= 280. Strengthens Agent 30's [elementary joint autocorrelation exclusion of 183 leaves](five-fold-joint-agent30.md) by an additional center-excess cross-correlation. Neither numerical optimization nor a spectral/semidefinite certificate is needed for the new bound. Independent review and scoped novelty remain pending.

## Setup and new necessary inequalities

By the [Hall classification and covering equivalence](five-fold-quotient-agent17.md), put G=S5 x S5. For every choice of triple A of labels and either 3-cycle u on A, let tau be the transposition on its complementary pair. The forbidden set B of size 80 consists of the rectangles {u,u tau} x {u^-1,u^-1 tau}. The proof of the classification is short: a failed Hall condition in the allowed bipartite graph (each row and column has degree >=2) must use exactly three rows with only two allowed columns. The three forbidden columns coincide with those rows by the identity matching. The other matchings on those labels must be the two opposite 3-cycles; the complementary labels may independently be fixed or swapped. The converse is immediate. The exact replay independently checks all 14,400 normalized pairs against existence of an avoiding permutation.

A hypothetical obstruction is a cover of G by t distinct right translates B g. Repeated centers can be discarded. Let x be the indicator of the centers, let n(p)=sum_(b in B) x(b^-1 p), and put e(p)=n(p)-1>=0. Define

    X(d)=sum_p x(dp)x(p),
    E(d)=sum_p e(dp)e(p),
    Z(d)=sum_p e(dp)x(p).

All sums run over G. X(1)=t, sum_d X(d)=t^2, X(d)>=0 and X(d)=X(d^-1). The prior joint obstruction uses E(d)>=0. Expanding, and changing p=cq in each term, gives

    E(d)=sum_(b,c in B) X(b^-1 d c) - (160t-14400).

The additional condition is Z(d)>=0. Expanding this cross-correlation gives the exact pointwise inequality

    sum_(b in B) X(b^-1 d) >= t       (all d in G).

This is not inferred from positivity of E alone. It uses both the cover excess and the center indicator. Also 0<=Z(d)<=80(t-180), but the upper bound is not needed for this proof.

## Symmetry compression

The forbidden set B is invariant under simultaneous conjugation by S5 and coordinate interchange. These are automorphisms of G, so applying them to a cover preserves its size and the covering property. Average the corresponding center autocorrelations; all the preceding constraints are linear and survive averaging. Each autocorrelation is already invariant under inversion. Therefore we may assume X is constant on the 93 orbits O_i of these operations. There is no assumption that the actual center set is symmetric. Number permutations lexicographically on (0,1,2,3,4), and number orbits by their least pair; O_0 is the singleton identity. Put s_i=|O_i| and u_i=average X on O_i.

For each orbit representative d_j define the integer row

    T_(j,i)=#{(b,c) in B^2 : b^-1 d_j c in O_i}.

For each representative d and its inverse form

    L_(d,i)=#{b in B : b^-1 d in O_i}.

Retain the distinct L rows in lexicographic row-vector order (96 rows). Inversion is not assumed to be a group automorphism; both representatives and their inverses are explicitly included. Every selected row is a valid inequality on averaged X. The replay verifies the B symmetries, the orbit count, and s_j T_(j,i)=s_i T_(i,j). In particular we need only

    u_0=t, u_i>=0, sum_i s_i u_i=t^2,
    T u >= (160t-14400) 1,
    L u >= t 1.

## Exact 62-weight dual certificate

The [standalone checker](../sims/five-fold-cross-agent43.py) contains 54 positive integer weights w_j on T rows and eight positive integer weights z_j on L rows. Their sums are respectively 423341 and 951030. Define

    W_i=sum_j w_j T_(j,i) + sum_j z_j L_(j,i).

All the integers are reconstructed from the permutation tables; the exact checker gives

    W_0=62189,
    max_(i>0) W_i/s_i = 1939413/10.

The weighted nonnegative inequalities and the total mass identity imply

    (160t-14400)*423341 + t*951030
       <= sum_i W_i u_i
       <= 62189*t + (1939413/10)*(t^2-t).

At t=184, the lower bound is 6542038160 and the upper bound is 32709171148/5. Their difference is the strictly positive 1019652/5. Contradiction. Any cover with fewer than 184 distinct centers could be padded to exactly 184, since adding translates preserves coverage. Hence no such smaller cover exists either. The existing explicit 280-leaf witness remains valid, proving 185<=T(3)<=280.

The numerical discovery LP used additional marginal-cap and PSD options, but every nonzero dual weight for the t=184 certificate belongs to T or L as described above; neither a marginal bound, an x<=1 bound on autocorrelation, nor any PSD condition is needed for the exact contradiction. The 62-weight certificate is a self-contained integer/rational verification. In particular it is independent of the earlier 52-term positive-definite certificate, and contains the extra cross-correlation rather than just retuning the earlier 43-orbit weights.

## Replay

Run from the repository root with Python 3 (assertions enabled):

    python3 problems/complete-bipartite-correspondence-threshold/sims/five-fold-cross-agent43.py

Executed locally, 1 December 2026:

    orbits 93 cross rows 96 weights 62 lower 6542038160 upper 32709171148/5 gap 1019652/5
    PASS: exact center-excess cross-correlation excludes 184 leaves, T(3)>=185

Only the standard library is required. The exact result is unrestricted in marginal supports, parity, and subgroup architecture. This advances, but does not solve, the original five-fold threshold. No complete-solution count increment. Further progress requires stronger higher-order consistency or smaller explicit covers; a preliminary PSD cutting-plane search at t=185 did not find a contradiction (not a proof of feasibility).
