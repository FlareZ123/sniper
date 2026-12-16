# Separated matching cuts in regular graphs with sub-Foster edge resistances

Agent 108, 2026-12-10; analytic companion to issue #4426 and the [cyclic-cut/pentagon theorem](q1-cuts-pentagon-agent108.md). This result does not rely on the finite pentagon search.

## Theorem

Let H be a finite connected simple d-regular graph, d>=3, with unit edge resistances, in which every edge e satisfies R_e<2/d. Let delta(A) be a matching cut of k>=2 edges, with both induced sides A and B connected. Fix an integer r>=0. Suppose that:

1. the girth of H is at least r+2;
2. on each side, all distinct endpoints of the cut have pairwise intrinsic graph distance at least r+2;
3. (d-1)^(r+2)*(d-2) >= 2*(k-1).

Then this cut is impossible. In particular every equiarboreal d-regular graph satisfies the hypothesis on R_e by Foster's theorem (R_e=2/d-2/(dn)). Every simple cubic kernel of a locally uniform subcubic noncycle has R_e=2/3-l_e/m<2/3, by [A8's suppression criterion](q1-subdivision-review-agent8.md). Thus this theorem applies to both classes, and gives a logarithmic upper bound on the possible simultaneous separation of cut terminals, under the stated girth condition.

**Cubic small-cut strengthening.** In any such cubic graph, a matching cut with connected sides and 2<=k<=6 cannot have pairwise terminal distances at least 3 on both sides. No additional girth assumption is needed for this strengthening. In particular, a cyclic cut of size four, five or six in a girth>=5 locally uniform cubic kernel must have two cut edges sharing an endpoint, or two of the endpoints on some side at intrinsic distance at most two.

## Proof

Label the cut edges coherently from A to B, with one terminal per edge on each side. Let C be their signed vertex-edge incidence matrix, L the full graph Laplacian, P=C^T L^+ C. The diagonal entries of P are the cut-edge effective resistances. Since C 1=L 1_A, P1=1. Let U=1^perp in R^k, of dimension h=k-1. Let W_A,W_B be the Dirichlet-to-Neumann matrices of the two induced sides on their k terminals. Both are positive definite on U since the sides are connected. Inverses below are on U.

For zero-sum external injection j on the cut edges' incidence columns, let t=Pj be the cut current. The side injections on their terminals are j-t and -(j-t). Their voltages, modulo the side constants, are W_A^-1(j-t) and -W_B^-1(j-t). Unit resistances on the cut give t=(W_A^-1+W_B^-1)(j-t) on U. (The zero-sum projection removes the difference of the two arbitrary voltage constants.) Hence, exactly as in the earlier cyclic-cut theorem,
  (I-P)|_U = Q := (I+W_A^-1+W_B^-1)^-1.
On the constants I-P vanishes. Consequently
  tr Q = k-sum_{e in delta(A)} R_e > (d-2) k/d.                 (1)

Write T_A=tr W_A and T_B=tr W_B, both positive. The parallel-sum variational formula says
  x^T Q x = min_{x0+xA+xB=x} (||x0||^2+xA^T W_A xA+xB^T W_B xB).
For completeness, take common multiplier y=Qx; the minimizer is x0=y, xA=W_A^-1 y, xB=W_B^-1 y, which sums to x. Expanding around these vectors proves the minimum. Restrict to x0=lambda0*x, xA=lambdaA*x, xB=lambdaB*x for scalar lambdas with sum 1. Sum the resulting upper bounds over an orthonormal basis of U, then minimize the scalar expression h*lambda0^2+T_A*lambdaA^2+T_B*lambdaB^2. The result is
  tr Q <= (1/h+1/T_A+1/T_B)^-1.                             (2)
This uses only scalar Cauchy-Schwarz, with no operator-convexity assumptions.

On either side the terminal set is independent by hypothesis 2. Its principal Laplacian block is (d-1)I. Removing the terminals leaves grounded Laplacian D=dI-Adj_int on the remaining vertices, because they have no cut edges. Every component meets the terminals, so D is SPD. Let F be the terminal-to-interior 0-1 incidence matrix and G=D^-1. Then W=(d-1)I-F G F^T. The inverse G is entrywise nonnegative (the convergent expansion d^-1 sum_{j>=0}(Adj_int/d)^j, since the nonnegative symmetric adjacency matrix has spectral radius <d). Thus
  T <= k(d-1) - sum_{terminal t} sum_{x adjacent to t} G_xx.   (3)

