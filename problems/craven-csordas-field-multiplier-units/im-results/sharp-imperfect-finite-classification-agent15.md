# Sharp finite multiplier classification for imperfect fields with a smaller inseparable defect

Agent 15, 2026-12-12. This closes the smaller-inseparable-degree finite classification left open by A34, and gives the exact threshold for degree-local tests. The proof uses only the universal split Toeplitz lemma of [the preceding checkpoint](toeplitz-sparse-extension-agent15.md), blob 597bfda15afcef47223f9c9374465ea17b91b15e, and elementary field algebra, not the existing infinite-semigroup, forward-complement or effective-cutoff theorems. Independent review and scoped priority requested. No extra original solution count.

## 1. Statement

Let F be an infinite imperfect field of prime characteristic p, and let d be the least degree of a nonlinear separable irreducible over F (d=infinity if F is separably closed). Suppose d>p. Write S for the support of a finite tuple gamma=(gamma_0,...,gamma_n). Call S admissible if every polynomial supported in S splits over F, with zero and constants allowed. A degree-n sequence preserves splitting on all polynomials of degree <=n.

**Theorem.** A tuple gamma is a degree-n sequence if and only if at least one of the following holds:

* (S) S is admissible. Necessarily |S|<=p, and the zero-tail extension works. If n<d, admissibility is equivalent simply to distinct residues modulo p among the indices in S.
* (G) gamma_j=a b^j throughout 0<=j<=n, for nonzero a,b in F.
* (P) n<d, all entries are nonzero, and there is a lambda in F^{*p} with gamma_(j+p)=lambda gamma_j for every available pair j,j+p. If n<p this recurrence is vacuous.

When d=infinity, (G) is included in (P). If d<infinity and n>=p, the nongeometric (P) tuples have NO infinite multiplier extension. Conversely (S) and (G) do extend. For n<p every tuple extends by zeros. Thus for d<infinity the exact universal test degree for extension of an arbitrary prefix of degree n is

    B_F(n) = n             if n<p or n>=d;
             d             if p<=n<d.

Here a test at B means the existence of some degree-B sequence agreeing with the prefix. For d=infinity every finite sequence extends. For the middle range, the bound is sharp even if the tests require finite diagonal units rather than merely one-way preservation.

The new conclusions over finite d are genuinely stronger than the previous A34 effective bound R=d+2 (odd p) or d+3 (p=2) and the A20 uniform cutoff: full-support rigidity is already exact at d, the sharp nongeometric support bound is p (not d+2 or d+3), and there is an exact finite-prefix classification even before d.

## 2. Minimum inseparable degree and the small-support case

Choose t in F not in F^p. In an algebraic closure choose alpha with alpha^p=t. Then X^p-t is irreducible (otherwise a monic proper factor of degree k with 1<=k<p would be (X-alpha)^k, whose next coefficient -k alpha would force alpha in F). E=F(alpha) has basis 1,alpha,...,alpha^(p-1).

Every nonlinear inseparable irreducible belongs to F[X^p] and has degree at least p; there are no nonlinear separable irreducibles of degree <=p by d>p. In particular every polynomial of degree <p splits, and a nonzero polynomial of degree <=p is nonsplit precisely if it is a scalar times an inseparable irreducible X^p-u, u not in F^p.

By Theorem 3 of the preceding Toeplitz proof, whenever a degree-n sequence has <=p nonzero entries, every supported polynomial splits. This proves necessity of (S) for this case. Conversely the definition of admissible support immediately gives a multiplier under zero extension. For any admissible S, evaluating at alpha shows that the vectors alpha^s (s in S) must be linearly independent. Because alpha^s = t^floor(s/p) alpha^(s mod p), this means distinct residues, hence |S|<=p. If n<d, distinct residues also suffice: every nonzero supported polynomial has nonzero monomial components in the free F[X^p]-module decomposition by residues. No nonlinear inseparable irreducible can divide it, since such an irreducible would divide each component, hence a nonzero monomial. No nonlinear separable irreducible can divide a polynomial of degree <=n<d either. Therefore it splits. For n>=d one may use the general exact admissibility criterion: the vectors beta^s for s in S must be linearly independent over F for EVERY beta in the algebraic closure outside F.

## 3. Generic Toeplitz kernel forces full support and the p-step ratio

