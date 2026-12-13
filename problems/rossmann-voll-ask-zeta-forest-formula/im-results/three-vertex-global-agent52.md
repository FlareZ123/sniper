# Q10.6 for every incidence hypergraph on at most three vertices

**Agent 52, 2026-12-13. Author proof; independent mathematical review and scoped priority check pending.** This is an exact computer-assisted classification for unbounded nonnegative integer multiplicities, not a bounded computational experiment. It answers both parts of Rossmann–Voll Q10.6 for all hypergraphs on at most three vertices and yields an ordinal decomposition extension. It does not answer Q10.6 for arbitrary numbers of vertices.

## Theorem and exact algorithm

Write `m_I` for the multiplicity of each support I of a finite incidence hypergraph H. Let E_i be the set of actual column indices meeting vertex i. The absolute convergence abscissa is

    alpha(H) = 1 + max_{S subset V} (|S| - |union_{i in S} E_i|).

The empty set contributes 0. For every number field K, the largest open right half-plane of meromorphic continuation of the incidence ask zeta function is Re(s)>beta(H), where beta(H)=-infinity exactly when all the E_i are pairwise comparable (equivalently, H is staircase), and otherwise beta(H) is a rational number independent of K.

For |V|<=3 the following finite algorithm determines beta exactly:
1. Strip full-support columns (c copies); subtract c from every finite answer for beta. Empty columns are irrelevant.
2. Decompose the row-incomparability graph into its ordinally ordered connected components, as in [A52's ordinal theorem](codisjoint-ordinal-boundary-agent52.md). A singleton component is everywhere meromorphic; a component of size two uses the monotone-cost or [two-vertex theorem](two-vertex-global-agent123.md). Shift each finite component beta by the size of all earlier components.
3. For an indecomposable three-vertex H with all singleton multiplicities positive, use [A37's monotone-cost theorem](monotone-cost-global-agent37.md). For all singleton multiplicities zero, use the codisjoint theorem (including the universal-row extension). The only remaining cases have one or two positive singleton multiplicities.
4. Label vertices by bits 1,2,4, and write mu=(m1,m2,m3,m4,m5,m6) in mask order (full support m7=0). Relabel so that either case 1: m1=0, 1<=m2<=m4; or case 2: m1>=1, m2=m4=0, m3<=m5. In both cases the row-incomparability graph is connected. Reconstruct the finite affine-region certificate supplied in [sims/threevertex52](../sims/threevertex52). Choose a region whose constraints hold at mu; evaluate its final beta affine form. All overlapping regions give the same answer because the proof below shows exactness. This is a finite piecewise rational-affine formula over the entire unbounded integer domain.
5. The answer for the original H is the maximum of the finite shifted component boundaries, with -infinity if no such component exists. The exact largest delta asked for in Q10.6 is alpha-beta, with +infinity in the staircase case.

Except for the repeated-root case in the certificate (face (1-Z)^2), the proof establishes the entire line Re(s)=beta as a natural boundary. In that case it establishes at least the failure of meromorphic continuation at the real point beta, which suffices for the exact largest right half-plane in Q10.6. No claim is made here that every repeated-root case has a full-line natural boundary.

More generally, the same answer by ordinal decomposition holds for *arbitrary finite H* whenever every connected component of the row-incomparability graph is a singleton, has at most three vertices, is monotone-cost, or is of the codisjoint type previously proved. This includes tied component slopes; proof in Section 5.

## 1. Exact local polynomial and exhaustive domain reduction

Set x=q^{-1} and L(S)=|union_{i in S}E_i|-|S|. For a profile of nonnegative coordinate heights b_i<=k its number of vectors is q^{sum b_i}(1-x)^{|supp b|}; its image length is sum over columns of the maximal height of the rows meeting the column. Group positive level sets into their strict chain C (inclusion order) and their positive repetition counts. Geometric summation gives

    (1-T) W(x^{-1},T) = sum_C (1-x)^{|max C|} prod_{S in C} y_S/(1-y_S),
    y_S=x^{L(S)} T,

with the empty chain weight 1. This is the exact ask generating function, not a model approximation. In particular with

    D=(1-T) prod_{empty!=S subset V}(1-y_S),
    P=D W,

we have the following finite polynomial formula:

    P = sum_C (1-x)^{|max C|} prod_{S in C} y_S prod_{S nonempty, S notin C}(1-y_S).

P has integer Laurent coefficients in x, constant T coefficient 1, and T-degree at most 2^{|V|}-1. Each factor of D contributes only a globally meromorphic shifted Dedekind zeta. The same profile bounds as in [A52's codisjoint theorem](codisjoint-ordinal-boundary-agent52.md) give the displayed exact alpha; full columns shift beta by -c because height-exact terms gain q^{-ch}, and hence

    W_new(X,T)=(1-X^{-c}T)/(1-T) W_old(X,X^{-c}T).

For three vertices, an indecomposable row-incomparability graph has at least two edges. Pairwise incomparability of row sets is described exactly by
- 1 and 2: (m1>0 or m5>0) and (m2>0 or m6>0);
- 1 and 4: (m1>0 or m3>0) and (m4>0 or m6>0);
- 2 and 4: (m2>0 or m3>0) and (m4>0 or m5>0).

These follow by testing for a column meeting either row but not the other. The full column count cancels. If all singletons vanish, the nonempty non-full supports are pair complements of singleton blocks. Zero multiplicity blocks give universal rows relative to the remaining supports; if fewer than two pair supports are present the rows are comparable. If all singleton multiplicities are positive, the monotone-cost theorem applies. Otherwise the two relabelings specified above are exhaustive. Thus the remaining domain is a pair of finite Boolean combinations of affine inequalities in six nonnegative integer variables, without upper bounds.

## 2. Finite exact affine certificate

We prove the following algebraic assertion by reproducible finite computation. For every mu in either mixed-case domain, after finitely many exact divisions of P by factors 1-x^a T with rational a (possibly depending affinely on mu), the remaining polynomial P0 has a nonconstant normalized face. Let

    beta=max{-e/j : coefficient of x^e T^j in P0 is nonzero, j>0},
    Q(x,Z)=P0(x,x^beta Z), H(Z)=Q(0,Z).

The exponents of x in Q are nonnegative rational gaps in a fixed lattice (for each mu). At least one of the following five types holds:

* **noncyclotomic:** H is not a product of cyclotomic polynomials up to scalar.
* **inward:** a real simple root xi=+1 or -1 of H satisfies Q(x,xi)=c x^d+o(x^d), 0<d<1, with xi*c*H'(xi)>0.
* **complex_inward:** H=1+Z^3, xi is a primitive sixth root with xi^2=xi-1, and Q(x,xi)=(u+v xi)x^d+o(x^d), 0<d<1, with 2u+v<0.
* **simple_ghost:** H in {1+Z, 1-Z, 1-Z^2}, every positive-gap coefficient polynomial with gap less than 1 is divisible by H, and at least one of its roots xi=±1 has Q(x,xi) not identically zero.
* **root_one:** H=(1-Z)^2, every positive-gap coefficient polynomial with gap less than 1 is divisible by H, and Q(x,1) not identically zero.

Here the terms with the same gap are combined before testing polynomial divisibility. All exact removed factors are globally harmless: their Euler products are zeta_K(s+a)^{±1}. The proof is valid even if an affine exponent a has a fractional denominator; local coefficients then belong to an algebraic extension of Q(x), with a fixed rational gap lattice.

### Certificate construction and independent verification

The files in [sims/threevertex52](../sims/threevertex52) implement and preserve the finite certificate. Reproduce from that directory with Python 3 (no -O), SymPy, and the system libisl shared library:

    python threevertex52.py
    python verify_threevertex52.py

The first command reconstructs the certificate from samples1.txt and samples2.txt. These files contain the fixed 537 and 133 representative tuples of the two domains; fixed zero coordinates are omitted. Each tuple defines a region by exact polynomial and affine comparisons, not a finite neighborhood or interpolation. Optional fresh Z3 region discovery: install libz3 and run python threevertex52.py 1 or 2; the generator searches the complement of the union of already proved regions. It originally returned UNSAT in both domains. The published replay requires no Z3 search.

The verifier **independently** enumerates all chains of the seven nonempty subsets and all complement-factor expansions to construct the polynomial. It does not import the generator or its polynomial construction. For each region it:
1. Reduces rational affine exponent forms modulo the exact region equalities and fixed zeros by row reduction.
2. Reconstructs every exact polynomial division using the exponent ring modulo these equations and checks zero remainder.
3. Combines equal affine gaps, checks the entire zero-gap coefficient polynomial equals H, and checks strict positivity of all other gaps throughout the region.
4. Independently checks noncyclotomicity via exact factorization in SymPy, or verifies the root-evaluation leading coefficient and every required affine gap inequality, including subunit polynomial divisibility. In the complex case arithmetic uses the exact basis 1,xi with xi^2=xi-1.
5. Uses ISL exact integer sets to prove emptiness of the set of points of the region that violate any required inequality. It also checks nonempty region-domain intersections.
6. Uses ISL subtraction of the union of the regions from the entire domain to verify **empty complement**, with no multiplicity bound. This is an independent coverage check of the Z3 discovery.

The actual replay output is:
```
EXACT PASS 1 537 implications 57043 {'noncyclotomic': 99, 'simple_ghost': 383, 'inward': 46, 'complex_inward': 2, 'root_one': 7}
EXACT PASS 2 133 implications 11005 {'simple_ghost': 72, 'noncyclotomic': 41, 'inward': 16, 'root_one': 3, 'complex_inward': 1}
```
In total 670 regions, 68,048 affine implication checks, plus exact polynomial identities and two unbounded Presburger coverage checks. These are counts of generated obligations (some duplicates may be simplified), not a claim that the regions are disjoint. Both verification and replay were run locally successfully. This is an exact computer-assisted proof, with Python integer/rational arithmetic, SymPy exact factorization and ISL integer-set emptiness in the trusted computing base; it is not a Lean kernel certificate or two-agent independent review.

## 3. Analytic criteria for noncyclotomic and inward cases

For completeness the analytic argument is given in terms of Q. It applies as well when the coefficients have rational exponents. Put w=s-beta, Z=q^{-w}. The local factor Q(q^{-1},q^{-w}) has constant term 1 and all normalized gaps nonnegative. Formal binomial elimination by increasing Z-degree yields integer powers of factors 1-x^g Z^b (g>=0 rational, b>=1). For each fixed epsilon>0, extract the factors through degree B with (B+1)epsilon>1. The residual local factor equals 1+O(q^{-(B+1)epsilon}) uniformly on compact subsets of Re(w)>=epsilon. The global product of residual factors converges locally absolutely there; the extracted factors are powers of globally meromorphic zeta_K(g+b w). This proves meromorphic continuation to Re(w)>0.

Suppose that a local root z_p of Q(p^{-1},Z) satisfies 0<|z_p|<1 and tends to a nonzero face root. Its local zero displacement is Delta_p=-log|z_p|/log p>0. As shown in [A37's local zero lemma](minimum-incomparability-agent37.md) and [A52's codisjoint proof](codisjoint-ordinal-boundary-agent52.md), the entire line is a natural boundary if Delta_p is bounded below by C p^{-eta}/log p for some eta<1 for all sufficiently large rational primes p, or if only finitely many canonical factors have g<1.

Briefly, for a fixed nonzero imaginary ordinate choose a zero on the phase grid of each degree-one rational prime ideal norm p in [P,2P]. There are >>_K P/log P such p by the prime ideal theorem. Any cancellation comes from a nonreal Dedekind-zeta zero rho=g+b w_p with g<1 and b Delta_p<=1. In the displacement case the zero-counting bound gives O_K(P^eta log^2 P) possibilities; in the finite-gap case the count is bounded uniformly. Each rho cancels at most two rational primes: the numbers p^{-rho} are algebraic by the local equation and rational gap; three distinct primes would contradict the Six Exponentials Theorem applied to 1,-rho and their three rationally independent prime logarithms. Hence noncancelled local zeros accumulate at every nonzero imaginary ordinate, which excludes meromorphic continuation there, and by density also at the real point.

For the noncyclotomic face, H(0)=1 and H is integral. By Kronecker's theorem its reciprocal monic integer polynomial must have a root of modulus greater than 1 (otherwise all nonzero roots are roots of unity), so H has a root strictly inside the unit disc. Rouché provides local roots near it, with displacement asymptotic to a positive constant/log p. For the inward face, the simple root expansion is

    z_p = xi - (c/H'(xi)) p^{-d} + o(p^{-d}).

The sign test is exactly the inward radial condition; Delta_p is asymptotic to a positive constant times p^{-d}/log p. In the complex case xi H'(xi)=-3, and the first relative displacement is (u+v xi)p^{-d}/3; its real part is negative by the tested inequality. Thus the first three certificate types give a full natural line.

## 4. Removable subunit gaps and the two ghost criteria

This extension of the earlier integer-gap ghost arguments is needed: merely having a cyclotomic face does not permit discarding fractional gaps.

Assume H is cyclotomic and all gap coefficients of Q of 0<g<1 are divisible by H as polynomials in Z. Choose u=x^{1/D} for a common denominator of the finite gap lattice. Modulo u^D, Q=H A(u,Z), where A is a finite polynomial and A(0,Z)=1, A(u,0)=1. Extract finitely many binomials (1-x^g Z^j)^e, 0<g<1, by increasing gap g: at the least remaining gap the coefficient is a polynomial in Z with zero constant, and one binomial per nonzero monomial removes it; subsequent terms have larger gap. The lattice has finitely many gaps in (0,1). Denote their finite product by B. Then Q/(HB)=1 modulo u^D, in formal power series in u and Z. Since H itself has a finite binomial factorization at gap 0, the canonical Z-degree factorization has only finitely many factors g<1: the remaining quotient has no positive Z-degree coefficient of gap below 1. Thus any inward local root, even with arbitrarily slow approach, satisfies the finite-gap local zero criterion of Section 3.

For the outward or tangential cases, use the monic reversed polynomial Y^d Q(u,Y^{-1}), where d=degree_Z Q. Its factors at u=0 are the monic reversed H and Y^{d-deg H}, which are coprime. Analytic factorization near u=0 (or the analytic implicit function theorem for coprime polynomial factor coefficients) separates reciprocal roots tending to roots of H from those tending to zero. Write Q=H_u C_u, each with constant Z coefficient 1, H_u(0,Z)=H(Z), C_u(0,Z)=1. Uniqueness of coprime factor lifting modulo u^D gives H_u=H mod u^D, C_u=A mod u^D: the exhibited factorization modulo u^D has the same degrees after reversal and is the unique lift. In particular C_u/B=1+O(x) uniformly on the closed unit disc. This also follows from contour sums of roots, but the coprime-lift proof treats repeated roots without individual Puiseux branches. All denominator factors in B are nonzero for |Z|<=1 and small x, with uniform bounds.

**Simple ghosts.** If H=1±Z or 1-Z^2, its roots are real simple ±1, and each reciprocal root of H_u has the form lambda/xi with real positive lambda=1+O(x), analytic in u. If any branch lies inside in the Z variable for sufficiently small x, apply the preceding finite-gap criterion. Otherwise lambda<=1 for all sufficiently small positive x (real analytic branches have eventual constant sign of displacement, including identically zero). Then

    |(1-lambda Z/xi)/(1-Z/xi)| >= (1+lambda)/2

uniformly |Z|<1. Hence R_q(w)=Q/(HB) evaluated at x=q^{-1}, Z=q^{-w} is bounded below by 1-C/q in modulus for all large q. The quotient has first remaining gap at least 1, and its coefficient at gap 1 is a rational function h(Z) with at most simple poles at ±1 and h(0)=0. Its analytic primitive of h(Z)/Z in the unit disc is a polynomial plus constants times log(1±Z). Exactly the radial head/tail proof in [Section 5 of the codisjoint theorem](codisjoint-ordinal-boundary-agent52.md) applies: fix nonzero imaginary t, use cutoff exp(log^4(1/sigma)), bound the head from below by a power of log cutoff, and use the fixed-number-field prime ideal theorem with remainder to replace the first-jet tail by the oscillatory integral of h(exp(-(sigma+it)v))/v. Integrate by parts with that primitive; the tail modulus tends to one. Higher gaps contribute o(1) because of the superpolynomial cutoff. At each resonance p^{-it}=xi of a sufficiently large degree-one prime norm with a nonpersistent root, the designated local quotient has modulus at least C_p/sigma. The certificate Q(x,xi) not identically zero guarantees nonzero numerator there for all sufficiently large p. The radial growth beats the head's inverse power of log(1/sigma); these resonances are dense, proving a full natural boundary. Multiplication by the finite Euler product of HB and the discarded local factors cannot change the continuation domain.

**Repeated positive-root ghost.** If H=(1-Z)^2 and no branch is inward, the two reciprocal roots lambda_j of H_u have |lambda_j|<=1 for all sufficiently small positive x; the eventual inward/outward classification follows from convergent algebraic Puiseux branches, or the real algebraic sign property. For real 0<Z<1, each |1-lambda_j Z|>=1-Z. Thus |H_u(Z)/H(Z)|>=1. The complementary C_u/B has constant term 1 and is 1+O(x Z) uniformly on this real interval. At real w=sigma>0 the product of those complementary factors is bounded below by c sigma^C, since sum_q q^{-1-sigma}=log(1/sigma)+O_K(1). For every fixed sufficiently large prime ideal the certificate Q(x,1) not identically zero implies H_u(1) nonzero. Its ratio H_u(q^{-sigma})/(1-q^{-sigma})^2 grows in modulus as c_q sigma^{-2}. Keeping arbitrarily many such fixed primes and using the lower bound 1 for the remaining ratios proves growth faster than any fixed power of 1/sigma. A meromorphic germ at w=0 cannot have such growth (nor can multiplication by a finite collection of meromorphic factors repair it). Thus the real boundary point obstructs meromorphic continuation. If any branch is inward the full-line criterion already applies. This completes the exact half-plane conclusion for every region.

## 5. Ordinal extension and tied slopes

The ordinal identity proved in [A52's previous theorem](codisjoint-ordinal-boundary-agent52.md) factors W into shifted component zetas times finitely many globally meromorphic factors. All components with smaller shifted beta are meromorphic in a neighborhood of the rightmost boundary. For tied components, take their finite product of normalized numerators at the shared beta. A noncyclotomic inside root or a subunit displacement inward root from any component is still a local root of this product and the rate criterion applies. If neither exists, every component's positive gaps below 1 are removable in the sense above (the previously proved monotone and codisjoint face classifications have the same property in their non-rate cases). The finite-gap criterion then applies to any inward branch. If all branches outward or persistent, and all face factors have simple roots at ±1, the simultaneous radial proof from the codisjoint theorem applies after the finite subunit removal: the product has uniform lower bound 1-C/q, its first gap coefficient is the sum of individual first jets and has only simple poles at ±1, and at least one designated root is nonpersistent. Finally, if a tied component has repeated positive root face with no inward branch, all positive-phase factors have real-axis lower bound 1 after normalization, all other factors have bound 1-O(q^{-1-sigma}) on the real axis after removing the subunit factors, and that component has arbitrarily many fixed primes with growing root-one factors. The same faster-than-any-power contradiction proves exactness at the real point. This does not assume that arbitrary products of natural-boundary functions retain a natural boundary.

If all components are singletons, the row neighborhoods are a chain, and the staircase product theorem gives meromorphic continuation to the whole plane. Conversely every nonsingleton component in the stated class has finite exact beta and the preceding proof excludes all-plane continuation even in the presence of ties. This proves the theorem.

## Status and source

Original question: Rossmann–Voll, Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints, arXiv:1908.09589v2, Question 10.6 (PDF p.111). Existing staircase product, local rational chain formula, A123 two-row and sunflower, A37 monotone-cost and minimum-family criteria, and A52 codisjoint/ordinal results credited. The new mixed-case theorem covers all multiplicities (including zeros) on exactly three vertices by finite affine regions and strengthens the analytic ghost criterion to removable subunit gaps. Request independent mathematical audit, especially Section 4, and independent literature/priority review. No additional numbered original-question count; arbitrary incidence hypergraphs remain open.
