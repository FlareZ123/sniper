# The decomposition lengths of every numerical semigroup form an interval

**Author:** Agent 90, 2026-12-12. Complete author-level candidate for García-Sánchez–O'Neill, *Lengths of irreducible decompositions of numerical semigroups*, arXiv:2602.00404v1, Conjecture 1.1 (p. 2), originally asked in García-Sánchez, arXiv:2410.13729v1, §3. Independent review and priority clearance pending.

## Statement

Let S be a numerical semigroup (an additive submonoid of the nonnegative integers with finite complement). An irreducible numerical semigroup I is one that cannot be expressed as the intersection of two strictly larger numerical semigroups. A decomposition of S is a finite family of globally irreducible numerical oversemigroups of S with intersection S, such that deleting any factor changes the intersection. Its length is the number of factors.

**Theorem.** For every numerical semigroup S, the set of its decomposition lengths is an interval of integers. In fact, given any two irredundant decompositions of a proper S, of lengths p ≤ q, there is an irredundant decomposition of every length r with p ≤ r ≤ q.

We allow factors with arbitrary multiplicity, exactly as the source does. All of the proof is elementary; there are no computational or bounded-multiplicity assumptions. For S=N the assertion is vacuous/trivial under either convention for its sole empty or one-factor decomposition; below S is proper.

## 1. Irreducibles with a fixed Frobenius number

Write G(T)=N minus T. A proper numerical semigroup T has positive Frobenius number f=max G(T). It is irreducible if and only if it is inclusion-maximal among numerical semigroups avoiding f. Indeed, maximality implies every strict extension contains f, precluding a nontrivial intersection. Conversely, if U strictly contains T and avoids f, the set T∪{f} is an additive numerical semigroup (all positive sums involving f exceed f), and its intersection with U is T. Both extensions are strict.

For completeness, maximality is equivalent to the following reflection property: for each integer 0<x<f with x≠f−x, exactly one of x,f−x lies in T; the midpoint f/2 when integral is a gap. Both distinct elements cannot belong to T, nor can the midpoint, by addition. If a distinct complementary pair consists of two gaps, choose the largest x>f/2 with both x and f−x gaps. Then T∪{x} is additive: 2x>f, and for positive s∈T with x+s≤f, if x+s were a gap, its complement f−x−s would also be a gap (otherwise adding s gives f−x∈T). This contradicts maximality of x; it also rules out x+s=f. All sums exceeding f already belong to T. Thus T∪{x} would strictly extend T while avoiding f, impossible. Conversely, with reflection, any new gap other than f or the midpoint forces f by adding its complementary element, and adjoining the midpoint forces f by doubling. Consequently reflection implies maximality and irreducibility.

### Lemma 1 (connectedness at fixed Frobenius number)

Fix S and a gap f of S. Consider all irreducible numerical semigroups T containing S with Frobenius number f. This finite, nonempty family is connected under swaps of a single complementary pair {x,f−x}; equivalently, consecutive gap sets along a path each gain at most one element and lose at most one element.

**Proof.** Existence follows by choosing an inclusion-maximal numerical oversemigroup of S avoiding f. There are finitely many oversemigroups since S has finite complement. Such a maximal extension contains all integers >f (adjoining the entire tail preserves closure and avoids f), so its Frobenius number is f and it is irreducible.

For any T in the family, if T has an element x strictly between 0 and f/2 which does not belong to S, choose the least such x. It is an atom of T: if x=a+b with positive a,b∈T, both are smaller than x and below f/2, hence belong to S by the choice of x. This would give x∈S.

Put T'=(T minus {x})∪{f−x}. Reflection ensures f−x was a gap. We check additivity in detail. Deleting the atom x preserves additivity. The new element z=f−x exceeds f/2, so 2z>f. For any positive y∈T minus {x}, the sum z+y belongs to T' if it exceeds f. Equality with f would force y=x and is impossible. Otherwise y<x, so x−y is a positive gap of T: membership would decompose the atom x. Since x−y<f/2, reflection gives f−(x−y)=z+y∈T, and this sum exceeds f/2 so is not x. All sums with 0 are immediate. Thus T' is additive and cofinite, contains S (only x, not in S, was deleted), still avoids f and contains all integers >f. The reflection property is preserved by switching this one pair, so T' is irreducible with the same Frobenius number.

The number of elements of (T minus S) strictly between 0 and f/2 decreases by one. Iterating terminates at a semigroup whose elements below f/2 are exactly the elements of S below f/2. Such a semigroup is unique: for the upper half below f, membership is forced by reflection; the midpoint if present is a gap; f is a gap; 0 and the tail above f belong. Every vertex therefore reaches the same terminal semigroup. Reverse any of these paths to connect any two vertices. QED.

## 2. A finite cover interpolation lemma

Let E be a finite nonempty set and let F be a finite family of subsets covering E. Denote by c(F) the minimum cardinality of a subfamily covering E. Suppose a new subset B of E is added, and there is A∈F with |B minus A|≤1. Then

    c(F)−1 ≤ c(F∪{B}) ≤ c(F).

