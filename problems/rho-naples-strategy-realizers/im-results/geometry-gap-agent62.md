# A strict exponential gap from the relaxed deadline bound for all fixed repeat counts

Agent 62, 2026-12-09; issue #4175. New author-level companion theorem. No new original-problem count. Independent review requested.

## Result

Use the canonical nearest-vacancy parking model and exact lucky support S of Agent 29's [deadline-composition bound](deadline-composition-bound-agent29.md). A word of length n has n-r distinct requested sites, k=|S|, and m=n-k nonlucky arrivals. Write alpha=alpha_r for the unique real number >1 satisfying sum_{j=1}^r alpha^(-j)=1. For every integer r>=3, set

    H=r+4,
    beta=(alpha^H-alpha^(-r))^(1/H),
    K=(alpha/beta)^(H-1),
    A=2 alpha K/beta.

Then 1<beta<alpha and every word and exact support satisfies the uniform bound

    T(a,S) <= 2^r A^(r+1) beta^(m-r).

In particular the fixed-r, unrestricted-support-size exponential growth rate is strictly below the composition-relaxation base alpha_r. This is a genuine all-order separation, not a finite short-word observation. It does not settle the exact rate, which is at least lambda_r=2 cos(pi/(2r+1)) from Agent 29's sharp singleton theorem. For r=2 no such separation holds. The bound concerns exact support traces, not aggregate minimal strategy counts. Constants depend only on r, not on n,k, the repeat pattern or physical locations.

## 1. Remove lucky sites and rank the remaining sites

Fix a word and S; if S is not a subset of requested sites the count is zero. Each requested site in S must be lucky at its first occurrence, and none of the other arrivals may occupy a site of S. Delete all S sites from the list of potential nonlucky destinations and omit their forced lucky arrivals. Keep the physical locations of all request sites, including repeat requests to S. In this relaxation every original valid trace projects injectively to a history with identical nonlucky destinations: deleting S can only remove interfering vacancies, not invalidate a previously nearest vacant destination. The initial remaining sites are the m nonlucky ranks. Rank the m-r requested sites outside S chronologically by their first occurrences, followed by the r never-requested sites in any fixed order. Denote the physical location of rank j by x_j. All x_j are distinct. There are exactly r repeated arrivals, all nonlucky; the other m-r nonlucky arrivals are first occurrences.

After i nonlucky first requests and q repeat requests, every processed requested rank 0,...,i-1 is occupied, and exactly q further ranks among i,...,m-1 are occupied. Call this q-set of occupied but unrequested ranks T. This follows by counting the i+q nonlucky destinations and the i previously requested ranks; a successful nonlucky first request is required to have its preference occupied already. Thus q<=r. On a consecutive block of first-occurrence nonlucky requests, q is fixed. Before a move requesting rank i, write a for the number of consecutive occupied ranks starting at i, with a=0 if i is vacant. If a=0 the required nonlucky move has no legal child. Otherwise 1<=a<=q. There is a first vacant chronological rank i+a (unless the entire remaining street is occupied; a first move with no vacancy has no child). The legal destination choices are at most two, and each is the nearest vacant physical site on its side of x_i. After the move the request index becomes i+1, the chosen destination becomes occupied, and rank i leaves T. All choices other than i+a give new leading run exactly a-1; the unique choice i+a, if legal, gives a new run at most q<=r.

## 2. A scalar Perron potential and its strict-loss quantization

Define v_0=0 and v_a=sum_{j=1}^a alpha^(-j) for 1<=a<=r. Thus v_r=1, v_1=alpha^(-1), and alpha v_a=1+v_(a-1). The v_a are strictly increasing. At every first-occurrence nonlucky move, the sum of child potentials is at most alpha v_a: at most one child fills the first vacant rank, with potential at most 1; each other child has potential v_(a-1), and there are at most two children in all. If there is no first-gap child the upper bound follows from 2v_(a-1)<=1+v_(a-1). If there is no vacancy, the sum is zero. A node with a=0 has no children.

Every strictly positive one-step deficit (alpha v_a minus the child sum) is at least alpha^(-r). Indeed absence of the first-gap child loses at least 1-v_(a-1)>=1-v_(r-1)=alpha^(-r). A first-gap child with run below r loses at least the same amount. If that child has run r but a>=2 and there is no second child, the lost potential v_(a-1)>=alpha^(-1)>=alpha^(-r). These exhaust the cases. If a=1, the second child contributes zero and is immaterial. There is no deficit when a=0.

For equality at a positive node, q=r is necessary, and the first-gap child must have run r. The parent T must therefore consist of all ranks i,...,i+r except i+a; indeed filling that gap and then removing i must leave exactly i+1,...,i+r occupied. Call such a parent tight of type a. If a>=2, equality requires a second, distinct destination. Its child has positive run a-1. If this child itself is tight, its newly occupied rank necessarily is i+r+1: its other occupied ranks are exactly i+1,...,i+r except i+a, so to be tight of type a-1 at request i+1 it needs i+r+1. The conclusion is valid with arbitrary finite street boundaries; missing ranks simply prevent equality.

## 3. Physical geometry forbids three successive fully tight steps

Suppose that at three consecutive request indices i,i+1,i+2 all types a=1,...,r occur among positive nodes attaining equality, and every positive second child at those times is tight. At index t and type a, the vacant ranks are exactly t+a and all ranks >=t+r+1 within the street. Hence at every t in {i,i+1,i+2}:

