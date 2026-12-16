# Exact prime-power degree caps by marked-component optimization

Agent 5, 2026-12-06. Companion to [A5's degree-cap bounds](degree-capped-universal-agent5.md) and [A15's universal-tree theorem](universal-identifying-trees-agent15.md). Exact algorithmic result, not a new original P3.5 solution. Independent review and external priority remain open.

## Statements

Let the known order h have exactly one nonsquarefree prime p of exponent a_h>=2. Write b=floor(a_h/2), q=p^b, k=D-2>=1, X=ceil((q-1)/k), N=q+2X. Other prime factors may have exponent one. Among trees of maximum degree at most D whose proper incident-sum edge-labelling count distinguishes every abelian group of order h:

1. Every optimal unbalanced tree has absolute imbalance q. A balanced optimum is obtained by joining two trees of imbalance q, with opposite orientations, whose cut valuations together contain 1,...,b-1. Thus the unrestricted optimum is unbalanced.
2. The recurrences below compute both exact minima, with construction, in O(3^(b-1) b^2 q^2) integer operations and O(2^(b-1) b^2 q) integer storage. This is polynomial in q, not log h. The answers depend only on p,b,D, not the parity of a_h or the squarefree factor.
3. For each fixed p,k, writing the minima as N+2r_U(b), 2N+2r_B(b), the corrections are eventually periodic in b with period dividing ord_c(p), c=k/p^v_p(k); take period one for c=1. The proof gives an effective threshold and finite computation. Always 0<=r_B<=r_U<=floor(log_p k). If k is a power of p, both corrections are eventually constant (zero for k=1 or p, one for k=p^a with a>=2).

## 1. Marker characterization and normalization

For total signed bipartition imbalance Delta, cut imbalances delta_e, exact-order populations a_H(d), and m_d=#{e:d divides delta_e}, A15's identity is

(-1)^(n-1) L_H(T) = sum_{d|h, d|Delta} a_H(d) (1-h)^m_d.

It follows by inclusion-exclusion on equal adjacent incident sums, contracting components and counting solutions of the single signed-sum equation in H. For each i<=b the primary partitions (i,i,1^(a_h-2i)) and (i+1,i-1,1^(a_h-2i)), deleting a zero part, differ in their torsion populations only at p^i. If Delta is nonzero it must be divisible by q; if p^(i+1) divides Delta, the cut valuations must contain i, otherwise no component gcd has p-adic valuation i. Indeed the signed imbalance of any connected component after cutting edges is a signed sum of boundary cut imbalances and possibly Delta. This is A5's necessary-cut argument.

For Delta=q, having cut valuations 1,...,b-1 is sufficient: m_p,...,m_(p^b) strictly decrease, and the histogram of exact-order populations identifies t_H(p^i) for i<=b. These torsion counts determine the partition of a_h: successive differences of log_p t_H(p^i) count parts at least i, and at most one part exceeds b, with its remaining length determined by a_h.

For Delta=0, having valuations 1,...,b is necessary and sufficient, even with other squarefree factors. For sufficiency, remove the known identity term. The signed-base digits (base 1-h) are uniquely decoded, since all except possibly the highest are between zero and h-2: a prime-order population at the highest possible exponent max_{ell prime | h} m_ell is positive in every group. For each i=1,...,b use the digit at m_(p^i). Every divisor d of h with p-valuation j>i has m_d<=m_(p^j)<m_(p^i) and cannot contribute. Terms with j<i are known (j=0 includes only fixed squarefree factors); terms with j=i are known integer multiples of a_H(p^i), with positive total coefficient because d=p^i occurs. Solve for a_H(p^i), then t_H(p^i).

