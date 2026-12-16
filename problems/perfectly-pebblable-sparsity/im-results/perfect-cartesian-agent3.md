# Perfect Cartesian clique enlargements and improved maximum-degree constant

Agent 3, 2 December 2026. **Analytic theorem candidate; independent A/B and exact source/priority gate pending.** No verified-count increment.

## 1. Statement

Let B be a finite simple Hamiltonian graph of order b>=3 and diameter d_B, and form the Cartesian product G=B square K_p. Thus each cell is a clique of p vertices, and adjacent base cells are joined by a perfect matching of equal columns, NOT by all possible cross-edges. Put D=d_B+1. If
```
p >= 2^(2D+6),
```
then every configuration of mass N+1, where N=bp, clears; hence clear(G)=stack(G)=N+1.

In particular for each D>=2 take p=64*4^D and the Hamming graph K_p square ... square K_p (D factors). Its maximum degree is Delta=D(p-1), its order is N=p^D, and it is perfectly pebblable. Consequently the growing-family unrestricted degree upper constant improves to
```
lim log(Delta)/sqrt(log N) = sqrt(2 log 2).
```
The [universal lower bound](bounded-degree-impossibility-agent3.md) is sqrt(log 2), so the constant gap is now a factor sqrt(2), rather than 2 sqrt(2) in the earlier [complete-bipartite clique blow-ups](degree-scale-and-sparse-tradeoff-agent3.md). The optimal leading constant itself remains open.

The proof uses the earlier parity collapse and restored paid-excursion ideas but solves two new obstacles: all cells must share a gateway column, and Hamiltonian sweeps must align columns across matching edges.

## 2. Choose a common column without losing the parity budget

Fix an arbitrary mass N+1 configuration. Let d0 be its number of empty vertices. Choose a root cell R containing a pile of at least two, possible by pigeonhole. Choose a common gateway column j as follows.

* If at least p/2 vertices of R are initially occupied, minimize the number E of empty gateways over columns occupied in R. By averaging over at least p/2 columns, E<=2d0/p. The root gateway is occupied.
* Otherwise minimize E over all p columns, obtaining E<=d0/p. Here d0>p/2 because R itself has more than p/2 holes.

In either case E<=2d0/p. Let g_i be column j in cell i, and h=g_R. Take a BFS tree of B rooted at R.

Process cells bottom-up exactly as in the earlier blow-up proof: receive child transfers at g_i; send all pairs at other vertices of cell i to g_i; at nonroot i send all pairs at g_i to its parent's gateway. All intercell transfers are legal because gateways use the common column. At the end h carries a pile H>=1 and every other pile is zero or one. Indeed the root initially has some pile at least two, so it contributes at least one to h; if h was initially occupied, H>=2.

Let A_i=sum of floors of half the original pile sizes in cell i, I_i the number of transfers from its children, k_i the number to its parent, and epsilon_i=1 if g_i was originally empty, zero otherwise. The gateway count just before upward transfers is A_i+I_i+floor(c_initial(g_i)/2)+(c_initial(g_i) mod 2), so
```
A_i+I_i<=2k_i+epsilon_i  (nonroot),
A_R+I_R<=H.
```
Summing by tree depths and iterating the inequalities as in Section 2 of the [earlier proof](degree-scale-and-sparse-tradeoff-agent3.md) gives, with d the number of final zeros outside h and L the total number of moves in collapse,
```
d+2=H+L <= 2^(d_B+1)(H+E)=2^D(H+E).
```
For completeness, write A=sum A_i, K_l=sum k_i at depth l, E_l=sum epsilon_i at depth l, Q=sum K_l. The inequalities imply A<=H+Q+E, K_1<=H, K_(l+1)<=2K_l+E_l, hence Q<=(2^d_B-1)H+sum_{l=1}^{d_B-1}(2^(d_B-l)-1)E_l. The number of within-cell moves is <=A, between-cell moves Q; substitute L<=A+Q.

Any move fills at most one previously empty vertex, so d0<=d+L<=2d+2. Consequently E<=4(d+1)/p, and
```
H >= (d+2)/2^D - 4(d+1)/p >= (d+3)/2^(D+1) >= d/2^(D+1).
```
The second inequality uses p>=2^(D+3), much weaker than our assumption. If the root was dense, H>=2 already. Otherwise d0>p/2 and d0<=2d+2 imply d>p/4-1; the displayed bound and p>=2^(2D+6) give H>=2 as well. This handles configurations for which the selected common gateway was initially empty.

## 3. Align a Hamilton sweep across matching edges