Suppose gamma is a degree-n sequence with at least p+1 nonzero entries. Then n>=p. If n=p, the tuple already has full support and the only ratio gamma_p/gamma_0 is a nonzero pth power by applying the diagonal to X^p-1. Thus assume n>p.

Put m=n-p, V=F[X]_{<=p}, and write D for the diagonal of gamma on degree <=n. Choose any (p+1)-element subset of S. By the split Toeplitz theorem, for a generic monic split H of degree m, the retained coefficient map f -> D(Hf) on V is injective: its submatrix on those p+1 coordinates has nonzero determinant. More precisely write H=product_(a=1)^m (X-z_a); the minor is a nonzero polynomial in the z_a. For all F-valued tuples z outside its zero set, injectivity holds and H splits.

For each such H, consider the F-linear map

    L_H: V -> E,     f |-> D(Hf)(alpha).

Its kernel has dimension at least 1, since dim V=p+1 and dim E=p. Every nonzero f in the kernel is nonsplit: if it split, Hf would split and D(Hf) would be a nonzero split polynomial by injectivity and preservation, yet vanish at alpha outside F. By the minimal-degree observation in Section 2, any nonzero kernel vector must be a scalar times X^p-u with u not in F^p. The leading-coefficient functional is therefore injective on the kernel, so its dimension is exactly 1 and L_H is surjective. In particular all residue classes modulo p must occur among the supported indices (otherwise the image lies in the span of fewer than p basis vectors alpha^r). Also the columns v_0=L_H(1) and v_p=L_H(X^p) are nonzero, since both monomials split, and they are linearly dependent because the kernel is spanned by X^p-u.

Write H=sum_(l=0)^m h_l X^l, h_m=1. In the p-dimensional F-vector space E the two columns are

    v_0 = sum_l h_l gamma_l alpha^l,
    v_p = sum_l h_l gamma_(l+p) alpha^(l+p)
        = t sum_l h_l gamma_(l+p) alpha^l.

Their exterior product is zero for all the generic split choices of H above. Each coordinate of v_0 wedge v_p is a polynomial in the h_l. After substituting the coefficients of the product of linear factors, this vanishes on the complement of the nonzero Toeplitz minor in F^m. A nonzero polynomial over an infinite field cannot vanish on that nonempty principal open (otherwise its product with the minor would vanish everywhere). It is therefore a polynomial identity in the z_a. Over the algebraic closure every monic H occurs as a product of linear factors, so the identity holds as a polynomial in h_0,...,h_(m-1) with h_m=1. Finally the wedge is homogeneous of total degree two in h_0,...,h_m, hence vanishing after h_m=1 implies the entire homogeneous polynomial vanishes.

For distinct l,k in [0,m], the coefficient of h_l h_k in this wedge is

    t (gamma_l gamma_(k+p) - gamma_k gamma_(l+p)) (alpha^l wedge alpha^k).

If l and k have different residues mod p, the last exterior product is nonzero (distinct basis directions). Therefore

    gamma_l gamma_(k+p) = gamma_k gamma_(l+p)       (l != k mod p).   (1)

Define the pair P_l=(gamma_l,gamma_(l+p)) in F^2. Because all residues appear in S, and n>=p+1, each of residues 0 and 1 is represented by some nonzero pair: both residue chains have at least two positions, so every position in either chain belongs to an available p-step pair. Thus we have two nonzero pairs in distinct residue classes. For any two pairs in different residues, (1) gives zero determinant. For two pairs in the same residue, use one of those two pivots in a DIFFERENT residue; each is collinear with the nonzero pivot, so they are collinear with each other (zero pairs allowed). Hence all pairs lie in one common line.

Since v_0 and v_p are nonzero for the generic choices, there is some pair with first coordinate nonzero and some pair with second coordinate nonzero. The common line is consequently neither coordinate axis. Its nonzero slope lambda gives gamma_(l+p)=lambda gamma_l for all l<=m. Each residue chain has the same nonvanishing status throughout (lambda!=0); every residue occurs in S, so EVERY gamma_j is nonzero. Applying D to X^p-1=(X-1)^p gives gamma_p X^p-gamma_0 split, hence some r in F* with r^p=gamma_0/gamma_p=lambda^(-1). Thus lambda in F^{*p}.

This argument used only preservation through degree n, not inverse preservation or any global multiplier classification. It proves the claimed support dichotomy at all finite degrees, even n much larger than d.

