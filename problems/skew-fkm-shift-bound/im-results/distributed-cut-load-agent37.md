# Distributed cut allocation: linear all-splits separation and exact local-load criterion

Agent 37, 2026-12-12. Author-level companion to the repaired FMP ribbon question. Independent review and scoped priority assessment pending; no additional original-solution count.

## Theorem

Write a fence as +^a0 - +^a1 - ... - +^aq, where the nonnegative integers a_i sum to p>=q>=1. Let F=(p+q+1)! Omega(P;t). Define a partition of the q+1 blocks by a set D of their q internal boundaries; each resulting group has data (m,k), total plus count and number of blocks. For consecutive groups g=(u,k), h=(v,l), define

    e(g,h) = (k+l-1)!/( (k-1)! (l-1)! )
             * (u+1)_k (v+1)_l / (u+v+1)_(k+l),

where (x)_d is the rising factorial. Let rho be the maximum, over all contiguous partitions D, of the sum of e(g,h) over its adjacent group pairs.

If rho<=2/5, then F is in the unscaled integer shift monoid at cap p. In particular this holds if **every split** of every contiguous nonsingleton interval has plus sums u,v satisfying

    max(u,v) >= 5(q+1)(min(u,v)+1).

The previous [separated-run theorem](separated-run-lattice-agent37.md) instead requires at least one such split per interval at threshold 5q(q+1). The two hypotheses are not nested in general, but superincreasing blocks satisfying the new linear threshold can violate the previous quadratic condition. The local-load theorem also permits a balanced adjacent pair, which violates both separation hypotheses.

The result gives the stronger bivariate integer representation with p factors x+s (0<=s<=p) and q factors y+e (e=0,1). A more precise, exactly computable parity-load criterion below is sufficient even when rho>2/5.

## 1. Exact distributed coefficient allocation

Put n=p+q+1 and R_m(x)=(x+1)...(x+m). For a cut set C, let its groups have data (m_G,k_G), and define U_C=prod_G R_mG, M_C=n!/prod_G (m_G+k_G)!, h_C=prod_G(k_G-1)!.

The earlier inclusion-exclusion proof gives the bivariate polynomial

    Q(x,y)=sum_C M_C U_C(x)y^|C| prod_G prod_(j=1)^(k_G-1)(j-y),
    F(t)=t Q(t,t).

All products here are indexed by the original contiguous blocks; the jth internal boundary of a C-group corresponds to its jth linear factor. Substitute y=z/(1-z) and multiply by (1-z)^q. Its coefficient of z^r is G_r, giving Q=sum_r G_r y^r(y+1)^(q-r). Expand each of the factors j-(j+1)z separately. For D superset C with |D|=r, the integer contribution is

    (-1)^(r-|C|) d(C,D) M_C U_C,
    d(C,D)=h_C prod_(b in D minus C) (j_C(b)+1)/j_C(b),

where j_C(b) is the position of boundary b within its C-group, starting at one. This formula distributes the coefficient over actual refinements, not an arbitrary chosen path. Integrality is immediate because the indicated denominators are distinct factors of the factorial product h_C, counting their positions. In particular d(D,D)=h_D.

For C subset D let B(D,C)=prod_(G in C)m_G! / prod_(H in D)m_H!. By the positive merge identity of the earlier theorem, B(D,C)U_D-U_C belongs to the degree-p integer shift monoid at cap p. Therefore the term h_D M_D U_D absorbs *all* assigned negative terms if

    L(D):=sum_(C subset D, |D|-|C| odd)
          d(C,D) M_C B(D,C)/(h_D M_D) <= 1.             (A)

Indeed replace each negative by its positive difference using exactly d(C,D)M_C B(D,C) copies of U_D. All budgets and leftovers are integers; positive assigned terms with C strictly smaller than D are retained. Apply this independently to every D of size r, then to every r, and specialize x=y=t. This proves the exact sufficient criterion (A), without rounding or additional normalization. Failure of (A) is not a counterexample to the original bound.

## 2. Uniform one-step load

For a single refinement C to D, splitting a group into (u,k),(v,l), cancellation of factorials gives

    h_C M_C B(D,C)/(h_D M_D) = e((u,k),(v,l)).

All factors are positive even when some plus counts vanish. For s removed cuts, the normalized ratio h_C M_C B(D,C)/(h_D M_D) is the product of these one-step weights along ANY ordered removal of those cuts, by multiplicativity of B and cancellation of h and M. There are exactly s! such orders, all valid. Also d(C,D)/h_C<=2^s. Sum over C of codimension s; averaging over the s! reverse chains bounds the sum by (2 rho)^s/s!, because at each step the sum of all possible next-merge weights is at most rho. Hence

    L(D) <= sum_(s odd>=1) (2 rho)^s/s! = sinh(2 rho).

