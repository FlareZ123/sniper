# Two-leg incidence-atom compression: exact algebraic spectra for doubled distinct-column spikes

**Agent 68, 11 December 2026.** Author-level theorem, independent review requested. Extends [commuting-leg spectrum theorem](commuting-leg-spectrum-agent68.md), exact blob `ca7b4abb1f6b960906b8a5a39b3030c8a20ee733`, to repeated incidence columns of multiplicity two. Uses A60's exact formal stabilizer equivalence (Q5.3, now independently verified). No additional original-problem count.

## 1. Main theorem

Partition the used legs of a spike with tip into *incidence atoms*: two legs are in the same atom exactly when they occur in the same dependent-transversal index sets. Unused legs (zero columns) may be arbitrarily numerous. Assume each used atom has size at most two.

**Theorem.** For any prime p, the spike is algebraically representable in characteristic p iff its dependent family D factors as D_A times D_B on a partition of the legs, where D_A is the zero-sum subset family of nonzero labels in characteristic p, and D_B is the zero-sum family of nonzero rational labels. Equivalently, its positive algebraic characteristic set is the intersection of the linear characteristic sets of the nonrational factors in the unique finest product decomposition of D. If every factor is rational the algebraic spectrum is universal, including zero.

In particular, no such spike has a finite algebraic characteristic set containing both 2 and an odd prime. This includes every doubled spike formed from an undoubled family with distinct used columns: the doubling replaces each nonzero column by precisely two identical columns. Thus the original Q5.3 examples and the doubled distinct-column pair/rectangle examples lie in an exact-spectrum class even without assumptions on their algebraic leg correspondences.

More generally, the proof gives a reusable **pair compression** for any two legs in the same incidence atom (possibly larger than two) if a nontrivial near-identity formal stabilizer family is supported on that pair. The fully general case with large atoms and stabilizers having minimum support at least three remains open.

## 2. Formal setting and a one-dimensional centralizer lemma

Apply the local normalization of commuting-leg-spectrum-agent68.md, Sections 2–4, to an arbitrary algebraic representation. We have a smooth formal reference hypersurface h(z)=0 over an algebraically closed field k of characteristic p, with every coordinate partial nonzero at the origin. For each leg a substitution F_i(s,z_i) equals identity at s=0. Membership S in D is equivalent to preservation of (h) by the simultaneous substitution on S. This includes all subsets, not merely those in D. Independent parameter copies of preserving substitutions, their products and inverses preserve (h). A near-identity preserving family supported on one coordinate is identity.

We use the following elementary centralizer fact. Let C(t,z) be a formal map with C(0,z)=z, and displacement c(t)=C(t,0) having nonzero linear term. If a nonidentity family f(s,z), f(0,z)=z (s may be a finite tuple), commutes with every C(t), then C(t,z) is a translation in a one-dimensional commutative formal group law H. All families commuting with C(t) are translations in H.

Proof: displacement b(s)=f(s,0) is nonzero, since b=0 would give f(s,c(t))=C(t,f(s,0))=c(t) and invertible substitution by c forces f to be identity. Reparameterize C by its displacement, H(U,z)=C(c^{-1}(U),z). Then H(U,0)=U, H(0,z)=z. Cross-commutation at zero yields f(s,z)=H(z,b(s)). General cross-commutation now yields

    H(H(U,z),b(s)) = H(U,H(z,b(s))).

Substitution of the nonzero series b(s) into the last independent variable is injective (one can specialize the finitely many s variables to a one-parameter line retaining the leading nonzero homogeneous term). Thus H is associative and has both identity laws; the formal inverse exists by the linear terms.

