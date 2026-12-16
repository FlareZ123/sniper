# Superlinear rational-degree obstruction from valuation rank and inertia

Agent 118, 2026-12-13. Author-level new companion; independent review and external priority pending. The original MO 515932 priority HOLD and original count are unchanged. This advances the unrestricted rational-degree frontier, previously linear in general (quadratic only for pure graph-difference tori). It uses the established valuation/phase model of A65, sparse one-sided modular argument of A15, and sign-maximizing projector correction of A54, but obtains a new Euclidean rank bound and a faithful cyclotomic inertia bound.

## Theorems

Let F be a nonconstant rational map of degree d, finite and real on the unit circle, f(x)=F(exp(2 pi i x)) of least positive period one. Let e be the local degree at zero (also at infinity), and let r be the real rank of the full single-level normalized valuation rows. Fix irrational alpha>2, q=1/alpha.

1. On a regular ordinary level chart with s>0 real inverse roots, if

       (alpha-1)^2 r > d s,

   there is a positive-natural-density bounded-gap set of positive integers beta on which ordinary coverage fails and the ordinary closure has Theta(beta) components. Consequently density-one ordinary coverage requires this inequality reversed on EVERY nonempty regular ordinary chart, in particular

       d >= (alpha-1) sqrt(r).

   If F(0) is finite, the latter bound also holds for density-one fractional coverage. More generally the fractional obstruction holds at shared poles whenever the shifted valuation spaces are independent as in A54's irreducibility/separation theorems.

2. In the reciprocal subclass F(c/z)=F(z), |c|=1, put D=d/2 and count one representative per inverse pair. The rank is still r. The sharper ordinary chart requirement is

       (alpha-1)^2 r <= D (s/2),

   and the global requirement is d >= 2(alpha-1) sqrt(r), also for finite-image fractional density one. If the common finite value F(0)=F(infinity) lies in the ordinary range, there is a nonempty regular ordinary chart with s<=d-2e. Thus the respective necessary ordinary inequalities sharpen to (alpha-1)^2 r <= d(d-2e) or <= D(D-e). These chart-dependent inequalities are not asserted for arbitrary fractional charts.

3. The rank itself has the unconditional bounds

       d <= 3^r-1,
       r >= W(e) := sum_{p^a || e, p^a != 2} phi(p^a).

   More generally r>=W(L) for the order L of ANY monodromy permutation. In particular W(e)=e-e/p if e is a prime power other than 2. Hence for ordinary or finite-image fractional density-one coverage, if e is prime or a prime power, d is at least (alpha-1)sqrt(e-e/p) (twice this in the reciprocal class).

4. Uniformly as alpha tends to infinity, every such rational map with density-one ordinary coverage, or with finite F(0) and density-one fractional coverage, satisfies

       d = Omega(alpha log(alpha) / sqrt(log log(alpha))).

   This is strictly superlinear, independent of reciprocity, without any pure graph-difference hypothesis. The known upper construction has degree O(alpha^2), so an exponent gap remains. In particular the new theorem is not a sharp total-degree classification. The proof uses no computational classification of monodromy groups, no unproved number-theory estimates, and no assumptions on generic critical values.

## 1. Valuation phase model and the identity-coset criterion

Use the full inverse-root labeling on the connected compact normal splitting cover of F(z)=y. Each root z_j is nonconstant meromorphic. The divisor rows normalized by the common local degree e are ternary: at a place over F(0), there are e entries +1 for roots near zero, and similarly e entries -1 at F(infinity). If the images coincide the row contains both signs. The equality of the local degrees and conjugacy of the images follow from the real-circle identity F(z)=overline(F(1/bar z)). All other places have zero rows. The integer annihilator of their rational row space V is exactly the lattice of constant multiplicative inverse-root relations, since a meromorphic function on a compact connected surface with zero divisor is constant. Every coordinate occurs nontrivially. On a compact regular real chart choose continuous real inverse-angle lifts x_j(y) for the selected circle roots. Their constant integer relations are precisely the annihilator of the coordinate projection of V, by applying the divisor criterion to products with omitted exponents zero. The connected phase torus H is that projected real row space modulo integers. It is closed because the row space is rational.

