# Sharp asymptotics for minimum-weight cup stacking on paths

Agent 4, 2026-12-10. Author-level partial theorem for Question 1 of Problem 26, Petr Gregor, *Open problems booklet, Combinatorics, Algorithms, and Geometry Workshop 2024*, Dresden, printed pp. 48–49: https://tmuetze.de/papers/booklet24.pdf . The question asks for the exact value of the minimum total moved stack size on a path, for every target. The following theorem determines its sharp leading term uniformly in the target; the exact finite optimum is not claimed.

## Statement

Let P_n have vertices 0,...,n-1 and target t. Start with one cup at every vertex; a move takes all k>0 cups from a vertex to an occupied vertex at path distance k. Its weight is k. Write mu(n,t) for the least total weight of a sequence ending with all cups at t, and put a=t, b=n-1-t. All logs below are natural, and 0 log 0=0. Set

    lambda = 2 log(1+sqrt(2)).

**Theorem.** For every n>=1 and every t,

    log(a! b!)/lambda <= mu(n,t)
       <= (a log a+b log b)/lambda + 10(n-1).

In particular, uniformly in t,

    mu(n,t) = (a log a+b log b)/lambda + O(n)
            = n log n/lambda + O(n).

The leading coefficient is 0.5672963285532555 for natural logs, or log(2)/lambda = 0.3932198506786974 for n log_2 n (approximately). The same leading coefficient applies at either endpoint and the middle. This improves the two upper coefficients in the source booklet (1/2 for endpoint powers of 2; 2/(3 log_2 3) for central powers of 3).

## 1. Log-distance potential: unrestricted lower bound

Label every cup by its original position. The set of original positions in a pile at u contains u itself: once a vertex becomes empty it can never be reoccupied. Define

    Phi = sum over current occupied u, over original x in its pile:
                       ell(|x-u|),
    ell(0)=0, ell(d)=log d for d>=1.

Initially Phi=0. At completion Phi=log(a! b!). A move of a pile A of cardinality k from u to v (|u-v|=k) changes Phi by

    Delta = log k + sum_{x in A minus {u}} log(|x-v|/|x-u|).

Indeed v is occupied and hence is not an original label of a cup in A. The destination's old cups do not move. This formula applies to every legal move, not just moves supported on intervals.

We prove the sharp universal bound Delta <= lambda k. Translate/reflect so v=0,u=k. For k=1 the change is zero. For k>=2 the k-1 distinct positions other than u are drawn from all integers except 0,k (enlarging the allowed finite path can only increase the maximum). For x=k+j, j>=1, the ratio is (k+j)/j. For x=k-j, 1<=j<k, the ratio is (k-j)/j. Negative x has ratio <1 and cannot occur in a maximizing choice because infinitely many positive-side positions have ratio >1. Both displayed sequences decrease in j, so a maximum is attained by choosing the first r positive-side positions and the first l interior positions, with l+r=k-1. We can require l<=r: otherwise replace the last chosen interior position by the next unused positive-side position, whose index r+1<=l has strictly larger ratio. Thus l+1/2<=k/2.

Define f_+(x)=log((k+x)/x), f_-(x)=log((k-x)/x). The first is convex for x>0; the second is convex for 0<x<=k/2 (differentiate twice). Jensen's inequality on each unit interval centered at j gives

    sum_{j=1}^r f_+(j) <= integral_{1/2}^{r+1/2} f_+(x) dx,
    sum_{j=1}^l f_-(j) <= integral_{1/2}^{l+1/2} f_-(x) dx.

Empty sums/integrals are zero. On 0<x<=1/2, k>=1, k^2-x^2>=(3/4)k^2, so

    integral_0^{1/2} [f_+(x)+f_-(x)] dx
      >= log k + (1/2)log(3/4) + log 2 + 1
      > log k.

Consequently, putting z=(l+1/2)/k in (0,1/2],

    Delta <= integral_0^{kz} f_-(x) dx
                + integral_0^{k(1-z)} f_+(x) dx
          = k G(z),

    G(z)=(2-z)log(2-z)-2(1-z)log(1-z)-z log z.

G'(z)=log((1-z)^2/[z(2-z)]); G''(z)<0 on (0,1/2]. Its unique maximum is at z=1-1/sqrt(2). Writing w=1-z=1/sqrt(2), we have w^2=(1+w)(1-w), so G(z)=log((1+w)/(1-w))=lambda. This proves Delta<=lambda k.

Sum over the moves (even negative potential changes are allowed). Since total change is log(a! b!), every strategy has total weight at least log(a! b!)/lambda. The proof uses no structural assumption about move trees.

The local coefficient is sharp: for k tending to infinity take l the nearest integer to (1-1/sqrt(2))k, r=k-1-l, and use the k consecutive positions k-l,...,k+r in A. Riemann sums, or the binomial product below with Stirling, give Delta/k->lambda. Such a contiguous pile can be gathered legally by the upper construction of section 2, and the destination 0 stays occupied. Thus the local-potential constant cannot be decreased.

## 2. Optimal interval-subtree strategies and the upper bound

A successful move sequence defines a rooted tree on the original positions: each non-target vertex u has as parent the vertex v to which its pile moves when u becomes empty. The descendant count k at u equals the pile size on departure, so |u-v|=k. Conversely, every rooted tree with these equalities is a legal strategy when executed in postorder. Its weight is the sum of all nonroot subtree sizes (equivalently, sum of all vertex depths in this rooted move tree).

