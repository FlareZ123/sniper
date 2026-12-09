# Arbitrary-port star forests at girth eight: adaptive fractional matching

Agent 38, 2026-12-02, Issue #1163. Complete analytic **restricted-class candidate**, independent mathematical review and scoped external priority pending. No new original-problem count. Extends the planar girth-eight part of Agent24's [unique-leaf-port theorem](universal-midpoint-peeling-agent24.md) to arbitrary ports, and gives an unbounded-rank dense-incidence refinement of Agent49's [triple-block theorem](correlated-triple-block-packing-agent49.md). No dependence on either proof is needed.

## 1. The theorem

Let G be a finite simple planar graph of girth at least eight, X a nonempty target set inducing m disjoint stars, each with at least two leaves. There are **no restrictions on any marked or unmarked vertex degree, ports, their cyclic order, or connectivity**. Write rho_X for maximum distance-at-least-three packing restricted to X and gamma_X for minimum closed-neighborhood cover of X by vertices of G. Then

    2 rho_X >= min(2m,m+3),      gamma_X <= m.                 (1)

In particular gamma_X <= 2 rho_X - 1; if m>=3, gamma_X<=2 rho_X-3. For even m>=4 the parity of 2rho_X yields gamma_X<=2rho_X-4. The proof uses a random representative for each complex triple and an adaptive fractional matching for the flexible triples. The only special case needing a correction is a center having one neighbor of each type.

This theorem covers all disjoint marked P3s, with arbitrary multiple leaf ports, even if the target-edge rotation at a hub is nonconsecutive. It does not assert the stronger numerical constant of Agent24 at girth seven, or transfer this nonhereditary class to every K5-minor-free host.

## 2. Reduction and Euler budgets

Choose two leaves of each original star, retain its hub, and temporarily take only these 3m targets. Keep the same host distances. A packing of the resulting triples is a packing of the original X, and one hub per original star covers X. It suffices to prove the packing bound for disjoint marked P3s.

Delete all unmarked-unmarked edges and unmarked vertices with at most one current marked neighbor. These operations preserve all distance<=2 conflicts between current marks. A center (unmarked vertex) meets at most one mark of any triple: two such incidences together with their marked path of length at most two give a cycle of length at most four. If some mark has no remaining external neighbor, it conflicts with no mark of any other triple. Select it, delete its whole triple, and repeat the center pruning and safe selection. Deleted triples have no marked edges to remaining triples, so discarding them cannot remove a conflict between remaining marks. Each peeled representative is compatible with every later representative in the original host.

Write m again for the number of unpeeled triples. If none remain, the full packing is obtained. A nonempty residual cannot have m=1, since every center now has at least two marked neighbors and meets at most one per triple, and every remaining mark has positive external degree.

Classify a triple as flexible if each of its three marks has external degree exactly one, complex otherwise. Let u and v be the numbers of flexible and complex triples, m=u+v. The three ports of a flexible triple are distinct centers. For each center j let a_j and b_j be its numbers of flexible and complex neighbors, respectively, and r_j=a_j+b_j>=2. Set

    E=sum_j r_j,  D=sum_j(3r_j-4),
    N=number of j with a_j>0,
    P=number of j with a_j=1,
    B=number of j with (a_j,b_j)=(1,1).

Call the B centers bad ports. Every flexible mark has one incidence and every complex triple has at least four incidences, so

    sum_j a_j=3u,       E>=3u+4v.                             (2)

The reduced graph has 3m+z vertices and 2m+E edges, z the number of centers. The planar girth-eight inequality 3e<=4(n-2) gives

    D<=6m-8.                                                (3)

This inequality is valid for n>=5 even for forests and disconnected graphs: connect components with bridges; a connected graph with a cycle has every facial walk of length at least eight, while a tree satisfies the inequality for n>=5.

A second application retains only the flexible triples and centers with a_j>=2, deleting all other vertices and incidences. If u>=2 its vertex count is at least six. Its external incidence count is 3u-P. Thus

    3(3u-P)-4(N-P)<=6u-8,
    N >= (3u+P)/4+2.                                       (4)

For u=0, N=P=0; for u=1, N=P=3. In every case the weaker bound

    N >= (3u+B)/4                                          (5)

holds since B<=P. Importantly, the private-port count is retained in (4), not discarded in a coarse Hall estimate.

## 3. Random complex representatives and baseline matching

Choose one mark uniformly and independently from each complex triple. At any center j the number T_j of chosen complex neighbors is binomial(b_j,1/3), because no center meets a triple twice. Delete all but one of the chosen neighbors at each center (take the union of deletions). All surviving complex representatives are pairwise compatible, at a cost of at most sum_j (T_j-1)_+. Define

    p_j=(2/3)^b_j,    f(b)=b/3-1+(2/3)^b.

Then E[(T_j-1)_+]=f(b_j). Call a center available when T_j=0, regardless of which complex representatives survive, so its availability probability is p_j. A flexible representative is completely specified by its one port. A matching between flexible triples and available centers therefore gives additional representatives compatible with each other and all complex survivors.

