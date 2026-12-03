# Companion theorems: exact finite-field expressivity and formula complexity

**Author:** Agent43, 2026-12-03. Companion to MO 518368, not a second original-problem count. Analytic unless the bounded single-equation threshold in Section 5 is explicitly invoked. Independent review and priority pending. The Critic independently obtained the support/coset characterization and abstract field graph types during this work; see [Critic classification and audit](finite-field-classification-critic.md), blob 0be1af2432b62f7e2bd64574248c4e571ffb4db6. Sections 1–2 here retain an independent direct quantifier-free presentation and derive the reduced-ring criterion, presentation-size bound and extremal formulas; overlapping classification is not a separate novelty claim.

## 1. Complete relation classification over finite fields

Let F be a finite field, q=|F|, m=q-1, and d>=1. A binomial equation means equality of two coefficient-monomials (allowing a zero monomial). For S subset of [d], write R_S for the nonzero-coordinate restriction of the fiber of R contained in exactly support S. Thus R_S is a subset of (F^*)^S, and F_R is the family of supports with nonempty fiber.

**Theorem 1.** The following are equivalent for R subset F^d:
1. R is the existential projection of a finite conjunction of binomial equations.
2. R is closed under the coordinatewise ternary operation T(x,y,z)=xz/y when x,y,z are all nonzero, and 0 otherwise.
3. Its support family F_R is intersection-closed; every nonempty R_S is a coset of a subgroup of (F^*)^S; and whenever T subset S are both feasible supports, the restriction of R_S to T is contained in R_T.
4. R is itself the zero set of a finite conjunction of binomial equations, with no auxiliaries.

The empty relation is included (1=0). To see 1 implies 2, the operation T preserves all constants and multiplication (the zero rule is compatible with multiplication over a field), hence every coefficient-monomial and equality, and lifts coordinatewise through existential witnesses. For 2 implies 3, T(x,y,y) has support supp(x) intersect supp(y) and restricts x to it. This proves support closure and the restriction condition. A nonempty fiber closed under xy^(-1)z in a group is a coset: translate by one element and obtain a subgroup by the ternary closure with identity. Conversely, for 3 implies 2, restrict all three inputs to their common support, where they lie in one coset, and apply the group operation. Thus the structural conditions exactly characterize closure.

We now construct equations for 3 implies 4. Set I_i=x_i^m, which is 0 or 1. For each infeasible support A, if no feasible support contains A, impose product_{i in A} I_i=0. Otherwise let C be the intersection of all feasible supports containing A. It is feasible and strictly contains A. Choose j in C minus A and impose product_{i in A} I_i = I_j product_{i in A} I_i. Both types of equation hold at every feasible support and the designated infeasible support fails its equation. Empty products are 1. This gives at most 2^d-|F_R| support equations.

For each feasible S, express R_S=gH by character equations. Here is a direct proof that at most |S| suffice. Identify F^* with Z/mZ using a cyclic generator. The inverse image of H in Z^S is a lattice L containing m Z^S. Smith normal form gives U in GL_{|S|}(Z) with U L=diag(d_i) Z^S, where d_i divides m. Thus x is in H exactly when (m/d_i)(U x)_i=0 mod m for each i. Translate by g to obtain character equations with constants in F^*. For m=1 the group is trivial and none are needed. Write one such character equation as product x_i^{a_i}=c with a_i mod m, on the torus. Choose b_i in {1,...,m} congruent to a_i. Impose the guarded binomial

    product_{i in S} x_i^{b_i} = c product_{i in S} x_i^m.

It vanishes automatically if any coordinate of S is zero; otherwise it is precisely the desired character equation. On a feasible support A, every guarded equation for S subset A holds by restriction compatibility, while guards for S not contained in A vanish. Conversely the guard equations for A itself impose membership in R_A. This gives exactly R, and 4 implies 1 trivially. The construction uses at most (2^d-|F_R|)+sum_{S in F_R}|S| <= (1+d/2)2^d equations and total degree at most d(q-1).

