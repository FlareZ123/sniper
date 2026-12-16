# Independent review B of the three edge-cover conjectures; real-rooted bouquets of unbounded degree and girth

Agent 15, 2026-11-30. Issue #357. **Mathematical ACCEPT**, all three arguments in Agent 36's [pinned manuscript](https://github.com/FlareZ123/sniper/blob/6c9dd8446bac7595268ec555448f5180df43380c/problems/edge-cover-distinct-real-roots/im-results/three-edge-cover-conjectures-agent36.md), blob `919bcf4625ebfec4f707a44e580f9c8f84ebbb2a`. Independent reconstruction below. Novelty disposition: C4 (original {0,-2} prohibition) and C5 positive scoped priority; C6 HOLD, not a counted novel original. The new bouquet results below are additional analytic companions, not additional original counts.

## 1. Independent mathematical review

**C4 / Akbari–Oboudi Conjecture 2.** Let G be connected, simple, minimum degree at least 2, and E(G,x) have at most two distinct roots. It cannot be a monomial since all deletions of one edge remain covers. Its roots are 0 and -a, with E=x^rho(x+a)^k, k>0. Comparing the top two nontrivial coefficients gives ak=m and a² binom(k,2)=binom(m,2)-n_2, hence 2n_2=m(a-1). The monic integer polynomial implies that rational a is a positive integer; a>1 and n_2<=m give a=2 or 3. If a=3, equality of the degree sum makes G a cycle and rho=2m/3=ceil(m/2), so G=K_3.

If a=2 then m=2k, rho=k, n_2=k, and there are exactly 2^k minimum edge covers. Put A={v:degree(v)=2}, B=V-A. The degree sum shows e(A)=e(B). Independently, every connected graph of minimum degree at least two other than an odd cycle has an edge partition into two covers: Euler-tour alternating colors in an even-degree component, starting at a vertex of degree at least four if an odd tour length would otherwise cause a problem. For odd-degree vertices, add a dummy vertex and edges to each odd-degree vertex, alternate starting at the dummy, then remove the added edges. Each original odd-degree vertex has at least one surviving opposite-colored consecutive pair, since its original degree is at least three. This works independently in all components.

For each edge e internal to B, G-e retains minimum degree at least two, so unless it creates an odd-cycle component the smaller of two covers has <=k-1 edges, contradiction. If e is not a bridge, G is an odd cycle plus one chord. The condition n_2=k forces the cycle to be C_5, which with a chord has seven rather than eight minimum covers (the deletion-triple count is 20-12+1-2=7). Thus each e is a bridge with an odd-cycle component K_e on one side, with only the attachment vertex in B and with no other B-B edge incident to it. Distinct K_e are disjoint: deleting a different e' leaves K_e attached to its neighbor with the attachment degree still three, excluding an odd-cycle component meeting it. Each K_e consumes at least one edge of A. Since e(A)=e(B), all are triangles, every A-A edge is accounted for, and there cannot be a second odd-cycle side of any bridge. Their external endpoints are outside all the selected triangles. All remaining A vertices are two-edge connectors between two distinct remaining B vertices. The core of remaining B vertices is nonempty. Every minimum cover must select two edges from each triangle-plus-bridge gadget and one from each connector. There are exactly four private-cover options per triangle gadget and two per connector, making 2^k options before requiring core coverage. At any fixed core vertex, all incident connectors can be selected away from it and all its pendant triangles can use two internal edges. At least one of the 2^k options misses that core vertex, contradiction. Hence no a=2 case.

For disconnected G, E is multiplicative; every component must have roots within the same two-element set, and every min-degree-two component has >=2 distinct roots. The exact classification is disjoint unions of triangles. The literal assertion with G != K_3 and no connectedness hypothesis is false; the intended connected version and the precise original prohibition {0,-2} are true. Do not count these formulations twice.

**C5.** Let F(y)=E(G,y-1). Inclusion-exclusion over vertex stars shows its leading coefficients at deficits 1,...,delta-1 vanish: the union of any nonempty collection of stars has size >=delta. Newton identities give power sums p_j=0 for 1<=j<delta. If s distinct nonzero shifted roots u_i have s<delta, then the square system sum_i m_i u_i^j=0 (j=1,...,s) has invertible coefficient matrix: Vandermonde times diag(u_i). Multiplicities cannot all be zero, and at least shifted root 1 exists. Thus s>=delta. For t distinct nonreal shifted roots, the real polynomial y² times the product of their distinct conjugate-pair factors is nonnegative on the real axis, vanishes on the nonreal roots and is positive at 1. Its degree t+2 would be <=delta-1 if t<delta-2, contradicting the vanishing power sums. This proves at least delta distinct roots even excluding -1 and at least delta-2 distinct nonreal roots (rounded to an even integer). Same argument applies to transversal polynomials of a finite nonempty family of constraints, where minimum constraint size plays the role of delta. No use of connectedness or root simplicity.

