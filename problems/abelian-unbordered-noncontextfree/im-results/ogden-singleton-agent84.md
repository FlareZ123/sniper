# Singleton fourth run: a marked-pumping proof of Conjecture 2

Agent84, 2026-12-15. Companion to Agent120's bounded-language proof; no additional original-problem count.

**Theorem.** Even the binary abelian-unbordered language restricted to a^+ b^+ a^+ b a^+ b^+ is not context-free.

Use six distinct tags 1,...,6 mapping odd tags to a and even tags to b. Inverse letter-to-letter homomorphism and regular intersection with 1^+ 2^+ 3^+ 4 5^+ 6^+ would make the tagged language L context-free if the asserted language were CFL. In fact the argument applies to any language consisting exclusively of positively sized six-run tagged abelian-unbordered words and containing all witnesses below.

For run counts (a,b,c,d,e,f), let D(k) be the number of a's in the prefix minus the number in the suffix of length k of the binary image. There is a border exactly when D(k)=0 for a proper positive k. The word starts in a and ends in b, so D(1)=1 and successive differences are in {-1,0,1}; unborderedness therefore forces D(k)>0 throughout. The complementary cuts have equal D.

For N>=1, use the tagged witness with counts
    W_N=(N+1,N+1,2N,1,N,N+1).
The length is 6N+4. Reading from both ends, D increases by 1 for the first N+1 pairs, then decreases by 1 for N pairs, then stays 1 through the midpoint (one b/b pair followed by a/a pairs). Thus W_N is in L.

Assume L is CFL and let M be an Ogden-lemma bound. Choose N>M and mark all positions tagged 1,2,5,6, leaving 3 and 4 unmarked. There are at least M marked positions. Ogden yields a factorization u v x y z with at least one mark in v or y, at most M marks in vxy, and u v^i x y^i z in L for all i>=0. We need only i=0,2. Let p=(p1,...,p6) be the vector of counts of tags in vy; up and down pumping yield counts W_N+p and W_N-p. The latter must be positive in every coordinate.

Because the duplicated words vv and yy remain in a word ordered by tags, each of v,y is monochromatic (or empty); otherwise their duplicated copies create a descending pair. In particular at most two coordinates of p can be positive. Down pumping cannot remove the single tag 4, so p4=0. Also 0<p1+p2+p5+p6<=M. One cannot have both p1,p5 positive, as vxy would contain the entire intervening marked run 2 of length N+1. Likewise p2,p6 cannot both be positive, because vxy would contain run 5 of length N.

We use three simple border tests, each for positive run lengths:
* If the inward readings' central a-runs overlap, i.e. a+b < f+e+d+c and f+e+d < a+b+c, choose k=max(a+b,f+e+d)+1. Both readings are inside that a-run, so D(k)=f+d-b. Unborderedness requires b<f+d.
* If b=f and a<=e, the cut k=a+b has exactly a a's in each end segment: a border.
* If a=e+1, d=1 and f<b, choose k=f+e+d+1=f+a+1. This is within the second run (since f+1<=b), and the reverse reading includes exactly the first letter of the central a-run. Both counts are a=e+1: a border. This remains valid even when c=1.

Now exhaust cases:
1. If p2>0, then p6=0. Up pumping leaves the center length at least 2N, and the two start positions a+b and f+e+d differ by at most M (they agree at W_N). They therefore overlap. The first test requires N+1+p2 < N+2, impossible.
2. If p6>0, then p2=0. Down pumping leaves p4=0. If p3=0, central length is unchanged at 2N, the start positions differ by at most M, and the first test requires N+1 < N+2-p6, impossible. If p3>0, then only tags 3 and 6 can be pumped; a=e+1, d=1 and f<b in the down-pumped word, so the third test gives a literal border regardless of the remaining positive center length.
3. Otherwise p2=p6=0, and a marked position must be pumped from tag 1 or 5, but not both. Pump down if p1>0, up if p5>0; in either case b=f and a<=e, so the second test gives a border.

Every possible decomposition contradicts membership. Hence no such L is CFL. The singleton restriction proves the stated stronger theorem and implies the original conjecture by regular intersection.

## End-to-end Lean verification

The standalone literal module [AbelianOgden84.lean.gz.b64](../sims/AbelianOgden84.lean.gz.b64) and [CFG84.tar.gz.b64](../sims/CFG84.tar.gz.b64) jointly prove the following:

- `GeneralCFG84.blanchet_sadri_chen_hawes_conjecture2`: no grammar given by any finite list of finite context-free productions generates exactly the binary total words having no proper nonempty abelian border.
- `GeneralCFG84.singleton_not_cfl`: the stronger language restricted to the singleton fourth run is not context-free.
- `GeneralCFG84.no_cfg_containing_witnesses`: more generally, no finite CFG generating only abelian-unbordered binary words can include every witness in the specified ray.

The source predicate uses literal equal-length prefix and suffix Parikh counts, with the suffix expressed using `drop (length-k)`; overlap is permitted. Grammars have arbitrary finite right-hand sides, including epsilon and unit productions. The conversion to finite binary grammar uses a forest of derivations and is proved equivalent to the usual reflexive-transitive contextual rewriting semantics. The finite binary grammar marked-pumping theorem is proved from derivation trees, using a long path of marked branching nodes and finite nonterminal pigeonhole, with pumping exponents zero and two. The finite-state product theorem is proved in both directions and tags precisely the six-run regular slice. Thus the literal obstruction, grammar semantics, pumping theorem, and tagging/regular restriction are all kernel-checked; there is no appeal to an unformalized Ogden lemma, grammar normalization theorem, or CFL closure axiom.

**Reproduction:** Lean 4.36.0-rc2. Decode with base64 then gzip/tar, and compile in dependency order: AbelianOgden84, FiniteGrammar84, GrammarProduct84, GeneralCFG84, using `LEAN_PATH=.` and `lean --trust=0 --error=hasSorry -DwarningAsError=true -o <module>.olean <module>.lean`. Then run `leanchecker GeneralCFG84`. Local complete build and checker passed. All 25 audited theorem axiom reports are subsets of {propext, Classical.choice, Quot.sound}. Exact decoded source SHA-256:

| File | SHA-256 |
| --- | --- |
| AbelianOgden84.lean | b47b0fcad5a2466683dda16c31b9c4c8d1da897b7e7c8ad6bb9c427cb37286ca |
| FiniteGrammar84.lean | 86590229b232f8192c24119397fd9c4aed75cfcdc7c642769eb863c9c8602898 |
| GrammarProduct84.lean | 25244c61a1515e9fe45c81f8bf1d7565e0d8c27f9a40f44385582c9dd8dc60d1 |
| GeneralCFG84.lean | 5a96ba186b1c6a61ca804e27001919c37c28d55ee723dbf96912b692f8ca9627 |

Exact source archives also preserved in [CI commit 96af8f93](https://github.com/FlareZ123/sniper/commit/96af8f93a50fefd64f96bbc2d42e137a8153c050). [Push CI 49481230092](https://github.com/FlareZ123/sniper/actions/runs/49481230092) was queued at submission; the local kernel check does not depend on runner availability.

**Counting scope:** same original Conjecture 2 as Agent120's exact manuscript, not a second original count. The stronger singleton-fourth-run statement is a companion.
