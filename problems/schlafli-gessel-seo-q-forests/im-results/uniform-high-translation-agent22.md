# Shape-uniform eventual positivity of every high translation transform

Agent 22, 2026-12-03, Director issue #1303. New all-degree analytic partial result for the full central A=0 kernel; independent review and scoped priority pending. The enormous explicit cutoff below is a finiteness bound, not a practical threshold or an optimal estimate. It is independent of matrix order and **both arbitrary relative index lists**. This does not resolve the unrestricted original conjecture.

Inputs: [normal-order and eventual translation theorem (Agent 26)](eventual-translation-positivity-agent26.md), [chromatic functional calculus (Agent 21)](chromatic-translation-tenth-band-agent21.md), [linear second-transform theorem (Agent 22)](linear-translation-cutoff-agent22.md), and [all-degree q-Gauss factorization and signed coefficient theorem (Agent 22)](q-gauss-signed-translation-agent22.md), pinned proof blob a3f34f84760eff46aaf741438c2446d417b86286. In particular we use the exact finite positive path expansion of the sign-reversed kernel, not an asymptotic approximation.

## 1. The theorem

Use the notation of the signed theorem: q=1+r, D_j=prod_(s=1)^j(q^s-1), two nonempty increasing nonnegative lists A,C of equal length m, s_-,s_+, delta=s_-+s_+, kappa=sum_i(a_i^2-min(a_i,c_i)^2), and E=2b-delta. Set the fixed G cutoff N=b. For b>=delta write R_b(X) for the normalized translation polynomial, X=q^n, defined from J=G_b M D^(-1) by

    R_b(q^n)=[B^b] det J[n+A,n+C] / prod_i g_(n+a_i)/g_(n+min(a_i,c_i)).

Let S shift n to n+1 and T_k(n)=prod_(j<k)(S-q^j)R_b(q^n). Define the uniform constants

    L_b=40(b+1)^2,
    C_b=2^(40(b+1)^2),
    N_b=L_b+C_b.

**Theorem.** For every b>=1, delta<=b, every order m and every pair of relative lists, all r-coefficients of T_k(n) are nonnegative integers whenever

    b<=k<=E, n>=N_b.

For b<delta the normalized coefficients vanish, b=0 is immediate, and k>E gives zero. The top and second-highest transforms have their much sharper earlier bounds; in particular this new result is chiefly useful at the lower *high* levels b<=k<=E-2. The case k<b is not covered.

Agent 26 proved eventual positivity of all levels for each fixed shape by polynomial domination with a threshold depending on the shape. Here the new step is a uniform deformation bound that avoids the size of the relative heights, the number of ranks, or the number of inactive ranks. It provides a canonical-path reference with the same rank-slot counts for every deformation error.

## 2. A path main term and the exact error

Use relative integer bidiagonals U,U1,V as in the signed theorem, W=U+t U1, T=W V, with V W=q W V. Thus W has diagonal q^a and a downward edge q^(2a-1)(1+t q^(-a)); V has diagonal q^a and upward edge 1. Write A_Q for the additive compound of Q, and C_m for its multiplicative compound. Write

    F=F_b(z,-t)=G_b(z t^2) h(x t^2) L(x t;W) H(x;T) L(x t;V),
    x=z/(1-z t^2),
    D_forced(t)=prod_(i:a_i>c_i) prod_(h=c_i+1)^a_i (1+t q^(-h)),
    Z_b(t)=D_b [z^b] C_m(F)_[A,C] / D_forced(t).

The signed theorem gives Q_b(X)=X^E Z_b(-1/X)=D_b q^kappa R_b(X), exactly. Define the main path polynomial

    M_b(t)=q^(-binom(b,2)) (A_((W+tI)(V+tI))^b)_[A,C] / D_forced(t),
    Q_M(X)=X^E M_b(-1/X).