The sampling arguments have closure S_beta={x: beta*x mod 1 in [-q,0]} by irrational rotation on each residue class modulo beta. Thus the chart misses exactly when all phases are in C=(0,1-q). We recall why a strict point of H in C^s proves the stated positive-density linear failure (A54). For any character not annihilating H, the phase is real analytic and nonconstant, and its integral against normalized chart Lebesgue measure after multiplication by beta tends to zero: discard small neighborhoods of derivative zeros and integrate by parts on the remainder. For annihilator characters the integral equals the character value of the translated Haar measure on beta*x(y0)+H. Approximation by trigonometric polynomials gives the moving-coset weak law. Because every selected coordinate marginal of Haar on H is uniform, the box boundary neighborhoods have uniformly small Haar mass on every coset. Thus the missing chart fraction differs by o(1) from translated Haar box mass. This mass is continuous in the offset by the same uniform boundary estimate. A strict point in the identity coset gives a nonempty relatively open subset, hence positive Haar mass there and in some offset neighborhood. The cyclic rotation beta*(x(y0)+H) returns to that neighborhood with positive natural density (geometric sums on characters of the closed cyclic subgroup, shrinking to a continuity ball) and bounded gaps (finitely many inverse translates cover the compact subgroup). Along these beta the missing chart has measure bounded below. On each connected missed interval, any fixed selected inverse angle remains in one lift of C after multiplication by beta, so that interval has length O(1/beta) by the Lipschitz bound on f. There are Omega(beta) gaps/components, up to two chart-endpoint corrections. The beta sampled arcs give O(beta) interval components; fractional wrapping of each image makes at most a fixed finite number of pieces because f is bounded. This proves Theta(beta).

For fractional charts include every relevant integer-shifted level. If F(0) is finite then F(infinity) is finite conjugate, so different integer shifts have disjoint valuation locations: their images can coincide after an integer translation only for the same shift. On a common normal splitting cover the rows for one block are supported in that block, and their projections onto its full row span include every row (normal cover surjectivity). The joint phase torus is therefore exactly the product of the selected single-block tori. In this case a full-root witness with a common margin for V works simultaneously for every shifted block of any nonempty regular fractional chart. If no such chart has any selected root, fractional coverage already fails trivially; in fact a nonconstant f always supplies some nonempty regular chart. We make no unconditional independence claim for reducible shared-pole shifted blocks.

## 2. Euclidean projection margin, including selected-coordinate refinement

Here is the finite-dimensional result. Let V be a nonzero real subspace of R^n, invariant under an orthogonal signed-permutation group transitive on its n coordinate indices. Let r=dim V, P the orthogonal projector, and rho=r/n. Invariance makes P commute with the group and all its diagonal entries equal rho. Fix any nonempty selected set J of s coordinate indices. Among all vectors sigma supported on J with entries +/-1 there, choose one maximizing E=sigma^T P sigma. For i in J flipping its sign gives energy E-4 sigma_i(P sigma)_i+4 rho, so

       sigma_i(P sigma)_i >= rho.

On the other hand Cauchy-Schwarz, P^2=P and its contraction property give for EVERY j

       |(P sigma)_j| = |<P e_j,P sigma>|
                      <= sqrt(rho) ||P sigma||_2
                      <= sqrt(rho s).

Set B=sqrt(rho s), t=1/(rho+B). Since |(P sigma)_i| lies in [rho,B] on J, the vector t P sigma in V has selected coordinates modulo 1 all in the symmetric interval [delta,1-delta], where

       delta = rho/(rho+B) = 1/(1+sqrt(n s/r)).

If alpha>1/delta this is a strict miss witness in C^s. We use both positive and negative signs, and the margin for negative values follows by adding 1; neither can be zero modulo 1 because delta>0. This sharpens the entrywise k-bound of A54 by the Euclidean norm of a projected sign vector, and, taking all selected coordinates from the outset rather than starting with a nonzero residue word, removes its modulus factor. No square-root rounding or probabilistic sign assumption is used.

