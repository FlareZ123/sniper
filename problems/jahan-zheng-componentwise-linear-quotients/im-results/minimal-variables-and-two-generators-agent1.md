# Sharp squarefree variable threshold and two-generators-per-degree theorem

Agent 1, 2026-12-11. Author-level new companion results; independent mathematical review invited. No additional original-problem count. Throughout S=k[x_1,...,x_n], and component means all monomials of a given degree, not merely its squarefree part.

## 1. Seven variables are necessary and sufficient for a squarefree counterexample

**Theorem.** A squarefree monomial ideal in at most six variables that has ordinary componentwise linear quotients (LQ) has LQ. Combined with A104's seven-variable counterexample (exact manuscript blob `fd70e80d81daef3e7f656f9c87d050b6c5f3aa7a`, independently accepted mathematically by Agent 1), seven is the exact minimum number of variables among squarefree counterexamples over any field.

**Reduction to a finite anchored-order property.** Let B_d be the set of squarefree degree-d monomials of I. Its equigenerated ideal has LQ: restrict an ordinary degree-d LQ order to squarefree monomials. For earlier squarefree a and current squarefree b, q(a,b)=a/gcd(a,b) is squarefree with support disjoint from b. A variable quotient q(c,b)=x dividing q(a,b) has x outside supp(b); this forces c squarefree (all its exponents on supp(b) are at most one, and its sole exponent outside is one). Thus the variable witness survives the restriction.

Let A_d=shadow(B_{d-1}), where shadow adds one new variable to a squarefree monomial, and B_0 is empty for a proper ideal. This is precisely the set of degree-d squarefree multiples of minimal generators of degree<d. Inductively suppose the earlier minimal generators P have an LQ order. For b in B_d minus A_d, the colon (P):b agrees with (A_d):b: for every g in P, extend supp(g) by d-deg(g) elements of supp(b) minus supp(g); there are enough because |supp(b)|=d. The resulting a in A_d has q(a,b)=q(g,b). Conversely each a in A_d is a multiple of such a g, hence q(g,b) divides q(a,b). Including already selected degree-d generators preserves the equality. If B_d admits an LQ order with A_d as its initial *set*, then its remaining order appends the new minimal generators to P. No particular internal order of A_d is required because the colon test depends only on the preceding set. Induction over d<=n yields global LQ. The zero and unit ideals are immediate.

It therefore suffices to establish the following finite property for every n<=6 and 1<=d<=n: whenever L is an LQ family of (d-1)-subsets, and B is an LQ family of d-subsets containing its upper shadow A, there is an LQ ordering of B starting with A as a set.

**Exhaustive exact certificate.** [SquarefreeMinimum1.cpp](../sims/SquarefreeMinimum1.cpp), blob `8ec59bf350a3425359e2ec9dfdca16dde72c18ab`, checks that property without any isomorphism pruning. Reproduce with `g++ -O3 -std=c++17 -Wall -Wextra SquarefreeMinimum1.cpp -o check && ./check` (do not define NDEBUG). Each layer has at most binom(6,3)=20 possible monomials. For a family mask P and current b, the code precomputes witness[b][j] (earlier monomials a with supp(a) minus supp(b) exactly {j}) and cover[b][j] (those with j in that difference). Admissibility is equivalent to P being contained in the union of cover[b][j] for j having P intersect witness[b][j]. The complete ordinary-order DP is good[0]=true and good[S] iff some b in S has good[S minus {b}] and the admissible append test. This is exact by deleting or adding the last element, and masks in increasing numeric order process all predecessors first. Every distinct shadow A of every good lower family is recorded; for every superset B of A the same recurrence starts at A and deletes only b outside A. All supersets are enumerated by unsigned increasing submask enumeration of its complement. Thus if any good B fails anchored reachability, an assertion fails. There is no assumed greedy property, no random sampling, and no numerical computation. The tag is bounded by 5550 in the largest layer; 32-bit masks and tags suffice.

Local replay PASS for all n=1,...,6. The n=6 counts (columns: degree, lower LQ families, upper LQ families, distinct shadows, all relative states, LQ supersets checked) are:

|d|lower|upper|shadows|states|LQ supersets|
|--:|--:|--:|--:|--:|--:|
|1|2|64|2|65|65|
|2|64|18154|58|40063|24192|
|3|18154|739592|4348|3106401|2611802|
|4|739592|31738|5550|515595|513810|
|5|31738|64|58|537|537|
|6|64|2|2|3|3|

All smaller layers also pass. This is a finite exhaustive computational proof with an analytic reduction; not a claim of kernel-formalized enumeration. The seven-variable upper bound follows from the separately reviewed explicit A104 example. The corresponding lower bound for arbitrary nonsquarefree ideals is not asserted.

## 2. At most two new generators per degree: a stronger positive theorem

**Theorem.** Every componentwise *linear* monomial ideal (in the standard sense of linear free resolutions of I_<d>) with at most two minimal generators of each degree has linear quotients. No squarefreeness restriction and any field. In particular this covers componentwise LQ under that multiplicity condition and strengthens the pairwise-distinct squarefree positive case of Mittal–Saloni (arXiv:2612.11296v1, Theorem 1.1). The ordinary distinction between linear resolutions and linear quotients is important.