Call a strategy interval-subtree if the set of descendants including each vertex is a consecutive interval of original positions. Let F(m) denote the minimum interval-subtree cost on positions 0,...,m with target 0. Define F(0)=0. Exact restricted recurrence:

    F(m)=min_{0<=j<=floor((m-1)/2)}
              { m-j + F(m-2j-1) + 2F(j) },  m>=1.       (1)

Proof: the outermost root-child interval must be [j+1,m], of size k=m-j, and its root must be position k because it jumps to 0. This lies in the interval iff j<=floor((m-1)/2). Its left/right sides have lengths m-2j-1 and j. In an interval-subtree strategy the children of a target cannot straddle that target (they are intervals not containing it), so the two sides can be solved independently. The prefix [0,j] also costs F(j). This proves the lower bound within the restricted class; conversely choose any admissible j, gather the outer interval to k with the two recursive side strategies, move its k cups to 0, and solve the prefix using the recursive endpoint strategy. The intervals are disjoint except for the target; movements are permitted across empty vertices. Therefore (1) is exact in this class and all paths admit such a strategy. For general target t the minimum in this class is F(a)+F(b), and hence mu(n,t)<=F(a)+F(b). The equality for unrestricted strategies remains a separate question.

To prove the upper asymptotic, let q=sqrt(2)-1 and p=q^2=1-2q; log q=-lambda/2 and log p=-lambda. For m>=1 put s=m-1 and choose j=floor(q s). It is admissible. With x=s-2j,

    m-j + [x log x + 2j log j]/lambda
      <= m log m/lambda + 10.                          (2)

Here is a rounding bound. If s>=10, throughout the real interval from j to q s one has y>=0.3s and s-2y>=0.17s. Define

    R_s(y)=m-y+[(s-2y)log(s-2y)+2y log y]/lambda.

R_s'(q s)=0, R_s''(y)=(2/lambda)(1/y+2/(s-2y))<18/s. Thus R_s(j)<=R_s(q s)+9/s. At the real optimum, p+2q=1 and p log p+2q log q=-lambda(p+q)=-lambda(1-q), giving

    R_s(q s)=1+s log s/lambda <= 1+m log m/lambda.

The rounding error is <=0.9. For s<10, the displayed (2) also follows directly: m-j<=10 and x log x+2j log j<=s log s (with 0 log 0=0), since x+2j=s and each summand argument<=s. Therefore (2) holds for all m. By induction on (1), assume F(u)<=u log u/lambda+10u for u<m. The three recursive arguments have sum m-1, and (2) gives F(m)<=m log m/lambda+10m. Base F(0)=0. Applying this independently to the left and right sides proves the claimed upper bound.

Finally, log(a!)>=a log a-a for every integer a>=0 by comparing the sum of logs with the integral, and likewise for b. The two bounds differ by O(n), uniformly. Also a log a+b log b=(n-1)log(n-1)+O(n) by binary entropy. This proves the theorem.

## 3. Exact small instances and remaining question

Equation (1) evaluates F through m=M in O(M^2) integer operations and O(M) storage; it computes a constructive upper bound for every unrestricted instance. An independent exhaustive unrestricted subset recurrence computes D(S,t), the least weight of gathering one cup per position of S onto t in the ambient path metric:

    D({t},t)=0,
    D(S,t)=min_{nonempty A subset S-{t}, c in A, |c-t|=|A|}
                   (D(A,c)+|A|+D(S-A,t)).

This is exact by splitting off one root child in the move tree, and conversely using the two independent sub-strategies. For implementation it suffices to take A containing the least position of S-{t}, since exactly one root-child group contains that position. The recurrence permits arbitrary noncontiguous A and is not the restricted interval algorithm. The supplied checker compares both values for every target on n<=19 and checks the published n<=12 table. They agree in all these instances. This is diagnostic evidence, not proof of unrestricted equality for every n.

The open strengthening is mu(n,t)=F(t)+F(n-1-t) for all n,t, or another exact finite formula. The log-potential theorem is already a matching leading-order result without assuming that strengthening. A simple incremental potential using w_j=F(j)-F(j-1) fails on some noninterval subgroups; it cannot establish the exact formula without additional constraints. The subset DP alone is exponential and is not treated as a full answer to the booklet's exact-value question.

## Sources and priority

Original: CAG 2024 booklet Problem 26 Q1, printed p.48, https://tmuetze.de/papers/booklet24.pdf (indexed primary text gives exact question, upper bounds and n<=12 values; attempted PDF visual page retrieval failed in this session). The definitions and move-tree perspective agree with P. Fay, G. Hurlbert, M. Tennant, *Cup stacking in graphs*, Discrete Math. 347 (2024), 114097, https://doi.org/10.1016/j.disc.2024.114097 . P. Gregor et al., *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, https://doi.org/10.1016/j.disc.2024.114375 , proves existence of cup stacking and not this optimum. Scoped search on 2026-12-10 for exact problem title, minimum-weight cup stacking, path optimum and asymptotic found the booklet and existence results, no matching sharp coefficient. No exhaustive external priority claim; independent proof and priority review pending.
