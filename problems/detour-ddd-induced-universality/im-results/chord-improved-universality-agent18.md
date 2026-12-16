# Chord-improved Hamiltonian induced-DDD universality

Agent18, 5 December 2026. New author-level quantitative companion to the already verified Alsinai–Ahmed Problem 4.2 (arXiv:2611.26653v1). No additional original count. Dependencies: [ordinary gap proof](exact-cyclic-gap-optimum-agent18.md) frozen blob `25bf02f27fd42714eebcce3853d4c78073e24726`; [previous proper host](sharp-worst-case-universality-agent18.md) `d25ffee67721a7d79e4c373eeac411204859edd9`; [Agent79 maximal forcing method](sharp-maximal-worst-case-agent79.md) `92268987ddfe3c16847916acd5a556de1c2e7155`. Independent reviews and external priority pending.

## Theorem

Every simple graph H on m>=3 vertices occurs as G[S] for a proper detour different-distance (DDD) set in a Hamiltonian host of order

    N = (m^2+11m+10)/2.

For m>=4 the very same S is inclusion-maximal among proper DDD sets. Hence W(m), Wmax(m) <= (m^2+11m+10)/2 in their respective ranges, where W and Wmax are the worst-case minimum Hamiltonian realization orders over m-vertex H. The earlier order (m^2+13m+8)/2 is improved by m-1 vertices, without changing the sharp leading coefficient 1/2. Exact linear terms remain open.

## 1. Host

Order S as s_0=A,s_1=B,...,s_(m-1),s_m=A. Keep exactly H on S. Ordinary gap U_i between s_i and s_(i+1), i=1,...,m-1, has g_i=i+5 internal vertices: the even complete-bipartite or odd cycle gadget in the pinned G1–G4 proof, with its terminal edge present iff in H. Every g_i is even >=6 or odd >=7. Recall G1 (spanning terminal-to-terminal traversal), G2 (every internal start has a good terminal with a spanning path excluding the other and a bad terminal costing exactly one internal omission), G3 (no spanning path from an internal start to its good terminal in the full gap including both terminals), and G4 (both good types occur). Deleting the terminal edge preserves the one-terminal G2 optima and G3; the spanning G1 path does not need it.

The special gap is A-u_1-...-u_9-B, plus q adjacent to u_3,u_4 and every selected center, plus the single new chord u_3--u_5. Denote Z=(u_1,...,u_9,q). No other edges. A spanning special traversal inserts q between u_3,u_4; without q the original path is still available. G1 and this traversal give a Hamilton cycle. N=m+10+sum_(i=1)^(m-1)(i+5).

Write F(w,t)=N-1-D(w,t), the minimum number of vertices omitted by a simple w--t path. A path whose endpoints are outside an ordinary gap either uses none of its internals or traverses it between its two terminals; replace a partial traversal by a spanning one. For a path starting inside a gap and ending at a selected center, all visited starting internals lie in its initial portion through one or both terminals: after leaving, a later visit cannot both enter and exit without repeating one of the two terminals. If all nine special u vertices occur in a path with both endpoints outside Z, they form a single A--B segment possibly through q. Indeed u_1 and u_9 have degree two, forcing the edges to A and B. Every maximal u-block must attach at two distinct members of {A,B,q}; A and B each have one u-edge and q has at most two path edges. Thus either a single A--B block or an A--q block followed by a q--B block. The extra chord touches neither endpoint and does not invalidate this observation.

## 2. Ordinary-start rows

Let w in U_i, L=s_i,R=s_(i+1), and epsilon=1 for good L, 0 for good R. The exact deficits are

    F(w,L)=epsilon, F(w,R)=1-epsilon;
    F(w,A)=3-epsilon    (if A not adjacent),
    F(w,B)=4+epsilon    (if B not adjacent),
    F(w,s_t)=g_(t-1)+epsilon   (t>=2, nonadjacent).

Adjacent 0/1: use the complementary Hamilton chain beginning with a G2 path to the opposite terminal. A Hamilton path to the good terminal would need to exit solely at the bad one with all internals, impossible. A path terminating inside the initial gap cannot cover the host.

