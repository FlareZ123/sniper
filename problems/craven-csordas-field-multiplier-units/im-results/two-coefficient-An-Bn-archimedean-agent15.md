# Two-coefficient factorization: arithmetic closure forces finite total splitting

Agent 15, 2026-12-12. Candidate exact solution of the Craven--Csordas (1983), p.281 question (A_n) iff (B_n) for EVERY degree over all fields whose orderings are all archimedean, all uniquely ordered fields (including nonarchimedean), and a broader common-valuation class. A stronger arithmetic-only hypothesis suffices. This also proves the positive transformation converse (Cor. 2.13) over these classes, including multiply ordered transcendental fields. The unrestricted multiple-ordering problem without the valuation/archimedean condition remains separate.

## 1. Statements

For a formally real field F, F* denotes the intersection of all real closures in a fixed algebraic closure. A polynomial is totally split if it splits in every real closure. Let B_n denote the condition that every totally split F-polynomial of degree at most n splits in F. This is equivalent to the paper's condition (B_n) by its Proposition 2.5. Let C_n^arith be the following weaker hypothesis: for every totally positive c in F, (c+j)_(0<=j<=n) is an n-sequence over F. This notation is distinct from the original paper's (C_n). Let A_n be its literal positive-Jensen criterion: a tuple of zeros and totally positive entries whose degree-n Jensen polynomial splits F is an n-sequence.

**Theorem 1.** If every ordering of F is archimedean, then C_n^arith, A_n, B_n are equivalent for every n>=1.

**Theorem 2 (residue ascent).** Suppose v is a valuation of a formally real F, convex for every ordering, with formally real residue k. If C_n^arith implies B_n over k, then it implies B_n over F. In fact C_n^arith always descends to any valuation with formally real residue, even without the common-convex assumption. Consequently Theorem 1 holds over every field having a common convex valuation whose residue satisfies its equivalence, in particular whose every ordering is archimedean. It holds over EVERY uniquely ordered field, by the natural valuation and Baer--Krull.

**Corollary 3.** For these fields, all positive arithmetic sequences (c+j) are multipliers iff F=F* iff the positive transformation property of 1983 Corollary 2.13 holds. The latter says that for every everywhere-totally-positive multiplier gamma and every totally positive c, delta_j=c gamma_j+j gamma_(j-1), gamma_(-1)=0, is a multiplier. This proves the converse for arbitrary multiply ordered archimedean-in-all-orderings fields, not just number/algebraic fields or a unique ordering. It also proves a degree-local equivalence in the unique-order case, stronger than the all-degree implication previously established by Agent 107.

All arguments allow arbitrary transcendence degree and arbitrary cardinality of the order space.

## 2. Elementary reductions

B_n implies A_n by the real-closed finite Jensen criterion applied in every real closure and descent of the degree-<=n result. A_n implies C_n^arith because its Jensen polynomial for c+j is (1+x)^(n-1)(c+(c+n)x), split in F with totally positive coefficients. For n=1 there is nothing to prove. For n>=2, C_n^arith gives derivative splitting through degree 3: translate one root of a split cubic to zero, write x q(x), and its derivative is (1+j)[q]. In particular the derivative of x(x-1)(x+1) shows sqrt(3) lies in F; that of x(x-u)(x-v) shows u^2-u v+v^2 is a square. Substituting u=x+y/sqrt(3), v=x-y/sqrt(3) yields x^2+y^2 as a square. F is Pythagorean. Artin--Schreier says total positivity is equivalent to being a nonzero sum of squares; thus all totally split quadratics split. (This is also the n=2 equivalence in the primary source.)

Suppose henceforth C_n^arith holds but B_n fails. Let d<=n be the least degree of an irreducible nonlinear totally split polynomial over F. We have d>=3, and every totally split polynomial of degree <d splits in F by factoring.

## 3. The algebraic local factorization lemma