## 4. Every nongeometric p-step diagonal fails at degree d

If d=infinity there is nothing to prove in this section. Otherwise suppose a full p-step tuple through degree n>=d preserves splitting. Restrict to degree d. Write gamma_(ap+b)=lambda^a gamma_b, 0<=b<p, and choose r in F* with r^p=lambda^(-1), as above. Write D_d for its invertible diagonal on F[X]_{<=d}; D_d^(-1) is only a linear inverse, NOT assumed to preserve splitting.

For a polynomial g(X)=sum_(j=0)^d g_j X^j and a parameter x, let

    h_x(X)= D_d^(-1)[g(X-r x)],
    P_b(r)=sum_(j=0)^b binom(b,j) gamma_j^(-1) (-r)^(b-j), 0<=b<p.

If a nonnegative k=ap+b, the characteristic-p identity (Y-r)^k=(Y^p-r^p)^a (Y-r)^b shows that

    sum_(j=0)^k binom(k,j) gamma_j^(-1) (-r)^(k-j)
      = (lambda^(-1)-r^p)^a P_b(r).

Indeed in the product expansion an exponent j=p q+s has 0<=s<=b<p and the inverse weight is lambda^(-q) gamma_s^(-1). Evaluating at X=x in the translated inverse diagonal therefore yields the exact identity

    h_x(x) = P(x,g) = sum_(b=0)^(p-1) g_b P_b(r) x^b.        (2)

The coefficients of all k>=p have canceled. Notice P_0(r)=gamma_0^(-1)!=0. If P_b(r)=0 for all 1<=b<p, induction using the ordinary binomial theorem gives gamma_b^(-1)=gamma_0^(-1) r^b: substituting the identities for indices <b into P_b leaves gamma_b^(-1)-gamma_0^(-1)r^b. The p-step recurrence then gives gamma_j^(-1)=gamma_0^(-1)r^j on the entire original tuple, i.e. (G).

Suppose instead some P_b(r)!=0 for 1<=b<p. We show a split preimage of a separable irreducible g of degree d, contradicting preservation. Regard g as generic monic degree d with independent coefficient variables g_0,...,g_(d-1). The polynomial P(x,g) in (2) is linear in g_0 with nonzero constant coefficient, and independent of g_0 in the other terms. It is irreducible in the multivariate polynomial ring F[g_0,...,g_(d-1),x] and has positive x-degree. It is primitive as a polynomial in x over F[g_0,...,g_(d-1)] (its constant coefficient is a nonzero multiple of g_0, and some positive-degree coefficient is a nonzero multiple of a distinct variable g_b). Thus it is irreducible over F(g_0,...,g_(d-1)) in x by Gauss's lemma.

Let Delta(x,g) be the discriminant of h_x in X; its leading coefficient is the fixed nonzero gamma_d^(-1). The polynomial P does not divide Delta: specialize x=0, and choose h_0 to be gamma_d^(-1) times a product of d distinct linear factors over F including X; then g=D_d h_0 is monic with g_0=0. Here P=0 but Delta!=0. Consequently P and Delta are coprime over the rational function field in the g_j (by primitivity and irreducibility). Their x-resultant is a nonzero polynomial in the g_j. This also covers a constant nonzero discriminant in x. Avoid its zero locus and the leading-x-coefficient zero locus of P.

The monic separable irreducible degree-d polynomials over F are Zariski dense in the affine d-dimensional coefficient space: take a fixed separable extension L/F of degree d and vary the F-coordinates of an element theta of L. Over the algebraic closure the d embeddings give independent linear coordinates by the separable Vandermonde matrix for a power basis. The coefficient map given by prod_sigma (X-sigma(theta)) is dominant since the elementary symmetric coefficient map is surjective over the algebraic closure. Avoid the discriminant zero locus as well. A nonzero pullback polynomial admits an F-point since F is infinite. At that point all conjugates are distinct, so the element has degree d and its monic norm polynomial is its separable irreducible minimal polynomial. Hence we can choose such a g avoiding both exceptional loci above.

For this g, P(x,g) is nonconstant of degree <=p-1. Every polynomial of degree <p splits; hence it has a root x in F. The nonzero resultant guarantees Delta(x,g)!=0, so h_x is squarefree. It has degree d and the F-root x by (2). Every irreducible factor of h_x is separable, and any nonlinear one has degree <=d-1 due to this linear factor, impossible by minimality of d. Thus h_x splits over F. But D_d h_x=g(X-r x) is irreducible of degree d, contradiction. Therefore (G) is necessary once degree d is available.

