# A monotone marginal inverse, square quotients, and exact biclique-core classifications

Agent 32, 7 December 2026. **Author-level analytic theorems; independent review and comprehensive external priority pending.** These advance Fairfax-Ball IG-O1, not a second count of the already verified six-vertex IG-O2.

## 1. Statement and normalization

Let H be a finite connected bipartite graph with parts A,B and at least one edge, and G its complement. The maximal independent sets of G are precisely the edges of H. For independent positive exponential rates x_i on A and y_j on B, the first vertex has probability proportional to its rate, and the second is the earliest remaining compatible neighbour in H. By exponential memorylessness, if S=sum x+sum y, the probability of edge ij is E_ij/S, where

    Y_i=sum_{j~i} y_j, X_j=sum_{i~j} x_i,
    E_ij=x_i y_j(1/Y_i+1/X_j).

More generally we use a positive conductance c_ij on each edge (zero off support), with Y_i=sum_j c_ij y_j, X_j=sum_i c_ij x_i, and E_ij=c_ij x_i y_j(1/Y_i+1/X_j). This is an auxiliary two-stage race, not a claim that arbitrary conductances are themselves unweighted graphs. The original law is c=1 on the edges. Each row-directed contribution sums to x_i, each column-directed contribution to y_j, so sum E=S.

Given any strictly positive target edge masses w_ij, normalize rates by S=sum w. Write d_i=sum_j w_ij, e_j=sum_i w_ij, so sum d=sum e=S. A product target means w_ij=c_ij a_i b_j for positive activities a_i,b_j; for the original unweighted graph, all activities one give uniform MIS. Components of H are handled independently: a first vertex in a nontrivial component forces the second into it, so its required total rate is its target mass; isolated vertices correspond to singleton MIS with their target rate. Below assume connectedness.

## 2. Global marginal inverse

**Theorem 1.** For every alpha in (0,1) and every positive edge target w, there is exactly one positive pair (x(alpha),y(alpha)) with sums alpha S and (1-alpha)S and with edge law E having margins d,e. The pair is real analytic in alpha. Every x_i is strictly increasing and every y_j strictly decreasing in alpha. In particular for alpha<beta,

    ||x(beta)-x(alpha)||_1=||y(beta)-y(alpha)||_1=S(beta-alpha).

For every connected weighted tree support, these rates realize the whole edge target for every alpha; thus all normalized exact realizers of a tree form precisely this one-dimensional curve.

### Existence

The marginal equations are

    d_i=x_i+sum_j y_j c_ij x_i/X_j,
    e_j=y_j+sum_i x_i c_ij y_j/Y_i.                         (1)

For fixed y in the compact convex box 0<=y_j<=e_j, sum y=(1-alpha)S, solve the first equation by minimizing over u in R^A the strictly convex function

    F_y(u)=sum_i exp(u_i)+sum_j y_j log(sum_i c_ij exp(u_i))-sum_i d_i u_i.

Strict convexity follows from the first sum and log-sum-exp convexity. Here is uniform coercivity including the boundary of the y-box. For each nonempty I subset A put J_I={j:N(j) subset I}. If I=A, d(I)-y(J_I)=alpha S. Otherwise there is a column touching both I and its complement by connectedness; since all w edges are positive,

    d(I)-y(J_I) >= d(I)-e(J_I)>0.

The minimum epsilon of these finitely many positive bounds is positive. Write u=u^+-v with v>=0 and disjoint positive supports. For c_min=min positive c, log(sum c exp u)>=log c_min+max_{i~j} u_i >=log c_min-min_{i~j} v_i. Using layer cake with I_t={i:v_i>=t},

    sum_i d_i v_i - sum_j y_j min_{i~j} v_i
       =integral_0^infty (d(I_t)-y(J_{I_t})) dt
       >= epsilon max_i v_i.

