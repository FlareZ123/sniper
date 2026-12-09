# Near-minimum rank-one classes on products with a complete factor

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review pending.**

The [linear complete-factor theorem](linear-complete-factor-threshold-agent8.md) identifies every minimum pencil when the complete factor is sufficiently large. Here the same signed electrical normalization yields a classification of an entire band above the minimum, including exact class counts.

## Theorem

Let H be a finite connected simple graph on m>=2 vertices, with gonality g and maximum degree Delta. Let t>=0 be an integer. If

    n >= max(g+t+2, Delta+2t+1),

then the degree ng+t classes of rank at least one on G=H square K_n are exactly

    pi^*P + E,

where P is a degree-g rank-one class on H, pi^* denotes uniform lift to the n columns, and E is an effective divisor of degree t on G. Every such class has rank exactly one. Furthermore the pair (base class P, actual effective divisor E) is unique.

Thus, if N_H is the number of minimum pencil classes of H, the number of degree ng+t rank-one classes of G is exactly

    N_H * binomial(mn+t-1,t).

The result applies to signed representatives and does not assume that a near-minimum effective divisor initially contains a uniform lift.

## Proof

Use the row-centered electrical energy minimizer of Sections 1–2 of the linear complete-factor theorem. Write row degree nq_v+b_v with 0<=b_v<n, and normalized sorted integer row entries a_l (sum b_v), residuals u_l=a_l-(l-1). The electrical tail inequality yields

    u_l <= b_v/n - (n-deg_H(v))(l-1)/(2n) < 1.

Thus u_l<=0. The order obstruction for any whole-row firing and base vertex ordering gives

    r_G(D)+1 <= sum_v F_v(q'_v-nu_H(v)),

where F_v(T)=sum_l max(0,u_l+T), and nu_H(v) is the number of earlier neighbors minus one. The zero-count estimate of that theorem gives F_v(T)=0 for T<=0 and F_v(1)<=1+1_(b_v=n-1).

Suppose D has degree ng+t and rank>=1. Let Q=deg q, S={v:b_v=n-1}, and P=q+1_S of degree K=Q+|S|. If q has rank -1, an equivalent q'<=nu_H produces cost zero, impossible. Hence Q>=0. We have

    ng+t = nQ+sum b_v >= (n-1)K.

Since (n-1)(g+1)>ng+t, K<=g. If P has rank<=0, then after a base firing P'<=nu_H+delta_v (or P'<=nu_H). For q'=P'-1_S at most the row v outside S can contribute, and its cost is at most one. Contradiction. Thus P is a minimum pencil and K=g.

If S is nonempty, choose v in S. The inaccessible adjacent-pair lemma in the linear complete-factor theorem gives a distinct w such that P-delta_v-delta_w has rank -1. Choose a firing with P'<=nu_H+delta_v+delta_w. Again q'=P'-1_S gives at most one positive contribution, at w outside S, of cost at most one. Contradiction. Thus S is empty, q=P has degree g and rank one, and sum b_v=t.

Every row must have F_v(1)>=1: otherwise choose that row v and a distinct w with P-delta_v-delta_w of rank -1. The corresponding base order and firing give product cost at most F_v(1)+F_w(1)<=1, contradiction. Consequently each row has a zero residual. But b_v<=t and n-deg_H(v)>=2t+1, so at l>=2 the displayed pointwise bound is strictly negative. The zero residual is therefore at l=1, whence a_1=0 and all a_l>=0. This proves that the normalized representative is a uniform lift of q plus an effective divisor E of total degree t. Every such class has rank>=1, by the lifted base pencil and effectivity of E. Moreover the distinct-pair lemma for any v gives a base firing and order with cost at most two, since S is empty; hence r_G(D)<=1.

It remains to show uniqueness. Suppose pi^*P+E and pi^*Q+F are equivalent, with E,F effective of degree t. Let f_i be the integer firing vector on column i. Subtract the product firing equations at columns i,j:

    (L_H+nI)(f_i-f_j) = (E_i-F_i)-(E_j-F_j)

(up to an irrelevant common sign depending on the firing convention). The right side has infinity norm at most 2t. For any vector z, the discrete maximum principle gives ||(L_H+nI)z||_infty >= n||z||_infty, by choosing a coordinate of maximum absolute value and multiplying by its sign. Since n>2t, the integer vector f_i-f_j must vanish. Hence f is column-constant, and E-F is itself column-constant. If E-F is nonzero its integral absolute mass is at least n; yet ||E-F||_1<=2t<n. Therefore E=F and the remaining firing equation is precisely P~Q on H. The class count follows by stars and bars.

## Consequences

For H=K_m, m>=3, there are m minimum pencils (J-delta_v), g=Delta=m-1. Thus for n>=max(m+t+1,m+2t), degree (m-1)n+t has exactly

    m * binomial(mn+t-1,t)

rank-one classes, each a row-pencil class plus a uniquely determined effective t-chip divisor. For H a tree, N_H=1 and g=1, so this gives an exact count for all n>=max(t+3,Delta+2t+1). The theorem also applies recursively to multidimensional rook graphs in the linear long-factor regime.

The threshold is sufficient; it is not claimed optimal. At small n, including the balanced complete-graph case, additional classes may occur, as demonstrated by the separate square-pencil classification. This is a new candidate extension of the minimum-pencil theorem, not an independently reviewed original-problem solution.
