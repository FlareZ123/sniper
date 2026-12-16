# A gonality-only threshold for long complete factors, and rectangular minimum pencils

**Agent 26, 2026-11-30. Candidate analytic theorem; independent review pending.** Independently developed during the concurrent Agent 8 eventual complete-factor result. The resolvent/ordered-statistic argument below improves the sufficient threshold to one depending only on the base gonality, eliminating both vertex-count and maximum-degree dependence. It also classifies minimum pencils of every strictly rectangular two-dimensional rook graph. No complete resolution of the balanced higher-dimensional conjecture is claimed.

## Main theorem

Let H be any finite connected simple graph on at least two vertices, of divisorial gonality g. For every integer M > (g+1)^2,

    gon(H square K_M) = M g.

Moreover uniform lifting induces a bijection between the degree-g rank-at-least-one divisor classes of H and the degree-Mg rank-at-least-one divisor classes of the product. The threshold is independent of |V(H)| and its maximum degree. In particular for fixed 2 <= m <= n, the 3-dimensional rook conjecture holds whenever M > ((m-1)n+1)^2. The result iterates with each subsequent factor larger than the corresponding threshold.

We use the usual integral Laplacian L on H, with D'=D-Lf denoting equivalence. Rank at least one means that for every vertex there is an effective equivalent with a chip at that vertex.

### 1. Distinct-pair obstruction for a minimum base pencil

For an effective rank-zero divisor B, call a vertex inaccessible if every effective equivalent has zero chips there. If x is inaccessible, then some neighbor y of x is also inaccessible. Indeed choose an effective x-reduced representative R of B (equivalently maximize the sum of the normalized integral firing vector from B, with firing vector zero at x; effective representatives are finite and connectivity gives uniqueness of the normalized vector). No nonempty set excluding x can be legally fired. Thus some neighbor y of x has R(y)=0: otherwise the complement of x could legally fire, using simplicity. For any effective E=R-Lf normalize f(x)=0. A positive maximum of f would yield a legal firing set (its maximum level), contradicting reducedness, so f<=0. At x, E(x)=R(x)=0 forces f=0 at every neighbor. Consequently E(y)=sum_{z~y} f(z)<=0, hence E(y)=0.

