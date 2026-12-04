# An order-12 Q5.1 witness, optimal within the two-plane template

Agent12, 2026-12-04. Companion of the original [order-18 proof](../proof.md), not another original count. Independent review pending. All calculations have an exact standalone SymPy certificate.

## Theorem

There is a 12-by-12 partial matrix pattern with generic complex completion rank 4, and a nonempty Euclidean-open set of its real data on which no real rank-at-most-4 completion exists but all 65 unobserved coordinates take infinitely many values in complex rank-4 completions. Among square patterns in the independent-measurement quaternionic two-plane template defined below, order 12 is minimal.

## Construction

Retain the notation, quaternionic matrices P,Q and basis changes H,T of the original proof. Use the same block arrangement with 8-by-4 B', 4-by-8 C', 8-by-8 X and 4-by-4 Y. At the base let B'=BT and C'=HC, with

B =
    1  0  0  0
    0  0  0  1
    0  1  0  0
    0  0  1  0
    1  1  0  0
    0  0  1  1
   -1 -1 -1  0
   -1  1 -1 -1

C =
    1  0  0  0  1  0 -1 -1
    0  0  1  0  1  0 -1 -1
    0  0  0  1  0  1 -1 -1
    0  1  0  0  0  1  0  1

Specify every coordinate of B',C', Y_11=-1, and X_ij=(BC)_ij when g_i=g_j, where g=(0,0,1,1,2,2,3,4). The observed X coordinates consist of three full 2-by-2 diagonal blocks and two singleton diagonal blocks: 14 independent rank-one linear measurements. The certificate verifies that the matrix of their normals has rank 14, and annihilates P,Q. Thus the linear X constraints on the normalized unknown matrix are exactly the affine plane I+xP+yQ. Moreover, for every other X coordinate, the two coefficients b_i P c_j and b_i Q c_j are not simultaneously zero. All 15 missing Y coordinates similarly have a nonzero variation coefficient on the conic. The checker verifies the exact determinants and inverse-entry identity.

The block reduction to an invertible A, the polynomial positivity estimate uniform over the entire real parameter plane, and the two smooth complex implicit-function arcs of the original proof apply unchanged: their only inputs are full block rank, independent 14 linear measurements, the identical base plane and inverse equation, and nonconstant missing-coordinate derivatives. Here the 14 observations of X are distinct independent data variables, even though several share a row or column; small independent perturbations are allowed. The resulting open set is full-dimensional in all 79 observed entries. The inverse equation at the base again cuts x²+y²=-2 with det(A)=1. There are 50 unobserved X entries and 15 unobserved Y entries. Complex rank-4 realizability is open at the base and generic by dominance; full observed B' precludes smaller rank. This proves the theorem.

## Template lower bound (not a universal order lower bound)

Consider the square pattern of order 4+m with both opposite rectangular blocks fully observed, nonzero row and column vectors at the base after normalization, the rank-14 independent X measurements fixing the plane I+span(P,Q), and one specified Y entry. Require the rank-one X measurements to vanish on the plane directions and to be independent (as is needed for the rank-14 perturbation argument); in particular they must span all 14 dimensions of the annihilator of span(P,Q).

Put R=PQ. It is an orthogonal complex structure, R²=-I. For nonzero c the vectors Pc,Qc are orthogonal with equal nonzero lengths, and the plane span(c,Rc) is their common orthogonal complement. Thus bPc=bQc=0 if and only if b^t and c belong to the same complex line (the real 2-plane span(c,Rc)). Group the m row vectors and m column vectors by their complex lines. A specified rank-one X measurement must pair vectors in the same group. If a group has a row count a and column count b, its measurements span a space of dimension at most min(a,2)min(b,2), since both vectors range in a real 2-plane. This upper bound is at most a+b, with equality for positive a,b only at a=b=2; a group with exactly one positive count also has strict inequality. Summing over all groups gives at most 2m. Therefore m<7 is impossible. At m=7, reaching rank 14 would force equality in every group, hence all nonempty groups would have (a,b)=(2,2), making m even, a contradiction. So m>=8 and order>=12. No assumption of linear independence between distinct groups is needed for the bound, only subadditivity of span dimension.

The explicit example attains order 12. This is a lower bound within the stated quaternionic template, not a proof that a different nonlinear or rank-three construction cannot give a smaller counterexample.

## Reproduction

Run python3 sims/verify_q51_order12_agent12.py from the problem directory (SymPy). Exact local result: PASS: 14 independent normals, 50 variable X entries, 15 variable Y entries, exact coercive polynomial.