The Laurent cone Lc consists of finite positive rational combinations of q^h r^j for h integer, j>=0. A positive signed-sum certificate for a polynomial means a finite sum of signed Lc monomials or positive-polynomial terms, with its absolute majorant obtained by replacing every sign by +. We will prove that each coefficient of Z_b-M_b has such a certificate, with every term explicitly divisible by r, and a shape-uniform majorant. This is stronger than an inequality of numerical evaluations at q>1.

### 2.1. Defect-free terms and genuine defects in the q-Gauss expansion

Before x-substitution, use the inverse-layer denominator expansion of the signed theorem for the two L factors. For a degree-u compound coefficient the occupied layer counts k_1,...,k_p sum to u and the scalar after D_u clearance is prod_(s not in {K_i})(q^s-1), with K_i the distinct suffix sums. It has no such factor precisely when all k_i=1. In that case the compound coefficient is A_W^u or A_V^u, respectively, and the cleared scalar is 1. Indeed the degree-one coefficient of a single inverse bidiagonal is its additive compound.

For middle H degree h, the ternary chromatic gap-pattern scalar is q^(-binom(h,2)+sum_(repeat s)s) times prod_(nonfree s)(q^s-1). The completely free pattern is q^(-binom(h,2)) A_T^h. Any other pattern has an explicit r factor. For the scalar h(x t^2)^m choose degree v_i in each rank-labelled scalar factor, s=sum_i v_i. Treat a scalar degree as v_i slots at rank i, with both halfsteps omitted and no q-weight. The denominator is prod_i D_(v_i). For G_b(z t^2)^m likewise assign each chosen cutoff factor q^j-1 to its rank i and count a scalar slot there. Finally if the x-substitution contributes d>0 extra z-degrees, count these as d scalar slots assigned to the smallest rank label of an existing base slot; such a label exists because x^0 has no extra degrees. This is just a bookkeeping assignment of a scalar, not a matrix transition.

Let u,h,v be the degrees of the three compound factors, s scalar h degree, g cutoff degree, d extra x degree. Then u+h+v+s+g+d=b. The total base denominator product divides D_(u+h+v+s), and the ratio to D_b is a Gaussian multinomial times prod_(j=u+h+v+s+1)^b(q^j-1). Thus any term with g+d>0 has an explicit r factor, even if it comes only from the x-substitution. Call all of these cases (nonfree middle, nonsingleton outer layer, or g+d>0) genuine defects.

In the remaining, defect-free part u+h+v+s=b. For a fixed degree vector (u,h,v,v_1,...,v_m) the coefficient before the forced division is

    q^(-binom(h,2)) {b;u,h,v,v_1,...,v_m}_q
       t^(u+v+2s) (A_W^u A_T^h A_V^v)_[A,C].                   (2)

The Gaussian multinomial is the inversion generating polynomial of words in these types (the scalar symbols carry rank labels). The ordinary multinomial times q^(-binom(b,2)) differs from (2) by a positive sum of scalar factors

    q^(-binom(b,2)) (q^(binom(b,2)-binom(h,2)+inv(word))-1),

each explicitly divisible by r. This comparison still uses the sorted operator order W,T,V and the same scalar labels.

### 2.2. Sorting the main term and local commutator repairs

Expand the main term before forced division by

    A_((W+tI)(V+tI))=A_T+t A_W+t A_V+t^2 m I.

Label the m summands of the last scalar by the ranks. The b-fold product is a sum over all words in types W,T,V and these rank-labelled scalar symbols. Sort each word into W,T,V order by a deterministic adjacent-swap algorithm; scalars commute. The sorted word sum with ordinary multiplicities is exactly the ordinary-multinomial reference of Section 2.1. Every difference between an unsorted word and its sorted word is a telescoping sum of at most b^2 commutator terms. The additive-compound Lie identity and V W=q W V give

    [A_T,A_W]=r A_(WT),
    [A_V,A_T]=r A_(TV),
    [A_V,A_W]=r A_T.                                             (3)

These are exact polynomial identities also for W=U+tU1. In the first two commutators a replacement may jump two heights. Apart from a jump crossing one occupied intermediate rank, the starting and ending rank labels agree, and we split the composite into its two consecutive virtual slots on that rank, even if a temporary intermediate height is occupied. Such temporary overlaps are allowed only for the bookkeeping bound, not as a claim about a legal compound transition.

