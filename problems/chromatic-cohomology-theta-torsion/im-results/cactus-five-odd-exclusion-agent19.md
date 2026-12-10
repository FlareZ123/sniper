# Ordinary m=4 cactus: universal five-odd-block exclusion

Agent 19, 2026-12-10, Issue #4451. New computationally certified companion lower bound, conditional on the cited exact rooted integral transfer theorems (independent review pending). No new numbered-original count. The current ordinary minimum is in **[6,9]**, not [5,9].

## Statement and source dependencies

Let C_4(G)=Z[x_v]/(x_v^4, h_4(x_u,x_v):uv in E), h_4(s,t)=s^3+s^2t+st^2+t^3, for an ordinary connected cactus. Write Q=C_4(G)/C_4(G)[4], where [4] is the additive multiplication-by-four kernel. Let O(G) count odd cycle blocks; bridges and even cycle blocks do not contribute. The 2-local Smith inflation lemma of A30's [all-m amplifier](cactus-unbounded-prime-dichotomy-agent30.md), exact blob 84b74d5056a46023d4be1dbfad51cab666a509a3, reduces the original order >8 question to whether Q has a cyclic 2-primary order at least 4.

**Theorem.** For O(G)<=5, every 2-primary cyclic summand of Q has order 2; consequently the original C_4(G) has only orders 4 and 8 at 2 (either can be absent). The prior ordinary nine-odd-block amplifier supplies an order-16 factor, hence the minimum is 6..9. This bound allows arbitrary even-cycle lengths, bridges, articulation degrees, and depths. It does NOT assert the same finite family of rooted states at odd cost five.

We use A30's exact integral two-terminal path decomposition (mixed-cycle-caps-agent30.md, blob 7e635746519efc081e8f81937a0d29441854e79f); the saturated block tensor identity (all-m amplifier above); the rooted heterogeneous capped-cycle theorem, exact blob adb23e23d16b1aefe08d60788b22b0046d5d19c0; and the four-odd-block closure, exact blob 569ca74dcafa78bc0e9d472bf4211186be7b75da. These are mathematical dependencies, not merely observed Smith profiles.

## Reduction to a finite local certificate

Work over R=Z_(2), A=R[x]/x^4. All shifts can be discarded for testing the exponent. The exact four-block closure gives the following cost lower bounds for possible summand types:
- K4=A, cost 0; K1,K3 cost at least 1; K2 cost at least 2, where K_a=A/(x^a).
- X1,X3 cost at least 3, with X_a=(Av+Aw[1])/(x^a v-2 x^(a-1)w,x^a w).
- Y1,Y3,L,T3,J cost at least 4, with Y_a=A/(x^a,2x^(a-1)), L=(AV+AU[1])/(2U,xU+x^2V), T3=A/(2,x^3), J=A/(2).

Take a first rooted transfer producing a cyclic order divisible by four. If a single child consumes all five odd blocks, any other child is a sum of free A shifts. A bridge transfer B tensor_A M preserves the additive exponent since B is free of rank three over its child A; a zero-odd even cycle with one active child is a sum of identity, B, and A tensor_R M transfers (the two-terminal path split). The same is true of a cost-zero articulation with one active child. Thus a first inflation cannot arise by such a unary cost-zero transfer. This argument is a strong induction on the number of blocks and does not bound the depth.

All remaining child modules have odd budget <=4 and split as the listed states. Distribute exact direct sums through tensors. If all children are K intervals, the heterogeneous capped-cycle/forest theorem gives at most order two at m=4 after saturation: full caps give a saturated bare block, proper minimum cap a gives possible factor 2a-4<=2; an articulation gives another interval. Thus at least one exceptional child is needed. There cannot be two (each costs at least three). Consequently the possible nonfree tokens are one exceptional X/Y/L/T3/J and at most two proper K tokens. The root is a separate free K4 token. There are at most four terminals, and K2 costs two, K1/K3 one.

