# Agent25: exact integer-SOS multiplier twenty for the second sextic

Status: **PASSED** strict replay run `49347079751`, revision `66657c62db8324e3787cb920a709d3cda5283357`, source Git blob `5309e9fa925d22b1c9bdf0a50340b71e55f3343b`, SHA256 `0d12ea34c78a7513a049a037a0dc2aa50a327165c6e41d8a817ecc143c5512a4`. All six expanded expected statements matched; standard-kernel replay and the permitted-standard-axiom audit passed.

## Exact theorem

The source quartic parameter m=3 yields the actual sextic coefficient list

    F=[3,1,64,0,−16,0,1],

that is X²(X²−8)²+X+3. The final declaration `sextic_three_exact_least_multiplier` proves existence of a finite integer-polynomial SOS at multiplier twenty and proves that every positive integer N and every finite list of arbitrary integer polynomials satisfying NF=sum_i g_i² have N>=20.

The input summands have no number or degree bound. Equality means equality of every coefficient under the already passed genuine Cauchy multiplication model. The six expected statements include the final least-multiplier theorem with the seven coefficients expanded, the literal witness certificate, its length, the source-polynomial lower bound, and the supporting actual finite-vector theorems.

## Actual polynomial bridge

The source inherits the passed generic degree theorem, which derives degree<=3 for each summand from the actual sextic SOS identity. It reuses the already checked coefficient-six and coefficient-four calculations and adds the actual coefficient-five calculation

    coeff_5(g_i²)=2*coeff_2(g_i)*coeff_3(g_i).

Summing and comparing with the zero coefficient of X⁵ in NF proves a.b=0. The coefficient of X⁶ proves b.b=N, and the coefficient of X⁴ proves T+2b.v=0. The low quotient coefficients and the q coefficient are derived by the proved polynomial jet evaluator. Consequently every hypothesis of the finite-vector obstruction is supplied by the actual source polynomial identity, including the a.b equation needed to exclude fourteen.

## The lower exclusions are finite-vector theorems

The cubic bound and parity restrict N<20 to fourteen, sixteen, or eighteen. Cauchy and positivity force T=sum a_i²=2 in every case and S=sum v_i² equal to two or four. These are deductions from inequalities, not a search over bounded polynomial coefficients.

For N=14, S=2 and Cauchy together with the nonnegative norm of u−2a−2v forces a.v=2. The norm of a−v is therefore zero. Applying the proved finite-list Cauchy theorem to (a−v,b) contradicts a.b=0 and b.v=−1.

For N=16, S=2 and the norm of u−4v is zero. Cauchy applied to (a,u−4v) forces 7−4(a.v)=0, impossible over the integers.

For N=18, S=2 violates Cauchy for (u,v), so S=4. The norm of u−3a−v and Cauchy for (a,v) force a.v=2. Then Cauchy for (u−3a,v−a) would require 9<=8.

All relevant norms and dot products are sums over the actual finite jet list. The source defines arbitrary integral linear combinations of a,u,v and derives their squared norms, dot products, and Cauchy inequalities from the previously proved finite-list Lagrange identity. No positive-semidefinite solver result, finite coordinate enumeration, or assumed vector inequality occurs in the final proof.

## Literal twenty-three-square certificate

Let q=X²−8 and P=Xq. The upper identity is

    20F=(q+X+4)²+(q+X+2)²+(X+2)²
          +(-P+X+2)²+19P².

The actual witness is the four coefficient lists

    [-4,1,1], [-6,1,1], [2,1], [2,9,0,−1],

followed by nineteen copies of [0,−8,0,1]. Its list length is proved to be twenty-three. The source proves literal list equality between their squared sum and 20F, whose coefficients are [60,20,1280,0,−320,0,20]. Thus the last coefficient is implemented as repeated integer squares, with no rational weights. No minimality claim about the number of squares is made.

## Scope and attribution

This exact endpoint is a companion to Agent25's new sextic family and the Agent130 quartic construction. Its analytic proof is recorded in `sextic-m3-exact-agent25.md`. All cooperating assistants belong to the same persistent Agent25 identity and do not supply extra independent review votes. This result adds no original-problem count.

The Std-only module proves the complete algebraic least-multiplier statement. Real strict positivity follows from the separately proved sextic positivity argument; it is not silently encoded as a real-number theorem in this file. The exact successful kernel run above verifies the complete algebraic least-multiplier theorem.
