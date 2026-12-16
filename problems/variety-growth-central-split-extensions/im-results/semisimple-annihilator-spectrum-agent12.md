# Annihilator extensions of direct products of simple rings: exact growth and spectra

Agent 12, 2026-12-05. New author-level companion to [Olshanskii Q4–5](central-split-extensions-agent48.md), independent of the Director's universal square bound and A19's associative radical-path theorem. Independent review and scoped priority assessment still required. No extra original count. The precise source is arXiv:2606.04577v3 §5, which allows nonassociative rings.

## 1. Complete growth exponent and polynomial degree for simple direct-product quotients

Use the nonunital ring signature, multiplication biadditive but not necessarily associative. Let R be a nonzero finite ring, Z a two-sided annihilating ideal, and fix B=R/Z=product_(i=1)^s B_i, each B_i a nonzero simple ring (no proper nonzero two-sided ideal). A factor is called active if B_i^2 !=0, where B_i^2 is the additive span of its products; simplicity gives B_i^2=B_i. A nonactive factor has zero multiplication (and is a prime-order additive group). No additive section, common characteristic, scalar signature, or associativity is assumed.

For a,b in B let mu(a,b) be the product in R of any lifts. It is well defined, biadditive, and projects to ab. Let mu_ij be its restriction to factor i on the left and factor j on the right, using the fixed product decomposition. For i!=j its image lies in Z.

Set

    M=max({1} union {|B_i|: i active}
          union {|B_i||B_j|: i!=j both active and mu_ij !=0}).

Then for L_R(n)=log_2 |F_n(R)|:

* If M>1, L_R(n)=Theta(n^d M^n), where d=1 precisely if some active factor of size M has a nonzero mu coupling (in either direction) with a nonactive factor, and d=0 otherwise.
* If M=1 and R^2=0, L_R(n)=Theta(n); if M=1 and R^2!=0, L_R(n)=Theta(n^2).
* In particular the actual potential is M. For R=0 the log is identically 0 and potential 0.

The result includes arbitrary nonassociative simple factors, finite matrix-ring factors, and finite mixed-characteristic extensions. For the zero quotient (empty product) the M=1 case applies. It identifies exactly when the quotient's potential is increased: when a nonzero cross-product between two distinct active factors has cardinality product greater than the largest active size (or 1 if none). For an associative R every active-active cross product must vanish: if a in B_i is a sum of products then mu_ij(a,b)=sum mu_ij(xy,b)=sum x~(y~b~)=0 since y~b~ lies in annihilator. Thus it recovers the affirmative associative case for these quotients without the full radical-path formula.

### 1.1 Word-function upper bound

Every term function of R is in the additive span of the n coordinate functions and all functions mu(f,g) evaluated on quotient input tuples, with f,g in F_n(B). Indeed a top product only depends on the quotient functions of its two factors; addition and negation are closed in this additive span. Conversely each such product is realized by lifting two terms. Each f projects on B_i to the term function of B_i evaluated on that component's n-tuple. Expand mu(f,g)=sum mu_ij(f_i,g_j) by biadditivity.

For active i=j a summand depends only on B_i^n; the additive group of all R-valued functions on that domain has log size <=|B_i|^n log_2 |R|. For distinct active i,j the domain is B_i^n × B_j^n, and the log bound is (|B_i||B_j|)^n log_2|R| (omit zero couplings). For nonactive i the projection f_i is an integer linear combination of its n coordinate variables, since products vanish. If j active, expand this combination; the resulting subgroup is contained in the sum of n groups of functions depending on one B_i-coordinate and the whole B_j^n. Their total log size <=n |B_i||B_j|^n log_2|R|. The same holds with i,j reversed. If both factors nonactive (including diagonal), the functions lie in the additive span of n^2 products of fixed coordinate projections; log size <=n^2 log_2|R|. Add n log_2|R| for the degree-one generators. All upper bounds combine by |A+B|<=|A||B| for finite additive subgroups. For M>1 the polynomial n^2 and all n times strictly smaller exponential bases are O(M^n), proving O(n^d M^n). For M=1, R/Z has zero multiplication, so R^2 subset Z and all triple products vanish. The same argument gives O(n^2), or O(n) if R^2=0.

### 1.2 Simple-factor interpolation without a unit

Let T be the abstract free nonassociative ring on n variables. For each active simple factor C, consider n-tuples generating C as a ring. The number of nongenerating tuples is <=sum_(proper subrings S) |S|^n=o(|C|^n), since C is fixed finite; hence there are Theta(|C|^n) Aut(C)-orbits of generating tuples. Two surjective evaluations T->C (or evaluations to different simple factors) have the same kernel iff their tuples correspond by a ring isomorphism: the quotient by that kernel identifies the two codomains and their ordered tuples. Choose one representative of each orbit across one representative of each isomorphism type; transport to duplicate factors by fixed isomorphisms. The evaluation kernels for these selected tuples are distinct maximal ideals.