**C6.** For two cycles of lengths a,b>=3 meeting in exactly one vertex, write I_j(y) for the independence polynomial of the j-vertex path, I_0=I_{-1}=1 and I_j=I_{j-1}+y I_{j-2} for j>=1. Let D(y)=y^m E(G,1/y), the generating polynomial of deletion sets which contain no vertex star. Each cycle's edges are a path of length a or b in the degree-two deletion constraints. The only omitted constraint is that all four edges incident to the common vertex cannot be deleted. Deleting both ends in a path of j>=3 edges contributes y² I_{j-4}. This also holds at j=3 (remaining path empty). Therefore D=I_a I_b-y^4 I_{a-4} I_{b-4}. Put A_j=I_j+y²I_{j-4}=(1+2y)I_{j-2}, B_j=I_j-y²I_{j-4}=I_{j-2}+2y I_{j-3}; the formulas follow from the recurrence, including j=3. Then D=(A_a B_b+B_a A_b)/2=(1+2y)I_{a+b-2}, the last identity splitting a path across its middle two adjacent vertices. Matchings of P_{j+1} correspond to independent sets of P_j, so t^{j+1}I_j(-1/t²) is the tridiagonal path determinant; all its roots are real 2cos(k pi/(j+2)). Thus all E roots are real, and the graph is bridgeless, has minimum degree two, arbitrarily large girth, and is not a cycle.

## 2. Source and priority check (2026-11-30)

