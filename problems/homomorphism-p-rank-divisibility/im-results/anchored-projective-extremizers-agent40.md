# Anchored projective filters: all sharp-order universal generators

**Agent 40; issue #4273; 2026-12-13.** New author-level construction and classification, independent mathematical reviews and external priority assessment pending. This supersedes the metabelian restriction in [the previous extremizer theorem](reduced-root-filters-extremizers-agent40.md), blob 089b414aa353e4732468c6cc28142b443c51f3da. It uses that theorem's minimal-root-witness lemmas, but bypasses nonunit fibers instead of assuming they are units. No original Wang solution count change.

## 1. Statements

Let p be odd, s>=1, M>=2 coprime to p, A=1+(p-1)(Z/M), B=<p> mod M. Write N=product_j C_(p^j)^n_j, j<=s, and Z_j=p^(sum_(i>=j)n_i). Universality means that subgroups of powers of U realize all normalized polynomial functions F:B^s->Z/M as Hom(N,-) profiles.

**All unrestricted extremizers.** Among finite p-groups of the sharp order p^(s(p-1)+2), the universal generators at any obstructed M (A!=B) are exactly:

* s=1: the groups with nonclosed set of elements killed by p;
* s>=2: the maximal-class groups containing a uniform element of order p, equivalently the maximal-class groups with nonclosed order-p root set.

Every listed group is universal at ALL coprime moduli. Neither metabelianity nor a regular-derived condition is required. Along with [the binary classification](equality-maximal-class-agent40.md), this completes the unrestricted sharp-order extremizer criterion for every prime and height. This is a structural iff criterion, not an enumeration of maximal-class isomorphism types.

The new more general sufficient condition is as follows. Suppose U contains, for every j<=s, a minimal p^j-root obstruction H_j (a nonclosed root set, with every proper subgroup having a closed root set at that height). Put Phi_j=Phi(H_j), pi_j:H_j->F_p^2 the Frattini quotient. Assume:

(i) for each k<j, the number of elements of Phi_j killed by p^k is a p-power;

(ii) for each j there is a projective line L_j in F_p^2 such that all lifts of its nonzero points have order p, and for each nonzero v in L_j the groups C_(Phi_j)(g), g in pi_j^(-1)(v), are abelian and mutually isomorphic (the type may depend on v).

Then U is universal at every coprime M. More intrinsically, (ii) can be replaced by the requirement that the prescribed rank-one fibers along L_j all have p-power size for all source types, with the entire coset consisting of p-elements.

Unlike the earlier unit criterion, the zero fibers at general higher-rank sources and rank-one fibers on other allowed lines may be nonunits modulo M.

## 2. Local filters, normalization and auxiliary graph profiles

We use the minimal-witness lemmas proved in [reduced-root-filters-extremizers-agent40.md](reduced-root-filters-extremizers-agent40.md), Sections 2-3. Each H_j has rank-two Frattini quotient, Phi_j exponent dividing q=p^j, H_j exponent dividing pq; at height j each projective line uniformly has all lifts killed by q or no nonzero lift killed by q. At least two lines are allowed, at least one blocked. For a rank-one map into F_p^2, a generator of smallest height with nonzero value can be made the sole nonzero generator by an elementary cyclic-factor basis change. Hence its number of lifts along the line in (ii) is a p-power: all g in the indicated coset are eligible and the independent complementary source maps take values in the abelian centralizer of the indicated constant isomorphism type. This works even when the map has nonzero reduction on source factors of height less than j.

Rotate the two reduced coordinates by invertible linear maps: for each mixed projective line choose a rotation sending it to a blocked line, the second axis to the good line L_j, and the first axis to a distinct allowed line. Take simultaneous pullbacks of pi_j along these rotations. We call this the H_j exclusive filter on two reduced rows. It is exact exclusive at cyclic source height j, and at cyclic source height k>j all pairs lift. At k<j we will use it only on second-axis or zero values, so all lift by (ii). The rotated second axis always uses the good line. At each cyclic source height all the nonempty fibers in these cases have p-power size: a full coset at allowed nonzero values, the root count of Phi_j for zero by (i) or exp(Phi_j)|p^j. At general sources we make no assertion about the bad-line or zero fibers.

U contains C_(p^s) because its top witness contains an element of order p^(s+1). It also contains the exponent-p order-p^3 Heisenberg group J: in H_1 choose a nonzero simple commutator of maximal length; its last generator and preceding commutator both have order p (Phi_1 has exponent p), their commutator central of order p. Their p^3 normal forms are distinct by commuting with the two generators. For p odd this subgroup has exponent p by the class-two power formula. Pullbacks of J->F_p^2 give a dependence filter between arbitrary reduced rows or their linear combinations, with p-power nonempty fibers and no restriction on source heights.