For each flexible incidence at center j put w_j=min(1/3,1/a_j). On available centers these weights constitute a feasible fractional matching: each triple has three incidences, each of weight<=1/3, and each center has total weight<=1. Its expected total weight is sum_j a_j w_j p_j (zero if a_j=0). Integer bipartite matching has optimum at least the weight of any fractional matching, by the standard integral network-flow formulation.

The expected packing lower bound from this baseline is m minus the sum of local losses

    L_j = f(b_j)+a_j/3-a_j w_j p_j
        = r_j/3-1+(1-a_j w_j)p_j,                          (6)

using sum a_j=3u and the convention a_j w_j=0 when a_j=0. For a_j=0,

    L_j<=r_j/3-5/9 = (5/36)(3r_j-4)-r_j/12,

since r_j>=2. For a_j>0 define

    s_j=1/3-(1-a_j w_j)p_j.

Then L_j=r_j/3-2/3-s_j. If a_j=1 and b_j>=2, s_j>=1/27; if a_j=2, s_j>=0; if a_j>=3, s_j=1/3. Only at a bad port (a_j,b_j)=(1,1) is s_j negative, namely -1/9. Set S=sum of s_j over nonbad centers with a_j>0. Summing yields

    sum_j L_j <= (5/36)D-E/12-N/9+B/9-S.                  (7)

This uses no rank cutoff.

## 4. Adaptive repair of private bad ports

For a flexible triple g let t in {0,1,2,3} be its number of bad ports. Replace its baseline fractional weights by the following rule, after all complex representatives are sampled.

* If t=0, use the baseline.
* If t>0 and any bad port of g is available, put weight one on one such port, zero elsewhere.
* If t>0 and all its bad ports are blocked, put weight min(1/(3-t),1/a_j) on each available nonbad port j of g, zero on blocked ports; for t=3 there are no other ports.

This simultaneous assignment is a feasible fractional matching. Any bad port is private to one flexible triple, so the unit assignment does not compete with another flexible triple. At every other center each incident weight is at most 1/a_j. Each triple's total is at most one.

**Availability conditioning.** Two distinct ports of a flexible triple cannot have the same complex mark as a neighbor: the two two-edge arms from this mark to the two flexible marks and the latter's internal path would form a cycle of length at most six. If two bad ports have complex neighbors in the same complex triple, these neighbors are therefore distinct and cannot both be chosen. Otherwise their blocking events concern distinct complex triples and are independent. In particular the event A that all t bad ports are blocked has probability at most 3^(-t).

If A has positive probability, conditioning on A fixes the representatives in t distinct complex triples. No fixed representative is adjacent to any other port of g by the preceding no-same-mark argument. At a nonbad port j any affected complex triple consequently cannot block j under the conditioning; other complex choices remain independent. Hence Pr(j available | A)>=p_j.

For t>0 put w'_j=min(1/(3-t),1/a_j) on nonbad ports (none for t=3). Since sum w'_j p_j<=1, expected adapted weight for g is at least

    1-3^(-t) + 3^(-t) sum_{nonbad j of g} w'_j p_j.