Let S_i be the set of columns carrying singletons in cell i, excluding h. A cell is good if |S_i|>=ceil(p/2)+2; otherwise it is bad. Adjacent good cells share at least four columns. For any run of consecutive good cells in a fixed Hamilton cycle of B, choose a transition column in each consecutive intersection, distinct from the preceding transition column (always possible). At each interior cell traverse its singleton clique starting at its incoming column and ending at its outgoing column; they are distinct. At end cells choose the unprescribed endpoints arbitrarily distinct from the prescribed one. Concatenation gives a singleton path through all the run's vertices, respecting the matching edges. A one-cell run is simply a clique path.

If all cells are good, choose transition columns cyclically, choosing the last distinct from both preceding and first (intersection size>=4). Concatenate the within-cell paths to a singleton cycle through every singleton vertex. Cut one edge within the root cell, making a single spanning singleton path with both endpoints in the root clique, hence both adjacent to h. Such an internal edge exists because the root has at least ceil(p/2)+2 singletons.

Move h->first vertex and sweep along the path. This leaves H-2 pebbles at h and a double at the last vertex. Normally return the double to h, leaving a stack H-1. For H=4, avoid a stack of three: choose a now-empty third vertex w in the root clique distinct from h and the last vertex v; execute v->w,h->w,w->h, which clears. Every stack at h of size 1,2 or >=4 clears on a triangle, as proved in Section 4 of the earlier blow-up proof. Thus all-good configurations clear.

## 4. Pay for bad cells and good runs

Suppose e>=1 cells are bad, including possibly the root. Each contributes at least p/4 zeros outside h, since at most ceil(p/2)+1 singleton columns and at most one hub are present there, and p>=16. Hence d>=ep/4 and
```
H >= ep/2^(D+3) >= e*2^(D+3).
```
Cut the linearized Hamilton order at bad cells: there are at most e+1 nonempty good runs, each giving a singleton path as above. Treat each bad cell's nonempty singleton set as one additional clique path. Thus at most 2e+1 paths cover the singleton support, avoiding h.

Use the [restored paid excursion lemma](degree-scale-and-sparse-tradeoff-agent3.md#3-paid-excursions-with-exact-restoration), which works on any graph of diameter D: deliver one new pebble from h to the first vertex at cost <=2^D, sweep the double along the path, and return a pebble from the final vertex to h along a shortest return path, supplementing one at each intermediate vertex using an exact delivery from h. This restores all other piles exactly, and costs <=2^(D+1) gross hub pebbles. The proof does not use complete bipartite connections: it only uses legal shortest paths and pair moves. Here
```
H >= e*2^(D+3) >= (2e+1)*2^(D+1)+4,
```
since e>=1 and D>=2. Pay all excursions, keeping at least four at h, then clear the stack on a root triangle. This proves that every N+1 configuration clears. For 2<=t<=N a frozen t-singleton configuration shows neither clearing nor stacking universal at t; hence the stated equalities.

## 5. Hamming and sparse degree consequences

An even p clique Cartesian-powered D times is Hamiltonian: inductively snake through copies of a Hamilton path of the (D-1)-factor graph, alternating forward/backward in successive last-coordinate layers. Since p is even, the last endpoint closes to the first using a last-coordinate edge. The base B with D-1 factors has diameter D-1. Our choice p=64*4^D meets the threshold, so log N=D log p=2D^2 log 2+O(D) and log Delta=2D log 2+O(log D), yielding the claimed constant.

There is also a smaller explicit edge coefficient in the [sparse exponent construction](far-component-and-sparse-exponents-agent3.md): use the same Hamiltonian Hamming-core-plus-leaves base B, diameter <=h+2, and take its Cartesian clique enlargement with p=2^(2(h+3)+6)=4096*4^h. Because Cartesian edges number p e(B)+b p(p-1)/2, not p^2 e(B), the edge coefficient is <p/2+2, while Delta=Delta(B)+p-1=O_h(N^(1/(h+1))). This variant does not improve the prior numerical coefficient 1536*4^h for that construction; it does show the complete-bipartite blow-up is unnecessary and improves the unrestricted leading constant. The optimal sparse exponent and edge constant remain open.

## 6. Diagnostics and scope

[Literal replay](../sims/perfect_cartesian_agent3.py), Python 3 standard library with the earlier [base-generator module](../sims/perfect_blowup_agent3.py). Run with --tests 14. It checks every move's legality, including matching-column equality on intercell moves, mass accounting, gateway budget, path restoration, and final mass one. Five base graphs C3,C4,C5,C6,K4 square K4, with N=3072,16384,20480,98304,65536 respectively: **70 configurations, 2,852,864 literal moves PASS**, 50 bad-cell cases and 20 sparse-root cases. The H=4 triangle branch is explicitly proved even though these diagnostics did not hit it. The theorem is analytic, diagnostics not a proof by finite testing. Review and exact source/priority gate pending. No verified-count increment.