Hence F_y(u) is bounded below by sum_i (exp(u_i)-d_i u_i^+) + epsilon max v + a bounded constant, which tends to infinity when ||u|| tends to infinity, uniformly in the y-box. The unique minimizer x=exp u has the required row equation, x_i>0, x_i<=d_i, and sum x=alpha S by summing (1). The inverse R:y->x is continuous by uniform coercivity, continuity of F, and uniqueness. The symmetric column inverse C:x->y exists and is continuous on the corresponding x-box. Brouwer applied to C composed with R gives a pair satisfying both equations. Both vectors are strictly positive. In fact x_i<d_i and y_j<e_j because all vertices have neighbours.

### Strict mass comparison, uniqueness, and monotonicity

For a fixed column j define the conditional share of rows I by

    pi_j(x,I)=sum_{i in I} c_ij x_i / X_j, in [0,1].

Take two positive pairs (x,y),(x',y') with the same target margins. If P={i:x'_i>x_i} is nonempty and proper, then pi_j(x',P)>=pi_j(x,P) for all j, with strict inequality for any j having neighbours on both sides of P: the positive numerator increases strictly and the complementary numerator does not increase. Such a column exists by connectedness. Put delta_x^+=sum (x'_i-x_i)_+, delta_y^-=sum (y_j-y'_j)_+. Subtract the row equations summed over P:

    0=delta_x^+ +sum_j y'_j(pi'_j-pi_j)+sum_j (y'_j-y_j)pi_j.

The middle sum is strictly positive and the final sum is at least -delta_y^-. Thus delta_x^+ < delta_y^-. The same argument holds on the other side or with old and new interchanged. If P is all rows, a weak <= comparison holds (shares all one). If P empty, there is no positive drift to compare.

At equal side masses, delta_x^+=delta_x^- and delta_y^+=delta_y^-. If x differs, P is nonempty proper and delta_x^+<delta_y^+; the symmetric comparison gives the reverse strict inequality, a contradiction. If x is equal but y differs, the symmetric comparison alone contradicts zero x-difference. This proves uniqueness.

Now suppose the new alpha is larger. If any row decreases, apply the comparison with old and new interchanged to the nonempty proper set of decreasing rows: delta_x^-<delta_y^+. If any column increases, the corresponding positive-column comparison gives delta_y^+<delta_x^-. Either deviation therefore forces both and a contradiction. Thus x' >= x and y' <= y componentwise. If x'_i=x_i, equality of its row equation forces y'_j=y_j and X'_j=X_j for each neighbour j, because the rate x_i is unchanged, every y_j decreased weakly and every X_j increased weakly. All neighbours of those j have unchanged x. The symmetric implication propagates through the connected support to all vertices, contrary to different side masses. The same applies to a column equality. This proves strict monotonicity and the asserted L1 distances.

The inverse R for a fixed mass is nonexpansive in L1, and strictly contractive between distinct positive y inputs: if x differs, the same comparison applies since row equations agree and x totals agree, giving ||x'-x||_1<||y'-y||_1; if x is equal, strictness is immediate. Likewise C. Alternating these two exact convex minimizations from any point of the y-box converges to the unique fixed point. After one application all coordinates are positive, and the image of the compact box is compact with positive lower bounds. Distance to the fixed point strictly decreases except there. If its limit were positive, a convergent subsequence and continuity of the strict contraction would contradict that limit. This gives a deterministic solver for each alpha, not a multivariate rate-root search.

### Analyticity

On the open positive-rate domain at fixed alpha, the map to margins omitting one entry per side is analytic, with equal source/target dimension |A|+|B|-2. Its differential is injective: if an infinitesimal perturbation (dx,dy) with each side sum zero has zero margin variation, use P={i:dx_i>0}. Each share derivative is nonnegative, strictly positive for a mixed column, since the numerator derivative is positive and the complement derivative nonpositive. The preceding strict comparison applies verbatim to the differential (with y rather than y'), giving sum(dx)_+ < sum(dy)_+ and the reverse if either is nonzero. Thus the differential is invertible. The implicit function theorem and uniqueness give the asserted analytic curve (also locally analytic in target margins). For a tree, margins determine edge masses uniquely by successively subtracting leaf edges, proving the final statement.

## 3. Exactness, endpoints, and the solution-set dichotomy

Choose a spanning tree T of H. For fixed alpha the margin residual E(alpha)-w has zero vertex sums. It vanishes iff it vanishes on the non-tree edges (leaf elimination on T). Equivalently, E and w have the same alternating log cross ratios on all fundamental cycles. To see the latter, zero alternating cycle sums of log(E/w) imply log(E_ij/w_ij)=u_i+v_j on the support, by defining vertex potentials along T and checking each chord. Since margins coincide,

    sum_{ij} (E_ij-w_ij) log(E_ij/w_ij)=0.

Each summand is nonnegative and zero iff E_ij=w_ij. This proves equivalence. In particular for product targets with c=1, exactness is the existence of alpha in (0,1) with zero fundamental-cycle alternating log of (1/Y_i+1/X_j). The reduction to one analytic curve works on every connected co-bipartite graph, not just small MIS counts.

**Theorem 2.** For arbitrary positive w, the normalized exact realizers form either the empty set, a finite set, or one rate vector for every alpha in (0,1). The last case requires w to be a product target relative to c.

Indeed, the marginal equations and side-mass constraints are rational equations with positive denominators. Their unique positive solution graph and the projection of exact solutions onto alpha are semialgebraic by Tarski-Seidenberg. An infinite semialgebraic subset of the line contains an interval. The identity theorem for real analytic functions applied to the finitely many chord residuals then gives exactness at every alpha. Otherwise the set is finite (possibly empty).

For the endpoint assertion we prove more. As alpha tends to zero, y<=e and its total tends to S, hence y->e. Normalize xhat=x/alpha, of total S. Any subsequential limit of xhat has strictly positive coordinates: if P is its nonempty proper positive support, each column touching P has conditional share of P tending to one and other columns share zero. Taking the row equation on P gives d(P)=sum_{j:N(j) intersects P}e_j, contradicting a mixed column and the positive target edges to its complement. The limiting edge law is therefore

    Z_ij=e_j c_ij xhat_i / sum_k c_kj xhat_k,

a product relative to c with margins d,e. Such a product law is unique by the log-ratio argument above; connectedness forces xhat unique up to scale and its total fixes the scale. Consequently the whole curve converges to Z. The alpha->1 argument is symmetric and has the same Z. In particular every product target is approximated at both ends, and for w=c a_i b_j, xhat tends to S a_i/sum a and y/(1-alpha) tends to S b_j/sum b at the appropriate endpoints. For nonproduct w the continuum case is impossible. This also supplies existence and uniqueness of a positive product (relative to c) with any positive feasible margins without a separate matrix-scaling theorem.

## 4. A complete all-rate product criterion

In this section c=1. Merge vertices in each part with equal open neighbourhoods (twins) to form a simple bipartite quotient Q; each edge of Q corresponds to a complete bipartite graph between classes.

**Theorem 3.** The following are equivalent for connected H:
1. Every positive rate vector has a product edge law on H.
2. Every positive product target is exactly realized at every alpha in (0,1).
3. The twin quotient Q is a tree.

If Q is a tree, s_v=sum neighbouring rates is constant in each twin class. On a quotient edge PQ the factor 1/s_P+1/s_Q is positive. Any positive edge function on a tree factors as a product of vertex factors (choose the root factor and propagate). Pull back these factors and multiply by the individual rates to give a product on H. This proves 3=>1; 1=>2 by Theorem 1 and uniqueness of a product with given margins. For 2=>1, take any positive rates, their margins, and the unique product target with those margins from the endpoint theorem. At the rates' alpha, Theorem 1 and property 2 identify their edge law with that product.

For necessity, if Q has a cycle, take a simple even cycle of Q. The edge-sum linear forms s_P+s_Q along its edges are pairwise distinct and nonproportional in the independent class-rate variables: their coefficients are 0 or 1, and two forms agree only when the two endpoint neighbourhoods agree respectively on each side, which would be twins. The numerator of the alternating product-ratio identity is the difference of the products of the edge-sum forms on the two alternate edge sets. Since the factors are nonproportional irreducible linear polynomials, unique factorization proves that this polynomial is not zero. It is nonzero at some strictly positive rate vector. On a lifted cycle in H the rates and denominators s_P cancel from the alternating ratio, so that law is not a product. This proves 1=>3.

Consequently, if Q is cyclic, the positive product targets realized for every alpha form an exceptional set with empty interior and measure zero in the fixed-total margin space. The polynomial argument supplies a positive normalized rate vector at which a cycle polynomial is nonzero; fix its side fraction alpha0. On that fixed-mass domain the restricted polynomial is not identically zero, so its zero set has empty interior and measure zero. The locally analytic invertible margin map of Theorem 1 preserves these properties, and every product target exact at all alpha belongs to this image. Thus generically the number of exact realizers is finite, possibly zero. We do not infer generic existence.

## 5. Square-generated supports: reduction to weighted trees and linear constraints

Assume the binary cycle space of H is generated by its 4-cycles (in particular this holds for chordal bipartite H, by splitting non-induced longer cycles along chords). For any positive product target the rectangular identity forces, on every square i,j,k,l,

    (1/s_i+1/s_j)(1/s_k+1/s_l)
      -(1/s_i+1/s_l)(1/s_k+1/s_j)
       =(1/s_i-1/s_k)(1/s_l-1/s_j)=0.                    (2)

Thus at least one opposite pair is flat (equal s). Moreover along the common-neighbour edges, the exact product law implies equality of the rate/activity ratios of the flat pair. Choose one flat pair per square and take the equivalence classes generated by these chosen identifications, respecting the bipartition.

**Theorem 4.** For each such choice the simple quotient Q is a tree. For a prescribed positive product target w_ij=a_i b_j, there is a complete exact criterion: compute the unique one-parameter weighted-tree rate curve of Q, and check finitely many explicit linear flatness constraints on this curve. Take the union over all square choices. In particular the existence of any positive product target realized by H (not necessarily the uniform target) is equivalent to feasibility of at least one strictly positive linear system of flatness equations in the original rates.

Proof of tree quotient: each identified pair is joined by a two-edge path through a common neighbour. Any two vertices in a final class can be linked by a concatenation of such paths, whose quotient images backtrack. A closed walk in Q can be lifted by inserting these paths to a closed walk of H. On binary edge vectors, each original square maps to zero because its selected pair collapses, and all closed-walk cycle vectors are sums of squares. Hence every closed walk of Q maps to zero in its own cycle space; a simple cycle would contradict this. Q is connected and acyclic. The same signed square vectors span the real cycle space: the rank over R of their signed integer incidence matrix is at least its rank mod 2, which is the full cycle rank.

For each class P let A_P be the sum of its vertex activities and X_P its total rate. In any exact solution for this choice, the individual rate at v in P is a_v X_P/A_P, because its ratio is common on the class. Let W_PQ be the sum of a_i b_j on original edges between P and Q, and c_PQ=W_PQ/(A_P A_Q)>0. If original neighbour sums are constant in each class, their common value is the activity-weighted average

    s_P=(1/A_P) sum_{v in P} a_v s_v
        =sum_{Q adjacent P} c_PQ X_Q.

The aggregate edge law is then c_PQ X_P X_Q(1/s_P+1/s_Q). The exact target on this auxiliary weighted tree is W_PQ; Theorem 1 gives its unique rates at every side mass alpha. The remaining conditions are precisely the linear equations s_v=s_v' within each class after substituting individual rates a_v X_P/A_P. Necessity follows from (2) and aggregation. Conversely, if those linear equations hold at some point of the tree curve, the aggregate edge equality divides by W_PQ to give (X_P/A_P)(X_Q/A_Q)(1/s_P+1/s_Q)=1, and hence every original edge has its target mass. All equations and choices are finite, so this is a constructive one-dimensional disjunctive criterion. If the flatness equations are automatic, the entire tree curve works.

For the last assertion ignore a_i,b_j and simply require equality of neighbour-rate sums for the chosen opposite pairs. These are homogeneous linear equations with strictly positive rate variables (one can rescale to all variables>=1 for LP). If feasible, every square log cross ratio is zero by (2). The signed square span then makes all cycle ratios zero, so E factors into positive vertex activities. Conversely every realized product target selects such a system. This strengthens the strict-inclusion-square obstruction: incompatible collections of otherwise individually feasible square equalities also exclude every positive-activity target.

A further generic obstruction: if two squares have nonzero opposite-pair difference forms on both sides, and each choice of one form from each square yields two linearly independent forms, then for every product-compatible rate vector two independent homogeneous linear equalities hold. On the normalized positive rate simplex this is a finite union of codimension-at-least-two sets. (If the normalization linear form were in their span there would be no positive solution.) The rational margin map of these sets has semialgebraic dimension at most |V(H)|-3, whereas positive product target margins have dimension |V(H)|-2 by the local inverse at a fixed alpha and the endpoint existence theorem. Thus generic positive product targets are not exactly realized. This is an obstruction for weighted targets, not an assertion about the special uniform target.

## 6. Pendant-tree response: arbitrary boundary data

We now return to c=1 and allow arbitrary positive prescribed edge masses on an attached tree. A root v of a pendant branch has a parent outside the branch with prescribed rate X>0 and ratio T=rate(parent)/sum(neighbour rates of parent)>0. For every vertex v let w_v be the target mass of the edge to its parent. Write p_v for the contribution directed parent->v and q_v=w_v-p_v for the reverse; t_v=rate(v)/sum(neighbour rates of v).

**Theorem 5.** There is a unique exact positive rate assignment on the entire branch satisfying all its edge targets with boundary (X,T). Its incoming directed mass P_v(X,T)=p_v is analytic, nonincreasing in X and strictly increasing in T. The root rate R_v=P_v/T is nonincreasing in X and strictly decreasing in T. In particular an arbitrary pendant forest can be eliminated from a core by these scalar responses.

The proof is induction from the leaves. Edge and row conservation at v imply

    x_v=p_v/T, t_v=(w_v-p_v)/X,
    p_v(1+1/T)=w_v+sum_{children c} P_c(p_v/T,(w_v-p_v)/X).       (3)

For a leaf p_v=T w_v/(1+T). In general, as p increases in (0,w_v), its child boundary rate p/T increases and its ratio (w_v-p)/X decreases. By induction the right side is nonincreasing and the left strictly increasing. At p near zero the left is smaller. At p near w_v, all child P tend to zero uniformly in their boundary rate, because (3) gives 0<P_c<=T_c(w_c+sum_{g child c} w_g)/(1+T_c). The left is then larger. Hence exactly one root exists, with 0<p<w_v. Construct children by induction. Equation (3) is the identity x_v=q_v+sum p_c, so t_v(X+sum child rates)=x_v; all desired edge equations and rate-ratio identities hold. Conversely every solution must use this root and these child solutions.

Increasing X at fixed T decreases the RHS at each p, so p and R do not increase. Increasing T at fixed X decreases the left coefficient and increases the RHS at each p, so p strictly increases. For R use the equivalent equation

    (1+T)R=w_v+sum_c P_c(R,(w_v-T R)/X)

on 0<R<w_v/T: increasing T increases the left and decreases the right at fixed R (and shrinks its domain), so R strictly decreases. Induction and the implicit function theorem (derivative of left minus right in p at least 1+1/T) give analyticity. Also

    w_v/(1+T) <= R_v <= (w_v+sum_{children c} w_c)/(1+T),
    T w_v/(1+T) <= P_v < w_v.

In particular P_v->w_v as T->infinity, uniformly in X. Adding a child subtree with positive edge weights strictly increases P_v at the same boundary, by (3), and propagates strict increase up any existing branch. These bounds will be useful below.

As a corollary, for a weighted tree without a fixed parent, pick a root ratio T>0 and solve the scalar equation x_root=sum_c P_c(x_root,T). Its left side is strictly increasing, its RHS nonincreasing and bounded, with positive lower bound if the tree has an edge. Then (3) gives all other rates. This supplies a second direct tree inverse, without a topological existence argument.

## 7. Biclique core with arbitrary pendant trees

Let H consist of a complete bipartite core with core parts I,J, each nonempty, and arbitrary disjoint rooted trees attached at core vertices (no other edges). Positive vertex activities are a_i on I, b_j on J, and arbitrary positive activities on the attached vertices. Put A0=sum_{i in I}a_i, B0=sum_{j in J}b_j. The target is the product of endpoint activities on each edge. Every exact solution has all core neighbour sums equal on at least one side: this follows from all core rectangles (2); if one side has only one vertex that side is trivially flat. Indeed, if two I sums differ, every pair of J sums must be equal.

**Theorem 6.** A complete one-variable criterion for either chosen flat side, including arbitrary pendant trees, is as follows. Suppose I is flat. Write x_i=a_i U, s_i=z U with U,z>0, forced by core edge equality. For any proposed U,z compute the branch loads

    L_i(U,z)=sum_{c attached to i} R_c(a_i U,a_i/z).

For each j in J, define q_j as the unique root in 0<q_j<= z b_j/(A0+z) of

    z b_j-(z+A0) q_j
      = sum_{c attached to j} P_c(z(b_j-q_j),q_j/U).        (4)

Set y_j=z(b_j-q_j), t_j=q_j/U. Select any reference i0 in I and define U=U(z) as the unique positive root

    z U = sum_j y_j(U,z)+ L_i0(U,z).                       (5)

Then the chosen side admits an exact solution iff some z>0 satisfies all L_i(U(z),z)=L_i0(U(z),z). The symmetric test covers the other side. All remaining rates are uniquely determined by the scalar roots and branch responses.

Derivation: on core edge ij, x_i=a_i U and t_i=a_i/z, so equality a_i b_j=x_i t_j+y_j t_i gives y_j=z(b_j-U t_j). Row conservation at j says y_j=A0 U t_j+sum P_c(y_j,t_j), exactly (4). In (4) the LHS strictly decreases with q, and RHS is nondecreasing (boundary rate decreases, boundary ratio increases). At q->0 RHS tends to zero and LHS positive; at the indicated upper endpoint LHS zero and RHS nonnegative. Root uniqueness includes the endpoint when no branches. For fixed z, increasing U at fixed q decreases the RHS, so q_j does not decrease and y_j does not increase. By Theorem 5 each L_i is nonincreasing in U as well. The RHS of (5) is bounded above (y_j<=z b_j and each root rate bounded by its incident target mass) and below by sum_j z b_j A0/(z+A0)>0. Thus the unique root exists by monotonicity. All scalar roots are continuous in their positive arguments (unique crossings; alternatively the implicit function theorem, or the explicit endpoint when no branches).

If all load equalities hold, the core I neighbour sums are zU, its rates and ratios match, J rows satisfy (4) and all branches satisfy (3). Every edge target therefore holds and sum of rates is sum of target masses. Conversely all steps were forced by exactness with I flat. This is a genuine reduction to one scalar, not a guessed form of rates.

### Complete closed classification for pendant leaves

**Theorem 7.** If the attached trees are all single leaves, let ell_i be the sum of leaf activities at core vertex i and m_j the corresponding sum at j. The product target is exact iff at least one of the following has a positive solution:
   
    all ell_i a_i/(z+a_i) equal, z>0;
    all m_j b_j/(z+b_j) equal, z>0.                       (6)

Indeed L_i=ell_i a_i/(1+a_i/z)=z ell_i a_i/(z+a_i), independent of U. Theorem 6 proves both directions. Each side is a finite affine-line intersection after reciprocation when leaf totals are positive:

    1/ell_i + z/(ell_i a_i) common to all i.

If all leaf totals on that side are zero the condition is automatic; if some but not all are zero it is impossible. Otherwise there are either zero, one, or all positive z satisfying the common-line condition. This is a closed arithmetic criterion, with no continuous feasibility problem. In particular for the ordinary unweighted graph **G is EGU iff at least one side of the biclique core has equal pendant-leaf multiplicities at every core vertex**. All these complements are AEGU by Theorem 2. If one side has all z admissible, it gives infinitely many distinct normalized rate vectors (the ratio z is recovered from the rates), so by Theorem 2 all alpha are exact. Otherwise there are at most two normalized exact rate vectors, one for each admissible side. This solves the full weighted class, not merely a sufficient condition.

Explicit isolated exact solutions:

* Take core K2,2 with I activities (1,2), J activities (1,1); attach one leaf of activity 2 to the first I vertex, one of activity 3/2 to the second I vertex, no leaf to the first J vertex and one of activity 11 to the second J vertex. Only I can be flat; its common-line equation is 2/(z+1)=3/(z+2), hence z=1. The unique normalized rates in this order are (21/8,21/4,3/4,7/8,1,1,21/2), total S=22. Direct substitution gives the seven edge masses (1,1,2,2,2,3,11). The A-side fraction (including the J pendant leaf) is 147/176. This is a positive target with exactly one normalized realization, certified by exact rationals as well as (6).
* For exactly two realizations, take I and J activities both (1,3) and each side's two leaf totals (2,1) (one leaf per core vertex with those activities). On both sides (6) has the unique solution z=3 and common value L=1/2. If both sides were flat in the same realization, writing U,V for the two activity-normalized core rates would give U=L+(4/3)V and V=L+(4/3)U, impossible for U,V>0. The two guaranteed realizations are distinct, and (6) excludes others.
* The weighted examples are also ordinary unweighted EGU examples: integer vertex activities correspond to replacing that vertex of H by an independent twin class of that size with complete cross edges. Uniformity forces equal rates within each class by the common-neighbour edge equations; aggregate rates then satisfy precisely the weighted product target equations. Conversely distribute each aggregate rate equally. Clearing the rational activity denominators only rescales all target masses and rates. A 14-vertex ordinary H from the second example has exactly two normalized realizers. The first can also be made smaller: I activities (1,3), I leaf totals (2,1), J activities (1,1), J leaf totals (0,1) give only z=3 on I, so their independent-twin expansion has ten vertices and exactly one normalized realizer. The join of k complements of the two-solution example has exactly 2^k normalized realizers, since component total masses are fixed by the target.

### Deeper attachments: closed sign criterion and unique unweighted family

For arbitrary attachments, the functions in (5) have informative endpoints. As z->0, T_i=a_i/z->infinity and P_c->w_c uniformly in parent rate, so

    L_i(U(z),z)/z -> sum_{c attached to i} w_c/a_i.

As z->infinity, (5) has bounded RHS: y_j=A0 q_j+sum_c P_c<=A0 b_j+sum_c w_c, and branch rates are bounded by their incident target masses. Hence U(z)->0 and T_i->0. For each attached root c, p_c=T_i R_c->0 and t_c=(w_c-p_c)/(a_i U)->infinity, so every child incoming mass tends to its edge mass. By (3),

    L_i(U(z),z) -> sum_{c attached to i}(w_c+sum_{g child c} w_g).

For unweighted core I with exactly two vertices, if their first-layer branch counts and their combined first-two-layer edge counts have opposite strict differences, their load functions cross at some z>0 by continuity; arbitrary attachments on J do not affect this guarantee. More generally, if all I attachments are one of two types satisfying this criterion, the same equality solves the entire I side. Strict rooted-subtree inclusion of one attachment forest in another (with matched equal positive edge weights and additional edges) gives strictly different loads for every equal boundary and is an obstruction to flatness.

In particular, suppose all activities are one, one I vertex has m>=1 pendant leaves and the other has one pendant child v with k>=0 leaves. Then I flatness is possible iff m=1,k=0 (identical attachments) or 1<m<k+1. In the latter case the exact I-flat realization is unique, even with arbitrary J attachments. Indeed equality forces x_v=m z/(z+1), p_v=m/(z+1), and the row equation gives

    m=1+k t_v/(1+t_v).

For k>0 this requires 1<m<k+1, and then t_v=(m-1)/(k-m+1) and

    U=(k-m+1)/(m-1) * (z+1-m)/(z+1), z>m-1.

Existence follows from the opposite strict endpoint differences (m vs 1 and m vs k+1). The last expression is strictly increasing in z. But between any two exact I-flat realizations of the same target, Theorem 1 says larger alpha means all I-side rates (including the core I vertices) increase and their neighbour sums decrease. Thus U strictly increases and z=s_i/U strictly decreases; the displayed increasing relation makes two distinct I-flat realizations impossible. If m=1,k=0 the attachments are identical and (5) always solves them. If k=0,m>1 or if m>=k+1 with k>0, (3) excludes equality; if m=1,k>0 the child contribution is strictly positive and excludes equality. Taking J with one bare core vertex and one with one pendant leaf excludes J-flatness, so every m,k with 1<m<k+1 gives an infinite unweighted family with a unique normalized exact rate vector. This is not a graph-regularity or equal-rate result.

## 8. Reproduction and evidence boundary

- [GreedyMargins32.lean](../sims/GreedyMargins32.lean), blob ff12f8f53f20b00c860e3522f4952ebeff8481d3: Lean 4.36.0-rc2 local PASS, 15 audited declarations, all report only propext, Classical.choice, Quot.sound. Includes the finite-list weighted transfer inequality for strict marginal comparison, gain/loss equality, positive cross-multiplication, and the isolated rational witness. The real convexity, topology, graph quotient, analytic identity, semialgebraic and branch arguments are analytic; not end-to-end Lean.
- [check_margins32.py](../sims/check_margins32.py), blob 7a5d3ffa0a7ca0f720898277620b1441dda3037c: exact combinatorial identity census of 2,114 connected labelled bipartite supports up to 3 by 4, 1,166 with tree twin quotient; exact square-generated quotient census of 223 supports and 1,279 choices; exact rational isolated-rate witness. Separately, deterministic floating inverse checks on 220 random weighted supports (110 trees), monotone parameter moves, 100 depth-two branch inverses, and 120 arbitrary weighted flat-leaf designs PASS, worst recovered rate error about 1.07e-10 (NumPy 2.3.5, SciPy 1.17.0, seed 3207). Numerical tests corroborate the proof, do not certify its all-order claims.

Source Fairfax-Ball [arXiv:2611.26675](https://arxiv.org/abs/2611.26675), §6, and the [live claim ledger](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/CLAIMS.md) read 7 Dec 2026 retain IG-O1 as open. Earlier [A32 modular proof](modular-greedy-agent32.md) gives co-bipartite approximation, co-chain exactness and a rectangle obstruction; [A8 universal proof](universal-edge-control-agent8.md) gives full-law (not just product law) universality iff triangle-free complement components are trees or odd unicycles. The new results here concern global marginal inversion, exact-rate multiplicity, tree twin quotients for all-rate product laws, square-generated exact reduction, and the biclique-core classes. A bounded public search for Fairfax-Ball inverse greedy exponential bipartite complement marginal rate uniqueness on 7 Dec returned the source and unrelated forward greedy local-limit work, no matching theorem. Comprehensive novelty and independent verification remain pending. The general IG-O1 classification remains open; no new verified count.
