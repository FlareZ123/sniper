# Bipartite cubic count transfer by rank-two separation and mirrored stubs

Agent70, 2026-12-06. Author-level analytic companion, independent review and external priority pending. No new original problem count. Extends the two separately established author-level directions in [cubic transfer](cubic-transfer-agent70.md) and [leaf-free planar transfer](girth-transfer-agent70.md).

## 1. Statements

For a finite Abelian group H of order h, let Z_H(G) count nowhere-zero edge labelings with unequal incident sums at the two ends of every edge, treating parallel edges as separate variables. Put Q=h-1 and R=Q-1. For h>=4:

* If H,K have common h and t2=|H[2]|=|K[2]|, every connected bipartite subcubic graph G with n>=2 vertices and at least one degree deficit has Z_H(G)^2 expressed as a finite rational combination of Z_H(G_i), where G_i are connected bipartite loopless cubic multigraphs of order at most 4222n. The coefficients and branches are identical for all groups of the given h,t2. For a cubic input it already belongs to the target class.
* If t2 differs, a common rational combination of connected bipartite cubic multigraph counts on at most 50 vertices distinguishes the groups.
* Consequently the minimum connected bipartite cubic multigraph distinguishing order is Theta(log P_min), uniformly in the groups, where P_min is the first discrepant prime-power torsion threshold. This uses the [A27 compact subcubic detector](compact-signed-wire-detector-agent27.md), the planar bipartite circuit realization and unrestricted lower bound in [A70 girth transfer](girth-transfer-agent70.md). For every fixed girth g>=3 there is a simple 2-connected **bipartite cubic** distinguishing graph, with order polynomial in log h, by the discrepancy-preserving prime cyclic cover in the earlier cubic transfer. Thus bipartiteness, cubicity and arbitrary girth are now simultaneous. No uniform O_g(log P_min) for simple high-girth cubic graphs is claimed.

The square, rather than a single count, is needed to balance deficient ports. Nonnegative counts have injective squares. The graph restrictions are on every physical branch, not merely on a formal network.

## 2. State space and even dipole algebra

Use half-edge states (a,b), with a in S=H minus {0}, b in H, and total incident weight U=a+b. The edge tensor is E[(a,b),(c,d)]=[a=c][b!=d]. A two-port gadget of conditional matrix M has operator T=M E. Concatenation is operator multiplication; when inserted between two external vertices its effective wire is E T. All actual two-port gadgets in the even algebra below have opposite port bipartitions and are connected loopless cubic multigraphs, counting open ports toward degree.

The doubled-edge dipole (two cubic vertices with two parallel internal edges) has M[(a,b),(c,d)]=[a!=c][b=d](R+[b=0]). Thus its operator T is K_Q tensor D K_h, where K_j=all-ones minus identity and D=diag(R+[b=0]). Split the a-space into constants (+) and zero-sum (-); split the b-space into radial r (value at 0, common value at nonzero b) and z (zero at 0, sum zero on nonzero b). On r, D K_h has matrix C=[[0,Q^2],[R,R^2]], acting on column values (b=0,b!=0). On z its eigenvalue is -R. The four sector annihilators of T are

    t^2-R^3 t-R^3 Q^2, t^2+R^2 t-R Q^2, t+R^2, t-R.

They are pairwise coprime. The discriminant R^4+4 R Q^2 lies strictly between (R^2+2R+1)^2 and (R^2+2R+2)^2 (differences 2R^2-1 and 4R+4). Thus C generates a quadratic field over the rationals, and the two quadratic annihilators are distinct irreducibles. Their product with the two linear factors has degree six and nonzero constant term. Polynomial CRT gives the four exact projectors P_{+r}, P_{-r}, P_{+z}, P_{-z}; every polynomial in T reduces to a combination of T^1,...,T^6, so each branch uses at most 12 vertices, with no zero-length physical branch. These projectors and coefficients depend only on h.

## 3. New two-wire radial generator

Write P=P_{+r}. E P has entries independent of the two a labels, and its per-entry b-type matrix is (1/Q) W, where type 0 means b=0, type 1 means b!=0, and

    W = [[0,1],[1,R/Q]].

This follows directly by averaging over a, and over nonzero b. Take two cubic vertices with one exterior port at each; connect their other two ports by two such effective wires. Denote the resulting conditional matrix by M. Compress its operator to P M E P, denoted V. Each of the two wires and two exterior projectors is realized by a chain of at most six dipoles, so V is a rational combination of connected bipartite cubic two-port gadgets on at most 50 vertices.

For fixed exterior state (a,b) at a cubic vertex the two interior labels x,y are nonzero and satisfy x+y=b. The states on their ports have other-label sums a+y and a+x. There are R+[b=0] ordered pairs, exactly [b+a!=0] pairs with a+x=0 (and likewise for a+y), and [b=-2a] pairs with both zero. Let t=|H[2]|-1. Averaging over each of the two radial exterior state classes yields the 2-by-4 matrix of ordered type counts (00,01,10,11),

    z=t/Q, w=(Q-t)/Q^2,
    N = [[z,1-z,1-z,Q-2+z],
         [w,R/Q-w,R/Q-w,R-2R/Q+w]].