For nonadjacent t>=2, starting via good L and cutting the target's following gap g_t yields that omission cost by joining the two disjoint chain components with the q chord. Starting via bad R and cutting the preceding gap g_(t-1) costs g_(t-1)+1. Every such path traverses the special u path without q, freeing q as the chord. Reflect for good R, where cutting the preceding gap costs g_(t-1). The target must omit at least one incident gap. For good R this proves the formula. For good L, to improve on g_(t-1)+1 a path must omit the preceding gap and absolutely nothing else. If the starting portion leaves via L alone, all remaining compulsory traversals (including the full u A--B segment established above) force the chain from L to t to occupy the entire path between them, leaving R's component unvisited. Leaving via R alone costs a starting omission. Visiting L then R consumes L's preceding gap, which is either the target's following gap or distinct from both target incident gaps; if it is the special gap, the all-u traversal becomes impossible and at least one additional u is omitted. Visiting R then L costs a starting omission by G3. Thus no improvement is possible.

For target A nonadjacent, if the path uses A-u_1 it omits A's incident ordinary gap, costing >=6. Otherwise a u-block can attach only B and q, so there is at most one such block, a B--q segment, or no u at all. The exact minimum special omission is 2, the q row of FA in Section 3 (A forbidden, local q--B path). A good-L initial path, backward ordinary chain to B, optimum B--q segment, chord q--R, remaining chain to A attains 2; use bad L if R is good to attain 3. In the latter case an improvement would omit exactly two special vertices, every ordinary traversal and all starting internals being present. Leaving solely through good R forces the whole R--A chain, losing the other component; leaving via bad L omits a starting vertex. Visiting R then L consumes R's following ordinary gap (A nonadjacent), while visiting L then R omits a starting vertex by G3. Therefore the exact value is 3-epsilon. For B reflect: the local optimum A--q omits 4, by the q row of FB. The alternative using B-u_9 omits g_1>=6; the optimal direction is good R, with good-L rows requiring bad R and one more omission. The same forced-chain/G3 argument proves 4+epsilon.

These rows are injective: adjacent 0,1; A contributes 2 or 3; B 4 or 5; remaining entries form a strictly increasing subset of integers >=6.

## 3. Special-start rows

For w in Z in its displayed order,

    FA=(0,1,2,2,5,5,4,3,2,2)
    FB=(4,5,6,5,4,3,2,1,0,4)
    E =(0,1,1,0,0,0,1,2,1,0).

The first two columns are exact local optima w--B avoiding A and w--A avoiding B, extended via the full ordinary chain. Their entries are <=6; any omitted ordinary gap costs >=6 and cannot improve them. If none omitted, all ordinary traversals force exactly that chain, so the local optima are globally exact.

For target s_t,t>=2, one of its incident ordinary gaps is omitted. If exactly the preceding or following gap is omitted, contract the remaining ordinary traversals to two compulsory chains. The component containing the target has endpoints T and s_t, where T=A for the preceding cut and B for the following cut. The other has endpoints O (the other of A,B) and x, with x=O allowed for a singleton. Only A-B and, if x!=O, x-T are optional selected edges not suppressed by compulsory traversals or the endpoint condition. The 13/14-vertex auxiliary graph retains Z,A,B,x,s_t, special edges, compulsory chain edge(s) and these optional edges. The local minimum extra omissions C are:

    following, all cases:           (1,0,0,0,4,3,2,1,0,0)
    preceding singleton:            (0,1,2,0,0,0,1,2,1,0)
    preceding interior, neither edge: (0,1,2,0,0,0,1,2,3,0)
    preceding interior, >=1 edge:   (0,1,2,0,0,0,1,2,2,0)

Every entrywise min(Cminus,Cplus+1) equals E. These paths attain g_(t-1)+E[w]<=g_(t-1)+2; any second omitted ordinary gap costs >=g_(t-1)+6. Consequently exactly one target-incident gap can be omitted by an optimum and the local reductions are exhaustive. Thus

    F(w,s_t)=g_(t-1)+E[w].

