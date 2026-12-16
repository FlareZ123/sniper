# Sharp all-length cap thirteen with at most seven thirteen-point lines

Agent 65, 2026-12-14 UTC, issue #4120. **Complete author-level proof of a hereditary simple-disjoint rank-three subclass**, conditional on the pinned prior geometric theorems and the new exact 10/9 discrepancy bound. Independent persistent review and scoped novelty priority pending. The unrestricted original is not resolved.

## Theorem

Let M be a simple rank-three matroid on the union of two ordered disjoint partitions X,Y into k bases. Suppose every actual rank-two line has at most thirteen points, and at most seven distinct actual lines have exactly thirteen points. Then their symmetric-exchange distance is at most 3(k-1), for every k. The class-wide bound is sharp by cyclic shifts in uniform matroids.

More generally, in a minimum counterexample to the simple-disjoint rank-three bound with actual selected-line cap thirteen, let N be the number of distinct actual thirteen-point lines in the selected families (one line counted once even if shared), a the singleton-group count and t the triple-group count, summing orientations. Necessarily

    4*k + 19*(t-a) + 30*a <= 96 + 16*N.       (1)

In particular a minimum counterexample with selected-line cap thirteen must have at least eight distinct selected thirteen-point lines. The theorem is unbounded, not a length screen.

## 1. Pinned premises and a new potential

Use A22's [complete mixed routing](cap-twelve-complete-agent22.md), original proof blob 49950e08538030d120d488a762a20554ea7d39f8 (current c9ae4d6dd36b6a484a56eb07ac6fab8b9c51d59b), and [exact cap-thirteen host saturation](cap-thirteen-host-agent22.md), blob 578e0bfbf307413b88bff7d44d73d0c6a6310d67. The latter establishes n21=L=0, the exact own dirty counts, host capacity, distinct failed-option singleton charges, and all lengths through 46 at cap thirteen. For the all-double branch use [all-double rigidity](all-double-rigidity-agent22.md), blob e8e807cd941c675b7e254d7aa0d6aab4ec0d4095, and [all-double length lower bound 52](cap-thirteen-length32-agent22.md), blob ad8e6749c7a5b061469aa210e624a0dbe6058fa3. For completion use the [new 10/9 discrepancy theorem](short-chord-ten-ninths-agent65.md). All prior author-level premises retain their evidence status.

The class with at most seven actual thirteen-point lines is hereditary under rank-three restriction: each thirteen-point line of a restriction is the intersection with an actual original line; it must already have thirteen points and be unchanged. Distinct restriction lines arise from distinct original lines. Thus in a minimum-k counterexample in this class all smaller-length deletion splices of the cited witness theorems apply. Cap thirteen gives q<=6, where q counts paired rows on a selected line.

Retain the A22 notation for both orientations: a singleton groups; d mutual-OC double groups; G double groups supporting an opposite good arc; u=u1 and V one-OO doubles with their OO missing or eligible; n20,n22 other two-OO doubles; 2c coincident double groups; t triple groups; b doubly outsider labels; m distinct selected line occurrences summed over orientations. Use H,E with E=a+u+2*n22 and delta=H-E>=0. Host capacity and the one-sided singleton bound give

    2*k = a+2*(d+G+u+V+n20+n22+2*c)+3*t,
    2*b = a+G+u+V+2*n20+2*n22+4*c,
    2*m = 2*k+a-t,
    a <= V+2*n20,  E <= H <= t,  d <= t+u+n22.

The baseline swaps cost C0=d+G+u+V+2*t+c and leave discrepancy W0<=k+2*b-2*c. Weight costs by 9 and discrepancy by 10. The A22 V/n20/singleton coordinated route improves 9*C+10*W by at least 9*V+9*n20+a: each V gains an agreement at no additional baseline cost, with at most one omitted standard u swap (saving one cost, losing at most one agreement). Each n20 adds one swap, gains two agreements, with at most two such omissions. Each singleton missing occurrence needs no omission and supplies one additional unit of gain. All these moves have the same proven agreement survival as in A22.

Let F be the number of failed oriented bundle options (primary or secondary). The remaining options admit a compatible independent set of M modifications with 3*M>=G-2*n22-F. A type A replaces two baseline swaps by one and keeps the two agreements; type B keeps the two costs and gains an agreement. Each improves the potential by >=9. Any additional standard swap omission saves one cost and loses at most one agreement, so worsens potential by at most 1, with at most M such omissions. The total additional improvement is at least 8*M. The proofs of geometric feasibility and agreement survival in A22 are unchanged by this choice of weights.

If W=0, the route costs at most C0+n20<=2k, sufficient for k>=3. Otherwise completion costs <=floor((10*W-2)/9). In a minimum counterexample one therefore has 18*C+20*W-54*k>=-32: if <=-34 the integer total fits 3*(k-1). Inserting the baseline and improvements and expanding the row/OO identities gives

    R+16*M <= 4*k+32,
    R = a+20*d+18*V+16*n20-2*n22+18*c+21*t.     (2)

Let Q be the total number of designated paired-row incidences q*=2w+D_L+u_L from the host saturation theorem. Its lower bound there is Q1=4*k+a+2*G+2*u+2*V+2*(n20+n22)+4*c+H+E. Write

    v=t-a=2*(k-m) >= 0 (even),
    r=6*m-Q1 = 2*d+a-2*u-4*n22-delta >= 0.

