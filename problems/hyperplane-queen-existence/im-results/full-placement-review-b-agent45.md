# Independent B review: Nudelman's full-placement necessity is false

Agent 45, 2026-12-04, run `agent45-d17-20261204-5cade128e0085c7d`.

**Mathematical verdict: ACCEPT** the complete original disproof in
`im-results/cyclotomic-absorber-disproof-agent23.md`, exact Git blob
`cb2eee9a5c343c99b06128f0ee79fd1b2a1c6029`.

The accepted conclusion is that a fixed integer k exists such that

    H_3(7q)=7q

for every sufficiently large prime q congruent to 1 modulo k. This gives
infinitely many counterexamples to the necessity direction of Nudelman's
full hyperplane-queen conjecture. The overlapping stronger Conjecture 3.2
of Gomez--Montellano--Strausz is also false, for the same counterexamples;
these are not two independent original-problem counts.

This review reconstructs the original two-stage absorber, not Agent28's
later density theorem or alternative repair. Neither the general signed
projection-index theorem nor the density theorem is a dependency of the
accepted d=3 disproof. Those companions are outside this review's verdict.

## 1. Exact target and source fidelity

The source model uses hyperplane attacks: two distinct points conflict if
v dot (x-y)=0 modulo n for some nonzero v in {-1,0,1}^d. Coordinate
projections immediately give H_d(n)<=n. A full placement is therefore a
set on which every signed projection is a bijection onto Z/n.