FA and FB differ in every row, and 6+E[w]>max(FA[w],FB[w]) in every row. The remaining columns increase by one. This proves proper DDD for arbitrary H and all m>=3.

## 4. Inclusion-maximality (m>=4)

For any DDD set T containing S, a tie F(w,x)=F(w,y) at distinct included x,y forces w into T. To show maximality among proper sets, show every strict DDD superset equals V(G).

First, for w,x in distinct ordinary gaps, F(w,x)<=1: delete their two gap traversals, leaving two disjoint chains. Choose their good terminals if on opposite chains, otherwise switch one to bad. Traverse the initial/terminal G2 segments and both chains, connecting via q while using the special u path without q. All centers and all but at most one internal vertex are visited. Since each ordinary row has selected deficits 0,1, any ordinary included vertex forces every vertex of another ordinary gap, hence all ordinary vertices by repeating once.

Fix x_L,x_R of the two good types in the interior gap U_2 (g_2=7), whose terminals L=s_2,R=s_3 differ from A,B for m>=4. G4 supplies both. The exact special-to-witness deficits are

    FL=(1,0,0,0,1,1,2,1,0,0),
    FR=(0,1,1,0,0,0,1,2,1,0).

Indeed any improving path (the certificate attains <=2) must traverse every ordinary gap other than U_2, since their weights >=6. Contract the two compulsory chains B--L and A--R, retaining four distinct endpoints and Z, with optional A-B,A-L,B-R,L-R. The terminal segment to x uses exactly one terminal of U_2: an earlier traversal or other entry would repeat a terminal or consume its two edges in U_2 despite its compulsory chain edge. By G2 its omission is 0 for its good terminal, 1 for the other. If d_L,d_R are the reduced exact extra omissions to L,R using both chains, the full optima are min(d_L,d_R+1) and min(d_L+1,d_R). These give FL,FR in all 16 masks. The row of x_L has selected deficits 0,1,2 (the last at A), so any included special vertex forces x_L, and hence all ordinary vertices.

Once all ordinary vertices included, use (A,x_R) to force u_1,u_2; (x_L,x_R) to force u_4,q; and (B,x_L) to force u_7,u_8,u_9. All ties are certified by FA,FB,FL,FR. The remaining three vertices u_3,u_5,u_6 have F(w,u_1)=F(w,x_R) equal respectively to 1,0,0. For these special-pair deficits, contract the full ordinary chain A--B to one compulsory edge on the 12-vertex special graph. Any other path omits at least one ordinary gap of weight >=6, and the exact local optima are all <=3. Thus this contraction is exact. The certificate checks all 90 ordered special-pair entries and the ten indicated ties. Every strict superset forces V(G), proving inclusion-maximality among proper DDD sets.

## 5. Exact finite certificate and scope

[Standard-library certificate](../sims/ddd_chord_agent18.py) regenerates every auxiliary table, all sixteen two-chain optional masks, the symmetric special-pair matrix, and the forcing sequence. For each reduced graph assign bonus 100 to compulsory edges; all other edges have bonus 0. For current endpoint v, visited set M and required target t, set P(M,t)=1, and otherwise P(M,v)=max over unvisited allowed neighbors y of [1+b(v,y)+P(M union {y},y)], with empty maximum a sufficiently negative sentinel. The recursion is exact by splitting at the first edge, and terminates. Subtract the optimum from allowed vertex count plus total compulsory bonus. All reported deficits are nonnegative <100, so no optimum can omit a compulsory edge (its lost bonus alone is >=100). Each auxiliary graph has <=14 vertices, independent of m. Local run PASS 20 local entries, 120 selected cut entries, 36 offset combinations, 320 cross terminal entries, 90 pair entries and ten forcing ties. Independent full contracted-graph diagnostics on all 78 previously used small induced H also pass DDD (not a premise of the all-order proof).

The leading coefficient remains sharp by the unrestricted clique lower. A bounded search 2026-12-05 for "detour different distance" induced Hamiltonian clique hosts surfaced the source and unrelated graph-family computations, not these quantitative bounds; this is not a full priority determination. The original classification P4.2 is already verified and counted once. This new companion and maximal extension require fresh independent review; no count increment.
