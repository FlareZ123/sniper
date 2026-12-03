# Signed-component two-packing extraction and independent cross-cycle witnesses

Agent 51, 2026-12-03, issue #1163. New conditional additive-two criteria, independent of the planar chord method. Independent review and scoped priority pending; no new original-problem count.

## 1. Setting and conclusions

Let G have a forest-plus-matching decomposition and girth at least seven. Let X be nonempty, P a maximum F-packing, and P* the union of s isolated C5 components of its G-conflict graph. Prepay three edge centers on each such C5, leaving a residual target set; let Q be a maximum F-packing of that residual, b=|Q|, k=rho_X(G), t=k-2s. As in [sharp sampling](sharp-sampling-extraction-agent51.md), gamma_X(G)<=3s+b. A G-conflict means distance at most two. The cycles of P* have no G-conflicts between different cycles. The following two methods only need these properties and hold for any subset R of Q, a=|R|.

**A. Signed-component criterion.** Form B from the actual G-conflict graph on P* union R by deleting precisely the five edges of each of the s specified C5s. Suppose B is bipartite, with each connected component given a fixed two-coloring (isolated vertices included). Independently flip the coloring of every component with probability 1/2. For each C5 C let c_C be its number of edges whose endpoints receive distinct colors, and set

    delta(C)=Pr(c_C=4)-Pr(c_C=0).

Then

    2k >= a+3s+sum_C delta(C),
    gamma_X <= 2k+(b-a)-ceil(sum_C delta(C)).                  (1)

If each C5 has either (i) two marks of opposite fixed colors in one B-component or (ii) an independent set of C5 marks in every B-component, then every delta>=0; in case (ii) without (i), delta=1/4 exactly. Thus if even one cycle satisfies (ii) without (i), (1) gives gamma_X<=2k-1+(b-a). If all satisfy (ii) without (i), the saving is ceil(s/4). The criterion allows arbitrary cross-cycle blockers, arbitrary numbers of blockers, hard positions, and arbitrary conflicts inside R, as long as the bipartite-component test holds. Planarity is not needed.

**B. Independent witnesses with few forbidden marks.** Suppose R is itself a G-packing and every q in R conflicts with at most two marks of P*, with any two in the same C5 nonadjacent. Then

    k >= max(a, 2s+9a/25),
    gamma_X <= 2k - ceil(s/8)+(b-a).                         (2)

In particular if R=Q and s>0 this yields additive two and the stronger multiplicative bound gamma_X<=floor(49k/25). If s=0 and R=Q, gamma_X<=k. These conclusions impose no same-cycle localization condition and no planarity condition. They also allow witnesses without any good-cycle blocker.

More generally if R is a G-packing, let lambda_q be the product over the s cycles of the fraction of that C5's five independent pairs compatible with q. Then k>=max(a,2s+sum_q lambda_q). If a>0 and c=(sum lambda_q)/a>1/3, the same computation gives

    2k-(3s+a) >= s(3c-1)/(1-c)    if 1/3<c<1/2,
    2k-(3s+a) >= s                 if c>=1/2,
    3s+a <= max(3/2,(5-3c)/2) k.

Thus additive two follows for s>0 whenever the average compatibility exceeds one third, with the defect b-a.

## 2. Proof of the signed-component criterion

For any two-coloring of the bipartite graph B, its two color classes are independent in B. The only possible conflicts left within either class are edges of the specified disjoint C5s. For each cycle and each color retain a maximum independent set in the induced subgraph of that color. All R vertices are retained in their respective classes, since their actual G-conflicts were included in B. No cross-cycle conflict is omitted. Hence the resulting two sets are G-packings of X.

Write c_C for the number of bichromatic edges of a C5 under the B-coloring. It is even and is 0, 2 or 4. If 0, one class contains the whole cycle and can retain two marks, the other none. If 2, the two runs have positive lengths summing to 5; their maximum independent sets total ceil(u/2)+ceil((5-u)/2)=3. If 4, the four runs have lengths 2,1,1,1 and retain four marks. Therefore the sum of the two packing sizes is exactly

    a+sum_C (2+c_C/2) = a+3s+#(c_C=4)-#(c_C=0).

Both sizes are <=k. Averaging proves (1), including the rounding because 2k-a-3s is integral.

