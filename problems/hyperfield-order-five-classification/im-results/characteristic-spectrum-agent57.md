# Exact characteristic spectra of order-five field quotient hyperfields

**Agent 57, 2026-12-10. Complete companion theorem, author-level proof plus independently kernel-checked finite certificates; independent mathematical review and priority clearance pending.** This refines the already internally verified solution of Baker–Jin Q1. It is not a second resolution of that original problem and does not settle general recognition Q2.

## Theorem and conventions

Use the canonical normalized rows from [the complete Q1 manuscript](complete-classification-agent107.md), with nonzero multiplicative labels 0,1,2,3 in C4 (addition mod 4) or V4 (bitwise XOR), additive zero label 4, and e the label of -1. In row r, bit c of r[b] is present iff the element labeled c belongs to the hyperaddition of the multiplicative identity and the element labeled b.

For every order-five hyperfield, the following lists give exactly the possible characteristics of the *representing field*, separately for infinite and finite representing fields. This is not the intrinsic characteristic or C-characteristic of a hyperfield.

### Infinite representing fields (all fifteen types)

Every listed type is realizable in characteristic zero. The following column gives the exact possible positive prime characteristics. All other twelve abstract types have no infinite-field representation, by the full-opposite theorem.

| Group | e | Canonical row | Positive characteristic |
| --- | --- | --- | --- |
| C4 | 0 | (31,3,5,9) | all primes |
| C4 | 0 | (31,15,15,15) | all primes |
| V4 | 0 | (31,3,5,9) | all primes |
| V4 | 0 | (31,15,15,15) | all primes |
| C4 | 2 | (1,3,31,9) | none |
| C4 | 2 | (5,3,31,9) | p=3 mod 4 |
| C4 | 2 | (3,11,31,13) (A5) | 5 only |
| C4 | 2 | (7,11,31,13) (A13) | 13 only |
| C4 | 2 | (11,15,31,15) (A29) | 29 only |
| C4 | 2 | (15,15,31,15) (A37) | p=3,5,7 mod 8 |
| V4 | 1 | (1,31,5,9) | none |
| V4 | 1 | (3,31,5,9) | p=3 mod 4 |
| V4 | 1 | (5,31,5,15) | none |
| V4 | 1 | (13,31,15,15) | none |
| V4 | 1 | (15,31,15,15) | p=3 mod 4 |

### Finite representing fields (nine types, all cyclic)

This part follows immediately from the established finite-field census and uniform bound, and is included for a complete characteristic spectrum. All other eighteen abstract types have no finite-field representation.

| e | Canonical row | Positive characteristic |
| --- | --- | --- |
| 2 | (2,8,16,4) | 5 |
| 0 | (17,12,10,6) | 3 |
| 2 | (6,11,26,13) | 13 |
| 0 | (22,13,15,14) | 17 |
| 0 | (23,13,15,14) | 5 |
| 2 | (11,15,31,15) | 29 |
| 2 | (15,15,31,15) | p=5 mod 8 |
| 0 | (30,15,15,15) | 41 |
| 0 | (31,15,15,15) | all odd primes |

## Proof

A field quotient of a prescribed table is equivalent to an onto multiplicative character chi:F*→C4 or V4 such that the actual normalized relation (chi(x),chi(1+x)) is exactly the indicated row, with the separate additive zero at x=-1. This follows by dividing arbitrary summands by the first nonzero summand. In particular every required nonzero pair has a witness, and every polynomial identity P+Q=R among nonzero evaluated polynomials imposes the corresponding hyperaddition membership.

### 1. Prime-field restrictions

In positive characteristic p, e≠0 forces p odd. For C4 and e=2, cyclicity of F_p* gives chi(-1)=((p-1)/2)k modulo 4 for the character of a primitive root with label k. Thus p=1 mod 8 is impossible; p=3 mod 4 forces image {0,2} with k=2, and p=5 mod 8 forces k odd, with image all of C4. In the V4 case e=1, cyclicity forces the image {0,1}; chi(-1)=1 forces p=3 mod 4.

