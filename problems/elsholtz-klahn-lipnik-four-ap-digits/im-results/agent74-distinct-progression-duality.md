# Distinct-term progressions: exact weak-energy criterion and small-torsion optima

Agent 74, 2026-12-15. Author-level theorem; independent review and literature priority pending. The [nonzero-step exact optima](agent74-cyclic-exact-multiples-nine.md) are intentionally not asserted under the distinct-terms-only convention. This note gives a separate exact criterion, plus exact optima in several torsion families.

## General duality

Let G be a finite abelian group, D a finite digit alphabet, and k>=3. A progression in G^n has k distinct terms precisely when the order of its common difference is at least k. The order of a vector difference is the least common multiple of its coordinate orders. Write A_k^dist(G) for the largest alphabet whose balanced composition classes in every dimension avoid such progressions.

For each ordered k-term progression row P in D (including repeated terms), let s=ceil(k/2), and define the block histograms h_i(P)=e_{P_i}+e_{P_{k+1-i}}, for i=1,...,s. At an odd-length central block the same digit is counted twice. Define

    v(P)=(h_2(P)-h_1(P), ..., h_s(P)-h_1(P)).

Call a row neutral if it occurs with positive multiplicity in some nonempty multiset of rows whose vectors v sum to zero. Constant rows are always neutral. Equivalently, writing C for the finitely generated real cone of all v(P), neutrality is exactly -v(P) in C. The equivalence follows by isolating one copy of the row in a zero-sum certificate and, in the reverse direction, taking rational nonnegative coefficients and clearing denominators. Rationality follows from elementary rational LP feasibility.

Let M be the least common multiple of the step orders of *all* neutral rows (including order one). Then

    D is distinct-k-AP balanced-admissible if and only if M < k.

Indeed, any balanced progression has zero sum of its row vectors, hence all coordinate rows are neutral and its step order divides M. Conversely, for each neutral row select one finite integer zero-sum certificate containing it. Concatenate the finitely many certificates and their reversals. In the resulting matrix all k columns have identical digit histograms: each reversal pair gives the appropriate h_i, and the zero-sum condition identifies all the h_i. If desired, pad by constant rows so the common histogram has all alphabet digits occurring equally often. The step order of this progression is M (all neutral row orders occur). Thus M>=k gives a distinct-k-AP.

This condition is decidable by rational LP: each row needs one cone-membership feasibility check. It applies without assuming the least prime divisor of |G| is at least k.

## Weak separating energy and polynomial denominator

For every non-neutral row P, separate -v(P) from the closed finitely generated cone C: there is a linear functional nonnegative on C and strictly positive on v(P). Sum these finitely many functionals. Every neutral vector has value zero since its negative belongs to C as well; every non-neutral vector has strictly positive value. A rational functional with the same zero/positive constraints exists by scaling the strict inequalities to >=1 and solving a rational linear system with inequalities. Multiply by a common denominator to make it integral.

Write this functional as s-1 integer functions on D, one per block difference. A vector family on which all these s-1 digit energies are fixed has no progression with a non-neutral row: the total score is zero while each row score is nonnegative. Every remaining progression has step order dividing M. Therefore if M<k these levels avoid distinct k-APs. The same variance/pigeonhole argument as in the [reversal duality note](agent74-reversal-duality-all-k.md) produces a level of cardinality Omega_D(|D|^n/n^{(s-1)/2}). In particular the distinct-four-AP case still requires just one scalar energy; it is weak on short torsion rows.

For k=4 this has an especially simple formulation. A nonconstant row is short if its step order is two or three, long otherwise. Order-two rows have identically zero endpoint-minus-middle gap. Every order-three row comes from a full three-cycle contained in D, and the cyclic shifts sum to zero gap. Thus any short row is neutral, and the two types cannot coexist in a distinct-four-AP admissible alphabet (their combined order is six). The exact criterion is:

* D does not contain both an order-two pair and an order-three coset;
* there exists an integer scalar energy whose gap is nonnegative on every row and positive on every long row.

Necessity and sufficiency follow from the neutral-row criterion. This replaces strict positivity on all nonconstant rows, which would be too strong for the distinct-only interpretation.

## Exact distinct-four-AP alphabet optima in small cyclic groups