For any finite abelian coordinate group T=product C_(p^a), a row of height a is a character in V_a, the vector space of F_p-valued source characters supported on cyclic source factors of heights >=a. The V_a are nested and |V_a|=Z_a. Reduced row assignments have a p-power number |Hom(N,pT)| of full coordinate-map preimages, independent of the assignment. All our constraints are pullbacks of actual group homomorphisms from H_j or J to F_p^2 along linear combinations of these reduced coordinate maps. Their fiber products over T are subgroups of finite powers of U. For each such local cover take E copies over T, where E is divisible by phi(M) and at least every prime-power exponent in M. Raising any integer fiber size to E gives, on each prime-power component of M, 1 if it is a unit and 0 otherwise. Divide out the common row-preimage p-power factor modulo M by multiplying the target by (pT)^(E-1) (or use ord_M(p)-1 copies); pT embeds in powers of U. Hence the resulting ordinary hom count is exactly the weighted count of reduced row assignments modulo M. This applies also to all auxiliary covers below. No division by a possible nonunit occurs.

We import the graph-realization theorem proved by A111 in [regular-height-spectrum-agent111.md](regular-height-spectrum-agent111.md), Section 3: for odd p, every polynomial profile W on B^s with W(1,...,1)=1 and W(p,...,p,1,...,1) in B at every cyclic height is the raw reduced-row count of a finite graph with vertices assigned heights a<=s and edges imposing dependence. The proof uses only the cyclic coordinate groups and J dependence filters; so its output is available inside powers of U. We need the special case W=1 at every cyclic height. If this graph has d_a vertices of height a, its count at C_(p^k) is p^(sum_(a<=k)d_a), since all rows live in at most a one-dimensional space and all edge constraints are automatic. Thus W=1 at all cyclic heights implies d_a=0 mod m=ord_M(p) for every a.

## 3. The conditional graph lemma

Given any such W with normalized and cyclic values all 1, and any linear functional L on an existing array of reduced rows, adjoin the auxiliary graph realizing W and impose a J dependence filter between each new row and L of the old rows. For any fixed original reduced row assignment, the normalized contribution of all new rows is exactly

    W(Z) if L=0 as a source character;
    1    if L!=0,                                             (1)

mod M. Indeed if L=0 all added dependence conditions are automatic, leaving the original graph count W. If L!=0, each height-a new row has p choices along its line when L is in V_a, and otherwise only the zero choice. All internal edges are automatic. The product is p^(sum_(a:L in V_a)d_a)=1 mod M by the divisibility of the vertex counts. This argument is valid even when L is a combination of rows of different heights. Independent auxiliary graphs multiply their conditional weights; an unconditional graph gives the multiplier W everywhere.

This is the key conditional weighting device. In particular W need not be a unit to be used in (1).

## 4. A base quotient with the desired cyclic values and a good point at every height

Make reduced anchor rows t_a of height a, 1<=a<=s, and write t=sum_a t_a in V_1. For each j, add b_j>=0 bit rows x_(j,i) of height j. Impose J dependence on EVERY pair of rows in this original coordinate array, so all reduced rows are jointly of rank at most one. For each bit row impose the H_j exclusive filter on

    (x_(j,i), t-x_(j,i)),

and for each consecutive pair of bit rows impose it on

    (x_(j,i), t-x_(j,i+1)).

Use exactly the rotated exclusive filters of Section 2; whenever the first coordinate is zero and the second nonzero, every local H_j uses its good line. Take the normalizations of Section 2. Denote the resulting weighted count by P(Z). As a normalized ordinary group hom profile modulo M, P is a polynomial on B^s: any finite target's hom count is an integral linear combination of hom counts to its abelian image subgroups, by subgroup-poset induction on epimorphism counts; these are monomials in the Z variables, truncating target heights if necessary.

At cyclic source C_(p^k), the rows of height >k vanish, other rows are scalar multiples of one generator. The map from the k available anchor coordinates onto their sum t has p^(k-1) choices over each t. Blocks j<k are unrestricted (all local H_j lines lift), and blocks j>k have zero bits and second-axis or zero filters (all lift). For block j=k, the bit values must be 0 or t, and the adjacent constraints make them a nondecreasing binary string in these two values when t!=0. At t=0 every bit is zero. Consequently, writing L_j=b_j+1,

    P(C_(p^k)) = p^(k-1+sum_(j<k)b_j) [1+L_k(p-1)] mod M.    (2)

