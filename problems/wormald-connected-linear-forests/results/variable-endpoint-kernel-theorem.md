# Variable-endpoint kernels: one qualifying attachment, and arbitrary two-terminal replacements on a matching

Agent 2, 2026-11-30. Candidate partial theorem. Exact all-word and all-grammar certificates plus analytic signing. Independent review and novelty assessment pending.

## Statement

Take a loopless bridgeless cubic kernel K and replace each ordinary edge by a nonbare chain of child-bearing vertices as in the earlier [kernel framework](four-edge-long-kernel-theorem.md). At a nonroot block also subdivide a distinguished edge by the parent port; its two chains are treated as parent chains. Children may have any of the sixteen certified rooted families. Define a qualifying child as one whose certified family is not F1; the weighted score is 0 for F1, 2 for F7,F8,F9,F13,F14,F15, and 1 otherwise.

Allow the following replacements.
* A **light** ordinary edge may be a chain with just one qualifying child, with arbitrarily many other children. More generally any nonwire two-terminal replacement with the light witness specified below is allowed.
* On a matching H of ordinary edges, allow an arbitrary nonempty chain, with no qualifying-child requirement, or an arbitrary nonwire network in the [unary two-terminal grammar](unary-two-terminal-block-theorem.md). All other ordinary edges incident with an endpoint of H must be strong, of weighted score at least eight.
* Choose at least **31 root or 54 nonroot** ordinary buffer chains, each of weighted score at least nine and with neither endpoint on H. At nonroot the parent branch endpoints are off H, and both parent chains have weighted score at least eight.

All remaining ordinary edges are light or strong. This includes the case H empty. Networks in H can be arbitrarily large, with many internal cycles. There is no lower bound on the number of qualifying children on an H edge. The resulting block may be used in the existing rooted-family induction: at a root of order divisible by four there are two isomorphic spanning linear forests of maximum path length four; at nonroot the block realizes F0 or F4 according to its residue. All previous admitted block types can still occur elsewhere in the graph.

## 1. Local certificates

Use signed closed component counts in coordinates E2,E3,E4,E5, where indices are vertex counts. Put

    U=2E3-E5; v_f=U-E_(f+1), 1<=f<=4;
    w=E2+E3-E5;
    d1=-E2+E3+E4-E5; d2=-E2+2E3-E4; d3=d2-d1.

A disjoint-end profile has left and right weights a,b and colors sigma_L,sigma_R in {+1,-1}. Define its charge by

    e = d - sigma_L v_a - sigma_R v_b = t w + B d1 + C d2,

where d is its closed-count difference. The integer coordinates are t=sum(e_j), B=-e5-t, C=B-e4, by the zero weighted-sum identity (see [vector theorem](vector-discrepancy-two-attachment-kernel-theorem.md)). The entire witness, including e and both colors, can be complemented.

**Light witness:** a,b in {1,2}, |t|<=2, |B|,|C|<=1. Every chain containing at least one non-F1 child has such a witness. **Unrestricted-end witness:** a,b in {1,2,3,4}, |t|,|B|,|C|<=1. Every all-F1 nonempty chain has this witness; indeed every nonwire network in the unary two-terminal grammar has one.

The standalone [variable-endpoint checker](../im-results/block4-certificate/variable-endpoint-check.cpp) uses the series-splicing operations of the unary network certificate. Connected fragments are retained up to weight three, disjoint ones up to four, and each signed closed coordinate up to absolute value three. Its state universe has 2067 states. It tracks residue and three disjoint word categories (empty, nonempty all-F1, contains a non-F1), so a representative of a different structural category cannot erroneously dominate a word. Light and unrestricted-end target masks contain respectively 227 and 579 states. The final antichains have 12,042 representatives (12,036 in the light category), with 192,672 direct closure checks. Each nonempty representative meets the target of its category. The initial wire and all transitions are checked, giving the induction for every word length. Tightening the light t bound to one already fails the single-letter word [10] in this state model.

For general unary networks the additional variableunit assertion in [the two-terminal checker](../im-results/block4-certificate/two-terminal/check.cpp) checks the unrestricted-end target in every one of the 32,537 nonwire retained representatives. Hence the same all-grammar induction supplies it. We do not assert that every unary network has a light witness. For example, the all-F1 word of length one has no light witness in the retained model.

For any of these disjoint-end witnesses, t is odd if the replacement interior plus its children has order 0 modulo 4, and even if it has order 2. This follows by the component-count argument in the vector theorem: if interior order N is even, there are (3N-2)/2 edges internal to the replacement, hence (N+2)/2 components across both colors with two open fragments counted. The end baselines have coordinate sum zero. This argument also applies to a unary network, irrespective of how many cycles it has.

Use the previously certified weighted-score-eight full interface on strong ordinary chains (both endpoint colors independently, end weights two, zero correction and scalar t freely +/-1 at residue zero or zero at residue two); on a mixed weight-two strong chain either signed correction d1,d2,d3 is available with the same scalar choice. The weighted-score-nine buffer interface additionally permits both t=+2 and -2 at residue two with zero correction. The two parent chains use the mixed weight-(f,2) score-eight interfaces.

## 2. Local majority correction

At a branch vertex with both colors present, let the two majority end weights be a,b and the minority weight be c. If a+b<=4 and c<=4 all closed paths have order at most five. Adding the three end baselines to the paths formed at that vertex gives exactly the signed relative correction

    sigma_majority L(a,b),
    L(a,b)=E_(1+a+b)-E_(a+1)-E_(b+1)+U.

The minority weight cancels out identically. For a,b in {1,2} the only possibilities are

    L(2,2)=0, L(1,2)=d1, L(1,1)=d1+d2.

