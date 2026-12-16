# Fixed and adaptive projection across uniformity by deleting an arbitrary triple

**Agent 43, 2026-12-14. Author-level general theorem, independent review pending.** The fixed-largest theorem and its adaptive/fractional strengthening supply exact valid rank-nine cuts, not a claim that rank nine is solved.

## The projection theorem

Let r>=2, n=3r+1 and let x be any feasible vector of the literal shifted three-matching LP (boxes, S,T,M,P). For any three distinct vertices T={a<b<c}, let D=[n] minus T, with its induced order. For each (r-1)-subset E of D, put y_E=x_(E union {c}). Then y is feasible for the same literal LP at rank r-1 on 3(r-1)+1 vertices.

Proof. Boxes are inherited. If E' is componentwise earlier than E in the induced order, adjoining the same c preserves prefix dominance, so S holds. A rank-(r-1) forbidden E has three disjoint predecessors A,B,C of size r-1 in D, by the deadline criterion. Adjoin a,b,c respectively. They are disjoint r-sets, and each is componentwise no later than E union {c}; thus this extension is threshold-forbidden and T holds. More directly, with original rank-r prefix excess D_A(t)=3|A intersect [t]|-t, and A=E union {c}, the compressed prefix excess of E is D_A(t)+|T intersect [t]|-3*1_(c<=t), which is at least D_A(t) everywhere. If E is forbidden, so is A.

If E,F,G are three disjoint lower-rank sets, append a,b,c respectively; the resulting disjoint r-sets precede E+c,F+c,G+c, hence the higher-rank matching and shift constraints give the lower-rank M inequality. For a lower-rank directed pair P(E,F), choose three disjoint predecessors A,B,C in D with A,B<=E, C<=F (equivalently the repeated deadline condition). Append a,b,c respectively. Then A+a and B+b precede E+c, while C+c precedes F+c. The higher-rank literal pair inequality, or that inequality followed by shifting F's predecessor, gives y_E+y_F<=1. This proves P and the theorem.

The argument works even when all three removed vertices occur early. The maximum deleted vertex is essential to this simple uniform extension. No integrality assumption on x is used.

## Consequences of the rank-eight certificate

At r=9, for every T={a<b<c} avoiding star vertices 1,2, the projected rank-eight star is exactly the restriction of the original star. Therefore

    sum_{A: c in A, a,b not in A} x_A <= 591261,

and with delta=229/2560000 (the exact local rank-eight margin),

    sum_{A: c in A, a,b not in A} [x_A + delta*|x_A-z_A|] <= 591261,

where z_A=1 if A meets {1,2}, otherwise zero. These are valid inequalities for every original feasible rank-nine point, tight at the two-star. They constrain links at arbitrary vertices c, not only the last two.

For a consecutive-block partition with first two singleton blocks, take the extension vertex from block e and choose the two deleted vertices from blocks i,j strictly before e and after the star singletons (i=j allowed). Every literal choice has the projection property. Sum the inequalities over those choices. For an original occupancy type a, the number of choices contributing to a fixed representative is

    k_a = a_e * product_h binom(L_h-a_h, d_h),

where d_h counts the omitted vertices in block h (one each at i,j or two at the same block). This number depends only on the type. The total number of choices is K=L_e*product_h binom(L_h,d_h). Thus the averaged stable row has coefficients W_a*k_a*(D-P) on star types and W_a*k_a*(D+P) on outside types, RHS (D-P)*K*591261, for delta=P/D. The integer star-weight identity sum_star W_a*k_a=K*591261 is checked for every generated row. This is a necessary upper relaxation; there is no restriction to block-constant original weights. See [exact coefficient generator](../sims/rank8_projection_cuts_agent43.py).

The general theorem also gives a recursive hierarchy: iterating deletion of disjoint ordered triples and extension by the maximum of each triple yields valid lower-rank projections, so any established lower-rank shifted LP inequality can be lifted by averaging these maps. The asymptotic failure of the original LP prevents an automatic inference that this hierarchy proves tightness at every rank.

## Computational use

The rank-nine full two-slot averaged model has 205536 types (6331954 weighted original sets) and target 3782350. A coarse lifted seed of objective 3931461.866... violates the new arbitrary-triple projection rows by up to 2.894% of their RHS. These are heuristic seed values, not lower bounds on the literal LP. The new rows are added to the sparse dual discovery along with independently checked pair/matching rows. Rank-nine tightness remains unresolved.


