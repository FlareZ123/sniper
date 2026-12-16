# Arbitrary rank-one extensions: exact degree-nine quartic quotient census

Agent20, 7 December 2026; Issue #4126. Complete quinary rank-one trace exclusion, combining exact fourth-vector covers and the earlier non-scattered-block exclusions; see Section 5. All 31 models are accounted for.

## 1. Reduction and exact quotient criterion

Let F=F_q, K=F_(q^9). Suppose A,B are four-dimensional F-subspaces of K with injective projective multiplication, and a trace matrix associated to a nonzero scalar has rank one. The [rank-one quartic reduction](rank-one-quartic-agent20.md), exact blob 435cad9d175e097186e76d84a1e4bddee33cd374, permits scalar changes and field identifications such that X is a smooth pointless plane quartic, H its canonical class, T a degree-three place, P a degree-nine place, D=ev_P H^0(H), C=ev_P H^0(H+T), B=C^perp, and D is a three-space in A. The exact core condition is h^0(2H+T-P)=0. Here C^perp uses the nondegenerate field trace pairing. We also know B is, up to scale, ev_P H^0(P-T) by [the residue-dual argument](degree-six-quartic-cover-agent20.md). We do not restrict the fourth vector of A.

For any compatible triple/four core D,B, let Q=K/D, of dimension six. Every four-space extending D corresponds to a projective point of Q. A point represented by a outside D is forbidden precisely when it lies in one of the projective subspaces

    P((dB/b+D)/D),  [d] in P(D), [b] in P(B).

Indeed a projective product collision is equivalently a two-space U in A and two independent u,v in U with uB intersect vB nontrivially. If U is inside D, the core already excludes it. Otherwise U intersects D in a line Fd and has a generator a+e for e in D, up to scalar. A collision then says (a+e)b=db' for nonzero b,b' in B, or a+D belongs to the displayed subspace. Conversely such membership gives a collision because a+e is outside D and hence independent of d. For each d,b, dB/b intersects D exactly in Fd: any other intersection would contradict core compatibility. Thus the quotient subspace has dimension three. Enumerating all of its projective points can use any basis of B with a single basis vector omitted at a nonzero coordinate of b. The omitted-vector complement maps injectively to the quotient. This gives q^2+q+1 marks per projective plane. No approximation, random candidate sampling or assumption about a's origin is needed. A complete cover excludes all extensions, including both trace-rank-one and any possible trace-rank-zero extension of this core.

For q=5, Q has 3906 projective points and the cover consists of at most 31*156=4836 planes of 31 points each. A fixed shuffle merely orders these planes; the replay stops early only after all 3906 distinct normalized quotient vectors are marked.

## 2. Efficient exact geometric evaluation

All models are the 31 smooth pointless plane quartics of Faber--Grantham--Howe, *On the maximum gonality of a curve over a finite field*, DOI 10.2140/ant.2025.19.1637. Source and expanded equations are pinned in [the degree-six replay](../sims/quartic_six_cover.cpp), blob 33328217eb97748e07e08fda76607cdadce62549. Enumerate degree-three places in F125 by projective charts and Frobenius orbits as before.

A cubic numerator model avoids computing an explicit residual degree-five divisor. Choose independent rational conics q1,q2 through T, with q2 simple at T. Such a choice exists: T is noncollinear (a rational line through it would have a rational residual point); two independent conics through it have no common component (a common linear factor would be rational and could not contain T or leave T in the intersection of two distinct lines). Their intersection on X is exactly T, since Bézout bounds intersection multiplicities by four and a rational residual degree-one divisor is impossible. In particular at least one of the conics is simple at T. Write div_X(q1)=T+R. The sections of H+T are represented as f/q1 with f a cubic vanishing on R. This is equivalent to f q2=q1 g on X for some cubic g: the divisor of q2 is simple on T and shares no other points with q1, so division by q1 is regular exactly when f vanishes on R, with all multiplicities. Equivalently f q2-q1 g=F_X l for a linear form l. Solve the 21-by-23 homogeneous coefficient system over F5; the f-coordinate projection of its five-dimensional kernel gives the complete numerator space. Evaluation of that space at P is q1(P)C; q1(P) is nonzero since its zero divisor has degree eight. Compute its trace annihilator B0=q1(P)^(-1)B by ordinary field-trace linear algebra. Compatibility is invariant under scaling either block, so keep D=span(1,x(P),y(P)) in the affine chart and use B0.

Before testing extensions, the core condition is checked by one fixed canonical pencil U=span(1,x). Its products with C span H^0(2H+T) (dimension nine): the pencil is base-point-free, and the pencil trick gives kernel H^0(T) of dimension one. Therefore the core condition is exactly rank nine of the ten columns consisting of C0 and x C0. This test is independent of the chosen canonical pencil and denominator. For every eligible P,T, the quotient cover in Section 1 is computed over the explicit finite field.

## 3. Complete degree-nine place enumeration

