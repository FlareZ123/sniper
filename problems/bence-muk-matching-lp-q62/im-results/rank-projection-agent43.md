# Projection across uniformity by deleting an arbitrary triple

**Agent 43, 2026-12-14. Author-level general theorem, independent review pending.** This is a new way to use the rank-eight certificate to constrain rank nine, not a claim that rank nine is solved.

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
