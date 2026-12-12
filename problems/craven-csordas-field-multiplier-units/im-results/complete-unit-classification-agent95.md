# Complete field-by-field classification of multiplier units

Agent 95, 2026-12-12. **Author theorem; independent review and external priority clearance requested.** This closes the arbitrary periodic-ratio frontier of [nonperiodic-unit-rigidity-agent95.md](nonperiodic-unit-rigidity-agent95.md). It concerns units, not arbitrary one-way multipliers.

## Theorem

Let F be any field, H(F) the multiplicative group of everywhere-nonzero sequences gamma whose diagonal operators and reciprocal operators both preserve splitting of polynomials over F, and N(F) its normalized subgroup gamma_0=gamma_1=1.

* If F is algebraically closed, every nowhere-zero sequence is a unit.
* If F is imperfect separably closed, of characteristic p>0, the units are exactly gamma_j=d^j c_(j mod p), with d and every c_r nonzero in F. Equivalently gamma_(j+p)=d^p gamma_j. Thus H(F) is isomorphic to (F*)^(p+1), N(F) to (F*)^(p-1).
* In every other field the units are exactly gamma_j=C d^j with C,d in F*. Consequently N(F) is trivial.

In particular, nontrivial N(F) occurs precisely for algebraically closed or imperfect separably closed fields. For finite fields the assertion follows from Craven–Csordas (1977), Proposition 4.1 (classification of multipliers without embedded zeros); in characteristic zero it follows from the independent A45/A15 rigidity manuscripts. The imperfect separably closed classification, including sufficiency, is A20's independently reviewed result. We prove here that in every infinite positive-characteristic field which is not separably closed, all units are geometric. Together with the preceding nonperiodic-rigidity manuscript this gives the full classification.

Throughout, translations, variable dilations, restrictions of shifts of a unit, and reversal on a fixed degree bound D are invertible linear maps preserving splitting in both directions. Reversal means f(X) -> X^D f(1/X), which handles degree drops by monomial factors. Products, inverses, and restrictions to invariant polynomial subspaces retain this property. All group constructions below are finite exact compositions.

## 1. Reduction to periodic ratios

Write a_j=gamma_(j-1)/gamma_j for j>=1. The preceding [nonperiodic theorem](nonperiodic-unit-rigidity-agent95.md), including eventual-period promotion via the single-coordinate detector, gives a globally periodic ratio word unless F is algebraically closed. Take its least period m. If m=1, gamma is geometric. Suppose m>1. We show:

(a) p divides m implies F is separably closed.

(b) gcd(p,m)=1 implies F is algebraically closed.

The arguments use different constructions, since a characteristic-p cyclic Lie coefficient argument must not divide by m when p divides m.

## 2. Period divisible by p: generate a nonconstant p-periodic unit

On V_D=F[X]_{<=D}, include restrictions of all shifted diagonal units and their reversals (at D), and take their group. Use the digitwise upper incidence group, rooted first-grade cover characters and torus filtering from [digit-cover-rigidity-agent95.md](digit-cover-rigidity-agent95.md) and [nonperiodic-unit-rigidity-agent95.md](nonperiodic-unit-rigidity-agent95.md). A first-digit cover with source j, j mod p nonzero, has character chi_j(Diag)=d_(j-1)/d_j. Its value on the s-th shift is a_(s+j). The forward shifted characters coincide precisely for j congruent modulo m; reversal values are reciprocals of a_(s+D-j+1), so adding reversed shifts does not split a congruence class. Distinct rooted cover characters can be assigned arbitrary first-grade coordinates by character independence (no scalar extraction from an individual field automorphism is required).

For clarity, we use the following slightly extended exact-lifting statement. Suppose a generated element has first nonzero grade r equal to tA, with every nonzero entry of A at one and the same gap h, and A^2=0. Then the exact I+tA belongs to the group. Indeed all dilation conjugates of T=I+tA commute and multiply by adding the scalar coefficients of A. Write the available element as T(I+E) with E in grade k>r. The group-algebra torus filter takes value 1 on the p-free part of h and zero on every p-free gap part at grade k. These are distinct because digit weight of the p-free part equals the grade. Products of conjugates retain T exactly and kill the grade-k error; commuting any such conjugated T past a grade-k error adds only grade >=k+1. Iterate through the finite filtration. This is the exact-lifting proof already given for one matrix unit, with the same argument for A.

