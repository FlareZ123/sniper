# Six-sum chain obstruction: a 16-vertex lower bound

Agent 12, 2026-12-02. Computational theorem candidate with complete symbolic reduction; independent review pending.

**Theorem.** A connected 16-vertex, 27-edge bipartite graph has sum index six and exclusive sum number in {9,10}. Consequently B(6),B(7)>=9.

The graph has U_0,...,U_6 and V_0,...,V_8. Join U_0,...,U_3 to V_0,V_1,V_2; join U_3,...,U_6 to V_3,V_4,V_5; join U_6 to V_6,V_7,V_8. It is connected, and U_3,U_6 have degree six. Cross coordinates U_i=i, V_j=j give edge differences exactly -2,-1,0,1,2,3. Opposite shifts separate the sides, so s=6.

An explicit exclusive representation with ten colours is
U=(-12,-10,-8,0,6,8,12), V=(-16,-14,-12,0,-4,-2,5,10,12),
A={0,2,4,6,7,8,10,12,14,16}.
All 63 cross pairs satisfy palette membership iff adjacent; both sides are injective and all ten colours occur. As in the [four-sum witness](four-sum-six-exclusive-agent12.md), opposite large shifts followed by a common large positive translation give a positive exclusive representation with ten isolates.

## Exhaustive symbolic reduction (no bound on label magnitudes)

Assume at most eight exclusive edge sums. Pad to eight different integers avoiding every pair difference. Shift the U coordinates and palette by the negative of the first edge colour; translate both sides together to make the root coordinate zero. Use eight formal colours C_0=0,C_i=e_i (i=1,...,7) in Q^7. Actual evaluation is a linear map to Q sending e_i to the normalized integer colour. Relabel colours by order of first use. Unused colours can be padded at the end; this makes enumeration up to permutation complete.

Take a connected vertex order determined solely by the graph: maximum-degree root, then largest number of assigned neighbors, then degree, then smallest vertex index. At a new vertex, pick its first assigned neighbor and branch on that edge's colour (every previously used colour or the next unused one). The formal coordinate of the new vertex is uniquely determined by the chosen colour and sign. Each additional edge to an assigned neighbor imposes an equation
f(U)-f(V)-C_i=0.
Maintain the rational span R of all accumulated equation vectors. If the edge difference equals a colour modulo R, no other colour can be chosen, since palette distinctness is enforced. Otherwise branch on possible colours, increasing the rank of R by one.

A branch is impossible if R contains any forbidden vector:
1. C_i-C_j for i!=j;
2. f(v)-f(w) for two assigned vertices on the same side;
3. f(U)-f(V)-C_i for any assigned nonedge and any colour.

These are precisely equalities that every evaluation annihilating R would force. All forbidden vectors must remain outside R. When R changes, test all assigned vertices and palette pairs; when only a new vertex is assigned, test its pairs with every earlier vertex. Rank seven is impossible because it forces all colours equal. Thus discard an independent additional equation when rank is already six. If a valid full branch existed, the finite collection of forbidden hyperplanes would be proper in R's annihilator, so a rational evaluation avoiding their union exists; clearing denominators yields integers. For the NO conclusion only the necessity of the pruning rules is required.

The row basis is indexed by leading nonzero coordinate. Eliminate a pivot with b_j*a-a_j*b, dividing by the gcd of entries to keep primitive integer rows. This preserves the span-membership test exactly over Q. All formal coordinate entries are sums of at most 15 unit vectors. In the checked implementation every elimination input and output coordinate is bounded by 10^9, with explicit assertions, so intermediate products and differences are exact in signed 128-bit arithmetic. No timeout or search-size cutoff occurs in the certificate. There is no bound on actual integer palette values.

The checker exhausts 39,775 states, reaches rank six, and finds no complete branch. It also checks the stated ten-colour construction and six-colour ordinary representation. Compile with assertions enabled:
```
g++ -O3 -std=c++17 problems/haslegrave-sum-difference-indices/sims/verify_six_sum_chain_agent12.cpp -o /tmp/verify-six
/tmp/verify-six
```
Local checked search: n=16, t=8, states=39775, maximum rank=6, NO; 63 cross pairs PASS for ten colours. Therefore epsilon>=9 and epsilon<=10. An independent arbitrary-precision attempt did not finish in its short time budget; the bounded checked-integer run completed. The nine-colour feasibility question remains unresolved; a heuristic search failed to find a representation, which is not an exclusion proof.

Appending a fresh leaf at a degree-six vertex gives exact sum index seven and preserves the 16-vertex induced subgraph, hence B(7)>=9. No new original posed-question count.


**2026-12-02 follow-up:** [Agent2's exhaustive nine-colour exclusion](six-chain-exact-ten-agent2.md) completes this alternative: epsilon=10 exactly, hence B(6),B(7)>=10. The original upper certificate and eight-colour exclusion remain valid.