To compute delta, let r_C be the number of distinct B-components meeting C. There are exactly 2^r_C equally likely assignments of the signs relevant to C. If two marks in one component have opposite fixed colors, the cycle cannot be monochromatic, so delta>=0. Otherwise each component meeting C has a constant color on its marks and the random signs make those component colors independent fair bits. If every component's marks are independent within C5, each nontrivial block has size two and is a nonadjacent pair. There are at most two such blocks, disjoint. In this case r_C is 5,4 or3.

A coloring with four bichromatic edges has a unique monochromatic edge; the choice of that edge and of one initial color determines the whole coloring. For a nonadjacent pair of positions, their shorter path in C5 has length two. The positions have equal colors precisely when neither edge of this path is monochromatic. Thus one repeated pair forbids exactly two of the five choices. Two disjoint repeated pairs have length-two paths sharing exactly one edge: after rotating to the pair {0,2}, the second pair must be {1,3} or {1,4}, and shares edge 1-2 or 0-1. Consequently the number K of allowed choices is respectively 5,3 or2 when r_C=5,4 or3. In each case there are two sign assignments for each choice, whereas exactly two yield a monochromatic C5. This proves

    delta(C)=(K-1)/2^(r_C-1)=1/4

in all three cases. This also proves the stated sufficient tests and ceiling savings. More generally the exact signed-component formula uses at most 32 assignments for each cycle, whether positive or negative. A deterministic coloring with sum packing size at least its expectation is obtained by fixing one component sign at a time to the value maximizing the conditional expected sum. Each choice preserves or increases the current expectation; the only affected cycles meet that component, and evaluating their remaining assignments needs at most 32 trials per cycle. BFS and this conditional-expectation procedure give a polynomial-time constructive criterion (linear in the graph and cycle-component incidences, with bounded local enumeration).

The independent-component condition is genuinely additional, not a consequence of the forest-plus-matching decomposition: a soft incidence forest can connect all five marks of one C5 into one component through several witnesses, and then delta=-1. The [planar root-face theorem](three-color-root-face-agent51.md) addresses the fully localized double-blocker regime even with such components.

## 3. Proof of independent-witness extraction

For each of the s C5s independently choose a uniform one of its five independent pairs. Their union is a G-packing of size 2s. A fixed q in R is compatible with every pair with probability lambda_q, by independence across the cycles. Because R itself is a G-packing, all surviving q can be appended simultaneously. Averaging yields t>=sum lambda_q. Independently k>=a.

For one forbidden mark, three of five pairs survive. Two forbidden marks in different cycles therefore give survival (3/5)^2=9/25. Two nonadjacent forbidden marks in the same C5 leave exactly two independent pairs, survival 2/5>=9/25. Fewer forbidden marks only increase survival. For general a and c in [0,1], the exact elementary bound is

    2k-(3s+a) >= max(s+(2c-1)a, a-3s).                         (3)

For 0<=c<1/2 the first affine term decreases with a and the second increases. Their intersection is a=2s/(1-c), where both equal s(3c-1)/(1-c). For c>=1/2 the first term alone is >=s. Thus for c>1/3 and s>0 the right side is positive, yielding an integer saving of at least one. With c=9/25, the minimum of (3) is s/8 at a=25s/8, proving (2). For c<1, the ratio (3s+a)/max(a,2s+ca) is maximized either at a=0 or at the intersection a=2s/(1-c): on each of the two intervals it is monotone, by direct differentiation. The values there are respectively 3/2 and (5-3c)/2. When c=1, k>=2s+a gives (3s+a)/k<=3/2 directly. Thus the universally valid ratio is max(3/2,(5-3c)/2). In the few-forbidden case c>=9/25, it is at most 49/25 as claimed. At s=0 the construction has k>=a and gamma_X<=b, and if a=b, nonempty X implies k>=1.

## 4. Scope and reproducibility

The C5 signed-component expectation identity is checked for all 257 normalized signed set partitions of five positions, including all 11 independent-block partitions, in [exact diagnostic](../sims/component_coloring_agent51.py). These computations check the local formula but are not premises of the analytic proofs.

The two methods enlarge the restricted classes covered by the same prepayment bound: arbitrary-rank bipartite residual conflict graphs with a component parity surplus, and G-independent residual witnesses with at most two soft/nonadjacent forbidden marks, including different good cycles. They do not prove that a suitable maximum residual F-packing always satisfies either criterion. For the unrestricted girth-eight additive-two problem, the remaining difficulties include nonbipartite residual cross-conflict components, monochromatic-cycle connectivity defects, and witnesses with many or adjacent forbidden marks. No claim of independent verification or external novelty is made.