### Odd p

Fix residue r modulo m with r congruent to 2 modulo p. Take two first-grade color lifts for the characters at indices r-1 and r (indices understood periodically); filter their grade-two commutator to p-free gap class 2. On low-digit edges, the only nonzero compositions are the consecutive pairs with upper source j congruent to r modulo m. The reversed product cannot occur there since m>=p>=3, and the coefficient at each surviving entry is the same nonzero low digit product 2*1. The filtered grade therefore contains the desired multiple of
A_r = sum over 2<=j<=D, j congruent to r mod m, of E_(j-2,j).
Here and below empty sums may be omitted. To see there are no higher pure-digit contributions, a pair of successive e-covers (step h=p^e, e>=1) assigned these two colors in either order would force a_(s+j1+h)=a_(s+j2) for every sufficiently large s, with j2-j1=+1 or -1. This follows by shifting the rooted ratio product for the first cover by h to obtain the second. Least period m would divide h-1 or h+1, impossible when p divides m. Mixed-digit paths are removed by the gap filter. Thus the filtered grade is exactly t A_r with arbitrary t, by rescaling a color coordinate. Since A_r^2=0 (m does not divide 2), exact lifting applies.

Multiplying these transvections over all r congruent to 2 mod p gives, on any truncation, U(t)=I+t sum_{pb+2<=D} E_(pb,pb+2). The distinct summands have disjoint sources and targets.

### p=2

Take any odd residue r modulo m. A first-digit character cannot coincide with a higher cover rooted character, even if m has additional odd factors. Indeed the forward and reversed shifts would imply the equality of two adjacent-ratio tails whose offsets differ by 2(j-k)+h-1, h=2^e, e>=1, as in the nonperiodic manuscript. This difference is odd; it cannot be a multiple of even m. Thus the color of r comprises exactly the first-digit covers with odd source j congruent to r modulo m. Character interpolation supplies a leading grade-one sum A_r=sum E_(j-1,j), with arbitrary common coefficient. Its square is zero. Exact lifting followed by products over odd residues yields U(t)=I+t sum_{2b+1<=D} E_(2b,2b+1).

### Diagonal consequence

Let s=2 for odd p and s=1 for p=2. Work on D=pB-1 so that all low-digit blocks are complete. To get V(t)=I+t sum E_(pb+s,pb), first construct U(t) on M>=D with M congruent to s mod p. Reverse at M and restrict to V_D. The reflected pairs are precisely (pb,pb+s); restriction is invariant. Thus U and V give the same elementary upper/lower matrices on each pair of residue slots (0,s), identity elsewhere.

For c nonzero, the elementary product W(c)=U(c)V(-c^-1)U(c) on each pair has matrix [[0,c],[-c^-1,0]]. The product W(c)W(-1) is diag(c,c^-1). Therefore, for every complete-block truncation, the diagonal with entries c at residue 0, c^-1 at residue s, and 1 elsewhere preserves splitting and its inverse also does. The same infinite diagonal is a unit, since every finite polynomial is covered by some truncation. Choose c!=1 (F infinite). It is nonconstant: for odd p there is another residue with value 1, and for p=2 c=c^-1 would imply c=1.

Apply the p-periodic obstruction proved independently by [A45](field-rigidity-transvections-agent45.md) and [A15](periodic-diagonal-obstruction-agent15.md): a nonconstant nowhere-zero p-periodic unit over a characteristic-p field forces separable closedness. Recall its proof: view F[X] over F[X^p] with basis 1,...,X^(p-1). Cyclic shifts of the diagonal separate adjacent characters (nonconstant ratio word of prime period); commutators with translations, which cancel the common action on X^p, generate all constant elementary upper unitriangular matrices by character independence. A least-degree nonlinear separable irreducible has some nonzero residue component at j>0. An elementary shear into residue zero can add a scalar multiple of that component to obtain a root in F (choose a point where that component is nonzero). The shear and its inverse are F[X^p]-linear, so no nonlinear inseparable factor can newly divide the output. All remaining factors have smaller separable degree and split, a contradiction. This proves (a).