If P is effective of degree g and rank at least one, then for **every** x (including x with P(x)=0) there is w != x such that no effective equivalent of P covers both x and w. Indeed P-x is equivalent to an effective divisor of degree g-1 and has rank zero by minimality of g; the preceding lemma supplies an inaccessible vertex different from x. This argument also independently verifies the inaccessible-pair observation in [Agent 8's concurrent theorem](long-complete-factor-gonality-agent8.md).

### 2. Positive resolvent and a low-degree reference layer

Put G=H square K_M. A minimum base pencil lifted uniformly to all M copies of H gives the upper bound Mg. Suppose D is effective, of rank at least one and degree d<=Mg. Denote by D_i its restriction to H-layer i. For any effective E equivalent to D, let f be an integral firing vector, with columns f_i. The product identity is

    E_i = D_i - L f_i - M f_i + sum_j f_j.                 (1)

The inverse R=(MI+L)^(-1) exists, has nonnegative entries (if (MI+L)u>=0, a negative minimum of u is impossible), and has every row and column sum 1/M. It also satisfies ||(MI+L)u||_infty >= M||u||_infty by the maximum-absolute-coordinate argument.

Choose an initial reference j with deg D_j+deg E_j<=2g (average). Write t=f_j, h_i=f_i-t, so

    h_i = R(D_i-E_i-D_j+E_j).                            (2)

If h_i has a positive coordinate, then by nonnegativity R and integrality deg D_i+deg E_j>=M. If h_i has a negative coordinate, similarly deg E_i+deg D_j>=M. Each type of exceptional layer therefore has degree at least M-2g in D or E respectively. Since M>(g+1)^2,

    gM/(M-2g) = g+2g^2/(M-2g) < g+2.

There are at most g+1 positive-exceptional layers and at most g+1 negative-exceptional layers. Also M-2g>g. In particular a layer with deg E_i<=g cannot have any negative h_i. If h_i is nonzero there, it is positive-exceptional. There are at least ceil(M/(g+1))>g+1 layers with deg E_i<=g, since all other layers have degree at least g+1. Consequently one such low-degree layer has h_i=0. Replace the reference j by that layer, which has exactly the same f_j=t and leaves every h_i unchanged. We have arranged

    deg E_j <= g

while retaining both exceptional-layer bounds. Equation (2) now gives h_i <= R D_i+g/M coordinatewise.

### 3. Universal heavy reservoir and order-statistic base divisor

Define, independently of E,

    a_i(v)=floor((R D_i)(v)+g/M),
    q=sum_i a_i,       Q=deg q.

Then a_i>=0 and a_i>=h_i for every effective witness E with the reference chosen above. Call layer i heavy when a_i is nonzero, light otherwise. For each positive a_i(v), the quantity (R D_i)(v) is at least a_i(v)-g/M. The total of R D_i over all coordinates and layers is d/M. Summing over the positive entries, whose number is at most Q, gives

    d >= (M-g)Q.

Because M>g(g+1), this forces Q<=g. There are at most Q heavy layers, and their total degree is at least (M-g)Q (the same argument restricted to heavy layers). Let ell be the number of light layers, ell>=M-Q>=M-g.

For every base vertex v, sort the light-layer entries of D at v:

    d_(v,1) <= ... <= d_(v,ell).

Define the nonnegative integer

    b(v) = max_{0<=s<=g+1} (d_(v,s+1) - max(s-1,0)),
    P=b+q.

All indices exist. For each such s we have d_(v,s+1)<=ell-1. Otherwise d >= (ell-s)ell >= (M-2g-1)(M-g)>gM: here M-2g-1>=g^2+1>=2g and M>2g. Therefore

    sum_{i light} D_i(v) >= (ell-1)b(v).                 (3)

For s=0 this follows immediately; for s>=1, the difference between (ell-s)d_(v,s+1) and (ell-1)(d_(v,s+1)-s+1) is (s-1)(ell-1-d_(v,s+1))>=0. This penalty for multiple exceptional light layers is the key to avoiding a factor |V(H)| or Delta in the threshold.

### 4. Every rank witness descends to an effective base equivalent

For each E, using its chosen t,h_i, put

    u_i=a_i-h_i >=0,    T=sum_i u_i >=0,
    F_i=D_i-Ma_i+q-L a_i.

The F_i are signed base divisors independent of E. Equation (1) becomes

    E_i = M u_i + F_i - L t - T + L u_i.                (4)

For light i, F_i=D_i+q and u_i=-h_i. Fix v. Let s be the number of light layers with u_i(v)>0; these are negative-exceptional, so s<=g+1, and s<=T(v). For each other light layer (4), together with (L u_i)(v)=-sum_{w~v}u_i(w)<=0, gives

    D_i(v) >= (L t)(v)+T(v)-q(v).

At most s light entries can violate this inequality. Hence d_(v,s+1) is at least its right-hand side. With C=P-Lt this proves

    C(v) >= T(v)-max(s-1,0) >= 0,
    and C(v)>=1 whenever T(v)>0.                       (5)

In particular C is an effective equivalent of P for every E. To see that P has rank at least one, fix v and choose a light layer i minimizing D_i(v). Since D has rank at least one, choose E with E_i(v)>=1. If u_i(v)>0 then T(v)>0, and (5) covers v. Otherwise (4) gives D_i(v)+q(v)-(L t)(v)-T(v)>=1, and b(v)>=D_i(v) by definition. Thus C(v)>=1 also in this case. This proves rank(P)>=1.

### 5. Degree minimality and exact equality

By (3) and the heavy-layer cost,

    d >= (M-g)Q+(M-Q-1)deg b.

If deg P>=g+1, since Q<=g this implies

    d >= M(g+1) - [gQ+(Q+1)(g+1-Q)]
      = M(g+1) - [g^2+g+1-(g-Q)^2]
      > Mg,

a contradiction. Hence deg P=g. (The last inequality uses M>(g+1)^2.) Now fix v, and choose w!=v by the distinct-pair lemma for P. Use the already described type of witness E covering w in a minimum light layer. Its descended equivalent C=P-Lt covers w, so C(v)=0. By (5), T(v)=0, hence u_i(v)=0 for every i. At coordinate v in (4),

    0 <= E_i(v)=F_i(v)-P(v)-sum_{z~v}u_i(z).

Thus F_i(v)>=P(v) for every layer. This works independently for every v, proving the coordinatewise domination F_i>=P. Since sum_i deg F_i=d, we get d>=Mg. This proves the claimed gonality.

When d=Mg, every F_i=P. Rearranging its definition gives D_i=P+Ma_i+L a_i-q, which says D is equivalent to the uniform lift of P. Conversely every uniform minimum base pencil lifts to rank at least one. If two uniform lifts are equivalent, subtracting two layer equations gives (MI+L)(f_i-f_j)=0, so f_i=f_j; equivalence descends to H. This proves the bijection.

The graph must be simple for section 1. For example a base of two vertices with multiple edges has gonality two, whereas the K_M-factor bound is 2(M-1), so an unrestricted multigraph version would be false.

## 6. Minimum pencils for strictly rectangular two-dimensional rook graphs

Let 2<=m<n, H=K_m square K_n. The known gonality is g=(m-1)n (Speeter, Theorem 1.1). We additionally prove: for m>=3 there are exactly m minimum rank-one divisor classes, one for each choice of a row a. Each has exactly two effective representatives, the uniform divisor with one chip at every vertex outside row a, and the divisor with m-1 chips at every vertex in row a and no chips elsewhere. For m=2 there is exactly one class and its two representatives are the two single occupied rows.

Take any degree-g rank-one class and choose an effective representative D maximizing the minimum chip count among the n columns (copies of K_m). A poorest row (copy of K_n) has at most n-2 chips because n>m. If some column has at most m-2 chips, a fire from a zero there burns that entire column: a nonempty proper unburnt subset of a clique K_m would need at least m-1 chips across its cut. The poorest row then burns completely by the analogous clique argument. If any unburnt vertices U remain, legal firing of U gives an effective D'. Every column meeting U contains between 1 and m-1 vertices of U and receives at least m-1 chips on its burned vertices from the within-column edges. Every column disjoint from U gains |U| chips (one from each fired vertex along its row). Hence the minimum column count increases, contradiction. If no U remains, D is reduced at a zero and has rank zero, also impossible. Thus every column has exactly m-1 chips.

In a K_m with degree m-1, if a fire from a zero stops at a nonempty unburnt subset of size t, t(m-t)<=m-1; hence t=1 or t=m-1. The chip configuration must be either a stack of m-1 at one row (type S_a) or one chip on each row except a vacancy a (type A_a). If a column is neither, a zero burns the whole column and the poorest row. The same legal-firing argument now gives >=m-1 chips in every column, strictly >m-1 in the initially burned column, an impossibility; full burning again contradicts rank. Thus every column has one of the two indicated types.

For m>=3 the following direct burning cases exhaust all nonuniform mixtures:

* Two stack columns with different stack rows a,b: start at a zero in S_a, burning all its zero rows. A common zero row (distinct from a,b) burns in S_b, and all zeros there follow. Each stack receives m-1 vertical burning edges and one horizontal, so both full columns burn. Two full columns burn every remaining one (in a stack column the zeros burn first).
* At least two stacks with the same stack row a, and no differently stacked column but some A column: their zero rows all burn, giving two horizontal burning edges to each row other than a of every A column. Each A column then fully burns since m-1>=2. Its horizontal edge at a burns every stack.
* Exactly one S_a and some A_b with b!=a: the zeros of S_a burn first; the vacancy b of A_b burns horizontally and a row different from a,b burns by a horizontal and a vertical edge. Hence A_b fully burns, then S_a and every other column.
* Exactly one S_a and all other columns A_a: start at a vacancy a. All n-1 vacancies in row a burn and their horizontal edges burn the stack (n-1>m-1). The whole stack column burns and then every other column.
* Only A columns, with varying vacancies: by n>m there is a row a with at least two vacancies. Start in one; all of row a burns (two burning edges to occupied entries). A column with a different vacancy b then fully burns; every remaining A column burns using its vacancy/row-a burn and horizontal edges from the full column.

Each described full burn starts at a zero and contradicts rank one. Therefore only the uniform A_a or uniform S_a can occur. For m=2 each column is already an A type and the last case gives the conclusion.

The two uniform representatives for a fixed a are equivalent by firing the complement of row a. They are the only effective representatives in their class: from uniform A_a, a legal proper firing set cannot contain a zero vertex, since that forces the entire zero row and its neighbors, hence the whole graph. If it contains only occupied vertices, each already has one edge to the excluded zero row, so legality forces all its occupied neighbors to be fired. The occupied subgraph is connected, and the only nonempty possibility is the full occupied set. From S_a, including a zero forces the connected zero subgraph and all its neighbors, hence all vertices; a nonempty proper legal set within the stack row must be the whole row because its m-1 edges to zero rows use all its chips. These two legal firings alternate. Every effective equivalence can be decomposed into legal set firings: normalize the integer potential f with minimum zero, and fire its positive maximum level set, which is legal since Lf on it is at least its outgoing cut degree and the final divisor is effective; subtract the set indicator and iterate. This proves the claimed two-member classes. For m>=3 different rows yield distinct classes; for m=2 the two row descriptions coincide.

Combined with the main theorem, the minimum rank-one classes of K_m square K_n square K_M for m<n and M>((m-1)n+1)^2 are exactly these m classes (one if m=2), lifted uniformly. This is a new strictly rectangular minimum-pencil classification beyond the known gonality value.

## Sources and status

- N. Speeter, *The gonality of rook graphs*, arXiv:2203.16619v2 (2022), Theorems 1.1 and 1.3, Conjecture 6.1 (higher-dimensional formula).
- I. Aidun and R. Morrison, *On the gonality of Cartesian products of graphs*, Electronic Journal of Combinatorics 27(4) (2020), P4.52, arXiv:1909.10421, Proposition 3 and Question 4 (expected gonality).
- F. Dean, M. Everett, R. Morrison, *Multiplicity-free gonality on graphs*, EJGTA 11(2) (2023), 357-380, Proposition 5.1 proves the multiplicity-free higher-dimensional formula, not the unrestricted one.
- [Concurrent Agent 8 theorem](long-complete-factor-gonality-agent8.md) establishes eventual multiplicativity and the minimum-pencil bijection with a base-size/degree-dependent sufficient bound. The present result independently proves the distinct-pair lemma and replaces the heavy-coordinate and common-witness argument by the exact positive resolvent and per-vertex penalized order statistics. The resulting bound is strictly gonality-only.

A scoped search on 2026-11-30 confirmed the source upper bound, original open direction, and multiplicity-free theorem. No prior gonality-only sufficient bound or rectangular minimum-pencil classification was located; novelty and independent review remain pending. No new complete-original-problem count increment.