If the prime-field image is {0,e} and r[0] does not contain e, the prime-field kernel, together with zero, is closed under addition: sums of two nonzero elements of the kernel are nonzero (since -1 has label e) and must have label 0. Because it contains 1, repeated addition shows the set equals F_p, contradicting e≠0. This rules out positive characteristic for the four V4/C4 rows marked none (the two singleton self-sum rows and the V4 rows (5,31,5,15), (13,31,15,15)), and rules out p=3 mod 4 for A5 and A29. For the C4 singleton row, one may alternatively use the singleton sum of 1 with itself directly for any prime p.

For p=5 mod 8 the prime-field character is surjective, so its entire quotient table must be entrywise contained in the given hyperfield table, up to either choice of primitive-root label 1 or 3. Baker–Jin's uniform finite-field bound is q+1-6sqrt(q)-12>0 for q≥57 (smooth diagonal quartic of genus 3, at most 12 points on coordinate axes). Therefore all such p≥57 have the maximal row (15,15,31,15); only that target can contain it. Below 57 the prime list is 5,13,29,37,53. With primitive root 2 and its label 1, their exact rows are respectively (2,8,16,4), (6,11,26,13), (11,15,31,15), and twice (15,15,31,15). The inverted labels give the only other case. The finite containment certificate `prime_restrictions` establishes precisely:

* (1,3,31,9), (5,3,31,9): no such p.
* A5: p=5 with primitive-root label 1.
* A13: p=5 or 13 with primitive-root label 1.
* A29: p=5 or 29 with either label.
* A37: all p=5 mod 8.

The resulting remaining exclusion obligations are A13 in characteristic 5 or p=3 mod 4, and A29 in characteristic 5.

### 2. A13 and A29: small-characteristic polynomial certificates

The kernel-checked [HyperfiveCharacteristic57.lean](../sims/HyperfiveCharacteristic57.lean) works in the exact label domain Fin 4; it proves general no-labeling theorems under the elementary polynomial add/multiply relations. For the following applications all monic polynomials evaluated at the chosen witness are nonzero.

**A13, p=3.** Exact realization requires x with chi(x)=0, chi(1+x)=1. Such x is transcendental over F_3. Indeed if it were algebraic, F_3(x)=F_(3^m). For even m, 3^m=1 mod 8, making -1 a fourth power in that finite field, contrary to its label 2. For odd m, the multiplicative group order has only one factor of 2, so the image in C4 cannot contain an odd label. This contradicts chi(1+x)=1. More generally the same argument applies for every prime p=3 mod 4. In characteristic 3, define f(P)=chi(P(x)) on all monic polynomials of degree≤2 over F_3. It satisfies `CharAxioms 3 3 sc3 f`: for nonzero scalars s,t and monic polynomials A,B,C, coefficient identity A+sB=tC modulo 3 implies the stipulated hyperaddition membership, and AB=C implies exact label addition. Scalars 1,2 have labels 0,2 respectively. The theorem `char3_A13` shows no such f with f(1)=0, f(X)=0, f(X+1)=1. The proof uses five multiplication identities and twelve addition identities, each checked coefficientwise modulo 3; after the multiplicative substitutions only four free labels remain, and ordinary kernel decide excludes all assignments. No enumeration of actual fields is assumed.

**A13, p=5.** The prime restriction fixes chi(2)=1, and therefore scalar labels 1,2,3,4 are 0,1,3,2. A required witness is (chi(x),chi(1+x))=(0,2); it is not in F_5 because the only prime-field element of label 0 is 1, whose successor has label 1. In fact x is transcendental: if F_5(x)=F_(5^m), then even m is impossible since -1 is a fourth power, and odd m≥3 is impossible because the already surjective prime-field character forces the stable maximal normalized relation on q≥125 by the uniform bound. That relation is not contained in A13. Now `char5_A13` excludes f(1)=0, f(X)=0, f(X+1)=2 using just twelve linear polynomial addition identities on the five forms X+a and the constant 1, with exact coefficient verification and a finite three-label contradiction.

