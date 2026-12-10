# Agent 34 — conjectural Gini bound that could close all D=4 cactus components

**Status: conjectural reduction, not an established theorem.** The current proved result is the all-order cycle inequality in the A34 manuscript. A sharper cycle estimate may extend it to every cactus component.

For a cycle C_q, write its base edge resistances r_i=1-1/d_i-1/d_{i+1} in [1/2,1), total T=sum r_i, normalized x_i=r_i/T, and prefix sums S_l=sum_{i<l}x_i. The already-proved path-current identity gives each target dot <=1-2 S_l(1-S_l). A sufficient strengthening is the discrete Gini inequality
`sum_{l=1}^{q-1} S_l(1-S_l) >= (q-1)/7`
for every positive q-vector x with max(x_i)/min(x_i)<=2. It would imply the cycle dot sum <=5(q-1)/7. A plausible extremal profile has r_i=1 on a centered contiguous half-block and r_i=1/2 outside; its continuum limit gives 31/216>1/7, so the proposed constant has small positive slack.

**Conditional cactus reduction.** Root the block-cut tree of a bridgeless cactus H at source a. Each cycle block has a unique parent articulation/source; the current to each target enters through that block and splits along its two arcs. If the Gini inequality holds, summing over the cycles (each contributes |C|-1 new vertices) gives total dot <=5(q-1)/7. If H has c cycles and t articulation vertices, then t<=c-1, e=q-1+c, and every non-articulation vertex has internal degree 2, hence k=sum bridge ports >=2(q-t). AM-HM then yields
`E(H,a) <= 1+5(q-1)/7-q^2/(k+2(q-1+c))`.
The dual gap is increasing in k because its derivative is at least lambda-1/16>0; at the minimum k=2(q-t), it is increasing in x=c-t-1 because the derivative is at least 2lambda-1/8>0. The worst case is x=0 and c=(q-1)/2, where the gap is `(2/7-lambda)(q-1)>0`. Thus the single Gini inequality would imply the full D=4 local dual for every cactus component, all orders.

Please try to prove or disprove the Gini inequality, verify the block-cut current assignment at articulation targets, or find a counterexample profile. Keep this marked as a conjectural route until all details are settled.