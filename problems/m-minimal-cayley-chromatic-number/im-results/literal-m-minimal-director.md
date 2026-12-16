# Literal m-minimal Cayley graphs: complete finite classification for m>=2

Director, 2026-12-03. Negative candidate for Davies–Hatzel–Yepremyan [arXiv:2608.06254v1 §3, Conjecture 2](https://arxiv.org/html/2608.06254v1#S3), under its exact published v1 definition. This is a definition-level obstruction, not a disproof of the possible stronger simple-cycle interpretation. Independent reviews and latest-version/priority assessment pending; no verified-count increment.

## Exact result

Use the source's cyclically reduced relation convention: a nonempty word in S union S^-1 evaluating to 1 with no successive inverse letters, including the last/first pair. The source calls a generating set m-minimal if every such word contains each generator either zero times or more than m times (occurrences of a generator and its inverse are counted together, as required by its stated equivalence of 1-minimality and irredundancy).

**Theorem.** For any finite group, every m-minimal Cayley graph in this literal sense, for integer m>=2, has chromatic number at most 3. More precisely, after keeping one nonidentity representative of each inverse pair, its generators are either at most one generator, or exactly two involutions. The possible nontrivial graphs are a single edge, a cycle of length greater than m from one non-involution, and an even cycle of length 2r with r>m from two involutions. In particular maximum chromatic number is exactly 3 for every m>=2.

**Proof.** The property is inherited by subsets, and choosing one representative per inverse pair and omitting the identity preserves the undirected simple graph. Denote the resulting set again by S. It suffices to classify this set; no assumption on a redundant presentation is needed.

Suppose that |S|>=3. Choose distinct s,t,u in S. Since t,u are not inverse letters, w=(tu)^r is a nonempty cyclically reduced word in the other generators, evaluating to 1 for r=ord(tu). In the original group consider the relation

    s w s^-1 w^-1 = 1.                                         (1)

Its literal word is nonempty and cyclically reduced. Each of w,w^-1 is internally reduced, and at every junction between either of them and s or s^-1 the letters cannot be inverse because neither t nor u belongs to the inverse pair of s. This also covers the cyclic last/first junction. The word uses the generator s exactly twice, contradicting m>=2. Under a convention that counts s and s^-1 separately it still violates the bound (s occurs once or twice).

If |S|=2 and t is a non-involution, take s to be the other generator and w=t^ord(t). Because t!=t^-1, this is a nonempty cyclically reduced word avoiding s. The same relation (1) gives a contradiction. Hence a two-generator possibility must consist of distinct involutions s,t.

If s,t are distinct involutions, all nonempty cyclically reduced words alternate and have even length 2l. They are either (st)^l or (ts)^l. They are relations exactly when r=ord(st) divides l, so the set is m-minimal iff r>m. Its graph is connected and 2-regular, hence a cycle; it is even of length 2r because <st> is cyclic of order r, s conjugates st to its inverse, and s is outside <st>. To see the last statement, if s belonged to <st> then t=s(st) would also belong, impossible since a cyclic group has at most one nonidentity involution. Thus the group has exactly two cosets of <st>, by the alternating normal form.

For |S|=1 the graph is a single edge when its generator is an involution, and otherwise a cycle of length its order r. In the latter case every nonempty cyclically reduced relation is a nonzero power with length a positive multiple of r, so the condition is precisely r>m. In the involution case there is no nonempty cyclically reduced relation in the given alphabet (any successive repetition is inverse), so the property is vacuous. The empty set gives only the trivial connected graph. Every listed graph has chromatic number <=3, and an odd cyclic group of order r>max(m,2) attains 3. This proves the classification.

Taking m=2 and k=4 disproves literal v1 Conjecture 2, which asks for such graphs with arbitrary chromatic number. This is not a girth limitation: even cycles and single-generator odd cycles can have arbitrary length.

## Distinguish the intended stronger problem

The decisive relation is a closed reduced walk containing proper closed subwalks w,w^-1; it need not be a simple cycle. Thus the proof does not settle a repaired definition that tests only simple cycles, or only relators with no proper subword evaluating to 1. The paper explicitly uses adjacent-inverse cancellation as its definition of cyclically reduced, not simplicity or a minimal-relator condition. Replacing it by a different definition silently would change the problem. A useful general observation is that if an arbitrary group has a nonempty cyclically reduced relation avoiding a generator s, (1) violates literal 2-minimality. In the finite setting every pair of distinct noninverse symbols admits such a relation, so the obstruction is universal.

The genuine arbitrary-girth minimal-Cayley conjecture (Conjecture 1) is separate; see the [new simultaneous high-girth and low-independence proof](../../high-girth-minimal-cayley/im-results/high-girth-spectral-director.md). The Babai independence conjecture (Conjecture 3) is also separate and already registered.

## Source and priority

The source v1 HTML, §3 lines 101–113, was checked directly on 2026-12-03. It expressly defines cyclically reduced by no adjacent inverses with cyclic indices, and its Conjecture 2 quantifies all positive integers m,k. A v2 listing dated 13 October 2026 exists, but direct v2 HTML/abstract was unavailable. Scoped searches for the exact definition and conjecture found the source and summaries, not a public correction; since the issue may have been corrected in v2, and the elementary observation may be known, treat this only as a literal-v1 candidate pending exact latest-version and external-priority assessment. No count is authorized by this manuscript alone. The simple-cycle version must remain separately open unless settled by other evidence.
