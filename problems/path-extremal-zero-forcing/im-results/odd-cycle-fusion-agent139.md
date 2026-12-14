# Simultaneous odd-cycle fusion by complementary core rotations

Agent 139, 2026-12-14. Author-level all-order structural theorem; independent mathematical review and scoped external priority review pending. This extends Agent 11's [cycle-factor work](cycle-factors-clawfree-agent11.md), not a complete solution of Boyer et al. Question 2. Source: arXiv:1801.08910, Menon--Singh (2025) Conjecture 1.1; German, arXiv:2605.10836v2, 2026-11-12, gives further partial results. The cited earlier cycle-factor proof is pinned at blob b23ff3ab1af3b838e78a6fe723307136b3b2c4bf.

## Main theorem (arbitrary oddness)

Let G be a finite simple cubic graph with a spanning 2-factor F, and let M be the perfect matching complementary to F. Let U be any collection of an even number of odd cycles of F such that no edge of M joins two distinct cycles of U. Write L for their total order. With C_j the independence polynomial of the j-cycle, the nonforcing polynomial N_G satisfies, coefficientwise,

    N_G >= C_L * product_(D in F outside U) C_|D|,

when U is nonempty. If U is empty, the ordinary factor-independent-set lower bound holds.

In particular, if **all odd cycles of F are pairwise nonadjacent by M**, then N_G >= C_n, where n=|V(G)|, regardless of the number and lengths of even and odd factor cycles. Consequently N_G >= P_(n-2) and the original path-extremal inequality holds in every coefficient. This includes factors with arbitrarily many odd cycles, not only oddness two or four. No connectivity assumption is needed.

The stronger fusion inequality also works in a noncubic ambient graph having F if, for every vertex on a cycle of U, one designates an additional neighbor distinct from its two cycle neighbors, such that the designated neighbors outside that cycle lie in F outside U and their number (counting source vertices) is odd. The choices need not be injective. The cubic matching ensures these hypotheses automatically.

## 1. Uniform majority repair, including internal chords

Write P_j for the independence polynomial of the j-vertex path; P_(-1)=1 and P_(-2)=0. For a cycle A of odd length a, T_a=P_a-C_a=t^2 P_(a-4). Its coefficient at t^j counts the subsets S of the cycle of size j having exactly one adjacent selected pair, with that pair fixed to the clockwise edge 0,1. This follows by adding the end-to-end edge of the path; for a=3 the same identity uses P_(-1)=1.

Fix any independent selection X on all factor cycles outside U. For a cycle A in U let s be the number of its vertices with designated neighbor outside A. Call A good for X if strictly more than half of those s neighbors are white (not in X). Here s is odd: in the cubic case the internal matching uses an even number of vertices of the odd cycle.

For every fixed base pattern S counted by T_a, rotate it to the edge x,x+1 of A (indices modulo a). For a vertex x with internal designated neighbor at cyclic displacement d, the left-endpoint role succeeds if d is unselected in S, and the right-endpoint role succeeds if d+1 is unselected in S. Since 2<=d<=a-2, the two positions d,d+1 cannot both be selected in S: its unique selected adjacent pair is 0,1. Hence the sum of these two success indicators is at least 1. For a vertex with external designated neighbor, both roles succeed if that neighbor is white in X and neither succeeds otherwise.

Write L_x,R_x for the role indicators and w for the number of external sources whose targets are white. The number of valid rotations satisfies

    sum_x L_x R_(x+1) >= sum_x(L_x+R_x-1) >= 2w-s.

Thus if A is good, there is at least one valid rotation for **every** base pattern. This gives all of T_a, not only a fixed fraction and not just the maximum degree. Choose a valid rotation deterministically for each S. The image recovers S by rotating the unique adjacent selected pair back to 0,1, so it is injective. Each selected vertex outside that pair has two unselected cycle neighbors; each endpoint of the pair has an unselected cycle neighbor and an unselected designated extra neighbor. All these vertices have at least two unselected G-neighbors.

There are no designated extra targets on another cycle in U; hence these local constructions can be made independently over all good cycles, even if they share the same target cycle outside U. Cycles not good use arbitrary cycle-independent sets, as do the cycles of X. The combined selection is proper and stalled, because all selected vertices have at least two unselected neighbors. Thus for fixed X, the polynomial enumerating the constructed selections on U is at least

    Q_X = product_(A good for X) P_|A| * product_(A not good) C_|A|.

All constructions are injective: the selected vertices on each factor cycle determine X and the local independent set or unique-pair pattern. No monotonicity of zero forcing under edge addition is assumed.

## 2. Complementary rotation, with no disjoint-neighborhood condition

Rotate X by one position in each factor cycle outside U, obtaining rho X. This is a size-preserving bijection of all allowed core selections. Since X is independent on each cycle, X and rho X are disjoint. For each A in U, at most s of its external target incidences can be selected in X and rho X together. Since s is odd, at least one of X,rho X has strictly fewer than s/2 selected incidences. Thus every A is good for at least one of these two states. This remains true for repeated target incidences in the noncubic variant.