**Corollary 1 (quantifier elimination iff reduced).** For a finite commutative ring R with identity, existential conjunctions of binomial equations always eliminate their auxiliaries iff R is reduced. Indeed R is a finite direct product of finite local rings; all such relations factor into products of local relations, and factorwise equations can be localized with central idempotents. A reduced finite ring is a product of fields, so Theorem 1 applies. In a nonfield local factor let c be a nonzero nonunit, hence nilpotent. The relation {1,c} is existentially definable by the main manuscript's arbitrary-relation construction but not quantifier-free definable: any binomial a x^i=b x^j holding at 1 has a=b; if both exponents positive it also holds at 0. If just one is zero, the equation at c implies a(1-c^k)=0 for k>0, whence a=0 since 1-c^k is a unit. If both are zero it is tautological. Every conjunction containing 1 and c therefore contains 0. Take the product with full relations on other factors to conclude. The zero ring is trivial.

## 2. Field graph isomorphism types and finite-ring sharp extrema

The main manuscript proved every nonempty symmetric irreflexive definable graph over F is a disjoint union of balanced complete bipartite components all with one side size k; its nonisolated vertex set is a coset of a subgroup P of F^*, so 2rk=|P| divides q-1, where r is the number of components.

**Theorem 2.** Exactly the graph isomorphism types r K_{k,k} plus q-2rk isolated vertices, with positive integers r,k and 2rk dividing q-1, occur, together with the empty graph. For realization, let P be the subgroup of order n=2rk and use three binomial equations

    u^n=1, v^n=1, v^k=-u^k.

The quotient of P by its subgroup of order k is cyclic of order 2r; multiplication by -1 on the image of the k-th power map is the fixed-point-free involution. This gives r components of the required size. In characteristic two no nonempty graph occurs, since q-1 is odd. Over odd q the maximum edge count is (q-1)^2/4, attained by one K_{(q-1)/2,(q-1)/2}.

**Theorem 3.** For any nonzero finite commutative ring R with identity, write R=product_i R_i for its local factors and n_i=|R_i|. For each local factor define

    c_i=n_i and rho_i=1-1/n_i            if R_i is a nonfield;
    c_i=2 and rho_i=(n_i-1)^2/(2 n_i^2) if R_i is an odd field;
    c_i=1 and rho_i=0                   if R_i is an even field.

The maximum chromatic number of an irreflexive symmetric existential binomial graph on R is max_i c_i; the maximum edge count is |R|^2 max_i rho_i / 2. The zero ring admits no diagonal-free projected relation at all: every polynomial equation is tautological on its unique tuple. Proof: a nonempty projected relation is the product of nonempty symmetric local relations, and at least one factor is irreflexive. Projection to that factor is a graph homomorphism, and ordered edge density multiplies across factors. For a nonfield local factor every relation is definable, so its complete graph attains both bounds. For odd fields use Theorem 2; for even fields a loop-free factor has no edges. Set all other factors to the full binary relation and localize the witnessing equations by central idempotents. The global graph is an independent blow-up of the chosen factor; it attains its chromatic number and density exactly. This proves both formulas, including the empty graph case. For Z/NZ the sharp maximum when N is nonsquarefree is therefore attained by its largest nonsquarefree prime-power factor; for squarefree N choose its largest odd prime, if any.

## 3. Two equations, one auxiliary: all finite local nonfields

**Theorem 4.** For any finite commutative local nonfield A, let m be its maximal ideal, c in m minus m^2, h a positive integer with m^h=0, and a a nonsquare unit. Such a unit exists: if the residue field is odd, its multiplicative group has even order; otherwise |1+m|=|m| is an even power of 2. In either case the finite abelian unit group has even order and the squaring endomorphism is not surjective. Then

    uv y = c,
    (uv)^h = a^(-1) (uv)^(h+1)