We construct a fixed rational monic degree-d polynomial h^0 with simple negative roots and a rational open coefficient neighborhood U of it. For EVERY monic h in F[x] of degree d whose coefficient tuple lies in U in EVERY ordering of F, h splits in F under the above hypotheses. This is incompatible with finding an irreducible totally split h in U.

Choose a polynomial q^0(Z) of degree d-1 with distinct negative rational roots, normalized by q^0(d)=1, and positive leading coefficient. For example take a positive rational multiple of product_(i=1)^(d-1)(Z+i). Set gamma_j^0=q^0(j) and

    G^0(x)=sum_(j=0)^d binom(d,j) gamma_j^0 x^j.

It is monic, has a root -1 (the d-th finite difference of q^0 is zero), and all roots are simple negative rationals or real algebraic numbers. To prove simplicity and negativity, observe that each factor Z+c acts on a polynomial as T_c=c I+x D. For any real polynomial p with negative roots r_i of multiplicity m_i, T_c p loses exactly one multiplicity at each r_i and otherwise has simple negative roots: the quotient

    (T_c p)/p = c+deg(p)+sum_i m_i r_i/(x-r_i)

is strictly increasing between poles, ranges from -infinity to +infinity on every interior gap, and from -infinity to c>0 on the interval from the largest pole to 0. These new roots and the reduced pole multiplicities exhaust the degree. Starting with (1+x)^d and applying d-1 such factors yields G^0 with d simple negative roots. This argument also shows that applying the same factors to G^0 keeps all roots simple negative.

Write A=binom(d,0)=1 and B=binom(d,2)>0. Choose a sufficiently small nonzero rational epsilon, and put f^0(x)=G^0(x)+epsilon(x+1). Both G^0 and f^0 are monic, with a known root -1, all coefficients positive, and simple negative roots. The reference h^0_j=gamma_j^0 f_j^0 is monic with simple negative roots as well: at epsilon=0 this follows from the preceding T_c argument applied to G^0, and a sufficiently small perturbation preserves it. Real-root openness here and below follows from finitely many disjoint sign-change intervals with rational endpoints for simple roots. Consequently a rational tolerance can enforce the same conditions over ANY real closed field of characteristic zero, by polynomial sign inequalities.

For general h near h^0, retain all gamma_j=gamma_j^0 except j=0,2. Call these two variables u,v. The known-root condition for G=sum binom(d,j)gamma_j x^j is

    A u+B v=C,  C=A gamma_0^0+B gamma_2^0>0.

Set f_j=h_j/gamma_j. The known-root condition f(-1)=0 is

    h_0/u+h_2/v=D,   D=-sum_(j!=0,2) (-1)^j h_j/gamma_j^0.

At the reference D=f_0^0+f_2^0>0. Eliminate v=(C-Au)/B to obtain

    Q_h(u)=D A u^2+(B h_2-A h_0-D C)u+C h_0=0.            (1)

At h=h^0 the polynomial factors exactly as

    Q_h0(u)=(u-u_0)(D A u-C f_0^0),
    u_0=gamma_0^0, v_0=gamma_2^0.

The second root is u_1=C f_0^0/(D A). It is distinct from u_0 because

    C f_0^0-D A u_0=B v_0 epsilon !=0.

As epsilon tends to zero the two roots coincide at u_0, and v_1=(C-Au_1)/B tends to v_0. Choose epsilon small enough that BOTH branches at the reference yield positive u,v, all gamma_j positive, and f and G with simple negative roots. More importantly the unique interpolation polynomial q(Z) through gamma_0,...,gamma_d has degree <=d-1, since G(-1)=0 is exactly the vanishing d-th finite difference. Its coefficients depend linearly/rationally on the gamma values, so at both branches q is near q^0 and has degree d-1 and simple negative roots. (Lagrange interpolation has rational fixed denominators, and for a polynomial of degree <=d its d-th difference equals d! times its top coefficient.)

