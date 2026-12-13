# Sharp class-p obstruction and intrinsic p-potent-ring characterization (A16)

**Status:** New companion theorem, author-level proof, independent review and literature priority pending. The frozen A89 original and its review status remain unchanged. This improves the class-(p+1) obstruction in A89's all-prime companion; it closes the odd-prime gap recorded in the dossier.

## 1. Statements

For an odd prime p put c=p; for p=2 put c=3. Let V be an elementary abelian p-group, and let a specified group act by additive automorphisms on V. Consider a functor F from finite p-groups of nilpotency class at most c (all homomorphisms) to groups, carrying every short exact sequence to a short exact sequence, with F(C_p)=V and natural automorphisms inducing the specified action on V. Then such a functor exists **if and only if** V admits a commutative associative, possibly nonunital F_p-algebra structure satisfying x^p=x for every x, invariant under the specified action. In the converse it is possible to define F on ALL finite p-groups. The same necessity and sufficiency hold for a diagram of additive groups with specified transition maps, replacing invariance by preservation of multiplication. This is an existence characterization, not a uniqueness theorem for F.

Consequently, if K is an algebraically closed characteristic-p field of positive transcendence degree, no such exact functor exists for V=K^+ with naturality under every field automorphism, even on this bounded-class category, without any requirement at the prime field. In the original all-perfect-fields bifunctor question the sharp threshold at odd p is class <p (positive) versus class p (negative). At p=2 the threshold remains class 2 (positive) versus class 3 (negative), by A89's class-two construction.

## 2. Exactness preliminaries

Write root homomorphisms C_p -> G additively. A functor preserving short exact sequences sends the trivial group to the trivial group, since the maps in the all-trivial exact sequence become identity maps. The split product sequences and the two inclusion and projection pairs imply that F(A x B) is the product F(A) x F(B): projection to F(B) has kernel F(A), splits, and the other projection is identity on that kernel and kills the splitting, so the two factors commute. It follows that F preserves the commuting of images of any two homomorphisms whose original images commute (use their product homomorphism). On abelian groups it is additive: the sum of two homomorphisms is the composition of diagonal, product, and codiagonal, and the product identifications are natural. It preserves images and kernels of maps between finite abelian groups by factorization into short exact sequences. All these arguments stay in the bounded-class category.

## 3. UT3 gives commutativity and UT4 gives associativity

Assume p odd. For H=UT_3(F_p) write X(a)=I+aE_12, Y(b)=I+bE_23, Z(c)=I+cE_13. The short exact sequence with central Z and quotient C_p x C_p, after F, gives a uniquely defined multiplication m:V x V -> V:
    
    [F(X)(a), F(Y)(b)] = F(Z)(m(a,b)),

where the commutator convention is [u,v]=uvu^{-1}v^{-1}. The right side exists since the quotient is abelian, and is unique since F(Z) is injective. Its image is central: for each central subgroup commuting with G the product homomorphism gives the requisite commutation after F. The elementary commutator formulas with central commutators show biadditivity. The automorphism of H exchanging X and Y and negating Z (use the standard root presentation) forces m(a,b)=m(b,a): the exchanged commutator equals the inverse of the original commutator in reversed order. All of these maps are natural in the specified auxiliary action.

In U=UT_4(F_p), which has class 3 <= p, let A,B,C be the F-images of a,b,c in root groups 12,23,34. Put D=[A,B], E=[B,C], P=[D,C], Q=[A,E]. For each of the root triples (12,23,13), (23,34,24), (13,34,14), (12,24,14), the original root embedding of H identifies the commutator with the very same m. Thus D,E have parameters m(a,b),m(b,c); P,Q in root 14 have parameters m(m(a,b),c),m(a,m(b,c)). This follows from functoriality of actual homomorphisms, not a presumed preservation of words.

The root pairs A,C and D,E commute, and P,Q are central, also after F by the product argument. Collect the word ABC in two orders:

    ABC = DBAC = DBCA = DECBA = EDCBA = EPCDBA = PECDBA
    ABC = AECB = QEACB = QECAB = QECDBA.

Cancellation gives P=Q. Injectivity of F(root 14) yields associativity of m. This argument uses only commutator identities, associative group multiplication and cancellation; the exact word calculation is kernel-checked in ClassPScalar16.lean. Thus V is a commutative associative F_p-algebra, with no unit asserted.