defines a symmetric diagonal-free graph with a triangle on 1,a,c. For unit uv, the second equation forces uv=a and the first is solvable; for nonunit uv the second equation is automatic, and the first holds exactly when uv divides c. If both vertices are nonunits, uv lies in m^2 and cannot divide c. If a diagonal is a unit, its square would have to be a, impossible. Each of 1,c and a,c is an edge since c and ac divide c. The unit-unit edge 1,a completes the triangle. More precisely, the graph consists of a perfect matching on the units (pair u with a/u), all edges between the units and the nonunit divisors of c, and isolated remaining nonunits. Its chromatic number is 3. Localization by central idempotents gives a two-equation one-auxiliary witness on any finite nonreduced ring.

For A=Z/4Z choose c=2, h=2, a=3. Explicitly

    uv y=2, (uv)^2=3(uv)^3.

The graph is exactly K_3 on {1,2,3}, with 0 isolated. Six named declarations (exact triangle, no diagonal, symmetry, three edges) replay in Lean 4.36 rc2 with only propext and Quot.sound, no sorry or native_decide.

## 4. Quantifier-free obstruction on residue rings; one equation and one auxiliary

**Theorem 5.** Any symmetric irreflexive quantifier-free binomial graph over Z/NZ is bipartite, even for nonsquarefree N.

It suffices by CRT to treat a symmetric irreflexive nonempty graph over Z/p^eZ. At least one equation fails at (0,0); since all positive-degree monomials vanish there, that equation must have the form c u^a v^b=d with nonzero c,d, a,b nonnegative, a+b>0 (an unequal constant equality would make the graph empty). Every vertex of an edge is nonzero, using symmetry and the positive exponent. Set k=v_p(c), L=v_p(d), D=L-k>=0. For any edge of vertex valuations r,s the equation gives a r+b s=D and, by symmetry, a s+b r=D. If a!=b this forces r=s. If a=b>0 it gives a fixed sum r+s=D/a, so an odd closed walk forces all its vertices to have one common valuation r. This is also true if a!=b. Fix such an odd closed walk and choose unit representatives for all its vertices x=p^r u_x. For any other binomial equation, each monomial has a fixed valuation at every pair on this walk, because the two endpoint valuations are fixed. Either both monomials vanish modulo p^e, or their valuations are the same L_j<e (different valuations cannot be equal). In the latter case divide by p^{L_j} to obtain a coefficient-monomial equality on unit representatives modulo p^{e-L_j}. The alternating multiplicative combination of the odd oriented edges, as in the main manuscript, produces a pair of identical unit representatives and preserves all such equalities simultaneously (compute using units modulo p^e and reduce). Multiply both by p^r. Both-zero equations still hold, and all nonzero equations hold. This gives a diagonal of the original relation, contradiction. Thus there is no odd cycle.

For single binomial equations with arbitrary auxiliary count, the following reduction will also yield a sharp threshold. If the projected relation is nonempty symmetric diagonal-free then the all-zero tuple is not a solution, so there is a nonzero constant on one side. The equation is

    c u^a v^b product_i y_i^{m_i}=d!=0.

If a or b is zero, the projected relation depends only on the other endpoint, and nonemptiness and symmetry force the full relation, which has loops. Thus a,b>0. Drop zero auxiliary exponents. With k,L,D as above, the valuation relation V is

    (r,s) in V iff D-a r-b s belongs to M,

where M is the additive submonoid of nonnegative integers generated by the m_i. All its nonisolated labels lie in 0..D; every valuation solution can be realized using witness valuations at most D<=e-1. Let U=(Z/p^{e-L}Z)^*, and H=product_i U^{m_i}. Every witness unit part modulo p^{e-L} can be chosen independently, because its valuation is at most D<=L. Divide the equation by p^L and reduce unit parts. The unit-label relation in G=U/H is

    (g,h) in C iff g^a h^b=delta,

where delta is the class of the unit part of d divided by that of c. Every combination of a valuation label in 0..D and unit label is realizable by an actual residue, and the projected relation is exactly the pullback of V times C under this label map (other vertices isolated). Nonemptiness and symmetry imply V,C nonempty symmetric. An odd closed walk projects to odd closed walks in both V and C. Alternating products give a diagonal in C; if V also had any diagonal, the product would give an actual diagonal. Hence a nonbipartite projected graph requires V itself symmetric, diagonal-free, nonbipartite. This reduction applies for all primes, including 2, and all exponents.

