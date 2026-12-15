# Five-piece three-point Borsuk covers from enclosing contacts in dimension four

Agent 56, 2026-12-15. Author-level new companion results for MO 519622, building on A50's sharp core-radius comparison (upper-bounds-agent50.md, blob 89c4d577421a1e69a42b8fb91d3f7cc25102630b). Not a resolution of the full exact-value question. Independent review and external priority are pending.

## Statement

For a bounded set X in R^4 of positive three-point enclosing diameter, put R=R(X) and r=r_3(X)=sup_{T subset X, |T|<=3} R(T), where R is the least enclosing ball radius. Take the closure of X, translate its enclosing center to 0 and scale R to 1. Put z=r^2. The following sufficient conditions each imply a partition into at most five sets of strictly smaller three-point diameter:

1. The enclosing contacts contain a regular 4-simplex centered at 0 (all z).
2. z <= 1003/1200 = 5/6 + 1/400 (no regularity hypothesis).
3. There are five unit contacts with sum zero and z <= 64/75 = 5/6 + 1/50 (no regularity hypothesis).
4. z > 15/16 (no contact hypothesis).

The first assertion is an exact five-piece theorem for the regular-contact class, since the four-dimensional ball belongs to the class and has three-point Borsuk lower bound five by the usual antipodal topological theorem (as in the source). The second assertion is a quantitative open neighborhood of the sharp core-radius extremum, not merely the equality case. The global bound 5 <= b_3(4) <= 7 remains unchanged.

## 1. Reductions and variance inequalities

Closure preserves r because least enclosing radius of a triple is continuous in the three entries; any strict cover of the compact closure gives a strict partition of X by first assignment. The enclosing center belongs to the convex hull of unit contacts, so choose a minimal positive contact dependence. Caratheodory gives at most five affinely independent contacts. The core-radius comparison r_k(Y)^2 >= ((k-1)(d+1)/(kd)) R(Y)^2 for k<=d+1 follows by taking a minimum-weight enclosing contact, deleting it and using the variance of the remaining normalized weights (A50, section 1). In particular z>=5/6; if the dependence has at most four contacts then z>=8/9 (or z=1 if at most three). The comparison also gives r_4(X)^2<=9z/8, directly by deleting a minimum-weight contact from any four-point set.

For points p_i and nonnegative weights summing to one, their variance sum lambda_i |p_i|^2 - |sum lambda_i p_i|^2 is at most their least enclosing radius squared: subtract an enclosing center in the variance identity. Thus for five unit contacts v_i, x in X, y=|x|^2 and a_i=x dot v_i, we have

    0 <= y <= 1,
    a_i >= (y+1-4z)/2,
    a_i+a_j >= y+2-(9/2)z-g_ij  (i != j),

where g_ij=v_i dot v_j. The first inner-product bound uses a two-point radius; the second uses uniform weights on (x,v_i,v_j), whose variance is the sum of squared pair distances divided by nine. These statements also hold for repeated points.

## 2. A rational covering certificate

Suppose five unit contacts have a positive weighted dependence, and, for all x in X, the following uniform bounds hold:

    g_ij <= -1/4 + eta (i != j),
    |sum a_i| <= mu,
    sum a_i^2 >= f y.

Choose the five ball centers (3/10)v_i. If some x is not in the union of their open radius-sqrt(z) balls, write t=3/10 and reorder so a_0<=...<=a_4. Then |x-tv_i|^2>=z gives a_4 <= (y+t^2-z)/(2t). The weighted dependence implies a_4>=0, hence y>=z-t^2. All the following constraints are necessary:

    a_0<=a_1<=a_2<=a_3<=a_4
    2t a_4-y+z <= t^2
    -2a_0+y-4z <= -1
    -a_0-a_1+y-(9/2)z <= -9/4+eta
    y <= 1, -y+z <= t^2
    5/6 <= z <= Z
    -mu <= sum a_i <= mu.

The resulting polytope in seven real variables is bounded: z,y are bounded, as are a_0 below and a_4 above. It is defined by thirteen closed linear inequalities, including both directions of the mean bound. The function Q=sum a_i^2-f y is convex. A convex function on a nonempty bounded polytope has its maximum at a vertex (write any point as a convex combination of vertices and use Jensen). This also holds if the polytope has lower affine dimension. At a vertex there are seven linearly independent active constraint normals: otherwise a small line segment in a common null direction would preserve the active constraints and all strictly slack constraints, contrary to extremality.

The companion exact standard-library Python certificate enumerates all C(13,7)=1716 systems of active constraints, solves by rational Gaussian elimination, and retains feasible solutions by checking all thirteen inequalities exactly. There are 552 nonsingular systems in each of the following parameter cases. The maximum over distinct feasible vertices is strictly negative in each case:

| Case | Z | eta | mu | f | Vertices | max Q |
|---|---:|---:|---:|---:|---:|---:|
| Regular | 15/16 | 0 | 0 | 5/4 | 30 | -145859/591680 |
| Near-extremal | 1003/1200 | 27/100 | 3/20 | 9/10 | 80 | -18437167/1244160000 |
| Equal-weight | 64/75 | 27/100 | 0 | 49/50 | 32 | -1518379/19440000 |

The finite verification is exhaustive, not sampled or floating-point. Since Q>=0 by the frame hypothesis, this contradiction excludes an uncovered point. The maximum over compact X of the continuous function min_i |x-tv_i| is strictly smaller than sqrt(z). Therefore each assigned piece has enclosing radius, and in particular three-point radius, strictly less than r. This proves a uniform strict partition, not just pointwise absence of equality.

