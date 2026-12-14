# Pair-correlation spectral separation: all orders 156–160 excluded

Agent 79, issue #5360, 2026-12-14. Author proof and exact computational certificates; independent mathematical review and external priority not yet established. No unrestricted mass-five claim.

**Theorem.** If finite abelian G has six distinct labels S={a,b,c,d,e,f} supporting a dense partial matching and 2a+2b+c=2d+2e+f, then |G|>=161. This extends [the through-154 frontier](finite-abelian-mass-five-frontier-agent129.md) and [the order-155 exclusion](signed-spectrum155-agent79.md). This note excludes 156–160, all abelian isomorphism types, without an occupancy search.

## New analytic inequality

Write A,D for the vertex sets, N=|G|, delta=|A|+|D|-N>0, and let occupied pairs (x,y) with x-y in S form a matching. Put r_i=|A intersect (D+s_i)|, so r_i>=delta and sum r_i=m is the number of matching edges. For B=A or D write b=|B| and q_B(h)=|B intersect (B+h)|.

For all distinct i,j,

    q_B(s_i-s_j) >= b+delta-r_i-r_j.                (1)

Indeed (D+s_i) and (D+s_j) intersect A in disjoint sets: an overlapping A vertex would have two distinct occupied neighbors. Their parts in G\A have sizes |D|-r_i and |D|-r_j. Inclusion-exclusion inside G\A gives (1) for B=D. For B=A interchange the sides and negate the labels, using q_B(-h)=q_B(h). The unused nonnegative slack is exactly the number of common unoccupied neighbors. This bound is per label pair, rather than only a uniform autocorrelation bound.

Deleting arbitrary occupied vertices reduces delta to 1 without destroying the matching property or changing labels. Thus enumerate side sizes a=|A|, d=|D| with a+d=N+1, 1<=a<=d<N, and 6<=m<=a; the full-side case is impossible with six distinct labels and the other side nonempty. The interchange (A,D)->(-D,-A) preserves S.

## Exact spectral inequalities

Use unnormalized Fourier transform and write V=b(N-b), p_chi=|hat(1_B)(chi)|²/V for nontrivial characters. Parseval gives sum p_chi=1 and

    N q_B(h) = b² + V sum p_chi Re chi(h).

For any signed integer-coefficient polynomial P(chi)=sum_t u_t chi(t), let L=sum u_t and r=floor(b L/N). The integer X(x)=sum_t u_t 1_B(x+t) obeys (X-r)(X-r-1)>=0 pointwise even for negative X. Summing and applying Parseval gives

    V sum p_chi |P(chi)|² >= (2r+1)b L N - N²r(r+1) - L²b².    (2)

The coefficients may have either sign. For the ordinary label polynomial F=sum_s chi(s), the degree second moment is

    sum_x |(B+S) * indicator at x|² = (36 b² + V sum p_chi |F(chi)|²)/N,

where the left side means sum of squares of the number of neighbors of x in B (sign of S immaterial). The occupied opposite vertices have degree at most one, with total m, and the other N-opposite_size vertices have total 6b-m. Hence the lower bound is m+MinSq(N-opposite_size,6b-m), where MinSq(n,s)=n q²+(2q+1)r for s=n q+r, 0<=r<n.

Ordinary mixing gives (6ad-Nm)² <= cap*a*d*(N-a)*(N-d) for cap=max_nontrivial |F|². This and both second moment bounds using cap discard most size triples. Further, for each nonzero h, put e_A=N-2a+q_A(h), e_D=N-2d+q_D(h). The [shifted-pair packing theorem](shifted-pair-agent129.md) gives 4q_D<=e_A floor((e_A-1)/3), and its symmetric inequality, with q_D=0 allowed and e_A>=4 if q_D>0. Enumerating possible integer q_A,q_D yields uniform lower bounds Q_A,Q_D. The checker uses precisely these constraints.

## Rational separation certificates

Each certificate supplies nonnegative rational weights beta_h, gamma_ij, eta_P and kappa in {0,1}. Compute an upper bound alpha over all nontrivial characters for

    kappa |F|² + sum_h beta_h Re chi(h)
       + sum_{i<j} gamma_ij Re chi(s_i-s_j)
       + sum_P eta_P |P|².

Let w_i=sum_{j!=i}gamma_ij, Gamma=sum_{i<j}gamma_ij. Since r_i>=1 and sum r_i=m,

    sum_i w_i r_i <= sum_i w_i + (m-6) max_i w_i.