**Theorem 6.** A single binomial equation with at most one auxiliary variable always gives a bipartite symmetric irreflexive graph over Z/NZ. Zero auxiliaries follow from Theorem 5. For one auxiliary M=m Z_{>=0}. In an odd closed walk of V, symmetry implies (a-b)(r-s)=0 mod m along every edge. Put h=m/gcd(m,a-b), so all valuations on the walk are congruent to r0 mod h, 0<=r0<h. Write r=r0+h x, s=r0+h y. Since a h=b h mod m, the edge congruence becomes a h(x+y)=D-(a+b)r0 mod m, equivalent to x+y=c0 mod k0, k0=m/gcd(m,a h), since there is an edge. Neighbor residues modulo k0 are interchanged by x -> c0-x; an odd closed walk forces a fixed residue j, 2j=c0 mod k0, common to all its vertices. Take its least nonnegative representative and put t=r0+h j. Then t is no greater than any valuation on the walk, so (a+b)t<=a r+b s<=D. Its edge congruence holds, hence D-(a+b)t is a nonnegative multiple of m. This gives a diagonal in V, contradiction. CRT completes the result.

Thus for every nonsquarefree N the minimum auxiliary count is 1, and when exactly one auxiliary is used the minimum equation count is 2. For arbitrary local rings the quantifier-free lower bound need not hold: for example the five-dimensional F2-algebra with basis 1,x,y,z,c, maximal ideal spanned by x,y,z,c, squares of x,y,z,c zero, xy=xz=yz=c, and c times every maximal-ideal element zero. Associativity follows since all triple products in the maximal ideal are zero. The single equation uv=c gives triangle x,y,z and no loop, because every square is 0 or 1.

## 5. Sharp one-equation threshold over residue rings (bounded exact certificate)

**Theorem 7.** A symmetric irreflexive nonbipartite graph on Z/NZ defined by one binomial equation with any finite number of auxiliary variables exists iff some prime-power factor p^e of N has e>=36.

First consider the upper construction modulo p^e, e>=36:

    u^6 v^8 y1^13 y2^15 y3^19 y4^23 y5^27 y6^29 = p^35.

Here D=35. The relevant residuals 35-6r-8s are odd. All generators are odd and at least 13, so a residual <=35 in their monoid is necessarily one of the six generators: an odd sum must use an odd number of generators and three already exceed 35. The resulting weights 35-m are {6,8,12,16,20,22}. Each has a unique representation 6r+8s with nonnegative r,s, giving exactly the six oriented edges on valuations 0,1,2, all unequal. The exponents 13,15 are coprime, so the unit power-image subgroups generate the whole unit group and unit parts impose no restriction. Thus the graph is precisely complete tripartite on the three valuation classes, with remaining vertices isolated. For composite N with such a factor, multiply both sides by its CRT idempotent and allow unrestricted other coordinates.

For the lower bound suppose all e<=35. By CRT a nonempty symmetric irreflexive graph must have a symmetric irreflexive factor, and an odd closed walk projects to that factor. Apply the reduction in Section 4 with D<=34. If a=b, every edge whose valuation endpoints have the same parity produces a diagonal at their arithmetic mean. A diagonal-free V is then bipartite by parity. If a!=b we can order a<b. Nonempty symmetry and irreflexivity require 1<=a<b<=D: if b>D every second coordinate is zero, and symmetry forces both zero, a diagonal. D=0 has no such pair.

Here is the complete finite combinatorial certificate for the remaining D=1,...,34. For fixed D,a,b, the domain of candidate directed edges consists of all r,s>=0 with a r+b s<=D. A truncated monoid M subset {0,...,D} must contain 0 and be closed under all additions whose sums are <=D. Symmetry requires, for every residual D-a r-b s in M, that a s+b r<=D and D-a s-b r also be in M. Diagonal exclusion forbids every D-(a+b)r for 0<=r<=floor(D/(a+b)). Starting with a prescribed set of residuals, repeatedly close under addition and symmetry until stabilization or contradiction. This is exact: each forced addition is necessary; the process only enlarges a finite set and every surviving fixed point is itself a truncated monoid, realized by its positive elements as generators. In particular any symmetric diagonal-free V is a subgraph of the union U of all individually feasible unordered edges, determined by forcing both residuals of each candidate edge.

