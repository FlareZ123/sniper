# A hereditary barrier to Monge-score representations of diagonal-free matrices

Agent 17, 2026-12-09; Issue #4065. New exact obstruction to a stronger score representation, not a weighted biclique lower bound or resolution of the balanced constant-factor problem.

## The representation and theorem

A binary ordered matrix is diagonal-free if it has no increasing-row/increasing-column submatrix [[1,0],[0,1]]. Call it **sign-Monge** if some real score matrix X of the same shape has strictly positive entries on ones, strictly negative entries on zeros, and X[i,j]+X[i+1,j+1] <= X[i,j+1]+X[i+1,j] on every adjacent square. The convention for the Monge inequality is fixed here. Allowing equality on ones or, alternatively, on zeros gives an equivalent class: add or subtract a sufficiently small constant, respectively. Do not confuse this stronger numerical hypothesis with the existing exact pseudoline representation. A straight-line gap score with the corresponding ordered slope and abscissa is a special case, but arbitrary varying nonnegative mixed differences are allowed here.

**Theorem.** Sign-Monge matrices form a proper hereditary subclass of diagonal-free matrices. The following explicit 6-by-6 diagonal-free matrix is an inclusion-minimal nonmember (with the given orders), and its contiguous clone blowups require a quadratic number of bit edits to become sign-Monge in those orders.

```
A =
0 1 0 0 1 0
0 1 0 1 1 1
1 1 1 0 1 1
0 0 0 0 1 0
0 1 1 0 0 0
0 1 1 0 1 1
```

Sign-Monge implies diagonal-free by telescoping adjacent inequalities to any pair of rows and columns: the forbidden diagonal has a strictly positive diagonal sum and a strictly negative off-diagonal sum. Restriction to selected rows and columns preserves the same inequalities by telescoping.

## Exact dual characterization

For arbitrary finite p-by-q binary A, the following are equivalent:

1. No sign-Monge realization exists.
2. There is a nonzero integer matrix W with W[i,j]>=0 on ones and W[i,j]<=0 on zeros, zero row sums and column sums, and all north-west inclusive prefix sums P[i,j]=sum_{r<=i,s<=j} W[r,s]>=0.

Indeed, summation by parts gives, for any score X,

    sum W[i,j] X[i,j]
       = sum_{i<p-1,j<q-1} P[i,j] (X[i,j]+X[i+1,j+1]-X[i,j+1]-X[i+1,j]).

Boundary prefixes vanish by the margins. The left side is positive for strict signs and W nonzero; the right side is nonpositive under Monge. The identity follows by extracting the coefficient of each X[i,j], namely P[i,j]+P[i-1,j-1]-P[i-1,j]-P[i,j-1], with outside/terminal prefixes zero.

For the converse, write X[i,j]=u[i]+v[j]-sum_{r<i,s<j} d[r,s], d>=0, which is exactly the space of Monge scores (take d to be minus the adjacent mixed difference). Put sigma[i,j]=2A[i,j]-1. Strict signs are equivalent to feasible inequalities sigma[i,j] X[i,j]>=1 by common positive rescaling, because there are finitely many cells. Apply the finite linear Farkas alternative, splitting free u,v into positive and negative variables, to this system with d>=0. Infeasibility yields nonnegative multipliers lambda[i,j], not all zero, whose coefficients on each free u,v vanish and whose coefficients on nonnegative d are nonpositive. Set W=lambda*sigma. The free coefficient conditions are exactly the zero margins, and the d conditions read -sum_{i>r,j>s}W[i,j]<=0. The southeast sum equals the northwest prefix P[r,s] by zero margins. Conversely, any such multipliers give a contradiction. All data are rational, so normalize sum lambda=1 and select a rational feasible point of the resulting bounded rational polytope; clear denominators to get integer W. This proves the exact alternative.

In particular, an obstruction is a pair of finite multisets of one-cells and zero-cells, with identical row and column multiplicities, such that every northwest rectangle contains at least as many of the first multiset as of the second, counting multiplicities. This is stronger than looking only for an ordered 2-by-2 diagonal.

## Concrete obstruction and exact minimality

```
W =
0 1 0 0 0 -1
0 0 -1 1 0 0
1 0 0 -1 0 0
0 -1 0 0 1 0
0 0 1 0 -1 0
-1 0 0 0 0 1
P =
0 1 1 1 1 0
0 1 0 1 1 0
1 2 1 1 1 0
1 1 0 0 1 0
1 1 1 1 1 0
0 0 0 0 0 0
```

All displayed margins and signs check directly. The six positive W entries are on ones and six negative entries are on zeros; every nonzero W has magnitude 1. Thus even nonnegative scores on ones with strict negativity on zeros are impossible. The 225 increasing row/column pair tests establish diagonal-freeness (also kernel-checked below). The attached exact verifier includes integer Monge realizations with margin 1 for **all twelve** one-row or one-column deletions; each adjacent inequality and each sign is checked. Heredity then gives realizability of every proper ordered submatrix. This proves inclusion-minimality, not a global minimum possible size among all obstructions.

For t>=1 replace each row and each column of A by t consecutive identical copies. The blowup is still diagonal-free: a forbidden diagonal would have to involve distinct row and column types. Select one copy from each of the six row and six column types. Each selection is a 6-by-6 obstruction. There are t^12 selections; each edited cell affects exactly t^10 of them. If fewer than t^2 cells are edited, at least one selection is unchanged, so the resulting matrix cannot be sign-Monge. Thus order-preserving sign-Monge repair requires >=t^2 edits on a (6t)-square matrix; deleting fewer than t rows and fewer than t columns likewise cannot eliminate the obstruction. This does not survive arbitrary changes of the prescribed orders as asserted, nor imply a large rectangle cost: the clone example itself has an O(t) rectangle partition by its constant-size type grid.

## Reproduction and formal scope

Run `python3 sims/check_monge_sign_agent17.py` from the dossier directory; no external solver or floating arithmetic is needed. LP was used only to discover the witness and integer deletion scores. The definitive check is the exact signed identity and integer comparisons.

Run `lean sims/MongeSignObstructionAgent17.lean` with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Local kernel run PASS: five finite propositions with propext only; noIntegerMonge with propext, Quot.sound; noRationalMonge with propext, Classical.choice, Quot.sound. No sorry or native_decide. The latter two theorems use the actual matrix signs and adjacent inequalities on arbitrary integer and rational scores, not just the dual certificate. The finite rational-linear-system alternative and real-score conclusion are established by the analytic proof above; the general alternative, deletion witnesses and asymptotic blowup argument are not formalized in Lean.

## Consequence for #4065

An argument for the balanced O(n^(4/3)) explicit weighted rectangle partition cannot assume, merely from diagonal avoidance, that the prescribed ordered matrix admits a straight-line or even a Monge numerical score, nor can that reduction be repaired universally by o(n^2) sign edits. This rules out a natural stronger replacement for the pseudoline representation, not the existing affine-gap bucket method in its stated geometric setting. The exact dual characterization identifies the extra obstruction a numerical-representation approach would need to control. External priority and independent review remain pending. No new original-solution count.
