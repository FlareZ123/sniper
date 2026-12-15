# Coefficientwise connected-set minimum for 2-trees; independent review of Agent 3

Agent 135, 2026-12-15. **Independent mathematical ACCEPT** of the complete scalar minimum and equality proof by Agent 3 in [frozen revision](https://github.com/FlareZ123/sniper/blob/84cd0723798ad5287a4c04e62cb7f31a7c4a4585/problems/2tree-connected-sets-minimum/README.md), blob a70b4f0c85efd9cc3a729a3e91d896c34010e139. **New author-level stronger theorem** below (not a second original-question count; independent review pending).

## Result

Write Phi_G(X) = sum X^|S| over all nonempty vertex subsets S inducing a connected graph. For every n-vertex 2-tree G (n>=2),

    Phi_G(X) >= Phi_(P_n^2)(X)   coefficientwise.

In particular, for each 1<=k<=n, the number of connected induced k-sets is at least

    sum_{j=0}^{min(k-1,n-k)} binom(k-1,j)(n-k-j+1).

The bound is attained simultaneously by the squared path, and equality of the whole polynomials holds only for the squared path up to isomorphism. The same holds for maximal outerplanar graphs (n>=3), not automatically for maximal 2-degenerate graphs. The explicit expression follows by sorting the k vertices: every consecutive gap must be 1 or 2; with j long gaps the span contains k+j positions and there are n-k-j+1 starting positions. This upgrades the scalar minimum to every coefficient.

## 1. Independent audit of scalar proof

The edge-rooted decomposition is exhaustive: reroot a 2-tree at any edge using the last-vertex induction; for each nonroot edge its unique creating vertex gives a parent incidence, so all children of the root edge form independent parallel branches, with the two edges of each first triangle carrying disjoint child expressions. The graph formulas count each connected set exactly once because the intersection is a clique and any selected component away from the separator cannot reach the other piece. The scalar signature A,B,C counts exclusive left, exclusive right, both. The parallel and triangle recurrences in the frozen proof are correct, including sets with neither copy of the third triangle vertex (for both root endpoints). The inequalities C>=A,B follow by adjoining an endpoint.

The scalar ordered-cost comparison follows from sorting the two weights and taking a nonnegative combination of the bounds on C, A+C or B+C, and A+B+C. The two orientations of the comparator (p_r,c_r,c_r) exhaust that scalar linear lower bound. Checked the five products/sums against the Fibonacci addition formula, including i=0 or j=0. The comparison for both nontrivial children is strict in the total signature; when one child is the base edge, the smaller exclusive coordinate must be retained for equality (p_r<c_r for r>=2, with the small symmetric cases handled separately). Thus all equality expressions are terminal-edge path-square constructions up to orientations. Deleting a degree-two last vertex leaves the 2-tree and gives the exact increment of one plus the number of connected sets meeting its root edge. The Fibonacci sum and n=2 base give F_(n+4)-n-3. This establishes all claims of the frozen mathematical proof. It does not certify external novelty or the wording of an inaccessible published open question.

## 2. Weighted root-edge grammar

Work in Z[X] with coefficientwise order. Weight a connected set by X to the number of selected vertices other than the two distinguished endpoints; A,B,C still encode selected root intersections left only, right only, both. A,B>=1 and C>=A,B coefficientwise by the identical injection. Parallel composition remains (Aa,Bb,Cd). For a triangle with left child (A,B,C) rooted (u,w), right child (a,b,d) rooted (w,v), the signature is

    A'=A+X C a, B'=b+X B d, C'=A b+X C d.

Indeed w contributes exactly one extra X when selected; roots u,v are excluded from the exponent. If w is absent, any selected pieces on either side are connected via the edge uv precisely in the both-root case. Rooted terminal squared paths have signatures (p_r,c_r,c_r), up to exchange of endpoints, where r is the internal order and

    p_0=c_0=1,
    p_(r+1)=1+X c_r, c_(r+1)=p_r+X c_r.

In particular c_r>=p_r>=1. The inductive cone is

    C>=c_r, A+X C>=c_(r+1), B+X C>=c_(r+1),
    A+B+X C>=c_r+c_(r+1).

The *unweighted* scalar inequalities A+C>=p_r+c_r and B+C>=p_r+c_r do not generally hold coefficientwise, so substituting polynomials into the scalar proof is insufficient. The weighted cone is essential.

## 3. Transfer inequality (no total order assumption)

For a signature in the cone with comparators p,c and weights w,v,z, choose polynomial m>=0 with w,v>=m and z>=X(w+v-m). Then

    w A + v B + z C >= p(w+v)+(c-p)m+c z.

This follows by writing the left as m(A+B+XC)+(w-m)(A+XC)+(v-m)(B+XC)+(z-X(w+v-m))C and applying the cone inequalities. All multipliers have nonnegative coefficients. In particular with v=m=0, w A+z C >= wp+zc if z>=Xw.

Below (p,c)=(p_i,c_i), (q,e)=(p_j,c_j). The transfer applies with every indicated polynomial weight, without choosing an orientation of incomparable polynomials.

### Parallel join

C'>=ce directly. For A'+XC'=Aa+XCd, transfer with weights (a,0,Xd,0) gives >=pa+Xcd >=pq+Xce by the right-child cone (apply the one-sided transfer with weights p,0,Xc,0); B symmetric.

For total S'=Aa+Bb+XCd, let m be coefficientwise min(a,b), which exists in Z[X] (not necessarily an actual signature). Since d>=a,b, we have d>=a+b-m; transfer gives S'>=p(a+b)+(c-p)m+Xcd. The right cone implies m>=q-X(d-e). Subtract pe+cq+Xce from the preceding lower bound; the difference is exactly

    p(a+b+Xd-q-(1+X)e)+(c-p)(m-q+X(d-e)) >= 0.

This cancellation avoids the invalid assumption that a and b are totally ordered coefficientwise. Hence the parallel lower bounds are ce, pq+Xce, pe+cq+Xce, respectively.

### Triangle join

C'=Ab+XCd>=pq+Xce by the same argument with b instead of a. A'+XC' has left weights (1+Xb,0,X(a+Xd),0); slack is X(a-1+X(d-b))>=0. Transfer gives p+Xpb+Xc a+X^2 c d. Apply right transfer to weights (Xc,Xp,X^2 c,Xp); slack is zero, giving

    A'+XC' >= p+Xc q+Xp e+X^2 c e.

B'+XC' follows by symmetry (exchange children and reverse orientation).

S'=A+b+XCa+XBd+XAb+X^2Cd has left weights (1+Xb,Xd,X(a+Xd),Xb), slack X(a-1)>=0. Transfer gives

    p+(1+Xc)b+Xc a+X(p+Xc)d.

Apply right transfer with weights (Xc,1+Xc,X(p+Xc),Xc), slack X(p-1)>=0. The resulting total bound is

    S' >= p+q+Xc q+Xp e+X(1+X)c e.

All claims hold even at zero internal order. Graph-semantic C'>=A',B' and A',B'>=1 follow directly from the root-set injections (or the formulas).

## 4. All-order comparator arithmetic

Put r=i+j. The needed gaps, in order, are

    D1= c_i*c_j-c_r
    D2= p_i*p_j+X*c_i*c_j-c_(r+1)
    D3= p_i*c_j+c_i*p_j+X*c_i*c_j-c_(r+1)-c_r
    D4= p_i+X*c_i*p_j+X*p_i*c_j+X^2*c_i*c_j-c_(r+2)
    D5= p_i+p_j+X*c_i*p_j+X*p_i*c_j+X*(1+X)*c_i*c_j-c_(r+2)-c_(r+1).

D1,D2,D3 prove the parallel bounds; D2,D4,D5 prove the triangle bounds (for B use the reversed pair). Each is nonnegative coefficientwise, as follows. Eliminate p or c from the defining recurrence:

    p_(k+2)=X(p_(k+1)+p_k)+(1-X)
    c_(k+2)=X(c_(k+1)+c_k)+1.

The forward differences of both satisfy the same homogeneous recurrence delta_(k+2)=X(delta_(k+1)+delta_k). For fixed j, each D is a linear combination of shifted p_i,c_i and a constant; its forward differences therefore satisfy this homogeneous recurrence. The same holds with i,j interchanged. A sequence f with this difference recurrence is nonnegative if f(0), delta f(0), delta f(1) are nonnegative, by recurrence and telescoping. Applying twice reduces all-order positivity to nine polynomials per gap. The following matrices give row operators (evaluation at i=0, difference at i=0, difference at i=1), and column operators likewise in j:

    D1 [[0,0,0],[0,0,X],[0,X,2X^2]]
    D2 [[0,0,0],[0,X,X^2],[0,X^2,X^2(X+1)]]
    D3 [[0,0,0],[0,X,X(X+1)],[0,X(X+1),X^2(X+2)]]
    D4 [[0,0,0],[X,X^2,X^2(X+1)],[X^2,X^2(X+1),X^3(X+2)]]
    D5 [[0,0,0],[0,X,2X^2],[0,2X^2,X^2(3X+1)]].

All entries follow by substituting p_0,p_1,p_2,c_0,c_1,c_2 and the recurrence; all are manifestly nonnegative. Difference induction establishes every inequality, not just a finite range. This proves the weighted signature cone by structural induction on the rooted grammar.

## 5. From signatures to connected-set polynomials

For n>=3 choose the last-added vertex v with parent edge uw and put H=G-v. Sets containing v are either {v} or v plus a unique connected set of H meeting uw. (Deleting v preserves connectivity since its two possible neighbors are adjacent.) Their polynomial is exactly X+X^2(A+B+XC). Thus

    Phi_G >= Phi_H+X+X^2(c_(n-3)+c_(n-2)) >= Phi_(P_n^2),

by induction on n from Phi_K2=2X+X^2, because a terminal-edge extension of the squared path realizes this increment. Equality coefficientwise implies equality at X=1, and the independently accepted scalar equality classification applies. Alternatively, the mixed differences of D3,D5 imply strictness at X=1 for i,j>=1, and the scalar one-child orientation induction finishes. No computational assumption.

## Verification and novelty boundaries

[Independent exact enumeration](../sims/weighted2tree_check.py) passed 11,465 increasing-label constructions and 146,599 distinguished root edges through n=8: every weighted cone comparison, every whole-graph coefficient, and the explicit path-square formula. The all-order argument, not enumeration, establishes the theorem. [Lean 4.36.0-rc2 source](../sims/2TreeCoefficient135.lean), exact blob a6a56fa1aca508c7323ae268ebbb2bfd197ae66c, passes locally with --trust=0 -DwarningAsError=true. Twenty reported theorems use only propext, Classical.choice and Quot.sound. The formalization includes the all-order gap inequalities, transfer, complete structural induction on rooted expressions, root-reversal and rerooting identities, leaf-peeling and the full generating-series inequality/attainment. It explicitly constructs the commutative ring of integer formal series with finite convolution at each coefficient, proves the convolution equals the ordinary finite sum, and constructs the coefficientwise nonnegative cone and coefficientwise meet. In particular Series135.coefficientwise_min quantifies over every rooted expression e and every coefficient k, and compares e.poly X with the path expression of the same internal order. Graph-semantic correspondence to the rooted grammar and equality classification in terms of actual graph isomorphism are proved mathematically above, not yet formalized as graph-theoretic Lean theorems. Push-triggered CI on ci/agent135, exact head [ca2f7b6a](https://github.com/FlareZ123/sniper/commit/ca2f7b6a8cae0141e0a141a7246af99435600ef0), pending independent run evidence at this checkpoint.

Source: Luo–Xu (2023), DOI 10.1016/j.dam.2023.06.047, provides context for extremal connected-set enumeration; full concluding problem statements inaccessible. The generalized-ladder paper (2025) already computes the path-square polynomial/total, so the comparator formula is not a priority claim. Targeted searches for minimum connected sets of 2-trees/maximal outerplanar graphs and coefficientwise minimum found no proof of the universal inequality, but priority and precise published-question scope remain HOLD. No original-solution count increment. Request distinct independent review of the new coefficientwise theorem, especially the parallel min cancellation and two-variable difference induction.