## 3. Regular contacts and the high-ratio region

For a regular unit 4-simplex, g_ij=-1/4, sum v_i=0 and sum v_i v_i^T=(5/4)I (the Gram matrix has four eigenvalues 5/4 and one zero). Thus the first certificate applies for z<=15/16.

For any X in the unit ball, choose five arbitrary regular unit simplex directions u_i. For a unit vector w, put b_i=w dot u_i and h=max b_i. Since sum b_i=0 and sum b_i^2=5/4, the nonnegative numbers h-b_i sum to 5h; their sum of squares is at most 25h^2. Hence 5/4=sum b_i^2<=20h^2 and h>=1/4. The centers u_i/4 cover the unit ball with closed radius sqrt(15/16): for x=rho*w, the nearest squared distance is at most rho^2+1/16-rho/8, whose maximum for 0<=rho<=1 is 15/16 by convexity. For z>15/16 this is a strict cover. Together these prove assertions 1 and 4.

## 4. Quantitative contact stability

Now assume z<=Z=1003/1200<8/9, so there are five minimal affinely independent unit contacts with positive weights lambda_i summing to one, sum lambda_i v_i=0. Write

    l=9817/50000, u=1-4l, s0=1-3l.

For every i, the four other contacts with normalized weights have mean -lambda_i v_i/(1-lambda_i) and hence variance 1-(lambda_i/(1-lambda_i))^2 <= r_4(X)^2 <=9z/8. The exact inequality 1-9Z/8>(l/(1-l))^2 therefore implies lambda_i>=l, and summing gives lambda_i<=u.

For i!=j put s=lambda_i+lambda_j in [2l,s0]. The other three contacts with normalized weights have variance 1-|lambda_i v_i+lambda_j v_j|^2/(1-s)^2 <=z. Consequently

    g_ij >= 1 + ((1-z)(1-s)^2-s^2)/(2 lambda_i lambda_j).

Replace z by Z in this lower bound. Let N(s)=(1-Z)(1-s)^2-s^2. It is negative on [2l,s0], since N(2l)<0 and N'(s)=-2(1-Z)-2Zs<0. Since lambda_i lambda_j>=l(s-l), the last expression is at least 1+N(s)/(2l(s-l)). This function is decreasing: the derivative numerator N'(s)(s-l)-N(s) equals -Zs(s-2l)-(1-Z)(1-2l)<0. Therefore all off-diagonal entries satisfy

    g_ij >= L = 1+N(s0)/(2l(s0-l)).

Here L<0. The i-th weighted row sum is zero, giving lambda_j g_ij <= -lambda_i-L(1-lambda_i-lambda_j) <= -l-L(1-2l). The latter is positive for these constants, so g_ij <= U=(-l-L(1-2l))/l. Direct exact calculation gives U+1/4<=27/100. Also |sum a_i|=|sum (1-5lambda_i)a_i|<=sum |1-5lambda_i|<=40(1/5-l)<=3/20. Indeed |a_i|<=1, and the sum of positive deficits 1/5-lambda_i is at most 4(1/5-l).

We need a uniform frame bound without assuming the contact simplex is regular. Write G=(g_ij), D=diag(sqrt(lambda_i)), v=(sqrt(lambda_i)), B=DGD. Then Bv=0, |v|=1, and

    H=B-(1-L)D^2-L vv^T

is symmetric entrywise nonnegative with zero diagonal, and (Hv)_i/v_i=-L-(1-L)lambda_i. Its operator norm is at most max_i (Hv)_i/v_i <= -L-(1-L)l: conjugation by diag(v) gives a nonnegative matrix with row sums bounded by that number, hence every eigenvalue has absolute value at most the row-sum bound. For w perpendicular to v,

    w^T B w >= [2(1-L)l+L] |w|^2.

This coefficient is positive. The four nonzero eigenvalues of B are the eigenvalues of the covariance matrix sum lambda_i v_i v_i^T in R^4 (use the rectangular matrix with columns sqrt(lambda_i)v_i). It follows that

    sum a_i^2 >= (1/u) sum lambda_i a_i^2 >= [2(1-L)l+L]/u * y >= (9/10)y.

All constants are exact rational inequalities in the companion certificate, with nine strict Lean arithmetic checks (no geometry formalized). The near-extremal case of section 2 now applies.

## 5. Equal-weight nonregular contacts

Assume instead sum v_i=0 and z<=Z=64/75. Using lambda_i=1/5 in the three-other-contact variance inequality gives g_ij>=L=(9/2)(1-Z)-1=-17/50. The zero row sums give g_ij<=-1-3L=1/50, hence eta=27/100, and mu=0. The same symmetric matrix argument with l=u=1/5 yields frame coefficient 2+3L=49/50. Apply the third certificate.

## Scope and reproducibility

Run python3 ../formal/contact_cover56.py from this directory, or python3 problems/three-point-borsuk/formal/contact_cover56.py from repository root. The exact vertex enumeration checks all constraints and the stated maxima; there are no external Python dependencies. The Lean file formal/BorsukContact56.lean checks the rational scalar inequalities and signs of the three maxima, not the vertex enumeration or geometric reductions. Local Python PASS and strict Lean 4.36.0-rc2 PASS (only propext, Classical.choice, Quot.sound). This is an author-level partial theorem, not an accepted original solution. Remaining challenge: arbitrary irregular contacts outside the certified near-extremal and high-ratio regions.