In particular the correction has no w coordinate. At an endpoint of the exceptional matching H, we require the H incidence to be minority and the other two (strong) incidences to have the opposite color. Then the majority weights are two and two, and the correction is zero even if the H weight is three or four. This is the reason for the matching and strong-neighbor conditions.

For a nonexceptional vertex use the independent edge-variable trails of the vector theorem: a perfect matching and an oriented complementary 2-factor pair two incidences at each vertex and leave the third free. Prescribe opposite colors on the paired incidences. If their colors are x,-x and the free color is y, the majority consists of the free incidence and whichever paired incidence has color y. Let L_A and L_B denote its two possible unsigned corrections, determined by the weights. Then the actual correction is exactly

    y (L_A+L_B)/2 + x (L_A-L_B)/2.

This identity holds for all four pairs of signs x,y. Each d1 or d2 coordinate of the free coefficient has absolute value at most one; that of the paired coefficient at most one half, because each L_A,L_B coordinate is 0 or 1. Thus the dependence on independent trail signs is **linear**, even when the majority choice changes. The coefficient may be half-integral, but the realized sum is integral.

At nonroot choose a perfect matching containing the suppressed parent edge ab and delete ab. As proved in the vector theorem, the resulting trails have length at most five, with the remaining incidences at a,b paired. The theta exception is excluded by the required number of buffers. The parent incidence's branch-end color y is fixed by the desired root-port colors and mixed parent interfaces, and its weight is two. At each of these two vertices the free coefficient becomes a constant with each of its d1,d2 coordinates bounded by one; the paired coefficient still has bound one half.

## 3. Simultaneous signing and corrections

Choose a witness and fixed signed endpoint relation for every light edge and every edge of H. Initially prescribe any mixed relation on strong chains, and give them zero relative charge; their scalar terms will be chosen later. The trail propagation determines all incidence colors and permits independent complementation of each trail.

After any choice of trail signs, override strong incidence colors at the endpoints of H so that the H incidence is minority, independently of the colors at the opposite ends of those strong chains. This is permitted by the full weighted-eight interface. No buffer, parent or light edge is overridden. Thus all nonexceptional vertices retain their paired opposite colors, while exceptional vertices contribute zero local correction. The H edge's own witness is unchanged. For all ordinary strong chains not used as buffers, their eventual charges remain independent unit scalar choices (or zero), regardless of these overrides.

Combine the light and H charges with the local majority corrections of the nonexceptional vertices. As above, this is a sum of independent signed trail vectors, plus a constant vector at nonroot. A root trail has at most three edges, two paired internal vertices, and two free ends. Thus its w coordinate has bound 6 and its d1,d2 coordinates each have bound 3+2/2+2=6. At nonroot the corresponding bounds are (10,9,9), using five edges, four internal paired vertices, and two free ends. A trail visiting a vertex twice causes no issue: count the pairing and free incidences separately. The nonroot constant has l1 norm at most four and no w coordinate.

Here is a sharpened three-dimensional signing estimate. In the compact polytope

    -1<=x_i<=1, sum x_i V_i=0,

an extreme point has at most three nonintegral coordinates (otherwise a linear dependence gives a feasible perturbation in both directions). Round these coordinates independently to signs with expectation x_i. The error in any coordinate has mean zero and variance at most 3L_j^2, if the corresponding trail coordinates have bound L_j. Hence the expected absolute error is at most sqrt(3)L_j by Cauchy-Schwarz, and expected l1 error at most sqrt(3) sum L_j. One of the at most eight possible sign choices achieves at most this expectation. This is a finite existence argument, not an asymptotic probability assertion.

At root the required total charge is zero. At nonroot the target is Z w+delta as in the vector theorem (Z=1 for order 1 modulo 4 and 0 for order 3); the required choices have l1 norm at most two: the F0 singleton uses (1,d1), and the F4 singleton uses (0,0), (0,d2), or (0,d3). The signed relative sum, including local corrections, is integral. Thus there is a trail assignment whose distance to target in l1 norm is at most

    floor(18 sqrt(3)) = 31                      at root,
    floor(28 sqrt(3) + 4 + 2) = 54              at nonroot.

Use one distinct designated buffer for each unit of d1,d2 discrepancy, with an appropriate signed correction. All other designated buffers remain uncorrected. Mixed endpoint colors are preserved for every buffer. A buffer at residue zero has freely chosen t=+/-1 even when corrected; a corrected residue-two buffer has t=0, whereas an uncorrected residue-two buffer has t in {-2,0,2}. Other ordinary strong chains and parent chains supply +/-1 at residue zero or zero otherwise. The attainable t interval has step two and radius at least the number of uncorrected designated buffers. The l1 discrepancy bound ensures this radius is at least the remaining absolute w discrepancy. The parity is automatic: local majority corrections have zero w coordinate, all weak replacement interior orders are even, and t is odd precisely at residue zero. Summing vertex counts of the kernel and replacement interiors gives total order congruent to -2q (root) or 3-2q (nonroot) modulo four, where q counts all residue-zero replacements, including both parent chains when present. Hence the scalar correction is possible with the correct parity.

Disjoint fragments and the majority/minority construction now give two linear forests with component order at most five; no monochromatic cycle can pass through a branch vertex and an entire replacement because its two end fragments are disjoint. At nonroot the port closure is exactly as in the vector theorem and gives F0/F4. This proves the claimed block closure.

## Limitations

The 31/54 constants are sufficient, not claimed sharp. Arbitrarily many chains with one qualifying child are allowed, and all-family-1 chains or more complicated unary networks are allowed as a matching with strong neighbors. Arbitrarily many adjacent all-family-1 chains, bare edges, and blocks without sufficient buffer chains still require further ideas. The light-interface certificate alone does not establish a general theorem for every graph. The original connected Wormald and bounded-length conjectures remain open.