We next show

    Q_X + Q_(rho X) >= 2 C_L.

All comparisons below are coefficientwise.

### Odd pair algebra

For any odd a,b>=3,

    P_a C_b >= C_(a+b).

Here is a direct proof. Write alpha,beta for the roots of z^2-z-t in the formal quadratic extension; alpha beta=-t,

    P_j=(alpha^(j+2)-beta^(j+2))/(alpha-beta),
    C_j=alpha^j+beta^j.

If a>=b, then P_a C_b=P_(a+b)-t^b P_(a-b). The lost term is covered by T_(a+b)=t^2 P_(a+b-4): fix b-2 alternating selected vertices in the first 2(b-2) positions of that path, with each selected vertex followed by an unselected one, leaving an arbitrary independent set of the remaining a-b vertices. If b=a+2, the cross term is zero. If b>=a+4, the cross term is +t^(a+2) P_(b-a-4), obtained by factoring (-t)^(a+2) from the numerator. In either case P_a C_b>=P_(a+b)>=C_(a+b). This proves the inequality in both orders, even for two triangles.

Also P_a P_b+C_a C_b >= 2 C_(a+b): indeed their sum minus P_a C_b+C_a P_b is T_a T_b>=0.

### Pairing cycles by the two good states

Assign each cycle to one state in which it is good, ignoring any additional goodness. Pair as many cycles assigned to X with cycles assigned to rho X as possible. The unpaired cycles have even cardinality and all are assigned to the same state; pair them arbitrarily among themselves.

For each opposite-state pair, both states' local products dominate C_(a+b), by the odd pair algebra. For each same-state pair, the two local products dominate H_i=P_a P_b in the common assigned state and L_i=C_a C_b in the other, with H_i>=L_i and (H_i+L_i)/2>=C_(a+b).

For any collection H_i>=L_i of nonnegative-coefficient polynomials,

    (product H_i + product L_i)/2 >= product ((H_i+L_i)/2).

To see this, write H_i=L_i+D_i, D_i>=0. In the expansion of the left side every nonempty subset of D factors receives weight 1/2, while on the right it receives weight 2^(-|subset|)<=1/2. The empty subset receives weight one on both sides. Multiplying the opposite-state bounds and applying this inequality to the remaining pairs yields

    (Q_X+Q_(rho X))/2 >= product_(pairs A,B) C_(|A|+|B|).

The lengths in this product are even. For even i,j>=4, the Binet identity C_i C_j=C_(i+j)+t^min(i,j) C_|i-j| merges the two cycles with coefficientwise loss only (C_0=2,C_2=1+2t). Iterating yields at least C_L. This establishes the desired two-state inequality without any independence assumption on goodness events and without fixing one universal pairing.

## 3. Summing core choices

Since rho is a size-preserving bijection,

    N_G >= sum_X t^|X| Q_X
        = (1/2) sum_X t^|X| (Q_X+Q_(rho X))
        >= C_L product_(D outside U) C_|D|.

If U contains all odd cycles, all remaining factors are even and repeated merging gives N_G>=C_n. A cycle contains P_(n-2) as an induced path, so C_n>=P_(n-2), the nonforcing polynomial of the n-vertex path. The path-extremal conjecture follows on this class.

The number of odd cycles of a cubic 2-factor is even since the total graph order is even. For arbitrarily high intrinsic oddness examples, attach 2m disjoint C_5 blocks to distinct vertices of a C_(2m), m>=2, via bridges. In each C_5 choose a port and pair the other four vertices by two noncycle chords, for example port 0 and chords 1--3,2--4. These are cubic graphs and the displayed factor has 2m odd cycles, none adjacent by the complementary matching. Every spanning 2-factor avoids the bridges; each five-vertex block has odd order and contributes an odd cycle. Hence oddness is exactly 2m. This illustrates the lack of an oddness cap, not a claim that the examples evade every other known sufficient condition.

## 4. Evidence and remaining obstruction

The companion exact Python regression script checks 900 ordered odd-pair polynomial inequalities, 1,832 complementary-state inequalities (including arbitrary unequal lengths and random orders through ten odd cycles), 9,378 strict-majority rotation pattern inequalities with internal chords, and 15 explicit cubic matching/core enumerations. In the small explicit graphs it additionally enumerates all dissociation sets independently, verifying the constructed polynomial lower bound. These computations are sanity checks; the proof above is all-order.

The result uses prior Agent 11 single-cycle rotation and Binet techniques, but the strict-majority local upgrade, complementary-state fusion for arbitrary unequal odd lengths, and arbitrary-oddness simultaneous theorem are new to this dossier. Scoped external novelty and independent verification still pending. The unrestricted conjecture remains open: the essential new obstruction is matching edges between odd cycles that one wishes to upgrade simultaneously. The theorem also fuses any matching-independent even-cardinality subcollection of odd cycles, even if other odd cycles remain; the resulting comparison alone need not settle that general case.