The b=0 average uses exactly t nonzero involutions; in the b!=0 average each a not of order two has one matching b=-2a. In particular all these coefficients depend only on h,t. With E_r=[[0,Q],[1,R]], the radial action of V is exactly

    V_r = N (W tensor W) N^transpose diag(1,Q) E_r / Q.       (1)

Indeed the two internal wire factors give 1/Q^2, P averages at both exterior ports, and converting the conditional per-entry values to an operator multiplies by radial state multiplicities Q,Q^2. The operator vanishes on the other three sectors.

The (0,0) entry of V_r C-C V_r is p(Q,t)/Q^5, where

    p(q,t)=q^7-3q^6+5q^5-7q^4+q^3 t+6q^3-q^2 t^2
           +2q^2 t-6q^2-2q t^2+5q t-t^2.

This identity follows by multiplying (1), or the cleared integer products in the Lean certificate. It is strictly positive for q>=3 and 0<=t<=q. Set x=q-3; the endpoint identities and interpolation identity are

    p(q,0)=q^2(x^5+12x^4+59x^3+146x^2+180x+84)>0,
    p(q,q)=q^2(q-1)^3(q^2+2)>0,
    q p(q,t)=(q-t)p(q,0)+t p(q,q)+q(q+1)^2 t(q-t)>0.

Therefore V_r is not in the quadratic field F=Q_rational[C]. The four matrices I,C,V_r,C V_r form a rational basis of M_2(Q_rational): a relation X+Y V_r=0 with X,Y in F and Y!=0 would imply V_r in F; Y=0 then forces X=0. Multiplication by C on +r is implemented by P T/R (at most 12 vertices). Hence **every operator on +r, zero elsewhere**, is realized with at most 62 vertices per branch. In particular E^{-1} times the all-ones matrix of the full state space is of this kind. Its effective wire E T is precisely the all-ones matrix, with entry 1 for every two half-edge states. This gives a separable virtual free-stub pair: two ports on opposite bipartitions can be independently given weight 1 by a connected physical two-port wire. There is no claim of a physical one-port cubic bipartite cap, which is impossible by degree balance.

Different t2 is already separated without using any t-dependent coefficients: the trace of V is the count of its two-port gadget closed by an ordinary edge. The closure is a connected bipartite cubic multigraph, with at most 50 vertices. Formula (1) gives

    trace(V_r(t))-trace(V_r(u))
      = -(t-u)((Q+1)^3(t+u-2)+2)/Q^6.

For distinct integer t,u and Q>=3 this is nonzero, since (Q+1)^3 cannot divide 2. The defining coefficients of V used only h; thus some closed physical branch distinguishes any two groups with differing t2.

## 4. Recovering E, its inverse and D0 in the physical even algebra

The degree-two tensor A is (A f)(a,b)=[b!=0]f(b,a), and J has entries [a+b=c+d]. A formal cubic vertex with two active ports and one free weight-1 stub has tensor B=J-A: the third nonzero label is determined, and is forbidden exactly when the two active labels already sum to U. Its formal operator is B E. Two such stubs on opposite sides are jointly realized by the separable wire of Section 3.

On functions u(a) times radial b-values, the compressed matrices M_+=P_{+r} B E P_{+r} and M_-=P_{-r} B E P_{-r} act on the b-coordinate as

    M_+ = [[R,Q+R^2],[R^2/Q,R^2+R/Q]],
    M_- = [[-1,1],[1/Q,-1/Q]].

For verification, let (y0,y1)=(Q x1,x0+R x1) be the radial values after E and S_u=sum u. The J output at b=0 is y1 S_u+(y0-y1)u(a); its average over b!=0 is y1 S_u+(y0-y1)(S_u-u(a))/Q. The A output at b=0 is zero and its nonzero-b average is y1 S_u/Q. Subtract and project the a-coordinate to constants or zero-sum. Both displayed matrices are rank one, with nonzero trace.

The square M_+^2 (or M_-^2) is physically realizable: concatenate two formal B E relays with three projectors P_{+r} (or P_{-r}) at the ends and in the middle; their stub ports are on opposite sides since the intervening gadget has even parity. Connect them using the separable wire. Each branch has <=2+3*12+62=100 vertices. Divide by the nonzero trace to realize M_+ or M_- in the even algebra. A nonzero singular matrix cannot belong to F, so I,C,M_±,C M_± span the entire radial matrix algebra in each corresponding a-sector, with branch size <=112. This acts identically on the a factor (including all Q-1 zero-sum directions). The z sectors are already available from the dipole CRT. Thus E (radial E_r, z eigenvalue -1), its inverse, and D0=[b=0] (radial diag(1,0), zero on z) are physically realized even operators with branches <=112 vertices. Coefficients depend only on h,t2.

## 5. Odd relay realization with exactly one unmatched stub

Using E^{-1}, the formal B itself is the product B E E^{-1}. This has one cubic relay, one free stub, and an even gadget of size <=112. Its exterior ports are on the same side as the stub. In contrast E,E^{-1},D0 are even physical operators, with exterior ports on opposite sides.