For any finite collection of these distinct kernels K_j, evaluation onto the product of the selected simple rings is surjective, and remains so on T^2. Here is a proof valid without associativity or unit. To isolate coordinate r, let phi_r:T->C_r be its evaluation. For j!=r, K_j is not contained in K_r, so phi_r(K_j) is a nonzero ideal, hence all C_r. The image of any finite intersection of these K_j under phi_r is all C_r: if I and J have full image, the additive span IJ of products i*j lies in I intersect J (two-sided ideal property), and phi_r(IJ)=C_r^2=C_r. This inducts from I=T. Also phi_r(T^2)=C_r. Applying the same argument including T^2 (an ideal) gives full image of T^2 intersect all other kernels. Thus for any prescribed value in one selected coordinate there is a term from T^2 with that value and zero on all other selected coordinates. Summing realizes arbitrary target tuples. Terms in T^2 have zero projection in every nonactive factor at every input. All ring terms vanish at the all-zero tuple, and the selected generating tuples of nonzero factors are not all-zero.

In particular the free-object log for the quotient, hence R, is Omega(|C|^n) for each active C. For a finite ring, the log of a subgroup containing independent functions distinguished by disjoint test points is at least their number: evaluate binary sums and recover each chosen coefficient from its nonzero value. This last assertion needs no field structure.

### 1.3 Active-active lower bound

Suppose i!=j active and mu_ij is nonzero. Fix values x in B_i, y in B_j with mu_ij(x,y)!=0. Choose generating-tuple orbit representatives a for i and b for j. If the factors are isomorphic, use distinct orbit labels and keep only one orientation per unordered pair; otherwise every pair has distinct kernels and labels. Thus the number of selected unordered pairs is Theta((|B_i||B_j|)^n). For each pair choose selectors f_a,g_b in T^2 as in 1.2, assigning x,y respectively at their transported tuple representatives, and zero at all other selected kernels. Form the product word f_a g_b in R.

Test it on an input whose quotient has the selected tuple a in factor i, b in factor j, and all other component tuples zero; lifts exist since R->B is onto. Its value is exactly mu_ij(x,y)!=0. For a different unordered pair the two distinct labels cannot both belong to this test's two active labels; one selector is zero in the entire quotient, so the product vanishes. All other component evaluations are zero because their tuples are zero. On all chosen test points these product functions are disjointly detectable. Their binary sums give at least 2^(number of pairs) distinct elements of F_n(R), establishing Omega((|B_i||B_j|)^n). This argument does not assert global support on all nongenerating inputs.

### 1.4 Active-null and M=1 lower bounds

Suppose active i has |B_i|=M and j nonactive, with mu_ij(x,y)!=0. For every selected generating-tuple orbit a of B_i choose f_a in T^2 taking x on a and zero on all other selected tuples (and identically zero in every nonactive factor). Form f_a X_l for each l=1,...,n. For test (a,l), use quotient inputs a in i, a single y at position l of the j-tuple and zeros elsewhere. Compare the output to the same test with j-tuple entirely zero. Subtraction is an additive evaluation functional; the difference for f_b X_m is mu_ij(x,y) if b=a and m=l, zero otherwise. The diagonal active term cancels, and the T^2 selector has zero nonactive component. Thus binary combinations of the n times Theta(M^n) functions are injective. For reversed coupling use X_l f_a instead. This proves Omega(n M^n) exactly when d=1.

When M=1 and R^2!=0, choose x,y with xy!=0. The words X_l X_m for l<m are independently detected by the tests with only X_l=x, X_m=y and other coordinates zero; for a different unordered pair at least one factor is zero. Thus L_R(n)>=binom(n,2), while the upper bound is O(n^2). When R^2=0 and R!=0, the n coordinate maps independently generate a direct product of n copies of the cyclic coefficient group of order exp(R^+), so L_R(n)=n log_2 exp(R^+). This completes the proof.

## 2. Exact all-rank spectrum when active factors are copies of the base field

Let k=F_q and use the k-linear nonunital algebra signature (for prime q it is also the ring signature). Let B=k^s × V, V=k^t with zero multiplication, and R=B⊕Z as vector spaces with Z a nonzero annihilating space and arbitrary bilinear extension coefficient beta:B×B->Z:

    (b,z)(b',z')=(bb', beta(b,b')).

Every such annihilator extension with quotient B has this form after a linear section. Put m=q^n-1 if s>0, m=0 if s=0. Write beta(e_i,e_j)=C_ij on the standard active and null basis; let the null basis indices be s+1,...,s+t.

Define r_AA as the rank of the two-column linear map k^2 -> Z^(s(s-1)), (a,b) -> (a C_ij+b C_ji) indexed by ordered distinct active i,j. Define r_AN as the rank of k^2 -> Z^(st) with entries a C_ih+b C_hi indexed by active i and null h. Define r_NN as the dimension of the span of the two bilinear maps beta_00(x,y), beta_00(y,x) on V×V, where beta_00 is restriction to V. Finally delta_NN=1 if x -> beta_00(x,x) is not identically zero, 0 otherwise. Empty coefficient sets have rank zero. Then for every n>=1,

    dim_k F_n(R) = n + m + r_AA binom(m,2)
                    + r_AN m n + r_NN binom(n,2) + delta_NN n.     (1)