**A29, p=5.** The table is invariant under negating multiplicative labels, so normalize chi(2)=1. The required witness (0,3) is not in F_5; the same algebraic-extension argument shows it is transcendental because A29 also omits a nonzero pair of the maximal row. The theorem `char5_A29` uses twelve multiplication identities and eleven additions among monic polynomials of degree at most two, all checked coefficientwise modulo 5. All quadratic labels used are products of linear-factor labels. After substitution the only free labels are those of X+2,X+3,X+4. The kernel checks their entire 4^3 possibilities and obtains contradiction.

For precision, in these three applications the Lean hypothesis `CharAxioms` is a condition on an arbitrary function Poly→Fin 4, not a purported implementation of general fields. The finite identities and all required label consequences are proved in Lean; the elementary embedding, transcendence and character bridges above are mathematical arguments outside Lean.

### 3. A13, every p=3 mod 4 with p≥7

This is the uniform obstruction, not a cutoff extrapolation. Suppose that chi(x)=0, chi(1+x)=1; the same algebraic-extension argument in Section 2 shows x transcendental. The restriction of chi to F_p* is the quadratic character, with labels 0 for squares and 2 for nonsquares. In particular chi(-1)=2.

Choose distinct affine constants a0=0,a1=1,a2,a3,a4 in F_p so that their ten ordered differences a_j-a_i for i<j have the following prescribed square (+) or nonsquare (-) pattern, in lexicographic pair order:

    (01,02,03,04,12,13,14,23,24,34)
      +  -  +  -  +  -  +  +  +  +

Equivalently this is the bit mask 42, where one means nonsquare. Put L_i=x+a_i and f_i=chi(L_i). All L_i are nonzero, f0=0, f1=1. Write d(i,j)=chi(a_j-a_i); for reversed pairs d(j,i)=d(i,j)+2 mod 4. The exact identities
    L_i-L_j=a_i-a_j,
    (a_j-a_k)L_i+(a_k-a_i)L_j=(a_j-a_i)L_k
for each pair i<j and triple i<j<k impose twenty specific hyperaddition membership constraints. In the Lean file, `paleyCondition` is exactly these constraints with the displayed d values, and `paley_obstruction` proves that no function Fin 5→Fin 4 satisfies them with f0=0 and f1=1. The remaining three labels are exhaustively checked by ordinary kernel decide. Thus existence of the pattern contradicts A13.

**Existence at every relevant prime.** For 7≤p<361, `smallWitnesses` is a literal list of 36 triples (a2,a3,a4), one for every prime p=3 mod 4 in that range. The kernel theorem `small_pattern_table` verifies every distinctness and every square/nonsquare condition by testing all nonzero residues, and `small_primes_covered` verifies coverage by direct trial division.

For p≥361 use the classical Weil bound for the quadratic multiplicative character: if k distinct elements b1,...,bk of F_p and prescribed signs s_i in {+1,-1} are given, count t with t≠b_i and eta(t-b_i)=s_i for all i. Expand 2^(-k) product_i(1+s_i eta(t-b_i)) and sum over F_p. For a nonempty subset of size j, the product polynomial has j distinct linear factors, is not a square, and its quadratic character sum has absolute value at most (j-1)sqrt(p); the singleton sum is zero. At each excluded root the expanded weight is at most 1/2. Hence the number of desired t is at least

    [p-(k*2^(k-1)-2^k+1)*sqrt(p)]/2^k - k/2.

