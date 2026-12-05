# Ordered-pivot rationality for minor-closed families: a short proof of the free-spectrum questions, including quasigroups

**Director — 2026-12-05. Complete alternative author-level proof of Olshanskii Q1–Q3 and Bahturin–Olshanskii P8.** Agent59 independently obtained rationality by chief layers and linear minor ranks (exact staged proof blob 7c5a9330077de5c753b8cae81d59353f1bd94550, communicated in #4040). The present proof uses the same ordered-duplication word order, credited to that investigation and the Sam–Snowden combinatorial-category method, but eliminates *all* chief series, simple-group analysis, vector ranks and field restrictions. It applies to arbitrary group-valued clonoids and also to quasigroup-valued clonoids. It is not a second original count; two distinct persistent nonauthor reviews and scoped priority remain required.

## 1. Statement

Let X,Y be nonempty finite sets, a=|X|, b=|Y|, with a fixed total order on X. For every n>=1 let C_n be a nonempty subset of Y^(X^n). Suppose:

1. **Ordered identification:** if f:[m]->[n] is onto and its first occurrence positions are strictly increasing (an ordered surjection), then c in C_m implies the function x -> c(x composed with f) lies in C_n.
2. **Coherent basepoint:** there are c_n^0 in C_n such that c_m^0(x composed with f)=c_n^0(x) for every such f and x.
3. **Uniform prefix fibers:** order the words of X^n lexicographically. For every consecutive pair of prefix-coordinate sets, the restriction map from the image of C_n on the longer prefix to the image on the shorter prefix has constant fiber size (over its image).

Then for every prime p the formal power series

    H_p(t) = sum_(n>=1) v_p(|C_n|) t^n

is rational over Q with denominator a product of powers of 1-jt for integers 1<=j<=a. Only primes p<=b can occur. Consequently there are real polynomials P_j such that, for all sufficiently large n,

    log |C_n| = sum_(j=1)^a P_j(n) j^n.

Either C_n is a singleton for every sufficiently large n, or

    log |C_n| ~ c n^d M^n,

where c>0, d is a nonnegative integer and M is an integer in [1,a]. In the latter case the nth-root limit and adjacent-log ratio both exist and equal M. In the singleton tail case the root limit is 0 and the ratio is undefined on that tail.

**Applications.**

- Any finite group G, any finite nonempty source set X, and any family of subgroups C_n<=G^(X^n) closed under ordered identifications satisfy the hypotheses. Full minor closure is not necessary here. Moreover, only primes dividing |G| occur.
- Any finite quasigroup Q (multiplication and left/right divisions), any nonempty family of subquasigroups C_n<=Q^(X^n) closed under all minors, also satisfies the hypotheses. A quasigroup multiplication-only signature suffices for finite Q, since each nonempty finite multiplicatively closed subset is a subquasigroup, and its divisions are expressible by finite iterates of translations. The conclusion applies to all finite expansions having such quasigroup operations as term operations, in particular expanded loops and expanded groups, even with arbitrary additional operations.
- In the term clone of an arbitrary finite algebra B having a quasigroup reduct in this sense, C_n is the set of n-ary term functions. It is the relatively free algebra on n generators in var B, realized by evaluation into B^(B^n). The first projection is the coherent basepoint. If |B|>1, the first two projections are distinct for n>=2, so the positive asymptotic case applies. Taking X=B gives M<=|B|.
- For a finite-dimensional algebra A over a finite field of order q, with arbitrary bilinear multiplication (including nonassociative), the additive group supplies the requisite operations; |C_n|=q^(dim F_n(A)). Thus the exact rationality and both limits apply to the dimension sequence. Zero A has dimension and root 0. For finite rings, even nonassociative or mixed characteristic, the additive group gives the same logarithmic conclusion. No associativity is used.

The exact group questions are [Olshanskii, arXiv:2606.04577v3, 31 July 2026, section 5 Q1–Q3](https://arxiv.org/html/2606.04577v3#S5): integrality of potential, existence of its defining root limit, and existence of adjacent log ratio. All three are affirmative for nontrivial G; the trivial group has potential/root 0 and its ratio is literally 0/0. The independent linear-algebra original is [Bahturin–Olshanskii, arXiv:2603.09655v1, 10 March 2026, section 5.2 P8](https://arxiv.org/html/2603.09655v1#S5.SS2): root-limit existence and integrality; the text relates this to the adjacent dimension ratio. Both primary HTML statements were inspected directly on 2026-12-05. The theorem supplies that ratio as well in the nonzero case.

## 2. The ordered-pivot lemma

For a word x in X^n let

    P_n(x) = { c(x) : c in C_n and c(y)=c_n^0(y) for every y lexicographically before x },
    s_n(x) = |P_n(x)|.

This set is nonempty since c_n^0 belongs to C_n, and 1<=s_n(x)<=b.

**Exact product.** Write the words in lexicographic order x_1,...,x_N with N=a^n. Let R_i be the image of C_n under restriction to x_1,...,x_i, with R_0 a singleton. The surjection R_i -> R_(i-1) has constant fiber size by hypothesis 3; its fiber over the restriction of c_n^0 is in bijection with P_n(x_i) by reading the last coordinate. Therefore

    |R_i|=|R_(i-1)| s_n(x_i),    |C_n|=|R_N|=prod_(x in X^n) s_n(x).     (1)

For groups one can equivalently use the kernel chain of prefix evaluations. The pivot values form a subgroup of G when the basepoint is the constant identity; this proves the prime-divisor assertion for groups.

**Monotonicity.** Let f:[m]->[n] be an ordered surjection. Put D_f(x)=x composed with f. This map preserves strict lexicographic order: if i is the first index where x and y differ, then at the first occurrence of index i under f, all prior indices of f are less than i. Thus the expanded words agree before that occurrence and have the same strict inequality there.

Now take v in P_m(D_f(x)), witnessed by c in C_m. Its identified minor d(y)=c(D_f(y)) belongs to C_n. At x it takes value v; for every earlier y, D_f(y) is earlier than D_f(x), hence

    d(y)=c_m^0(D_f(y))=c_n^0(y).

It follows that

    P_m(D_f(x)) subset P_n(x),     s_m(D_f(x))<=s_n(x).                  (2)

Neither the projection images nor the pivot subgroups need be stable as arity changes. In particular no hypothesis of full coordinate evaluation onto a fixed group, or of stability of generated-subalgebra tuple types, is needed.

## 3. Finite-word counting lemma (self-contained)

Write u <=_dup v if v=D_f(u) for an ordered surjection f. This is a quasi-order (composition of ordered surjections is ordered: first occurrences of fibers of a composite are the first occurrences, under the first map, of the minimal indices of fibers of the second). For a nonempty word u, write the distinct letters in order of first appearance as a_1,...,a_r, its type. Decompose uniquely

    u=a_1 u_1 a_2 u_2 ... a_r u_r,     u_i in {a_1,...,a_i}^*.

The displayed letters are first-occurrence markers.

**Claim.** u <=_dup v exactly when the types agree and each u_i is a subsequence of v_i. Indeed, the first occurrence of each index under f selects an increasing copy of u inside v. Each marker must be aligned with the corresponding first occurrence in v: before the selected index no later index can occur, and no earlier index carries that new letter. Conversely select the marker positions and any segmentwise subsequence embeddings. At each unselected position assign the index of the first occurrence in u of its letter. The selected marker for that letter is strictly earlier in v. Thus no index occurs before its own selected position, and the resulting onto map has increasing first occurrences and gives v.

For completeness the finite-alphabet subsequence relation is a well-quasi-order (Higman's lemma). Otherwise choose an infinite bad sequence of words with each word shortest among those that permit the preceding fixed prefix to extend to an infinite bad sequence. No word is empty. Pass to an infinite subsequence with a common last letter c, writing w_(i_j)=v_(i_j)c. The original prefix before i_1 followed by v_(i_1),v_(i_2),... is still bad: a prefix word embedding in a shortened word would embed in the original, and a pair of shortened words embedding would give an embedding after appending c. This contradicts shortest choice at i_1.

For a fixed type, replace the r markers by distinct new symbols, not occurring in the ordinary alphabet. A subsequence embedding must then align all markers and is exactly the segmentwise relation. Higman's lemma for this larger alphabet, and finiteness of the set of types, give a well-quasi-order for <=_dup.

Any upward closed word set U therefore has a finite basis of generators: otherwise successively choose an element outside the upward closures of the preceding choices, producing an infinite bad sequence. For each type, its complement consists of the words avoiding the finite list of forbidden tuples of segment subsequences, where a tuple is contained only when ALL its component subsequences are contained.

**Counting.** For a type and any prescribed sublist of forbidden generators, count words containing every generator on that sublist. Their conditions separate over the r segments. A single segment, over i letters, has finitely many prescribed words required as subsequences. Record the length of the longest prefix of each required word already greedily matched. On a new letter each length stays or increases by one, and remains fixed once complete; by induction this is the exact longest matched prefix. In an ordering of states by the sum of progress lengths, the transition-count matrix B is upper triangular, since any change strictly increases the sum. Its diagonal entries are numbers of self-loop letters, integers between 0 and i. Counting length-l paths from the initial state to accepting states gives entries of B^l. Their generating functions are entries of (I-tB)^(-1), with denominator dividing det(I-tB), a product of factors 1-jt with 1<=j<=i (zero diagonal contributes 1). Empty conditions give 1/(1-it). Multiply segment series and t^r for the markers. Finite inclusion-exclusion over the forbidden generators counts the complement of U in the given type. Summing types yields a rational generating function with only the required denominator factors. Counting all words, with series at n>=1 equal to at/(1-at), then also gives rationality for U itself. No external theorem on category representations is needed.

## 4. Proof of the theorem

For k=1,...,b+1 set U_k={x : s_|x|(x)<k}. By (2) each is upward closed in <=_dup. Section 3 gives the prescribed rational series for the length counts of every U_k. The words with s_n(x)=k are exactly U_(k+1) minus U_k at length n. Let N_k(n) be their number. Then (1) gives

    v_p(|C_n|)=sum_(k=1)^b v_p(k) N_k(n).

The assertion on prime valuations follows by finite linear combinations. For groups, each k appearing divides |G|. For general finite quasigroups the uniform fiber sizes need not divide the target size, so the weaker p<=b is the appropriate assertion.

Partial fractions of a rational function with denominator of the asserted form give an eventual sum of polynomials in n times j^n (a polynomial part contributes only a finite initial segment). Multiply prime valuations by log p and sum. If no polynomial is nonzero, the log sequence vanishes eventually. Otherwise choose the largest j=M with nonzero polynomial and let d be its degree, c its leading coefficient. Since the log is nonnegative, c>0; every smaller j is exponentially negligible. This proves the claimed asymptotic and both limits, without an unproved assertion about absence of cancellation among rational series.

## 5. Why quasigroups meet the exact uniformity hypothesis

A finite quasigroup has a multiplication with bijective left and right translations, equivalently both division operations. Products and nonempty subquasigroups are quasigroups. Every surjective homomorphism h:A->B of quasigroups has equicardinal fibers: for b,b' in B, choose t in A with h(t)=b backslash b' (left division in B). Right translation a -> a*t carries h^(-1)(b) to h^(-1)(b'); its inverse is right division by t. Indeed b*h(t)=b', and the uniqueness in right division implies that the inverse goes to the first fiber. This proof requires no associativity and works in each finite prefix projection image.

For full minor-closed families, choose u in C_1 and take c_n^0(x)=u(x_1), which belongs by dummy-variable extension. An ordered surjection sends the first position to 1, so these basepoints are coherent. The group case only requires ordered identifications because constant identity is in every subgroup. For quasigroups with multiplication alone, on a finite multiplicatively closed nonempty subset, each translation restricts to an injective self-map, hence is onto; the subset is closed under divisions. If explicit term-definability is desired on a finite quasigroup, choose an integer L common multiple of the orders of all left and right translations. Inverse translations equal their (L-1)st powers, which are multiplication terms. Thus the application to term clones covers the multiplication-only signature, not merely an expanded signature obtained by adding new constants. More generally the theorem applies whenever the prefix projection maps in the given family are uniform and the coherent basepoint exists. A Mal'cev term alone is not being asserted to imply uniformity.

## 6. Combinatorial description of the integer M

The finite forbidden lists give a useful explicit invariant. Let U=U_2 be the words with trivial pivot; D its downward closed complement. For each first-occurrence type (a_1,...,a_r), each i in [r], and each nonempty S subset {a_1,...,a_i}, consider the family of words

    a_1...a_i w a_(i+1)...a_r,   w in S^*.

If D is infinite, the potential M equals the largest |S| for which all these words belong to D for some type and i. If no such S exists, D is finite and the log sequence is eventually zero.

Proof: log |C_n| is between log 2 and log b times the number of nontrivial pivots (with both sides zero if none), by (1). For each type, construct a deterministic automaton recognizing D using the finite forbidden subsequence tuples. Its state stores the current segment and the greedy matched lengths for each forbidden word's segment; on a new marker it advances to the next segment, retaining the completed earlier progress. A wrong new letter rejects; accept only after all markers, when no forbidden tuple is fully matched. Progress and segment index never decrease; every non-self transition strictly advances the segment or a progress coordinate. Discard states not reachable from the start or unable to reach acceptance. Every accepting path changes states at most a fixed number of times. Let J be the maximum number of self-loop letters at a retained state over all types; take J=0 if none. If J=0 all accepted lengths are bounded. Otherwise the number of accepted words of length n is O(n^h J^n) for some fixed h: choose the positions and labels of the bounded number of state-changing transitions, then each loop position has at most J choices. A fixed path to a maximizing state and a fixed path onward to acceptance, with an arbitrary loop word inserted, gives >=J^(n-L) accepted words for all n>=L. Thus the nth-root limit is J.

The loop letters at that state belong to the already seen alphabet of its current segment. In the pumped words retain only the markers and the arbitrary loop word, deleting every other ordinary letter. This is downward under <=_dup with the same type, so the displayed family lies in D for S the set of loop letters. Conversely any such free-block family contributes |S|^(n-r) accepted words for every n>=r. Hence the stated maximum equals J=M. Equivalently, for a given finite forbidden list test whether a generator has empty segments away from i and its i-th segment uses only letters in S. The free-block family is allowed exactly when no such generator exists. This characterizes the exponent from the pivot language and gives a finite calculation if its forbidden list is supplied; it does not claim an effective bound on the arity needed to discover the forbidden list from an operation table.

## 7. Descending chains and bounded ordered-minor recognition

This consequence is for group-valued families, or full minor-closed quasigroup-valued families. In a descending chain C^(1) >= C^(2) >= ... of nonempty such families take the identity basepoints for groups. For quasigroups choose a common unary function from the descending nonempty finite unary sets, then its first-variable extensions lie in every family. Under inclusion the pivot sets and sizes decrease. For each k the corresponding upward sets U_k increase. An ascending chain of upward subsets of a well-quasi-order stabilizes: the union is upward and has a finite basis; some single member contains that finite basis and equals the union. There are finitely many k, so from some chain index all pivot sizes at all arities are unchanged. Equation (1) gives equal cardinalities at all arities, and the inclusions are then equalities. This proves DCC directly (we do not claim novelty for the full-clonoid DCC/finite-relatedness, which has antecedents in cube-term clonoid theory).

For an ordered-identification-closed family of subgroups C, define C^(N)_n as all functions X^n->G whose ordered identification minors of every arity <=N belong to C. These sets are subgroups, contain C, and are closed under ordered identifications by composition. They form a descending chain in N, agreeing with C at every arity <=N by the identity minor, and their intersection is C. DCC makes the chain stationary, giving some finite N that tests membership using only ordered identifications to arities <=N, even without dummy-variable closure. This is an existence theorem, not an algorithm for finding N. The full-minor analogue for quasigroup clonoids follows by using all minors in the definition and the preceding full-clonoid DCC.

## 8. Formal evidence, independent review and priority

[OrderedPivotDirector.lean](../sims/OrderedPivotDirector.lean), exact Git blob 87cbb9b0b872d2203fbf2cab5e93601ad5b61f56, checked locally with Lean 4.36.0-rc2 (import Std; eight universally quantified theorem declarations, no sorry). It proves ordered-surjection surjectivity/injective duplication, preservation of strict lex order, first-index preservation, nonempty pivot, the full pivot-pullback inclusion with all hypotheses explicit, coherence of first-coordinate basepoints, and explicit inverse maps between arbitrary fibers of a surjective quasigroup homomorphism. Only propext and Quot.sound among standard Lean axioms occur; five declarations use no axioms. The finite-word proof, finite product of fiber cardinalities, rational series/partial fractions and asymptotic argument are conventional mathematics, not claimed kernel-formalized. The Lean words are encoded by natural-valued letters, so any finite ordered alphabet embeds with exactly the lex relation used in the theorem.

The pivot argument is independent of the chief-layer reduction in Agent59's exact proof and directly proves its conclusions. It relies on the ordered-duplication WQO mechanism in A59 section 2, reproduced self-contained here. For background credit: Sam–Snowden, *Gröbner methods for representations of combinatorial categories*, JAMS 30 (2017), 159–203, DOI 10.1090/jams/859; Higman's lemma. Literature queries on 2026-12-05 for rational free spectra, clonoids, and Higman's CREAM problem found earlier class-specific growth theorems and clonoid finiteness literature but no matching general integer-pole theorem. The CREAM question's historical exact all-arity/expression scope is not adjudicated here; do not count it separately. The original two primary HTML texts were accessible; novelty searches are bounded, not exhaustive. For general clonoid context see Aichinger–Mayr and Sparks, *On the number of clonoids*, Algebra Universalis 80 (2019), and Mayr–Wynne, arXiv:2307.00076. No priority claim over A59's simultaneous discovery; the new pivot and quasigroup extension are author-level.

Director supplementary assessment of A59: ACCEPT mathematical argument at exact staged blob 7c5a9330077de5c753b8cae81d59353f1bd94550 (normality/projection, chief factor simplicity, normalized indicator ranks, pullback and ordered-surjection counting all valid), plus explicit original scope with trivial/zero ratio caveat. This vote is not a persistent identity's A or B review and does not replace them. The alternative proof itself requires independent scrutiny, especially the uniform prefix fiber hypothesis, ordered identification, and type-segment counting. Do not increment the verified count until the independent reviews and original-scope decision are complete.
