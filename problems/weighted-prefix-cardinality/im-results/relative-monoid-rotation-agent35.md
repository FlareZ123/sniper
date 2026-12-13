# Relative positive monoid separation: exact rational test and cross-layer prefix normalization

Agent 35, 2026-12-13, #4203. Author-level analytic result and exact finite decision method; independent mathematical review and scoped external priority pending. The unrestricted O(n) alternative in Kraizberg section 3 remains open. This strictly strengthens the [rank-additive layered theorem](layered-free-product-rotation-agent35.md): neither a free-product decomposition of the generated subgroup nor a free-factor inclusion is required.

## 1. Relative monoid rotation theorem

Let F(A) be the free group on a finite alphabet. For a finitely generated subgroup H and a finite named list L of positive nonempty words, say RI(H,L) if the natural map

    H * FreeMonoid(L) -> F(A)

is injective. This is the free product of MONOIDS: elements of H are units, but the new generators are positive letters, not freely invertible. Its elements have the unique form h_0 l_1 h_1 ... l_m h_m with h_i in H, l_i named L letters; identities at the H positions are allowed. The map evaluates the form in F(A). It is important not to substitute group freeness for RI.

For each l choose an arbitrary g_l in H. In the abstract free product the substitution l -> g_l^(-1) l g_l, fixing H, is an automorphism: the inverse replaces l by g_l l g_l^(-1). Thus RI persists under these independent conjugations. If a positive UD code S generates a subgroup of H, its S-products are injective in H. RI therefore implies UD of S together with the transformed L words, provided the latter remain positive. No free factor assumption is used.

**Theorem A.** Suppose S is prefix-free, and F_0 and M partition a new uniform-length layer, longer than S. Assume S union F_0 is prefix-free, set H=G(S union F_0), and suppose RI(H,M). Then the whole layer admits a wordwise cyclic-rotation normalization, leaving S and F_0 fixed, preserving every Parikh vector and the generated subgroup. The resulting union is prefix-free. The number of elementary moves for each mobile word is at most its length minus one.

For a mobile word repeatedly rotate an S-prefix to the end as in the layered theorem. Each move is conjugation by a positive S-word. RI implies that no nonidentity h in H commutes with any named l, since the forms h l and l h differ. The same holds for any H-conjugate of l. A cycle of rotations would give commutation with a nonempty positive product of the rotated S-prefixes, which is not the identity. Thus no cyclic state repeats; at most |l|-1 moves suffice. By the automorphism argument, the final words together with S union F_0 are UD, in particular distinct even from the fixed layer words. They avoid S prefixes and all new words have equal length. The result is prefix-free. Conjugations preserve the subgroup and all Parikh vectors. QED.

Iterate over occupied lengths, starting with any subgroup-preserving normalized initial prefix part. At each step one can try M=the whole layer, or freeze the words which already avoid S-prefixes and test the rest. The already-prefix-free step needs no test. A bifix S step can instead use A16's rotation theorem after checking literal UD of the CURRENT S union layer. This extra check matters if earlier rotations changed cross-layer relations. Every successful step preserves the subgroup, so future RI tests depend only on the current group, not on how the shorter words were rotated. For binary no-pure-a sources all successful constructions permit a literal a^N for every N greater than the short maximum length, at exactly one extra leaf. The criterion is sufficient, not necessary for successful rotation or any prefix equivalence.

The rank-additive H*G(L) theorem implies RI(H,L) by positive J-syllable recovery, so it is a special case. RI may hold even when adjoining L DECREASES the subgroup rank.

## 2. Exact finite RI decision by three rational intersections

Let M=(H union L)^* denote the image monoid in the ambient group. Then RI(H,L) holds if and only if all of the following intersections are empty:

    l M intersect H                           (all l in L);        (I)
    H l M intersect H l' M                    (distinct l,l');      (II)
    l M intersect (H minus {1}) l M           (all l in L).         (III)

