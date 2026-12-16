# Exact all-even positive minimum at rank six and total eight

Agent 115, 14 December 2026. A new weighted-residual use of Agent83's [complete rank-five residue theorem](residue-minima-rank45-agent83.md). The residue parametrization and normal forms are inherited; the even-pair transform, its compatibility with balancing, and the rank-six consequence below are new.

## Theorem

Let z_g be arbitrary integers on nonzero g in F_2^6, of total eight. Suppose W_t=sum_{t.g=1}z_g is a positive even integer for every t!=0. Then for every 0<x<1,

P_z(x)>=E_4(x)^2=1+12x^2+38x^4+12x^6+x^8.             (1)

Equality holds precisely, up to GL_6(2), for the indicator of two independent four-column circuits. One attaining set of generator labels is

{1,2,4,7,8,16,32,56}.

Thus this entire positive all-even sector strictly exceeds the unrestricted nonnegative rank-six total-eight minimum

Q=1+7x^2+18x^3+15x^4+12x^5+9x^6+2x^7,

because

E_4(x)^2-Q=x^2(1-x)^4(5+2x+x^2)>0.                    (2)

The theorem does not impose a bound on negative mass. Its hypothesis is positivity of every nonzero weight, not nonnegativity of the generator coefficients.

## Residual reduction and the even-pair transform

The signed Griesmer bound forces a character h of weight two: otherwise all nonzero even weights are at least four, which would require total at least 4+2+1+1+1+1=10.

Restrict the generators to h.g=0. Its character quotient has dimension five and signed total 8-W_h=6. For a character coset [t], write

v_[t]=(W_t+W_{t+h}-2)/2.

This is the literal integer signed residual weight. Every nonzero residual weight is positive, since both original weights are at least two.

The two original weights in a nonzero coset are even integers with sum 2v+2. Convex balancing among even integers therefore gives a pair contribution at least

T(x^v)=(1+x^2)x^v if v is even,
T(x^v)=2x^{v+1} if v is odd.                            (3)

The zero residual coset gives the exact pair 1+x^2, so the same linear transform applies to the complete residual polynomial, including its zero character. Consequently

P_z(x)>=T(P_res(x)).                                   (4)

## Why ordinary residue balancing still works

Agent83's rank-five residue theorem parametrizes every integer signed weight assignment modulo eight and permits every sum-preserving coordinatewise multiple-of-eight change. At residual total six, the 31 nonzero weights sum to 96.

For fixed x, put c_even=1+x^2 and c_odd=2x; thus T(x^v)=c_parity(v)x^v. If two residual weights a<b have b-a>8, transfer eight from the larger to the smaller. Since their parities are preserved, the decrease of the transformed objective is

(1-x^8)x^a[c_parity(a)-c_parity(b)x^{b-a-8}].

It is strictly positive. For equal parities the positive exponent is at least two. For opposite parities its smallest possible value is one, and the two necessary endpoint inequalities are

c_even-x c_odd=1-x^2>0,
c_odd-x c_even=x(1-x^2)>0.

Larger exponents only improve these inequalities. This works for arbitrary integer residual weights, including negative values that can appear during a formal lower-bound balancing.

Therefore every residual system dominates, under T, its usual unique balanced residue spectrum of diameter at most eight. We may use exactly Agent83's complete set of 15,882 residue-count vectors, balance each at total 96, and apply T. There is no assumption that T is an ordinary evaluation at a single scale.

## Complete finite certificates

For clarity the checker reconstructs the residue cover rather than requiring an external data file.

For parity zero modulo two, the mod-four function is twice a Boolean quadratic. Normalize its alternating form to zero, one, or two symplectic pairs and retain all five linear coefficients: 96 cases.

For parity one, normalize the parity to t_0. The remaining mod-four part is twice a Boolean quadratic. Normalize its restriction to the four-dimensional t_0=0 hyperplane to zero, one, or two symplectic pairs; retain all five linear coefficients and all four cross terms t_0 t_i. This gives 1,536 further cases. Changes of variables preserve the residue image.

In every case, the arbitrary high-bit changes are exactly the Boolean subsets of the 31 nonzero points with even cardinality and zero XOR. The degree-at-most-three monomials with zero constant form that 25-dimensional space. Exact subset-XOR dynamic programming enumerates the feasible high-bit cardinalities within each of the four mod-four classes.

The reconstruction returns exactly 1,632 normal forms, 1,916,132 feasible high-bit split tuples, and 15,882 distinct residue histograms, matching the proven cover. At residual total six their transformed balanced polynomials have 3,511 distinct spectra.

For each of the 15,882 cases, subtract E_4^2 from T(P_res), remove initial zero powers, and transform an integer difference R of degree d to

(1+t)^d R(t/(1+t)).

Every resulting coefficient is nonnegative. Exactly one residual balanced spectrum gives equality; all other 15,881 differences give a nonzero certificate and hence strict positivity throughout 0<x<1. The computation uses exact 32-bit syndrome sets and BigInt polynomial arithmetic, with no numerical optimization or sampling.

The dependency-free checker is [rank6_even_residual115.js](../sims/rank6_even_residual115.js), with [recorded output](../sims/rank6_even_residual115-output.json). It also evaluates the literal attaining generator set and checks (2). The finite exhaustive comparison has not been Lean-kernel formalized.

## Equality classification

Equality in (4) and the finite lower bound yields the full spectrum E_4^2. Its squared-weight sum is 1,152. The rank-six incidence identity implies

sum_g z_g^2=1152/16-8^2=8=sum_g z_g.

Since every integer z satisfies z(z-1)>=0, each coefficient is zero or one. The eight distinct nonzero columns span rank six because the weight function is positive away from zero.

Their relation kernel has dimension two and contains the all-ones vector because the complete weight function is even. A second relation and its complement partition the columns into two independent circuits. Each circuit has size at least three. The possible sizes are three and five, or four and four; the first has thirteen weight-two characters, whereas the required spectrum has twelve. Thus the sizes are four and four. Conversely the displayed direct-sum construction attains (1), completing the classification.