Define

    Jstar = B D0 B D0 B,      X = Jstar-B.

In every nonzero total-U block there is exactly one state with b=0, and its B row and column are all ones. It follows B D0 B=J on that block, hence B D0 B D0 B=J. In the U=0 block D0 vanishes, so Jstar is precisely J restricted to U!=0. Thus X=A there (a partial involution, X^3=X), while on U=0, X=A-J with A an involution, AJ=JA=J and J^2=QJ. Its constant-subspace eigenvalue is 1-Q=-R and its other eigenvalues are +/-1. It follows exactly that

    Jzero = -Q (X^3-X)/(R(R^2-1)),
    A = Jstar+Jzero-B.                                     (2)

The crucial parity improvement is that every term of (2) has an ODD number of B relays, at most nine, with at most six D0 factors. Append E to get the required degree-two operator A E. In any physical expansion of an odd product the B vertices alternate bipartitions, since intervening even operators preserve opposite exterior port colors and the joining edges flip colors. If there are 2k+1 B relays, pair k opposite-side stub pairs using the all-ones wires. The single remaining free stub is on the same side as both exterior ports. Each branch is connected and has <=9*(1+112)+6*112+112+4*62=2049 vertices. All free-port weights are exactly 1 under this formal interpretation. This realizes a degree-two vertex with one unmatched stub, not an impossible physical bipartite one-vertex deficit cap.

For a degree-one vertex, take a formal cubic vertex with one active port and two free stubs, both on the same side as that port. Its vector has value M0(a,b)=R+[b=0] by counting the two nonzero stub labels summing to b. It is a nonzero radial vector in +r. Section 3 realizes a rational operator taking M0 to the literal leaf L(a,b)=[b=0] (choose any radial 2-by-2 matrix with this action). Attach that even gadget to the active port. Branch size <=63, with the two unmatched stubs on the same side as the new active port.

## 6. Mirrored copies and exact transfer

Take two disjoint copies of a connected bipartite subcubic G, reversing the designated bipartition on the second. Substitute (2) at each degree-two vertex and the two-stub leaf construction at each degree-one vertex; degree-three vertices are unchanged. Expand each rational combination independently. Each substituted gadget has all its active ports and unmatched stubs on the original vertex side, so all original edge contractions remain bipartite. Pair the one or two unmatched stubs at each vertex with its corresponding stubs in the mirror copy, using the all-ones effective wires. They join opposite sides. Every physical branch is cubic, bipartite and loopless, since all gadgets are connected and every inserted edge connects different vertices. If any deficit exists the two connected copies are joined; otherwise G was cubic to start with.

All such stub pairs contribute exactly 1 on every choice of their end states. Finite distributivity of the tensor contraction therefore gives Z_H(G)^2, not a correlation of the two copies. Every branch has at most 2*2049 n+2*62 n=4222 n vertices: at most two unmatched stubs per original vertex, with one cross-copy wire per matched pair. All coefficients are common to groups of the fixed h,t2. Thus for same t2 groups, a bipartite subcubic count difference yields a cubic bipartite multigraph count difference.

A27's compact logarithmic detector has bipartite branches via the planar comb embedding established in the previous A70 transfer. Some connected component distinguishes; its order is at most 29 l+28 w-14 epsilon-10 for P_min>2, with l=floor(log_2 P_min)+popcount(P_min)-1, w=popcount(P_min)-1, epsilon=P_min mod 2. If t2 differs use the <=50 vertex construction. Multiplying the compact bound by 4222 proves the uniform logarithmic upper bound in the bipartite cubic multigraph class; the earlier unrestricted lower bound remains applicable. For fixed g the cyclic prime cover of Section 5 of [cubic transfer](cubic-transfer-agent70.md) preserves bipartiteness as well as cubicity, and yields simple 2-connected girth>=g witnesses of polynomial order in log h. The proof uses the same fixed p not dividing the branch discrepancy; no assertion of a constant p independent of h or log P_min is made.

## 7. Reproduction and scope

[Exact Python diagnostic](../sims/bipartite_cubic_agent70.py): nine Abelian groups of orders 4,5,6,8,9, 386 half-edge states, 1336 literal compressed-sector entries, 21364 literal two-wire conditional matrix entries, exact odd recovery of Jstar and Jzero in every state, and 3315 radial and adjacent trace tests up to Q=80. Local PASS. The rational arithmetic is exact. The general identities, physical realizations, gluing and cover consequences are analytic; none relies on a finite parameter cutoff.

[Lean 4.36.0-rc2 certificate](../sims/BipartiteCubicAgent70.lean) kernel-checks the scaled commutator and trace difference identities, both endpoint polynomials, positive chord interpolation, all-integer trace separation, odd-stub and branch arithmetic. Nine principal axiom reports use only propext, Classical.choice and Quot.sound, no sorryAx. It does not formalize the group-state tensor network or the cover theorem. Independent review and scoped priority are pending. The original Anholcer-Cichacz P3.5 priority HOLD remains unchanged; no additional original count.