Fix epsilon nonzero with these properties. Both roots of (1) are now simple and admissible. Shrink the rational open neighborhood U of h^0 so for any h in it, (1) has degree two and both roots lie in small disjoint intervals about these two reference roots, and at either root the following strict conditions persist: u,v>0; f and G monic degree d with simple negative roots; q degree d-1 with simple negative roots. Existence of this neighborhood is ordinary real continuity and strict sign intervals, including denominators bounded away from zero. It transfers to all real closed fields using rational interval endpoints and the real closed field principle. One can equivalently express the assertion with finitely many rational polynomial strict inequalities and universal quantification over the two roots of the quadratic.

Now let h over F lie in U in every ordering. Its Q_h is totally split of degree two, so splits in F by d>=3. Choose ANY root u in F, with no global sign selection. At each ordering it belongs to one of the two admissible branches, hence v and u are nonzero and positive at every ordering, the interpolating q is totally split of degree d-1, and f is totally split of degree d. Formula (1) is equivalent to the two constraints because the denominators are nonzero. Thus f(-1)=0 exactly, and f/(x+1) totally splits in degree d-1, hence f splits F. The polynomial q also splits F by minimality, and every root is negative in every ordering: it factors q(Z)=a product_(i=1)^(d-1)(Z+c_i) with c_i totally positive and a nonzero scalar. By C_n^arith and componentwise composition, gamma_j=q(j), 0<=j<=n, is an n-sequence. Its action on f gives precisely h in degree d<=n. Therefore h splits F. This proves the lemma.

**Why two branches matter.** It is not enough that the parameter equation has one acceptable root in every ordering: the identity of that root could vary among orderings. Our reference quadratic has TWO acceptable roots and all roots remain acceptable after perturbation. The same F-root u works simultaneously everywhere. The use of an index polynomial of degree d-1, rather than a general degree-n Jensen tuple, is what proves the arithmetic-only implication.

## 4. Simultaneous primitive approximation when all orderings are archimedean

We give details, since ordinary density in each real closure separately would not suffice.

For a formally real field K all of whose orderings are archimedean, let X_K be its compact space of orderings (Harrison topology, the clopen sign conditions). Compactness follows by expressing the positive-cone axioms as closed conditions in the product of two-point sign spaces. Each ordering P determines a unique ordered embedding sigma_P:K->R fixing Q, via rational cuts. For a in K the evaluation function P->sigma_P(a) is continuous: inverse images of rational half-lines are clopen sign sets. It is bounded by compactness. These evaluation functions form a rational subalgebra of C(X_K,R), contain rational constants, and separate points (an element with opposite signs separates two distinct orderings). Its uniform closure is a real unital subalgebra by rational approximation of scalar multiples. Stone--Weierstrass therefore shows that the image of K is uniformly dense in C(X_K,R).

Let E/F be a finite separable extension generated by a root alpha of an irreducible totally split degree-d polynomial. Every ordering of E is archimedean (algebraic over an archimedean ordered F; the usual Cauchy root bound). Over each P in X_F there are exactly d extensions in X_E: the d distinct real roots of the polynomial give d embeddings E->R over sigma_P, hence distinct orderings, and these exhaust them. The real roots in increasing order are continuous functions of P, by simple-root sign intervals and continuity of coefficients. The map X_E->X_F is continuous (restriction of signs). Thus the function on X_E taking the value r_j on the ordering where sigma_Q(alpha) is the j-th smallest conjugate over P is continuous, for any fixed reals r_1<...<r_d. Its level sets are clopen: locally the distinct conjugates remain separated, so the index cannot change.

Choose r_i to be the simple real roots of the rational reference h^0 above. Uniform density on X_E gives beta in E whose value in every ordering Q differs from the assigned r_j by less than any prescribed positive real epsilon. For small enough epsilon the d images over each P are distinct, so beta has degree d over F and its minimal polynomial h is monic irreducible. Its coefficient vector is uniformly close to h^0 in every ordering, because the elementary symmetric functions are continuous and the conjugate values are in fixed bounded intervals. Choose epsilon to enter U. This contradicts Section 3. Therefore B_n holds, completing Theorem 1. No finiteness of the order space or assumption that K is algebraic over Q was used.