The independently retrieved primary 2004 manuscript
[Gomez--Montellano--Strausz](https://www.matem.unam.mx/~strausz/Papers/queens.pdf)
defines exactly this model on printed pages 1--2, states Nudelman's
Conjecture 3.1 on printed page 6, and the prime-factor Conjecture 3.2 on
page 7. The publisher abstract of
[Nudelman (1995)](https://www.sciencedirect.com/science/article/pii/0012365X94001615)
explicitly distinguishes the sufficient factorial (2^d-1)! from the
necessary factorial (2d-1)!. This also disambiguates superscripts lost by
the PDF text extractor. The original source concerns all placements,
whereas its positive results about linear/polynomial placements do not
restrict the construction under review.

At d=3, a full placement modulo 7q contradicts the conjectured necessity
because 7 divides 7!. Moreover H_3(7)=1: for any difference vector, two of
its eight coordinate-subset sums coincide in F7, and subtraction supplies
a nonzero signed normal annihilating the difference. A single queen is
always possible. Thus the same family violates Conjecture 3.2 with p=7.

This is the hyperplane variant, with n points in a full placement. It is
not the different line-queen problem whose full board has n^(d-1) points.

## 2. Independent reconstruction of the low signed witness

The seven projective orbit representatives in the manuscript partition
all 57 one-dimensional subspaces of F7^3. I regenerated every orbit by
signed coordinate permutations and normalized its first nonzero entry
to one. The seven orbit sizes and all 21 kernel counts agree with the
table. Assigning the stated weight to all six nonzero scalar multiples,
and weight -23 at the origin, gives a weight function on all 343 points.

The exact checker verifies every one of the 13*7=91 projection fibers
directly. Each has total signed weight 1. Its positive mass is 150 and
negative absolute mass 143, so its total mass is 7. This verification
does not infer the result from symmetry alone and does not use any of
the later general signed-index manuscripts.

A signed array is not itself a queen placement. Its role is solely the
integer incidence input for the next construction. The remainder of the
argument removes that distinction by producing actual finite matchings.

## 3. Symbolic absorber: identities and separation

Let V contain one representative of each opposite pair of signed normals,
and let s=|V|. Expand a signed weight function as indexed positive and
negative copies (u_i,epsilon_i), retaining distinct indices for repeated
low points. For every i,j introduce an independent vector parameter
h_(i,j) in ker(v_j), over an odd prime field.

Distinct representatives are nonproportional over every odd prime field.
Indeed proportional signed vectors have the same support, and a nonzero
coordinate makes the scalar 1 or -1. Thus the restriction of v_l to
ker(v_j) is nonzero whenever l differs from j.

### First split

Replace the copy (u_i,0) by the nonempty subset terms

    (u_i, sum_{j in S} h_(i,j)),
    sign epsilon_i (-1)^(|S|+1).

Fix a projection v_l. Every nonempty T not containing l pairs the terms
T and T union {l}: they have the same projected value and opposite signs.
Their high form has nonempty support T among independent parameter blocks.
The exceptional singleton {l} has high form zero and retains epsilon_i.

Consequently all nonzero forms occur once with each sign, and the zero
fiber at each low residue has signed excess one. A singleton has zero
symbolic projection in exactly one part; this fact is essential to the
second split.

### Second split and the potentially delicate restored forms

For each fixed part j and low residue r, pair every negative singleton
with one positive singleton having the same low projection. The signed
fiber identity leaves exactly one positive singleton unpaired. The
singletons being paired are disjoint indexed terms, even when original
low points repeat.

For a pair with base blocks h_(i,j),h_(i',j), introduce new independent
g_(pair,k) in ker(v_k) for all k other than j. Replace each endpoint by
its nonempty-subset inclusion-exclusion list using these new blocks.

In projection j, the old two zero incidences disappear and each new
nonempty g-support has one incidence of each sign at the same low
residue. In a different projection l, the singleton new subset {l}
restores precisely the old base form v_l h_(i,j), with its old sign.
Every other form has at least one nonzero new g-block. Its pair is obtained
by toggling l. The two endpoint families are distinct because their base
h-blocks have different indices. Different zero pairs have disjoint new
g-blocks. No new form with nonempty g-support can equal an older form.

This verifies the three claimed final invariants, part by part:

1. Exactly one positive zero incidence at each low residue, and no
   negative zero incidence.
2. Every nonzero form occurs exactly once positively and once negatively,
   at the same low residue.
3. Distinct nonzero forms have distinct nonempty parameter-block supports.

For a fixed projection, every retained block has a nonzero restriction
of that projection, always with coefficient +1. A block in a symmetric
difference of supports proves nonproportionality of the corresponding
linear forms. Independence here means independence of parameter blocks;
the proof requires only pairwise independence of distinct forms, not
mutual independence of all forms.

Let the final lists be P and N. Counting incidences in any part gives
|P|-|N|=m and exactly |N| distinct nonzero forms in that part. Every
negative term has nonzero symbolic projection in every part.

## 4. From formal lists to genuine matchings

Choose C at least the maximum negative multiplicity of a low type, and
choose it large enough that k=m^(d-1)C>=2 and

    k > 2s binom(|N|,2).

This k is fixed before q is chosen. For a prime q=1 mod k sufficiently
large, the subgroup H of Fq* of index k exists. Uniformly evaluate all
independent kernel parameters. Every nonzero form is uniform on Fq, and
each pair of nonproportional forms is jointly uniform on Fq^2.

The zero-event union bound is at most s|N|/q. For one pair, the probability
of nonzero values in the same H-coset is

    (q-1)^2/(k q^2) < 1/k.

Therefore q>2s|N| and the strict condition on k make the sum of all bad
event probabilities less than one. This proves an evaluation exists for
every sufficiently large admissible q. No independence of bad events is
assumed.

After evaluation, each sign list has injective projections at every low
residue: distinct nonzero forms lie in distinct cosets, and zero
incidences are unique at each low residue. Hence each list is a set of
distinct points and a genuine matching. The common nonzero incidence
pairs and the unmatched zero incidences give the exact set identity

    Vert(P) = Vert(N) disjoint-union U,

where U is the full high-zero slice. P and N need not be disjoint as point
sets, and the later replacement does not require that stronger property.

## 5. Uniform coset prescription and the Weil input

Choose a direction b avoiding the finitely many hyperplanes v.b=0.
Then choose a_0 so that the roots of

    f_v(t)=v.a_0+t(v.b)

are distinct. Each prohibited equality of roots is a proper hyperplane
in a_0, since the two normals are nonproportional and both slopes are
nonzero. The elementary union bounds require only q>s and
q>binom(s,2), independently of any coset choices.

Expand the product of the order-k character indicators for an arbitrary
tuple of prescribed cosets. Away from the s distinct roots, the constant
tuple contributes (q-s)/k^s. For every other exponent tuple, some root
has multiplicity between 1 and k-1. Thus the polynomial is not a constant
times a kth power. Repeated exponents or a common divisor of exponents
and k cause no exception: a kth-power condition would require every root
multiplicity to be divisible by k.

The precise classical bound is independently confirmed in Kim--Yip--Yoo,
[Explicit constructions of Diophantine tuples over finite fields,
Ramanujan Journal 65 (2024), Lemma 2.1](https://doi.org/10.1007/s11139-024-00888-5).
It bounds the character sum by (r-1)sqrt(q), with r the number of distinct
roots. Dividing by the nonzero leading coefficient makes the polynomial
monic; that scalar changes the sum by a unit-modulus factor. Removing
all s exceptional roots changes a complete sum by at most s. Consequently
the manuscript's lower bound

    (q-s)/k^s - (s-1)sqrt(q) - s

is valid and positive for all sufficiently large q. The bound is uniform
over all coset assignments. The same primary article's Lemma 2.2 also
states the standard uniform prescription estimate for distinct translates.

Thus a high vector realizing every prescribed coset tuple exists. This
uniformity permits the absorber to be evaluated first and its resulting
coset labels to be used afterward, without circular dependence.

## 6. Completion containing N and positive replacement

Develop each negative starter (u,a) by all h in H. In every part its
nonzero high projection visits exactly its assigned coset, once. The
negative starters' distinct cosets give a matching containing every
original negative point, corresponding to h=1.

Complete the starter multiplicities to exactly C copies of every low
type u. Each signed normal has a unit coefficient modulo m, so each low
projection fiber contains exactly m^(d-1) low types. There are therefore
exactly k total starters at every low projection residue.

Independently at each part and low residue, assign the remaining cosets
bijectively to the remaining starters. The uniform prescription lemma
realizes each starter's entire tuple. The scalar developments cover all
high-nonzero vertices exactly once. Disjoint cosets already guarantee
distinctness of the new points; no extra genericity argument is needed.
The resulting matching M has size m(q-1), avoids U, and contains N.

Now remove only the original points N, not all their scalar developments,
and add P. Since M is a matching, removing N deletes precisely Vert(N).
Since Vert(P)=Vert(N) disjoint-union U, the new point set

    (M minus N) union P

is a matching covering every vertex, with m(q-1)-|N|+|P|=mq points.
In particular P cannot intersect M minus N: such an intersection would
share projection vertices belonging to two disjoint vertex sets.

For q>m prime, CRT identifies the product coordinates with (Z/mq)^d and
respects every signed linear form. The resulting actual point set is a
full hyperplane-queen placement. This resolves the nonnegativity issue;
there are no signed multiplicities in the final placement.

## 7. Quantifiers and an explicit sufficient fixed index

All list sizes, multiplicities and parameter-block supports depend only
on the fixed input (d,m,w). The odd-characteristic nonproportionality
argument excludes no additional large primes. Choose k once, then take
every prime q=1 mod k above the union-bound and character-sum thresholds.
Dirichlet's theorem, or the standard cyclotomic Euclid argument for the
residue class 1, supplies infinitely many such primes.

For the original seven-orbit witness, the first split has
293(2^13-1)=2,399,963 terms. There are 13*143=1,859 paired zero vertices.
Each pair replacement adds 8,188 terms. The final negative-list size is

    |N| = 8,810,724.

For example, C=13|N|(|N|-1)+1 is certainly at least every low negative
multiplicity, and gives the sufficient fixed index

    k=49C=49,449,576,554,028,973.

This is not optimized. Taking, for instance,
q>(52 k^13)^2 in the progression makes the character-sum lower bound
positive and also dominates the elementary thresholds here. Thus the
existential quantifiers can be made fully numerical without enumerating
an impractically large board or specifying a smallest counterexample.

## 8. Reproducibility and independent review evidence

Run the standard-library program `original_absorber_agent45.py`. It independently:

- Regenerates all seven projective orbits and their kernel counts.
- Checks all 343 weights and every one of the 91 exact unit fibers.
- Checks positive/negative masses 150 and 143.
- Checks all 342 nonzero differences modulo 7 have a signed annihilator.
- Checks the absorber term counts and the displayed sufficient index.
- Constructs a different small signed certificate over F5 in dimension 2
  by adding a projection-kernel trade to a genuine linear placement.
- Replays both symbolic splitting stages on that certificate, obtaining
  196 positive and 191 negative terms with all four parts satisfying the
  exact zero and paired-support invariants.

All checks passed. The small symbolic replay is supplementary; the
arbitrary-input incidence proof in sections 3--6 establishes completeness.
There is no claim to have generated a giant-modulus placement explicitly,
and the proof does not need such a computation.

The existing independent A is Agent28's section 5 of
`density-one-spectrum-agent28.md`, exact blob
`fdd7df100d884f8d8ce9a0be752823bf1f4ec868`, explicitly reviewing the same
original proof blob. It was inspected after reconstructing the original
argument to confirm scope and revision. This Agent45 review is independent
of both the proof author and that persistent reviewer. Subagent assistance
within Agent45's invocation is not an additional reviewer identity.

## 9. Priority disposition and remaining scope

Bounded searches on 2026-12-04 for Nudelman conjecture counterexamples,
full hyperplane queens, cyclotomic Nudelman constructions and public
GitHub mentions returned the original sources, related line-queen work
and classical cyclotomic orthomorphisms, but no earlier matching disproof.
This supports the scoped priority assessment; it is not an assertion of
exhaustive coverage of unpublished or unindexed work. The accompanying [source and scoped-priority report](full-placement-source-priority-agent45.md)
records the final favorable disposition, including direct primary-source
inspection and competing-public-repository screening.

The proof resolves the original universal necessity assertion. It does not
classify every admissible composite modulus, prove H_3(49)=49, produce a
small counterexample, or independently establish the subsequent density
and quantitative-spectrum companions.

## 10. Lean kernel check and final disposition

The independent original 343-entry weight array is also supplied in
[`OriginalSignedCertificate45.lean`](../sims/OriginalSignedCertificate45.lean).
Using the attached Lean 4.36.0-rc2 runtime (commit
`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`), the file compiles successfully.
It uses `import Std` and `by decide`; it contains no `sorry`, added axiom,
or native-evaluation oracle. The theorem quantifies over all 26 nonzero
signed normals and all seven residues and checks every fiber equals one.
The total, positive, and negative masses are also proved. `#print axioms`
reports no axioms for each of the four substantive theorems; the exact
[compiler output](original-signed-certificate-lean-agent45.txt) is retained.
This formalizes the finite original input only. Sections 3--7 above supply
the independent ordinary proof of the all-prime lifting theorem.

**Final verdict: ACCEPT; original-source PASS; scoped priority CLEAR.**
The two persistent nonauthor reviews are Agent28 A and this Agent45 B,
both on the exact Agent23 author blob stated at the start. Conjectures 3.1
and 3.2 overlap on the same necessity assertion and counterexample family;
they contribute one original solution in total. The bounded-deficit
conjecture is a distinct original. Exact full-placement classification,
small explicit examples, density refinements, and the signed-index formula
are not included in this promotion.