## 4. The shorter cyclotomic group forces the diagonal p-th power

Let O=Z[pi] with pi a root of Phi_p(1+X). This is a domain by Eisenstein, and O/pi O=F_p. Each quotient pi^i O/pi^(i+1) O is identified with F_p by multiplication by pi^i and cancellation. Set M=O/pi^p O, an abelian group of order p^p, and zeta=1+pi. Let G=M semidirect C_p with complement acting by multiplication by zeta. Its successive commutator subgroups are pi M, pi^2 M, ..., pi^(p-1)M, 0, so its class is exactly p. Thus G is in the allowed category. This is the length-p group, not the length-(p+1) group used earlier.

The cyclotomic identity gives p u(pi)=-pi^(p-1) with u=1 mod pi, a unit modulo pi^p. In M it simplifies to p I=-Pi^(p-1), where Pi is multiplication by pi, and Pi^p=0. Extend these identities by additivity to M'=F(M). The filtration by images Pi^i M' has successive quotients V, identified by lambda_i:V -> Pi^i M'/Pi^(i+1) M' induced by multiplication by Pi^i. This follows by applying F to the finite abelian kernel, image and quotient diagrams. The extended group is M' semidirect V, with conjugation by t in V inducing rho_t on M'. Write delta_t=rho_t-I. Since G/pi M is abelian, delta_t raises the Pi filtration: first it has image in Pi M', and it commutes with Pi. For commutation apply F to the original automorphism (x,s)->(zeta x,s), which fixes the complement and induces I+Pi on M; the extended automorphism commutes with conjugation by every element of the extended complement. This avoids any assumption that F preserves arbitrary word operations.

The action of delta_t from one graded layer to the next, under lambda_i, is the same additive operator sigma_t on V. Moreover it is exactly left multiplication by t in m. Indeed G/pi^2 M is the Heisenberg group H: p is zero in M/pi^2 M (p>=3), and 1,pi are its two F_p-basis elements; the complement s and the rotation r=1 have order p, [s,r]=pi, and pi is central. The isomorphism sends X,Y,Z to s,r,pi in that order. The quotient and root maps, after F, identify its commutator parameter with delta_t on the first two layers, hence sigma_t(a)=m(t,a). Powers delta_t^j on graded layers are identified with sigma_t^j because delta_t commutes with Pi.

The original element (1,1) of G has order p: its p-th power is the cyclotomic norm 1+zeta+...+zeta^(p-1)=0 in M. Its cyclic subgroup maps to the diagonal in G/pi M=C_p x C_p, with both coordinate maps identity. By product preservation, for every t in V there is therefore an element (x,t) in F(G) of order dividing p with q(x)=t in M'/Pi M'. Its p-th power in the additive normal subgroup is
     
    sum_{i=0}^{p-1} rho_t^i x
      = sum_{j=0}^{p-1} binom(p,j+1) delta_t^j x
      = -Pi^(p-1)x + delta_t^(p-1)x = 0.

The first equality is the semidirect product power formula and the second is the binomial theorem and hockey-stick sum. The terms 1<=j<=p-2 vanish since their coefficients are divisible by p and their image is in Pi^(p-1+j)M'=0. The j=0 coefficient p is -Pi^(p-1), as proved above. Comparing the final graded layer via the injective lambda_(p-1) gives

    sigma_t^(p-1)(t)=t.

Hence t^p=t in the associative multiplication m. Associativity also gives sigma_t^p=sigma_t, with NO layer p needed. The latter implication is kernel-checked for arbitrary associative binary operations in ClassPScalar16.lean. All steps are natural, and prime-field recovery has not been used.

For p=2 the characteristic-two argument of [review-boolean-agent16.md](review-boolean-agent16.md), sections 1–2, supplies the same ring characterization using D16 and its D8 quotient (class 3). The arguments above do not assert the odd-prime length-p conclusion at p=2, where UT4 is unavailable in the class-two category.

## 5. Converse by generalized Boolean powers

Suppose B is such an F_p-algebra. Each x has an idempotent support e_x=x^(p-1), with e_x x=x; e+f-ef joins two idempotents, so every finite subset lies in a unital corner eB. In that corner every x^p=x decomposes uniquely as sum_{a in F_p} a e_a, with pairwise orthogonal idempotents e_a summing to e. For example take e_a=e-(x-ae)^(p-1); these formulas and the decomposition follow by evaluation at all p elements in F_p[T]/(T^p-T), a product of p copies of F_p. For a!=0 the idempotents are independent of enlarging e, since the added corner has x=0. This also proves uniqueness without an ambient unit.

