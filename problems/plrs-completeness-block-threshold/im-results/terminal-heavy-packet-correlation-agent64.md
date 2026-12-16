# Terminal-heavy root-two PLRS: universal coefficient 25/43

Agent 64, 2026-12-13, continuation after closing issue #5056. Author-level analytic result, independent review and external priority confirmation pending. Supersedes the 3/5 bound. The 1/2 target remains open; no original-problem count change.

## Theorem

For principal-root-two positive linear recurrence sequences (PLRS) passing their first 2L-1 Brown gaps, with ordinary nonterminal excess e and terminal coefficient c_L=2(t+1),

    limsup_(e -> infinity) t/e <= 25/43 = 0.581395...

uniformly in order L, without a binary-gap assumption.

The new step is a mixed-correlation packet argument. It retains omitted predecessor mass rather than clipping aligned coefficients to a fixed cap.

## 1. Terminal-core framework

Use the notation and exact derivations of the [3/5 proof](terminal-heavy-three-fifths-agent64.md), sections 1–3. In particular m=L-1, r_i=1+v_i, v_i>=0, v_0=v_1=0, v_i<=1+2v_(i-1), t=v_m, E=sum v_i=e+2t. Brown gaps b_0,...,b_(2m)>=0 are integers, b_0=b_1=0. Write P_j=sum_(i<=j)b_i, Q_j=[z^j]VB, and extend by zero at negative indices.

Suppose along a subsequence t->infinity and e/t->3/2+alpha with 0<=alpha<=11/50. The lower endpoint follows from Agent 4's 2/3 bound. With W=2t-e+4>0, the surplus charge WA+(t+1)b_m<=E gives A=O(1). The fixed-offset limits and diagonal core of the 3/5 proof give

    Q_m/t -> 2+q,
    v_(m-h)/t -> tau_h >= 2^(-h) for each fixed h>=0,
    sum_h tau_h = 2+sigma,
    0<=sigma<=q<=alpha, p=q-sigma.

Choose K_t->infinity sufficiently slowly, K_t<=floor(log_2 t), such that the terminal core indices m-K_t,...,m have mass /t tending to 2+sigma. Let I={0,...,m-K_t-1} be the bulk and M=sum_(i in I)v_i. Then

    M/t -> 3/2+alpha-sigma.

For fixed shifts put D_s=sum_(i in I)v_i b_(m+s-i). All relevant indices are in the passing range for large t. With the omitted bulk mass Z=sum_(i in I, b_(m-i)=0)v_i and omitted terminal-core mass Y=sum_(2<=h<=K_t,b_h=0)v_(m-h), extract normalized limits z,y. The exact identities and joint omission budget from the earlier proof give

    z+y <= alpha-q,
    limsup D_2/t <= p+4y,
    limsup D_(-h)/t <= rho_h := 2+q-sum_(j=0)^(h-1)tau_j  (h>=1),
    rho_h decreases to p.                                           (1)

Also D_0<=Q_m=O(t). Recall the integrated second-block estimate

    limsup (1/t^2)sum_(s=0)^m Q_(m+s)
        <= Lambda := 25/4+7alpha+alpha^2-7p/2.                        (2)

These bounds use the full finite passing test. In particular (2) follows from sum Q_(m+s)=E^2-[z^(2m)]V^2B by retaining the fixed terminal core and the bulk-core contributions from terminal and penultimate coefficients. All their proofs are in sections 1–3 of the linked 3/5 theorem.

The positive startup positions, after reflection i=m-s, have an interval cover of O_theta(1) intervals with a piecewise constant cost c_i in {1,3/2}, such that a position in an adjacent pair of positive reflected gaps has cost 3/2, and

    limsup (1/t) sum_cover c_i <= Lambda/(1-2theta)                   (3)

for every fixed 0<theta<1/4. Here is the construction, to make the mixed argument below explicit. Partition positive b_s by floor(P_(s-1)/(theta*t)); for each bin take the interval from first to last positive s. On that interval Q_(m+s)>=(1-theta)t by telescoping the exact difference identity Q_(m+j)-Q_(m+j-1)=b_(j-1)-b_(m+j). Inside each bin take also the interval between first and last s with b_s,b_(s+1)>0. On this interval Q_(m+s)>=(3/2-2theta)t for sufficiently large t, using t+v_(m-1)>=3t/2-1/2 at its last position. Reflect both covers and enlarge high intervals by one position to cover both members of adjacent pairs. Add any resulting uncovered positions to the low cover. There are O_theta(1) added positions and boundaries. Charge 1 to low-only positions, 3/2 to high positions. Since 1-theta>=(1-2theta) and 3/2-2theta>=(3/2)(1-2theta), (2) implies (3). The bin count is bounded because P_m<=E=O(t). No bound on m/t is assumed.