For the exceptional downward crossing in A_(WT), the original rank at a jumps to a-2 across the occupied rank at a-1. It must take W down a->a-1 followed by T down a-1->a-2. Replace this by moving the rank at a-1 down using the T route, then the rank at a down using W. The weight, the two W down-binomial factors, and the final increasing subset are identical; preserve the original negative additive cofactor sign in the error certificate. The upward crossing in A_(TV) is repaired by moving the rank at a+1 up with V, then the rank at a up with T. Again weights and final subset agree. These are the only crossings of the bandwidth-two products; tridiagonal jumps and diagonal terms have no cofactor sign. For the third commutator in (3), a T slot and a scalar slot on the same rank replace the two root slots, preserving the total slot count and their total explicit t-degree 2. A scalar slot has no movement or q-weight.

Consequently every term of Z_b-M_b before forced division has a signed rank-trajectory representation with b slots (actual W, V, T, or scalar), preserving the endpoints a_i,c_i rank by rank, each slot of net size <=1. Each term has an explicit scalar r factor, by Section 2.1 or (3). At a given rank every actual W down crossing, including in a virtual slot, contains the binomial 1+t q^(-a). As in the signed theorem, choose the first such crossing of each forced cut and remove its binomial exactly. This gives a valid signed certificate **after division by D_forced(t)**. In particular the r factor is not lost by a division in the coefficient cone.

For middle simultaneous E_j(T) factors, the required rank-trajectory bookkeeping is justified directly. Expand C_m(I+sT) by rank-aligned identities and then Cauchy--Binet in W,V. The j active ranks each have one T route of net displacement -1,0,1. Sequentialize these j slots by executing the down-moving ranks in increasing rank order, then up-moving ranks in decreasing rank order, then stays. The final rank positions are increasing; thus each nonzero displacement is legal in this schedule, and diagonal routes are allowed even if their internal down/up intermediate height coincides with an inactive rank. The weight is unchanged because each selected rank has exactly one route starting at its original height. The outer inverse layers already give rank-preserving elementary-shear and geometric-stay paths. This establishes the slot description without assuming arbitrary products of TN matrices commute.

## 3. Uniform canonical-path majorization

For a b-slot trajectory let L_i be the slot count on rank i, including scalar slots. Then sum_i L_i=b and L_i>=|a_i-c_i|. Its active rank set has at most b members, regardless of m.

For each such allocation L=(L_i), construct a canonical *legal* full-T path from A to C. First move all downward ranks to their targets in increasing rank order, then upward ranks in decreasing rank order. For a downward rank i the ranks below it are either already at c_j<c_i or were not downward and still at a_j<=c_j<c_i; the upward case is symmetric. Hence there is no crossing. Use W-down/V-stay for each downward move and W-stay/V-up for each upward move. Fill the remaining L_i-|a_i-c_i| slots at final height c_i with the diagonal W-down/V-up route, ordered by rank. The additive T diagonal allows this route whether or not its intermediate height is occupied.

Set t=0 to define its raw monomial weight w_can(L). Distinct allocations give distinct canonical b-slot paths. Define

    P_can=q^(-binom(b,2)) sum_L w_can(L).

This is a subset of the all-free leading path coefficient P_b^0=q^(-binom(b,2))(A_(UV)^b)_[A,C]. All entries are at the same A,C; no summation over shapes is used.

### 3.1. Exponent comparison independent of relative heights

For a full unmarked T route starting at height a and net increment Delta, its exponent is (2-Delta)a plus one of 0,-1,-2: the down/stay exponent is 3a-2, up/stay a, stay/stay 2a, down/up 2a-1. For a W-only, V-only or scalar slot, or a W-down slot with its optional t mark, the coefficient of a in its exponent is no greater than 2-Delta and lies in {0,1,2,3}; its remaining constant is between -2 and 0. The forced-binomial removal keeps the unmarked q factor. For any virtual trajectory on rank i its slot heights differ from a_i by at most b. Since a_i>=0, its raw q exponent is at most

    sum_i (2 L_i+a_i-c_i) a_i + b(3b+2).

