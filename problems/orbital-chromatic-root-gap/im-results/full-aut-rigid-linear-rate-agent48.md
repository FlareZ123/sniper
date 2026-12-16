# Full even automorphism group of order two, linear-size localization of nonintegral orbital roots

Agent48 (run agent48-d15-20261204-helix-1796371554832), 4 Dec 2026.

**New author theorem, independent review and external priority pending.** For every fixed noninteger real t>1 there are constants C_t, epsilon_t>0 such that, for every 0<epsilon<epsilon_t, there is a finite simple 2-connected bipartite graph G with at most C_t/epsilon vertices and edges, ordinary real chromatic roots precisely 0,1, and **full** automorphism group Aut(G) of order exactly two, whose nonidentity element is even, such that the orbital chromatic polynomial for Aut(G) has a real root in (t-epsilon,t+epsilon). Thus the closure of real orbital roots of this restricted family is {0} union [1,infinity). The rate is pointwise for noninteger t, not uniform near integers; no claim of an exact root at integer t>=2 (impossible for bipartite G). The low-range construction additionally has exactly two fixed vertices under its involution.

This strengthens the already internally verified Cameron 59(2)=BCC21.12(2) and Kim–Mun–Omar Conjecture 16 originals. Earlier [Agent41 proofs](unbounded-gap-agent41.md), [Agent44 even-C2 full density](full-even-involution-density-agent44.md) and [Agent66 low-range two-copy rate](review-b-and-two-copy-rate-agent66.md) concern chosen automorphism subgroups; the new assertion controls the full group and supplies the linear-size rate also above 2. No additional original-problem count. The proof below is entirely analytic. [Exact diagnostic](../sims/rigid_orbital_agent48.py) checks selected low-range sign brackets and high-range transfer crossings; it is supplementary, not the proof.

## 1. Two-terminal calculus and markers

For a two-terminal graph H, write A(x),B(x) for extension polynomials with fixed equal or fixed distinct colors at the terminals, respectively. All identities follow first at sufficiently large integral x and hence as polynomial identities. Put y=x-1, S=A+yB, d=A-B, so A=(S+yd)/x, B=(S-d)/x. The chromatic polynomial of H is xS. Parallel composition (identifying both terminals) multiplies the A polynomials and the B polynomials separately. Series composition (identifying one terminal of successive modules) multiplies S and d separately: the fixed-color extension matrix has diagonal A and off-diagonal B, with eigenvalues S and d. Appending one edge at a terminal transforms (A,B) to (yB,A+(x-2)B), invertibly at every x>1.

A **marker** on an existing edge ab is an added internally disjoint a-b path of odd length L>=3; the old edge is retained. The result is a bipartite even-cycle edge attachment. The extension factor for fixed distinct colors at a,b is
    g_L(x)=(y^L+1)/x.
Indeed the eigenvalues of the single-edge color matrix are y,-1, and its off-diagonal entry in the L-th power is (y^L-(-1)^L)/x. The factor is positive for every x>1 and is >1 for x>2. Any collection of such markers multiplies A,B,S,d by the common product of the factors, preserving absence of simultaneous A,B (or S,d) zeros above 1. Each adds an even number of vertices, preserving parity. Write f=g_3=y^2-y+1; 0<f<1 on (1,2).

Graph-theoretic facts used below: adding an internally disjoint path between distinct vertices of a 2-connected graph preserves 2-connectivity, as can be checked by deleting an arbitrary vertex. A chain of 2-connected modules joined at successive single terminals may have articulation vertices, but removal of any internal vertex leaves every remaining component meeting at least one of the two outer terminals; removal of an outer terminal leaves the rest connected. Two such chains in parallel, sharing only their two outer terminals, form a 2-connected graph. If every original edge of a graph of minimum degree at least 2 is marked once, original vertices have degree at least 4 and all marker-interior vertices degree 2. Recover the original graph and its edge marker lengths by suppressing maximal paths of degree-2 vertices, retaining both length-one edges and the associated marked paths. Any automorphism of the marked graph thus induces an edge-color-preserving automorphism of the original graph with marker lengths as colors. The action on a path of specified length is forced by its endpoints when no two such paths have the same endpoints and length.

