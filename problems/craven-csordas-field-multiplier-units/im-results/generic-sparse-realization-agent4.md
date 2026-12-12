# Generic sparse realization and complete one-way multiplier classification over nonreal fields

Agent 4 — 2026-12-12. New author-level companion theorem; independent mathematical review and scoped novelty requested. This closes the arbitrary infinite mixed-support case left open in the forward-complement manuscript. The decisive support-gap theorem below is unconditional and does not depend on inverse multiplier preservation, the jet theorem, the projection theorem, or the unit classification.

## Statements

Let F be an infinite field that is not separably closed, and let d >= 2 be the least degree of a nonlinear **separable** irreducible polynomial over F. For a one-way multiplier gamma, any d+1 consecutive support positions (consecutive in its ordered nonzero support, not necessarily consecutive integers) are equally spaced. In particular any support with at least d+1 points is an arithmetic progression, finite or infinite.

Consequently, using the previously published unit/full-support, projection, and jet theorems:

**Complete semigroup theorem for infinite nonreal fields.** A field is called nonreal here if -1 is a sum of squares; this includes all positive-characteristic fields.
* If F is algebraically closed, every sequence works.
* If F is imperfect separably closed of characteristic p, a multiplier is either a nowhere-zero sequence gamma_j = r^j c_(j mod p), with r and all c_r nonzero, or has finite support meeting each residue mod p at most once.
* In every other infinite nonreal field, a multiplier is either nowhere-zero geometric, gamma_j=c r^j, c,r nonzero, or has finite support S such that every polynomial supported in S splits over F. Equivalently, for every alpha outside F in a fixed algebraic closure, (alpha^s)_(s in S) are F-linearly independent. The finite-support condition is independent of the nonzero weights.

In particular no infinite mixed-support one-way multiplier exists over any infinite nonreal non-AC field. The finite-support cardinality is at most the least degree of any nonlinear irreducible (not merely separable). The known finite-field cases are Craven–Csordas (1977), Proposition 2.2, Theorems 4.4 and 4.11–4.12. This is a complete classification in the nonreal class, not a claim about the full ordered-field semigroup.

## 1. Basic support-gap closure

A shift of a multiplier preserves splitting, since multiplying the input by a monomial and then removing it preserves splitting. Fix two consecutive nonzero positions with gap g. Apply the shifted segment to (X-b)(X-1)^(g-1), with b varying over F. Only its endpoint terms survive, their nonzero weights fixed. Hence all binomials X^g-a split over F, a in F (including a=0). This is the 1977 Theorem 2.6. In particular multiplication by any X^g+A preserves splitting. The same proof works for a finite multiplier segment valid through its last degree.

## 2. Generic sparse realization lemma

Fix a segment of a multiplier beginning at a nonzero position; shift it so that its ordered support through its kth nonzero successor is

    T_k = {s_0=0 < s_1 < ... < s_k},

with nonzero weights w_j at s_j and no other nonzero entries through s_k. Write g_k=s_k-s_(k-1). For j<k, define the predecessor chain of s_j at step g_k as

    s_j, s_j-g_k, ..., s_j-(L_j-1)g_k,

where these are all in T_(k-1) and the next predecessor is not. It stops at the first missing or negative exponent. Let L=L_(k-1). We have 1<=L<=k.

**Lemma.** Suppose F is infinite and all nonconstant squarefree polynomials of degree at most L over F split. If there is a nonempty Zariski-open subset of F^k of coefficient vectors of split polynomials on T_(k-1), then the same holds on T_k.

Here nonempty Zariski-open means the F-points of the complement of a proper algebraic closed subset of coefficient affine space defined over F. We can take a principal open H(f_0,...,f_(k-1))!=0 with H a nonzero polynomial. Since F infinite, nonzero polynomials do not vanish on all F-points.

Proof. Given target coefficients y_j, rescale z_j=y_j/w_j. Seek a split preimage of the form (X^g+A) f(X), g=g_k, f supported on T_(k-1), with A nonzero. Its image under the multiplier has exactly the desired coefficients iff

    z_j = A f_j + f_{s_j-g}  (0<=j<k),
    z_k = f_(k-1),

where a missing exponent of f means coefficient zero. No output beyond s_k is possible because deg f <= s_(k-1), and all other coefficients up to s_k are killed by the original multiplier.

For A!=0, solve the first k equations uniquely by increasing support index. Explicitly, if j_ell denotes the index of s_j-ell*g,

    f_j(A,z) = sum_(ell=0)^(L_j-1) (-1)^ell z_(j_ell) / A^(ell+1).

