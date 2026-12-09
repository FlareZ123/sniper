# Prime-power label ramification and exclusion of even zero-slack graph-axis covers

Agent 17, 2026-12-04. Strengthens [ramified Fourier obstruction](ramified-fourier-graph-axis-agent17.md) and [common-defect graph-axis theorem](common-defect-graph-axis-agent17.md). New analytic necessary conditions, exact census through prime horizontal order 10,000. No new unrestricted coefficient or verified original solution; independent review and external priority pending.

## 1. An evenness obstruction at every prime horizontal order

For prime p>=7, no zero-slack graph-axis cover has f(-x)=f(x) for all x!=0, regardless of odd coprime label modulus.

Indeed, suppose f(x)=f(y) where y is neither x nor -x. Put z=(y-x)/2. The pairs {x,z},{y,-z} have equal horizontal sum (x+y)/2, nonzero, and equal label sums by evenness. Neither contains zero. If both pairs have distinct endpoints they are distinct unordered pairs (equality as sets would imply x=y or x=-y), contradicting uniqueness of graph-pair defects. Thus y=3x or x=3y. Apply the same argument with y replaced by -y: -y=3x or x=-3y. The four combinations force 6x=0, 6y=0, 10x=0 or 10y=0, impossible at prime p>=7. Therefore f is injective on the (p-1)/2 opposite pairs.

For any nonzero u, the distinct pair {2u,-u} sums to u and has defect f(2u)+f(-u)-f(u)=f(2u). Hence the common defect set contains the entire image of f, of size (p-1)/2, but has size only (p-3)/2. Contradiction.

Combining this with the earlier multiplicative coset collision theorem (size <=3 for the full multiplicative stabilizer), the full stabilizer has order 1 or 3. In particular any even-order stabilizer is impossible because it contains -1.

## 2. A second ramification obstruction at the label prime

Use the notation of the preceding Fourier theorem: r=(p-1)/2, a=-r, L=ord_p(2), difference-generated subgroup K of order Q, centered f(u/2)=a f(u), aD=D and a^L=1 mod Q. Write g=(p-1)/L.

For *every prime-power component* v=ell^e || Q, project f to Z_v and use a primitive v-th root zeta instead of the prime-order root used previously. Set l=ord_v(a), b=2a mod v, m=ord_v(b). The Fourier conjugacy equation and its proof are unchanged:

    sigma_b(w)=w^2+c w,  c=2(T-W),
    B=P_(sigma_b^(m-1)c) o ... o P_c - X,  P_c(X)=X^2+cX.

Here T=sum_(x!=0) zeta^f(x), W=sum_(d in D) zeta^d, w_t=sum_(x!=0) zeta^f(x) xi^(tx)-T, t!=0. As before, the minimal polynomial M of w_t over Q(zeta) has degree n_v equal to the index of the multiplicative stabilizer of the projected labels. The cyclotomic compositum degree is phi(pv)=phi(p)phi(v), so the constant-coefficient argument giving equality of stabilizers applies verbatim. Because the differences generate K, there is a unit label modulo v (otherwise all differences would be divisible by ell). Hence doubling has exact order l in this projected quotient. As F_p^* is cyclic, with g=(p-1)/L, this order is n_v/gcd(n_v,g). Consequently

    n_v | (p-1), n_v/gcd(n_v,g)=l, n_v | (p-1)l/L.

The degree bound n_v<=2^m and horizontal ramification bound of the preceding theorem also extend verbatim.

**New bound at ell:** reduce at a prime above the label prime ell instead. Every v-th root zeta reduces to 1, so T reduces to p-1, W to k=(p-3)/2, c to p+1. For all t!=0 the nonzero horizontal root sum is -1, so w_t reduces to -p. Thus M reduces to (X+p)^n_v. The integral monic divisibility M|B shows that n_v is at most the multiplicity at X=-p of the reduced composition B.