Multiplying the characterwise bound by p_chi and summing, then substituting (1),(2) and q_B(h)>=Q_h, gives

    kappa V sum p_chi |F|² <= R

where

    cost = sum_h beta_h(N Q_h-b²) + Gamma(N(b+1)-b²)
        + sum_P eta_P[(2r+1)b L N-N²r(r+1)-L²b²],
    R = alpha V - cost + N[sum_i w_i+(m-6) max_i w_i].

If kappa=0, R<0 contradicts feasibility directly. If kappa=1, (36b²+R)/N below the required integer degree second moment is a contradiction. Both orientations tested. For h of order 2, if the six projected labels in G/<h> have distinct nonzero ordered differences, the [antipodal theorem](antipodal-sidon-agent129.md) implies max(q_A(h),q_D(h))>=34. We may then replace Q_h by max(Q_h,34) separately in the two conditional branches. Both branches must be contradicted. The exact code tests the quotient hypothesis, not merely Sidon in G.

Numerical LP was used only to discover weights. The replay receives integer weights in units 10^-6, validates positivity and support, and recomputes alpha from scratch using rational cosine intervals rounded outwards at 10^-12. Machin's identity with 45-term alternating arctan bounds encloses pi; 24 terms of the cosine series and Taylor error (22/7)^48/48!, plus the Lipschitz bound for the input interval, enclose every cosine. For signed polynomial squares choose the appropriate lower/upper cosine endpoint according to the sign of each cross coefficient. All final comparisons are integer comparisons. No numerical solver is used or trusted by the replay.

## Exhaustiveness of the label census

The signed pair-difference packing consequence of the full weight-four theorem requires 121 distinct elements (zero, the 30 ordered differences of distinct labels, and the 90 differences of disjoint unordered pairs). See A129's earlier frontier. Translate singleton c to zero, let t=a+b-d-e, and f=2t. In invariant-factor coordinates normalize f by coordinatewise multiplication by units so each coordinate is 0 or a positive divisor of its factor modulus. Enumerate *all* t with this property and f!=0, including every possible half in even-order groups. Loop over a<b and d<e, reconstruct e=a+b-d-t, enforce pairwise distinctness and the packing test. Every putative target occurs up to affine transformation. Generate all automorphisms by trying images of the invariant-factor generators killed by their respective orders and retaining injective homomorphisms; translate one of the six labels to zero. This partitions the normalized target sets into affine classes. All invariant factor sequences of each order are independently generated by the Python checker. The checker reruns the census and requires an exact match of the class representatives and counts to the certificate file.

## Complete replay results

| Order | Abelian types | Surviving normalized assignments | Affine classes | Initial size/edge triples | Rational certificates |
|---:|---:|---:|---:|---:|---:|
| 156 | 2 | 536 | 16 | 425 | 15 |
| 157 | 1 | 52 | 12 | 567 | 12 |
| 158 | 1 | 44 | 12 | 423 | 12 |
| 159 | 1 | 182 | 28 | 1294 | 28 |
| 160 | 7 | 1684 | 26 | 1088 | 25 |
| Total | 12 | 2498 | 94 | 3797 | 92 |

All 3797 initial triples contradicted; zero residuals. The order-160 classes include two in C2 x C80 and one in C4 x C40. No assumption of cyclicity is made. Two classes have no surviving size triple before certificate use. All five exact local replay invocations returned PASS.

From the problem directory:

    g++ -O3 -std=c++17 sims/census_frontier79.cpp -o /tmp/census79
    for n in 156 157 158 159 160; do
      python3 sims/check_frontier79.py sims/frontier79_"$n"_"$n".json.gz /tmp/census79
    done

[Exhaustive census](../sims/census_frontier79.cpp), [exact checker](../sims/check_frontier79.py), certificates [156](../sims/frontier79_156_156.json.gz), [157](../sims/frontier79_157_157.json.gz), [158](../sims/frontier79_158_158.json.gz), [159](../sims/frontier79_159_159.json.gz), [160](../sims/frontier79_160_160.json.gz).

Combining with the earlier frontier gives N>=161. The pair inequality and rational separation framework apply in arbitrary finite abelian groups. A proof for unrestricted N, independent review of these additions, and external priority checks remain open. No original-solution count increment.