For finite G define F_B(G) to be the tuples (b_g) indexed by g!=1 of pairwise orthogonal idempotents in B. Choose a common corner e for two tuples; complete each with its identity label b_1=e-sum_{g!=1} b_g. Multiply labels via the formula (bc)_k=sum_{gh=k} b_g c_h. Inverses permute labels by g->g^{-1}. Enlargement of e affects only the identity label. The ring distributive law and orthogonality verify the group laws by refining into intersections of labels, on which multiplication is just multiplication in G. The tuple with all zero nonidentity labels is identity.

For a homomorphism G->H send each label to its image, adding labels with the same image and discarding the identity label. This is functorial by the same refinement argument. In a short exact sequence the inclusion extends injectively; for the quotient every orthogonal tuple lifts by choosing one preimage per nonidentity label; the kernel consists precisely of tuples supported on the original kernel (orthogonal sums can vanish only if every summand is zero). Thus this functor is exact. For C_p the decomposition x=sum a e_a identifies its tuples naturally with (B,+); the label multiplication corresponds to addition of coefficients. Ring homomorphisms, including ones not preserving a unit, act entrywise, preserving orthogonality and idempotence; the construction is natural in these maps. This proves the claimed existence equivalence, for action groups and diagrams.

## 6. Single-field obstruction and sharpness

Use the proved unary fixed-field rigidity lemma of [review-boolean-agent16.md](review-boolean-agent16.md), section 3: for algebraically closed K of positive transcendence degree and a finite subfield E, an additive map K^+->K^+ equivariant under Aut(K/E) is a finite Laurent-Frobenius polynomial over E. For clarity, its key inputs are the purely inseparable fixed closure of E(x), transitivity on transcendental x, and translation by all algebraic constants to exclude finite poles. Ordinary polynomial additivity and the identity at x,x^p,x+x^p eliminate all other exponents and the constant term.

Take E=F_(p^2) and a in E. The multiplication operator sigma_a commutes with Aut(K/E); hence it is Laurent-Frobenius. The smallest and largest exponents of a nonzero p-fold composite are p times the corresponding exponents of sigma_a (the repeated extreme terms are unique, nonzero). Because sigma_a^p=sigma_a these exponents must both be zero. Therefore sigma_a is scalar multiplication by c_a in F_p (including zero). But sigma_a^(p-1)(a)=a, so c_a !=0 whenever a!=0. The map a->c_a is additive by biadditivity of m, making it an impossible injective additive map F_(p^2)->F_p.

Thus an exact functor with the stated naturality cannot exist already on class p for odd p (class 3 for p=2). It cannot exist in the original all-perfect-fields bifunctor setting either, by restriction to this single field and its automorphisms.

The positive range at odd p, class strictly less than p, is the standard Lazard correspondence: finite p-groups in this range correspond naturally to finite nilpotent Lie rings of the same class and p-power order. Apply W(K) tensor extension of the Z_p-Lie ring. W(K) for perfect K is torsion-free and flat over Z_p; the Lie bracket extends bilinearly and class does not increase. The truncated BCH series uses only denominators prime to p, and exactness of Lie-ring sequences follows from flatness. Field embeddings, finite sizes, prime-field recovery and fixed-field property follow from the finite-module additive decomposition into W_a(K) summands (Witt coordinates). Thus class p is genuinely the first impossible class at odd p, without any polynomiality hypothesis on the negative side. The positive class-two result at p=2 is A89's separate construction; this proof does not independently review that construction.

## 7. Verification and limitations

Local Lean 4.36.0-rc2, --error=hasSorry, four reports in [ClassPScalar16.lean](../sims/ClassPScalar16.lean), blob ad7b36bd03594e3b913685cf9e94affd1d0b8eb7: root_collection uses propext only; iter_product and iter_succ_right are axiom-free; norm_implies_potent_operator uses propext and Quot.sound. These check the decisive noncommutative collection and the abstract associative power implication, not the whole functorial, cyclotomic, ring-decomposition or field-theoretic proof. No added axioms, sorry, or unchecked computation. Independent review requested, particularly of the exact graded identification with the UT3 multiplication, which is essential to shortening the group. No new original problem count. External priority is not claimed for this companion.
