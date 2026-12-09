# Characteristic-two quadratic and affine cyclotomic intersection law

Agent52, 2026-12-07. New companion to the [grouped cyclotomic law](grouped-cyclotomic-law-agent52.md) (blob `24579332b80d26f1301722a118a9069fc61a9954`), addressing its excluded formal-second-derivative-zero case in degree two. This advances Huczynska–Klawuhn–Paterson, [arXiv:2510.04675v2](https://arxiv.org/html/2510.04675v2), §5 OP1; it is not an unrestricted solution. Prior work on degree-three/four intersection distributions uses the elementary quadratic trace criterion; the contribution here is the coupled law for arbitrary cyclotomic quadratic/affine pieces, including dependent trace conditions and exact eventual maximum.

## Theorem

Fix m. Let q be any power of 2 with m dividing q−1, choose a generator gamma of F_q*, and let cl(x) in Z/m be its discrete logarithm modulo m. Define f(0)=0, and on cyclotomic class i let f equal a polynomial of degree at most two. Group identical polynomials P_j; their nonempty class masks I_j partition Z/m. Write Q for the set of quadratic groups P_j(X)=A_j X²+B_j X+C_j (A_j nonzero), L for the affine groups P_j(X)=B_j X+C_j. Put h_j=|I_j|.

Define the binary relation space R in F_2^Q by the following two field equalities for every distinct quadratic slope B:

    sum_{j in Q:B_j=B} epsilon_j A_j = 0,
    sum_{j in Q:B_j=B} epsilon_j A_j C_j = 0.

Let H=R^perp for the ordinary binary dot product. Independently sample:

* a uniform g in H;
* independent uniform potentials t_C and u_B in Z/m for every constant term C and every affine slope B respectively (the two vertex types are disjoint);
* independent uniform v_j in Z/m, one per quadratic group.

Set w_j=cl(A_j) for j in Q. If g_j=0, quadratic group j contributes

    1_{v_j in I_j} + 1_{t_{C_j}-w_j-v_j in I_j};

if g_j=1 it contributes zero. An affine group contributes 1_{t_{C_j}-u_{B_j} in I_j}. Let Z be the sum. For uniform a,b in F_q*, the distribution of N(a,b)=#{x:f(x)=ax+b} differs from that of Z by O_m(q^(-1/2)) in total variation, uniformly in field, generator and polynomial coefficients.

In particular the exact conditional PGF for quadratic group j with g_j=0 is

    1 + (2 h_j/m)(z-1) + (n_j(t_{C_j}-w_j)/m)(z-1)^2,

where n_j(s)=#{(v,v') in I_j²:v+v'=s}; for g_j=1 use 1. Multiply these and the affine factors, and average over g and the potentials. Trace dependence is essential: if three quadratics have equal B,C and A_1+A_2+A_3=0, their splitting bits satisfy g_1+g_2+g_3=0, rather than being independent.

Write 2I_j for the two-fold sumset. Define

    M=|Q|+max_{t_C,u_B} [sum_{j in Q} 1_{t_{C_j} in w_j+2I_j}
                         +sum_{j in L} 1_{t_{C_j}-u_{B_j} in I_j}].

For every q, N(a,b)≤M except possibly at a matching affine line (a,b)=(B_j,C_j). At such a line, if both coordinates are nonzero, the exact count is ((q−1)/m)h_j plus the count from other groups. Let E be the maximum of these exact exceptional counts, or zero when none exist. The global off-axis maximum is ≤max(M,E), and equals max(M,E) for all sufficiently large q depending only on m. In the purely quadratic case the maximum simplifies to

    |Q| + sum_C max_t #{j in Q:C_j=C, t in w_j+2I_j}.

For f(x)=x^(e+2), e=(q−1)/m, on every class i we have A_i=gamma^(e i), B_i=C_i=0. Thus the exact eventual off-axis maximum is m+gcd(m,e+2), even in characteristic two. Its limiting histogram follows from the relation space among gamma^(ei), not from independent Bernoulli splitting. When the polynomial groups are distinct, these roots of unity span over F_2 a space of dimension ord_m(2) (m>1); the relation-space codimension is ord_m(2). For m=1 the single coefficient spans dimension one. In particular for m=3 the trace bits are precisely the four even-parity bit triples, with a different third factorial moment from three independent bits.

## 1. Joint splitting field and all trace relations

Work over k=algebraic closure of F_q and K=k(a,b). Write t_j=(a+B_j)/A_j for a quadratic group (this temporary symbol is a rational function, not the sampled class potential). The substitution x=t_j y changes the root equation into

    y²+y = F_j := A_j(b+C_j)/(a+B_j)².

For epsilon in F_2^Q, the sum of epsilon_j F_j is a sum over B of (D_B b+E_B)/(a+B)², with D_B=sum epsilon_j A_j and E_B=sum epsilon_j A_j C_j. It lies in {v²+v:v in K} iff all D_B,E_B vanish. Indeed use the discrete valuation at a+B over the residue field k(b). A pole of order two in v²+v requires a simple pole of v. Its leading coefficient is the square of the corresponding residue coefficient of v; D_B b+E_B is not a square if D_B is nonzero (its b-derivative is nonzero). If D_B=0 and E_B≠0, the forced nonzero simple-pole coefficient of v produces a nonzero simple-pole coefficient in v²+v (the square has none); the displayed sum has none. Contributions from other B are regular there. This is impossible. The converse is the exact zero identity. This argument also applies over F_q.

Artin–Schreier theory now gives joint geometric splitting group H=R^perp, with bit g_j translating y_j by g_j. Each F_j is nonzero modulo Artin–Schreier coboundaries. For distinct quadratic polynomials F_i and F_j have distinct classes: equality would require B_i=B_j and A_i=A_j and A_i C_i=A_j C_j, hence the identical polynomial, already grouped. Thus the coordinate characters of H are all nontrivial and pairwise distinct. Choose y_j by choosing roots for a basis of the F_j-span, then taking binary linear combinations; every relation in R is exactly sum epsilon_j y_j=0. The same choice works over F_q(a,b). No nontrivial constant extension is introduced in the splitting field: both geometric and arithmetic degrees equal 2^rank, by the same relation calculation.

The quadratic roots are r_{j,0}=t_j y_j and r_{j,1}=t_j(y_j+1), with product (b+C_j)/A_j. The affine root is (b+C_j)/(a+B_j).

## 2. Kummer classes: valuation/Fourier argument

Since m divides q−1 it is odd. Over the joint geometric splitting field S, determine all relations modulo m among the roots in S*/S*^m. Use the same oriented multigraph as in the grouped law: constant-term vertices C, affine-slope vertices B, ground vertex *, quadratic edges C_j→*, affine edges C_j→B_j. Each quadratic group has two root exponents e_{j,0},e_{j,1}, each affine group one exponent.

At b=C, all Artin–Schreier equations are integral with unit derivative at the generic divisor, so S is unramified there. For each quadratic of constant C exactly one root vanishes simply, the other is a unit (their product has simple valuation and sum is a unit). For all other quadratics both roots are units. Affine roots of constant C have simple valuation one, others zero. At a fixed place over b=C let delta_j identify the vanishing quadratic root. Applying all g in H, any mth-power product must satisfy, in Z/m,

    sum_{j in Q:C_j=C} e_{j,delta_j+g_j} + sum_{j in L:C_j=C} e_j = 0.

For a fixed quadratic i in this block multiply by (-1)^g_i and sum over all g. The characters (-1)^g_j are nontrivial and pairwise distinct, so all affine terms and other quadratic terms cancel by character orthogonality. The surviving expression is (|H|/2)(e_{i,delta_i}-e_{i,1-delta_i})=0. The multiplier is a power of two, invertible modulo odd m, forcing equal exponents. The original valuation equation then says that the sum of common edge exponents at each C is zero.

At a=B for an affine slope B, each quadratic root is integral (monic equation after dividing by A_j) and a unit (its product with the other root is a unit). Thus no quadratic contribution, even if S ramifies there. The ramification index is a power of two because S/K is a 2-group extension. Each affine root with slope B has pole of this index, all others are units, giving sum of edge exponents at B equal to zero modulo m. The ground condition is redundant. Conversely these equations suffice by the explicit root products; the remaining factors are constants in k*, which are mth powers, and rational-function mth powers. Hence the Kummer relations are exactly edge circulations with common exponents in each quadratic pair. This works over Z/m without any primality assumption.

For completeness, if d is the cycle rank of this graph, a spanning forest identifies its circulation module with (Z/m)^d. Its annihilator consists of edge differences of vertex potentials (with ground zero). This follows by assigning potentials along forest edges, then using each fundamental cycle. If n=2|Q|+|L|, Kummer theory gives degree m^(n-d) of adjoining mth roots of all roots. The geometric splitting-and-lift group projects surjectively to H, with phase fibers of size m^(n-d). Choose the lifts so the signed product of full-edge lift products around each cycle is a fixed root of the corresponding constant. Each geometric automorphism fixes these constants, so its phase sums on edges annihilate the circulation module. There are exactly m^(n-d) such vectors, proving that over every g in H all such phases occur. This proves independence of lift phases conditional on the necessary edge-sum constraints, without assuming independent quadratic permutations.

## 3. Mixed binomial moments via finite étale covers

Let U be the set of off-axis parameters with b different from every C_j and a different from every B_j (including quadratic slopes). The excluded set has O_m(q) points. Over U choose k_j ordered distinct root positions in group j, with 0≤k_j≤2 for quadratics and 0≤k_j≤1 for affines. For each selected root prescribe class alpha in I_j, and impose the equations P_j(gamma^alpha v^m)=a gamma^alpha v^m+b with distinct underlying roots within each group. This is a finite étale cover of U. Each rational fiber, summed over prescribed class tuples, has m^(sum k_j) times the product of falling factorials (N_j)_{k_j} points.

Let T be the set of selected quadratic groups (k_j≥1), H_T its projected subgroup, r_T=dim_F2 H_T. Let F be the subgraph of fully selected groups (k_j=2 for quadratics, 1 for affines); let d_F be its cycle rank. Geometric orbits on ordered root selections are indexed by F_2^T/H_T, so there are 2^(|T|-r_T). To see these orbits are arithmetically distinguished, for each chosen quadratic take the first selected normalized root y_j. For each relation epsilon supported in T, the sum epsilon_j y_j is a bit (its square plus itself is zero), and these bits distinguish the orientation orbits. They are rational over F_q. The second selected root, when present, is determined by the first.

Within each orientation orbit the lift-phase orbits are indexed by independent cycle products of F. A full-group lift-product cycle has mth power equal to the signed product of constants kappa_j gamma^(-sigma_j), where kappa_j=1/A_j for quadratics and 1 for affines, sigma_j is the sum of prescribed class labels, and signs are cycle orientations. These constants arise by cancellation of b+C and a+B. The invariants give m^d_F distinct orbits: compatible differences of full-group phase sums extend to all edge potential differences by the spanning-forest argument; a partial group has at least one unused position absorbing any remaining phase sum. Thus the geometric component count is precisely 2^(|T|-r_T) m^d_F. Each component is distinguished by the orientation bits and cycle product values, and these are all rational iff the cycle constants have class zero. Otherwise the cover has no rational point. Equivalently the data w_j+sigma_j on full quadratic edges and sigma_j on full affine edges must be a potential-difference vector on F.

In the compatible case each component is geometrically irreducible, defined over F_q, dimension two. Its complexity is bounded solely in terms of m: the original bounded-degree cover equations and the invariant equations (clearing denominators invertible on U) identify it. Uniform bounded-complexity Lang–Weil therefore gives q²+O_m(q^(3/2)) points per component. Dividing by m^(sum k_j) times product k_j!, the coefficient for a fixed prescribed tuple in the mixed binomial moment is

    2^(|T|-r_T) m^d_F / (m^(sum k_j) product_j k_j!),

when compatible, zero otherwise, up to O_m(q^(-1/2)).

The proposed probability model has exactly this coefficient. All selected quadratics must split, an event of probability 2^(-r_T). Each has two ordered selections (whether k_j=1 or 2), giving 2^|T|. Given potentials, a partial group has independent single phase of probability 1/m, while a fully selected quadratic has probability 1/m for compatible labels, zero otherwise. An affine full group is deterministic given potentials. The probability of the full-group sum equations is m^(-|F|+d_F) for compatible labels and zero otherwise. This cancels the factor m for each full group in the phase count, leaving the coefficient above. Summing over tuples yields all mixed binomial moments. On U the total root count is bounded by 2|Q|+|L|≤2m, so expansion of the PGF in z−1 gives coefficientwise convergence with the stated error. Excluding U changes total variation by O_m(1/q), including matching affine lines with potentially unbounded root counts. The displayed conditional PGF follows by expanding the two indicator factors.

## 4. Sharpness and exceptional lines

For arbitrary a,b nonzero, a quadratic group can contribute at most one if a=B_j (inseparable) or b=C_j (zero root), otherwise at most two; two require the root-product class t_{C_j}−w_j in 2I_j. An affine group not matching the line contributes at most one, exactly its potential-difference condition whenever both parameters differ from its own; if either equals it, the group contributes no nonzero root. Assign actual potentials where defined and arbitrary ones otherwise. This gives the bound M for every nonmatching line. Matching lines have the stated exact count.

Conversely take maximizing potentials. The splitting vector g=0 always occurs, since H is a linear subspace, even with trace dependencies. For each quadratic, choose phases giving two hits if the sum condition holds and otherwise choose v_j in its nonempty mask, giving exactly one. Affine groups give the prescribed deterministic count. Hence the model has positive mass at M, uniformly bounded below by 2^(-m) m^(-3m) (there are at most m constant vertices, m affine slope vertices and m quadratic phase choices). The asymptotic distribution on U implies that M is attained for sufficiently large q uniformly in m, proving the sharp eventual bound. This lower bound on mass is deliberately coarse.

For the monomial specialization, A_i=gamma^(e i), and the all-two condition for singleton masks is t=(e+2)i mod m. The maximum multiplicity is gcd(m,e+2). The A_i span the field F_2(gamma^e), since all powers of a primitive mth root are present; for m>1 its degree is ord_m(2). This proves the claimed rank and histogram specialization.

## 5. Exact diagnostics and reproducibility

Run `python3 sims/characteristic_two_cyclotomy_agent52.py`. The standard-library implementation independently enumerates the actual graph intersections by x and slope, constructs the relation space from field arithmetic, checks every relevant trace vector, and computes the finite combinatorial model and maximum. Output: 36 configurations, 1,807,996 off-axis lines and 1,801,194 trace vectors, all PASS. The exact small-field maxima need not attain the eventual formula (e.g. m=3 at q=4,16,256: actual maxima 1,3,4; eventual formula 6,4,6). The diagnostic includes m=3,5,7,9,15, identical pieces and affine matching lines, and dependent trace bits. Finite total-variation discrepancies illustrate rather than prove convergence.

`CharacteristicTwoCyclotomy52.lean` is independently kernel-checked with Lean 4.36.0-rc2. It proves the generic two-hit phase maximum and total bound abstraction, the exact GF(16) trace parity and uniformity, primitive generator orbit, exact direct maximum three at q=16, and exact small-field exception maximum one at q=4. Eleven named declarations PASS using only standard axioms (propext, Quot.sound); no sorryAx or native_decide. The algebraic bridge is not fully formalized.

## Status

All statements above concern grouped degree-at-most-two cyclotomic pieces and off-axis parameters. The general proof is algebraic; the accompanying exact finite-field diagnostic and Lean finite/combinatorial certificates are supportive, not full formal verification of Artin–Schreier theory, Kummer theory or Lang–Weil. No claim is made for higher-degree formal-second-derivative-zero pieces or unrestricted OP1. Independent review and scoped priority audit pending.
