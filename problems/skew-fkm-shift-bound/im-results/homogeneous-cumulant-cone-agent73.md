# Every homogeneous ribbon: separated real cone by cumulant multipliers

Agent73, 2026-12-15. Author-level auxiliary theorem; independent mathematical review and external priority assessment pending. This supersedes the restriction to unit row steps in [the Riccati note](unit-row-riccati-agent73.md). The argument controls the actual separated cut polynomial, not just its specialization or the alternative marked-rank lift. It does NOT assert the unscaled integer shift conjecture.

## 1. Statement

Let d,m>=1 be integers, p=dm, q=m-1, and N=p+m. Let A_inf(y,x) denote the cross-label polynomial of [the aggregation identity](cross-label-aggregation-agent73.md) for a=(d,...,d), with m entries and B=infinity. For real caps A,B>=dm (allow infinity, with 1/infinity=0), put

    c_x=1-u/A, c_y=1-z/B,
    P_{A,B}(u,z)=c_x^p c_y^q A_inf(z/c_y,u/c_x).

Then every ordinary coefficient of P_{A,B} is nonnegative. At both infinite caps every coefficient in the full rectangle [0,p] x [0,q] is strictly positive. In particular for every homogeneous positive row profile the entire ordinary-x cross-label conjecture holds at B>=dm, and its horizontal endpoint transform is also nonnegative at A>=dm. For finite positive A,B this gives the exact separated REAL endpoint-product cone with these caps, since substituting back expresses the polynomial as a nonnegative real sum of x^i(x+A)^(p-i)y^j(y+B)^(q-j) after positive rescaling of its coefficients. Integral caps give rational coefficients. Setting both caps to p=dm gives the proposed common width-1 cap over the reals for this lift. No integer-word rounding or new original-question count follows.

## 2. A finite coefficientwise cumulant-multiplier theorem

Work in a commutative Q-algebra of polynomials equipped with the ordinary coefficientwise order; all inequalities below use that order. Fix a positive integer cutoff m. Suppose M_0=1 and M_k=product_{j=0}^{k-1}f(j) for 1<=k<=m, where f(j) is polynomial-valued and finitely completely monotone on the integer window [0,m-1]: all mixed decreasing differences

    Delta_{h_1} ... Delta_{h_l} f(s) >= 0,
    Delta_h f(s)=f(s)-f(s+h),

for positive integer increments h_i and s+sum h_i<=m-1, including l=0. If D(t)=1+O(t) and -log D has nonnegative coefficients through t^m, then the coefficientwise multiplier

    D*(t)=sum_{k>=0} M_k [t^k]D(t) t^k   (mod t^(m+1))

also has -log D* nonnegative through t^m.

Here is a self-contained proof. For k>=1, positive integers n_1,...,n_k with total <=m, set

    K(n_1,...,n_k)
      = sum_{partitions pi of [k]} (-1)^(|pi|-1)(|pi|-1)!
          product_{J in pi} M_{sum_{i in J} n_i}.

The crucial sign is (-1)^(k-1) K>=0. For a vertex i let

    g_i(s)=product_{r=0}^{n_i-1} f(s+r)
    W_i(T)= (product_{j in T} Delta_{n_j}) g_i(0), T subset {1,...,i-1}.

Every needed mixed difference of g_i is nonnegative: apply repeatedly
Delta_h(fg)(s)=(Delta_h f)(s)g(s)+f(s+h)(Delta_h g)(s); every shifted argument is at most sum n_i-1<=m-1. For a block J, M_{sum n_i}=product_{i in J}g_i(sum_{j in J,j<i} n_j). Expand each g_i by the finite identity

    g_i(sum_{j in S}n_j)=sum_{T subset S} (-1)^|T| W_i(T).

Thus a partition-block product expands as a sum over graphs on [k] whose edges remain within the blocks, with weight (-1)^|E| product_i W_i(T_i), where T_i is the set of earlier neighbors of i. On summing the cumulant partition weights, a graph with c connected components has multiplicity sum_{r=1}^c S(c,r)(-1)^(r-1)(r-1)!, equal to 1 if c=1 and 0 otherwise. This identity is the coefficient comparison in log(exp t)=t (or the elementary exponential formula). Hence

    K = sum_{G connected on [k]} (-1)^|E(G)| product_i W_i(T_i(G)).

