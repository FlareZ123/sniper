# One-row interpolation: quadratic-characteristic exact rook support

Agent 35, 2026-12-02. New analytic companion to the exact-support theorem; independent review and external priority assessment pending. No new original-problem count. The sharp probabilistic rate remains open.

## Statement

Let K be the field of p^f elements, p prime, and S subset K contain 0,1 and generate K as a field. For an n-square S-matrix B, R_B(z) is its reverse rook polynomial: the sum of all matching weights times z^(n-matching size), reduced modulo z^p. Put h=ceil(log_2 p), D=f+h+1, and

    U=1+p(p-1)f+p(p-1)^2/2,
    N_3=D+2(p-1)+U.

Every polynomial in K[z]/(z^p) occurs as R_B for every n>=N_3. Thus combine min(N_1,N_2,N_3) with Agent8's [previous thresholds](rook-linear-extension-agent8.md). N_3=O(p^2 f+p^3), improving N_2=O(p^3 f+p^4) by a characteristic factor in that regime. The prior lower bound f+p-2 for the alphabet {0,1,alpha} still holds; no sharp joint dependence is claimed.

If S spans K additively over F_p (in particular every prime field), the stronger bound is

    L=(p-1)f,
    U_add=1+(p-1)L+(p-2)(p-1)/2,
    N_4=D+2(p-1)+U_add.

This is O(p^2 f), and for f=1 gives N_4=(3p^2-3p+6)/2+h, quadratic rather than cubic in p. The main new ingredient is one-row interpolation, not a truncated-log gadget.

## 1. Matching identity for one added row

Use a directed graph on n vertices as a matrix, with loops of weight 1. Off-diagonal arcs are acyclic. For a graph T, write R_T for its square reverse rook polynomial and M_v(T) for the rectangular polynomial after deleting column v, with exponent n-1 minus matching size. All these are honest matching sums, even before truncating. For a new vertex r with a loop and outgoing arcs of weights w_v to old vertices, and no incoming off-diagonal arc, its square polynomial is exactly

    R_B=(1+z)R_T+z sum_v w_v M_v(T).                 (1)

Indeed either r uses its loop or is unmatched (both no other incidence), or its row uses a single arc to v and its column is unmatched. In the latter case the remaining matching is in T with column v deleted. This gives the extra z. In a block-diagonal old graph the response F_v=M_v(T)/R_T is the response of the component containing v. All old graph polynomials are units with constant 1.

Consequently, a fixed old graph whose responses span K[z]/(z^(p-1)) under attainable root-edge choices realizes every principal unit P in K[z]/(z^p): solve

    sum_v w_v F_v = (P/R_T-(1+z))/z mod z^(p-1).     (2)

The right side is defined because its numerator has constant zero. All choices of root edges are independent; r can use at most one in a matching, so there are no interaction terms between choices.

## 2. Arbitrary generating alphabet: field basis tree

Choose an F_p-basis beta_1=1,beta_2,...,beta_f with beta_i=beta_parent(i)*s_i for an earlier index and s_i in S. Greedy choice is possible: a proper span containing 1 cannot be stable under multiplication by every s in S, since the finite subalgebra they generate equals K. Use f vertices of a directed tree T, with arcs i->parent(i) weighted s_i, toward its root t, and all loops of weight 1. Then the unique path from v to t has product beta_v.

Write R=R_T, C for the rectangular polynomial after deleting row t, M_v after deleting column v, and D_v for the square polynomial after deleting both row t and column v; all rectangular and smaller square polynomials use exponent f-1 minus matching size. We have

    R(0)=1, D_v(0)=beta_v, C(0)=sum_v beta_v != 0.    (3)

For D_v a full matching has all loops except the unique path from missing column v to missing row t (the path is empty if v=t); no other directed cycles are possible. C's full-size matchings have exactly one missing column, hence sum the D_v(0). Nonvanishing follows from basis independence and all coefficients 1 in F_p. No assumption on S's additive span is made.

For m=0,...,p-1, form T_m by appending m leaves to T, with t->leaf weight 1, each leaf loop 1. Set W=1+z. Partition matchings by whether t uses one of these m arcs. If it does, the corresponding leaf row is unmatched because its only edge was the occupied diagonal column. The remaining old matching omits row t, and if a column v was already removed it omits that column as well. The other m-1 leaves are isolated loop choices. Accounting for matching size gives

    R_(T_m)=W^m [R+m z C/W],
    M_v(T_m)=W^m [M_v+m D_v/W].                      (4)

The second identity has no z multiplying D_v: both deleted old indices leave a square of size f-1, and the added arc accounts for the rectangular maximum matching size. The m=0 formulas are immediate without negative exponents; W is a formal unit in the displayed expression.

Define

    X=z C/(W R),
    A_v=(D_v R-z C M_v)/(W R^2).

Then exact subtraction in the truncated ring yields

    F_v(m)-F_v(0)=m A_v/(1+m X).                      (5)