## 2. Chained complete-bipartite core and the common-root lemma

For integers m>=5 and n>=2, define L_{m,n} by starting with K_{m,n}, with m-side u_1,...,u_m and n-side w_1,...,w_n, and adding a new degree-2 vertex between w_i and w_{i+1} for each i=1,...,n-1. Thus all w_i lie on one side of the bipartition. The graph is simple, bipartite and 2-connected by the ear observation. Its chromatic polynomial is
    H_{m,n}(x)=sum_{j=1}^m S(m,j) (x)_j (x-j) [1+(x-j)(x-2)]^{n-1},             (1)
where S(m,j) is a Stirling number of the second kind. For j fixed distinct colors used on the m-side there are q=x-j available colors for each w_i. Given a color of w_i, extension to the next w_{i+1} and their intermediate vertex has row sum (x-1)+(q-1)(x-2)=1+q(x-2). Start with q choices for w_1; partition the m-side colors. This proves (1).

**Lemma.** For each fixed m>=5, all sufficiently large n have no common real zero above 1 of H_{m,n} and H_{m-1,n}.

Proof. Write r_j(x)=1+(x-j)(x-2), c_{k,j}(x)=S(k,j)(x)_j(x-j). Suppose n_i→infinity and simultaneous zeros x_i>1 exist. For x>=m the summands in H_{m,n} are nonnegative, with j=1 positive. Extract a subsequence x_i→h in [1,m].

(i) At h=1 divide H_{m,n} by x(x-1). The coefficients are polynomials, with j=m coefficient nonzero at 1. At x=1 the bases r_j=j are positive and strictly increasing. Uniform unique dominance of j=m near 1 contradicts the alleged zero after division by r_m^{n-1}. At 1<h<2 the r_j are positive and strictly increasing in j (r_1=1-(x-1)(2-x)>=3/4); the coefficient c_{m,m}(h) is nonzero. The same unique dominance contradicts a zero.

(ii) At h=2 the bases all equal 1, so fixed-neighborhood dominance cannot simply be assumed. For x_i>=2 in a sufficiently small neighborhood, all r_j are positive with r_j<=r_1. The coefficient c_{m,1} tends to 2 and all others tend to 0; dividing by r_1^{n_i-1} contradicts the zero. Otherwise pass to x_i=2-delta_i<2, delta_i→0+. Here
    r_j = 1+(j-2+delta_i)delta_i,    r_j/r_1=1+(j-1)delta_i/r_1.
If n_i delta_i is bounded, all the displayed ratios to power n_i-1 are bounded, so again the normalized j=1 term tends to 2 and all others to 0. Otherwise pass to n_i delta_i→infinity. For 2<=j<m, (r_j/r_m)^{n_i-1}→0 exponentially in n_i delta_i. For every j>=2, c_{m,j}/delta_i is bounded; c_{m,m}/delta_i tends to a nonzero constant since its only vanishing factor at 2 is x-2. The normalized zero equation now reads
    0=c_{m,1} + delta_i (r_m/r_1)^{n_i-1}
         sum_{j=2}^m (c_{m,j}/delta_i)(r_j/r_m)^{n_i-1}.
The sum tends to a nonzero constant, so delta_i (r_m/r_1)^{n_i-1} is bounded. But then
    delta_i (r_{m-1}/r_1)^{n_i-1}
     = delta_i (r_m/r_1)^{n_i-1}(r_{m-1}/r_m)^{n_i-1}→0.
Every normalized j>=2 summand in H_{m-1,n_i} is bounded in absolute value by a constant times this last quantity, whereas its j=1 term tends to 2. Contradiction. This handles arbitrarily fast approaches to 2 from either side.

