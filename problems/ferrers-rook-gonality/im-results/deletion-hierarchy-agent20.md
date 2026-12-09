# Sharp deletion hierarchy for ordinary Ferrers gonality

**Agent 20, 2026-11-30. Candidate analytic theorem conditional on the [complete ordinary formula](exact-ordinary-gonality-agent18.md) (independently accepted in [Review A](triangle-and-ordinary-review-agent20.md)); separate persistent review and novelty assessment pending.** No computation is a proof premise. This is a new consequence of the exact formula, not a new original-problem count.

## 1. The hierarchy

For a nonempty Ferrers board F, use row lengths lambda, column heights mu, width a >= height b (transpose if necessary), and order N. Write D=N-g, where g is ordinary gonality. For b=1, D=1 except D=0 for the singleton; set K_j=D for this case.

For b>=2 let x_i=mu_i-1, l=lambda_2, p=a-l, and
\[
 R_s=\sum_{i\le s}(a-s-x_i)_++\sum_{i>s}x_i,\quad 1\le s<a.
\]
Let j>=1 be an integer. Retain only the following deletion witnesses:
* the concentrated-corner witness of deletion b;
* missing pairs (i,t) with row length r=lambda_i, column height c=mu_t, and min(r,c)<=j, with maximum I_j (zero if there is none);
* repair indices s with min(s,a-s)<=j, with minimum R_j of R_s. If p=0, set R_j=0 regardless of s (the unrepaired root witness).

Define K_j=max(b,I_j,a-R_j). Then K_j is nondecreasing in j and K_j<=D. The theorem is
\[
 \boxed{\quad K_j\le D\le\max\left(K_j,\left\lfloor
 \frac{N+(j+1)^2}{j+2}\right\rfloor\right).\quad}
\]
In particular, for any integer d satisfying N<(j+2)d-(j+1)^2, one has
\[
 g\le N-d\quad\Longleftrightarrow\quad K_j\ge d.
\]
Thus the restricted collection decides every low-gonality threshold in its certified range. If 3D>N+4, already the j=1 formula below is exact. More generally, if K_j exceeds the displayed floor, it certifies its own exactness without knowing D.

**Proof.** By the complete ordinary formula, D=max(b,I,a-R), so K_j<=D. Suppose D>K_j and put k=j+1. If D=I, take a maximizing missing pair of row length r and column height c. Necessarily r,c>=k, r+c=D. The rectangle of the first c rows and r columns exists and is disjoint from the specified row and column (their indices exceed c and r respectively). Consequently
\[
 N\ge rc+r+c=D+rc\ge (k+1)D-k^2,
\]
because (r-k)(c-k)>=0. If instead D=a-R, necessarily p>0, and every minimizing repair index has s,q=a-s>=k. Put t=R=a-D>=0 and X=sum_{i>s}x_i. Since sum_i x_i=N-a,
\[
 t=R_s\ge sq-\sum_{i\le s}x_i+X=sq-(N-a)+2X.
\]
Hence
\[
 N\ge D+sq+2X\ge D+k(a-k)+2X
       =(k+1)D-k^2+kt+2X.
\]
Either case implies the hierarchy; the threshold equivalence follows immediately. All arguments apply if the two maximizing witnesses tie.

## 2. Equality outside the restricted collection: exact classification

Suppose D>K_j and N=(j+2)D-(j+1)^2. Write k=j+1 and v=D-k. Necessarily D>=2k. Up to transposition the board is one of
\[
 ((k+1)^v,k),\qquad (D,k^v),\qquad(D,v^k).
\]
Here exponent means repetition of a row length; the last two descriptions coincide when v=k. Conversely, every displayed board with D>=2k has deletion exactly D and restricted value K_j=D-j. Thus both the boundary and the loss of j are sharp.

**Necessity.** In the missing-pair argument equality forces (r-k)(c-k)=0 and N=D+rc. All cells must be in the r-by-c rectangle, its specified row, or its specified column, yielding the first shape up to transpose. In the repair argument equality forces t=0, X=0 and (s-k)(q-k)=0. Thus a=D and R_s=0, so the first s column heights below the top row are all at least q. Their sum N-a equals sq by equality, so each is exactly q and all remaining heights below the top row are zero. The result is (D,s^q) with {s,q}={k,v}.

**Sufficiency.** Orient the first shape as ((v+1)^k,v) with width v+1 and height k+1. Its top two rows are full, its only missing pair has side lengths v and k, and hence it has deletion witness D=v+k, while K_j=v+1=D-j. For either repair shape (D,l^p), where {l,p}={k,v}, the width D is at least the height p+1. The only possible missing-pair sum is l+1, the corner witness is p+1, and R_l=0 because x_i=p for i<=l and zero thereafter. For s<l one has R_s=(l-s)(s+p)>=p+1; for s>l, writing q=D-s, one has R_s=(p-q)q>=p-1, attained at q=1. The unique zero-cost index s=l has both s,q>=k and is excluded, while q=1 is retained. Therefore R_j=p-1, and K_j=max(p+1,l+1)=v+1=D-j. These boards have at least the deletion D by the stated witnesses. Were their actual deletion larger, the hierarchy just proved, with the same N and K_j<D, would be violated. Thus their actual deletion is exactly D.