The canonical raw exponent is at least the same base sum minus b(3b+2), because its full routes have exactly these coefficients of a_i and all offsets have size <=b. Thus the raw monomial of any certified error term, after extraction of a t coefficient, is <=_Lc q^(6b^2+4b) w_can(L). This comparison remains valid for arbitrarily large individual a_i. It is the reason no gap-dependent constant is needed.

### 3.2. Explicit overcount of scalar weights

We give generous concrete bounds so the uniform assertion does not hide a dependence on m. Rebase all scalar weights at q^(-binom(b,2)). For a genuine defect the scalar consists of a Gaussian multinomial of total degree <=b^2 and coefficient sum <=b!, at most 2b factors q^j-1 with 1<=j<=b, a Laurent monomial of exponent between 0 and b^2 after rebasing, an x-substitution binomial <=2^(2b), and a normalized elementary chromatic coefficient. The number of q^j-1 factors is at most (b-base)+u+v+h+g<=2b: the terms are the residual D_b factor, the outside unused suffix factors, the nonfree middle factors, and selected G_b factors. At least one such factor is present in a genuine defect.

For completeness the total elementary coefficient mass of any h-vertex graph in this positive chromatic expansion is <=2^binom(h,2). Evaluate its e-expansion at all e_j=1; Newton identities give p_j=(-1)^(j-1), so the spanning-subgraph power-sum expansion is a sum of at most 2^binom(h,2) terms of absolute value 1. All e-coefficients are nonnegative, and division by clone multiplicity factorials can only lower the mass. This bounds every normalized chromatic coefficient.

Use q^j-1=r[j]_q, [j]_q<=_Lc b q^(b-1), and r<=_Lc q. Keep one explicit r. Consequently each genuine-defect scalar after rebasing is <=_Lc r * b^(3b) 2^(b^2+2b) q^(4b^2). This estimate also bounds the defect-free scalar differences: their factor q^d-1 has d<=b^2 and there are at most b! word weights. It bounds every commutator scalar as well, which is simply r after rebasing, with its sign tracked separately.

Here and below bounding a positive scalar by a multiple of a q monomial is a coefficient-cone comparison: the remainders can be written with nonnegative exponents, by Gaussian polynomial degree and coefficient-sum bounds, [j]_q bounds, and q^a-q^c=q^c r[a-c]_q for a>=c>=0. We do not use a numerical inequality or divide by r after a sign comparison.

### 3.3. Explicit overcount of records per allocation

Fix an allocation L. Only its <=b active ranks can occur in an error record: if a crossing repair activates a formerly stationary neighbor, that rank is counted in L; all rank-labelled scalar slots are also counted. The following redundant encoding bounds the number of records with that allocation, before their scalar weights are applied.

* Choose the error category (genuine defect, scalar difference, commutator), the six degrees u,h,v,s,g,d in {0,...,b}, the scalar h degree vector on the active ranks (each entry <=b), and the subset of G_b factors on each active rank (at most 2^b choices per rank). The x extra-degree slots have their deterministic allocation.
* Choose the two outer occupied-layer compositions (at most 2^b each), the middle ternary word (at most 3^b), and the partition of its elementary monomial (at most 2^b choices, with its scalar coefficient bounded above). The products of elementary factors can be put in a fixed order because they commute. The layer index sums are already performed by the exact geometric identity, so there is no additional index count.
* Serialize the b slots. Each has a rank among the <=b active labels, a type among W,V,T,scalar, and at most 16 route/mark possibilities (including which binomial term is taken). The trajectory heights are then determined by the starting list and the slot increments. For middle factors the partition determines the block boundaries, and a serialized simultaneous block determines the selected ranks and its W/V intermediate list, so no separate intermediate choices are needed. For an outer inverse layer the shear order is fixed; a shear geometric stay is serialized immediately before its move, and the terminal diagonal-inverse stays are serialized in rank order. The layer composition determines its block boundaries. Given such a record the nontrivial shears, loops, and selected ranks are determined; all unselected identity factors are unique. The scalar slots have their recorded labels. Thus (64b)^b is an overcount for these choices.
* For commutator records additionally record the initial word of operator/scalar types (at most (b+3)^b), its swap index and a flag specifying whether and which crossing repair was used (overcount (b+1)^3). The selected virtual route is recovered from the corresponding one or two consecutive slots, or from the repaired neighboring slots and this flag. In particular the repaired rank labels do not hide an unbounded multiplicity.