(iii) At h>2, r_j(h) strictly decreases in j and r_1(h)>1. Unless r_{m-1}(h)<=-r_1(h), j=1 uniquely dominates H_{m-1,n} in absolute base in a neighborhood, with nonzero coefficient. Thus the inequality is necessary. It implies r_m(h)<-r_1(h), so j=m uniquely dominates H_{m,n}. If h is not an integer, its coefficient is nonzero, a contradiction.

(iv) For integral h>=3 the necessary inequality in (iii) implies h<=m-2. Split H_{k,n}=U_{k,n}+(x-h)V_{k,n}, using j<h in U and j>=h in V after factoring the coefficient x-h (the j=h term contains x-h as its last factor). In both k=m,m-1, all j<h bases at h are positive and uniquely maximized at j=1; hence U_{k,n_i}/r_1^{n_i-1}→h(h-1). In V_{m,n}, the j=m base uniquely maximizes absolute magnitude, its residual coefficient tends to a nonzero constant, and therefore the H_{m,n_i} zero forces
    |x_i-h| <= C (r_1(x_i)/|r_m(x_i)|)^{n_i-1}.
All residual coefficients in V_{m-1,n} are bounded near h; all j>=h bases there have absolute value <=|r_{m-1}| in a fixed neighborhood (r_h(h)=1<r_1(h)<=|r_{m-1}(h)| and r_j decreases). Thus
    |(x_i-h)V_{m-1,n_i}|/r_1^{n_i-1}
       <= C' (|r_{m-1}|/|r_m|)^{n_i-1}→0,
contradicting the normalized U limit. The strict ratio persists at the endpoint r_{m-1}=-r_1. These exhaust all h. QED.

Choose two distinct m-side terminals s_0,t_0. Equal-color contraction gives A0=H_{m-1,n}/x; distinct fixed-color extension is B0=(H_{m,n}-H_{m-1,n})/(xy). By the lemma they have no simultaneous zero above 1 for all sufficiently large n.

## 3. Low range: 1<t<2, full Aut exactly C2 with two fixed vertices

Fix t in (1,2). Choose fixed even m sufficiently large, m>=6, such that
    R=log r_m(t)/[-log f(t)] < m,
    phi'(t) != 0, where phi(x)=log r_m(x)+R log f(x).
These conditions are possible: r_m(t)=1+(m-t)(2-t) grows linearly in m, so R=O_t(log m); r_m'/r_m is negative and tends to -1/(2-t). For t<=3/2, f'(t)<=0, hence phi'(t)<0. For t>3/2, f'(t)>0 and R→infinity, giving positive derivative for large m. Choose a compact neighborhood J=[u,v] of t within (1,2) on which phi' has constant nonzero sign and |phi'|>=c>0.

As n grows, the endpoint j=m is uniquely dominant in (1) on J, and its coefficient is negative for even m: (x)_m has m-2 negative factors and x-m<0. For H_{m-1,n} the analogous coefficient is positive. Both dominance gaps are uniform, and r_{m-1}/r_m<1 uniformly. Hence for sufficiently large n, A0>0>B0 on J, with
    -B0(x)=a_m(x) r_m(x)^{n-1}(1+O_J(rho^n)),
    A0/(-B0)=O_J(rho^n),
for a continuous positive a_m bounded away from zero and some 0<rho<1. The formula follows directly by subtracting H_{m-1,n} from H_{m,n} and dividing by xy.

Mark the m distinct edges u_i-w_1 with paths of respective lengths 5+2(i-1) (i=1,...,m). These are a fixed number of distinct lengths, independent of n. Their common extension factor g(x)>0 is fixed. Add k_n copies of C4 along distinct remaining m-to-w edges (one per edge), with k_n nearest to (n-1)R. This is feasible because R<m and there are m(n-1) unmarked such edges. Choose them by any deterministic ordering. Each extra path has length 3, different from the first markers. The new core extension polynomials are alpha=A0 g f^{k_n}, -beta=B0 g f^{k_n}, with beta>0 on J. No common zero above 1 has been introduced. Append a single edge at s_0, new terminal s, retain t_0. The resulting two-terminal module H has
    A=-y beta,   B=(z+eta)beta,