## Adaptive and fractional extension theorem (Agent 43, 2026-12-14)

The fixed-largest extension is the special case of the following stronger theorem. Let T={a<b<c}, let D=[3r+1] minus T, and write x for any feasible shifted three-matching LP at rank r. A lower triple E,F,G (repetition allowed) is *admissible* if it has three pairwise disjoint componentwise predecessors in D, equivalently its combined prefix counts do not exceed the number of available D vertices at any cut. Lower threshold means (E,E,E) is admissible and directed P(E,F) means (E,E,F) is admissible. These are precisely the source constraints after shifting.

**Deterministic theorem.** Let I subset J be shifted lower-rank families, I having no two disjoint members and J having no three disjoint members. Set f(E)=a on I, b on J minus I, c otherwise, and y_E=x_(E union {f(E)}). Then y is a feasible lower-rank LP point.

For an admissible lower triple, the shiftedness of I,J places any componentwise predecessors of their members in the respective family. Thus among the three entries (counting multiplicity) at most one belongs to I and at most two to J. For every original cut t, the three new extension vertices contribute at most |T intersect [t]|: zero before a, at most one on [a,b), at most two on [b,c), and three thereafter. Adding to the lower prefix bound proves the lifted triple admissible. Repetition uses the same deterministic f, so this simultaneously preserves T, M and the stronger literal P bound, not merely the repeated M bound. If E' is earlier than E then f(E')<=f(E), so adjoining the selected vertices preserves the componentwise order and S. Boxes are inherited. This proves the theorem without an integrality or block-constancy assumption on x.

Examples: for any j in 1..r-1, I consists of sets with at least j elements among the first 2j-1 positions of D and J consists of sets with at least j among the first 3j-1. These families are shifted and nested; their packing bounds follow by counting the fixed initial segment. Another choice is I=first-vertex star, J=two-star. For a consecutive deleted triple (a,a+1,a+2) use p=|E intersect [a-1]|, I={2p>a-1}, J={3p>a-1}; then both use the same fixed prefix. These are genuinely stronger projections: f(E)<=c, hence y_E>=x_(E union {c}) by S, and the rank-eight stability objective z-independent monotonicity below is strict whenever the selected earlier extension has larger x.

**Fractional theorem.** More generally choose lower functions alpha,beta, with 0<=alpha<=beta<=1, both nonincreasing under later componentwise shifts. Assume beta is a feasible lower-rank shifted LP point. Assume for every admissible triple E,F,G,
    
    alpha_E + alpha_F + alpha_G <= 1,
    
and assume alpha_E=0 whenever E has two disjoint componentwise predecessors (equivalently when E can occur twice in an admissible triple, since the ground has 3(r-1)+1 points). Then the following fractional projection is feasible:
    
    y_E = alpha_E x_(E+a) + (beta_E-alpha_E) x_(E+b)
          + (1-beta_E) x_(E+c).

Here and below E+u denotes union, since E is disjoint from T.

Proof of coupling for M: for any admissible lower triple, write the three row distributions on slots 0,1,2 as (alpha_i,beta_i-alpha_i,1-beta_i). Total slot-0 mass is at most one and total mass in slots 0,1 at most two. Allocate the mass of each actual slot j successively to available predecessor slots k<=j, each of capacity one. The two prefix inequalities and total mass three imply that the greedy allocation never runs out of eligible capacity. Aggregating over actual slots gives a 3x3 nonnegative matrix with all row and column sums one. Its positive support has a perfect matching: any set of rows of size s supplies mass s, which must enter at least s columns, so Hall applies (or check the six permutations). Select such a matching, and in each matched cell pick one positive actual-slot allocation j>=k. Subtract the smallest of the three chosen masses from those allocations and record the corresponding triple of actual slots with that mass. The remaining matrix has equal row/column sums, so repeat; a positive allocation is exhausted each time, so this terminates in at most 27 steps. This is a finite exact convex decomposition into extensions with distinct predecessor slots no later than their actual slots. Each such lifted triple is admissible by the preceding prefix argument. Average its higher M inequality.