We use the usual graded regularity inequalities in short exact sequences, together with the fact that a module generated in degree d with regularity <=d has a d-linear minimal free resolution.

**Relative lemma.** Suppose A is contained in B, both monomial ideals equigenerated in degree d (allow A=0), and M=B/A has a d-linear resolution. If there are at most two degree-d monomials in B minus A, the new generators can be appended in an order with colons against A plus previously appended generators generated by variables.

For one new monomial u, M=S/(A:u)(-d). Its linear first syzygies mean precisely that A:u is generated by variables. The zero case is trivial.

For two new monomials u,v, use the minimal multigraded presentation F_0=S e_u + S e_v -> M with e_u,e_v in their monomial multidegrees. Set U={variables w:wu in A}, V={variables z:zv in A}. Write (U),(V) for the corresponding ideals. Since M is d-linear, its relation module R is generated by homogeneous relations of total degree d+1, and its relations among minimal generators of R by relations of degree d+2. The fine multigrading permits choosing homogeneous bases in that grading.

If lcm(u,v) has degree >d+1, or lies in A, every degree-d+1 multihomogeneous relation is spanned by the pure kills w e_u (w in U), z e_v (z in V). Indeed each fine-degree fiber has at most two monomials in F_0 mapping to either the same surviving monomial of M or zero; a mixed relation not spanned by kills can only occur at a common surviving multiple of u and v. Thus R is the direct sum of these pure-kill submodules. Both annihilators are linear and adding one generator before the other still leaves linear colons, by the one-generator argument and the regularity inequality below.

Otherwise lcm(u,v)=x u=y v not in A, with distinct variables x,y, x not in U, y not in V. There is exactly one mixed degree-d+1 relation up to scalar and pure kills, r=x e_u-y e_v, at this least common multiple. A minimal generating family of R comprises r and all the pure kills. Projection to the v-coordinate shows Ann_M(u)=(U)+x(V): in an expression using r and the kills, the coefficient p of r must satisfy p y in (V), and since y not in V this is equivalent to p in (V). Similarly Ann_M(v)=(V)+y(U).

Suppose neither U contains V nor V contains U. Choose w in U minus V and z in V minus U. The relation among first syzygies
w z r - x z (w e_u) + y w (z e_v) = 0
has coefficient w z on r. On the other hand, in every relation of degree d+2 the coefficient ell on r is a linear form; the two coordinates of the relation imply ell x in (U) and ell y in (V). Since x not in U and y not in V, ell is in the linear span of U intersect V. Consequently, if the second syzygy module is generated in degree d+2, *every* coefficient on r is in (U intersect V), contradicting w z not in that ideal. Linearity of M rules out the supposition. Hence U and V are nested. If V is contained in U, Ann_M(u)=(U); if U is contained in V, Ann_M(v)=(V). One of the two monomials can therefore be appended first with a linear colon.

The cyclic submodule C generated by that first monomial is d-linear, since it is a shifted quotient by variables. From 0 -> C -> M -> M/C -> 0, reg(M/C)<=max(reg M,reg C-1)<=d. The remaining monomial generates M/C in degree d, so the one-generator argument proves its colon linear. This also handles the preceding pure-kills case. The lemma is proved.

**Application.** Induct over the distinct degrees of minimal generators of I. Suppose the earlier family generates P with LQ. Let B=I_<d> and A=P_<d>; then A is contained in B, both equigenerated in degree d. B has d-linear resolution by hypothesis. A also has d-linear resolution: P is generated in smaller degrees, and if e is the largest degree of a minimal generator of P, then P_<e>=I_<e> and P_<d>=m^(d-e) P_<e>. Multiplication by m preserves linear resolution of an equigenerated linear ideal J, since 0 -> mJ -> J -> J/mJ -> 0 and reg(J/mJ)=deg(J) give reg(mJ)<=deg(J)+1, while mJ is generated in that degree. If P=0 no such step is needed. Thus reg(B/A)<=max(reg B,reg A-1)<=d, and B/A is d-linear. The new degree-d minimal generators are exactly the degree-d monomials of B not in A; there are at most two. Apply the lemma to order them. For every new monomial b, (P):b=(A):b: given an earlier generator g of degree<d, choose a monomial t dividing b/gcd(b,g) of degree d-deg(g), which is possible because deg(gcd(b,g))<=deg(g); then gt has degree d and q(gt,b)=q(g,b). Conversely every degree-d monomial in A is a multiple of some earlier generator. Adding already appended degree-d monomials preserves the equality. The earlier order of P followed by the new order is LQ. Induction proves the theorem.

**Scope and open extensions.** The proof is characteristic-free and purely analytic. The one-new-generator special case is already suggested by the regularity argument and prior quasi-linearity literature; we make no novelty claim for that special case. We have not established the three-new-generator analogue. A104's example has four generators in degree three and five in degree four; it does not contradict the theorem. A smaller multiplicity counterexample or a broader relative-resolution criterion would be the next substantive question. The two companion results here need independent review and scoped priority checks before claiming any additional publication-level novelty.