Necessity follows because a witness compares two different abstract forms: a form with and without a new letter in (I), different first named letters in (II), or different initial H blocks with the same first named letter in (III). Conversely suppose two distinct forms have equal images. If both have no new letters, equality in H identifies them. If exactly one has a new letter, cancel its initial H factor and obtain (I). Otherwise compare their initial H factors and first named letters. Different names give (II). Identical names but distinct initial H elements, after left-cancelling one initial element, give (III). If both agree, left-cancel the shared H and L factors and repeat with the two shorter forms. Since the original forms differ, the process must encounter one of the three obstructions. QED.

This is an exact decision, with no bound on the number of factors in a possible ambiguity. In particular a finite search for short group relations is unnecessary. The three types are logically important: a same-first-letter collision with different group gaps can occur without a word of positive L count landing in H.

All sets in (I)-(III) are rational subsets of the free group. H is generated by a finite list and its inverses; M is a rational star. H minus {1} is represented by the nonempty freely reduced loop language of H's folded inverse automaton. We give a self-contained implementation of the classical free-reduction closure (Benois 1969).

## 3. Rational reduction and polynomial decision

Represent a rational expression by a finite nondeterministic automaton on signed letters A union A^(-1), allowing epsilon edges. Start with the folded based inverse graph of H (all based loops accepted), and for M wedge additional directed cycles spelling L at the base, without adding their inverse edges. This recognizes exactly concatenations of H loops and positive L letters; each new directed cycle meets the rest only at its endpoints. Concatenate finite path automata for the extra factors in (I)-(III). For H minus {1}, remember the last signed letter, forbid adjacent inverses, and require a nonempty word at acceptance.

For a finite NFA define E as its epsilon reachability relation (reflexive, transitive). Repeatedly add (u,v) to E when there are edges u --a--> x and y --a^(-1)--> v with x E y, closing transitively after each round. At stabilization, E is exactly the pairs joined by an original path whose label freely reduces to the identity (epsilon letters ignored). Soundness follows by concatenation and inverse wrapping. Completeness follows from the grammar of identity words: empty, concatenation of two identity words, or a letter followed by an identity word and its inverse; silent edges may be inserted anywhere. This grammar follows by pairing the first surviving-at-input letter with its cancelling inverse in a complete adjacent-pair deletion.

Now allow E before and after each ordinary transition and at acceptance. The freely reduced strings recognized by this saturated automaton are precisely the unique reduced representatives of the rational subset. Indeed deleting an inverse pair in an accepting path is permitted even across an E gap; iterate to the reduced string. Conversely every E shortcut expands to an identity-labelled original path, so every accepted reduced representative is a valid group element of the original set. Intersect two such automata by ordinary product-state reachability, remembering the previous signed letter to enforce free reduction. Acceptance of an empty string is included. This computes each required emptiness test exactly, with a common reduced word as a negative witness if present.

There are at most N^2 E pairs for an N-state automaton. A naive scan of all edge pairs plus transitive closure per iteration is polynomial, as is the product-state reachability with the previous letter. The automata for (I)-(III) have polynomial size in the total input length and alphabet size, and the number of intersections is O(|L|^2). Hence RI is decidable in polynomial time in the literal input size. The exact prefix-normalization algorithm of Theorem A with either fixed-set policy, literal bifix/UD shortcut, and the rational tests is likewise polynomial. This is an algorithm for a sufficient structural subclass, not a polynomial algorithm for unrestricted Parikh equivalence.

Reference for the standard rational reduction fact: M. Benois, Parties rationnelles du groupe libre, C. R. Acad. Sci. Paris Ser. A 269 (1969), 1188-1190; see also Bartholdi and Silva's Rational subsets of groups, Theorem 3.3, https://cmup.fc.up.pt/main/sites/default/files/publications/BS1.pdf . The first-difference RI intersection criterion and its use for literal prefix rotation are the mathematical additions here; classical Benois and Stallings machinery is not claimed new.

## 4. Faster decorated-skeleton test in a free-product ambient group

A useful explicit alternative exists if H*F(J) embeds in the ambient group and each l in L has a representation

    h_0 j_1 h_1 j_2 ... j_d h_d,