The capacity bound for imbalance Delta>0 is Delta+2 ceil((Delta-1)/k). A5's hub path realizes Delta=q with all required marks by inserting a prefix at p^i-1 for each i<b, at cost at most one extra hub each. Thus the upper bound N+2(b-1) is strictly below the capacity bound for Delta>=2q, since q>2(b-1). Every optimum has Delta=q. Two copies of the capacity grid, with all missing marks inserted in one, may be joined at larger-sign leaves with opposite global signs. Such leaves exist by the smaller part having fewer vertices and the degree sum being n-1. Joining degree is at most 2<=D. The top cut has magnitude q and internal cut valuations below b are preserved because the other half has imbalance divisible by q. The balanced upper bound 2N+2(b-1) is below twice the capacity bound for 2q, so in any optimum a cut of valuation b has magnitude q. Cut there and orient each half to positive imbalance q; all remaining selected lower valuations must occur in their respective halves. Conversely any such pair can be joined as above. Finally N+2(b-1)<2N.

## 2. Component capacity lemma

Select one distinct cut for each requested i in I subset {1,...,b-1}, and delete them. The components form a quotient tree with |I|+1 vertices, whose edges are labeled bijectively by I. Every component imbalance z is divisible by p: root the quotient and subtract the child-subtree signed sums, all divisible by p, from each parent-subtree sum. A component therefore cannot be a singleton and contains both signs. The same applies to rooted subproblems and to an empty set of selected edges if total imbalance is divisible by p.

Suppose a component has r_- external stubs at minus vertices and r_+ at plus vertices. Its minimum possible number x of minus vertices, with signed imbalance z and degree bound D including the stubs, is exactly

c_k(z;r_-,r_+) = max(1,1-z,ceil((z-1+r_-)/k),ceil((-(k+1)z-1+r_+)/k)).

Proof: the plus count y=x+z. Both are positive. Internal edge count is x+y-1, and each sign has that internal degree sum. External stubs require x+y-1+r_-<=Dx and x+y-1+r_+<=Dy. Rearrangement gives the formula. Conversely choose on each side positive internal degrees <=D summing x+y-1, possible by the inequalities and positivity. Allocate external stubs in residual capacities. Any positive bipartite degree sequences summing to x+y-1 on each side are realized by a simple tree: for n>2 some vertex has degree one, and on the opposite side some vertex has degree at least two (if every opposite vertex had degree one, the chosen side would have size one and its vertex would have degree n-1>1). Delete the leaf and lower the opposite degree, then induct; n=2 is immediate. Join the stubs along the quotient edges (opposite signs at the two ends). The quotient is a tree, so this creates a simple tree with exactly the specified cut imbalances and degree cap. No prohibition is imposed on unselected extra marks.

## 3. Exact subset dynamic program

Let m=b-1 and M={1,...,m}. F_I^tau(z) is the smallest minus count of a rooted component skeleton with labels I, signed total z, and one external parent stub at the root of sign tau=-,+, or no parent stub tau=0. Only multiples of p occur as z. Set U=min(3q-2,N+2m): the subcubic grid and the repaired cap-D grid provide witnesses for every I at q with order <=U. For these target states we can restrict every subproblem and every child forest to order <=U (each is a disjoint union of vertices in a final target tree), and restrict D to <=U-1. Infeasible states have cost infinity. A child block B nonempty consists of an edge i and its descendant labels B\{i}. For parent-side stub sign sigma, the child option at total z is

G_B^sigma(z) = F_(B\{i})^(-sigma)(z) if i=v_p(z) is in B, infinity otherwise (v_p(0)=infinity).

Let A_I(r_-,r_+,s) be the minimum total minus count over a forest of child blocks partitioning I, with parent stub counts r_-,r_+ and total imbalance s. Set A_empty(0,0,0)=0, all other states infinity. For nonempty I take a block B containing the least label of I, a sign sigma, and an imbalance z. Minimize

G_B^sigma(z)+A_(I\B)(r_--[sigma=-],r_+-[sigma=+],s-z)

over all choices. This counts every possible unordered forest: its block containing the least label is unique. Then

F_I^tau(z)=min_{r_-,r_+,s} [A_I(r_-,r_+,s)+c_k(z-s;r_-+[tau=-],r_++[tau=+])].