Here X has nonzero linear coefficient C(0) and A_v(0)=beta_v by (3). In K[z]/(z^(p-1)), the p-1 series m/(1+m X), m=1,...,p-1, are an F_p-linear invertible transform of 1,X,...,X^(p-2): their coefficient matrix in X is a Vandermonde times nonzero diagonal factors. Thus for each v, the span of (5) contains A_v X^k for every 0<=k<=p-2. These f(p-1) series are an F_p-basis of the full truncated ring: in degree k their leading coefficients beta_v C(0)^k form a K additive basis over F_p, and higher-degree terms are triangular. This also covers p=2, where only k=0 is needed.

Now take p-1 disjoint copies of each T_m, including m=0. For every fixed (v,m), selecting root arcs of weight 1 to v in 0,...,p-1 copies realizes any coefficient in F_p multiplying F_v(m); choices for distinct v in the same copies are independent by (1). In particular all linear combinations of (5) are attainable: combine the negative coefficients at m=0 modulo p. Equation (2) therefore realizes every principal unit in one fixed size

    1+(p-1) sum_(m=0)^(p-1)(f+m)=U.

The proof is constructive by Gaussian elimination over F_p, using exact matching polynomials of small components. The final matrix has no off-diagonal cycles and has only S entries.

## 3. Additively spanning alphabet: sink-star compression

Now suppose S contains an F_p-basis s_1,...,s_f. Use L=(p-1)f isolated looped vertices and, for each m=L,L+1,...,L+p-3 (no stars if p=2), one star consisting of a center with outgoing weight-1 arcs to m leaves and a loop at every vertex. Restrict root arcs to isolated vertices and star leaves; any group of at least L such vertices allows its aggregate arc weight to be any element of K: allocate p-1 slots for each s_i and choose 0 or s_i in each slot.

An isolated-vertex response is F_0=1/W. For a star with m leaves the polynomial is W^(m+1)+m z W^(m-1). Deleting a leaf column forces its row unmatched (it has no other outgoing edges), so its rectangular response is the ratio of the star with one leaf deleted to the original star. Direct division gives

    F_m = F_0 - z/[W^3(1+m z/W^2)].                 (6)

The p-2 star leaf groups have distinct m modulo p. With Y=z/W^2, which has linear coefficient 1, the p-2 functions 1/(1+mY) are a K-basis modulo z^(p-2) by Vandermonde. Hence the differences F_m-F_0 span the ideal z K[z]/(z^(p-1)), while F_0 has nonzero constant. All their K-linear combinations are attainable by the aggregate arc-weight choices. In p=2, F_0 alone suffices. Apply (2), obtaining all principal units in fixed size

    1+L+sum_(m=L)^(L+p-3)(m+1)
      =1+(p-1)L+(p-2)(p-1)/2=U_add.

For prime fields this uses only 0 and 1.

## 4. Nonunits and every size

For completeness the known D-dimensional constant gadget is as follows. Use the multiplicative basis tree with arcs reversed away from its root, h auxiliary vertices indexed 0,...,h-1 with all downward arcs of weight 1, and an extra terminal. Each auxiliary vertex j has 2^j directed paths to the terminal when it and every lower auxiliary vertex can go directly to the terminal. Express any nonzero c in the beta basis with coefficients in 0,...,p-1; add arcs from tree vertex i to the bit vertices of its coefficient. Add terminal-to-root arc of weight 1 and all loops except at the root. All nontrivial directed cycles use the return arc, and every cycle cover is exactly one weighted root-terminal path followed by the return and the other loops. The permanent is c, in dimension f+h+1=D. Its reverse rook polynomial R_C need not be constant, but has nonzero constant c.

For nonzero P, write P=c z^v V with V a principal unit, 0<=v<p. Choose a constant gadget C for c, v singleton zero blocks, and delta in 0,...,p-1 singleton ones so D+v+delta+U (or U_add) is congruent to n modulo p. Equation (2) realizes the principal unit V/[ (R_C/c) W^delta ] in the fixed U (or U_add) size. Block product is P, and its dimension is at most D+2(p-1)+U (or U_add). Append groups of p singleton ones; W^p=1 mod z^p. For P=0 use p singleton zero blocks and pad with ones. This proves every n at or above the claimed threshold. The prior affine-permanent support and simultaneous shift-coefficient support follow from per(B+tJ)=sum_(j<p) j! t^j r_j(B); no new probabilistic bound is claimed.

## 5. Evidence and limits

Independent exact finite-field matching-DP replay in [rook_one_row_agent35.py](../sims/rook_one_row_agent35.py) checks (3)-(5), full square added-row identities (1), and full F_p-rank of the difference basis for ten fields of characteristics 2,3,5,7 and extension degrees 1,2,3. 237 exact polynomial identities plus ten full-rank checks PASS. The replay uses power-basis chains, whereas the analytic argument covers all generating alphabets. The additive-span star variant is proved algebraically; the replay is for the general basis-tree variant, not an exhaustive construction census. No Lean formalization, independent review or external novelty certificate yet. This improves deterministic support, not the unresolved sharp exponential-rate question.