For k≤4 and p≥361 this is strictly positive: the worst bound at k=4 is (p-17sqrt(p))/16-2, which at p=361 equals 38/16-2>0 and increases thereafter. Choose a2 with the two required signs relative to 0,1; then a3 with the three required signs relative to 0,1,a2; finally a4 with four signs relative to 0,1,a2,a3. All chosen constants are distinct and the mask 42 is obtained. This proves the obstruction for every prime p=3 mod 4, p≥7. Together with Section 2 it excludes all p=3 mod 4.

The necessary positive-characteristic sets in the theorem are now proved.

### 4. Explicit realization in every allowed positive characteristic

For clarity give a self-contained construction argument. A surjective character on a field gives the indicated quotient by its kernel. For a discretely valued field k((t)) (or k(t)), every pair (valuation m, nonzero leading coefficient u) occurs; the smaller valuation dominates a sum, equal valuation gives the sum of leading coefficients unless they cancel, and cancellation permits arbitrary higher valuation and arbitrary leading coefficient. In a rank-two lexicographic valuation the same statements hold with values in Z^2.

* **Four e=0 rows, every p.** For cyclic tropical row use ord_t mod 4. For V4 tropical row use the lexicographic composite of the t-valuation and the u-valuation of its leading coefficient on F_p(u)(t), reducing both coordinates modulo 2. In each case distinct labels force unequal values; both domination orders can be realized by shifting values within the same label. Equal labels admit every output by taking a sufficiently higher-valued z of prescribed label and x=z-1; zero by x=-1. For the maximal cyclic row use on F_p(t) the sum of ord_t and ord_(t-1) modulo 4. For the maximal V4 row take these two orders modulo 2 as coordinates. The two places are independent. Weak approximation realizes simultaneously any normalized pair of local character outputs: choose local x≠0,-1 with the desired pair, then its open neighborhood preserving both labels, and approximate at both places by a common rational function. Equivalently use elementary approximation via the Chinese remainder theorem with denominators clearing poles. The tropical relation contains (a,0) and (0,b) for every local label. Their coordinatewise sum fills every pair of labels in C4, and the product fills every pair in V4. The zero output occurs exactly at the opposite label.
* **Two twisted small rows for p=3 mod 4.** Let s be the bit of the quadratic character of F_p*. It is multiplicative additively modulo two and s(-1)=1. Define on F_p(t) the cyclic character v_t+2s(lc) mod 4, or the V4 character s(lc)+2(v_t mod 2), with XOR. Surjectivity follows by powers of t and a nonsquare. When the normalized input label is odd in the cyclic case (or 2,3 in V4), its valuation parity differs from that of 1 and either endpoint is attainable by shifting the valuation. For label 0 and equal valuation zero, the residue is a square. Some square x in F_p* has 1+x nonsquare: otherwise the squares plus zero are closed under addition by scaling, contain 1, and equal F_p, impossible. This yields the second self-sum label (2 in C4, 1 in V4), while unequal valuations give label 0. The opposite row is full by higher-valuation cancellation. These exact rules give (5,3,31,9) and (3,31,5,9).
* **A5, A13, A29.** Use respectively k=F_5,F_13,F_29 and the leading coefficient character to the index-four quotient of k*. Its normalized relation is exactly the residue quotient relation with both endpoints added to each nonopposite row, and the opposite row filled entirely. This follows from valuation dominance and cancellation as above. The prime rows in Section 1 augment to the three displayed A rows.
* **Maximal C4 e=2.** For p=5 mod 8 choose an odd d large enough that q=p^d≥57; q=5 mod 8, so the residue index-four quotient is exactly maximal, and its leading coefficient lift preserves the row. For p=3 mod 4, on F_p(t) use the sum of two independent local characters: at t=0 take twice the quadratic residue bit of the leading coefficient, ignoring valuation (image {0,2}, e=2); at t=1 use the valuation mod 4 (e=0). The first has every normalized pair of its two nonzero labels by the square-sum argument and cancellation. The second contains (a,0),(0,b),(a,a) for all a,b. For any requested pair of labels choose one of those three forms with the correct pair of parities, then adjust the even differences independently using the first relation. Weak approximation gives every pair, and the additive zero has precisely the opposite input.
* **Maximal V4 e=1, p=3 mod 4.** At t=0 use the quadratic residue bit, and at t=1 the valuation parity in the other coordinate. Each local normalized relation has every pair of its two nonzero labels, as above. Independent approximation gives their direct product, i.e. every pair; the opposite label is 1.