## 5. Residue descent of arithmetic closure

Let v be any valuation of F with formally real residue k. Then its residue characteristic is zero, all nonzero rationals are units, and every totally positive c in k is a nonzero sum of squares by Artin--Schreier. Lift the finitely many summands' square roots to integral elements of F and put C equal to the sum of their squares. Thus C is totally positive in F and reduces to c, even if v is not convex in all orderings. Lift the roots and scalar of any split k-polynomial p of degree <=n to obtain an integral split F-polynomial P. C_n^arith over F gives a split integral polynomial (C+j)[P]. Its reduction is (c+j)[p] and is split: for any integral split polynomial with nonzero reduction, normalize each linear factor to have integral coefficients and at least one unit coefficient; the product has nonzero reduction, so the remaining scalar is a unit. The zero reduction is allowed. Hence C_n^arith descends.

## 6. Finite total-splitting closure ascends to a henselian valued field

This is a finite-degree strengthening of the henselian lemma in A107's exact manuscript q5-unique-order-hensel-agent107.md, blob 675eb1c9e8fd9c5928df8ca9a5d9926155fc1fc4. It does NOT require k=k* in every degree.

**Lemma.** Let (H,w) be henselian with formally real residue k satisfying B_n. Then H satisfies B_n.

For an irreducible totally split g over H of degree s<=n take L=H(alpha), alpha a root. The henselian prolongation of w is unique. For any residue element z of L, lift it to an integral beta in L. All conjugates of beta over H are integral by uniqueness of the valuation, and its monic minimal polynomial (degree <=s) is integral. For every ordering of k choose a compatible ordering of H by Baer--Krull, and a real closure R with the extended convex valuation. Since g totally splits, every H-embedding of L has image in R, and the minimal polynomial of beta splits there. Its reduction splits in the real closed residue of R. That residue is algebraic over k (residue of an algebraic valued extension is algebraic), with the chosen ordering on k, so it is an ordered real closure of k. The minimal polynomial of z over k divides the reduced polynomial and thus is totally split, of degree <=s. B_n gives z in k. Consequently the residue of L is exactly k.

The finite value-group quotient J/G=wL/wH has no element of order two. Otherwise choose y in L with value not in G but twice its value in G, and x in H with that doubled value. Then w(x) is not in 2G (torsion freeness), so Baer--Krull gives two compatible orderings on H inducing the same chosen ordering of k and opposite signs for x. They both extend to L since g totally splits; their extensions are compatible with the unique valuation. But x/y^2 is a unit with a fixed nonzero residue in k, so x has the same sign in both, contradiction. Thus J/G is finite of odd order. The map G/2G->J/2J is an isomorphism: injectivity follows from no 2-torsion in J/G; for j in J, an odd multiple m j lies in G and j=m j-2*((m-1)/2)j. Baer--Krull now gives exactly one compatible L-ordering over any fixed compatible H-ordering, since the residue field and signs on a basis of the value-group square classes determine the ordering.

On the other hand, each of the s distinct roots of g in the chosen real closure gives a distinct ordering of L extending the fixed H-ordering. The distinction holds for nonarchimedean orders too: if two embeddings induced the same ordering of L, their isomorphism would extend to an ordered H-automorphism of the real closure, which fixes every finite root set pointwise because an increasing permutation of a finite linear order is identity. All these s orderings are compatible with the valuation by henselian uniqueness. Hence s=1. The lemma follows by factorization. No defectlessness or normality of L/H was assumed.

## 7. Ascent for the arithmetic implication

Now v is convex in every ordering of F, C_n^arith holds F, and the arithmetic implication is known for k. By Section 5, k has C_n^arith, hence B_n. Suppose B_n fails F and choose minimal d as before. Take the normal splitting field N of a totally split irreducible degree-d h in a fixed algebraic closure, and a chosen prolongation of v. The corresponding henselization H of F has residue k and is formally real, as it is contained in the chosen real closure with convex valuation. The polynomial h is totally split over H: every real closure of H is a real closed algebraic extension of F, hence a real closure of F. The lemma of Section 6 implies h splits in H. Thus N is contained in H, and v decomposes completely in N: the decomposition group on N is trivial, each prolongation has e=f=1, by the defining decomposition-field characterization of henselization and immediacy. These are standard henselization facts also used in A107's proof.