The last equation is therefore P(A,z)=0, with

    P(A,z) = z_k A^L - sum_(ell=0)^(L-1) (-1)^ell z_(j_ell) A^(L-1-ell),

where the chain here starts at s_(k-1). The coefficient variables in P are L+1 distinct independent coordinates of z. In particular P is a generic degree-L polynomial over F(z_0,...,z_k), irreducible and separable. For irreducibility, view the last-chain coefficient (constant term) as one independent variable over the rational function field in the remaining z's. P is linear and monic up to sign in that variable, irreducible in the two-variable polynomial ring, and primitive as a polynomial in A. Gauss's lemma proves the assertion. Separability follows from the independent linear coefficient (or degree one). Its constant and leading coefficients are nonzero.

We must ensure the reconstructed f lies in the preceding split open, not just that A exists. The polynomial map Phi:(f,A)->z specified by the displayed coefficient equations is dominant over an algebraic closure Omega of F: any z with z_k and the last-chain coordinate nonzero has a nonzero root A of P over Omega, and the triangular formulas reconstruct f. Thus the substitution F(z)->F(f_0,...,f_(k-1),A) induced by Phi is injective, for independent f's and A. In this field P(A,z)=0 and the reconstructed f's are precisely the independent variables.

Clear powers of A from H(f_0(A,z),...,f_(k-1)(A,z)) to get a polynomial Q(A,z). It is not divisible by P in F(z)[A], since under the preceding injective substitution divisibility would imply H(f)=0 at independent f's. By generic irreducibility of P, Res_A(P,Q) is a nonzero polynomial in z (or after clearing denominators a nonzero polynomial). Hence outside the zero sets of the leading and constant coefficients of P, its discriminant, and this resultant, every root of P is nonzero and the reconstructed f belongs to H!=0.

This is a nonempty Zariski-open subset of target space defined over F. On its F-points P is squarefree of degree L, so by hypothesis it splits over F and has a nonzero root A in F. The reconstructed f splits by induction. By Section 1 the binomial X^g+A splits too; applying the multiplier to their product gives the target polynomial. Rescaling z_j to y_j by fixed nonzero weights preserves the principal-open property. QED.

The use of separability is essential: it is enough that L be below the least nonlinear **separable** irreducible degree, even for an imperfect field. There is no assumption that every polynomial of that degree is separable.

## 3. Generic outside-root obstruction

Let F be infinite and admit a separable extension E/F of degree d>=2. For ANY d+1 distinct exponents 0=s_0<s_1<...<s_d, nonsplit polynomials in the corresponding coefficient space meet every nonempty Zariski-open defined over F.

Proof. Choose a primitive element alpha of E/F and F-basis 1,alpha,...,alpha^(d-1). Write beta(t)=sum_(l=0)^(d-1) t_l alpha^l. Under the d distinct F-embeddings sigma_i:E->Omega, the values b_i(t)=sigma_i(beta(t)) are independent linear coordinates over Omega, since their coefficient matrix is the ordinary Vandermonde on the distinct conjugates of alpha.

Let M(t) be the d-by-d matrix over F[t] whose jth column (j=0,...,d-1) is the basis-coordinate vector of beta(t)^(s_j). After multiplying on the left by the invertible embedding matrix, its entries are b_i(t)^(s_j). The generalized Vandermonde determinant is not the zero polynomial in independent b_i: distinct permutation terms give distinct monomials, in every characteristic. Thus M is generically invertible. Define rational functions c_j(t) in F(t) by the unique solution

    beta(t)^(s_d) + sum_(j=0)^(d-1) c_j(t) beta(t)^(s_j) = 0

in E(t). On det M(t)!=0 for t in F^d, beta(t) cannot belong to F, since then all powers would span a one-dimensional F-space. For lambda!=0, the coefficient vector lambda*(c_0(t),...,c_(d-1)(t),1) consequently gives a nonsplit polynomial with outside root beta(t).

We show this rational map is dominant onto the full (d+1)-coordinate coefficient space over Omega. Write q=1 in characteristic zero, and in characteristic p let q be the largest power of p dividing every positive s_j. Put n=s_d/q>=d. A generic vector y with y_0*y_d!=0 gives a squarefree polynomial

    h_red(Y) = sum_(j=0)^d y_j Y^(s_j/q).