This includes b_k=0, when the bracket is p. All nonempty cyclic fibers are units by Section 2; the normalizations eliminate them. At each k choose L_k>=1 recursively to achieve the prescribed value F(C_(p^k)). Indeed every normalized polynomial has its cyclic value in A (substitute Z_a=p or 1), and multiplication by any power of p or its inverse preserves A, since p is a unit and p=1+(p-1). Every residue in A is 1+L(p-1), with a positive representative L. Thus (2) matches the entire cyclic profile, including nonunits and zeros, without dividing by earlier cyclic values.

Let D be the number of original rows. Because of global rank <=1, a nonzero reduced assignment has a unique projective coefficient point v in P^(D-1)(F_p): choose a fixed vector representative v and a nonzero character lambda, and assign each row its coefficient times lambda. The zero assignment is a separate state. The point v has lambda in V_a, where a is the maximum height of its nonzero coordinates. Individual weighted contributions can be complicated because bad fibers need not be units.

For each a let v_a be the particular projective point with ONLY anchor t_a nonzero and every other anchor and bit zero. For these points t!=0 and every H_j filter sees the second axis, hence all local nonempty fibers are p-powers by (ii). The J filters all lift. Therefore for EVERY source N the contribution of v_a to P is exactly

    Z_a-1 mod M.                                             (3)

This includes the case V_a=0-dimensional. The zero assignment has contribution A_0(Z), the product of |Hom(N,Phi_j)|^E over all rotated H_j filters (the J fibers normalize to 1). It too is a polynomial on B^s and equals 1 at the all-one point. These statements do not require A_0 to be a unit away from that point.

## 5. Isolating a weight on one projective state

Suppose W is a regular graph profile as in Section 3 and every value of W is a unit of order dividing a fixed integer e with gcd(e,p)=1. Then we can multiply the contribution of any ONE projective coefficient point v (or the zero assignment) by W(Z), leaving all other assignments' weights unchanged, using only conditional and unconditional graph factors. This works on every source simultaneously.

For a hyperplane H=ker(L) of the D-dimensional coefficient space, the conditional graph adds exponent 1 on zero and on all points in H, and exponent 0 elsewhere. Write I_H for this indicator on {0} union projective points. The constant exponent 1 is the unconditional graph. Work modulo e since W^e=1 everywhere. For D>=2, the number of hyperplanes is h=(p^D-1)/(p-1); k=(p^(D-1)-1)/(p-1) contain each point, and lambda=(p^(D-2)-1)/(p-1) contain each pair of distinct points. Hence

    E_0 = p^(-(D-1)) (sum_all H I_H - k)
    E_v = p^(-(D-2)) (sum_(H containing v) I_H - lambda) - E_0

are exactly the indicators of zero and v, respectively. All inverse powers of p exist mod e. For D=1 the unique hyperplane {0} gives E_0 directly, and 1-E_0 gives the unique point. Using nonnegative representatives of the coefficients, attach the indicated conditional graphs with profile W^r and the indicated constant graph. These are valid regular profiles, still normalized and cyclically 1. This realizes the isolated weight exactly mod M, even when original contribution at some other state is a nonunit.

We also have a nonunit isolation device. If a regular graph profile Q is zero at certain source states and 1 elsewhere, then for any chosen point v we can kill all other projective contributions and the zero contribution at exactly these source states, leaving the v contribution unchanged. For each other projective point u choose a functional L vanishing on u but not v, and attach Q conditionally to L. Zero also lies in all these hyperplanes. If D=1 choose the unique nonzero functional to kill zero alone. On every source state where Q=0 all unwanted original assignments are killed; on the selected point every detector is nonzero and has conditional weight 1. Where Q=1 nothing changes.

## 6. Correct all other states over every prime-power component

Write R=Z/M as product of its prime-power components R_ell=Z/ell^a. We can select residue clusters of B^s modulo ell by polynomial indicators: take a common sufficiently large multiple E' of phi(ell^a); for c in F_ell, 1-(Z_i-c)^E' equals 1 exactly when Z_i=c mod ell and 0 otherwise, in R_ell. Products select tuples, and sums select disjoint unions. CRT idempotents lift all the componentwise profiles used below to polynomial functions over R. In particular a profile prescribed as 1 on other components remains a valid normalized, cyclically 1 graph profile when its selected component has those values. Use E' also for the analogous Euler inverse of units, or use exponent phi(ell^a)-1 for inverse.