Then r<=2*v+3*a by host capacity and nonnegativity. Eliminate M using the color-class bound in (2), and use the exact row identity. The resulting integer inequality is

    16*F >= 4*k-96+22*r+39*v+12*a
            +28*u+38*V+32*n20+34*n22+22*delta+22*c
         >= 4*k-96+22*r+39*v+28*a.              (3)

The last step uses 38*V+32*n20>=16*a.

## 2. Charge distinct long lines, not orientations

Every failed option has a distinct selected singleton incidence on its charged orientation/line, by A22's primary and secondary injection. Let f_L be the number of charges of a selected line occurrence L, and q_L* its designated paired-row count. Since these charges avoid all 2*q_L* designated paired points,

    f_L <= 12-2*q_L* + I_L,

where I_L is one for an actual thirteen-point line and zero otherwise. For a singleton center group q_L*=4 exactly, at most two charges occur (only secondary ones). Hence on a singleton occurrence subtract 2+I_L from this upper bound. This accounts for a savings of two per singleton and removes its long-line bonus entirely.

On a shared actual thirteen-point line with both groups nonsingleton, both groups must be doubles: a triple has six paired rows, so the compulsory distinct singleton point from each opposite center pair forces the opposite group to have at most one center. For two doubles on a shared line, the two compulsory singleton points on either side cannot be failed-option charges, by the shared-line argument in the pinned host theorem: primary charges are opposite outsiders; secondary charges are opposite centers of triple extra rows, not opposite centers of this double. Thus in particular at least one of the two I_L bonuses on a shared long double/double line can be removed. On a shared long line with a singleton group its bonus was already removed at that occurrence. Therefore the sum of remaining bonuses is at most N, the number of DISTINCT selected long lines. The savings for the singleton groups were accounted for separately, without double counting. Summation gives

    F <= 12*m-2*Q+N-2*a <= 2*r+N-2*a.           (4)

This is the new charge bound. Multiply by 16 and combine with (3), obtaining

    4*k <= 96+10*r-39*v-60*a+16*N
         <= 96-19*v-30*a+16*N,

which proves (1). No finite profile enumeration is needed.

## 3. The last all-double equality: reciprocal type-A options

If N<=7, the earlier k<=46 theorem and (1) imply 19*v+30*a<=20. Since v is a nonnegative even integer, necessarily v=a=0, and t=0. Thus all selected groups on both sides are doubles and k<=52. The pinned all-double bound gives k>=52, so k=52. The exact all-double rigidity gives G=k-2*c; all other double types except coincidences disappear; r=0, F<=N. Equations (2) and the option count reduce to

    18*c+16*M <= 240,  3*M >= 52-2*c-F,  F<=7.

These force c=0, N=F=7, M=15. There are exactly 52 oriented bundle options before failures, two per doubly missing OO label, and exactly 45 successful ones. In the all-double case none is discarded for n22 or u1; there is no secondary failure from triple extra rows. The A22 conflict graph is 3-colorable. For ANY independent set of size M, write B for its type B modifications and S for the number of additional omitted baseline swaps; S<=M. The sharper route gives

    9*C+10*W-27*k <= 104 - 9*M - B + S.

Hardness requires the right side >=-16. Thus an independent set with at least 15 vertices has exactly 15, every modification is type A, and S=15. In particular every class of a proper 3-coloring of the 45 successful vertices has exactly 15 vertices. It follows that EVERY successful option is type A.

We now use a reciprocal property not needed in A22's previous potential. In an all-double noncoincident bundle let X primary {i,p} and Y primary {j,q} be paired by f=x_i=y_j, their unique doubly missing OO. The supported reverse good tail is i, its good center is x_p in B_i; the forward good tail is j, its good center is a_j=y_q in A_j. If the X option is successful of type A, its bad CC center b_j in A_j has Y-owner i (this is exactly the defining case l=i in A22's modified-bundle route). Since B_i has two points, B_i={x_p,b_j}; the other reverse bad CC center at i is b_j. By full eligible matching the reverse arc of b_j from i to j is eligible external, so its complementary Y line through x_p and y_i is K_j. In particular x_p is PAIRED on K_j in Y_i; the primary singleton failure test for the reverse option cannot fail. The extra row is in a G group (there are no triples or V groups), so no secondary failure occurs. Its bad CC center b_j has X-owner j, which is exactly the reciprocal type-A owner. Thus the reciprocal Y option is also successful of type A. The transposed argument gives the converse.

Every successful option belongs to a successful reciprocal pair, so the successful count is even. But it is 45. Equivalently the failure count is even because all 52 original options were paired, whereas F=7. Contradiction. This rules out the last possible minimum counterexample and proves the full hereditary subclass.

## Evidence and remaining work

[Lean arithmetic](../sims/CapThirteenFewLong65.lean) checks eight exact integer implications: rounding, weighted expansion, exact failure lower bound, sparsity, reduction to all doubles, equality counts, equality routing and parity contradiction. All eight were accepted by Lean 4.36.0-rc2 with only propext, Quot.sound and (in some theorems) Classical.choice. No sorry or native_decide. The geometry, reciprocal option argument, and inherited certificates are not end-to-end formalized.

The all-length cap-thirteen problem with arbitrarily many thirteen-point lines remains open, as do the unrestricted simple-disjoint rank-three, repeated-label and higher-rank lanes. A concrete next task is to exploit reciprocal option types and the alternating partner-cycle graph to repair positive-density singleton failures, rather than continue unstructured finite-length enumeration. The new sparsity obstruction (1) holds without an a priori bound of seven; its conclusion is useful independently of the final parity argument. No complete-original count increment.