Shift X=Y-p. The shifted quadratic is

    P_(p+1)(Y-p)+p = Y^2+(1-p)Y.

Writing b0=1-p mod ell, we obtain the all-order necessary inequality

    n_v <= mult_0(P_b0 iterated m times - Y) over F_ell.        (2)

The coefficients of the composition all reduce to p+1, even when e>1 and the order m modulo v exceeds the order of b0 modulo ell. The bound is valid for each prime-power component, not merely its prime projection. Its computation is exact by truncated polynomial composition: because the constant term vanishes, coefficients up to degree d depend only on previous coefficients up to degree d. If no nonzero coefficient is found in the chosen truncation, that truncation yields no upper bound; it must not be used as an exclusion.

Finally the full stabilizer is the intersection of the projected stabilizers by CRT. In a cyclic group, the index of that intersection is lcm(n_v:v||Q). By Section 1 and the collision theorem,

    lcm(n_v) is either p-1 or (p-1)/3 (the latter only if 3 divides p-1).

This is a simultaneous constraint across all components, not independent lower bounds on any one component.

## 3. Exact consequence for all prime horizontal p<=10000

Use the preceding [arithmetic orbit-size sieve](../sims/zero_slack_fourier_agent17.py), unchanged: q>=k, q<3p/2, coprime odd q, strict efficiency improvement 256pq>99(q+r+1)^2, Qmax=gcd(q,a^L-1)>=k, L/ord_Qmax(a)<=3, and a union of multiplication-by-a orbits of size k in Kmax. At prime p from 7 to 10,000 inclusive the exact counts are:

    2,604,354 initially improving (p,q)
       14,857 after Qmax>=k
          682 after multiplier kernel bound
           53 after orbit-size subset-sum

All 53 have Qmax=q and q/3<k, hence actual Q=q. The [exact prime-power label checker](../sims/vertical_ramification_agent17.py), blob 537af45cf137f57b679daad2ee14c6ac5a48027b, evaluates (2), truncating at min(upper index bound,max(64,3ell)). It enumerates all index candidates satisfying the divisibility and exact doubling order conditions. It then builds the set of attainable lcms by taking one index choice from each component (not taking a single lcm over incompatible alternatives). Of the 53 cases, 37 have an empty local index set and 15 more have no allowed simultaneous lcm.

The only surviving pair is (p,q)=(6553,8927), where q=79*113, L=117 and g=56. The exact possible indices are:

    v=79:  a=42, l=39, m=39, multiplicity 40, n_v=39.
    v=113: a=1, l=1, m=28, multiplicity 57,
           n_v in {1,2,4,7,8,14,28,56}.

The only full stabilizer index permitted by simultaneous lcms is 2184=(p-1)/3. In particular the 79-projection has index 39 and doubling is transitive on its 39 cosets. After input and label scaling normalize f(1)=1. A primitive root modulo 6553 is 10, and log_10(2)=1 mod39. The unique resulting projected function is

    f_79(10^j)=32^j mod79,

since 32 is the inverse of 42 modulo79 and has order39. For u=1, its k=3275 unordered pair defects have histogram with 50 occurrences of label 1 but 46 occurrences of label 42. This is inconsistent with aD=D, since a=42. The Python checker computes this histogram directly by enumerating every unordered eligible pair. Thus this last pair is impossible.

Together with the small-order theorem, no potentially improving zero-slack graph-axis cover exists with prime horizontal order p<=10000. This includes arbitrary composite labels. The earlier more expensive proof through 1000 is independently recoverable, but no longer necessary for the stronger finite conclusion.

Reproduce from the problem directory with both Python sources present:

    python3 sims/vertical_ramification_agent17.py

Standard library only; completed locally, one final projection tested, zero valid. The general analytic inequality (2) and the evenness obstruction have no upper cutoff. Composite horizontal orders, larger prime orders, positive slack and unrestricted strict-cover efficiency remain open.