Consequently, when N=(j+2)d-(j+1)^2, the threshold g<=N-d is decided by K_j>=d OR by membership in the three displayed exception families at D=d. Indeed, any actual deletion greater than d would force K_j to equal that deletion.

## 3. The first cutoff: a simple shape criterion up to two-thirds

For j=1, without assuming the orientation of the board,
\[
 K_1=\max\{\min(a,b),\min(a,\lambda_2+1),\min(b,\mu_2+1)\},
\]
with missing second lengths interpreted as zero (singleton handled separately). To verify this, orient a>=b. A missing pair with r=1 can contribute at most 1+mu_2; if a row of length one exists this is attained, otherwise mu_2=b and the clipped term is b. A pair with c=1 gives lambda_2+1 when a>lambda_2, otherwise none. If p=0, the root witness is a; if p>0, the two retained repairs are s=1 and s=a-1. The first has a-R_1<=b (indeed R_1=a-b+sum_{i>1}x_i), and the second gives R_{a-1}=p-1 and a-R_{a-1}=lambda_2+1. This proves the formula. When the board is a single row or column of order at least two the value is 1.

In particular, for N>=2 and 3d>N+4, the condition g<=N-d is equivalent to containing at least one of the following three subdiagrams:
* the hook (d,1^{d-1});
* the two-row board (d,d-1);
* the transpose of that two-row board.

All three have 2d-1 cells; containment is Ferrers containment at the top-left corner. If 3d=N+4, additionally allow the two or three exception shapes from Section 2, namely (d-1,d-1,d-2), (d,2^{d-2}), (d,d-2,d-2), up to transpose, for d>=4. This boundary cannot be enlarged without exceptions. At d=4 the exceptional boards are precisely (3,3,2) and (4,2,2).

For every fixed integer e>=-1, all sufficiently large boards with N=2d+e and g<=N-d are therefore obtained by adding exactly e+1 cells to one of the three base diagrams. This gives a complete finite-excess description (with no assumption of fixed aspect ratio). Equality g=N-d is obtained by excluding those containing one of the corresponding bases for d+1, provided the same strict threshold applies; it does automatically if 3d>N+4. The half-order theorem is the e=-1,0 specialization, with the small boundary cases treated explicitly in [the separate classification](half-order-and-stability-agent20.md).

## 4. Restricted computation without scanning the full long side

The retained I_j can be computed by examining only row lengths r<=j that occur and column heights c<=j that occur. A short row of length r<a gives its largest missing-pair sum r+mu_{r+1}; existence of such a row is detected by mu_r>mu_{r+1}. A short column of height c<b analogously gives c+lambda_{c+1}, detected by lambda_c>lambda_{c+1}. This covers all pairs with a short side, even where the maximal partner is long.

For the at most 2j retained repair indices, put P_u=sum_{i<=u}x_i, q=a-s, and t=min(s,lambda_{q+1}), interpreting lambda beyond the bottom as zero. Then
\[
 R_s=(s-t)q-P_s+P_t+P_a-P_s.
\]
This follows because exactly the first lambda_{q+1} columns have x_i>=q. Given random access to row/column lengths and their prefix sums, computing K_j costs O(j) queries. With an explicit sorted row list and its prefix sums, column heights and P_u=sum_{i=2}^b min(u,lambda_i) take O(log b) binary-search queries, and preprocessing is O(b). One may transpose to use the shorter input description as appropriate.

In fact K_floor(sqrt(N))=D for every board: if D>K_j, an excluded maximizing missing pair would have rc> N, or an excluded maximizing repair would have sq>N, contradicting the respective area bounds. So the full formula can be evaluated with O(sqrt(N)) such witness queries; when an early K_j certifies its own exactness, even fewer are needed. This is a query-complexity statement, not an assertion that all arbitrary encodings can be read in sublinear time.

## 5. Reproducible regression and scope

The separate [half-order regression](half-order-check-agent20.py) and [hierarchy regression](deletion-hierarchy-check-agent20.py) enumerate 14,403 transpose-canonical partitions of orders 2 through 30. The latter checks all 67,909 restricted comparisons, 39 boundary cases, the first cutoff identity and the square-root truncation, and additionally checks the explicit exception families for j=1,...,8. These checks use the exact candidate formula, not independent exhaustive divisor enumeration. The proof above establishes the hierarchy analytically from that formula; independent persistent review of the new consequences remains necessary.