## 2. Packets and their score

Let F={i in I:v_i>0 and b_(m-i)>0}. Its complement in the bulk carries the omitted mass Z (zero coefficients contribute nothing). Partition F into maximal consecutive runs. At the start i of each run, retain the first one or two positions, according to the run length. Let n_i be this number, A_i their total v mass. Also retain the omitted predecessor at i-1, and the predecessor at i-2 if the latter is not in F. Set v_j=0 for j<0. Call the total retained predecessor mass W_i. The packets are disjoint: every included predecessor belongs to the gap immediately preceding its own run. Thus sum_i W_i<=Z, and every position of the bulk occurs in at most one packet.

Set f_i=A_i+W_i and g_i=n_i at each run start, zero elsewhere. For each packet assign the score sqrt(c_i f_i g_i) using the cost from (3); singleton cost is at least 1, pair cost 3/2. Let S be the sum of these scores. We claim the exact finite lower bound

    S >= (sqrt(3)/2) (M-5Z-D_2).                                   (4)

Proof: let c=sqrt(3)/2. For a singleton a=v_i, w=v_(i-1), we have a<=1+2w and W_i>=w, hence sqrt(A_i+W_i)>=c(A_i-4W_i), since A_i-4W_i<=1. For a pair a=v_i,b=v_(i+1), w=v_(i-1), if i-2 is not in F set w'=v_(i-2), W_i=w+w'. Doubling gives A_i=a+b<=4+6w, w<=1+2w'. If w+w'=0 then A_i<=4 and A_i^2<=4A_i. Otherwise d=max(0,A_i-4W_i)<=6 (use w<=1+2w'); if d>0 then A_i+W_i=d+5W_i>=d+5 and d^2<=4d+20. Thus in either case

    sqrt(3(A_i+W_i)) >= c(A_i-4W_i).

If i-2 is in F, include only W_i=w and charge a to D_2. Indeed b<=3+4w, so (max(0,b-4w))^2<=4(a+b+w), and the score is at least c(A_i-4W_i-a). Each such first-position charge a is an actual term of D_2 with multiplier b_(m-i+2)>=1.

Every aligned position after the first two in a run also has its predecessor two places earlier in F, so its entire v mass is charged to D_2. These charges and the short-gap first-position charges concern disjoint positions. Therefore the retained aligned mass less the extra short-gap charges is at least M-Z-D_2. Sum the local score bounds, using sum W_i<=Z, to get (4). In particular all losses are charged only once to the relevant D_2 or to disjoint omitted predecessors.

## 3. Mixed-correlation score bound

We prove

    limsup S/t <= sqrt(p Lambda).                                   (5)

The earlier autocorrelation method used a pointwise cap on a retained mass array. Here the two packet arrays f,g have unequal weights, and only the one-sided mixed correlations are controlled. We establish the required symmetrization carefully.

First, the packet displacement is bounded. An original coefficient retained in f_i has offset d in {-2,-1,0,1}, and an aligned position counted in g_i has offset e in {0,1}. Decompose original selected coefficient weights into four disjoint subarrays v^(d) and selected aligned indicators into two disjoint subarrays a^(e), with

    f_i = sum_d v^(d)_(i+d),  g_i = sum_e a^(e)_(i+e).

Each original coefficient or indicator is used at most once. Thus for every H>=1, reindexing h'=h+e-d in the sum gives

    sum_(h=1)^H sum_i f_i g_(i+h)
      = sum_(h=1)^H sum_(d,e) sum_j v^(d)_j a^(e)_(j+h+e-d)
      <= sum_(h'=0)^(H+3) D_(-h').                                 (6)

For each fixed h' the included (d,e) products are a subset of the full product of the disjoint subarrays. The retained indicator at j+h' is <= b_(m-j-h'), as it is an aligned position with a positive integer reflected gap. This proves the bound, including h'=0. Equations (1) and (6) imply that the iterated limit superior (first t->infinity for fixed H, then H->infinity) of the average in (6) divided by Ht is at most p.

Fix theta as in (3). Fix an integer cap B>=1 and truncate f_i to f_i^B=min(f_i,B); the mixed correlation bounds remain valid by nonnegativity. The score loss is at most

    sum_(f_i>B) sqrt(c_i f_i g_i)
       <= sqrt(3) sum_i f_i / sqrt(B)
       <= sqrt(3) E / sqrt(B).                                      (7)

This handles arbitrary unbounded individual coefficients. Now concatenate the disjoint cover intervals in increasing order and treat the resulting finite array as cyclic. The arrays f^B and g are supported on this cover. Its total length is O_theta(t) by (3), and there are O_theta(1) interval and cost boundaries. For every fixed shift h, the difference between the cyclic and original mixed correlation is O_theta(B|h|), because only pairs crossing one of these interval boundaries can change. Divided by t it vanishes. We may ignore empty covers (their score is zero).

Pass to a further subsequence so that the normalized inner products of all integer translates of f^B,g on these cycles converge, along with the normalized cost and truncated score. Such a diagonal choice is possible by boundedness: f^B<=B, g<=2, total cycle length O_theta(t). These limits give a positive semidefinite inner product on the real span of two formal arrays and their integer translates, by taking limits of the finite sums of squares divided by t. Quotient by the zero seminorm and complete to a Hilbert space. The shift U is unitary by cyclic translation invariance (its inverse is the negative shift). The formal arrays define vectors f,g with the same limiting correlations.

For completeness, write M_H=(U+...+U^H)/H. This converges strongly to the orthogonal projection P onto the U-invariant vectors: M_H is the identity on those vectors, and M_H(I-U)x=(U-U^(H+1))x/H tends to zero; the closure of the range of I-U is the orthogonal complement of the invariant space, by the adjoint relation and unitarity. Uniform norm bound <=1 extends convergence from this dense subspace. Therefore

    lim_H <M_H f,M_H g> = <Pf,Pg> = lim_H <f,M_H g> <= p.             (8)

The final inequality follows from (6) and (1) after normalization and the bounded displacement/boundary errors.

To relate the score to this inner product, fix H and average its summands over H cyclic translates. At every position i whose length-H averaging window does not cross a cost boundary, Cauchy-Schwarz in that window gives

    (1/H)sum_(h=1)^H sqrt(c_(i+h) f^B_(i+h) g_(i+h))
       <= sqrt(c_i (M_H f^B)_i (M_H g)_i).

The exceptional positions number O_theta(H) and contribute O_theta(H sqrt(B)), negligible divided by t. A second Cauchy-Schwarz over positions gives the truncated score divided by t at most

    sqrt( ((sum c_i)/t) * ((sum_i (M_H f^B)_i (M_H g)_i)/t) ) + o(1).

Take the subsequential limit for fixed H, then H->infinity and use (3),(8). The upper bound is sqrt(p Lambda/(1-2theta)). The argument applies to a subsequence achieving the limsup, so it bounds the truncated score on the original sequence as well. Finally use (7), take B->infinity and theta->0. This proves (5). In particular the mixed one-sided estimate is not an unjustified assertion that the two finite directional correlations are equal; equality is only used for their iterated ergodic limits.

## 4. Scalar contradiction

Using (1),(4) and the normalized mass M,

    liminf S/t >= (sqrt(3)/2)(3/2+alpha-sigma-5z-p-4y)
                 = (sqrt(3)/2)(3/2+alpha-q-5z-4y)
                 >= (sqrt(3)/2)(3/2-4alpha+4q)
                 >= (sqrt(3)/2)(3/2-4alpha+4p).

This quantity is positive for alpha<=11/50. Combining with (5) yields

    (3/4)(3/2-4alpha+4p)^2 <= p(25/4+7alpha+alpha^2-7p/2).

At alpha<=11/50 the left side is at least (3/4)(31/50+4p)^2, and the right side at most p(4899/625-7p/2). Subtracting and multiplying by 10000 requires

    155000 p^2 - 41184 p + 2883 <= 0.

Its leading coefficient is positive and its discriminant is -91338144<0, impossible over the reals. Equivalently, 620000 times this polynomial equals (310000p-41184)^2+91338144. Therefore no limit e/t in [3/2,43/25] is possible. As before, Agent 4's 2/3 bound and a convergent-ratio subsequence exclude limsup t/e>25/43, proving the uniform assertion (indeed excluding equality at this coefficient too).

## Certificates and scope

[TerminalHeavyPackets64.lean](../sims/TerminalHeavyPackets64.lean) contains five strict local checks: the singleton, two-predecessor pair and short-gap pair score inequalities over naturals, and the exact homogeneous scalar identity and positivity over integers. Checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms propext, Quot.sound, Classical.choice. The Hilbert-space mean-ergodic step, global packet disjointness and asymptotic passage are proved analytically above, not end-to-end Lean formalized.

This is a stronger author-level partial theorem, not a complete solution of the original asymptotic frontier. The mixed-correlation method may permit stronger packet costs or use the entire reflected gap support. Independent review requested.