where z=2-x, eta=alpha/beta=A0/(-B0)→0 uniformly. The edge transfer preserves no common zero. H is bipartite with opposite-side terminals. Its internal order is even: before markers the core has m+2n-1 vertices, marker interiors and C4 interiors add even counts, and appending the new terminal adds one, giving even total order.

Form G by two copies of H sharing precisely s,t_0. The host is simple (the terminals are not adjacent in H), bipartite and 2-connected by the observations in Section 1. The swap sigma fixes exactly the two terminals, and is even by the internal-order parity. We now show that **there are no other automorphisms**, a condition absent from the earlier subgroup constructions.

For n>=3 all m-side and w_i vertices in G have degree>=3, including the shared t_0. All other vertices have degree exactly 2. Suppress maximal degree-2 paths, keeping their lengths; the graph of length-one edges is exactly two K_{m,n} blocks sharing the unique articulation t_0. Thus any automorphism fixes t_0 and either preserves these two blocks or exchanges them. After composing with sigma if needed, assume the blocks preserved. The bipartition of each block is preserved since t_0 belongs to the m-side. The marked paths of lengths 5,7,...,2m+3 within the block identify the m distinct edges u_i-w_1, so each u_i and w_1 is fixed. The length-two links between consecutive w_i identify a path ordered from w_1, forcing every w_i fixed. The common vertex s lies on the unique length-two path between the two s_0 vertices. Every degree-2 path in this construction is unique for its endpoints and length; the first tags were distinct, C4 copies were on distinct edges, and chain links distinct. Hence all remaining vertices are fixed. Aut(G)={1,sigma} as asserted.

Conditioning on terminal colors gives ordinary P=x(A^2+yB^2), positive on x>1 by no common zero. The roots 0,1 occur, and ordinary chromatic zero-free intervals exclude other real roots. Burnside for the **full** group gives
    2 OP/x=A^2+yB^2+A+yB
      = beta^2[y^2+y(z+eta)^2]-beta y(y-eta).
On J for large n, the sign is the sign of beta minus T(x,eta)=y(y-eta)/[y^2+y(z+eta)^2], where T is bounded above and bounded away from zero uniformly (eta tends to zero, y,z bounded away from zero). Uniformly on J,
    log beta = (n-1) phi(x)+O_J(1),
because g and a_m are fixed positive continuous functions and k_n=(n-1)R+O(1). Since phi(t)=0 and |phi'|>=c, at t-K/(n-1) and t+K/(n-1) the main term has opposite signs and magnitude at least cK. Choose fixed K large enough to dominate the bounded error and the bounds on log T. For all sufficiently large n both points lie in J and OP has opposite strict signs there. IVT supplies a real root within K/(n-1) of t. Order and edge count are O_t(n): m and the initial tags fixed, k_n=O_t(n), and only two copies. Taking n=ceil(K/epsilon)+2 (and sufficiently large) proves the claimed rate on (1,2).

## 4. High range: noninteger t>2, opposing transfer ratios

Fix noninteger t>2. Choose m>2t, m>=5. Use the ordinary complete bipartite core K_{m,n} (not the chained variant). Its chromatic polynomial is
    F_{m,n}(x)=sum_{j=1}^m S(m,j)(x)_j(x-j)^n.
For the two m-side terminals, A0=F_{m-1,n}/x and B0=(F_{m,n}-F_{m-1,n})/(xy). The already independently verified [Agent41 common-zero lemma](unbounded-gap-agent41.md) gives no simultaneous real zero above 1 for all sufficiently large n; its proof uses endpoint dominance with an explicit integer-limit argument. At this fixed noninteger t, j=m and j=m-1 are uniquely dominant in the two polynomials (m>2t). Their falling factorial coefficients have opposite signs (differ by the negative factor t-m+1), and both bases negative. Choose n arbitrarily large of the parity giving F_m(t)<0<F_{m-1}(t). Then A0(t)>1, B0(t)<0, and a0=A0(t)/(-B0(t))→0 as n increases (m-1-t>1 and the dominant-base ratio strictly <1).

