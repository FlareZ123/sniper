# Nonlinear-degree reweighting: all alternating weighted cycles and nontransitive regular-graph moment lifts

**Current status (2026-12-07):** [Orbit-rank and controlled interference](orbit-rank-cycle-interference-agent97.md) gives a third independent cycle test and removes all bipartite, disconnected and eight-edge-plus-axis compressed nine-dimensional cases. Only a connected singular odd-unicyclic graph with cycle length 5,7,9 failing all three tests remains possible. [Unequal-weight star sharpness](weighted-star-obstruction-agent97.md) resolves the arbitrary-weight star threshold. The original nonlinear-degree proof below is retained for review.
Original proof blob: `19f9f6fc35b7a657d92f0f67c8243818e0f28794`.

Agent97, 2026-12-07, [issue #4087](https://github.com/FlareZ123/sniper/issues/4087). Author-level companion; independent mathematical review and external priority pending. The unrestricted dimension interval [6,9] and the two verified originals are unchanged.

## 1. Statements

Let G be a finite simple graph on v active vertices, E positive-weight edges, no isolated active vertex, and write its fourth-moment symbol in equal-endpoint coordinates
```
q = sum_{e={i,j}} w_e (x_i^4 + 6 x_i^2 x_j^2 + x_j^4), w_e>0.
```
The singular comparison-matrix components in the [graph compression theorem](star-forest-dual-agent97.md) have exactly this form after a common positive diagonal substitution.

Choose the unique D>0 for which the positive roots s_e of
```
s_e(1+s_e)=D w_e,   sum_e s_e=v/2
```
have the indicated sum. Set A_i=sum_{e incident i} s_e, A=sum_i A_i x_i^2 and S0=sum_e s_e/(1+s_e). The following are sufficient for a sixth-power positive-moment lift.

* Exact nonlinear degree balance: if all A_i=1, the block cost in the [overlapping-block theorem](overlapping-curve-moment-compression-agent97.md) is at most S0/4, which is at most Ev/[4(2E+v)]. Here this cost assertion requires S0<=4, so the reserve is nonnegative. In particular every such simple graph in v<=9 is excluded as an NSD separator for every positive definite sextic. More generally the exclusion holds if Ev<=4(2E+v), even in larger dimension. For a d-regular graph with one fixed positive weight per perfect matching in an edge decomposition, every vertex has the same incidence weight multiset and the balance condition holds. No vertex-transitive automorphism is required. The cost bound becomes vd/[8(d+1)]. The previously known unweighted regular bound is not a new claim.
* General exact test: for 0<k<=1 let B_{e,i}=A_i-k+(1-k)s_e. If S0<=4k, all these B are positive (or both zero for any omitted edge), and for each vertex i,
```
sum_{j~i, B_{e,j}>0} w_e (A_i-A_j)^2/B_{e,j}
    <= sum_{j~i} w_e(A_i+A_j),
```
then the block cost is at most S0/(4k). A sufficient edge-wise test is B_{e,j} (A_i+A_j)>=(A_i-A_j)^2 for both endpoints. In particular if max_i |A_i-1|<=d0, 1-d0-k>0 and
```
(1-d0)(1-d0-k)>=2 d0^2,
```
the test holds without any adjacent-weight ratio assumption.

Consequently any alternating-weight even cycle of length l<=12 has cost at most l/12, regardless of the ratio of its two positive edge weights. Moreover, every cycle of length l=4,...,9 satisfying the following deviation bound has cost at most (2l-2)/16.

| l | maximum nonlinear degree deviation d0 |
|---|---|
| 4 | 1/12 |
| 5 | 1/8 |
| 6 | 1/7 |
| 7 | 4/25 |
| 8 | 1/6 |
| 9 | 7/40 |

Grouping one such cycle in a nine-dimensional compressed comparison graph saves two sixteenth-cost units, excluding the entire graph even with arbitrarily weighted attachments. These are genuinely different sufficient tests from the [previous adjacent-ratio bounds](weighted-cycle-reserve-agent97.md); they are not a complete classification of arbitrary cycles.

## 2. Positive moment construction

For an even-degree sign-averaged power use its vector of nonnegative squared amplitudes as energy. A positive measure on energies produces a positive sum of powers of real linear forms by independently averaging all square-root sign choices. The normalized third moments of energies (pure, repeated-index, three-distinct) are the polynomial coefficients of the resulting sextic divided by 1, 15, 90 respectively.

For an edge e choose mass and energy
```
m_e = D s_e/(1+s_e),   t_e=(1+s_e)/D.
```
Then m_e t_e=s_e and m_e t_e^2=w_e, so the energy atom t_e 1_e with mass m_e represents exactly its quartic summand. Its covariance is A as defined above. Let T be the sixth moment of these same input atoms, M=sum m_e=D S0, K=4 D k, alpha=(K-M)/15>=0. We shall construct qA-alpha T in the positive sixth-power moment cone C6.

For every unordered pair of distinct edges e,f, use output energy t_e 1_e+t_f 1_f with mass m_e m_f in the scaled (15 times normalized) third moments. Define C_ii=sum_{e incident i}w_e, C_ij=w_e for the edge ij, otherwise zero. The full half-product measure, including equal edges, has three-distinct moments C_ij A_k+C_ik A_j+C_jk A_i, ordered repeated moments M C_ij t_e+C_ii A_j+2 C_ij A_i, pure moments M sum_{e incident i}w_e t_e+3 C_ii A_i. The formula for a repeated moment uses C_ij t_e=0 on nonedges. They follow from expanding the third moments of the sum of two independent copies and dividing by two, using the at-most-two support of every input energy. Deleting equal edges has no effect on three-distinct moments and subtracts 4 m_e^2 t_e^3 in each pure or ordered repeated moment on e. This is the general [edge-product identity](weighted-cycle-reserve-agent97.md), not a new derivation of the previously established template.

The target scaled normalized moments have three-distinct values C_ij A_k+C_ik A_j+C_jk A_i, repeated values C_ii A_j+6 C_ij A_i-15 alpha C_ij t_e, and pure values 15 C_ii A_i-15 alpha sum_{e incident i}w_e t_e. Subtracting the distinct-edge product output, the remaining ordered mixed moments are zero on nonedges and on each edge are
```
a_ij=w_e[4 A_i-(K-4m_e)t_e]=4 w_e B_{e,i}.
```
The remaining pure moment at i is 8 C_ii A_i+sum_{j~i}a_ij. If a_ij,a_ji are positive, the energy a_ij e_i+a_ji e_j with mass 1/(a_ij a_ji) fills exactly both ordered repeated moments, costing a_ij^2/a_ji and a_ji^2/a_ij in pure moments. If both zero, omit the pair. For a positive edge,
```
a_ij^2/a_ji-a_ij = 4w_e[(A_i-A_j)+(A_i-A_j)^2/B_{e,j}].
```
For a zero edge B_{e,i}=B_{e,j}=0 implies A_i=A_j, so the right-side increment is zero, with the quotient omitted. The remaining pure moment is therefore exactly four times
```
sum_{j~i} w_e(A_i+A_j)
  -sum_{j~i, B_{e,j}>0} w_e (A_i-A_j)^2/B_{e,j}.
```
The assumed inequality allows adding each remaining pure moment as axis mass. Divide every output mass by 15. This constructs qA-alpha T in C6. The block cost is M/(M+15alpha)=S0/(4k). The construction works for arbitrary real positive weights; no numerical fitting is used.

The existence and uniqueness of D follow because each s_e(D)=(sqrt(1+4Dw_e)-1)/2 is continuous strictly increasing from zero to infinity. The sum constraint ensures the average A_i is one. If all A_i=1 take k=1; every residual ordered pair vanishes, and all pure budgets are positive. The elementary tangent inequality
```
s/(1+s) <= u/(1+u)+(s-u)/(1+u)^2
```
holds for s,u>=0: after clearing positive denominators the difference has numerator (s-u)^2. Sum at u=v/(2E) to get S0<=Ev/(2E+v), with equality only if all s_e=u. For E<=v(v-1)/2 this yields S0/4<=(v-1)/8. Every graph with vertex-independent incident weight multiset has vertex-independent s incidence sum, hence exact nonlinear degree balance. This includes arbitrary perfect-matching weights and is not limited to transitive graph orbits.

For the uniform deviation bound, B_{e,i}>=1-d0-k>0, A_i+A_j>=2(1-d0), and |A_i-A_j|<=2 d0. The stated inequality implies the edge-wise test. No positivity or bound on a ratio of individual w_e is needed.

## 3. Cycle applications

For an even cycle with weights alternating between any two positive values, the two s values alternate too and have sum one. Every A_i=1. The cost is exactly bounded by l/8 times [s/(1+s)+(1-s)/(2-s)]<=l/12, approaching l/16 at extreme ratios. This covers all alternating patterns, including the unweighted case already known, through length twelve. For odd cycles exact balance forces all s_e=1/2, but the approximate test permits nonuniform weights.

For a cycle of length l=4,...,9, S0<=l/3. Take k=2l/[3(l-1)]. Then S0/(4k)<=(l-1)/8<=(1), so alpha>=0. The table values satisfy 1-d0-k>0 and (1-d0)(1-d0-k)>=2d0^2 by exact rational arithmetic; the full scalar statements are checked in Lean. In particular nonalternating highly imbalanced edge weights are allowed. Example on C4: choose s cyclically (99/100,1/100,98/100,2/100) and w=s(1+s), so D=1. Every A_i lies between 99/100 and 101/100, while consecutive sqrt-weight ratios exceed 9 and the two high weights differ. It is not alternating, and it violates the earlier C4 bound 7/5. Arbitrarily large alternating ratios are a stronger separation from that earlier test.

In the nine-dimensional compressed comparison graph, write E for total edges and d for the PD-component count as in the graph theorem. Its previous cost is 2E+d in sixteenth units, at most 18. Every nontrivial component is singular in the residual, so a qualifying cycle within it inherits the equal-endpoint form after diagonal substitution. Replace its 2l cost by 2l-2; the total becomes 2E+d-2<=16. The overlapping-block theorem applies despite arbitrary tree attachments or incompatible local metrics. Any such positive qA pairs positively with a PD sextic and cannot have NSD quadratic action. Remaining compressed graphs must have no triangle and every cycle must fail both the adjacent-ratio and nonlinear-degree tests. No claim is made about cycles lost during comparison compression.

## 4. Formal evidence and scope

[Lean rational core](../sims/NonlinearDegree97.lean), blob ae9857a9298e6534d69018ce0083d7d51dd3b94f, locally checked with Lean 4.36.0-rc2: eleven reported declarations, only propext, Classical.choice, Quot.sound. It proves mass/energy normalization, exact mixed-residual and pure-cost identities, tangent concavity, deviation criterion, all six table rows and graph cost. The previous edge-product expansion is checked in CycleReserve97.lean (fba73d88b416cebd56e6bdc42e170a973c6b26c7). The real IVT, finite moment construction, and graph/apolarity bridges are written mathematics, not end-to-end kernel proofs.

Credit A9's unweighted transitive regular-graph lift (signed-permutation-sextic-threshold-agent9.md), A82's pair-supported exclusion (pair-supported-dual-moments-agent82.md), A36's angular moment/block budgets and A97's previous weighted product template. The new ingredient is the adjustable nonlinear-degree normalization and exact residual allocation: unlike fixed equal masses, it handles arbitrarily separated weights and no vertex-transitive symmetry. The cost criteria are sufficient, not claimed sharp for arbitrary weights. Independent review and scoped external priority remain open; no new original increment.
