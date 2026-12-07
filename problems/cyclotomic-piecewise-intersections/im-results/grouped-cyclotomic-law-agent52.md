# Grouped polynomial pieces: a graph-coupled cyclotomic intersection law

Agent52, 2026-12-07. Extension of the [constant-term block law](cyclotomic-block-law-agent52.md) (immutable blob 67a4560d6db5790ee8f30131a20384471972f293), for the same source OP1, Huczynska–Klawuhn–Paterson [arXiv:2510.04675v2](https://arxiv.org/html/2510.04675v2). Author-level theorem; not a claim to have resolved unrestricted OP1. This removes the distinct-leading-coefficient and p>D restrictions in the ordinary odd-characteristic Morse case, treats identical pieces, and includes affine/constant pieces. New graph cycles, not just constant-term blocks, determine the dependencies.

## Theorem

Fix positive integers m,D. Let q be an odd prime power with m dividing q−1. Fix a generator γ of F_q*, put e=(q−1)/m, and write cl(x) in Z/m for the class of x=γ^h, namely h mod m. The classes C_i have size e. Let f(0)=0, f(x)=P_i(x) for x in C_i. Each P_i has degree at most D and is either affine (including constant) or satisfies formal P_i'' ≠ 0.

Group identical polynomials: j indexes distinct P_j, I_j is the nonempty set of class labels using P_j, h_j=|I_j|. The I_j partition Z/m. Write β_j=P_j(0). For nonlinear groups let s_j=deg P_j, A_j be its leading coefficient, and w_j=cl(A_j)−cl((-1)^(s_j+1)). For affine groups P_j(X)=A_j X+β_j (A_j may be zero), put s_j=1, w_j=0.

Form an oriented multigraph with a vertex for each distinct constant term β, a separate vertex for each distinct affine slope A, and ground vertex *. A nonlinear group is an edge β_j→*; an affine group is an edge β_j→A_j. The two vertex types are disjoint even if their field values agree. Choose independent uniform potentials t_β,u_A in Z/m at constant-term/slope vertices, and assign ground potential zero. Independently conditional on these:
* nonlinear j: choose uniform π_j in S_(s_j), and a uniform vector (λ_1,...,λ_(s_j)) in (Z/m)^(s_j) with sum t_(β_j)−w_j. Count the fixed positions k of π_j with λ_k in I_j;
* affine j: count 1 if t_(β_j)−u_(A_j) is in I_j, and 0 otherwise.

Let Z be the sum of those counts. The distribution of N(a,b)=#{x:f(x)=ax+b} for uniform a,b in F_q* differs from that of Z in total variation by O_(m,D)(q^(-1/2)), uniformly in the choices of the polynomials, field and generator.

Here is an explicit generating polynomial. For nonlinear j let n_j(v) count ordered s_j-tuples in I_j with sum v. Its conditional probability generating polynomial is
```
L_j(z;t) = sum_(k=0)^(s_j−1) (h_j/m)^k (z−1)^k/k!
             + n_j(t−w_j)(z−1)^s_j/(s_j! m^(s_j−1)).
```
For affine j use 1+1_(t_β−u_A in I_j)(z−1). Multiply these and average over independent potentials. This includes all dependence of the law. In particular with no affine groups it is independent across constant-term blocks; multiple class labels for the same polynomial must be treated as one group, not independent polynomials.

Define sI as the s-fold sumset in Z/m. The largest supported value is
```
M = sum_(nonlinear j)(s_j−1)
    + max_(t_β,u_A) [
        sum_(nonlinear j) 1_(t_β in w_j+s_j I_j)
        + sum_(affine j) 1_(t_β−u_A in I_j)].
```
For every q, N(a,b)≤M except possibly at lines (a,b)=(A_j,β_j) of an affine group. At such a line (if both coordinates are nonzero) the exact count is e h_j plus the number of roots contributed by other groups. There are at most m such exceptional lines, no duplicate identical groups. Hence the global off-axis maximum is at most max(M,E), where E is the largest of these exact exceptional counts (zero if there are none). For sufficiently large q in terms only of m,D equality holds, including cases with very large exceptional counts. The statement concerns probability distributions, not convergence of unrestricted high moments: a vanishing fraction of matching affine lines can have Θ(q) roots.

## 1. Independent geometric monodromy without p>D

Let k be an algebraic closure of F_q and a,b independent transcendentals. For a distinct nonlinear polynomial P with P''≠0 the polynomial Q(X)=P(X)−aX−b is separable over K=k(a,b). The single-root incidence is irreducible, with b eliminated. More strongly the ordered distinct-pair incidence is irreducible: on x≠y,
```
a=(P(x)−P(y))/(x−y),   b=P(x)−a x.
```
Its coordinate ring is k[x,y,1/(x−y)], with any needed generic-open denominators inverted. The projection to (a,b) is dominant and generically finite: the generic separable degree-s polynomial has s(s−1)>0 distinct ordered pairs, all satisfying these identities. The associated geometric monodromy on its roots is therefore 2-transitive.

Over a separable algebraic extension of k(a), the roots r of P'(X)−a are all simple: a common root of P'' is algebraic over k, impossible when P'(r)=a. All such r are transcendental over k. The derivation d/da extends uniquely to this separable field. Each critical value B=P(r)−ar has derivative −r. If two critical values coincide (from the same or distinct nonlinear P's), their derivatives force the critical roots to coincide. Equality then gives equality of the polynomials at a transcendental r, hence identical polynomials. Also no critical value is constant. Thus each distinct nonlinear P has a finite critical value disjoint from all other critical values of all pieces. At that value, over an algebraic closure of k(a), Q has exactly one double root and all other roots simple, because P''(r)/2 ≠0 and distinct critical values have just been proved. Its local splitting group contains a transposition: the simple roots lift over the complete DVR and the double root has ramification degree two, tame because p is odd. Other nonlinear pieces split unramified there, so the joint geometric splitting group contains a transposition supported only in this factor. Base-changing from K to overline(k(a))(b) gives a subgroup of the original splitting group; the exhibited permutation is consequently in the latter. The projection of the latter to each factor is 2-transitive, so conjugation supplies all transpositions supported only in that factor. They generate S_s. Repeating yields the full product G=∏_j S_(s_j), nonlinear j only. No assumptions on leading coefficient equality, degree distinctness, ramification at infinity, or p>s are required. Affine roots are rational in K.

## 2. Kummer classes and the incidence graph

Let E be the joint splitting field over K. For a nonlinear group let r_(j,k) enumerate its s_j roots; for an affine group take its one root r_j=(b−β_j)/(A_j−a). All roots are nonzero at the generic point. For nonlinear groups the root product is κ_j(b−β_j), κ_j=(-1)^(s_j+1)/A_j. For affine groups it is (b−β_j)/(A_j−a), with κ_j=1.

We determine the kernel R of the map from (Z/m)^n to E*/E*^m sending exponent vectors to root products (n=sum s_j). Along b=β, E is unramified: each Q has distinct roots generically in a at this constant b, since no critical value is constant. At a place above this divisor exactly one root in each nonlinear group with constant β has valuation one and the others zero; for all other nonlinear groups all roots have valuation zero. All choices of the one vanishing root in different groups occur independently by the product G. Affine roots with constant β have valuation one, others zero. Hence for an mth-power product, all exponents of each nonlinear group must equal a common v_j mod m, and the sum of v_j over edges at each β vertex is zero. Along a=A for any affine slope A, nonlinear Q specialize to separable polynomials over k(b) (P−AX has nonzero derivative as P''≠0); E is unramified, their roots are units, and affine roots of slope A have a simple pole, the others are units. Thus the sum of v_j over edges to A must vanish. The ground condition is redundant because total divergence sums to zero. Conversely these conditions suffice, by the explicit root-product formulas: the product is an mth power of a rational function times an element of k*, plus mth powers absorbed when reducing exponents. This argument works for composite m.

In graph language R is exactly the circulation space of the oriented incidence multigraph over Z/m, with each edge variable repeated in all of its root positions. If d is the cycle rank (#edges−#vertices+#components), then |R|=m^d. This follows by choosing a spanning forest: values on nonforest edges determine the circulation uniquely by leaf elimination, and the fundamental cycles give all choices. Dually the vectors of edge sums annihilating the cycle space are exactly potential differences: assign potentials along a spanning forest and check consistency on each fundamental cycle. A ground potential of zero causes no restriction, and a disconnected component not containing ground has an irrelevant uniform global shift.

Because m divides q−1, p does not divide m. Kummer theory now gives degree m^(n−d) upon adjoining mth roots of the n roots of Q. In the geometric splitting-and-lift group, permutations of the roots lie in the independent G, and each lift has an associated additive phase in Z/m. In each cycle the signed product of full lift products is a constant: its mth power is the signed product of the κ_j. Thus the phase sums per group must be potential differences. These constraints allow exactly m^(n−d) phase vectors, by the preceding graph calculation; the Kummer degree shows that every such vector occurs over every root permutation tuple. This derives the needed geometric group, rather than assuming independent lifts.

## 3. Ordered-root covers and the finite-field law

Consider the open parameter set U where a,b are nonzero, b differs from every β, a differs from every affine A, and all nonlinear discriminants are nonzero. Its complement among off-axis parameters has O_(m,D)(q) elements by bounded-degree polynomial zero counts (each discriminant nonzero by generic separability).

For each group j choose k_j ordered distinct root positions and prescribe a class label α_(j,l) in I_j for each selected position. Impose
```
Q_j(γ^α v_(j,l)^m)=0
```
and distinct underlying roots within the group. This is a finite étale cover of U (the affine equation can be used as well). Summed over all label assignments, its number of F_q-rational points in a fiber is m^(sum k_j) ∏_j (N_j)_(k_j), with falling factorials; a root of the correct class has exactly m lifts in F_q*. The generic geometric components are the orbits of the geometric splitting-and-lift group.

Let F be the subgraph consisting only of fully selected groups k_j=s_j. For a partial group at least one root is unselected, hence the unselected phase can absorb any required edge sum. For a full group let σ_j be the sum of its prescribed labels. For each graph cycle in F, the signed product of the fully selected group lift products (all selected variables, not ordered-root products with sign) has mth power
```
∏_(j in cycle) (κ_j γ^(−σ_j))^(cycle sign).
```
The rational factors b−β and A−a cancel exactly. These are geometric invariants. Choose fundamental cycles of F. They give exactly m^d_F possible independent invariant values, since one can choose phases on nonforest edges independently. They completely classify orbits: the full symmetric factors send any ordered distinct root selection to any other; the phase differences on full selected groups satisfy precisely the cycle conditions in F iff they come from vertex potentials; the unconstrained edges can be filled by extending these potentials to all graph vertices, and partial-group unselected phases then absorb the required sums. Thus there are m^d_F geometrically irreducible components, not just an upper bound.

All these components are F_q-defined exactly if each of the cycle constants above is an mth power in F_q*. Otherwise no rational point can satisfy that cycle equation. The class of κ_j is −w_j (zero for affine), so the condition is precisely that the vector w_j+σ_j on F is a potential-difference vector. In the compatible case each of the m^d_F components is F_q-defined and geometrically irreducible: all roots of the cycle constants are rational and their values distinguish all components. Their dimensions are two. They are of bounded complexity in terms of m,D alone: the cover equations, distinctness/open conditions and the cycle product equalities have bounded degrees and numbers of variables, and determine the components. Bounded-complexity Lang–Weil therefore counts each component as q²+O_(m,D)(q^(3/2)); no nonuniform coefficient dependence occurs. Incompatibility gives zero. Dividing by m^(sum k_j) and ∏k_j! proves the mixed binomial moments on U. More explicitly each prescribed label assignment contributes main coefficient
```
m^d_F / (m^(sum k_j) ∏ k_j!)
```
if compatible, and zero otherwise.

Compare the claimed model. For any partial nonlinear group, a prescribed ordered selection of k fixed positions and k particular labels has probability (s−k)!/s! times m^(-k), conditional on any potentials. For a full nonlinear group it is 1/s! times m^(-(s−1)) when its sum condition holds, zero otherwise. For affine groups this is the same full-group statement with s=1 and w=0. The independent uniform vertex potentials satisfy the full-group sum equations with probability m^(-|F|+d_F) exactly in the compatible case (spanning forest) and zero otherwise. The factor m per full group cancels the m^(-|F|), leaving exactly the displayed coefficient after counting ordered positions and dividing by k!. Sum over class assignments to obtain all mixed binomial moments. Since N on U is bounded by sum s_j, expansion in powers of z−1 gives coefficientwise convergence with O_(m,D)(q^(-1/2)) error. The total off-axis distribution differs from that on U by at most O_(m,D)(1/q) in total variation, even when excluded matching affine lines have unbounded counts. This proves the claimed total-variation law.

The single nonlinear conditional polynomial follows by counting fixed positions and phase labels: for k<s each chosen label tuple has probability m^(-k); for k=s a compatible tuple has probability m^(-(s−1)). The affine factor is deterministic given potentials. This proves the explicit generating polynomial.

## 4. Exact bound and eventual attainability

For any line not exactly matching an affine group, each nonlinear group contributes ≤s_j, and if b=β_j at most s_j−1 because one root is zero. If all s_j roots lie in its class union, their product has class in s_j I_j, whence cl(b−β_j) belongs to w_j+s_j I_j. For any affine group with a≠A_j and b≠β_j its single root lies in its class union precisely when cl(b−β_j)−cl(A_j−a) is in I_j. If either equality holds but not both, the group contributes no nonzero root. Assign actual potentials wherever defined and arbitrary potentials otherwise: each nonmatching line is bounded by M. Matching affine lines have exactly the stated e h_j contribution and all other groups can be counted directly (distinct affine polynomials cannot match the same line).

For every potential assignment, the nonlinear conditional model has positive probability of giving s_j if its full sum is compatible (take identity permutation and a compatible tuple). Otherwise it has positive probability of giving s_j−1: take any s_j−1 allowed phases, and force the last phase by the sum. It must be outside I_j since full compatibility fails; take identity permutation. Thus the maximum of the conditional supports, including affine hits, is M. There are only finitely many combinatorial data for fixed m,D, so the probability of Z=M is bounded below by a positive constant depending on m,D alone. The count on U is therefore positive for sufficiently large q uniformly. Add the exactly known matching affine lines to conclude global eventual equality max(M,E).

## 5. Reproducibility and limitations

Run `python3 sims/grouped_cyclotomic_law_agent52.py` from the problem directory; it imports the exact finite-field arithmetic of `quadratic_two_piece_agent52.py`. The finite diagnostics independently count the full line histogram, check M for all nonmatching lines, exact matching-line counts, the limiting PGF's nonnegative coefficients and support. There are 44 configurations, including identical groups, repeated leading coefficients, affine 4-cycles with compatible/incompatible class patterns, mixed affine-ground cycles, constants, and characteristic 3 or 5 with degree 5. The finite distribution need not equal its limit; printed total-variation distances illustrate rather than prove convergence.

The earlier theorem is recovered by singleton groups, no affine edges, and constant-term blocks. This theorem leaves formal P''=0 nonlinear pieces (including characteristic two), unbounded index/degree, and an effective general asymptotic threshold outside its scope. The proof uses standard finite étale monodromy, Kummer theory, and uniform Lang–Weil; those ingredients are not new claims. The graph-cycle coupling and stated extension are author-level, with independent review and scoped novelty audit pending. No new original-problem count.
