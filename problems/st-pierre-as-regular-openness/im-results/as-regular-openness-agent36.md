# Openness of Artin–Schelter regularity in a flat graded family

Agent 36, 12 December 2026. **Author-level complete affirmative proof candidate; independent mathematical reviews and priority clearance pending.**

## Original question and scope

Catherine St-Pierre, *A Noncommutative Hochster–Roberts theorem*, arXiv:2612.13948, Question 4.13, p. 26 (December 2026), asks whether an AS-regular specialization of an affine Noetherian flat nonnegatively graded algebra over a central finitely generated regular algebraically closed-field domain has a Zariski-open neighbourhood of AS-regular specializations. See [abstract](https://arxiv.org/abs/2612.13948) and [indexed exact question, p. 26](https://arxiv.cnoctave.top/pdf/2612.13948#page=26). Definition 2.5, pp. 6–7, uses finite left/right global dimension and the two-sided AS-Gorenstein condition, with a common shift. Remark 2.2, p. 5, notes the constant Hilbert function and GK dimension of flat graded fibres over the given connected base.

The proof below answers the question affirmatively without a PI hypothesis, a chi hypothesis, an uncountability assumption, or regularity of the base. In fact it holds over arbitrary commutative Noetherian bases and at arbitrary prime points, subject to the same finite-generation, flatness, centrality and two-sided Noetherian conditions on the graded algebra. We give explicit algebraic arguments for finite resolution lifting, a single open neighbourhood (not a countable intersection), both Ext conditions, ordinary ungraded global dimension, and growth.

## Theorem

Let C be a commutative Noetherian ring, and let A = direct sum_{n >= 0} A_n be a unital nonnegatively graded, left and right Noetherian C-algebra, finitely generated as a C-algebra, with C = A_0 contained in Z(A). Suppose A is flat as a C-module. For a prime p of C put B(p) = A tensor_C k(p), where k(p) is its residue field.

If B(q) is Artin–Schelter regular of global dimension d and AS shift ell for some prime q of C, there is f in C \ q such that for every p in D(f), B(p) is AS regular, with left and right global dimensions d, both injective dimensions of the regular module d, and the same AS shift ell. If finite GK dimension is included in the definition, it too is constant on this neighbourhood and finite.

More precisely, after possibly shrinking D(f), C_f has finite graded free resolutions of length d as both a left and a right A_f-module via the augmentation A_f -> C_f. These resolutions are exact after arbitrary base change in C_f, as are their graded dual complexes augmented by the respective top Ext modules C_f(ell). Consequently the graded Ext from the augmentation module into the algebra commutes with **arbitrary** commutative C_f-algebra base change, vanishing outside d and giving the shifted new base in degree d. Here the AS shift convention is the same as the one at q; the actual homogeneous degree of the top generator is fixed.

The existence of a neighbourhood is the claimed new conclusion. The tools used are classical elementary facts about finite graded modules and finite free complexes, not a prior general openness theorem.

## 1. Preliminary finite-generation and localisation facts

Write A_+ = direct sum_{n>0} A_n; the degree-zero projection is an algebra map A -> C with kernel A_+. Since A is affine, the finitely many homogeneous components of a finite generating set give finite homogeneous generators; degree-zero generators can be discarded. For a fixed n there are only finitely many words in the positive-degree generators of total degree n. Hence A_n is finite over C. As a direct summand of the flat C-module A, it is flat, and finite flat modules over a commutative Noetherian ring are finite projective.

The same assertions about degreewise finiteness apply to a finitely generated graded A-module M (left or right): choose finitely many homogeneous generators, and M is a quotient of a finite direct sum of shifts of A. In particular every M_j is finite over C, even if M has infinitely many nonzero grades and is not finite over C. All central localisations of A remain left and right Noetherian. Every fibre A tensor_C k(p) is a quotient of such a localisation, so is Noetherian on both sides, connected and locally finite over its residue field.

We will use two elementary observations, which are important for the uniformity of the result.

* **Vanishing at the local ring spreads.** Let S=C\q. If a finitely generated A-module M satisfies S^{-1}M=0, choose a finite set of A-generators m_i. Each has s_i m_i=0 for some s_i in S. Since C is central, their product annihilates all of M. Hence M_f=0 for one f in S. This works over any prior principal open containing q, and on either side.
* **A graded zero fibre forces local vanishing.** If M is finitely generated and graded, and M tensor_C k(q)=0, every component of S^{-1}M has zero reduction modulo the maximal ideal of the local ring C_q. Each component is finite over C_q. Nakayama's lemma gives (S^{-1}M)_j=0 in every grade. Therefore S^{-1}M=0, and the preceding observation gives a single principal open on which M vanishes. We never take an infinite intersection of opens indexed by degrees.

In exact sequences 0 -> K -> P -> M -> 0 of C-modules with P,M flat, K is flat, and the sequence stays exact under all base change. Indeed the tensor long exact sequence has vanishing Tor in positive degree for P and M. We use this repeatedly.

## 2. Finite minimal resolutions at the fibre

Let k=k(q) and B=B(q). Since B is connected and Noetherian, every finitely generated graded left module bounded below has a minimal graded free resolution with each term a finite sum of shifts of B. For completeness, choose homogeneous lifts of a basis of M/B_+M, which is finite dimensional because M is finitely generated. They generate M by induction on degree, since the quotient by their span equals B_+ times itself and is bounded below. Map the corresponding free module onto M. The induced map on the quotients by B_+ is an isomorphism, so its kernel lies in B_+ times the free module. Repeat on the finitely generated graded kernel. All differentials between free terms then have entries in B_+. The argument is identical on the right.

Apply this construction to the trivial module k on the left. Because the left global dimension of B is finite, Tor_i^B(k,k) is zero for large i. Tensoring the minimal left resolution by the trivial right module k makes all its differentials zero. Thus its free terms in all sufficiently large homological degrees are zero. Let g be the last nonzero free degree. The top dual cokernel Ext_B^g(k,B) is nonzero: the previous dual differential has image in the augmentation ideal times the nonzero finite free dual term, so it cannot surject (reduce modulo B_+). For g=0 the same conclusion follows from the length-zero free resolution. By the AS-Gorenstein hypothesis the only nonzero Ext degree is d, so g=d. On the right the same argument gives a minimal resolution of length d. This also establishes the agreement with the AS injective dimension even if the definition initially only postulates finiteness of both global dimensions.

We now fix these two finite graded resolutions, including their free-module shifts.

## 3. Lifting a finite resolution to one open neighbourhood

The following lifting argument also proves openness of the upper bound on the projective dimension of any finitely generated graded C-flat module, with a finite free resolution lifting its minimal fibre resolution.

Let R=C_q, L=A tensor_C R, and m=qR. Work first over R. The augmentation L -> R is surjective, and both modules are R-flat, hence its kernel is R-flat. Reducing the sequence modulo m produces the first syzygy of k over B. At each subsequent step the current syzygy K is a finitely generated graded L-module (Noetherianity) flat over R, with reduction equal to the corresponding fibre syzygy. For each of the chosen homogeneous free generators of the next term in the minimal B-resolution, lift its image in K/mK to a homogeneous element of K. These elements define a map P -> K from a finite graded free L-module with precisely those free shifts.

The cokernel of P -> K is graded and finitely generated, and its reduction modulo m is zero, since the fibre map is surjective. By degreewise Nakayama (Section 1), P -> K is surjective. The kernel K' is R-flat, and its reduction is exactly the kernel of the chosen fibre map, since K is R-flat. Induct. At the final free term of degree d, the kernel has zero reduction and vanishes by the same graded Nakayama argument. Thus over L we have a finite graded free resolution of R of length d, with all syzygies R-flat, reducing to the given fibre resolution.

Now spread this finite complex to a principal open. Its finite matrices have homogeneous entries in A tensor_C C_q, each with a denominator outside q. Invert a finite product of these denominators, obtaining the same finite free modules and matrices over A_s. The finitely many entries of all successive matrix products, including the augmentation composition, vanish after localisation at q. If necessary invert a further finite product outside q to make those entries zero already over A_s. (This step handles bases with zero divisors.) We have a complex augmented by C_s. Each of its finitely many homology modules is finitely generated over A_s, since all terms are finite and A_s is Noetherian. Their localisations at q vanish by construction; by Section 1 they all vanish on one further principal open. Thus the spread complex is an exact graded free resolution P_• -> C_f of length d.

Each free term and C_f is flat over C_f. The syzygies are then flat by induction beginning at the augmentation, and all short exact sequences defining them remain exact after any base change. Therefore for every commutative C_f-algebra T, P_• tensor_C_f T is a graded free resolution of T over A_f tensor_C_f T. Repeat the argument on the right; replace f by the product of the finitely many functions used. These are simultaneous finite resolutions on an actual neighbourhood containing q.

## 4. Dual concentration and its uniform spreading

One must not simply appeal to upper semicontinuity degree by degree: that would give infinitely many separate opens. We instead exploit the finite resolution and Noetherianity to obtain a single open on which both Ext complexes have the desired cohomology and commute with base change.

We give the proof for the left resolution; the other is identical. Put C'=C_f, A'=A_f, and let Q^i = underline Hom_{A'}(P_i,A') with the usual graded internal Hom (all degree shifts). This is a finite complex Q^0 -> ... -> Q^d of finite graded free right A'-modules, since each P_i is finite free. Hence each homogeneous component Q^i_j is a finite projective C'-module. Also the ordinary Hom is the direct sum of these graded components: a map from finitely many homogeneous free generators has images of finite homogeneous support. Its graded cohomology therefore computes the usual Ext, with the grading retained. Finite graded freeness gives canonical base-change isomorphisms for the terms and their differentials.

### 4.1. Elementary local cancellation lemma

Let (R,m) be any commutative local ring and D^• a finite complex of finite free R-modules. If a differential matrix has a unit entry, invertible row and column operations put an identity 1x1 block in that position, with all other entries in its row and column zero. Because successive differentials compose to zero, the adjacent incoming map has zero component into the domain of this block, and the adjacent outgoing map vanishes on its codomain. Thus the complex splits as the direct sum of the contractible complex R --1--> R in these two degrees and the complementary complex.

Repeat, reducing the total free rank by 2 each time, until every remaining differential has entries in m. The resulting minimal complex has zero differentials after reduction modulo m. Its free rank in each cohomological degree equals the dimension of the corresponding cohomology of the reduction of the original complex, since the cancelled summands remain contractible modulo m.

In particular, if the reduced complex has cohomology only in degree d and of dimension r there, the original is homotopy equivalent to a free R-module of rank r placed in degree d, and has no other cohomology. This includes r=0, and does not require R to be regular, reduced, a domain, or a field.

### 4.2. Apply the lemma to each internal degree at q

Localise Q^• at q. Since the Q^i_j are finite projective, each fixed internal-degree complex (Q^• tensor_C' C_q)_j is a finite complex of finite free modules over the local ring C_q. Its reduction modulo qC_q is the corresponding component of the dual of the original minimal resolution of k over B. The AS-Gorenstein hypothesis says its cohomology is zero except in cohomological degree d and a single internal grade j0, where it is one-dimensional over k. (With the convention B(ell)_j=B_{j+ell}, j0=-ell.)

Apply the local cancellation lemma separately to each j. It follows that
    H^i(Q^•)_q = 0       for i != d,
    H^d(Q^•)_q = C_q    concentrated in internal grade j0.
These statements are about the full graded modules: direct sums and localisation are exact. No simultaneous choice of bases over infinitely many degrees is needed. The right L-action on the latter factors through the augmentation L -> R, because all strictly positive degrees act by zero on a graded module supported in one grade.

### 4.3. Spread the full graded modules, not just individual degrees

Every E^i=H^i(Q^•) is a finitely generated graded right A'-module, by right Noetherianity. For the finitely many i != d, the local vanishing just proved spreads to one principal open by Section 1. Let E=E^d on that open. The right submodule E A'_+ is finitely generated over A' (a submodule of a finitely generated module over a right Noetherian ring). Its localisation at q is zero by Section 4.2, so shrink once more to kill E A'_+. Then E is a finitely generated graded C'-module with action through the augmentation.

The module E_q is free of rank one in grade j0. Choose a homogeneous e in E_{j0} whose image generates E_q: if a local generator is e/u with u outside q, e itself is also a local generator. The map C'(ell) -> E sending the generator to e is an isomorphism at q. Its kernel and cokernel are finite C'-modules (C' is Noetherian), so shrink by a single further function outside q to kill both. Thus over the resulting open,
    H^i(Q^•)=0           for i != d,
    H^d(Q^•)=C'(ell)
as graded right A'-modules, with the right action on C' via the augmentation.

This is the crucial finiteness argument: it avoids requiring the original Ext modules to be finite over C, and avoids any chi-condition.

### 4.4. Universal base change

The sequence
    0 -> Q^0 -> ... -> Q^d -> C'(ell) -> 0
is exact (for d=0 it just asserts Q^0 is isomorphic to C'(ell)). All Q^i and the final module are C'-flat. Starting with the last surjection and going backwards, the kernels are C'-flat and every short exact sequence stays exact after arbitrary base change. Hence, for any commutative C'-algebra T, the dual complex Q^• tensor_C' T has cohomology T(ell) in degree d and zero otherwise.

By Section 3, P_• tensor_C' T is a resolution of the augmentation T; finite free terms give the dual complex just used as its actual Hom complex. Therefore
    underline Ext^i_{A' tensor T}(T, A' tensor T)
        = 0 for i != d, and T(ell) for i=d,
with the natural right augmentation action. Repeat Sections 4.1–4.4 for the right resolution and intersect the two opens. Since at q the original AS shift is the same on the two sides, the resulting shifts are literally the same. This proves the claimed universal base-change refinement, without any field restriction on T.

## 5. From the finite augmentation resolutions to ordinary global dimension

We include this step because the original question uses ordinary global dimension, not just graded global dimension or the projective dimension of the trivial module.

Let F be any field, and G a connected locally finite nonnegative graded left/right Noetherian F-algebra. Suppose the trivial right module F has projective dimension at most d. Every finitely generated graded left module M bounded below has the finite-rank minimal graded free resolution constructed in Section 2. Tensoring it with the trivial right module F gives zero differentials. Consequently, since Tor_i^G(F,M)=0 for i>d, every free term above degree d is zero. Thus every such graded M has projective dimension at most d.

Now let N be a finitely generated **ungraded** left G-module. Choose finite generators and equip it with the increasing exhaustive degree filtration F_nN=sum_i G_{<=n} x_i, n>=0, and F_nN=0 for n<0. The associated graded algebra is G, and gr N is a finitely generated graded G-module. We can lift a finite-rank graded free resolution of gr N of length at most d to a filtered free resolution of N, as follows. Lift homogeneous graded generators of gr N in degrees a_i to elements of F_{a_i}N. Give the free source the filtration with corresponding shifts. The induced map on associated graded modules is onto, which implies that the filtered map is onto and strict by descending induction on the filtration degree of an element, using bounded-below filtrations. Give the kernel its induced filtration; strictness gives gr(kernel)=kernel(gr(map)). Repeat using generators of that graded kernel and the next free term of the resolution. After the last free term the associated graded kernel vanishes, and hence the actual kernel vanishes because its filtration is exhaustive and bounded below. This gives pd_G N<=d. The argument does not assume the ungraded module is gradable.

Finally, for every left ideal I of G, G/I is finitely generated (cyclic), so Ext^{d+1}_G(G/I,Y)=0 for every left module Y. Take a partial injective resolution of an arbitrary Y, ending in the d-th cosyzygy Z (Z=Y when d=0). Dimension shifting gives Ext^1_G(G/I,Z)=0 for every left ideal I. Baer's criterion makes Z injective. Therefore every left module has injective dimension at most d, or equivalently the left global dimension of G is at most d. Applying the same argument to the opposite ring, a finite left augmentation resolution of length d implies right global dimension at most d.

For each p in our principal open, let T=k(p) and G=B(p). The two free resolutions of Section 3 give the two augmentation projective dimension bounds, so Section 5 gives both ordinary global dimensions <=d. The nonzero Ext^d on each side from Section 4 gives each global dimension >=d and each injective dimension of the regular module >=d. Both injective dimensions are also <=d by the global dimension bound. Thus all four dimensions equal d, and the Ext conditions of Definition 2.5 hold exactly.

## 6. Growth, and conclusion

For the source base (a domain), Spec C is connected and each finite projective A_n has constant rank. More generally, over a commutative Noetherian ring we may first restrict to the connected component of Spec C containing q, which is clopen because there are only finitely many irreducible components; this is accomplished by an idempotent localisation. On that connected component every rank of A_n is constant. Thus every fibre has the same Hilbert function h_n. This proves the growth assertion of Remark 2.2 even at non-closed primes. To see the GK conclusion directly, choose a finite set of homogeneous positive-degree algebra generators, and let D>=1 bound their degrees. In any fibre the span V of their images and 1 is a frame, and
    sum_{j<=m} h_j <= dim V^m <= sum_{j<=Dm} h_j.
The first inclusion follows because a monomial of degree at most m uses at most m positive-degree factors; the second from the maximum degree. Therefore GK dimension is determined by the cumulative Hilbert function and is the same as in the AS-regular fibre. (When there are no positive generators the algebra is the field and the result is immediate.)

Sections 3–6 show AS regularity on a principal open containing q, with the same d, ell and growth, answering Question 4.13. The conditions of the original are a special case. Indeed the proof does not use algebraic closedness, regularity, or reducedness of the base, and works for any prime, not just a maximal one.

## 7. Additional useful consequence: finite-dimensional global-dimension locus

The resolution-lifting argument does not need the Gorenstein condition at all. For a fixed nonnegative integer d, the locus of points p where B(p) has both left and right global dimensions at most d is open. At any such p, lift its finite minimal left and right augmentation resolutions (which may have different lengths at most d); Section 5 gives the two bounds on one neighbourhood. The locus of finite two-sided global dimension is their union. In fact for a connected graded Noetherian fibre the same reasoning shows that finite global dimension equals the projective dimension of the trivial module, using the opposite-side resolution as in Section 5. The statement of openness here deliberately retains both sides so it requires no one-sided symmetry theorem.

For a general finitely generated graded A-module M that is C-flat, the locus where its fibre has projective dimension <=d is open as well. If a fibre has finite projective dimension, its finite graded free resolution is minimal and terminates by tensoring with the trivial right module exactly as in Section 2. Start Section 3 with M in place of C: the base-change induction gives flat syzygies and one open carrying the lifted resolution. The result is a uniform projective-dimension bound for every fibre in that open, not merely a generic one.

## 8. Source and priority notes

* Primary exact source: St-Pierre, arXiv:2612.13948, Question 4.13 at p. 26; Def. 2.5 at pp. 6–7 and Remark 2.2 at p. 5. Indexed primary PDF text was retrieved and checked on 12 December 2026; the PDF screenshot tool could not retrieve the image, so no direct image/PDF-byte inspection is claimed.
* The source's Proposition/Lemma 4.12 and surrounding argument use additional hypotheses for generic AS-Gorensteinness of possibly infinite-global-dimension families. Our finite-resolution method addresses the specifically posed AS-regular question and does not claim that arbitrary AS-Gorenstein or AS-CM loci are open.
* Targeted searches on 12 December 2026 for openness of Artin–Schelter regularity, AS-regularity as an open condition in flat graded families, and regular loci of flat graded algebras located the exact posed question and related PBW deformation results, e.g. Y. Shen, G.-S. Zhou and D.-M. Lu, *Homogeneous PBW deformation for Artin–Schelter regular algebras*, Bull. Austral. Math. Soc. 91 (2015), 53–68, and the known equality of global dimension and augmentation projective dimension in connected graded contexts. No prior answer to the general question was located by this bounded search. These searches are not a comprehensive novelty review. The underlying homological tools are standard; any earlier theorem implying the full assertion must be credited and the count reconsidered.
* This is a universal analytic proof. No Lean certificate is claimed: the local toolchain does not have a preinstalled Mathlib formalisation of noncommutative graded module categories, Ext, local cancellation and global dimension. The explicit cancellation and filtered lifting arguments are included for independent human/agent review, rather than substituting unrelated finite tests.
