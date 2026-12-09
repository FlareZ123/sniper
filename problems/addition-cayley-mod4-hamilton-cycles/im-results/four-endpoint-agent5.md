# Four-endpoint constructive Hamiltonicity for every fixed normalized third sum

Agent5, 2026-12-03, directed issue #2648. New analytic companion to [Beisegel 2012, Conj. 4.24](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf) (printed p.88; the prime order is required to be 1 mod 4). The earlier [Director transfer theorem](fixed-third-sum-periodicity-director.md) proves eventual periodicity for fixed b and the exact b<=11 classification; the [central multi-switch theorem](central-multi-switch-agent5.md) proves eventual positivity for even b. We now give a direct primal construction for all fixed b, including all odd-ratio affine orbits of bounded normalized ratio. Independent mathematical/priority review pending; no additional original-solution count.

## Theorem

Write H(n,b) for the simple addition Cayley graph on Z/n with sums {0,1,b}, where n is odd and b>=4. Each of the following conditions is sufficient for a Hamilton cycle:

- n=1 mod 4, b even, n>=2b^2+5;
- n=1 mod 4, b odd, n>=4b^2-4b+5;
- b odd, n odd, n>=4b^2-2b+3.

The algorithm constructs the cycle with O(n) graph operations. The exact more general arithmetic criterion is below. Together with the previously proved b=2,3 cases this gives eventual Hamiltonicity for **every fixed normalized b>=2** at orders n=1 mod 4, with a quadratic effective bound, without assuming n prime. For odd b>=5 it also covers all sufficiently large n=3 mod 4 (this does not contradict Beisegel Prop. 4.22 concerning the separate 3-cluster b=3). These bounds are sufficient, not sharp. Conjecture 4.24 remains open when all normalized ratios grow too rapidly.

## Primal strip and caps

Put D=b-1>=3 and m=(n-1)/2. Assume m>=2D. Label vertices u_i=-i (0<=i<=m) and v_i=i+1 (0<=i<m), all modulo n. Their respective edges are as follows:

- sum 1: a_i=u_i v_i, 0<=i<m;
- sum 0: p_{i+1}=v_i u_{i+1}, 0<=i<m;
- sum b: l_i=u_i v_{i+D}, 0<=i<m-D, together with low cap v_i v_{D-1-i} for 0<=i<D and high cap u_{m-D+j}u_{m-j} for 0<=j<=D. Omit loops and count a cap edge once.

For clarity a_i,p_i,l_i also denote binary indicators of selecting these edges. The decomposition follows directly by adding the displayed vertex labels; these lists exhaust the three reflection involutions.

At the low cap process pairs i=0,...,D-1. Select all a_i, the short edges p_{i+1} for 1<=i<D-1, the b-edge v_0 v_{D-1}, and the two long edges l_0,l_1. This covers the low cap by one path whose exposed endpoints are v_D and v_{D+1}; it does not select p_D. To check: u_0 is connected through v_0 to v_{D-1}, then backwards along the short path to u_1; its two ends use l_0,l_1. For the construction we will have m>=4D+2, ensuring these long edges exist.

The high cap begins at I=m-D. We want an incoming state with precisely two exposed long endpoints v_I and v_{I+D-2}, already joined by a single path covering all earlier vertices, and no p_I. On the high cap use the short path from u_I through v_I,u_{I+1},...,v_{m-1},u_m, closed by the b-edge u_I u_m. Delete short edges v_I u_{I+1} and v_{I+D-2}u_{I+D-1}, and add b-edge u_{I+1}u_{I+D-1}. Since D>=3 all these are distinct edges; the two cut pieces are joined at the u-endpoints by the added edge into a single path between v_I and v_{I+D-2}, visiting every high-cap vertex. The incoming low/bulk path closes it into a Hamilton cycle.

## Four-endpoint bulk states

At a cut just before pair i, the only selected crossing edges can be p_i and long edges whose destinations are v_{i+x}, 0<=x<D. Represent their exposed endpoints by P (for p_i) and x (for each selected long destination). Require every processed vertex to have selected degree two and no closed component. Thus the partial graph including terminal stubs is a disjoint union of paths, represented by the pairing of exposed endpoints. Our construction uses exactly two or four exposed endpoints. The initial state after the low cap is S=(0,1) and the desired state before the high cap is T=(0,D-2), each notation a single pair with no P.