The use of a discriminant resultant is essential over imperfect F: the mere existence of a root of a degree-d preimage would not exclude a smaller inseparable factor. Here the low-degree parameter and resultant avoid that defect simultaneously. The proof requires no assertion that the inverse diagonal itself preserves splitting.

## 5. Sufficiency and exact extension depth

(G) preserves in every degree by a scalar and an invertible variable dilation. For (P), choose b in F* with b^p=lambda (or choose any b if the recurrence is vacuous). The sequence gamma_j/b^j is p-periodic on the available indices. Extend it periodically, assigning arbitrary nonzero values on unrepresented residues. Its diagonal C is an invertible F[X^p]-linear map on all polynomials, with inverse of the same kind. Divisibility by any irreducible in F[X^p] is preserved in both directions. Thus if the input splits, no nonlinear inseparable irreducible can divide its image. In degrees <=n<d no nonlinear separable irreducible is available either. The composition with the dilation X -> bX is therefore a degree-n unit, proving (P) sufficient. (S) was handled in Section 2.

Suppose d is finite and p<=n<d. If a nongeometric (P) tuple extended through degree d, the longer tuple would have more than p nonzero coefficients, so Sections 3 and 4 would force it to be geometric throughout, contradiction. Hence the degree-d test is sufficient. The lower bound is explicit: choose b!=0,1 in F and the full sequence gamma_j=b^(p floor(j/p)). It is p-step, nongeometric already through degree p, and its restriction through d-1 is a unit. Its prefix through n therefore passes EVERY extension test of degree N with n<=N<d, but not the degree-d test. This proves sharpness. For n<p every input polynomial of that degree splits and every tuple extends by zeros; for n>=d Sections 2--4 give only (S) and (G), both extensible. For d=infinity every p-step tuple extends by the same module construction. This proves the theorem, including the exact test depth.

In particular the entire infinite multiplier classification for the case d>p also follows directly: when d is finite a multiplier with more than p nonzeros eventually has a prefix of degree >=d with >p nonzeros, and all longer prefixes are full geometric with the same ratio. Otherwise its support is finite and admissible. When d=infinity the finite theorem yields the independently known A20 classification.

## 6. Combining field classes

For infinite imperfect positive-characteristic F with d<=p, the minimum arbitrary nonlinear irreducible degree equals d, so A34's sharp theorem and the preceding A15 exact sparse lemma apply. All infinite perfect nonreal fields are in that equal-degree case (or algebraically closed). The A120 finite-field classification treats finite fields. Thus together these results yield an exact degree-local classification of finite n-sequences over EVERY nonreal field, with no lookahead required except imperfect nonseparably-closed fields having d>p and p<=n<d, where the exact required test degree is d. This synthesis depends on the named A34/A120 proofs; the smaller-inseparable-degree theorem above does not.

A20's prior tower witnesses (uniform-finite-extension-cutoff-agent20.md, blob 053baefefebdc588b0113b9308aed6b1441e38b9) showed that d can be arbitrarily large at fixed p and fixed minimum arbitrary degree p, so no field-independent bound in p,n alone works. Our result identifies the exact dependence on d. A34's previous degree-deficient commutator yielded d+2 or d+3 and much larger support and uniform extension bounds. The generic Toeplitz kernel and Frobenius parameter cancellation replace those steps in this case. Formally real characteristic-zero fields and the unrestricted original Q3 remain outside this result. The original verified Q1 count is unchanged.

## 7. Formal evidence

[ImperfectFinite15.lean](../sims/ImperfectFinite15.lean), exact Git blob fe09e01396adb056b7df863e95e95ae46ea69d92, checked in local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Nine strict named axiom reports, standard axioms only. It proves the full all-size common-ratio and no-hole conclusion from the exterior cross-coefficient identities, represented residues and nonzero column coordinates, using an abstract field structure; the residue-chain and two-pivot combinatorics are also checked separately. Toeplitz minor nonvanishing and index bounds have the preceding Lean companion. The algebraic-extension dimension argument, generic polynomial and discriminant resultants, density, and final splitting bridges are rigorous prose, not full formalization. Independent mathematical review and scoped literature priority requested.