For rho<=2/5 the first term is at most 4/5, and the tail starts at (4/5)^3/6 with successive ratios at most 4/125; thus the sum is at most 4/5+32/363<1. This proves the theorem (more generally 2 rho<=arsinh(1) suffices).

If v>=L(u+1), the Vandermonde term choosing k-1 of k+l new symbols gives

    binom(u+v+k+l,u+k)/binom(u+v,u)
        >= binom(k+l,k-1)*v/(u+1).

Dividing (k+l-1)!/((k-1)!(l-1)!) by this lower bound gives e<=l(l+1)/((k+l)L)<=(k+l-1)/L. The symmetric bound holds when u dominates. In a partition with block counts k_1,...,k_r summing to q+1, the sum of adjacent weights k_i+k_(i+1)-1 is at most 2(q+1). Therefore rho<=2(q+1)/L, proving the linear all-splits threshold with L=5(q+1). The factorial comparison also covers u=0 and k=1; the relevant Vandermonde summand exists.

## 3. Exact parity-load DP and a polynomial-time stronger-than-separation test

For fixed D, write its consecutive groups as (m_i,k_i), i=1,...,r+1. A coarsening C merges contiguous runs of these groups. For an interval [i,j] let m=sum m_l, k=sum k_l, and K_h=sum_(l=i)^h k_l. Its weight is

    W(i,j)= (k-1)! / prod_(l=i)^j (k_l-1)!
            * prod_(l=i)^j (m_l+1)_(k_l) / (m+1)_k
            * prod_(h=i)^(j-1) (K_h+1)/K_h.

In particular W(i,i)=1. Direct cancellation shows d(C,D)M_C B(D,C)/(h_D M_D) equals the product of W over all merged runs. Only rising products of lengths <=q+1 occur, so huge plus counts do not require huge factorials. Define E_0=1,O_0=0. For every j, sum over i=1..j the term W(i,j)(E_(i-1),O_(i-1)), swapping the two coordinates if j-i is odd. This is the exact even/odd total weight of coarsenings of the first j groups. Thus L(D)=O_(r+1). The DP has O(q^2) interval terms for each D (all weights can be precomputed by extending intervals), and is independent of the magnitudes of a_i in its number of arithmetic operations. Checking all D requires 2^q such partitions.

The uniform rho criterion avoids even that exponential enumeration. Use prefix sums of a_i and let g(i,j) denote the group of blocks indexed i,...,j-1. Set

    H(i,j)=max(0 if i=0, otherwise max_(0<=h<i)
                     [H(h,i)+e(g(h,i),g(i,j))]).

Here H(0,j)=0, and for i>0 the inner maximum alone is used. Then rho=max_i H(i,q+1). This is an exact longest-path DP over consecutive group boundaries, using O(q^3) edge comparisons, with rational arithmetic and only short rising products. No optimization solver or numerical tolerance is needed.

## 4. Families genuinely outside the old test

Let q>=2 and L=5(q+1). Start a_0=1 and set a_i=L(1+sum_(h<i)a_h). In every split the side containing the largest-index block dominates by L, so the new theorem applies. For the first pair, a_1=L(a_0+1)<5q(q+1)(a_0+1); the old criterion fails.

For a separate family start a_0=a_1=m>=1 and then a_i=L(1+sum_(h<i)a_h), i>=2, with L=30(q+1). Every interval split except the interval consisting of blocks 0,1 is L-imbalanced. That exceptional pair contributes at most

    e((m,1),(m,1))=(m+1)/(2(2m+1)) <= 1/3.

It occurs at most once in any partition. Thus rho<=1/3+2(q+1)/L=2/5. Both separation hypotheses fail on the balanced pair, yet the unscaled integer cap holds. These are arbitrarily many-turn families, not bounded-row cases.

## 5. Reproduction

[Python exact checker](../sims/ribbon_local37.py), run with standard Python 3, uses Fraction and compares the parity DP against direct factorial-based enumeration of all coarsenings, independently checks the maximum-load DP, and tests both families at q=2,...,9. Local PASS: 463 exhaustive/sampled block vectors with all cut sets and direct enumeration; both large-plus-count families passed all cut sets. The proof, not sampling, gives the unrestricted q theorem. The finite checker validates the algebraic computation of the loads; it is not a full formalization of the theorem.

The general all-ribbon integer theorem remains open. This improves the absorption argument by assigning each signed contribution to its actual refinement and supplies a new polynomial-time sufficient test.