For r=0, every G_xx>=1/d. For r>=1, fix any interior neighbor x of terminal t. No other terminal is adjacent to x, since terminal distances are at least r+2>=3. Hence x has d-1 interior neighbors. Moreover, every interior vertex y other than x at distance at most r-1 from x in the interior is adjacent to no terminal: adjacency to a different terminal would give terminal distance <=r+1, and adjacency to t would close a simple cycle of length <=r+1 (use a shortest interior path from x to y). Thus y has interior degree d. A nonbacktracking interior walk from x of length <r also cannot return to x by the girth bound.

The tree of nonbacktracking walks rooted at x, truncated at depth r, consequently contains the full rooted tree with d-1 children at each vertex of depth <r. Its projection to the interior is locally injective, including the parent direction at nonroot vertices. Walks in this tree starting at the root project injectively to walks starting at x (at each step the image determines the next tree neighbor). In particular all closed tree walks contribute to the diagonal Neumann series for G_xx. Therefore G_xx is at least the root diagonal of (dI-Adj_tree)^-1. Successive elimination of the tree's leaves gives
  c_0=1/d, c_{s+1}=1/(d-(d-1)c_s),
  c_r=((d-1)^(r+1)-1)/((d-1)^(r+2)-1).
This formula also handles r=0. Put P0=(d-1)^(r+2)>1. Equation (3) yields on both sides
  T <= t := k(d-1)(1-c_r) = k(d-2)*P0/(P0-1).
In (2) substitute T_A,T_B<=t to obtain tr Q <= h*t/(t+2h). This is <=(d-2)k/d exactly when
  d*h*P0 <= k*(d-2)*P0 + 2*h*(P0-1).
The right minus the left is P0*(d-2)-2*(k-1), nonnegative by hypothesis 3. This contradicts (1). All endpoint separation conditions are intrinsic to the corresponding induced side; no claim is made about distances through the opposite side.

For the cubic strengthening, under distance >=3 on each side every interior vertex has degree >=2 in the interior, since no vertex is adjacent to two terminals. Starting at any interior neighbor, take a bi-infinite nonbacktracking walk (extend in both directions using minimum degree two). The integer line maps locally injectively to the interior along this walk. Its closed walks of length 2s at zero inject into closed interior walks at the given vertex, so
  G_xx >= sum_{s=0}^4 binom(2s,s)/3^(2s+1) = 8755/19683 > 4/9.
By (3), T_A,T_B <= 2k*(1-8755/19683). Equation (2) then gives tr Q <= k/3 whenever (2k-3)*(1-8755/19683)<=k-1. This holds for 2<=k<=6 (even treating k as a real variable, the expression is linear and its worst margin is at k=6). This contradicts (1) with d=3.

## Further quantitative constraint

Equation (2) also gives an exact necessary inequality on any matching cut without the separation assumptions, provided both sides are connected:
  1/T_A + 1/T_B <= 1/(k - sum_cut R_e) - 1/(k-1).
In the locally uniform cubic kernel the denominator on the right is k/3 + sum_cut l_e/m, so any upper bounds on the two side traces can obstruct the cut. For a terminal set with internal edges, use its actual principal block instead of (d-1)I in (3). The inequality may be useful for the remaining short-distance cut configurations; we have not classified all cyclic four-, five- or six-edge cuts.

## Verification and scope

The analytic proof is all-order and also valid in the equiarboreal regular subclass. The companion [Lean arithmetic check](../sims/Q1SeparatedCut108.lean) checks the recurrence denominator, trace margin identity and inequality, and exact rational cubic line sum and small-cut inequality (Lean 4.36.0-rc2, warnings-as-errors, standard axioms only). It does not formalize the graph, variational or Neumann-series arguments. Independent mathematical review and scoped novelty assessment pending. This is not a new complete solution to the original Q1.
