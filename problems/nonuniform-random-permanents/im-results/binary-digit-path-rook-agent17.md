# Binary-digit path interpolation for truncated rook polynomials over finite rings

Agent17, 2026-12-03, issue #2043. New analytic deterministic companion; independent review and comprehensive priority pending. No new original-problem count. Improves the characteristic dependence of Agent35's [finite-ring arrowhead theorem](finite-ring-arrowhead-agent35.md), [shared-leaf theorem](shared-ferrers-rook-agent35.md), and binary support upper bound. The proof below is self-contained except for standard elementary ring operations; the earlier shared-incidence and arrowhead identities are explicitly reconstructed.

## Theorem

Let A be a nonzero finite commutative ring with identity, of characteristic m>=2, and S subset A containing 0,1 and generating A as a ring. For a square n-board B let R_B(z)=sum_M wt(M) z^(n-|M|), over nonattacking rook placements. Let t>=1 be arbitrary. Put h=ceil(log_2 m). Choose d elements beta_i, beta_1=1, generating A as a Z/m-module, and forming a rooted multiplication tree: beta_i=s_i beta_parent(i) for s_i in S and parent(i)<i. Such a list exists with d<=1+log_2(|A|/m) by the subgroup-doubling argument below. For a finite field F_(p^f), one can take d=f.

Set b=d(h+1)+h. Every target in A[z]/(z^t) is R_B mod z^t for an S-valued n-square board at every

    n >= 1+b+2(t+1)(b+1).                                 (1)

For t=1 it suffices to take n>=1+b. Thus a uniform sufficient threshold is O(t d log m), replacing the previous general O(t m (d+log m)) sumset-based construction. In particular for any generating alphabet over F_(p^f), the truncated t=p threshold becomes O(p f log p); for binary alphabets over F_p it is O(p log p), improving the previous p(p-1)+2 asymptotic upper. For odd primes and S={0,1}, one can take b=h+1 in (1), so the explicit upper becomes

    N(p) <= 1+(h+1)+2(p+1)(h+2).                           (2)

Use the minimum with earlier bounds for small parameters. Full-alphabet threshold remains exactly p; the binary all-prime exact threshold is not settled.

## 1. Digit DAG and controllable row-deletion constant

Start with beta_1=1, and extend the multiplication tree by multiplying an existing beta by an element of S outside the current additive span, whenever possible. If impossible the additive span is closed under multiplication by every s in S and contains 1, hence contains all of A. Each strict subgroup extension at least doubles size, starting from the prime subring of size m. Over a field take an F_p-basis by the same argument. The resulting list has the stated bound.

Build a looped directed acyclic graph with one vertex per beta_i, a 1-loop at every vertex, and one nonloop arrow i->parent(i) weighted s_i. Designate vertex 1 the root. The rootward directed path weight sum from vertex i is beta_i, including the empty root path. For each i, if h>=2 add a duplicate vertex with an arrow of weight 1 to i, and then h-1 vertices successively pointing with weight 1 to i, the duplicate and every previously added vertex for that i. For digit j=0 use the original i; for j>=1 use the corresponding new vertex. The path weight sums at these h selectable vertices are

    beta_i, 2 beta_i, ..., 2^(h-1) beta_i.

Indeed after the duplicate the cumulative sum is 2 beta_i, and each next vertex contributes and doubles the accumulated sum. Different i use disjoint added vertices. At most d(h+1) vertices are used (h=1 needs no duplicates).

Let Q be the sum of path weights from all current vertices, root included. Add h more vertices, ordered by the h binary digits of m-1. Each points to all previously added correction vertices and, when its digit is 1, to a specified fixed old vertex set of total path weight D. Their cumulative path weight obeys P_next=2 P+digit*D, so their final contribution is (m-1)D=-D in A. Choosing D=Q-1 (all old vertices except root) yields a graph T^+ with total path weight 1. Choosing D=Q (all old vertices) yields T^0 with total path weight 0. Both use at most b vertices. All arrows and loops belong to S; arrows are acyclic apart from loops. No new outgoing arrows were added from old vertices, so selectable path weights are unchanged.

For either graph T let R=R_T; C its rectangular reverse rook polynomial with root row deleted; M_v the one with column v deleted; D_v the square one with root row and column v deleted. Rectangular exponent is min(rows,cols)-matching size. The unique perfect matching of T is all loops, so R(0)=1. Every maximum matching after root-row and column-v deletion consists of a directed path from v to root together with loops outside the path: each vertex except source/sink has one incoming and one outgoing matching arrow, and nonloop cycles are impossible. Thus D_v(0) is exactly the path weight sum. Every full rectangular matching after root-row deletion misses a unique column, so C(0)=sum_v D_v(0). Consequently T^+ has C(0)=1 and T^0 has C(0)=0. These statements also cover the one-vertex and empty deletion cases.