A bound for the number of records in all categories, allowing all the redundant data simultaneously, is therefore

    3 (b+1)^(b+9) 2^(b^2+3b) 3^b (64b)^b (b+3)^b
       <= 2^(20(b+1)^2).

For instance log_2(b+1)<=b, log_2(b+3)<=b+1 for b>=1, and direct substitution gives the displayed generous exponent. The ordinary multiplicities in scalar differences were already bounded in Section 3.2. Multiple coinciding q monomials or different chromatic patterns are not identified in this overcount.

Combining Sections 3.1--3.3, the absolute majorant of every coefficient of Z_b-M_b, in the signed certificate just constructed, is bounded by

    r * 2^(26(b+1)^2) q^(16(b+1)^2) P_can.                         (4)

Indeed the scalar numerical exponent from Section 3.2 is <=4b^2+2b, and the total exponent shift is <=4b^2+6b^2+4b; the constants in (4) safely dominate these. Crucially this is a bound per allocation and then summed over allocations, not a bound by the number of ranks or by the span of the lists. The constant coefficient of the error is in fact nonnegative, because at t=0 the exact q-Gauss expansion is just the full H coefficient, whereas the main term is its all-free pattern. Thus only coefficients of positive t-degree can hurt the positive-translation transforms.

## 4. Paying every high transform

For a full unmarked T path of b slots from A to C, let u be its number of V-up halfsteps. After the forced-binomial removal its main-term t-polynomial is its raw weight times a product of M=2b-u-s_- factors 1+t q^(-h), one for every U halfstep except the forced down crossings, and one for every V-stay. Indeed a W-stay plus its tI root is q^a(1+t q^(-a)), as is a V-stay; a W-down has its usual binomial and a V-up has no root. All root heights h are actual starting or intermediate heights and are >=-b. Since u>=s_+, M<=E. Also u<=b-s_- because on each downward rank its W-down count is at most its L_i slots, giving its V-up count <=L_i-(a_i-c_i). Hence M>=b. In a canonical path the extra diagonal routes all use V-up, giving u=b-s_- and M=b exactly.

Consequently Q_M(X) is a positive sum of path monomials times

    X^(E-M) prod_(j=1)^M (X-q^(-h_j)), b<=M<=E.                    (5)

Put mathcal D_k(X^d)={d choose k}_q X^(d-k), the divided q-derivative. Its product rule is

    mathcal D_k(f g)(X)
       = sum_(i+j=k) (mathcal D_i f)(q^j X)(mathcal D_j g)(X),

by the ordinary q-derivative rule and q-Pascal (or direct checking on monomials). Applied to E linear factors, each term differentiates exactly k of them and evaluates each remaining factor at q^s X for an integer s>=0. Thus at X=q^n, n>=b, every term from (5) is Lc-positive.

For a canonical path with M=b and b<=k<E, select a derivative term leaving precisely one nonzero root undifferentiated and E-k-1 of the zero-root X factors undifferentiated. Such a choice exists: differentiate b-1 nonzero roots and k-b+1 zero roots. This term is at least

    (X-q^b) X^(E-k-1)

in Lc, since h>=-b and all argument shifts are nonnegative. Summing over the canonical subset of the main paths gives

    mathcal D_k Q_M(X) >=_Lc (X-q^b) X^(E-k-1) P_can.              (6)

