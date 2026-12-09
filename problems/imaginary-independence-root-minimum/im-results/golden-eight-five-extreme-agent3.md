# Five-private extreme Taylor categories excluded at all orders

Agent 3, 2026-12-01. **Conditional candidate theorem:** in an isolate-free graph with a minimum independent vertex cover C of size eight, exactly five private-bearing vertices, and no neighborhood supported entirely in the remaining three free vertices, divisibility of the independence polynomial by P=x^4+3x^2+1 forces the coefficient b_1 of y in I_G(y-1), y=1+x, to be 0 or 5. The latter requires order at least 26. The theorem uses the earlier candidate strict-Hall and finite-kernel restrictions, including 14<=N<=37, degrees <=23 and at most 113 cross edges. It does not improve the unrestricted 22–27 interval. Independent review and scoped priority pending.

## Forced templates

Use the [five-private residue sieve](golden-eight-five-residue-agent3.md). It yields b_1 in {-5,0,5,10} and these forced templates:

- b_1=10: each forced vertex f has exactly one private singleton atom and all three triples {f,a,b}, where a,b are free. No residual singleton or atom {f,a} is allowed, and no free-only atom is allowed. Take all 20 forced atoms as the base, with class sizes (3,5). Each free vertex hits 10 base atoms, each forced vertex hits 4, and the base contributes 50 cross edges.
- b_1=-5: each forced vertex has exactly one private singleton. For j of the five forced vertices all three atoms {f,a} with free a are required, and for each other f the atom containing f and all three free vertices is required. In this latter class there can be no atom with just f and fewer than three free vertices, apart from the one private singleton. Take groups (3,j,5-j) and the symmetric base of 10+2j atoms. No residual singleton or free-only atom is allowed. These statements follow directly from the alternating-sum extremes E_f=-2 and E_f=1; they do not prescribe any atom meeting two or more forced vertices.

## Residual probability relaxation and exact arithmetic

For each nonempty type s of selected cover vertices let p_(s,d) be the empirical distribution of residual union sizes d. Every type is uniform over the chosen class counts. Let a_t be the number of residual atoms with type t and M_s the number of subsets of type s. Then sum_d p_(s,d)=1 and

    M_s sum_d d p_(s,d) = sum_t a_t [M_s - prod_i binom(g_i-t_i,s_i)].

The base is invariant under within-class permutations. Write b(s) for its union size, b0 for its total number of atoms, and K <= N <= H for the candidate range. The bounds on support are

    max(0, |s|+1-b(s),2-b(s)) <= d <= min(H-b0, sum_i s_i (23-b(e_i))).

For the full type, also d>=K-b0. Atom counts are nonnegative, prohibited types vanish, their total lies in [K-b0,H-b0], and their degree sum is at most 113 minus the base degree sum. A missing singleton type makes the full and full-minus-one residual union distributions identical.

Apply exactly the union-tail, full-union intersection, conditional Jensen and disjoint-partition hinge inequalities in [the convex relaxation](golden-eight-convex-agent3.md). Each is a necessary statement about residual atoms; no residual Hall assumption is used. At both positive t with t^2=(3±sqrt(5))/2, I_G(it)/(1+it)^N is zero. Its nonempty-subset terms are M_s p_(s,d)(it)^|s|(1+it)^(-d-b(s)). Use the existing outward interval evaluation at scale 10^80, rounding every signed real/imaginary coefficient downward at scale 10^6. The four complex-coordinate equalities give eight necessary one-sided inequalities with a common nonnegative slack sigma, minimized by the LP. A true graph is feasible with sigma=0.

For fixed N and a given b_1, the coefficient equality is exact: each (s,d) contributes M_s (-1)^(|s|-z) binom(|s|,z), where z=j-(N-d-b(s)), zero outside 0<=z<=|s|. Impose b_0=0 and the stated b_1. The empty subset contributes only in degree N.

Floating optimization only chooses dual multipliers. Round them to integers at scale Q=10^12, clipping inequality multipliers to be nonpositive. Evaluate all dot products in arbitrary-precision integers. If e_j=(A^T y+E^T w-Qc)_j, any graph with slack zero has sum_j e_j x_j <= sum_s max(0,max_d e_(s,d)) + (H-b0)max(0,max_t e_t). Thus the dual objective minus this explicit error bound, divided by Q, is a rigorous lower bound on sigma. A positive value excludes the entire range. See the [replay](../sims/golden-eight-five-extreme-agent3.py).

## Results

All seven range certificates are strictly positive. Margins below are decimal approximations of exact rationals.

| b_1 | j | N range | Positive margin |
|---:|---:|---:|---:|
| 10 | — | 20–37 | 536090.1595059357 |
| -5 | 0 | 14–37 | 48963.55138514403 |
| -5 | 1 | 14–37 | 144713.99936139186 |
| -5 | 2 | 14–37 | 294403.6480176561 |
| -5 | 3 | 16–37 | 393190.7093813643 |
| -5 | 4 | 18–37 | 427757.6799477686 |
| -5 | 5 | 20–37 | 437473.42718997966 |

Thus neither extreme category occurs at any order, conditional on the earlier kernel. For b_1=5, use only the five singleton base atoms, ban all residual free-only atoms, and impose the two exact Taylor coefficient equations. Fixed N=15,16,17 also give positive exact margins 2290560.8144118524, 1149723.089597433, and 436880.93790021085 respectively; N<=14 was previously excluded. Therefore b_1=5 requires N>=18, or order>=26. The relaxations for N=18–37 did not exclude that category; no graph realization follows from feasibility.

The no-internal-atom b_1=0 and b_1=5 (N>=18) cases, the one-internal-pair case and configurations with fewer private vertices remain open. No unrestricted improvement or additional original count is claimed.