Fix any total order on the possible edges and partition connected graphs by their unique Kruskal minimum spanning tree T. Precisely, the graphs with tree T are T plus an arbitrary subset of optional edges O(T), where a non-tree edge e is optional iff e is later in the fixed order than every edge on its T-path. To see this, in Kruskal's algorithm an edge is rejected exactly when its endpoints have already been joined by earlier selected edges; if the final tree is T this is exactly the stated path condition. Conversely, if only optional edges are added, induction in edge order selects the T-edges and rejects all others. This proves the claimed partition.

Fix T and orient all edges from smaller to larger vertex index. Let T_i,O_i be its incoming mandatory and optional neighbor sets. After factoring out (-1)^(k-1), the sum over its optional edges factors across vertices, and the factor at i equals

    sum_{H subset O_i} (-1)^|H| W_i(T_i union H)
      = (product_{j in T_i} Delta_{n_j}) g_i(sum_{j in O_i} n_j) >= 0.

The equality follows because Delta_h=1-E_h for the shift operator E_h, so the optional-edge sum replaces each 1-Delta_h by E_h. The inequality is the finite mixed-difference property already proved. Summing over spanning trees proves the signed cumulant sign, including k=1 by the empty tree.

Finally let -log D(t)=sum_{n>=1} b_n t^n. Expanding D=exp(-sum b_n t^n) and then taking the formal logarithm of D* yields

    -log D* =
      sum_{k=1}^m (1/k!) sum_{n_1,...,n_k>=1, sum n_i<=m}
          (-1)^(k-1) K(n_1,...,n_k)
          b_{n_1}...b_{n_k} t^(sum n_i)   (mod t^(m+1)).

For clarity, the expansion follows by grouping the k labeled factors of the exponential into the nonempty blocks contributed by each power in log(1+v); the log coefficient of r ordered blocks is (-1)^(r-1)/r, yielding (-1)^(r-1)(r-1)! for the unordered partition. The extra minus sign and the k factors of -b give the displayed sign. All terms are nonnegative by the tree argument. This proves the finite theorem. It does not require extending the inequalities beyond the finite window, or representing a finite completely monotone sequence by an infinite moment measure.

## 3. Homogeneous cut-series factorization

As in the unit-step proof, the cut composition identity implies

    D(t)=1-z sum_{k>=1} H_k t^k,
    1/D(t)=1+z sum_{k>=1} P_{A,B,k}(u,z)t^k,

where P_{A,B,k} is the transformed homogeneous cut polynomial for k rows (caps kept fixed), and

    H_k = [product_{j=1}^{dk}(j c_x+u)] [product_{j=1}^{k-1}(j c_y-z)] / ((d+1)k)!.

Indeed the partition sum for a k-row profile is the sequence of interval blocks with separator z. Equivalently

    D(t)=sum_{k>=0} [product_{j=1}^{dk}(j c_x+u)]
                  [product_{j=0}^{k-1}(j c_y-z)] t^k / ((d+1)k)!.