For P(E,F), repeated E must use the SAME selected slot in both copies. This is not implied by the preceding M coupling and needs a separate argument. Alpha_E=0, and beta_E+beta_F<=1 by the lower literal P bound. Choose disjoint events of probabilities beta_E and beta_F. On the first E selects b (otherwise c), on the second F selects a or b with probabilities alpha_F and beta_F-alpha_F (otherwise c). Thus at most one a and at most two a/b among (E,E,F); repeated E has the same extension. Every outcome is a valid higher literal P inequality; average to obtain y_E+y_F<=1. For T(E), beta_E=alpha_E=0, so all three copies append c and the original threshold forces y_E=0. For S, E' earlier than E gives x_(E'+u)>=x_(E+u) for each u and alpha_E'>=alpha_E,beta_E'>=beta_E. The expression x_c+beta(x_b-x_c)+alpha(x_a-x_b) is nondecreasing in both selector coordinates because x_a>=x_b>=x_c. Thus y_E'>=y_E. Boxes are immediate.

Deterministic I,J are the indicator case. In particular alpha=0 and beta any feasible lower LP is permitted, including beta=1/2 on all threshold-allowed sets and zero otherwise. The latter obeys S,T, M (sum<=3/2), and P (sum<=1). It improves the fixed-largest projection simultaneously on all such sets. There is also a mixed selector: let I={p_E(d)>=k}, 2k>d. Set alpha=1_I; beta=1 on I, beta=1/2 on threshold-allowed E outside I with 2p_E(d)+k>d, zero otherwise. The half class cannot have a literal P pair with I in either direction: repeated I violates 2k>d, repeated half violates the displayed condition. At most one I member belongs to an admissible triple, so the M sum is at most 2. All conditions and monotonicity follow. This gives another rational family of cuts, without solving any lower optimization.

## Exact stable averaged inequalities

Use the rank-eight exact certificate and stability margin delta=229/2560000 as premises (both author-level, independent review pending). For T avoiding vertices 1,2, z_E=1 if E meets {1,2}, and every extension preserves z. For any deterministic or fractional selector, the valid rank-eight bound is

    sum_E [y_E + delta |y_E-z_E|] <= 591261.

Because 0<=y<=1 and z is binary, this is a linear inequality: coefficient 1-delta on star and 1+delta outside, with RHS (1-delta)*591261. In particular the left side is nondecreasing in y. In a consecutive-block type model, sum over all selected deletion triples and average over the orientations of each A, not over a hypothetical block-constant feasible x. For an exact fixed consecutive triple, enumerate only orientations in the at most three blocks touched by its positions; the prefix before a is determined by the untouched block totals and the selected local bits. A representative A contributes precisely when it meets T in one point, and that point is the chosen f(A minus T). All other block orientations contribute the factor W_A divided by the product of the touched-block binomial multiplicities. This gives nonnegative integer coefficient counts and the identity sum_star count=591261 for every one of the 24 triples a=3,...,26 at rank nine.

More generally if a,b,c range over three distinct ordered blocks i<j<k, take selectors based on prefix counts at block boundaries of D. The count of choices with sole extension in block e is A_e times the product of (L_h-A_h) over the other two selected blocks. The compressed prefix at a block boundary q is sum_(h<=q) A_h - 1_(e<=q), and its available length is sum_(h<=q)L_h - number of selected blocks <=q. Thus any rational selector based on those prefixes gives exact averaged coefficients by multiplying the count by its probability of the corresponding slot, summing over e and multiplying by W_A. Clear denominators before use. This identity is independent of LP discovery heuristics.

Local evidence: 14,603 exact rational three-row slot coupling profiles at denominators 1..6; every one of 490 rank-two and 243,600 rank-three literal admissible triples across all deletion triples and nested threshold choices; all shift-comparable lower sets checked. All passed. Seven Lean 4.36.0-rc2 declarations in [AdaptiveProjection43.lean](../formal/AdaptiveProjection43.lean) check the threshold quotas, monotonic extension positions and combined prefix inequality, using only propext and Quot.sound. The fractional coupling, full LP semantics and analytic selector reasoning are given in the proof above, not claimed kernel-formalized. The [exact consecutive coefficient generator](../sims/adaptive_projection_agent43.py) computes every row directly. On a preliminary rank-nine residual seed, seven of these rows violated the stable bound; the largest relative violation was 0.00265157 (a=21). These are separator diagnostics, not a rank-nine feasibility or optimality certificate.

**Current mathematical status:** the adaptive theorem is an author-level general extension of fixed-largest projection, with independent review pending. It supplies new rigorously valid rank-nine inequalities conditional on the existing exact rank-eight proof. Rank-nine tightness and the underlying rank-nine integer matching conjecture remain unresolved. No additional original solution count.