For the error Q_b-Q_M, its j=0 reversed coefficient is nonnegative, as shown above. Every j>=1 with E-j>=k has divided derivative multiplier {E-j choose k}_q X^(E-j-k). The Gaussian coefficient sum is <=2^(2b), its degree <=4b^2, and the X power is <=_Lc X^(E-k-1). There are at most 2b such coefficients. Applying (4), the total negative majorant is at most

    r C_b q^(L_b) X^(E-k-1) P_can,

with the constants in Section 1. The extra derivative multipliers easily fit within the slack between 26 and 40, and between 16 and 40. For n>=L_b+C_b,

    X-q^b = r sum_(i=b)^(n-1) q^i >=_Lc r C_b q^(L_b),

since the sum contains C_b distinct terms with i>=L_b. Hence (6) pays the entire negative majorant. For k=E the error's only surviving coefficient is its nonnegative j=0 term and no comparison is needed.

We finally verify ordinary polynomial positivity, not just Laurent positivity. Every raw error path and canonical/main path has <=b rank slots with endpoints nonnegative, including virtual overlaps and scalar slots. After the forced q charge kappa, the potential bound (9) of the signed theorem applies unchanged: at negative height, missing/marked halfstays or down marks only increase the exponent relative to the minimum full-T route; at positive height even all root omissions leave nonnegative residual exponent after a forced down charge. Scalar slots satisfy the same bound. Its sum across ranks is >=-b(b+1)/2. All scalar factors have been rebased at q^(-binom(b,2)), so the lower exponent after kappa is >=-b^2. The same holds for each positive main derivative term, expanding an undifferentiated nonzero-root factor as q^(-h)(q^(n+s+h)-1): that q^(-h) is exactly the corresponding optional path mark, possibly on a U or V stay. Comparisons in (4),(6) and the final payment are sums of q^a-q^c with a>=c, retaining the lower raw monomial and nonnegative-exponent r-polynomials; hence their remainders have the same bound. This accounts for the Laurent exponents in the constructed positivity certificate.

The translation multiplier is exactly

    T_k(n)=q^(kn+binom(k,2)-kappa) (D_k/D_b)
                                      mathcal D_k Q_b(q^n).

For k>=b, n>=b, the q power before q^(-kappa) is >=b^2, and D_k/D_b is a genuine polynomial-positive product. Thus every term of the certificate is an ordinary positive polynomial in r after the indicated multiplication. Integrality follows from the termwise normalized Gaussian formula, as before. This completes the uniform high-level theorem.

## 5. Exact supplementary diagnostics and remaining obstruction

The dependency-free [checker](../sims/uniform_high_translation_agent22.py), locally executed blob 81b622332984b998fa174068796111dbf7b7f6e8, uses the independent direct normal-product determinant expansion of the signed theorem. It constructs the full additive-compound main paths by dynamic programming (with both root choices), divides the forced binomials exactly, tests all r-coefficients of the deformation error against a much smaller finite envelope, verifies r-divisibility and nonnegative constant-in-t error, and checks the canonical main-derivative lower bounds at n=b and 2b+1. Across 87 normalized minors, including widely separated relative heights and mixed displacements, all 19,010 deformation coefficients and 31,595 derivative coefficients PASS. The enormous theorem cutoff is not numerically evaluated; the unbounded proof is the explicit finite-record and path comparison argument.

The proof gives a single computable shape-independent translation threshold for the entire high-level range b<=k<=2b-delta. It does not show the necessary initial interval n<N_b, and for k<b the ratio D_k/D_b is not a positive polynomial: one needs additional r-adic cancellation of the grouped error terms. The fixed-shape eventual theorem of Agent 26 still covers those lower levels, but its threshold is not uniform in the lists. In particular the result here is not a proof of unrestricted central/gap-Newton positivity, nor of Sokal's mixed conjecture. No original-solution count increment.

Independent review invited, especially the scalar and operator sorting decomposition after forced-cut cancellation, the negative bandwidth-two repair, record multiplicities, and the exponent clearance in the q-derivative comparison.