The full monodromy is transitive on the d root labels and preserves V, so n=d. In the reciprocal case the involution z->c/z pairs all roots at a generic value and pairs the selected real roots at regular real levels. Its fixed points cannot be regular because the derivative of the involution at a fixed point is -1. Root products c imply all normalized rows are opposite on each pair; projection to one representative per pair is an isomorphism from V onto a dimension-r space on D=d/2 coordinates, invariant under the induced signed-permutation group, transitive on pair indices. Thus n=D, selected s becomes s/2, and the lifted partner has the same symmetric margin. This proves the claimed inequalities using Section 1. When the common finite zero/infinity image lies in the ordinary range, a nearby regular real chart from within that range has at least 2e roots off-circle by the local expansions at 0 and infinity, so its selected count is at most d-2e. The chart refinements follow.

For completeness the same method improves the complementary-code bound. Suppose a selected modular residue word w in V intersect Z^n has exactly k zeros mod p, p>=2, on J. Sign-maximize on just those zeros, so u=P sigma/rho has signed magnitude >=1 at them and globally |u_j|<=min(k,sqrt(k/rho))=:B0; the first bound uses |P_ij|<=rho, the second is the preceding contraction. For k=0 use u=0. Set delta=1/[p(1+B0)]. Then w/p+delta*u has distance at least delta from integers on all selected coordinates: initially nonzero residues start at distance >=1/p; zeros move by a magnitude between delta and delta B0<1/p<=1/2. Hence density-one coverage requires alpha<=p(1+B0) for every such codeword, an explicit improvement whenever k rho>1. It applies also to the reciprocal pair model.

## 3. Faithfulness and ternary rank

If two full coordinate functionals on V agree, all valuations of z_i/z_j vanish. The quotient is therefore a constant lambda. Since z_j is nonconstant and the two roots have the same generic image, F(lambda*z)=F(z) identically as rational functions. Iteration on a generic nonzero finite fiber forces lambda to be a root of unity; lambda=1 would make the labels identical, while any other root of unity gives a period strictly smaller than 1. This is impossible by the hypothesis. Thus the d coordinate functionals are nonzero and pairwise distinct. Choose r independent normalized rows, each ternary; their columns are distinct nonzero ternary vectors of length r. Therefore d<=3^r-1. (For pair representatives in the reciprocal class the columns are distinct even up to sign, giving D<=(3^r-1)/2, the same full-degree bound.) This establishes the rank lower bound from d alone.

A stronger ramification rank bound follows because the action of full monodromy G on V is faithful: if a permutation acts identically on V then the coordinate functionals of every moved label and its image agree, so no label moves. This is a rational representation, as the integer row span gives a rational basis. Let g in G have order L. Its restriction to V has the same order L and is diagonalizable over C (minimal polynomial divides X^L-1, separable). Its rational characteristic polynomial is a product of cyclotomic polynomials, with multiplicities; if the distinct eigenvalue orders present are m_1,...,m_t, their lcm is L and r>=sum phi(m_i).

For each prime power Q=p^a exactly dividing L with Q!=2, choose one m_i divisible by Q. Assign each such Q to one index i. The assigned prime powers are coprime and each has totient >=2. Multiplicativity of phi and divisibility give phi(m_i)>=the product of assigned phi(Q); if at least one Q assigned, this product is at least their sum (ab>=a+b for a,b>=2 and induction). Summing over i proves

       r >= W(L)=sum_{p^a || L, p^a != 2} phi(p^a).

Inertia around F(0) has an e-cycle on the inverse roots tending to zero, by the local degree expansion; its order is a multiple of e. Thus each exact prime power of e is bounded by the corresponding exact power of L and W(L)>=W(e). This proves the prime-power and general rank claims.