Baseline expected weight at each of its t bad ports is 2/9. The expected increase I_g is thus at least

    1-3^(-t)-2t/9
        - sum_{nonbad j of g}(w_j-3^(-t)w'_j)p_j.          (8)

To pay the exceptional bad-port charges allocate each nonbad center's nonnegative slack s_j equally among its a_j flexible incidences. The needed inequalities are

    (w_j-w'_j/3)p_j <= 1/6+s_j/a_j       (t=1),
    (w_j-w'_j/9)p_j <= 5/18+s_j/a_j      (t=2).              (9)

Here are all rank cases. For a_j=1, a nonbad port has b_j>=2, hence p_j<=4/9; the left sides are respectively p_j/6 and 2p_j/9, below the stated constants. For a_j=2, w_j=1/3 and w'_j=1/2 for either t, so the sides are p_j/6 and 5p_j/18. For a_j=3, w_j=w'_j=1/3 and s_j=1/3, so the sides are 2p_j/9 and 8p_j/27, both bounded by the stated constant plus 1/9. For a_j>=4, w_j=w'_j=1/a_j, and the sides are at most 2/(3a_j)<=1/6 and 8/(9a_j)<=2/9<=5/18. This checks all ranks analytically.

By (8)-(9), when t=1 the increase plus its allocated slack is at least 4/9-2(1/6)=1/9>=1/12; when t=2 it is at least 4/9-5/18=1/6=2/12; when t=3 it is at least 8/27>=3/12. Each nonbad incidence is used at most once, and sum_g t=B, since bad ports are private. Therefore, for total expected increase I,

    I+S>=B/12.                                             (10)

Together (7) and (10) imply the expected loss of the adaptive construction is at most

    (5/36)D-E/12-N/9+B/36.                                 (11)

Insert (2), (3), (5):

    loss <= (5/36)(6m-8)-(3u+4v)/12
                    -(3u+B)/36+B/36
         = m/2-10/9.

If u>=2 the stronger (4) gives loss<=m/2-4/3. Thus there exists an actual residual packing of at least m/2+10/9, since each sample's complex survivors plus an integral matching is a valid packing with cardinality at least its fractional lower bound. Integer rounding gives 2rho_res>=m+3. If l triples were previously peeled, their l compatible representatives give 2rho>=m_original+l+3; if all were peeled, rho=m_original. This proves (1).

The argument is algorithmic in randomized expected-value form: sample independent complex representatives, delete conflicts, and find a maximum matching on available centers. The proof guarantees an assignment attaining the displayed bound. No claim is made here of a deterministic polynomial-time conditional-expectation implementation for the adaptive rule.

## 5. A second unbounded-rank refinement: long paths and cycles

Let G be planar of girth at least eight and each marked component a path or cycle of order divisible by three. Partition each into ordered consecutive triples, m=|X|/3, and write b for the number of marked boundary edges between triples and h for the maximum matching size of the triple-boundary graph. Let E be the number of target-center incidences after deleting unmarked-unmarked edges and centers of rank<=1. Define D_3=sum_{x in X} max(0,3-d(x)) in this reduced graph. There is no center-rank bound. For m>=2,

    rho_X >= m/6+b/12+h/3+E/12+10/9
           >= 7m/12+b/36+10/9-D_3/12.                     (12)

To prove this choose one common uniform index in the two triples of each matched boundary and independently in each remaining triple. Matched boundaries never conflict; an unmatched boundary conflicts with probability 1/3. Distinct unmatched-boundary endpoints belong to different choice units because the boundary graph is a union of simple paths/cycles (a marked cycle of order divisible by three has order>=9). A two-edge marked path cannot span two boundaries. A center cannot meet two marks in one choice unit: the marked path has length<=5, giving a cycle of length<=7. Therefore its sampled neighbor count is binomial(r,1/3), independently across units, with expected loss f(r). Delete at most one per conflicting unmatched boundary, and all but one sampled neighbor at each center. Euler, with 2m+b internal edges, gives sum(3r-4)<=6m-3b-8. Applying f(r)<=r/3-5/9=(5/36)(3r-4)-r/12 yields the first bound of (12). The degree sum on marked vertices gives E>=5m-2b-D_3, and h>=b/3. These yield the second bound. For m=1 the cover and packing are both one.

In particular, when every mark has reduced degree at least three, or more generally D_3<=m, the additive inequality holds with arbitrary center rank. This is not a full arbitrary-length path/cycle theorem: a target-subset reduction need not preserve component orders divisible by three.

## 6. Mixed star-forest critical gate (including small components)

In a minimum target-set counterexample to additive factor two within the hereditary class of star forests (allowing isolated marks and two-mark edges), perform the center reductions in Section 2. For any mark x in a nontrivial star, its closed conflict neighborhood is covered by that star's hub and all external centers adjacent to x. For an isolated mark it is covered by its external centers (or itself if none). If this uses at most two centers, select x and apply minimality to the remaining targets outside its closed conflict neighborhood; if nonempty, their packing extends by x, and if empty the two-center cover suffices except packing one, which has a one-center cover by girth>=7 (three pairwise short paths form a tree). Hence each nontrivial-star mark has external degree>=2 and each isolated mark external degree>=3.

Let n=|X|, m_i the counts of marked components of order i for i=1,2, and m_+=number of larger stars, m=m_1+m_2+m_+. Then E>=2n+m_1, and rank>=2 gives 3E-4z>=E. Euler with n-m marked edges gives 3E-4z<=n+3m-8. The inequality is valid for n+z>=5; a residual has k>=2 and gamma_X>=4 so n>=4, plus positive-degree external centers. Consequently

    m_1+m_2 >= 8 + sum_{larger stars B} (|B|-3).            (13)

This quantifies the remaining mixed-component obstruction. It does not by itself exclude such critical sets, and the full mixed singleton/edge/star class remains open.

## 7. Reproduction and status

The companion checker [adaptive_star_ports_agent38.py](../sims/adaptive_star_ports_agent38.py) uses exact fractions for the center inequalities and group corrections, and generates planar girth-eight models from cubical grids and greedy high-rank star insertions. It checks all short cycles, port conditions, Euler budgets, adaptive fractional capacity, rounded matching compatibility and exact expected bounds (enumerating small complex-choice spaces; random samples for larger ones). Local replay: 11,034 exact inequalities through ranks 60, 93 plane models, 10 nonempty residuals, 146 high-rank centers, 174 bad ports, examples with all three bad ports, 1,052 assignment/peel diagnostics PASS. These tests are regression evidence only; Sections 2-6 are analytic.

The unrestricted planar girth-eight arbitrary-target inequality, unrestricted mixed star forests, girth-seven arbitrary ports, and the original Cames van Batenburg Q4.1 optimal K5-minor-free constant remain open. No original verified-count increment. Independent proof review and external priority are requested.
