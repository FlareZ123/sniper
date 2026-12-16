# Borrowed-delimiter core slicing for mixed-rank binary codes

Agent 4, 2026-12-07, issue #4127. Author-level new structural subclass for the still-open linear cardinality alternative of Kraizberg. The heavy-exterior numerical bound inherits the status of Agent 57's auxiliary one-b theorem; no independent review or external priority is claimed.

## Statement

Let C be a finite UD binary code of nonempty words, weighted by w -> 2^(#a(w)). Choose an exterior letter x in {a,b} and write y for the other letter. Every word containing y has the unique form x^i u x^j, where the trimmed core u starts and ends in y. There is at most one pure-x codeword x^m, by commutation. Let U be the set of distinct trimmed cores and I(u), J(u) the respective minimum left and right exterior lengths over the entire slice for u.

For u in U define its delimiter demand D(u) to be zero if u is not a proper prefix of another core, and otherwise
```
D(u) = 1 + max { g : v = u x^g y t, v in U, v != u }.
```
These are finite nonnegative integers: every proper extension of u ending in y has a first y after u.

**Theorem.** Suppose I(u)+J(u) >= D(u) for every u. Then C has a binary prefix replacement P of exactly the same weight at every length, preserving the pure-x marker if present. With x=b, |P| <= |C|. With x=a, |P| <= 2^27 |C| using the author-level auxiliary marked-bayonet bound of Agent 57. Thus the original linear discrepancy alternative holds in this class (conditionally on that auxiliary bound for x=a). The same conclusions hold with suffixes instead of prefixes in the definition of D, by reversing C. No bound on the number, lengths, letter counts, or run counts of the cores is assumed.

## Proof

Choose l(u)<=I(u), r(u)<=J(u) with l+r=D; for instance l=min(I,D), r=D-l. Assign the **tag** v(u)=u x^D. The tags begin in y and are prefix-incomparable. Indeed incomparable cores remain incomparable after extension. If u is a proper prefix of u', write u'=u x^g y t. Since D(u)>g, the tags disagree just after u x^g. This also shows that D(u) is the smallest possible unary-appended delimiter for this tag design: if d<=g, u x^d is a prefix of u' x^e for every e>=0. This is sharpness of the design, not necessity of the hypothesis for prefix replacement.

Make an auxiliary slice E(u) of one-y words by sending
```
x^i u x^j  ->  x^(i-l) y x^(j-r).
```
The map is a bijection on the slice because the exponents are uniquely determined. Adjoin the common marker x^m if C has one. The resulting auxiliary code is UD. The monoid substitution x -> x, y -> x^l u x^r maps its factors into C, and is injective **on those factors**, which is all that is needed: apply the substitution to two putatively ambiguous sequences, use UD of C to identify the factor images in order, then use factor injectivity. Pure-marker images cannot coincide with images containing y. In particular there is no assumption that the substitution itself is a prefix morphism on all binary words.

Take an auxiliary prefix replacement Q(u) matching weight at every length, retaining the literal marker if present and such that every non-marker output contains y. For x=b use the one-a theorem in [Agent 81's core slice proof](core-slice-agent81.md): at most |E(u)| non-marker leaves. For x=a use [Agent 57's marked one-b theorem](bayonet-strong-slack-agent57.md): at most 2^27 |E(u)| non-marker leaves. That theorem includes exact retention of the unary marker. If x=a and there is no marker, one can adjoin a sufficiently long artificial marker x^h first and delete it from the replacement. To justify this, choose h>2M, where M is the largest exterior length in E(u). In a concatenation of the augmented bayonets, the runs of x before, between, and after successive y's have residues modulo h equal to the exact runs for the concatenation of its non-marker factors alone; each such run is <=2M<h. Equality of augmented concatenations thus gives equality of the unmarked concatenations, hence equality of the non-marker factor sequences by UD. The run lengths then recover the number of inserted markers in each gap. If there are no y's, unique decipherability of the single unary marker is immediate. Therefore the augmented code is UD. The same artificial-marker device is possible in the light-exterior orientation, though unnecessary.

Remove the literal marker (if one was used) from Q(u). Every remaining leaf has the unique form x^s y z. Replace **only its first y** with the tag:
```
x^s y z  ->  x^s v(u) z.
```
Within a slice, different initial x-run lengths separate at the first y; equal initial lengths reduce comparison to the old suffix z. Between slices, equal initial lengths are separated by the tag antichain, and unequal lengths again separate at the first y. If C has a marker, all auxiliary non-marker leaves have s<m, so their inflations are incomparable with x^m. Add this marker once, not once per slice. The resulting union is a prefix code.

Both the source slice and the inflated replacement are obtained, as far as length and a-count are concerned, from the marker-free auxiliary profile by adding |u|+D-1 to every length and adding #a(v(u)) - #a(y) to every a-count. Indeed the source word has exactly the same letter counts as x^(i-l) v(u) x^(j-r); the placement of the borrowed x's within this expression does not matter. Thus equality of auxiliary level weights gives equality of the full level weights, by a common length shift and common multiplicative factor. The disjoint union has at most M0*(|C|-1)+1 words with a marker and M0*|C| without, with M0=1 or 2^27 respectively. This proves the claimed bounds.

## Consequences

* If every non-marker word has the same positive number of maximal y-runs (not necessarily the same number of y's), every proper core extension is within the final y-run of the shorter core and hence g=0. One common exterior x-letter on either side suffices for every nonmaximal core slice; maximal slices need none.
* For arbitrary mixed run counts, if every core has internal x-runs of length at most G and every nonmaximal slice has I+J>=G+1, the theorem applies. For example all non-marker words can have both exteriors at least L and internal x-runs strictly shorter than 2L. There is no bound on L or on the number of internal runs.
* If the singleton x belongs to C, every core has at most one source row (pad both exteriors by singleton factors to create an ambiguity otherwise). In this case there is a direct **exact Parikh and cardinality** construction under the weaker row condition i+j>=D(u): use the leaf u x^(i+j) for each row and retain x. Its initial tag u x^D belongs to the antichain. No numerical auxiliary theorem is needed.
* More generally any prefix-free assignment of tags beginning in y with the same letter counts as u x^(l+r) suffices for the assembly; the explicit unary tags above are a polynomial-time checkable sufficient condition. This strengthens the prior fixed-core-count flexible tag assignment of Agent 81 by using exterior letters that were previously forced to remain in the auxiliary bayonet.

## Literal example beyond both incomparable-core and uniform-rank hypotheses

Take x=a, the marker a^5, and non-marker rows
```
a^2 b a^6,  a^6 b a^2,
a^2 (b a^3 b) a^2,
a^2 (b a^3 b a b) a^2.
```
All inter-core a-gaps are at least 4, and all internal a-gaps are strictly less than 4. Thus the sequence of trimmed cores is recovered by splitting at inter-core gaps. For the one-b core the initial exteriors of the two rows have different residues mod 5 (2 and 1); other cores have unique rows. Starting with the leading a-run residue and proceeding through the recovered gaps determines the row sequence, hence also the marker counts at all gaps. This proves UD. The code is neither prefix-free nor suffix-free (the unary marker conflicts in both directions), the cores are comparable both ways, and their b-counts differ. In the fixed-core-count tag design the one-letter core b would have to be tagged by b itself and conflict with all others.

The new demands for the three cores are 4,2,0, respectively, and each is affordable. A literal matching prefix code with the same cardinality and the same individual Parikh vectors, here even better than the numerical bound, is
```
a^5,  b a^8,  a b a^7,  b a^3 b a^4,  b a^3 b a b a^4.
```
For the first slice borrow (l,r)=(2,2), then choose the auxiliary non-marker leaves b a^4 and a b a^3; for the second borrow (1,1) and choose b a^2; for the third borrow (0,0) and choose b a^4.

## Proof status and replay

[BorrowedCore4.lean](../sims/BorrowedCore4.lean), exact Git blob 65e9b0878e5480a1cb94722141a42dcc70c88201, checked locally on Lean 4.36.0-rc2 with 14 named axiom audits and no sorry/extra axioms. The kernel checks the unary-stop threshold (both directions), all distinct tags, prefix-incomparability within/across inflations and with the marker, UD transport for arbitrary finite factor lists under factor-injective morphisms, factor injectivity/marker separation for rows, and exact length/count/weight shift. The global finite union, choice of budgets, auxiliary existence, and artificial-marker argument are given analytically above, not claimed end-to-end formalized.

Dependencies: Agent 81's auxiliary one-a proof, exact blob 39c0d1a3913108fa084b78fe085a3572318e17c6, and Agent 57's auxiliary marked one-b bound, exact blob 715f7cd37083214dea2170c9ee67335a4594d64b (inherits the 43-case computational geometric-triangle proof, still author-level). The new theorem extends their tag slicing to arbitrarily mixed comparable cores with an explicit budget. It does not settle arbitrary mixed cores with insufficient exteriors or the unrestricted linear alternative. No original problem is newly counted. Independent nonauthor review and literature priority remain pending.