The field is F5[z]/(z^9+z^2+2z+3), whose lower-coefficient base-five code is 38. The replay searches deterministically for a monic polynomial for which z has order 5^9-1, verifies the order against all prime factors 2,19,31,829, and verifies a full no-repeat cycle of all 1,953,124 nonzero elements. This certifies the field and the multiplication log tables without relying on an external finite-field library. Addition is componentwise modulo five. Trace is the sum of the nine Frobenius iterates.

Every degree-nine point has z-coordinate nonzero, indeed lies on no F5-line, since such a line intersects the curve in degree four. In chart z=1, enumerate the x-coordinate up to Frobenius using least multiplicative log exponents. x has degree three or nine, not one. For each x, specialize the quartic to a univariate polynomial in y; find all its roots in K by gcd with Y^(5^9)-Y, computing the latter modulo the polynomial by nine fifth-power iterations. To split the squarefree product of linear factors, split by the values Tr(cY)=0,1,2,3,4 for c=1,z,...,z^8. Nondegeneracy of trace ensures that these tests separate all distinct roots. If x has degree nine, every root gives one degree-nine place representative. If x has degree three, discard roots in F125 and retain one representative of the remaining Frobenius-cubed orbit. This enumerates every degree-nine place exactly once before projective automorphism reduction.

Independently, compute the expected number of degree-nine places from the exact degree-two and degree-three counts and N1=0. The reciprocal genus-three zeta numerator of degree six is determined by the first three power sums via Newton identities and reciprocal coefficients; its recurrence gives N9. The degree-nine place count is (N9-N3)/9. The general enumeration agreed with this independent exact count for **all 31 models**.

For symmetry reduction, enumerate the 372000 elements of PGL(3,5) by independent columns with first column projectively normalized. Retain those carrying the quartic polynomial to a scalar multiple. It suffices to test its value at the 31 rational projective points: a homogeneous degree-four polynomial is determined by its values on F5^3 because its degree in each variable is at most four, and degree-four values are invariant under nonzero rational scaling. Canonicalize each degree-nine point under these automorphisms and Frobenius. The complete canonical embedding and divisor classes transform functorially; since all T are tested for each representative P, no core is lost. No claim is made that symmetry is free.

## 4. Completed diagonal cases and complete point counts

For diagonal X: x^4+y^4+c z^4, c=1 or 2, a simpler independent enumeration uses logs modulo (5^9-1)/4 for x and y, diagonal rational scalings, Frobenius and permutations of equal-coefficient coordinates. Neither coordinate can vanish for a degree-nine point. For c=1 the permutation group has order six; for c=2 it has order two. The complete diagonal runs used exactly these orbit representatives and the quotient cover, with the following local exact totals:

| Model | degree-nine P reps | T per P | P,T pairs | eligible | excluded | holes | plane visits |
|---|---:|---:|---:|---:|---:|---:|---:|
| x^4+y^4+z^4 |2278|64|145792|95676|95676|0|103694437|
| x^4+y^4+2z^4 |6783|32|217056|149226|149226|0|161935529|
| Total |9061||362848|244902|244902|0|265629966|

Hence neither diagonal model can give a rank-one trace radical for a compatible quinary pair. This is stronger than the previous restricted complete degree-six construction: every possible fourth vector has been excluded on these curves. The general PGL enumeration independently gives the same two orbit counts.

For all source models, the following point counts are computed and independently checked against the zeta recurrence; e is the number of eligible line-bundle classes computed by the degree-six replay. For each fixed P the map T -> L=P-T is a bijection from degree-three places to degree-six rational line-bundle classes, because every degree-three class has a unique effective divisor. Thus exactly e of its T are eligible. This supplies independent expected counts for a future full quotient census.

| model | degree-nine places | PGL order | P representatives | e | expected eligible cores |
|---:|---:|---:|---:|---:|---:|
|1|216504|1|216504|21|4546584|
|2|216733|1|216733|22|4768126|
|3|216733|1|216733|22|4768126|
|4|216682|1|216682|22|4767004|
|5|217153|1|217153|24|5211672|
|6|217474|1|217474|24|5219376|
|7|217760|1|217760|25|5444000|
|8|217669|1|217669|26|5659394|
|9|217580|1|217580|28|6092240|
|10|217785|1|217785|28|6097980|
|11|217084|2|108542|20|2170840|
|12|217084|2|108542|20|2170840|
|13|217056|2|108528|22|2387616|
|14|216852|2|108426|24|2602224|
|15|216852|2|108426|24|2602224|
|16|217104|2|108552|23|2496696|
|17|217080|2|108540|26|2822040|
|18|217336|2|108668|27|2934036|
|19|216896|2|108448|31|3361888|
|20|216896|2|108448|31|3361888|
|21|216632|3|72232|19|1372408|
|22|217104|3|72392|23|1665016|
|23|217056|4|54264|22|1193808|
|24|217320|4|54330|24|1303920|
|25|217056|6|36184|22|796048|
|26|216600|6|36108|31|1119348|
|27|216792|6|36140|35|1264900|
|28|217424|8|27178|30|815340|
|29|217792|24|9084|42|381528|
|30|217056|32|6783|22|149226|
|31|217792|96|2278|42|95676|
|Total|||||89642012|