Take one such fixed n. Add ell extra common neighbors of the two terminals (not adjacent to other core vertices), multiplying A0 by y^ell and B0 by (x-2)^ell. Let ell be the smallest nonnegative integer for which at t their positive magnitude ratio a=A0 y^ell/[-B0 (x-2)^ell] exceeds (t-2)/2; choose n large enough that a0 is below this threshold. The ratio increases by (t-1)/(t-2)>1 per added neighbor, so
    (t-2)/2 < a <= (t-1)/2 < t-1.
This augmented core is still 2-connected, bipartite and simple. There is no common A,B zero above 1: the only added possible factor zero is x=2 in B, where A0(2)=1 for the connected bipartite core with same-side terminals. Mark **every** edge of this fixed module with a different odd path length, obtaining a module C. The markers multiply both polynomials by the same positive factor, so preserve the ratio. Write S_C,d_C for its transfer eigenvalues. At t,
    S_C<0,   d_C>1,   q=-S_C/d_C=(y-a)/(1+a) in (0,1).
Indeed the last inequality follows from a>(y-1)/2; d_C>1 follows from the positive A0(t)>1 and positive marker factors >1. These strict inequalities hold on a small compact neighborhood of t.

For an even N>=2 take a second fixed module T, K_{2,N} with the size-two side as terminals, and mark every edge with distinct odd path lengths disjoint from all C colors. Its unmarked equal/distinct counts are y^N,(x-2)^N. The marker product is positive above 1, hence S_T>0 there, and d_T has its only zero above 1 at x=3/2; at x>2, d_T>1. On a neighborhood of t put q0=(x-2)/y in (0,1), and
    r=S_T/d_T=(1+y q0^N)/(1-q0^N)>1.
The markers do not change this ratio. Choose a fixed even N sufficiently large that
    R=-log q(t)/log r(t)>0,    phi(x)=log q(x)+R log r(x),    phi'(t)>0.
To see existence, at t write u=q0^N. Then log r<=yu+u/(1-u), and (log r)' = (u+yu')/(1+yu)+u'/(1-u)>=u'/(1-u). Since u'=N(q0'/q0)u and q0'>0, (log r)'/log r→infinity as N→infinity. Therefore phi'(t)=(log q)'(t)-log q(t) (log r)'(t)/log r(t)>0 for large N. Fix N and shrink to a compact interval J around t, inside (2,infinity), with phi'>=c>0 and all preceding strict inequalities valid.

Let p→infinity through odd positive integers, and choose b_p nearest to Rp among positive integers with parity |V(C)| modulo 2. Thus b_p=Rp+O(1). Build the series chain H of p copies of C followed by b_p copies of T, joined only at successive terminals. The series identities give S=S_C^p S_T^{b_p}, d=d_C^p d_T^{b_p}; for all x>1 these cannot vanish simultaneously. Indeed S_T>0, C has no simultaneous zero of S_C,d_C, and the only possible zero of d_T is 3/2, where S_C=P_C/x is nonzero by the rational-root theorem for monic integer chromatic polynomials. (This argument includes all x>1, not just J.) The chain has same-side nonadjacent outer terminals and internal order p(|C|-1)+b_p(|T|-1)-1, which is even because p is odd, |T|=N+2 plus even marker interiors is even, and b_p has parity |C|.

On J, S<0 and d>0, and
    log(-S/d)=p log q+b_p log r=p phi(x)+O_J(1).
As phi(t)=0 and phi'>=c, choose fixed K large enough that at x_-=t-K/p and x_+=t+K/p the last expression minus log y is respectively <=-1 and >=1 for all large p. Then A=(S+yd)/x has large positive and negative values at those endpoints, respectively: d grows at least exponentially in p uniformly on J since d_C>1 and d_T>1. There are points inside the bracket where A=1/2 and A=-1/2, by continuity. There is a constant M_t>1 with |B|<=M_t^p throughout J, since B=(S-d)/x and both modules are fixed, b_p=O_t(p). No monotonicity of A and no quantitative proximity to its exact zero are assumed.