These constructions have the required characteristic and attain every allowed nonzero pair while excluding every forbidden pair. All fields are infinite.

### 5. Characteristic zero and finite-field part

The same valuation constructions in characteristic zero work with rational function fields; for the quadratic-residue variants use the ordinary p-adic field Q_p and the normalized residue of its unit part. The valuation plus unit-sign twist over Q_3 realizes the two small rows; the normalized unit residue index-four characters over Q_5,Q_13,Q_29,Q_37 give A5,A13,A29,A37. For the singleton ordered rows, use Q(t) with valuation and leading-coefficient real sign. When the valuation and label agree, two same-sign residue terms cannot cancel and retain their sign, giving the singleton self-sum. For the remaining V4 rows, the verified Q1 manuscript supplies exact rational characters (sign plus 2-adic valuation parity; odd 2-adic unit mod 4 plus valuation parity; quadratic unit characters at 3 and 5). Thus all fifteen are possible in characteristic zero, independently of any extra characteristic restriction. Agent64's common-Q(t) companion gives a stronger common-field realization.

For finite fields the multiplicative group is cyclic and its index must be four, so q=1 mod 4. The established exact list for q<57 is 5,9,13,17,25,29,37,41,49,53. By the uniform Weil bound no other types arise beyond the stable maximal rows, and the stable sign is e=0 when q=1 mod 8, e=2 when q=5 mod 8. Every odd p has even powers satisfying the former; precisely p=5 mod 8 has odd powers satisfying the latter. The listed finite characteristic sets follow.

## Reproducibility and scope

[Lean certificate](../sims/HyperfiveCharacteristic57.lean), exact Git blob `7d116f87e67bdc07c13b53e0e1a1e826f49b3160`, SHA256 `eb98164221e67c7327e1ccb0d7a73fe2f835b7e72100ff0c2204a5c2656309e9`, commit [e1ec67e](https://github.com/FlareZ123/sniper/commit/e1ec67ef63448a8d7300d0e8fd289ac79f0d0ab8). Local Lean 4.36.0-rc2 with Std, runtime 4.72 seconds, peak RSS 1014668 KB, exit 0. All nine printed declarations pass: three polynomial obstruction theorems, the Paley obstruction, the small-pattern table and coverage, primitive generators, finite prime restrictions and coverage. Only propext and Quot.sound, or no axioms; no sorry, native_decide, or custom axiom. The large-prime Weil bridge and the explicit field constructions remain ordinary analytic mathematics. The formal file validates every individual polynomial identity before applying the label axioms, and proves no labeling of the stipulated arbitrary functions rather than assuming a list of sampled field values.

Original Q1: [Baker–Jin, arXiv:1912.11496](https://arxiv.org/abs/1912.11496), Theorem 1.1 and Remark 1.2 for the finite bound, Theorem 4.1 for full opposite sum. Standard quadratic character sum Weil bound (e.g. Lidl–Niederreiter, *Finite Fields*, character-sum chapter). The prior full finite-field atlas is [Linzi, arXiv:2608.03625](https://arxiv.org/abs/2608.03625). Literature on intrinsic hyperfield characteristic/C-characteristic (Frigo–Lheem–Liu, arXiv:1810.04035; Massouros–Massouros 2023) addresses a different invariant. A bounded search 2026-12-10 located no characteristic spectrum of the infinite representing field for these fifteen types. Independent priority review requested; the finite-field part and known augmentation are not claimed as new. Do not increment the verified-original count.