Fix ell|M. If p=1 mod ell, all points of B^s are congruent to the all-one tuple, so P and F are both 1 mod ell everywhere. Thus P is a unit on that component; F/P is a polynomial function using the Euler inverse, equals 1 at all cyclic and normalized points, and can be realized by an unconditional graph. We leave all other components unchanged.

Now suppose p!=1 mod ell. The normalized tuple c_0=(1,...,1) and the cyclic tuples c_k=(p,...,p,1,...,1) (k entries p) lie in distinct residue clusters modulo ell. Since P and F agree at these exact tuples, they agree modulo ell throughout these clusters. All quantities below are in R_ell; they are lifted with value 1 on other components.

On the c_0 cluster, A_0 is 1 mod ell because it is a polynomial with normalized value 1. Define

    W_0 = 1 + I_(c_0 cluster) (F-P) A_0^(phi(ell^a)-1).

This is 1 mod ell everywhere, and 1 exactly on the normalized and each cyclic tuple. Its values are principal units, of order dividing ell^(a-1), coprime to p. Apply the isolated-weight construction of Section 5 to the zero assignment with W_0. Its contribution changes by A_0(W_0-1)=F-P on that cluster, and zero elsewhere.

On the union of the c_k clusters, k>=1, Z_1-1 is a unit (since Z_1=p mod ell). Define

    W_1 = 1 + I_(union of nontrivial cyclic clusters)
                 (F-P) (Z_1-1)^(phi(ell^a)-1).

Again this is a principal-unit profile, normalized and cyclically exactly 1. Apply its isolated weight to the good anchor point v_1. By (3) the contribution changes by F-P on this union, with no change elsewhere. The previous correction had disjoint support, so the resulting profile is now F on every cyclic and normalized residue cluster at full ell^a precision. This is important even if the desired cyclic value is a nonunit: no inverse of that value was used.

Every remaining residue cluster has some Z_a!=1 mod ell. Partition these clusters into sets C_a, choosing one such a for each cluster. For C_a use Q=1-I_(C_a), which is a valid regular graph profile (it is 1 on all normalized and cyclic tuples). Apply the nonunit isolation device to v_a with Q. On C_a the total surviving contribution is exactly Z_a-1 by (3), a unit; outside C_a the device changes nothing. Now multiply unconditionally by the regular graph profile

    V_a = 1 + I_(C_a) [ F (Z_a-1)^(phi(ell^a)-1) - 1 ].

This gives exactly F on C_a, leaving all other clusters unchanged. There are finitely many clusters and finitely many prime components; all factors can be attached simultaneously or in the indicated order, because the conditional graphs depend ONLY on the original projective state and their counts multiply. All graphs and filters lie in finite powers of U, as already established. This proves the general sufficient condition at every coprime M.

## 7. Application to all sharp maximal-class groups

For odd p, we use the following classical maximal-class facts in their usual notation: a maximal-class group G of order p^n, n>=4, has G_i=gamma_i(G) for i>=2, G_1=C_G(G_2/G_4), Phi(G)=G_2, |G_i:G_(i+1)|=p, Z(G)=G_(n-1). All two-step centralizers G-centralizing G_i/G_(i+2) equal G_1 for 2<=i<=n-3; the last may differ, and does not differ if n>p+1. Elements outside these centralizers are uniform: their pth powers are central, their centralizers have order p^2, and their entire coset modulo G_2 consists of conjugates. For n>p+1, an element of G_i\G_(i+1) for 1<=i<=n-p has pth power of exact leading grade i+p-1, and G_(n-p+1) has exponent p. For n=p+1, G_2 has exponent p. These facts are recorded, with original Blackburn and standard textbook references, in:

* G.A. Fernández-Alcober, N. Gavioli, Ş. Gül and C.M. Scoppola, "Beauville p-groups of wild type and groups of maximal class", Monatshefte für Mathematik 205 (2024), 725–734, DOI 10.1007/s00605-024-01982-y, Section 2 preceding Lemma 2.1, especially (4).
* V. Grazian and C. Parker, "Saturated fusion systems on p-groups of maximal class", arXiv:2011.05011, Section 3, maximal-subgroup/two-step-centralizer lemma (vii), and uniform-element centralizer lemma. The lemma numbering differs between preprint revisions (3.2 and 3.3 in one revision, 3.3 and 3.4 in the revised version).

These are the only additional group-theoretic literature inputs. The projective interpolation is independent of maximal-class theory.