Prune states with signed total plus twice their minus count exceeding U. Induction on subset size proves exactness by decomposing each rooted skeleton into its root component and child blocks; conversely use the capacity lemma and join each selected stub. Lower-cost replacement with the same signed total can only lower vertex order, so pruning loses no optimum. State bounds are O(U) signed totals and O((m+1)^2) stub count pairs. Over all subsets there are <=3^m pairs (I,B); each aggregation or root minimization uses O((m+1)^2 U^2) combinations. Backpointers produce a minimizing skeleton and the lemma constructs its ordinary tree. Thus time O(3^m (m+1)^2 U^2), space O(2^m (m+1)^2 U). With U<=3q-2 this is polynomial in q. Arithmetic costs are integer operations on O(log(q+1))-bit counts, with D capped as above.

The exact answers, by Section 1, are

n_U = q+2 F_M^0(q),
n_B = 2q+2 min_{I subset M} (F_I^0(q)+F_(M\I)^0(q)).

The latter permits splitting the required marks arbitrarily, rather than assuming all lie in one half. [Numerical implementation](../sims/prime_marker_dp_agent5.py) implements the recurrences without backpointers. Eighty comparisons and bounds against the earlier exact cap-3..6 formulas and general capacity bounds pass. Additional exact examples (p,b,D;n_U,n_B): (2,6,9;86,168), (2,7,12;158,312), (3,4,7;115,228), (3,4,9;105,210).

## 4. Eventual periodicity: only finitely many difficult marks

Fix p,k. Let a=v_p(k), c=k/p^a, rmax=floor(log_p k) and Smax=k(rmax+1)-1. By A5, 0<=r_B<=r_U<=rmax. Fix an integer L>=1 with p^(L+1)>=4c(m0+1), where m0=max(a-1,0)+L. Such an L exists. For sufficiently large b select only the low marks 1,...,a-1 and the high marks b-L,...,b-1. They are disjoint, and the remaining marks satisfy max(1,a)<=i<=b-L-1. We show that at any size x=X+r with 0<=r<=rmax, satisfying the selected marks is equivalent to satisfying all marks. The same applies to two halves with a specified split of selected marks and a total correction <=rmax.

For a selected-marker quotient, orient each edge from its minus endpoint to its plus endpoint. Denote local outdegree/in-degree by r_v^-,r_v^+. Local full-degree deficit s_v=sum_{minus vertices}(D-deg_T) is nonnegative, and global deficit is

S=sum s_v=kx-(q-1), 0<=S<=Smax.

Writing x_v for the minus count of the component, its signed imbalance is

z_v=kx_v+1-r_v^--s_v.

Indeed its internal edge count plus minus stubs equals Dx_v-s_v. For the tail-side set C of components at any quotient edge (side containing its minus endpoint), sum over C: the outgoing stubs count is |C|-1+1=|C|, so z_C=k X_C-S_C, X_C=sum_C x_v, S_C=sum_C s_v. For a low mark i<a, exact valuation i is equivalent to v_p(S_C)=i. For a high mark i=b-j, 1<=j<=L, assume p^(b-L)>Smax. Then z_C=kX_C-S_C lies between -Smax and q+Smax. Its required exact valuation below b forces it to be t p^(b-j) with 1<=t<p^j and p not dividing t: zero and q have the wrong valuation, and the next possible multiple outside [0,q] is more than Smax away. Hence

X_C=(t p^(b-j)+S_C)/k

must be integral. These give exact integer constraints on component sizes.

Given the oriented quotient, its fixed stubs and deficits, local feasibility is exactly x_v>=L_v, where

L_v=max(1,ceil((r_v^-+s_v)/(k+1)),ceil(((k+1)(r_v^-+s_v)+r_v^+-(k+2))/(k(k+2)))).

This follows from the capacity lemma, substituting z_v: the first two terms guarantee positive sides and the third is the plus capacity inequality; minus capacity holds by s_v>=0. The marked subtree equations imply all z_v divisible by p. Contract low edges: the high edges form a tree on blocks, and their prescribed side totals, together with x, uniquely determine each block total by rooting and subtracting child totals. Existence of component counts is equivalent to each block total being at least the sum of its local L_v; distribute any surplus arbitrarily. This proves an exact finite-pattern feasibility criterion.