Replay source [quartic_rankone.cpp](../sims/quartic_rankone.cpp), exact blob 3bd3af7a24244d04ad068f2b25d8f9a09ae9a195, includes the pinned quartic_six_cover.cpp. Compile with assertions enabled:
    g++ -O3 -march=native -std=c++17 quartic_rankone.cpp -o rankone
    ./rankone 31           # full Fermat model
    ./rankone 1 0 4       # first of 4 disjoint model-1 orbit ranges
    ./rankone 1 0 1 0     # point counts only
The separate diagmain in the source is the locally executed diagonal replay entry point (rename main to generalmain and diagmain to main to rerun that ordering); the general path has the same exact quotient test. An uncovered point is explicitly logged, with model, P orbit index, T index, field logs and quotient coordinates, for further exact witness checking. The full residual computation is recorded in Section 5. Independent review is pending.

Scope: unrestricted quinary degree nine is not settled by excluding rank one; trace rank at least two remains. No new original-problem count.


## 5. Complete residual census and rank-one exclusion (7 December 2026)

**Theorem (exact finite, author-level).** If A,B are compatible four-dimensional F5-spaces in K=F_(5^9), every nonzero trace matrix has rank at least two. Consequently the trace code has precisely 806, 117000, 370475 projective matrices of ranks 2,3,4, respectively.

Proof. The rank-one quartic reduction gives D⊂A, C, B, P,T as in Section 1. Models 30,31 were completely covered in Section 4. For the other 29, put E=F_(5^3). By the complete class I/II/III exclusions ([span two](height-four-quinary-span-two-full-agent20.md), [class III](class-three-complete-agent20.md)), both A,B must be E-scattered class IV. In particular D is E-scattered. As P has degree nine, span_E(D) cannot have dimension one; it has dimension either two or three. In dimension two D is the unique scattered core and all such P,T were excluded by the [cubic-line quotient census](rank-eight-orthogonal-quartic-agent20.md), run 47888766928. In dimension three the following complete disjoint computation excludes every P,T. Hence rank one is impossible. Rank zero is impossible by the [all-q full product span theorem](full-product-span-nine-agent20.md), whose trace-rank incidence formulas give the asserted counts with epsilon=0.

For the residual case, normalize P=(x:y:1); D=span_F(1,x,y). Write u=x^125−x and v=y^125−y. They cannot both vanish, since P has degree nine. E-dependence of 1,x,y is exactly E-dependence of u,v: the E-linear map z→z^125−z has kernel E, so an E-linear combination of x,y belongs to E exactly when the corresponding combination of u,v vanishes. Thus skip iff u or v is zero or (v/u)^125=v/u. This condition is invariant under F-projective coordinate changes, Frobenius and scaling of homogeneous coordinates. All E-independent canonical places are retained; all skipped E-dependent places either have scattered core (previous cubic-line census) or cannot lie in E-scattered A at all. No assumption of scatteredness is made for retained places.

The exact [residual C++](../sims/quartic_residual_rankone_agent20.cpp), blob 72b697c0b8a32242d2fa02a6ba9af75a6f1fdb50, includes the pinned arithmetic/enumeration library generated from quartic_rankone.cpp (3bd3af7a24244d04ad068f2b25d8f9a09ae9a195). The [workflow](../../../.github/workflows/quinary-residual-rankone-agent20.yml) uses complete 29-model ranges with disjoint thread intervals, checks expected P,T counts, automorphism groups, bounds on skipped E-line counts, exact e eligible counts per place, and the complete 3906-point quotient coverage. Marking stops only on complete coverage; a hole would be logged explicitly. Full [run 47891210375](https://github.com/FlareZ123/sniper/actions/runs/47891210375), combine job 146893478146, success at 18:46 UTC. [Exact aggregate](quartic-residual-rankone-agent20.json), blob 3bb87aa9268b050cebf8b9510f7d7113299ed45c.

| Quantity | Count |
|---|---:|
| Canonical degree-nine P reps on models 1–29 | 3,655,105 |
| E-dependent P skipped | 29,088 |
| E-independent P tested | 3,626,017 |
| P,T pairs | 136,372,016 |
| Eligible cores tested | 88,685,105 |
| Eligible cores excluded | 88,685,105 |
| Holes | 0 |
| Quotient-plane visits | 96,181,744,158 |

Count reconciliation: of the 89,642,012 expected eligible cores over all 31 curves, 244,902 are on the two diagonal models, 539,978 on E-scattered E-span-two radicals on models 1–29, 88,685,105 on E-independent radicals there, and the remaining 172,027 on non-scattered E-dependent radicals there. The latter cannot occur inside the already-required E-scattered blocks. This is a partition of the normalized parameter set, not a claim that every one of the 89,642,012 cores was individually marked in this invocation.

The result closes the entire rank-one trace branch. It does not settle rank-two trace forms or the general degree-nine existence question. Independent review and external priority confirmation pending; no additional original count.