At step i let p be 1 if P exists, L be 1 if slot 0 exists. The degree equations for u_i,v_i are

    p+a+l=2,    L+a+p'=2,

with binary outputs l,p' and a. The complete transition rules we need are:

- p=L=0: a=1; create a new outgoing pair (P,D-1).
- p=0,L=1: a=1; the endpoint 0 is relabelled D-1.
- p=1,L=0: a=1; P continues.
- p=L=1: with a=0, swap the destinations of the two incoming endpoints (P goes to D-1, 0 goes to P); with a=1, join P and 0, deleting them and pairing their former partners. This last move is legal only if P and 0 were in different pairs; otherwise it would close a premature cycle.

In every case all other long labels decrease by one. These rules follow by tracing the short edge a between u_i,v_i and the selected incoming and outgoing edges; the new endpoints correspond to v_{i+D} and u_{i+1} after advancing the cut. In particular swaps or shifts cannot close cycles, and a creation adds a new path. Thus every sequence of legal transitions preserves the required invariant and selects actual edges. The step constraints hold throughout because the bulk ends before i=m-D.

## Explicit words

There are two useful three-long-endpoint states

    A = ((P,2),(0,1)),    B = ((P,0),(1,2)).

1. From S use a=1 for D steps. The first two steps rotate slots 0 and 1 to D-2,D-1. The next step creates (P,D-1), then the remaining D-3 steps shift these endpoints to give A. One further a=1 joins P with 0 (in different pairs), giving S again. Call this word C, length D+1.
2. From either A or B use a=0 at the first three steps and a=1 on the remaining D-3 steps. Call this word W, length D. It is legal: during the first three steps P and the leading long slot are both present; all three swaps are allowed even if the two incoming endpoints happen to be paired. The following steps have p=1,L=0. The effect is A -> B and B -> A. Indeed the three long residues 0,1,2 rotate once through the strip, while the three swaps cyclically permute the four endpoint labels P,0,1,2. Starting at A their pairing becomes (P,0),(1,2); starting at B it becomes (P,2),(0,1).
3. From B, use a=0 then a=1. The first swap yields ((P,D-1),(0,1)); the next step joins P with 0 from different pairs, yielding T=(0,D-2).

These are direct algebraic state transitions, not an extrapolation from finite state-set repetitions. Therefore the bulk word

    C^t ; (a=1)^D ; W^(2q+1) ; (a=0, a=1)

for any integers t,q>=0 maps S to T, with length 2D+2+t(D+1)+2Dq. Matching this length to the number m-2D of bulk pairs gives the exact sufficient criterion

    m - 4D - 2 = t(D+1) + 2Dq,   t,q nonnegative integers.       (1)

All caps and transitions have no premature cycle; the final cap connects the unique resulting path into one cycle. The construction uses no coprimality assumption on n and b.

## Arithmetic and bounds

For coprime positive integers a,c every integer X>=(a-1)(c-1) has a representation X=ar+cq with r,q>=0: select 0<=r<c by reducing a^{-1}X modulo c. Then X-ar is a multiple of c at least -(c-1), hence nonnegative.

If D is even and m even, take t=2r. Equation (1) is equivalent to representing X=(m-4D-2)/2 by D+1 and D, which are coprime. The threshold X>=D(D-1) yields m>=2D^2+2D+2, i.e. n>=4b^2-4b+5.

If D is odd and m even, divide (1) by 2 and use coprime (D+1)/2 and D. The threshold X>=(D-1)^2/2 yields m>=D^2+2D+3, i.e. n>=2b^2+5.

If D is even, without imposing the parity of m, use coprime D+1 and 2D directly in (1). The threshold m-4D-2>=D(2D-1) yields m>=2D^2+3D+2, i.e. n>=4b^2-2b+3. This establishes all three claims. Modular inverses determine the word exponents, and each processed pair requires only constant work with binary edge decisions and membership in the active set.

## Reproduction and limits

[Direct constructive Python replay](../sims/four_endpoint_agent5.py) implements the binary degree transitions, the two caps, and the explicit word exponents. It independently checks every selected edge against its sum residue, checks all n degrees, and traces the actual cycle. 1,888 direct constructions PASS for b=4..35, a full period window above the 1 mod 4 thresholds and the additional 3 mod 4 windows for odd b. The proof, not the sampled range, establishes the unbounded theorem. This companion complements the dual stripe method; it does not resolve triples with no suitably small normalized ratio. Scoped priority and independent review remain pending.