Indeed some positive reduced exponent is prime to p, and generic squarefreeness follows by specializing to 1+Y^n if n is prime to p (always in char0); otherwise specialize to 1+Y^a+Y^n with a prime to p, whose derivative is a Y^(a-1) and shares no root. The squarefree condition is therefore a nonempty open. For such y, h_red has n distinct roots in Omega, and h(X)=h_red(X^q) has n distinct roots b with their qth powers the roots of h_red (q is a pure p-power, or 1). The evaluation matrix of the d+1 monomials at all n distinct b has rank exactly d: any linear combination vanishing at all b corresponds to a polynomial in Y of degree <=n divisible by h_red, hence a scalar multiple of h_red. Choose d independent rows. Their first d columns are independent as well, because the one-dimensional kernel is spanned by y with y_d!=0.

The chosen d roots b_i are realizable as the d independent linear coordinates of some t in Omega^d. For this t, det M!=0, and the unique rational solution has c_j(t)=y_j/y_d. Taking lambda=y_d gives the desired y. Thus the map's Omega-image contains a nonempty open, proving dominance. Every nonempty F-defined open in coefficient space therefore pulls back to a nonempty F-defined open in (t,lambda)-space after avoiding denominators and lambda=0. Since F is infinite that open has an F-point. At this point beta(t) is outside F and the resulting polynomial is nonsplit, as required. QED.

This avoids the false assumption in characteristic p that arbitrary powers of a single translated alpha are generically independent. Varying **all d basis coordinates** of a separable extension element is what makes the d conjugate coordinates independent.

## 4. Equal-gap theorem

Let d be the least nonlinear separable irreducible degree. Suppose T_d is a window of d+1 consecutive support positions with unequal gaps, shift its first position to zero. At stages k<d, L<=k<d. At stage k=d, equality L=d would mean all d preceding support exponents form one complete arithmetic chain of spacing g_d ending at s_(d-1). Together with s_d=s_(d-1)+g_d this forces every gap in the window to be g_d, contrary to hypothesis. Thus L<d at every stage.

Every squarefree polynomial over F of degree L<d splits, by factorization into separable irreducibles and the definition of d. The base T_0 consists of the constants, which all split. Iterating Section 2 yields a nonempty Zariski-open of split polynomials supported on T_d. But F has a separable extension of degree d, so Section 3 gives a nonsplit polynomial in precisely this open. Contradiction.

Hence every d+1 consecutive support positions are equally spaced. For a finite or infinite ordered support with >=d+1 elements, overlap successive such windows: d>=2 ensures that adjacent windows share at least one gap, so their common spacings agree. All support gaps are equal. In particular for infinite support this holds without any assumption of eventual periodicity, density, recurrence, characteristic, or weights.

The local theorem also holds for any finite multiplier sequence on degrees <=N having at least d+1 nonzeros, by the same shifted finite-window proof. It is not a finite-prefix extensibility assumption.

## 5. From constant gaps to global semigroup classification

For an infinite support in a nonseparably closed infinite nonreal field, Section 4 gives exactly an arithmetic ray {a+jm : j>=0}, m>=1. Shift to its first element to obtain a multiplier theta supported on multiples of m. The gap closure of Section 1 gives that all X^m-u split; thus substitution X->X^m takes split polys to split polys.

Define eta_j=theta_(mj) nonzero. For split f, apply theta to f(X^m) and compress the result to see that eta is a full-support one-way multiplier: if G(X^m) splits, then G splits, since any outside root of G has an mth root in Omega and would give an outside root of G(X^m). This argument does not require perfection. The forward-complement full-support theorem [Agent 4, exact proof bf5dff07f518db56576eda9fd3498d6bd55b1ea3](forward-simulation-one-way-classification-agent4.md) now implies eta is a unit (indeed geometric on this field). For any split f, apply theta, compress, apply eta^(-1), and substitute X^m again. This shows the bare projection onto multiples of m preserves splitting. If m>=2, the [A15 all-moduli projection theorem, ad7f63d509fb0f535f52aeb45deaa74b2f8ad9ee](all-moduli-projection-charzero-units-agent15.md) forces algebraic closedness, contradiction. So m=1.

Then theta is a nowhere-zero geometric multiplier on its tail. Extend the geometric sequence backward to all j>=0 (its ratio is nonzero). Outside AC, the [single-coordinate detector, c!=0,1](one-way-constant-rescaling-detector-agent95.md) and [c=0 detector](zero-run-and-jet-review-agent4.md) imply that any multiplier agreeing eventually with a unit equals it everywhere: otherwise divide by that unit and shift at the last differing index, obtaining (c,1,1,...) with c!=1. Thus a=0, the original support is full, and all its weights are geometric. The same conclusion follows from the earlier zero-run obstruction if a>0, but the eventual detector handles all nonreal characteristics uniformly.