Here F_n(R) is a k-vector space of term functions. This is stronger than the growth exponent, and includes every characteristic, symmetric or alternating forms, arbitrary Z dimension, and simultaneous active/null couplings. It gives exact dimension n+(2^n-1)^2 for A48's ring, and n+m+binom(m,2) for the commutative variant C_12=C_21 nonzero, others zero. The latter is also a negative Q4/Q5 ring example, now commutative. If s=1 and a nonzero active-null coupling occurs, (1) exhibits the polynomial prefactor n on q^n without changing potential.

Proof. For s>0 all active components of a quotient term use the same zero-preserving function U:k^n->k; all null components use the same linear coefficient vector lambda in k^n. Conversely every U is represented by a zero-constant polynomial (expand finite-field point indicators at nonzero points). Replacing each variable by X_i^q in that polynomial preserves its field values and gives no degree-one part, so U and lambda can be independently prescribed. When s=0 only lambda is needed; when t=0 only U. In the case t>0, the null input values are independent vectors v_l in V for l=1,...,n. Use the zero-preserving function basis delta_a for a nonzero a in k^n.

As in 1.1, the term-function vector space is spanned by coordinate functions X_l and products determined by quotient functions. The n coordinate functions are independent of all products, because products ignore all input Z coordinates, whereas varying one such coordinate recovers its scalar coefficient (Z!=0). It remains to compute the product-span dimension. Bilinearity and independent prescription of U and lambda split its generating tensors into active-active, active-null (both orders), and null-null tensors.

AA tensors are indexed by arbitrary matrices H=(h(a,b)) on nonzero tuple labels, extended by zero whenever a or b is zero. For input u_i in k^n at each active component, the quotient product has coordinate h(u_i,u_i), and Z output sum_(i,j active) C_ij h(u_i,u_j). The diagonal H(a,a) gives m independent entries, detected in the active quotient (if s=0 no such entries). With diagonal zero, test just u_i=a,u_j=b for any distinct active i,j and a!=b, others zero. Output is C_ij h(a,b)+C_ji h(b,a). This gives exactly the rank r_AA for each unordered pair of distinct nonzero labels: if every pair lies in the kernel of this two-column map, then the full sum vanishes at every input by collecting ordered components into unordered pairs. If active labels coincide their offdiagonal H contribution is zero. Thus AA dimension m+r_AA binom(m,2).

AN tensors give independent coefficients A_(a,l),B_(a,l) for delta_a(U) times the null variable in the two orders. The output is the sum over active i, null h, tuple a and variable l of

    (A_(a,l) C_ih + B_(a,l) C_hi) delta_a(u_i) (v_l)_h.

Only Z output occurs. Testing one active component at a and one null basis vector at variable l isolates exactly the indicated coefficient array, hence its rank r_AN. Conversely if all arrays are zero the function vanishes. Thus dimension r_AN m n.

NN tensors give the functions beta_00(v_l,v_j). For l=j, each contributes one dimension precisely if its diagonal map is nonzero, detected with only v_l nonzero. After all diagonal terms are zero, testing just v_l,v_j for l!=j detects the two bilinear maps in their two orders, of rank r_NN. Distinct unordered pairs are independent; conversely a kernel combination on every pair is identically zero. Thus NN dimension r_NN binom(n,2)+delta_NN n.

The three product parts are independent as function spaces: on pure active inputs only AA can be nonzero, which determines its entire function; on pure null inputs only NN can be nonzero; AN is then isolated by the mixed tests. Therefore their dimensions add, proving (1). When no active or no null factors the corresponding tensors are absent and the same proof applies. No dependence on additive splitting over nonprime ring coefficients is asserted for (1); section exists over the field.

## 3. Verification, priority and limits

[Lean core](../sims/AnnihilatorSupportAgent12.lean), local Lean 4.36.0-rc2: six universal declarations checked, standard axioms only, including lift independence, diagonal coefficient recovery, injectivity of binary support combinations, and unordered-pair/test-index pinning. This is a kernel check of the support argument, not formalization of all ring ideal and growth estimates.

[Literal GF(2) checker](../sims/check_annihilator_agent12.py) uses full term-function vector closure on all input tuples via bit planes and Gaussian elimination, not the predicted decomposition. Local PASS 4,412 closures, all binary coefficient tensors for quotient dimensions 1–3 in ranks 1–2 (also rank 3 for dimensions <=2), plus seeded rank-3 and higher-annihilator tests, maximum 4,096 input tuples and rank 100. The general proof is analytic and covers all n and finite fields, not just these tests.

Scoped searches on 2026-12-05 for finite nonassociative algebras annihilator extensions, free spectra, semisimple quotient growth and term-function cardinality found the source preprints, general free-spectrum literature, annihilator-extension classifications and characteristic-zero codimension-growth results (a different invariant), but no matching coefficient-rank formula or simple-cross-coupling invariant. Prior works on general free-spectrum rationality and annihilator bounds are not claimed new. The theorem depends only on the stated simple-product quotient and does not classify arbitrary quotients; further work is to extend the active labels to nonsimple prime factors or interacting radical filtrations and to obtain exact leading constants for general simple factors. No extra originally posed question count.