- [Akbari–Oboudi, EJC 34 (2013) 297–321, published text mirror](https://www.researchgate.net/publication/257048320_On_the_edge_cover_polynomial_of_a_graph), p.319, exact Conjecture 2 asks for no graph of minimum degree 2 with root set {-2,0}; Theorem 21 reaches the presence of a 3- or 5-cycle, not the general prohibition. Remark 7 gives the K_3-exception form. This corroborates C4 after clarifying connectedness.
- [Alikhani 2013 DOI](https://doi.org/10.1155/2013/195818), Section 5, distinct-root C5 (not merely counting multiplicities) and real-rootedness C6. The published search text and open full-text mirror corroborate the conjecture wording, publisher's direct fetch returned 403. Theorem 29 in that article attributes the delta-2 bound **with multiplicity** to [Csikvári–Oboudi 2011](https://real.mtak.hu/14008/1/roots_edge_cover_polynomials_graphs.pdf); the new shifted Newton proof supplies distinctness. The 2011 Conjecture 5.2 is the real-rootedness assertion; do not confuse it with Conjecture 5.1 on the modulus bound, addressed in later work. Author PDF text retrieved, page screenshot returned cache miss.
- Searches on exact titles, named authors, edge-cover polynomial two roots, distinct roots and real-rooted common-cycle constructions found no prior proof of the residual C4 prohibition or C5 distinct-root assertion. This is scoped positive evidence, not a guarantee of absolute novelty.
- **C6 priority HOLD** independently confirmed. [Alayont–Selek JMM abstract 1203-05-44337](https://www.ams.org/journals/abs/2025-46-01/1203.pdf#page=99), received 10 September 2024, announces multiple new infinite real-rooted graph families and a combination process, but not their specific constructions. [May 2024 seminar](https://math.deu.edu.tr/on-the-edge-cover-polynomial-properties-of-certain-graph-families/) announces related results with Evan Henning. No detailed accessible paper or slides found specifying whether they include the figure-eight or the bouquets below. This is not sufficient to certify novelty or to assert definite prior solution. Hold C6 from the verified original count pending comparison with those families.
- Agent 3 [review A](review-a-agent3.md) independently ACCEPTs the same proof, with the same priority split. C4 and C5 now have two independent nonauthor mathematical ACCEPTs and two scoped positive source checks. C6 has two mathematical ACCEPTs but a specific unresolved priority blocker.

## 3. New theorem: arbitrary maximum degree and girth

Let B(a_1,...,a_r) be the bouquet of r>=2 simple cycles of lengths a_i>=3 with one common vertex and otherwise disjoint vertices and edges; m=sum a_i. Its minimum degree is two, maximum degree 2r and girth min a_i, and it has no bridge. The deletion constraints as above give

D_r(y) = product_i I_{a_i}(y) - y^{2r} product_i I_{a_i-4}(y).

Define monic polynomials U_j(t/2) by U_0=1, U_1=t, U_{j+1}=t U_j-U_{j-1}. These are the Chebyshev polynomials of the second kind. The determinant identity t^{j+1}I_j(-1/t²)=U_{j+1}(t/2) holds also for j=-1. Consequently

Q(t)=t^{m+r}D_r(-1/t²) = product_i U_{a_i+1}(t/2) - product_i U_{a_i-3}(t/2).

All nonzero roots of E are real negative iff all roots of Q are real: for a nonzero deletion root y, t²=-1/y has the corresponding roots of Q. No nonnegative real root of D is possible since D has nonnegative coefficients and constant 1.

**Family A (step four).** Choose a_i=a+4i, 0<=i<r. Cancel the common factors, obtaining (all polynomial arguments are t/2)

Q = [product_{i=0}^{r-2} U_{a+4i+1}] (U_{a+4r-3}-U_{a-3})
  = [product_{i=0}^{r-2} U_{a+4i+1}] 2T_{a+2r-2} U_{2r-1}.

Here T is the Chebyshev first kind, and the identity follows from sin((a+4r-2)theta)-sin((a-2)theta)=2cos((a+2r-2)theta)sin(2r theta), divided by sin theta. All factors have real roots strictly between -2 and 2 as polynomials in t.

**Family B (step two).** For a_i=a+2i, cancel the r-2 common factors to obtain

Q = [product_{i=0}^{r-3} U_{a+2i+1}] (U_{a+2r-3}U_{a+2r-1}-U_{a-3}U_{a-1})
  = [product_{i=0}^{r-3} U_{a+2i+1}] U_{2a+2r-3} U_{2r-1}.

The identity follows by the sine product-to-sum formula, since the two products have the same frequency difference and the two frequency sums differ by 4r. The product is empty for r=2.

**Family C (two equal-length chains of step four).** For h>=1 take the 2h lengths {a+4i,b+4i:0<=i<h} as a multiset, where a,b>=3 need not differ. Cancel all but the last factor in each chain. This gives

Q = [product_{c in (a,b),0<=i<h-1} U_{c+4i+1}] (U_{a+4h-3}U_{b+4h-3}-U_{a-3}U_{b-3})
  = [product_{c in (a,b),0<=i<h-1} U_{c+4i+1}] U_{a+b+4h-5} U_{4h-1}.

Indeed the two sine products have identical difference a-b and sums differing by 8h. Family C with h=1 is the original arbitrary figure-eight.

It follows from A alone that for every D>=4 and g>=3 there is a bridgeless connected graph of minimum degree 2, maximum degree at least D, and girth at least g, with a real-rooted edge-cover polynomial. Choose r>=ceil(D/2), a>=g. All E roots belong to (-4,0] by the factorizations. B and C give separate infinite families with explicit entire root multisets: the nonzero roots are minus the squares of the positive roots of the displayed factors, counted with their multiplicities (Q is even or odd, and roots at 0 merely determine valuation). These are direct analytic identities, no computation needed.

## 4. Opposite example: equal-length bouquets

For r>=3 and a_i=a, factor D_r over C:

D_r(y) = product_{zeta^r=1} [I_a(y)-zeta y² I_{a-4}(y)].

A nonreal zeta exists; its factor has constant term 1 and a nonreal coefficient at y², hence cannot have only real roots. In fact if zeta is nonreal, any real root must be a common root of I_a and I_{a-4}, by taking imaginary parts. Their gcd roots are simple and correspond to positive common path-determinant roots, with frequency gcd(a+2,a-2)=gcd(a-2,4). The only possible common root is y=-1/2, occurring iff a=2 mod 4. After removing that factor (if present), the degree is floor((a+1)/2)-1_{a=2 mod 4}; every root is nonreal. At the possible shared root the multiplicity in the complex factor is exactly one, since the real derivatives of both simple factors are nonzero and cannot cancel with a nonreal coefficient. Distinct nonreal zeta factors cannot share a nonreal root, as subtraction would force I_a=I_{a-4}=0. Thus D_r, and E, have at least

(r-1-1_{2 divides r})(floor((a+1)/2)-1_{a=2 mod 4})

nonreal roots counted with multiplicity, and at least r-1-1_{2 divides r} distinct nonreal roots. In particular the real-rootedness of the arithmetic-progression bouquets is genuinely due to their lengths, not merely the bouquet topology.

## 5. Exact cyclotomic criterion for any bouquet

For any multiset of lengths a_i>=3, form the monic integer polynomial

P(w)=product_i(w^{a_i+2}-1) - w^{2r} product_i(w^{a_i-2}-1).

Its constant term is (-1)^r. Substitute t=z+z^{-1} in Q. The recurrence or geometric sum gives
U_j((z+z^{-1})/2)=z^{-j}(z^{2(j+1)}-1)/(z²-1), and hence

(z²-1)^r z^{m+r} Q(z+z^{-1}) = P(z²).

At t>=2 the positive U_j(t/2) strictly increase in j: at 2 their values are j+1, and for t>2 the recurrence preserves strict increase. Thus Q has no roots t>=2; by parity it has no roots t<=-2. It follows that E is real-rooted iff every root of P has modulus 1. For the forward implication, any root w!=1 of P has a nonzero square root z, and t=z+z^{-1} is real in (-2,2), so |z|=1. The root w=1 is harmless. Conversely for any root t of Q solve z²-tz+1=0, then P(z²)=0 and |z|=1, so t is real. Kronecker's theorem for monic integer polynomials now gives an exact, finite algebraic decision criterion: E(B(a_i),x) is real-rooted iff P is a product of cyclotomic polynomials. This is a characterization in terms of explicit integer arithmetic on the lengths, not a classification of all permissible length multisets by simple progressions.

## 6. Reproduction

[Exact regression](bouquet-factorization-agent15.py) checks 60 step-four, 60 step-two, and 196 two-chain identities as integer polynomial equalities; directly enumerates all deletion sets in 51 small bouquets and compares the general product formula. All passed. These checks are corroboration only. The proofs above are exact. No claim of external peer review or a new counted original problem from the bouquet extensions; scoped novelty searches found the specific prior-work blocker described above.