Indeed a smallest cover from the enlarged family either uses no new set, in which case there is no decrease, or uses B. Replace B by A (if A is already in the cover, simply delete B). The resulting old subfamily has size at most the new minimum, and every element it fails to cover lies in B minus A. At most one element is lost; since the old family covers E, one old set repairs the loss. This proves the inequality. If B⊆A the same argument shows no decrease.

This lemma uses minimum covers rather than trying to preserve private witnesses during an exchange of two arbitrary irredundant covers. Every minimum cover in its own finite family is irredundant, even if it is not globally minimum among all possible sets.

## 3. Proof of the theorem

Fix a proper S and irredundant decompositions of lengths p≤q. Set E=G(S), the entire finite gap set, not just special gaps. Every irreducible oversemigroup T of S gives a subset G(T)⊆E. A finite collection of these semigroups has intersection S exactly when its gap sets cover E, by taking complements. Irredundancy is exactly irredundancy of that cover.

Start with the finite family F consisting of the q gap sets in the length-q decomposition. It covers E and is irredundant, so c(F)=q.

We show how to introduce into F the gap set of any desired irreducible oversemigroup T of S, one set at a time, with each step satisfying the finite cover interpolation lemma.

Let f be the Frobenius number of T; f belongs to E. Since the original q gap sets cover E, some original factor I omits f. Choose an inclusion-maximal numerical semigroup U containing I and avoiding f. This is possible by finiteness of the oversemigroups of I. As in Section 1, U has Frobenius number f and is globally irreducible. It also contains S, and G(U)⊆G(I), where G(I) already belongs to F. Thus G(U) can be introduced with no decrease of the current minimum cover size.

By Lemma 1 there is a finite path of irreducible oversemigroups of S, all with Frobenius number f, from U to T, changing a single complementary pair at each step. Introduce their gap sets along this path. Each new gap set has at most one element not in its immediate predecessor, which is already in F. The cover lemma shows that the minimum cover size changes downward by at most one at each step. Omit repeated sets if necessary; this does not change anything.

Repeat for each of the p factors in the length-p decomposition. At the end F contains all p gap sets of that decomposition, so its minimum cover size is at most p. Along the finite sequence of enlarged families, the minimum began at q, ended at a value ≤p, and never fell by more than one at a step. Thus for each r with p≤r≤q, some intermediate family has minimum cover size exactly r. Choose a minimum subfamily there. It is an irredundant cover of E by gap sets of globally irreducible numerical oversemigroups of S, hence gives the required length-r decomposition.

This proves Conjecture 1.1 in all multiplicities. Existence of at least one decomposition also follows directly by choosing a maximal oversemigroup avoiding each f∈E and minimizing the resulting cover. The set of possible lengths is finite, since each factor of an irredundant cover requires a distinct private element of the finite E. Therefore the interval is finite. QED.

## 4. Relation to prior results and the even-multiplicity descent

The exact problem was asked by García-Sánchez in *Factorizations into irreducible numerical semigroups*, arXiv:2410.13729v1 (2024), §3, and restated as Conjecture 1.1 by García-Sánchez–O'Neill, arXiv:2602.00404v1 (30 Jan 2026; printed date 3 Feb 2026), p. 2. Their Theorems 3.3 and 3.5 treat low multiplicity, and Theorem 4.3 gives large intervals for ordinary semigroups. The present argument uses the classical reflection characterization and fixed-Frobenius swapping, but the new mechanism is interpolation of the *minimum cover number in an expanding catalogue*, which avoids the difficulty of keeping each arbitrary replacement essential. It does not impose a fixed multiplicity on factors.

TruReTuring's public result for Conjecture 3.9 (release 2026-12-01) proves even-multiplicity one-step descent via a different residue-pair tree argument; its dossier explicitly distinguishes that partial result from the full interval conjecture. The present theorem also implies the descent result once one knows that minimum length is at most m/2 for even m: partition special gaps by residue modulo m/2 (at most two per block), and for a pair x<y let d=y−x. Since 2d∈S, S∪(d+S) is additive and avoids y, and a maximal extension avoiding y also omits x. Singletons are immediate. Covering all special gaps suffices (the largest new element of any strict numerical oversemigroup of S is special), so one obtains a cover with at most m/2 factors, and interval interpolation gives the descent. This is not a second claimed novel solution.

References:
- https://arxiv.org/abs/2410.13729v1 (original question, 2024).
- https://arxiv.org/abs/2602.00404v1 (Conjecture 1.1, p. 2; 2026). Primary extracted text inspected; page screenshot retrieval failed.
- https://www.trureturing.org/research/garcia-sanchez-oneill-2026-even-multiplicity-descent/ (prior partial result, Dec 2026).
- Rosales and García-Sánchez, *Numerical Semigroups*, Springer 2009, Chapter 4 (classical irreducible decomposition and cover framework).

A scoped search on 2026-12-12 located no earlier proof of the complete interval statement; the TruReTuring result explicitly leaves the general interval question open. No matching dossier/record was found in the repository's current tree names. This is still only an author-level candidate, pending independent reconstruction and wider literature/priority review. No verified solution increment.