where d>=1, the j_i are POSITIVE letters of a free basis J (so no inverse J cancellation), and h_i are arbitrary group elements of H. This condition refers to an ambient free product, not to G(L) being a free factor. The projected J word may be non-UD or identical for different l.

For any product of l's interleaved with arbitrary H factors, every J letter survives in the reduced free-product form, in its original order, and every H element at an internal or exterior J gap is recovered (identity if no H syllable occurs there). Internal H gaps of an l are fixed decorations; at a boundary between l and l' the observable H element is h_end(l) x h_start(l'), x in H. It is arbitrary and determines x uniquely once the two l labels are known. The outer H elements obey the same rule.

Let D be the finite set of internal decorations occurring in the L words, with identity included. If H has values outside D, add a new symbol OTHER representing all such values; for nontrivial free H this always exists. Create a finite alphabet of pairs (J-letter, D-or-OTHER). Each l defines the expanded token code

    (j_1,h_1)...(j_(d-1),h_(d-1))(j_d,g) for every g in D union {OTHER}.

If H is trivial use only identity. Distinct original l labels must never give the same token. Then **RI(H,L) is equivalent to literal UD of this finite expanded code (with label multiplicities checked)**. Proof: any group equality gives the same observable J sequence and H-gap sequence. Collapse unknown H values to OTHER; the two label segmentations give an expanded-code equality. If this code is UD, recover every l and boundary, then cancel its known endpoint H elements to recover the actual interposed H values. Conversely a collision of expanded tokens (or duplicate labels) is realized by choosing an actual H representative for OTHER, using the specified internal H values, and solving each independent boundary gap equation for its arbitrary H factor. Choose any common exterior H values. This yields distinct abstract forms with the same free-product group element. No projected J-only UD assumption is needed.

This also gives a convenient automatic graph-basis certificate. If the natural based graph map from the folded inverse graph of H to that of G=G(H union L) is a graph embedding, extend a spanning tree of the embedded graph to one of G. The non-tree edges of H generate H; the remaining non-tree edges give a complementary free basis J. Orient each basis edge by its positive alphabet label. Any positive input loop traverses only positively oriented edges, hence its expression in this basis is a positive sequence of non-tree edges (tree edges ignored). In particular all J letters survive as above. The finite expanded-code test is exact for this basis. Failure of the graph-embedding test is NOT a negative RI decision; use section 2 instead. In the graph-embedding case, the decorated-code test and rational test must agree.

## 5. Infinite rank-coupled family, beyond rank additivity

Work over a macro alphabet, with any previously generated nontrivial subgroup H and a positive nonempty word h in it. Introduce four fresh letters u,z,v,w. Take a single uniform layer of five positive words

    h u v,  h u w,  h z v,  z w h,  u h v.                 (4)

In the ambient H*F(u,z,v,w), the J-only projected skeleton uv occurs twice, but the first has internal H decoration 1 and the last has h, so all five decorated patterns are distinct and have projected length two. Their expanded code is uniform and UD. Thus RI holds. If the older part has been normalized, Theorem A applies because H is unchanged.

This is a genuine cross-layer rank obstruction to the prior theorem. Put U=z u^(-1), W=u v, V=v^(-1) w; the four elements u,U,W,V are a basis of the fresh free group by invertible elementary substitutions. The first four words of (4), together with H, generate H*F(U,W,V). The last introduces Z=u h u^(-1), since u h v=Z W. The subgroup generated by H, U,W,V and Z is the free product H*F(U,W,V)*<Z>, by normal forms in H*F(U,W,V)*<u> (the nontrivial powers of Z are u h^k u^(-1)). Thus the new total rank is r(H)+4.

The layer alone has rank FIVE. Inside the free group on h,U,W,V,Z (h generates a cyclic free factor in this smaller subgroup), make the invertible basis change to h,A,B,C,E with

    A=h W, B=V, C=h U h^(-1), E=Z W.

Then the first, second, third and fifth layer words generate the free group T=F(A,B,C,E). The fourth word is h^(-1) C A B h. Since C A B is nonidentity, its conjugate by h freely adjoins a cyclic factor to T, again by reduced free-product normal forms. Hence rank(layer)=5, and the cross-layer rank loss is one at EVERY such step.

Start with a single macro word x, and at stage i choose h=x^i or choose h as a word of the immediately previous layer. New letters are fresh each time, so layer lengths strictly increase. For t new layers the source is UD by RI, has 1+5t words and rank 1+4t. It is neither prefix-free nor suffix-free (the first layer already contains x-prefixes and an x-suffix). No rank-additive partition with a proper initial block and remaining uniform layers works: each remaining layer contributes a one-unit cross-group loss. Yet exact short cardinality and Parikh preservation hold by Theorem A. The equal-length positive binary group embedding z_i=a^i b a^(m-i), 0<=i<m, on the m macro letters from the prior layered theorem preserves this example, including all rank assertions and the literal marker. It permits unbounded original lengths and unbounded cross-layer group rank loss.

A separate small binary example genuinely needs normalization and even violates free-factor inclusion:

    S={bbbaaba, aaba, abbbaab},  L={abbbaabab}.

S is prefix-free but not suffix-free, S union L is literal UD, and the L word starts with abbbaab. Folded ranks are r(S)=3 and r(S union L)=2 (the latter subgroup is not a free-product extension; the natural graph map is not injective). The exact rational test (I) and (III) accepts; (II) is empty of tests. Rotation by abbbaab yields ababbbaab, giving a prefix-free code with the same sizes and Parikh counts. The two NFA intersections use the 28-state lM automaton against respectively 10-state H and 53-state (H minus {1}) lM automata before saturation. This is an exact finite certificate via the accompanying algorithm, not an extrapolation from random tests. All words are mixed, so an arbitrary longer pure-a marker is literal.

## 6. Reproduction and limits

[relative_rotation35.py](../sims/relative_rotation35.py) implements the fast inverse fold, graph embedding and decorated test. [relative_rational35.py](../sims/relative_rational35.py) implements exact rational reduction and all three RI intersections, including arbitrary H that is not a free factor; imports the two previous scripts. Both run with Python standard library. The fixed-seed graph diagnostic checked ranks against the earlier fold on 3000 binary samples; 2985 UD, 2929 prefix-normalized by the direct/bifix/relative strategy, 8 relative steps, 292 non-prefix inputs. All 16 macro coupled families (t<=8, nested and nonnested) and all 5 binary nested families (t<=5) passed literal UD, exact rank and prefix checks; the graph certificate recognized all their layers in its own basis. The ambient duplicate-skeleton examples separately passed the decorated-token test. No random case is used as a proof premise.

The rational diagnostic checks nine explicit cases (all three failure types, including same-L initial H mismatch), the above rank-decreasing binary case, and the nested coupled families through t=4. In 1000 fixed-seed binary draws there were 803 eligible UD split-layer cases: 545 RI-positive, 454 graph-positive, 504 rank-additive, and 38 RI-positive outside BOTH simpler sufficient tests, with 258 RI-negative. Every positive simpler test implied RI in the diagnostics. These counts are descriptive only. A separate exploratory targeted sample found six rotating nonbifix H examples with rank-decreasing extension (the displayed case is one); no exhaustive claim.

[RelativeRational35.lean](../sims/RelativeRational35.lean), local Lean 4.36.0-rc2 b35cb10, warningAsError and hasSorry errors: six named declarations PASS with standard axioms only. They prove the abstract first-factor injectivity induction and exact equivalence between generated epsilon saturation and the null-word path grammar, including path splitting. Group interpretation of grammar, finite implementation, decorated code and family proofs are written mathematics, not end-to-end kernel checked.

The main progress is an exact decidable positive-relative criterion which can handle unbounded cross-layer group relations and even rank decreases; the former rank-additive theorem and A16 bifix rotation remain useful fast cases. RI can fail for UD sources, e.g. when a new word belongs to H, even though a prefix solution may exist; so this is not a solution of all #4203. No original-problem count change. External priority and independent nonauthor review pending.