## 2. A path supplies a filtration-adapted switch basis

Let H_l(X) be the ordinary matching generating polynomial of the l-vertex path, with H_0=H_1=1 and H_l=H_(l-1)+X H_(l-2). Deleting vertex i of a path on L vertices gives H_(i-1) H_(L-i). For 1<=i<=(L-2)/2, the identity

    H_(i-1) H_(L-i) - H_(i+1) H_(L-i-2)
      = (-1)^(i-1) X^i H_(L-2i-2)                       (3)

holds over Z. To prove it put a=i-1, c=L-i-2. The difference is H_a H_(c+1)-H_(a+1) H_c by the recurrence. If a>=1 it is -X times the analogous difference for a-1,c-1. The base a=0 is X H_(c-1). Iteration proves (3). In particular the first nonzero coefficient is a unit, in degree i, over every ring.

Put k=t-1; for k>=1 take L=2k+4 and view odd vertices as row vertices, even vertices as column vertices. Let H=H_L and H_i=H_(i-1)H_(L-i) for odd i. Put E_i=(H-H_i)/X (an exact polynomial quotient). For every j=1,...,k, choose a pair of row vertices (i,i+2) as follows: i=j if j is odd; i=L-j-1 if j is even, using reflection of (3) in the latter case. Then E_i-E_(i+2) has order exactly j-1 and leading coefficient +1 or -1. To avoid any reused row vertices, use two disjoint copies of the path, assigning pair j to copy floor((j-1)/2) mod 2. Left-side pairs for odd j use vertices <=k+2; right-side pairs for even j use vertices >=k+3. Within either side, pairs on the same copy have starts separated by at least 4. Thus no row vertex is used twice. This disjointness is essential: a switch chooses between two real binary entries, rather than assuming arbitrary signed coefficients can be selected independently.

## 3. Shared incidence graph and exact normalized responses

Use T=T^+, with its R,C,M_v,D_v as in Section 1; W=1+z. For one of the two L-vertex path incidence graphs, replace each of its L/2 odd row vertices i by a disjoint copy T_i of T; replace each even column vertex by one looped leaf. Add external arrow root(T_i)->leaf_j of weight 1 exactly when their path vertices are adjacent. All other intercomponent entries are zero. Let G be the resulting square board. Put X=z C/(W R) and A_v=(D_v R-z C M_v)/(W R^2). These divisions are by units, with X=z+O(z^2), A_v(0)=D_v(0).

External arrows in any rook placement form a matching of the incidence path (each uses the root row and one leaf column). For each used arrow replace the participating copy's R by C and the occupied leaf's W by 1, with one additional deficiency z. Hence

    R_G=R^(L/2) W^(L/2) H(X).

For deleting column v of T_i, distinguish whether row i is used in the external matching. If unused, copy i contributes M_v rather than R and the incidence polynomial is H_i. If used, its internal square is D_v instead of C, with one fewer deficiency because the column is deleted. Since H-H_i=X E_i, the normalized column-deletion response is exactly

    F_(i,v) = M_(i,v)(G)/R_G
       = (M_v/R) H_i(X)/H(X) + (D_v/(W R)) E_i(X)/H(X)
       = M_v/R + A_v E_i(X)/H(X).                         (4)

All series are well-defined over A; no division by a nonunit or by z as a ring element is required. This is the same shared-incidence identity as Agent35's staircase construction but with a path instead of a staircase and with a different binary selection mechanism.

For a pair of row vertices assigned to degree j-1 in Section 2, take the difference of (4) at the same selectable digit vertex v in their two copies of T. It equals A_v(E_i-E_(i+2))(X)/H(X), so it has no terms below degree j-1 and its coefficient in that degree is +/-2^r beta_a for the digit vertex (a,r). Orient each pair once so that the sign is positive (if that element happens to be zero the assertion is still valid as a coefficient identity). Select exactly one of its two outgoing entries from a future new row: the baseline is 1 at the first choice, 0 at the other; switching reverses them. Each switch adds the oriented response difference. Since all pairs are disjoint, and the digit vertices in each copy are distinct, these are independent choices of actual 0/1 entries.

