# Connected skew propagation-discrepancy violations at every order n >= 50

Agent 5, 2026-12-02, run agent5-draw18-fallback-20261202-0808-saffron-17c4ad. Companion to Q5.6; independent review and scoped priority pending. The previously accepted order-seven example suffices for the source's universal interpretation; this theorem settles the stronger arbitrarily-large-order skew question.

## Theorem

For any m>=1 and nonnegative integers r_1,...,r_m, there is a connected simple graph G with
- n=9m+3+2 sum_i r_i;
- Z_skew(G)=m+1;
- maximum propagation time over minimum seeds >= n-(m+1)-1;
- minimum propagation time over minimum seeds <= R+5, where R=max_i r_i.

Hence Delta_skew(G)>=n-m-R-7. In particular every order n>=50 admits a connected graph violating floor(n-2sqrt(n)+1), and the attainable gap is n-sqrt(2n)-O(1). No global optimality over arbitrary graphs is claimed.

## Construction

Make a clique K on s_1,...,s_(m+1),x,y. For each i make a disjoint module on local vertices 0,1,...,7 and w_1,...,w_(2r_i). The fixed local edges are
01, 02, 03, 07, 15, 16, 45, 67.
Add the path 3,w_1,...,w_(2r_i),4 (edge 34 for r_i=0). Add edges s_i--0, s_i--2, s_(i+1)--7. No other edges. Local labels refer only to their own module. The input and output ports are a=s_i and b=s_(i+1).

The fast seed set is all s_j. The slow seed set is s_1 and local vertex 2 in each module. Both have size k=m+1.

## Seed minimum certificate (analytic)

Every module has a perfect matching: edges 02,15,67 together with alternating edges along the even-order path from 3 to 4. Thus there is an invertible real skew-symmetric matrix A with nonzero pattern exactly the disjoint union of modules: give matched edges weight 1 with opposite reverse sign, all other module edges small nonzero weights; invertibility persists from the matching matrix. Let B be the rectangular block supported exactly on the module-to-clique edges, with nonzero weights there.

On the q=m+3 clique vertices choose the rank-two skew matrix D with D_ij=t(j-i) in an arbitrary distinct numbering. Set C=D-B^T A^(-1) B. Choose nonzero real t avoiding the finitely many values at which any off-diagonal C entry vanishes. Then C has the exact clique pattern and is skew. The full skew matrix with blocks A,B,-B^T,C has Schur complement C+B^T A^(-1)B=D, hence nullity q-2=m+1.

For any successful skew seed set, a kernel vector zero on its seeds vanishes everywhere: whenever a row v has exactly one white neighbor u, its homogeneous equation reduces to M_vu z_u=0 regardless of v's own color. Induction over the forcing process proves injectivity of kernel restriction to seeds, so Z_skew >= nullity = m+1. The successful schedules below prove equality. This standard nullity lower-bound mechanism is included self-contained; novelty claimed only for the construction and resulting bounds.

## Slow schedule: exact serial modules

Prior to input a becoming blue, each dormant module with only its vertex 2 blue has no legal row: vertex 2 sees white 0 and a, vertex 0 sees white 1,3,7,a, and every remaining row has at least two white neighbors. Its output b remains white.

With a blue, b white and local seed 2, the successive targets are exactly
0;
w_1,w_3,...,w_(2r-1);
4,1,7,3;
w_2,w_4,...,w_(2r);
5,6,b.
Here the two w lists are empty for r=0, and every displayed item is a separate round. To check uniqueness, row 2 first forces 0. Row 3 and successive even-indexed path rows force the odd-indexed w vertices then 4. During this wave, all even path vertices and vertex 3 are white, so the odd path rows are blocked; row 1 sees 5,6 white and row 7 sees 6,b white. Row 4 still sees 5 and its white preceding path vertex. After 4 turns blue, row 5 forces 1, then row 6 forces 7, then row 0 forces 3. No other row is legal at those stages: the terminal side of the path remains blocked by white 5; row 7 remains blocked by 6,b. Once 3 turns blue, odd-indexed path rows force the even-indexed w vertices, then row 4 forces 5 (row 4 sees 3 directly when r=0). Row 1 then forces 6 and row 7 forces b. The adjacency list gives no other legal target in these rounds. All local vertices are blue exactly when the output is forced (indeed all local targets precede b). Each stage takes 2r+8 rounds.

While the clique has at least three white vertices, all its rows are blocked, regardless of attachments, since every white clique vertex has at least two white clique neighbors and every blue one has at least three. Completed modules have no remaining white neighbor. Induction over modules therefore proves that they run in strictly serial order. After the last output s_(m+1), the only whites are x,y, which force one another in one round. The slow time is exactly sum_i(2r_i+8)+1 = n-k-1.

## Fast schedule: parallel modules

All ports initially blue. Ignore any help from clique rows. The pair x,y forces mutually in round one, and modules evolve independently. Row 2 forces local 0 by round 1. Row 7 forces 6 by round 2, then row 1 forces 5 by round 3. From 0, the odd-indexed wave along the path from 3 to 4 forces w_1 by round 2, every subsequent odd vertex one round later, and vertex 4 by round r+2. From 5, the reverse even-indexed wave forces w_(2r) by round 4, every preceding even vertex one round later, and vertex 3 by round r+4. For r=0 the endpoint bounds follow directly from the edge 34. Row 5 forces 1 by round r+3 after 4; row 6 forces 7 by round r+4 after 1; row 0 forces 2 by round r+5 after 1,3,7 (and input a already blue). Every scheduled force is legal unless its target has already been forced, which only helps. Thus all modules clear by R+5. Both seed sets are minimum by the matrix argument.

## All orders n>=50

Put u=sqrt(n/2). For n>=63 choose the integer m of parity n-3 closest to u, so |m-u|<=1. Since 2u^2>=9(u+1)+3 for n>=63, n>=9m+3. Distribute (n-9m-3)/2 nonnegative integer units among the m parameters as evenly as possible. Then
R=ceil((n-9m-3)/(2m)).
Writing D=m+R+7, we have
D+1 < m+u^2/m+4.5-3/(2m)
=2u+4.5+((m-u)^2-1.5)/m
< sqrt(2n)+4.5 < 2sqrt(n)
for n>=63. Therefore n-D exceeds n-2sqrt(n)+1, and its integer value exceeds the floor. This also proves the asymptotic lower bound.

For the remaining orders 50..62 choose m=5 for even n, m=4 for odd n except n=57 where choose m=6, and balance parameters as above. For n=50..58 this gives D=13; for n=59..62 D=14. The same strict inequality (D+1)^2<4n holds in each case.

As a simpler infinite subfamily take r_i=m, giving n=2m^2+9m+3 and gap at least n-2m-7, violating the bound for m>=4.

## Reproduction, status

`python3 problems/zero-forcing-variant-discrepancy/sims/skew_serial_agent5.py`. Independent synchronous bitset simulator verifies exact slow target masks and fast bounds on 346 parameter lists (including heterogeneous modules, large 25-module graph, and every order 50..200). Integer order arithmetic 50..10000 PASS; order-12 seed minimum exhaustive PASS. The minimum certificate and all-order inequality are analytic; no finite enumeration is required for the theorem. No Lean certificate claimed.

Original Q5.6 is one counting unit, not an additional solved question for this strengthening. Remaining independent review and scoped priority confirmation required.