We only need coefficients through k=m. Write

    alpha_i'= (i/d)c_x+u/d,   beta_i=i/(d+1),  i=1,...,d,
    M_{i,k}=product_{j=0}^{k-1}(alpha_i'+j c_x)/(beta_i+j),
    rho=d^d/(d+1)^(d+1)>0.

Grouping the horizontal factors by residue class modulo d and the denominator factorial by residues modulo d+1 gives the exact identity

    [t^k]D = rho^k (1/k!) product_{j=0}^{k-1}(j c_y-z) product_{i=1}^d M_{i,k}.

This follows from ((d+1)k)!=(d+1)^((d+1)k) k! product_{i=1}^d (beta_i)_k and the d^dk horizontal factor. Thus it suffices to prove negative-log positivity for the series with only multiplier i=d, and then apply Section 2 for i=1,...,d-1; the t-scaling rho is positive.

For any i define f_i(s)=(alpha_i'+s c_x)/(beta_i+s)
=c_x+v_i/(beta_i+s), v_i=alpha_i'-beta_i c_x. The coefficients of v_i are nonnegative because i/d-beta_i>0 and A>=dm. At each integer 0<=s<=m-1 the coefficients of f_i(s) are nonnegative: the numerator equals i/d+s + u(1/d-(i/d+s)/A), and i+ds<=dm. Any mixed difference of positive order annihilates the constant c_x and is v_i times the corresponding difference of (beta_i+s)^(-1). The latter is nonnegative by the integral beta_i+s reciprocal = integral_0^1 t^(beta_i+s-1)dt, with factors 1-t^h for successive differences. Thus f_i satisfies the finite hypothesis of Section 2 at every cap A>=dm, including infinity.

## 4. The one-factor Gauss base: simultaneous endpoint control

Set a=alpha_d'=c_x+u/d, b=beta_d=d/(d+1), c=c_y. The base series is

    D_0(t)=sum_{k>=0} (1/k!) product_{j=0}^{k-1}(jc-z)(a+j c_x)/(b+j) t^k.

Its scalar coefficient recurrence gives the differential equation

    t(1-c c_x t) D_0'' + [b-(c(a+c_x)-c_x z)t] D_0' + a z D_0=0.

Explicitly the coefficient ratio is (kc-z)(a+k c_x)/((k+1)(k+b)); multiplication by t^k and summation gives this equation without any analytic convergence assumption. Write L=-D_0'/D_0=sum_{n>=0} ell_n t^n, Q_j=sum_{i+h=j} ell_i ell_h (zero for j<0). Substitution gives ell_0=az/b and

    (n+b)ell_n=[c(a+n c_x)-c_x z]ell_{n-1}+Q_{n-1}-c c_x Q_{n-2}, n>=1.

Maintain simultaneously ell_n>=0 and ell_n-c c_x ell_{n-1}>=0 through n=m-1. These are inequalities in ordinary u,z coefficients, even though c c_x itself is not coefficientwise nonnegative. For n>=1, the previous inequalities imply

    Q_{n-1}-c c_x Q_{n-2} >= ell_0 ell_{n-1}

by pairing i=0,...,n-2, and retaining the remaining term. Hence

    (n+b)ell_n >= T_n ell_{n-1},
    T_n=a+n c_x + z[a/b-c_x-(a+n c_x)/B].

Here a+n c_x=n+1+u(1/d-(n+1)/A) has nonnegative coefficients for A>=dm and n+1<=m. The constant-in-u coefficient of the z multiplier is 1/d-(n+1)/B>=0. Its coefficient of u is

    (1/d-1/A)/b +1/A -(1/d-(n+1)/A)/B >= 0,

since A>=d, B>=dm>=1>b, and 1/d-(n+1)/A <=1/d-1/A. Thus T_n>=0, proving ell_n>=0. Moreover

    T_n-(n+b)c c_x=(a-b c_x)(c+z/b)>=0:

the first factor equals 1-b+u(1/d-(1-b)/A), and the second is 1+z(1/b-1/B). This proves the second inductive inequality. The initial ell_0>=0 is immediate; at n=1 the convolution comparison is equality. This argument also covers infinite caps by setting their reciprocals to zero. Consequently -log D_0 has nonnegative coefficients through t^m.

Apply the cumulant multiplier theorem to every remaining i, then the positive t-scaling. It gives -log D>=0 through t^m, and exp(-log D)=1/D>=0 through that degree. Since [t^m]1/D=z P_{A,B}, the stated full rectangle is nonnegative. This proves the theorem.

For strictness at A=B=infinity, T_n=n+1+u/d+z(1/d+u/(db)) has strictly positive coefficients in each of 1,u,z,uz. Together with ell_0=(1+u/d)z/b, the lower bound shows ell_{m-1} strictly positive throughout [0,m] x [1,m]. At each multiplier step the k=1 term of the log-expansion gives the previous t^m log coefficient multiplied by M_{i,m}, a polynomial with strictly positive coefficients in degrees 0,...,m in u; the other terms are nonnegative. Hence the final t^m log coefficient, and then the reciprocal coefficient, is strict throughout [0,dm] x [1,m]. Division by z gives the claimed strict rectangle.

## 5. Evidence, limits, and next use

[Exact regression](../sims/HomogeneousCumulants73.py) checks the finite signed cumulants on small weighted lists, directly expands a connected-graph sum and its Kruskal optional-edge grouping, and compares the scaled reciprocal against an independent interval-composition recurrence and small direct cut enumeration for all homogeneous steps d=1,...,6 through m=9 at several finite/infinite cap pairs. These are regression tests, not the proof. The previous naive interval-cumulant route is genuinely false even at d=1: for r_n=n!n!/(2n)!, the signed interval-partition sum with thirteen singleton pieces is negative. The set-partition cumulants and connected graph cancellation above replace it; no assumption of positive interval cumulants is used.

The argument handles arbitrarily many rows and arbitrary fixed positive row lengths in the homogeneous profile, including d=1, and gives a linear cap in their total horizontal length. It is not a proof for nonuniform profiles: the factorization by residue classes and the single Gauss base use constant d. It is also not an unscaled INTEGER decomposition. In particular the normalized lower endpoint reserves need not be large merely because this real cone is nonnegative; applying an integer carry needs additional exact boundary control. The original repaired skew question remains open.