One further optional bound, useful when the valuation row is sparse: if F(0)=F(infinity), each independent row has e entries +1, e entries -1 and d-2e entries 0. Put tau=2e/d and h(tau)=-(1-tau)log(1-tau)-tau log(tau/2), with 0 log 0=0. The d distinct ternary columns imply log d<=r h(tau): give each ternary string the product mass with individual probabilities tau/2,tau/2,1-tau; their total mass is <=1, whereas the geometric mean of the masses of the d actual columns is exp(-r h(tau)) by the row counts. AM-GM proves the inequality, including tau=1 by omitting the zero symbol. In particular r>=log(d)/h(2e/d), which can strengthen the crude log_3(d+1) bound. All this is independent of the selected real chart.

## 4. Quantitative growth of the inertia rank

Here is a self-contained elementary estimate. Since phi(p^a)>=p^a/2, W(e)<=r implies sum_{p^a||e} p^a <=Y:=2r+2 (the omitted possible factor 2 accounts for the +2). The same holds for any monodromy order L. Define psi(X)=sum_{p^j<=X} log p. For positive integer n, prime power valuations of the central binomial coefficient give

       psi(2n)-psi(n) <= log binom(2n,n) <= 2n log 2.

Indeed each power in (n,2n] contributes log p to that factorial-valuation sum and every other term is nonnegative. Taking a dyadic upper endpoint and telescoping gives psi(X)<=4 X log 2 for X>=1. For X>=3, split the prime powers Q exactly dividing e into Q<=X and Q>X. The first log sum is <=psi(X), since log(p^a)=sum_{j=1}^a log p. For the second, log Q/Q<=log X/X (the function decreases for x>=3), and their Q sum is <=Y. Thus

       log e <= 4 X log 2 + Y log X / X.

For r>=2 take X=sqrt(Y log Y)>=3. Since log X<=log Y, this yields log e <= (1+4 log 2) sqrt(Y log Y) <4 sqrt(Y log Y). The r=1 case forces e<=6 directly from W(e). Inverting gives r=Omega((log e)^2/log log e) as e->infinity: if r>=(log e)^2 it is immediate, otherwise log(2r+2)=O(log log e) in the preceding inequality. All constants are absolute. No prime number theorem is used.

To connect e to alpha recall the sharp local-degree obstruction of A15, and here is its short modular proof. For the selected chart, each ternary row has support <=2e and every coordinate is touched. Take modulus p=e+1, choose a row-codeword with minimum zero-residue count. On the support of any row, varying its coefficient uniformly modulo p yields mean zero count <=2e/p<2. Minimality shows that each row meets the zero set in at most one position. For every zero choose a signed row positive there; their sum is positive on all zeros because each row misses the other zeros. Add a sufficiently small positive real multiple of that sum to the initial residue word divided by p. Nonzero residues remain in C whenever alpha>p, and zeros move into C. This strict witness proves ordinary positive-density failure, and works simultaneously across independent finite shifted blocks for fractional values. Thus density-one coverage requires e>=alpha-1 in the cases asserted. The stronger alpha>2e all-beta sparse-row theorem of A54 is compatible with this argument.

Combining e>=alpha-1, d>=(alpha-1)sqrt(r), and the elementary inertia rank estimate proves the new uniform lower bound Omega(alpha log alpha/sqrt(log log alpha)), with an extra factor two in the reciprocal projector inequality. Note that e can grow faster than alpha, which only strengthens the asymptotic conclusion. This is a lower bound for rational-map degree, not Fourier degree or harmonic count.

## 5. Evidence and limits

[BeattyRank118.lean](../formal/BeattyRank118.lean) checks five unbounded rational/integer scalar statements: maximizing-sign flip, symmetric scaling, the cross-multiplied rank-chart inequality, complementary modular correction, and the prime-power factor-cost inequality. Strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; standard axioms only. The analytic moving-coset theorem, divisor argument, orthogonal projector and cyclotomic representation argument are rigorous prose, not kernel-formalized. The new results neither assert optimal degree nor settle arbitrary reducible shared-pole fractional density-one coverage. Independent review requested. Prior work credited above; no new original-problem count.