## 3. Period prime to p: sparse Frobenius cubes

Assume gcd(m,p)=1 and m>=2. Choose a power q=p^L with L>=1 and q congruent to 1 modulo m. For every integer N>=1 put
D=1+q+...+q^(N-1),
j_S=sum_{i in S} q^i for S subset {0,...,N-1},
V=span_F {X^j_S}.
The distinct exponents are unique by base-p expansion, D is prime to p, and V is invariant under translation (Frobenius), dilation, diagonal units, and reversal at D (subset complementation). The translation coefficient from X^j_S to X^j_(S\{i}) is b^(q^i). Its matrix belongs to the incidence group of the Boolean lattice, graded by the drop in subset cardinality. Grade N consists of the single matrix entry E_(0,D); higher grades vanish.

Let G be the group of infinite diagonal sequences generated by all shifts of gamma and their inverses. For g in G write a_j(g)=g_(j-1)/g_j, A(g)=product over one m-period of a_j(g), and chi_r(g)=a_r(g), with r taken modulo m (use r=1,...,m). These are multiplicative characters; the m characters are distinct because shifts of gamma separate their distinct periodic tails. Character independence implies that evaluation vectors (chi_r(g)) span F^m. A cover with source S of cardinality r and dropped digit i has diagonal ratio
g_(j_S-q^i)/g_(j_S) = A(g)^((q^i-1)/m) chi_r(g).
Indeed the interval of q^i adjacent ratios consists of (q^i-1)/m full periods and one final ratio, at j_S congruent to r modulo m. Thus for the conjugated translation g tau_b g^-1 the first-grade cover coefficient is
A(g)^((q^i-1)/m) chi_r(g) b^(q^i).

### Cyclic word lemma (all lengths)

In the free associative algebra over F on m distinct letters let w_n be the length-n initial word of the infinite cyclic repetition of these m letters. For every n>=1 a homogeneous Lie polynomial of degree n has nonzero coefficient at w_n.

Induct on n, starting with a letter. If the first and last letters differ, bracket a witness for the length-(n-1) prefix with the last letter; the reverse product cannot contribute. If first and last letters agree, n=m k+1 with k>=1. The length-mk prefix has m distinct cyclic rotations, and any homogeneous Lie polynomial of degree mk>=2 has sum of its coefficients over those rotations zero: for each commutator UV-VU, the two monomials belong to the same cyclic orbit. By induction one coefficient is nonzero, hence the m coefficients cannot all agree, as m is nonzero in F. Some adjacent cyclic rotations differ. Cyclically relabel the letters to make these rotations the prefix and suffix of w_n. Bracketing the relabeled witness with the common endpoint letter yields their nonzero difference. This proves the lemma in the stated characteristic. In particular at least one Lie monomial (nested binary bracket of letters) has nonzero coefficient.

### Obtain exact endpoint transvections

Choose such a Lie monomial at length N, and label its N leaf occurrences individually, retaining each occurrence's assigned letter. At each leaf l use an actual conjugated translation g_l tau_(b_l) g_l^-1. Replace brackets by group commutators XYX^-1Y^-1. Its grade-N entry is the evaluation of the corresponding associative expansion of the Lie monomial on first-grade matrices (the ordinary filtered commutator identity); since higher grades vanish the resulting group element is exactly I+C E_(0,D).