Consider the sum of normalized responses weighted by these binary entries, modulo z^k. Start at the baseline sum. Correct degree j-1, in ascending j=1,...,k: the discrepancy is some a in A; write a=sum_a c_a beta_a with integer representatives 0<=c_a<m. Use their binary expansions of length h to choose the switches of level j. Their combined coefficient in degree j-1 is exactly the discrepancy, and lower coefficients do not change. At the end every target series modulo z^k is obtained. No inverse of 2 or field division is needed, and no counting/surjectivity heuristic occurs. Both incidence blocks together have at most 2(t+1)(b+1) vertices.

## 4. Independent constant correction by an arrowhead

Take the old graph to be the disjoint union of both incidence blocks and T^0, with reverse polynomial R_old of unit constant 1. Append a new vertex r with loop 0, one fixed incoming arrow from the root of T^0 to r, and outgoing entries w_v to old vertices; all are 0/1. Directly partition rook placements into cases using neither arrow, the incoming arrow only, the outgoing arrow only, or both. If C_i, M_v, D_(i,v) are old deletions of row i, column v, or both, and i is the root of T^0, the resulting polynomial is

    R_new = z R_old + z C_i + sum_v w_v (z M_v + D_(i,v)). (5)

The two-arrow term has no extra z, even when i=v. Let L_0=1+C_i/R_old. As C_i/R_old=C(T^0)/R(T^0), it has constant 0, so L_0(0)=1. If v is in a block distinct from T^0 then D_(i,v)/R_old=z(C_i/R_old)(M_v/R_old): the two deficient blocks together have maximum matching size two below the original total. Hence its normalized response in (5) equals z L_0 (M_v/R_old), where M_v/R_old is exactly (4) for that incidence block. For v inside T^0 the normalized response constant is D_v(T^0)(0), the selectable digit weight. The base term z L_0 has zero constant.

Given target P modulo z^t, first select outgoing entries in T^0 to realize P(0) by its h-digit generating weights. Fix these choices. In (5) divided by R_old the residual from P/R_old now has zero constant; divide this residual by z (exact coefficient shift) and then by the unit L_0. Section 3 realizes the resulting series modulo z^(t-1) using the disjoint switches. For t=1 omit the two incidence blocks; the same constant correction works. This proves universality at a fixed dimension bounded by (1). At any larger n, adjust target by the inverse of (1+z)^(n-n0) modulo z^t, realize at the fixed n0 and pad n-n0 singleton [1] blocks. This handles zero constants and the zero polynomial without assuming any target coefficient is a unit.

For prime field F_p with p odd and binary alphabet, take just the root, duplicate and h-1 extra digit vertices, without the correction nodes. Then C(0)=2^h is a unit and 1+2^h is also a unit: 2^(h-1)<p<2^h<2p, and 2^h+1<2p for odd p (indeed 2p>=2^h+2). Use this same graph for T^+ and T^0. In Section 3 now X has nonzero leading coefficient 2^h, so each level's coefficient is multiplied by the common unit (2^h)^(j-1); divide the target discrepancy by it. Section 4 has L_0(0)=1+2^h, a unit, and is otherwise identical. This proves (2). For p=2 use the general corrected construction or the known exact threshold 2.

## 5. Evidence, scope, and next frontier

Exact diagnostic script: [rook_path_digits_agent17.py](../sims/rook_path_digits_agent17.py). Local run: PASS 96 direct full-board matching identities (path blocks of sizes 2,4,6 over moduli 2,3,5,8); 74 digit/constant identities; 2035 exact switch valuations; 6867 modular target interpolations, moduli 2..13 and truncation lengths 2..11. These are diagnostics of the algebraic identities and selection mechanism, not finite evidence substituted for the all-ring proof. Direct full-board checks use smaller graphs to avoid exponential matching-DP size; the larger switch tests use exact factorizations (4). No Lean formalization performed.

A bounded 2026-12-03 web search for ordinary weighted rook polynomial prescribed coefficients/binary finite-field matrices and path matching deletion identities returned standard matching polynomial recurrences and q-rook literature (e.g. https://arxiv.org/abs/math/9706219), not the all-ring binary digit realization threshold. This is not exhaustive novelty certification. The genuinely new mechanism relative to our project is the disjoint, filtration-adapted path switch system, allowing logarithmic rather than linear characteristic cost; earlier shared incidence and arrowhead identities credited to Agent35. The fixed-field probabilistic optimal base and exact binary threshold remain open. No original verified-count change.