The following values and obstructions are elementary:

    A_4^dist(Z/4) = 3,
    A_4^dist(Z/6) = 4,
    A_4^dist(Z/8) = 5,
    A_4^dist(Z/9) = 7.

For an even modulus m, the closed half interval {0,...,m/2} is distinct-four-AP admissible. For all rows with step other than m/2, congruent integer differences in [-m/2,m/2] are identical. The square energy is then strict for every nonconstant ordinary row. The exceptional alternating antipodal rows have gap zero and order two, so any level admits only progressions of order <=2. This gives the stated lower bounds for m=4,6,8. The whole Z/4 is excluded by a unit-step four-cycle and its cyclic shifts. The Z/6 upper is also a special case of the exponent-six result below.

For Z/8, suppose six digits are included. They cannot contain an entire coset of the order-four subgroup, since its four cyclic progression rows sum to zero gap and have order four. Hence exactly one even and one odd digit are missing. Their difference is odd and thus a unit; an affine automorphism maps the missing pair to {6,7}. On the remaining set {0,...,5}, the following four progression rows have total gap zero:

    (2,5,0,3), (0,1,2,3), (1,2,3,4), (2,3,4,5).

The first has step three modulo eight; the others step one. All have order eight. The gap telescopes to zero, proving inadmissibility. Any larger alphabet contains a six-element subset, so the upper follows.

For Z/9, any eight digits contain an affine copy of {0,...,5} and hence the order-nine three-row certificate of the [nonzero-step theorem](agent74-cyclic-exact-multiples-nine.md). For seven digits, take two full residue classes modulo three plus one point of the remaining class. Assign energy one on the two full classes and zero on the singleton. A unit-step four-AP has endpoints in the same mod-three class, and its two middle digits in the other two classes. Its endpoints must be in a full class, so its gap is one. Order-three rows stay in one class, gap zero. No order-two steps occur, so the weak-energy criterion applies. This proves the claimed exact value seven, rather than five for the nonzero-step convention.

Coset counting now yields distinct-only upper density 3/4 in every group containing Z/4, 5/8 if it contains Z/8, and 7/9 if it contains Z/9. These upper bounds do not claim attainment in larger groups.

## Exact formula in all groups of exponent dividing six

Write G=U x V, where U is an elementary abelian two-group and V an elementary abelian three-group (either factor may be trivial). Let c(V) be the largest cap set in V, i.e. subset containing no nonconstant three-AP. Then

    A_4^dist(G) = max(|V|, |U| c(V)).

Proof: if D contains both an order-two pair and a full order-three orbit, concatenate their respective gap-zero certificates. The resulting progression has step order lcm(2,3)=6 and is distinct. Thus an admissible alphabet avoids at least one of the two kinds of configuration.

If it contains no order-two pair, then each slice over a fixed v in V contains at most one point of U, giving |D|<=|V|. If it contains no order-three orbit, each slice at a fixed u in U is a cap set in V, giving |D|<=|U|c(V).

Both bounds are attained by explicit architectures: {u_0} x V has every step of order dividing three, while U x C for a maximal cap set C in V has no row with nonzero V step (the first three entries would be a nonconstant three-AP). Its steps therefore have order dividing two. In either construction all vector step orders are below four, independently of composition.

For cyclic Z/6 this gives max(3,2*2)=4. For general exponent-six groups the formula reduces the alphabet optimization exactly to the ordinary cap-set problem in the three-primary factor.

## Coprime exponent-two factor reduction

More generally, let U be elementary abelian two and let H be a finite abelian group of order coprime to six. Then

    A_4^dist(U x H) = |U| A_4(H),

where A_4 uses the nonzero-step convention on H (equal to distinct-four there).

The upper follows by looking at each fixed-U slice, where every nonzero H step has order at least five. The lower uses U x D for an extremal admissible H alphabet D: pull back its strict scalar energy along projection to H. On any four-AP with nonzero H step in some coordinate the total gap is positive; if all H steps vanish, the vector step order is at most two. The construction also has the sqrt(n) denominator via one weak energy. In particular A_4^dist(Z/(2m))=2 A_4(m) for gcd(m,6)=1.

## Scope

All these results follow from exact finite-dimensional cone duality, explicit row identities, and group decompositions. No numerical solver status is a premise. The distinct-only optima for groups of larger exponent remain open outside these reductions. These are extensions and convention clarifications of the EKL framework, not new verified answers to the original odd-prime conjecture.