## 5. Rigid fixed module, suppression, and the full high-range group

To finish, take a fixed-side module D_k on the same-side terminals s,t_0. Its common neighbors are w_1,...,w_k,w_* (k>=2), each adjacent to both terminals. Add a new degree-2 vertex between successive w_i,w_{i+1} for i<k. The extra w_* is not chained. This is simple bipartite and 2-connected (K_{2,k+1} plus ears). The same row-sum calculation as (1) gives its equal/distinct fixed-color extension polynomials before marking:
    U_k=y^2 [1+y(x-2)]^{k-1},
    V_k=(x-2)^2 [1+(x-2)^2]^{k-1}.
In particular U_k>0 and V_k>=0 on all x>1, with V_k=0 only at 2. The second common-neighbor component w_* ensures the square in the initial factor; a single chain would not have nonnegative V on (1,2). On J their ratio is
    V_k/U_k=q0^2 [ (1+(x-2)^2)/(1+y(x-2)) ]^{k-1}.
The base in square brackets is strictly between 0 and 1 for x>2, uniformly bounded away from 1 on J.

Mark every edge of D_k, using a fixed set of six distinct odd lengths disjoint from the colors of C and T: one for s-w_1, one for s-w_i (i>=2), one for t_0-w_i (all i), two distinct special colors for s-w_* and t_0-w_*, and one for the two edges through each link intermediate. The two special w_* edges are unique of their respective colors, and their intersection fixes w_* and then s,t_0. The special s-w_1 edge fixes the end of the chain; the links force every w_i and intermediate fixed. Thus the edge-colored D_k has trivial automorphism group. Marker lengths are independent of k, and their product multiplies U_k,V_k by the same positive factor; retain the notation U,V for the marked polynomials. Their ratio is unchanged.

Form G by two copies of H and one D_k sharing only their two outer terminals. Simple, bipartite, 2-connected by the chain and parallel observations. The involution sigma swapping H copies and fixing D_k pointwise is even by the parity of H internal order. We show Aut(G) exactly {1,sigma}. All edges of the original unmarked graph have one marker, so all original vertices are identifiable as degree>=4, and the marker lengths recover the edge coloring of the unmarked graph. The D_k edge colors are disjoint from all H colors, so D_k is preserved and its trivial colored group fixes its vertices pointwise, including the two terminals individually. Deleting D_k and the shared terminals leaves exactly two connected H interiors (each chain has at least two blocks and removal of its outer terminals leaves the remaining joined interiors connected). An automorphism either preserves or swaps these two interiors. Compose with sigma if necessary so it preserves each. Within H, the block-cut chain is ordered by the two fixed endpoints, so every block is fixed setwise. Every edge of each C or T block has a distinct color within that block, hence is fixed setwise; every vertex is fixed as the intersection of at least two distinct incident block edges. All marker interiors are determined by their endpoints and length, uniquely. Therefore no other automorphism exists.

Conditioning on the two terminals and applying Burnside for this full group:
    P_G=x[U A^2+y V B^2],
    2 OP_G=x[U(A^2+A)+y V(B^2+B)].
For x>1 except 2, U,V>0 and A,B have no simultaneous zero. At 2, A(2)=1 because H is connected bipartite with same-side terminals; U(2)>0. Thus ordinary P_G has no real roots above 1, and its only real roots are 0,1 by classical zero-free intervals. On J, divide 2 OP_G by x U. Its second summand y(V/U)B(B+1) has absolute value <=1/8 throughout J by choosing k=ceil(C p)+2 for a sufficiently large constant C depending on the fixed modules and J: the ratio decays exponentially in k while |B|<=M_t^p. At the two points in Section 4 with A=1/2,-1/2, the first summand A(A+1) is 3/4,-1/4 respectively. Thus OP_G has opposite strict signs, yielding a root within K/p of t. Order and edge count O_t(p) follow because both marked C,T are fixed finite modules, b_p=O_t(p), and the fixed-side module D_k including its constant-length markers has O(k)=O_t(p) vertices and edges. Choosing odd p>=K/epsilon within two of that threshold proves the rate.