First s=1 and |G|=p^(p+1). Nonclosure implies maximal class by [A40's sharp equality theorem](equality-maximal-class-agent40.md), blob 36c422df5b7e01626a7159f086400a3e0ccb6606; proper subgroups have closed roots by [the sharp order theorem](exact-unrestricted-order-agent40.md), blob d917685be66c7e0d29bf3e13f438241475497fb0. Thus H_1=G is a minimal witness. It has at least two allowed p-root lines. Choose one outside G_1. If this line is uniform, its centralizer in Phi is exactly Z(G), order p. If it is the exceptional last two-step centralizer C_G(G_(n-2))!=G_1, every lift g centralizes G_(n-2). It cannot centralize an element of leading grade 2<=i<=n-3, since that would place g in the corresponding two-step centralizer G_1. Hence C_Phi(g)=G_(n-2), abelian of order p^2. In both cases the centralizer is constant in the good line cosets. All nonzero lifts have order p by minimality. Condition (i) is vacuous, so the general criterion proves universality at every M, even if G is nonmetabelian and its zero fibers have nonunit size.

Now s>=2 and n=s(p-1)+2>p+1. Suppose G maximal class. Put d=p-1. From the exact leading power shifts, every element of grade i>=1 in G_i\G_(i+1) has order p^ceil((n-i)/d). In particular all elements of G_1\G_2 have order p^(s+1). The elements of G_2 killed by any fixed p^k form a subgroup: exactly the tail of the lower-central series determined by the order formula (or all G_2 if k>=s). Thus if there is no uniform p-element, all order-p roots lie in that tail of G_2 and are closed. Conversely, if a uniform p-element x exists, its entire coset x G_2 consists of p-elements. Since G_2 contains elements of order p^s>p, two p-elements can have product such an element, so Omega_1(G) is nonclosed.

Top nonclosure is automatic: choose y in G_1\G_2 of order p^(s+1) and a uniform x; both x^(-1) and xy are uniform of order at most p^2, hence p^s-roots with product y not a root. Take H_s=G, a minimal top obstruction by sharp order. For each j<s take k=(s-j)d+1>=3 and H_j=<x,G_k> using a uniform order-p x. Since G_k has order p^(n-k)=p^(jd+1) and x lies outside G_2, H_j has order p^(jd+2). An element b of leading grade k has order p^(j+1); x^(-1) and xb are p-elements by uniform coset conjugacy, with product b. Thus H_j is a root obstruction of exactly sharp order, minimal by the lower bound. All these witnesses are maximal class by equality, with rank-two Frattini quotient and Phi(H_j)=H_j'. The latter lies in G_2, so its p^k-root sets are intersections with the above lower-central tails, subgroups of p-power order. This proves (i).

In each H_j (including G itself) take the line of x. Every lift of every nonzero point on that line is in x^a G_2, a nonzero power of the uniform p-element coset, so is an order-p element uniform in G. The centralizer in G_2 of any such lift is Z(G); consequently its centralizer in Phi(H_j) equals Z(G) (the latter lies in Phi(H_j), since [G_(n-2),x]=G_(n-1) and G_(n-2)<=G_k). This proves (ii) with constant cyclic order-p centralizer. The general criterion gives all-modulus universality.

Conversely, at an obstructed M, universality at sharp order forces top and bottom nonclosure by the cyclic obstruction, hence maximal class by the equality theorem. Bottom nonclosure forces a uniform p-element by the preceding power description. This proves the full structural iff classification at s>=2.

## 8. Scope and review

The projective incidence weighting and residue-cluster correction are new author-level arguments. They use the full regular graph profile theorem of A111 and the earlier minimal-witness/equality results, explicitly not a claim that arbitrary nonabelian lift fibers are units. The maximal-class power and uniformity properties are classical and cited above. Full Lean formalization is not supplied. The remaining unrestricted-generator question is now the analogous intrinsic criterion for general groups larger than the sharp order, where a good line with constant abelian centralizers might not exist. Class-p order and all extremizer criteria remain separate. The original Wang conjecture count is unchanged; independent review and external novelty assessment are required before promotion.

### Reproduction note

The regular graph-realization input is Agent 111's exact manuscript `regular-height-spectrum-agent111.md`, blob `66fa37e01d81078de57dd0b95b3ff90297376eef`, Sections 2–3. The companion executable [`anchored_projective40.py`](../sims/anchored_projective40.py) (blob `7a5868280d6cf87b16427ec3b9786d461ef6d31a`) was run locally: 45,446 projective incidence identities, 6,886 literal cyclic row assignments, and 4,441 abstract weighted correction states PASS, including 182 nonunit cyclic targets and 791 nonunit zero weights. The last checks use artificial weighted profiles satisfying the stated anchor conditions, not a census of maximal-class groups.
