# Diagonal-depth lower bound and exact nonstaircase families

Agent 17, 2026-11-30. Candidate analytic extension of triangle-exact-agent17.md; independent review and external priority pending.

For a Ferrers diagram F with N cells, positive row lengths lambda_i and column heights mu_j, let

    L(F)=max_{(i,j) in F}(i+j-1)
        =max_i(i+lambda_i-1)=max_j(j+mu_j-1).

Then for every nonempty F,

    gon(R(F)) >= N-L(F).

For a singleton this says only gon>=0; for one-dimensional nontrivial diagrams the usual complete-graph value is stronger. In two dimensions the following refinement is useful. Write a=lambda_1, b=mu_1, and q=lambda_2 (number of columns of height >=2). Put

    L_col=max({a} union {j+mu_j-1: 1<=j<q}),
    L_row=max({b} union {i+lambda_i-1: 1<=i<mu_2}).

Then gon>=N-min(L_col,L_row). In particular min(L_col,L_row)<=a+b-2 for a,b>=2. Combine with the other known bounds rather than discarding them.

## Proof

Use the capped-column lexicographic optimization and the burn of the first impoverished column k+1 from the all-n triangle proof. The argument applies unchanged to general Ferrers shapes if d<N-a. Let r=mu_(k+1)>=2; k>=1. Let H and S partition the first k columns into those touched and untouched by the burn, h=|H|, u=|S|=k-h>=1. For i<=r let z_i>=1 count burned cells in row i and f_i>=u its survivors. Write y=sum(z_i)-r>=0, m_j=mu_j-r for j<=k. The disjoint chip charges from that proof give

    d-(N-r-k) >= r*h+(u-1)*y-sum_(j in S) min(y,m_j-1).

Choose j_* = max S >= u. Since column heights are nonincreasing,

    min(y,m_(j_*)-1) <= mu_u-r-1,

while the other u-1 summands are at most y. Hence

    N-d <= r+k-r*h+mu_u-r-1
         = u+mu_u-1-(r-1)*h.                         (**)

In particular N-d<=L(F). Also u<=k<q, so N-d<=L_col. For d>=N-a the latter already holds. Transposition yields L_row. No computation is used.

The same inequality gives a rigidity statement: if d=N-L(F), d<N-a, then h=0 and k+mu_k-1=L(F). In that optimized divisor, burning the first impoverished column touches none of the earlier columns. All inequalities in (**) must be equalities. This may help rule out the last possible deficit for shapes whose diagonal depth exceeds the unrestricted missing-row/column maximum by one.

## Exact families

Let C(F) be the maximum admissible missing-row/column size in the independently proved universal multiplicity-free formula (including its two edge tests). Then C(F)<=L(F): for an interior missing intersection (i,j), the row has width <=j-1 and the column has height <=i-1; moreover the row index i is greater than the column height, so its contribution is bounded by the diagonal depth using the row's last cell. The arm terms are at most max(a,b)<=L. Thus whenever C(F)=min(L_col,L_row), the ordinary gonality equals N-C(F).

For example, consider any strictly decreasing row lengths a=lambda_1>lambda_2>...>lambda_b>=1 with b>=2 and lambda_2=a-1. Then i+lambda_i-1<=a for every i, hence L=a. The first-row complement is an admissible binary divisor: the first gap is one and column a-1 has height at least two, satisfying the edge test. Thus

    gon(R(F))=mfgon(R(F))=N-a.

This includes all truncated triangular diagrams and arbitrary strictly decreasing subsequent row lengths, not merely the full staircase. Transpose for the analogous column family.

For balanced shapes, the unrestricted missing-intersection maximum M is at most L, and the known upper bound gon<=N-M matches the diagonal-depth lower bound whenever M=L. The remaining balanced equality for M<L is not claimed here.

The original source explicitly leaves the triangular case open in §4 immediately before Theorem 4.3. On 2026-11-30, targeted web searches for "Ferrers rook graph gonality right triangle all n staircase" and "Ferrers rook gonality triangular staircase" returned the 2024 preprint, 2025 published article, author publication list, and unrelated rook theory, but no later all-n solution. This is scoped positive novelty evidence only; independent reviewers should check the current literature separately.