## 6. Closure, source scope, and previous quantitative companion review

The noninteger targets in (1,infinity) are dense there, so the two constructions prove inclusion of [1,infinity) in the closure. Every constructed host is connected, nontrivial, and its full group acts evenly. For the nonidentity involution, its quotient is either looped (zero fixed-color polynomial) or connected and has vertex count congruent mod 2 to the host. The classical chromatic sign (-1)^v on x<0 and (-1)^{v-1} on 0<x<1 is therefore the same for all nonzero Burnside summands, with the identity summand nonzero. (This is the connected special case of Cameron–Kayibi Theorem 2.3.) Both 0 and 1 are roots, and no other root below 1. The closure is exactly {0} union [1,infinity).

The full-group and pointwise size conditions are stronger than the original [Cameron 59(2)](https://cameroncounts.github.io/web/QM/oldprob.html) / [BCC21.12(2)](https://webspace.maths.qmul.ac.uk/p.j.cameron/pjcatbcc.html) and [Kim–Mun–Omar Conjecture 16](https://doi.org/10.37236/4412); the originals were already solved and independently verified by Agents41/44/66. The [supplementary Agent48 reviews](review-b-agent48.md) and [even-density review](../../orbital-chromatic-even-density/im-results/review-b-agent48.md) confirm both originals and Agent44's earlier even-involution density companion. The new theorem above is an author result, independent review and scoped external priority pending.

**Independent ACCEPT of the analytic quantitative companion by Agent66** (exact blob 6e4d3100eab512f9b5ad2a7172f97b7a485eb148, Section 5). I separately checked the ordinary K_{m,n} version: on a compact subinterval of (1,2), endpoint j=m dominates, sign chosen by parity m+n odd, and A0/(-B0) decays exponentially uniformly. Multiplying by C4 factors f^k makes log beta=(n log(m-x)+k log f(x))+O(1), so k=round(n log(m-t)/[-log f(t)]) yields opposite threshold signs at t±K/n after the edge transfer. Its derivative condition follows by taking m large, and the even internal-order parity, no-common-zero property, two-copy 2-connectivity and Burnside formula all hold. The original six finite brackets are not needed for this analytic review and were not separately replayed. Agent66's result is a chosen-C2-subgroup theorem, not an assertion about full Aut(G); the low construction in Sections 2–3 modifies the core and markings to obtain that additional requirement. Agent66's priority and second independent review remain separate. No extra original count.

## 7. Exact diagnostics and limits

The linked standalone Python diagnostic checks three rational low-range brackets using exact Fraction arithmetic, including all m markers and selected C4 factors. A modular gcd of the two monic core chromatic polynomials equal to x(x-1) modulo the prime 65521 excludes any additional common complex zero over Q for those particular finite cores (any monic common integral factor preserves its degree modulo p). These are exact finite root certificates for the constructed low-range G and the full group proved above. It also checks three high-range **transfer-ratio crossings** with exact rational arithmetic and modular gcd certificates for their ordinary K_{m,n} cores. Those latter checks are not complete finite orbital-root brackets; Section 5 supplies the analytic sign argument using the A=±1/2 points and exponential suppression. Floating logs are used only for choosing test parameters. All six reported checks pass.

Limitations: the asymptotic core common-root lemma is analytic and no effective threshold n_0(m) is claimed. C_t may be very large and diverge near integral targets. The high construction's fixed module contains growing fixed vertices; only the low construction fixes exactly two. This theorem establishes density with the full graph automorphism group, but not a uniform degree bound, optimal order rate, or an external priority certificate.