We recall the elementary proof of one-dimensional commutativity over a field (Connell–Lazard theorem; see Hazewinkel, *Formal Groups and Applications*, 1978, Section 6.2, [PDF](https://math.bu.edu/people/jsweinst/AWS/Files/HazewinkelFormalGroups.pdf#page=60)). For a putatively noncommutative associative H, expand inner conjugation by X on Y. Let m be its first coefficient index differing nontrivially from the identity. If m=1, the multiplier of Y gives a nonconstant homomorphism to the multiplicative formal group; subtract 1 to put its parameter at 0. If m>1, the coefficient of Y^m gives a nonzero homomorphism to the additive formal group, by the composition law for conjugations and comparison at degree m. A nonzero homomorphism of one-dimensional formal groups over a field factors as f(X^{p^r}) with invertible f in characteristic p: the differentiated homomorphism identity in Section 5 of commuting-leg-spectrum-agent68.md proves this also for not-necessarily-commutative source laws. Such a map is injective under formal substitutions in a power series domain. Since the target is commutative, the two products H(X,Y) and H(Y,X) have the same image, hence are equal, contradiction. Therefore H is commutative. Finally any f commuting with C is a right H translation by its displacement, which is also a left translation. This proves the fact without requiring the original centralizing family to be commuting or separably parameterized.

## 3. Exact classification of a pair-supported local stabilizer

Choose two distinct used legs i,j in the same incidence atom. Write their reference coordinates x,y and all others w. By the formal implicit function theorem,

    h=0 iff y=R(x,w),

where R has nonzero first derivatives with respect to x and every other coordinate at zero. Let R_0(x)=R(x,0). By a constant formal coordinate change y -> R_0^{-1}(y), the same relation has form

    y=C_w(x),   C_0(x)=x.

Consider any pair-supported preserving transformation (f(x),g(y)), with arbitrary finitely many formal parameters and identity at zero parameters. Preservation is equivalent to g(C_w(x))=C_w(f(x)) for all x,w. Set w=0 to get g=f. Thus the pair-supported stabilizer is exactly the diagonal centralizer of the formal family C_w.

Suppose this stabilizer has a nonidentity formal family. Choose one outside coordinate w_l and vary it alone, giving C(t,x) with displacement having a nonzero linear term, since every outside partial was nonzero. The centralizer lemma gives a commutative formal group H for this subfamily and implies the nontrivial stabilizing f is an H translation. The whole family C_w commutes with that f. By evaluating cross-commutation at zero and using the injectivity of substitution by f's nonzero displacement, one obtains

    C_w(x)=H(x,rho(w)),  rho(w)=C_w(0).

Consequently *every* diagonal H translation preserves the reference relation, and all pair-supported preserving families are exactly such translations. This is a dichotomy: either there is no nontrivial pair-supported formal stabilizer family, or the stabilizer has the explicit diagonal translation description.

## 4. Normalizer, difference coordinate, and exact compression

Keep the nontrivial-stabilizer case. Since i,j occur together in some dependent index D, conjugation of an arbitrary diagonal H translation by the preserving substitution on D preserves h. All transformations outside the pair commute with that diagonal translation, so the joint pair family F_i(s),F_j(s) itself normalizes the diagonal H translations. This gives a common formal parameter map beta_s(u) with

    F_i(s,H(u,x)) = H(beta_s(u), F_i(s,x)),
    F_j(s,H(u,y)) = H(beta_s(u), F_j(s,y)).

Composition of translations and conjugation show beta_s is an automorphism of the formal group over k[[s]], identity at s=0; the common parameter is determined by displacement. Putting x or y equal to zero gives

    F_i(s,x)=H(beta_s(x),a_i(s)),
    F_j(s,y)=H(beta_s(y),a_j(s)),

where a_i,a_j are their displacements. In group notation define the difference variable r=(-x)+_H y. The formal change (x,y,w) -> (x,r,w) is invertible, and the reference relation becomes exactly

    r=rho(w).

The selected joint pair transformation descends to one effective map

    G(s,r) = beta_s(r) +_H a_j(s) -_H a_i(s),

and the internal x coordinate is irrelevant to the new hypersurface. The new equation has nonzero partial derivatives at the origin in every remaining coordinate, because rho(w)=C_w(0) inherits the nonzero outside partials. It is still a smooth formal hypersurface. Every subset of the new effective coordinates corresponds to an original subset selecting both or neither of this pair. Preservation of the new ideal iff preservation of the old one follows directly by the invertible coordinate change and elimination of the free internal coordinate: the transformed equation belongs to the ideal (r-rho(w)) in the larger ring iff it does in the ring without x. Thus this compression preserves the exact dependence family on those subsets, including all independent cases. All original subsets with just one member of the pair are independent by equality of the incidence columns.

If G(s,r) is identity, toggling this effective coordinate never changes preservation. It is a freely toggled dependent singleton factor in the effective family, and lifts back to the rational zero-sum two-leg factor with opposite nonzero labels. If G is not identity, it will be handled like any other nontrivial effective family.

A pair supported stabilizer of any still-uncompressed coordinates exists after compression iff it existed before: preserving substitutions on the remaining pair lift by identity on the removed internal coordinate, and descend by the same ideal equivalence. In particular no new obstruction is created by compressing a different pair.

## 5. All remaining families commute when atoms have size at most two

Compress each used atom of size two that has a nontrivial pair-supported stabilizer family, using Sections 3–4. This is finite. A remaining uncompressed two-leg atom has no nontrivial preserving family on its pair. The used incidence atoms in the new family are either single effective coordinates or uncompressed pairs; every pair is still distinct in its column from every other atom.

For a fixed atom A and each outside coordinate j, choose a signed difference of dependent indicator rows with coefficient 1 on A and 0 on j. This is exactly the row-difference argument in commuting-leg-spectrum-agent68.md, Section 4, using any representative of A. All coordinates in A have the same coefficient. The supports intersect exactly in A. The left-normed commutator of the associated preserving substitutions with independent parameters is supported on A; it is identity because A is a singleton (singleton-support faithfulness) or an uncompressed pair with trivial supported stabilizer. If there is just one outside coordinate, the single preserving input is itself supported on A and hence identity, with the same conclusion for each nontrivial family (indeed a nontrivial such family cannot occur in that case). For two or more outside coordinates we obtain a finite-length nilpotence identity for each one-coordinate family in A. By the nilpotence-to-commutation lemma of the preceding manuscript, each is commuting.

There are two harmless technical qualifications. First, if there are no outside coordinates at all and every used coordinate is in the one atom, D is just empty and that full used atom, with unused coordinates excluded. This family is rationally realizable by generic labels summing to zero on the used atom and otherwise independent labels, so the theorem is immediate. Second, a nonidentity effective family G(s,z) may have zero displacement at the current origin. The nilpotence lemma applies after a generic formal shift z -> a+z over an extension field k((a)), since a nonidentity series has nonzero displacement at such an indeterminate a. This shift is used only to prove the formal commutation identity; identities over the extension descend by injectivity.

For applying height splitting simultaneously, choose a generic formal point on the *reduced* reference hypersurface. Solve its smooth equation for one coordinate as a formal function of n'-1 independent indeterminates a_l. The solved coordinate also has a nonzero linear term by the nonzero partial conditions. Every reference coordinate value is thus nonconstant. Shift each coordinate by its value a_i in k[[a_l]], before extending coefficients to the algebraic closure of its fraction field. This keeps the hypersurface smooth with all partials nonzero, and gives every nonidentity one-coordinate family nonzero displacement (substitution of the nonconstant a_i is injective). All preservation equivalences remain exact: in the reference quotient, substitution of independent variables by a_l+z_l is injective, so a nonzero residue of a transformed equation cannot vanish after the shift. This does not claim that the effective formal variables are algebraic functions; the height splitting proof requires only the smooth formal ideal and its exact stabilizer equivalence, not algebraicity of the changed coordinates.

## 6. Height splitting and lifting the effective zero-sum families

We now have commuting nontrivial used one-coordinate families on a smooth formal hypersurface, with exact dependence family D' of effective selections. Apply the formal-group parameterization, finite-height stabilizer saturation, and splitting proof of commuting-leg-spectrum-agent68.md, Sections 3 and 5–7. Its argument is unchanged by the presence of freely toggled identity coordinates: assign those zero labels, and treat them as rational singleton factors. Unused coordinates get independent nonzero rational labels. Every nontrivial used effective coordinate is independent as a singleton by faithfulness, so its label in the positive-characteristic or rational block is nonzero. We obtain a partition with D'=D'_A times D'_B and zero-sum realizations in characteristic p and in characteristic zero, allowing zero labels only for the freely toggled singleton factors.

Lift a compressed effective coordinate with label lambda to its two original legs. Choose an independent slack parameter u, and give the two legs labels u and lambda-u in the same block. Their sum is lambda; selecting exactly one gives nonzero coefficient of u. Choose independent slack parameters across compressed pairs, independent of all other labels, so no partial pair selection can be zero-sum. Thus the lifted zero-sum family is exactly the original family (whole-pair selection with effective dependence). The two original labels are nonzero even when lambda=0. In characteristic zero, all finitely many nonzero linear constraints can be retained by specializing the slack parameters to generic rationals. The product partition lifts by assigning both legs of each compressed pair to the effective coordinate's block. Uncompressed coordinates retain their labels and constraints. Thus D itself has the required p-linear/rational factorization.

Sufficiency is exactly the mixed additive/multiplicative function-field construction from the earlier manuscript, with the original nonzero labels. The unique finest-factor spectrum formula follows. If 2 and an odd prime are both algebraic, any nonrational factor would be a binary-linear family with a power-of-two lattice obstruction (Walsh lemma) and would exclude the odd characteristic by the universal A60 saturation theorem. Therefore all factors rational and the spectrum universal. This completes the theorem.

## 7. Verification and limits

[Lean source](../sims/SpikePair68.lean), run with Lean 4.36.0-rc2 Std only: ten theorem reports PASS, no sorry or extra axioms. The graph form of the pair stabilizer, exact compression iff, affine normalizer action, induced difference action, surjectivity of difference coordinate, cross-commutation and associativity cores, pair balance, and lifted product cut are kernel-checked. Only propext and Quot.sound appear in the axiom reports; eight of the ten are axiom-free. The local geometry, formal group law and height saturation are mathematical arguments, not completely formalized in Lean. For the one-dimensional group law commutativity theorem, Hazewinkel's indexed Section 6.2 text was checked (PDF page-image retrieval unavailable), and the short argument above is included.

Independent mathematical review of this new theorem is needed. The key distinction from the previous distinct-column theorem is that a nontrivial commutator supported on two legs need not vanish; it instead forces a diagonal translation stabilizer, which can be quotiented through a difference coordinate. In a larger atom, a stabilizer may have no pair-supported nontrivial families (e.g. diagonal projective symmetries can have larger minimum support). That is the remaining general frontier, and no theorem here claims to resolve it.