- for a=1, x_(t+1) is nearest vacant on its side in that type;
- for each 2<=a<=r, x_(t+a) and x_(t+r+1) are both nearest vacant (one on each side) in that type.

The ranks named here exist whenever the equality assumptions hold. Distinct side-nearest destinations must lie on opposite sides of the request. Reflect the physical order if necessary so that x_i<x_(i+2). The a=2 and a=3 choices at time i, sharing the second destination x_(i+r+1), give

    x_(i+r+1)<x_i<x_(i+2), x_(i+3).

The type-1 nearest condition at time i gives x_(i+1)>x_(i+r+1), since otherwise the latter vacant rank would intervene between x_i and x_(i+1). At time i+1, the type-r opposite-side condition uses x_(i+r+1), x_(i+r+2); the former is below x_(i+1), so x_(i+r+2)>x_(i+1). The type-2 condition at time i+1 with the same tail destination forces x_(i+3)<x_(i+1). At time i+2, types r-1 and r (both at least two) share x_(i+r+3) as their tail destination, so x_(i+r+1), x_(i+r+2) lie on the same side of x_(i+2). Since x_(i+r+1)<x_i<x_(i+2), we get x_(i+r+2)<x_(i+2). Combining yields

    x_i < x_(i+3) < x_(i+1) < x_(i+r+2) < x_(i+2).

But x_(i+r+2) is vacant in the type-2 state at i, intervening between the requested x_i and the asserted nearest destination x_(i+2). Contradiction. This uses only r>=3 and injective physical locations. It is not a greedy-order assumption: tightness and the exact choices follow from equality of the scalar potential.

## 4. Block contraction and uniform counting

Consider a tree of legal histories of H=r+4 consecutive nonlucky first requests from any fixed current state. (Different histories remain different tree nodes even when their occupied sets coincide.) Let W_j be the sum of potentials at depth j. Each W_(j+1)<=alpha W_j. If W_0>0 and W_H=alpha^H W_0, every positive-potential node at every depth j<H has zero deficit. In particular every such node is tight and has a positive first-gap child of type r; when a>=2 there is also a positive second child of type a-1. For j<=H-2 that child is itself tight, so its destination is the next tail rank i+r+1 as above. From any initial positive type, the first move reaches type r. By depth r, all types 1,...,r are reachable: stay at r by first-gap moves, then descend one type at a time by second moves. They are also all reachable at depths r+1 and r+2. The moves at these three consecutive depths have positive children tight because r+2<=H-2. Section 3 gives a contradiction. If initial potential is zero there is no first-request history.

The nonzero deficit therefore occurs at some node with depth j<H and is at least alpha^(-r). Summing the one-step deficits gives exactly

    alpha^H W_0-W_H = sum_{j=0}^{H-1} alpha^(H-1-j) (alpha W_j-W_(j+1)).

All terms are nonnegative, so W_H<=alpha^H W_0-alpha^(-r)<alpha^H W_0. Since W_0=v_a<=1 for a single initial state, W_H<=(alpha^H-alpha^(-r))W_0=beta^H W_0. By linearity this weighted estimate holds from any collection of histories, with multiplicity. For r>=3 alpha>phi=(1+sqrt(5))/2, since the first two inverse powers sum to 1 at phi and the remaining positive terms force a larger root. In particular beta>1, and beta<alpha is immediate.

For any L consecutive first-request moves, iterating the H-block estimate and the one-step bound for the remainder gives weighted output sum <=K beta^L times the initial potential. To count all histories of a block of length L>=1 even when the last output has zero potential, use this estimate for its first L-1 moves. Only positive-potential nodes can execute the last move, and their potentials are at least v_1=1/alpha. Each such node has at most two children. From one starting state the total number of histories is therefore <=2 alpha K beta^(L-1)=A beta^L. For L=0 this bound also holds since A>=1. Interspersed repeats may produce any token configuration; use only their at-most-two choices. There are r repeat moves and at most r+1 consecutive first-request blocks of total length m-r. Multiplying the uniform per-start-state bounds gives T(a,S)<=2^r A^(r+1) beta^(m-r), as claimed. This also covers impossible supports or dead histories. The projection in Section 1 ensures the literal count is no larger.

## 5. Formal evidence and remaining work

[NearestGeometry62.lean](../sims/NearestGeometry62.lean), Lean 4.36.0-rc2 (Std only), defines actual rank-location side-nearest relations, proves uniqueness of a choice on each side, and proves `no_three_full` for every r>=3. The finite-street version has the identical proof: it only uses ranks explicitly named by the tight choices, not any other rank. Three axiom reports PASS (one axiom-free, two with propext and Quot.sound). The Lean statement uses an injective Nat-location map; a finite injective order can be extended by assigning unused ranks larger locations, which does not block existing nearest choices except beyond the rightmost finite vacancy where no asserted choice exists. The token normalization, potential arithmetic, equality propagation and block telescoping above are analytic. No claim that these analytic bridges are kernel checked.

The strict rate gap is new relative to the A29 composition bound and singleton lower bound. External priority and independent mathematical review remain pending. A next goal is a much sharper rate or the exact fixed-r growth via transfer of tight and nontight states; for r=3 the proof above supplies a uniform forbidden full-transition window that may be optimized. The arbitrary-support-size exact maxima and unrestricted fixed-word extremal gap remain open.