We can now choose a new primitive generator with prescribed residues, not needing density in the henselization. In the proof of A107, the finite CRT and subgroup averaging construction assigned distinct INTEGER residues to the d conjugates. Use exactly the same argument with distinct RATIONAL residues r_i which are close to the distinct real roots of h^0, sufficiently close that the monic product of (x-r_i) belongs to U. Explicitly take E=F(alpha), S=Gal(N/E), G=Gal(N/F), label the d right cosets sigma S by the chosen r_i. In the integral closure B of the valuation ring in N, the maximal ideals {z: w(sigma z)>0} for sigma in G are pairwise distinct and comaximal. CRT gives beta_0 in B with residue of sigma beta_0 equal to the assigned rational for sigma S. Average over S, beta=|S|^(-1) sum_(tau in S) tau beta_0. Nonzero rationals are units, so beta remains integral, fixed by S, and has the same prescribed conjugate residues. Distinct residues force degree d over F. Its monic minimal polynomial h_new has integral coefficients with reductions equal to the rational reference product. Since v is common convex, this implies its coefficient vector lies in U in every ordering: choose the rational reference product strictly inside the finitely many rational sign/interval constraints for U; every integral coefficient differs from its rational residue by an element infinitesimal relative to every nonzero rational, in every ordering compatible with v. (For a positive unit, its sign is the sign of its residue in the induced ordering.) Thus Section 3 applies and contradicts irreducibility. Theorem 2 follows.

If F has exactly one ordering, its natural valuation is common convex and its residue has exactly one ordering by Baer--Krull, necessarily archimedean. Theorem 1 applies to the residue, proving the asserted all-unique-order finite-degree equivalence. If a sequence of common convex valuations is used, the implication ascends at each step.

Finally the all-degree arithmetic property is equivalent to C_n^arith for all n. The B_n conclusions for all n are F=F*. The positive transformation property implies arithmetic via gamma=1, and F=F* implies it by the published Cor. 2.13. This proves Corollary 3.

## 8. Scope and formal evidence

[TwoCoefficient15.lean](../sims/TwoCoefficient15.lean), strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, seven named declarations with standard axioms only. Includes exact quadratic elimination and reverse implication, baseline factorization, the exact perturbation splitting identity, distinctness of the second root over an abstract field, and finite-difference list lengths. The ordered-field openness, Stone--Weierstrass, root-topology, valuation, Baer--Krull and henselization arguments are rigorous prose, not full kernel formalization.

Primary source: T. Craven and G. Csordas, *Location of zeros, Part II: Ordered fields*, Illinois J. Math. 27 (1983), 279--299, p.281 (A_n),(B_n) equivalence explicitly open for n>2; Theorem 2.3 and Proposition 2.5, Cor. 2.13. https://math.hawaii.edu/~tom/mathfiles/locationII.pdf (indexed text inspected Dec. 12, 2026; screenshot transport unavailable). Previous A15 small-degree n=3,4 argument applies to all formally real F, while this theorem handles every n in the stated field classes. A107's previous positive transformation converse covered all algebraic/Q fields and all uniquely ordered fields; this theorem strengthens the latter to every degree and includes all multiple-ordering archimedean-in-all-orders fields. It uses no premise that A_n is inherited from the all-degree property, and C_n^arith is enough on its own.

The remaining case of arbitrary multiple-ordering fields with no common convex valuation and nonarchimedean orderings is not claimed. In particular uniform approximation in an arbitrary order space cannot silently replace the archimedean evaluation argument. The finite-degree henselian lemma and two-admissible-branch factorization are new exact steps; independent mathematical review and scoped novelty checks requested. No new verified-original count.