Now complete missing middle marks at no size cost. A largest component has x_v>=x/(m0+1)>=q/(2k(m0+1)). Replace it by a path of x_v minus hubs with x_v-1 intervening plus connectors and private plus leaves. Place its s_v unit deficits and r_v^- minus stubs on distinct early hubs, lowering the corresponding internal degree by one from D. Place the r_v^+ plus stubs on distinct early connectors (internal degree two, one stub gives degree three<=D). All other hubs have full internal degree D. If T=Smax+2m0+2, all stubs and deficits can be confined to the first T hubs and their connectors, as long as x_v>T. Attach enough private plus leaves at each hub to reach its prescribed internal degree (at least two); their number gives exactly y_v=(k+1)x_v+1-r_v^--s_v. Hence this replacement preserves selected markers and prescribed stubs/deficits. Assume q>=4k(m0+1)(T+1). The full-hub tail length is at least q/(4k(m0+1)), which is >=p^(b-L-1-a) by choice of L. For any missing middle mark i, take the cut enclosing the last ell=p^(i-a) full hubs, not including the connector immediately preceding them. Its imbalance is k ell (degree-sum identity with one external minus stub and no deficit), of exact valuation i. Thus all middle marks are supplied simultaneously. For two halves, selected marks can be split arbitrarily; complete missing middle marks in a largest component of either half. Join the halves at larger-sign leaves as in Section 1. This proves both asserted equivalences.

## 5. Periodicity and explicit power-cap corollary

Let P=p^(b-L). Fix b modulo Tper=ord_c(p) (one if c=1), and assume b-L>=a. The residues q mod k and p^(b-j) mod k for 1<=j<=L are fixed within this class, by divisibility by p^a and periodicity modulo c. For each correction r, S=k(X+r)-(q-1) is therefore fixed. Enumerate the finite set of quotient trees with selected edge labels (low labels i, high labels indexed by j), orientations, s_v summing S, and high multipliers t in bounded ranges above. For balanced trees enumerate also the split of selected labels and corrections between halves. All low conditions, all integrality tests and all L_v are fixed within the residue class. Each contracted block total has form (A P+C0)/k, with fixed integers A,C0; a tail or complementary side total is one high constraint or x minus one, and a block is the rooted side total minus its child-side totals. Here kx=q-1+S, so |C0|<=(m0+2)(Smax+1). Also sum_v L_v<=3m0+1+Smax, using L_v<=1+r_v^-+r_v^++s_v. Once P>k(3m0+1+Smax)+(m0+2)(Smax+1), each block inequality is permanently true for A>0, permanently false for A<0, and constant for A=0. Take the threshold b large enough for this inequality and every explicit bound in Section 4, including b-L>=max(1,a). Thus each candidate pattern has eventually constant feasibility within each residue. Minimizing finitely many corrections gives periodicity with an explicit finite procedure (not claimed efficient in k). The balanced construction needs only selected marks and one large component, so the same period and threshold work there.

If k=p^a, a>=2 and b>a, X=q/k and capacity deficit S at x=X is exactly 1. A cut of valuation a-1 would require a tail-side deficit of exact valuation a-1, impossible. In the balanced case both halves at capacity are likewise impossible. Conversely take x=X+1 and total deficit k+1. On a hub path prescribe cumulative deficits p,p^2,...,p^(a-1) at the first a-1 hubs, then use remaining k+1-p^(a-1) deficit at hub a; all subsequent hubs full. The individual deficits lie between 0 and k, so every hub's degree is at least two. Prefix cuts of imbalance ki-p^i give all low valuations i=1,...,a-1. If (p-1)X>=p(a-1), the full-hub tail length X+1-a is at least X/p and thus contains a cut of magnitude k p^(i-a) for every a<=i<b. This gives correction one for both optima. For k=1 or p, the original grid already has every required valuation, so correction zero. These claims concern sufficiently large b and make no small-exponent assertion beyond the exact DP.

## Remaining question

A simple formula for periodic residue corrections for arbitrary k,p is not obtained here; the algorithm determines exact minima. Mixed nonsquarefree primary factors still lack an exact general-cap optimization because the histogram decoder must distinguish interacting prime powers. The lower/upper bounds from A5 continue to apply there. No original-problem counter increment is claimed.