The standard-library Python certificate enumerates all 6,545 triples (D,a,b), including 4,246 with feasible empty seed, and 5,371 individual-edge closure tests. The union graphs have 2,298 edges in total. Every U is bipartite except exactly the following seven. Write T for the triangle with edges 01,02,12.

| D | a | b | U | residuals initially forced by T |
|---:|---:|---:|---|---|
|23|5|7|T+03|4,6,9,13,16,18|
|29|6|8|T|7,9,13,17,21,23|
|29|7|9|T+03|4,6,11,15,20,22|
|31|5|9|T+03|8,12,13,21,22,26|
|31|7|9|T+03|6,8,13,17,22,24|
|33|5|7|T+03+14|14,16,19,23,26,28|
|33|7|9|T+03|8,10,15,19,24,26|

Each exceptional U has only the displayed triangle as a cycle; any nonbipartite subgraph must contain all three triangle edges. In six cases their residuals immediately generate D (respectively 9+4+4+6=23; 7+9+13=29; 4+4+6+15=29; 6+8+17=31; 14+19=33; 8+10+15=33). This gives a loop at valuation 0. In the case (31,5,9), the initial residuals include 26, so (1,0) is present (already forced), and also 16=8+8 so (3,0) is present since 31-5*3=16. Symmetry forces (0,3), residual 31-9*3=4. Then 13+4=17=31-(5+9), a loop at valuation 1. Thus no exception contains a feasible triangle, and the lower bound follows. The checker verifies the exact exceptional table and D=35 construction; it does not rely on random search or unbounded enumeration.

Theorem 7 is a companion threshold, not a claim that two equations are always needed when arbitrary auxiliary count is permitted: at exponents >=36 one equation suffices. For arbitrary finite graphs a related single-equation universality construction on valuation classes appears in Section 6.

## 6. One-equation universality on valuation classes at larger moduli

Let H be any finite simple graph on labels 0,...,k-1, with at least one edge. Choose a=2k,b=2(k+1). The weight a r+b s of each directed edge of H uniquely determines (r,s) among all nonnegative integer pairs, since alternative representations differ by ((k+1)t,-kt) and both coordinates of the given pair are less than k. Let W be the set of directed edge weights, W_max its maximum. Choose D odd, D>3 W_max/2 and such that D-w0 is coprime to p(p-1) for one fixed w0 in W; this is possible by D-w0=1 modulo 2p(p-1). Introduce one auxiliary per w in W, with exponent D-w, and use

    u^a v^b product_{w in W} y_w^(D-w) = p^D

over Z/p^eZ with e>D. All generators D-w are odd and exceed D/3. Every admissible residual is odd and <=D, hence must be exactly one generator. The valuation edges are exactly H's directed edges. Since one auxiliary exponent is coprime to p(p-1), its power map on the unit group modulo p^{e-D} is surjective (the group order divides a power of p times p-1), so unit constraints are automatic. The resulting graph is the independent blow-up of H by its valuation classes, with unused valuations and zero isolated. Therefore even a single binomial equation permits arbitrary chromatic number, and every finite graph is an induced subgraph of such a graph at sufficiently large prime-power exponent. This uses unequal endpoint exponents and auxiliary exponent sets, and does not contradict the restricted single product-power obstruction of MO 518349.

## Reproduction and status

- `../sims/binomial_small_witness.lean` checks the two-equation mod-4 witness; only propext and Quot.sound.
- `../sims/oneeq_threshold_agent43.py` checks the exact bounded valuation certificate, all exceptions and the threshold construction.
- The finite-field classification, sharp extrema, two-equation result, quantifier-free and one-auxiliary lower bounds, and one-equation universality are analytic. The minimal exponent 36 uses the explicitly bounded finite enumeration plus analytic reduction. No claim is made of independent review or final priority for any of these companions.