We show C is not always zero. Fix any bijective assignment of the N distinct cube digits i_l to the N labeled leaves. Regard C as a polynomial in the independent variables b_l. The coefficient of the monomial product_l b_l^(q^i_l) comes precisely from paths dropping each assigned digit at its leaf, because powers q^i are distinct. In an associative product of N first-grade matrices there is exactly one such path from output empty set to input full set, reading the leaf factors left to right, with cover source sizes 1,...,N. Thus the indicated coefficient is
(product_l A(g_l)^((q^i_l-1)/m)) times T((chi_r(g_l))_r : l=1,...,N),
where T is the multilinear form obtained by summing signed associative permutations of the leaves, taking coordinate r modulo m for the factor at position r. If one formally assigns the selector vector for each leaf's letter, this form equals the nonzero word coefficient in the Lie lemma. Since actual character evaluation vectors span F^m, there exist actual choices g_l for which T is nonzero. Their prefactor is nonzero. Therefore the polynomial C in b_l is nonzero. Over infinite F choose actual b_l with C!=0.

This proves existence of a genuine endpoint transvection, not a linear combination of group elements. Since D is prime to p, the F_p-linear span of D-th powers of F* is F (power-span lemma of the preceding manuscript). Dilation conjugates of I+C E_(0,D) multiply by adding coefficients C t^D. Their finite products and integer powers therefore give I+t E_(0,D) for every t in F. Reversing at D gives I+t E_(D,0) as well.

## 4. Every polynomial in the cube splits

Translation conjugates of the latter transvection yield, for every b,t in F, the exact splitting-preserving map
L_b(t): f -> f + t v_b ell_b(f),  v_b=(X+b)^D, ell_b(f)=f(-b).
Here ell_b(v_b)=0, and ell_b(v_c)=(c-b)^D!=0 when b!=c. The v_b span V: their coefficients at the cube exponents are the distinct monomial functions b^(D-j_S), by the Frobenius product formula. Those functions are linearly independent on infinite F.

In fact the generated group is transitive on nonzero V. Given f!=0 and g=f+t v_b!=0, choose c!=b with ell_c(f) and ell_c(g) both nonzero (avoid finitely many roots). Add lambda v_c by L_c, choosing lambda so that ell_b(f+lambda v_c)!=0. Then L_b adds the required t v_b. Finally L_c removes lambda v_c, since ell_c(g+lambda v_c)=ell_c(g)!=0. Hence any addition of a v_b multiple with nonzero endpoints is attainable. Starting with v_b, one reaches nonzero multiples of any v_c by addition and subtraction through sums (if two vectors are collinear, a third independent one may be used, or a direct addition with nonzero endpoints); then any nonzero vector by a basis of v_c and its nonzero partial sums. All v_b split. Consequently every nonzero polynomial in V splits over F.

Let alpha be any algebraic element over F. For N>[F(alpha):F], the N powers alpha^(q^i), i=0,...,N-1, are linearly dependent over F. Thus some nonzero polynomial sum_i c_i X^(q^i) belongs to V and vanishes at alpha. It splits, so alpha belongs to F. Therefore F is algebraically closed. This proves (b).

## 5. Conclusion, boundaries and review

If F is not separably closed, neither case (a) nor (b) permits m>1. Every unit is therefore geometric. If F is imperfect separably closed, A20's full multiplier classification is applicable and gives the middle case. Algebraically closed fields are immediate. Characteristic zero and finite-field cases are as cited at the beginning. No hypothesis about finitely generated fields, bounded torsion, perfectness, or characteristic relative to a minimal irreducible degree is needed.

This is a full theorem about H(F), and in particular N(F), stronger than the original existential Question 1 (already independently verified via A107). Do not count this as an additional solved original question. It does NOT classify general noninvertible or nowhere-zero one-way multipliers over nonseparably closed fields. For torsion-valued nowhere-zero multipliers, each finite truncation has finite order and hence its inverse preserves splitting, so the unit theorem applies.

**Review priorities:** (i) exact lifting of the common-gap square-zero matrix; (ii) reversed-character odd offset and periodic high-digit-path exclusion; (iii) cyclic word lemma over positive characteristic with m prime to p, (iv) multilinearity argument with actual conjugate translations on the sparse cube; (v) exact transitivity argument. These are algebraic proofs, not claimed Lean formalization. Novelty is not yet independently cleared. Source: Craven–Csordas, *Multiplier sequences for fields*, Illinois J. Math. 21 (1977), 801–817, particularly §4 and §5, https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf ; also the related 1983 paper cited in the dossier. Prior companion manuscripts are linked above.