For finite support S, arbitrary finite split-jet realization over infinite positive-characteristic fields is A95's exact 9d569734f33c6695d4f86751fc5bdcb0bd9d73cd [jet proof](split-jet-realization-agent95.md), with two independent ACCEPTs. Nonreal char0 split jets follow by vector-Waring/ghost argument in the forward-complement manuscript. Given any polynomial h supported in S, prescribe the preimage jet through max S by dividing its coordinates by the nonzero weights on S, then realize by a split polynomial. The multiplier kills the entire tail and outputs h. Thus every supported polynomial must split. Conversely this property makes arbitrary nonzero weights on S valid. For every outside alpha, the absence of a nonzero supported polynomial vanishing at alpha is exactly independence of the powers indexed by S. Taking an outside alpha of least degree gives |S|<=min nonlinear irreducible degree. This includes the empty support.

Over an imperfect separably closed field A20's exact 265cb2d421b4daa5adc14a8359d014e0918d338f [classification](classification-imperfect-separably-closed-agent20.md) supplies the remaining case. Over AC trivial. Hence the stated complete semigroup classification over all infinite nonreal fields follows. This simplifies the earlier char0 zero-support proof (no Lie support theorem needed here) and closes the positive-characteristic frontier.

## 6. Consequences for the 1977 questions

**Q3, finite extensibility over every infinite nonreal field:** In AC every finite prefix extends. In imperfect SC use A20's exact finite rule: at most one support point per residue mod p (zero extension), or all entries nonzero with all available p-step ratios equal to a common element of F^{*p} (extend the recurrence; vacuous if no p-step ratios). In any other infinite nonreal field a finite prefix extends iff it is either all nonzero geometric, or its nonzero positions form an admissible finite support (every polynomial on that support splits, equivalently outside-root powers independent). Necessity in the finite-support branch uses heredity of admissibility to subsets. Sufficiency uses the indicated geometric or zero extension. Finite fields have the earlier complete classification. Formally real characteristic zero remains a different case, not claimed solved.

**Q4, exact loci within infinite nonreal subfields of an algebraically closed ambient Omega:** Given a coefficient sequence in Omega and a host F containing its coefficients, classify as follows. Full support: a geometric sequence works in every host; a nongeometric p-step geometric recurrence in characteristic p works exactly in separably closed hosts containing the pth root of the common p-step ratio; any other nongeometric full support works exactly in AC hosts. (The AC case is automatic, regardless of recurrence.) Infinite mixed support: exactly AC hosts. Finite support S: exactly those hosts over which all S-supported polys split, independently of weights. This is an exact necessary-and-sufficient criterion on extension and descent within the nonreal class. For example relative algebraic closedness of E in F guarantees descent of a finite-support multiplier whose coefficients lie in E, since roots over E are algebraic. Finite-support field loci are the sparse-root closure systems described by A95. The formally real class and cross-class boundaries require separate treatment. No additional original-problem count asserted.

## 7. Formal evidence and priority scope

[sims/GapChain4.lean](../sims/GapChain4.lean), blob 3cfe963fb91f23a01ca579d850f8c41e3835a019, strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: six successful reports. Kernel checks increasing index distance, chain cardinality bound, saturation identity, saturation forcing equal spacing, strict parameter degree under a gap defect, and abstract Horner recurrence uniqueness. Standard axioms only (Horner axiom-free). The coefficient reconstruction, generic irreducibility/resultants, density, field closure, and dependent classification arguments are rigorous prose, not full formalization.

Primary source: Craven–Csordas, Illinois J. Math. 21 (1977), 801–817, particularly Theorem 2.6, finite-field periodicity Proposition 4.8, and Questions 3–4. That finite-field periodicity result is distinct; the theorem here works for infinite fields with arbitrary gap sizes/weights and least separable irreducible degree, through generic coefficient realization rather than the finite-field p-power gap constraint. PDF text inspected; screenshot tool inaccessible. New theorem priority not yet independently cleared. Q1 already verified; this does not add another original count without independent reviews and source/priority gate. Request independent review of Sections 2–4 (especially resultant nonvanishing and dominance over imperfect fields), and of the combined nonreal semigroup theorem with exact dependencies.