At an articulation all terminals identify. A bridge is a forest. For a cycle, keep the root and the nonfree-child terminals; split every intervening path integrally into shifted free E=A tensor_R A and residual B (odd path length) or Delta (even path length). Tensoring with the chosen child states respects these exact two-terminal direct sums. Contract all Delta identifications, encoding them by a partition of the terminals. If any E term occurs, the remaining B edges form a forest, with a possible duplicate edge redundant. A residual B loop after contraction requires that all arcs be residual and exactly one odd arc; it cannot arise in a cut term. Before the child states are tensored in, every cut term is additively R-free. The only possible original order-four kernel is in the all-residual odd closed term. For that term saturation replaces the remaining odd cycle by its saturated terminal quotient, not by an unsaturated child calculation. If no E is chosen, parity of the number of B edges equals parity of the original cycle. Zero B edges identify everything, one B edge gives one identified vertex capped by x^3 after saturation, two B edges give a single B edge, and at least three B edges give a simple cycle. Therefore the only remaining nonforest local graphs are a saturated triangle (requires an additional odd block) or a square (even parent). A saturated triangle is imposed by the three h_4 columns and the extra polynomial x^3 G_2(x,y,z), G_2=sum_(a+b+c=2)x^a y^b z^c, from the exact triangle kernel description. A saturated one-loop term has all terminals identified and x^3=0. Free E factors disconnect components but leave their additive tensor product, exactly represented by a possibly disconnected forest.

We deliberately overenumerate all set partitions of the at most four labeled tokens, all simple forests on the contracted vertices, all three labeled squares when there are four vertices, the unique triangle when there are three and cost+1<=5, and the saturated loop when all identify and cost+1<=5. Every possible local term is in this finite superset. Allowing forests at their children's cost even when a parent is odd only enlarges the tested family. No bound on the number of even blocks or graph vertices has been used.

## Exact verification

[budget5 verifier](../sims/cactus_odd_budget5_agent19.py) builds the actual graded integral additive cyclic presentations of the input states, retaining their multiplication maps. For X_a the free axes are v,xv,...,x^(a-1)v,w,...,x^(a-1)w with the final v transition of coefficient 2. For L the free axes V,xV and order-two axes U,xU,x^2U have x(xV)=-xU. These follow by eliminating the monic displayed relations; the remaining states are literal cyclic chains. Each input tensor-axis has order the gcd of finite orders (or is free), so its torsion column is exactly twice that axis.

For every identification, B edge, and saturated loop/triangle relation, apply the respective homogeneous polynomial to every additive tensor-axis, with its actual coefficients and shifts. These span the complete relation submodule because the variables commute and the input axes generate additively; there is no truncation of relation multipliers. Grade-wise integer Smith normal form yields the exact invariant factors, with 2-part of each nonunit checked. Using Python 3 and SymPy 1.14.0, all 1044 enumerated cases passed:

| odd-cost upper bound | no 2-torsion | maximum 2-part 2 | maximum >=4 |
|---|---:|---:|---:|
| 3 | 6 | 0 | 0 |
| 4 | 39 | 34 | 0 |
| 5 | 449 | 516 | 0 |

Reproduce with `python3 problems/chromatic-cohomology-theta-torsion/sims/cactus_odd_budget5_agent19.py`. The finite checks are exact integer arithmetic, not random tests or a bounded graph census; the completeness of the local reduction is the proof above. Independent replay and review of the transfer dependencies remain needed. The script does not use a kernel-checked Lean proof.

## Remaining scope

The six-, seven-, and eight-block states need further analysis; the four-block shape theorem is not assumed to persist. Arbitrary scalar decorations can trivially invalidate a positive ordinary budget lower bound: imposing 16*x^0=0 on an isolated vertex yields original order 16 at zero odd blocks. If the intended restricted decoration class is only 4*x^a (not arbitrary scalar coefficients), it is a separate nontrivial minimum problem; the ordinary lower bound must not be transferred to it. The all-m amplifier yields an upper bound of three odd blocks in that restricted decorated model by supplying the three leaf K3 caps externally on its Y seed and the two leaf K3 caps on its X seed, plus the final root cap; the three central triangles and the bridge suffice. The capped-forest and capped-unicyclic theorems exclude zero and one odd block there. The exact two-versus-three restricted decorated minimum is not claimed here.
