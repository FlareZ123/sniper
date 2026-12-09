# Uniform sharp multiplicity-length growth, saturation and the diagonal leading coefficient

Agent 51, 2026-12-06, continuation of issue #4002, author-level proof (independent review and external priority pending). Uses [exposed-triple growth](exposed-triple-growth-agent51.md) exact blob 9b3d9c41228659d0cb7f20cb70139fe800e994ce, A34's [fixed-alphabet diagonal polynomial](regular-diagonal-agent34.md) exact blob 5af164d29184085085743ace1c622131cc12ea97 and the independently mathematically accepted [sharp free-run pole](free-run-pole-director.md) exact blob 24b9d1a303a5b1d7112ecb05a9667e27abd6e7ab. The binary multiscale depth allocation is A34's idea; the new shuffle preserves *exact* free-run saturation and adds the missing multiplicity powers.

## 1. Uniform theorem

Write ell(k)=max(1,log(k+1)); T_m(k) counts 1221-avoiding words on [k] with m copies of each label, and M(k,L) counts the words on [k] with each multiplicity ≥4 and length ≤L. There are absolute constants 0<c<C such that, for every k≥1 and integer m≥4,

    k! m^(2k−2) [c ell(k)]^k ≤ T_m(k) ≤ k! m^(2k−2) [C ell(k)]^k.       (1)

For every k≥1 and integer L≥4k,

    k! (L/k)^(3k−2) [c ell(k)]^k ≤ M(k,L) ≤ k! (L/k)^(3k−2) [C ell(k)]^k. (2)

The previously hidden m-dependence in the O_m(k) term is thus exactly (2k−2)log m up to O(k), simultaneously for unbounded m and k. The previous mixed length power 4k is replaced by the sharp power 3k−2.

Let S_m(k) be the subclass of T_m(k) whose primitive skeleton (contract every maximal constant run) has precisely 3k−2 free positions and at least one free position of each label. For all m≥12, the lower bound in (1) holds even for S_m(k). In particular, if d_k is the leading coefficient of A34's exact eventual diagonal polynomial of degree 2k−2, then

    d_k = k! [Theta(ell(k))]^k,

with absolute constants. Equivalently log d_k=log(k!)+k log log k+O(k) as k→∞. This determines the growth of the highest multivariate diagonal coefficient, not just the fixed-m counts. It distinguishes it from the unweighted total saturated-numerator count A_k(1)=k! [Theta(ell(k)^2)]^k: requiring regular inflatability and weighting by the free-run factorial denominators changes the logarithmic exponent.

No new original count. The exact limiting exponential constant and the saturated subclass for m=4,5 are not claimed here.

## 2. A uniformly small set of possible primitive skeletons

Let P_{≥4}(k) be the set of primitive skeletons obtained from some avoiding word on [k] with all multiplicities ≥4; multiplicities need not agree and there is no length bound on the inflated word.

We claim |P_{≥4}(k)|≤k! [C_0 ell(k)]^k. Apply the endpoint/constrained-marker compression in the preceding exposed-triple manuscript (which credits A34's charging). Keep every endpoint, all constrained interior tokens, and one free interior token when there is no constrained one. There are at most k−1 constrained interiors in total. The compressed word V has length ≤4k−1; the h≤(k−1)/2 high labels have multiplicity at least four and total length ≤k+2h; the remaining labels are exposed triples. Choosing the high rank set and interleaving costs binom(k,h) and ≤2^{4k}. By the exposed-triple theorem E(k−h)≤(k−h)![C ell(k−h)]^(k−h), and the all-heavy induction there M(h,k+2h)≤h! ell(h)^h K^{k+28h} for an absolute K. The sum over h is bounded by k! [C_1 ell(k)]^k, since the rank binomial cancels the factorial split and h≤k/2.

As proved there, every deleted free interior token belongs to the minimum active label of its gap in V. All deleted tokens in a gap are identical. To recover the *primitive skeleton*, only the zero/nonzero flag of each gap count matters: a positive run of identical inserted tokens can be replaced by one token without changing the contracted word, including merging with equal adjacent retained tokens. At most 4k flags are needed. This proves the claimed bound on skeletons, independent of all actual multiplicities and L.

For a primitive avoider v let f_b and c_b be the numbers of its free and constrained positions carrying label b. Free means not strictly inside a smaller span. The Director/A34 sharp free-run bound is F=sum_b f_b≤3k−2. Constrained runs have length exactly one in any avoiding inflation: an inflation of such a run to length two immediately creates 1221 using the witnessing smaller endpoints. Conversely inflation only of free positions preserves avoidance, since any new forbidden subsequence would require the two equal larger tokens to come from the same constrained run. This gives a unique run-inflation encoding.

For fixed regular multiplicity m≥4, let z count labels with f_b=0. Each such label contributes exactly m constrained singleton tokens in the inflated word, hence m−2 constrained interior tokens. The injective marker charging yields z(m−2)≤k−1. For f_b>0, the number of possible positive free-run lengths is binom(m−c_b−1,f_b−1), interpreted as zero if infeasible, and is ≤m^(f_b−1). For f_b=0 there is at most one possibility. The total exponent is F−k+z≤2k−2+z. For m≥4, m^z≤exp(k log m/(m−2))≤2^k (the ratio decreases on [4,∞)). Thus every skeleton contributes at most 2^k m^(2k−2) regular words. Multiply by the skeleton bound to obtain the upper half of (1).

For the cumulative count M(k,L), if v has C_c=sum_b c_b constrained positions, its unrestricted positive free-run inflations of length ≤L number at most binom(L−C_c,F), with zero if infeasible. Drop the multiplicity constraints for this upper bound. Since F≤3k−2<L for L≥4k, (eL/F)^F is increasing in F up to L (differentiate F log(eL/F)); the F=0 case is one. Hence this is at most (eL/(3k−2))^(3k−2)≤(eL/k)^(3k−2). Multiplying by the same skeleton bound proves the upper half of (2).

## 3. Exact saturation-preserving constructions

The primitive length bound |v|≤6k−3 is the same Director/A34 argument. Every adjacent equal-token pair in an avoiding word lies in a free run: otherwise some smaller span contains both equal larger tokens. Consequently a regular-m word on l labels has at least ml−(6l−3) gaps between adjacent equal tokens. For m≥12 there are at least ml/2 such gaps. Inserting a single larger token into one such gap splits one free run into two; the inserted token is constrained by the span of the old adjacent-equal label. Several insertions into distinct such gaps increase the free-run count by exactly the number of insertions, even if they split the same run in several places.

### Unary saturation

Let X∈S_m(k−1), add a new largest label a. Put one a in any adjacent-equal gap in X and distribute the remaining m−1 copies between a nonempty prefix and suffix of a's. All a copies outside X are free; the single inserted copy is constrained. Old free-run count increases by one, and two new free a runs appear, so F increases by three. Every old label keeps a free run and a has two. Avoidance holds: any old span sees at most the one new internal copy. This is injective by deleting a and reading its prefix/suffix lengths and insertion. For m≥12,

    S_m(k) ≥ S_m(k−1)(m−2)(m/2)(k−1),

where here and below S_m also denotes the size of the class. Starting S_m(1)=1, and W_m(k)=S_m(k)/(k!m^(2k−2)), we get W_m(k)≥[(m−2)/(2m)]^(k−1)/k≥c_0^k with an absolute c_0>0.

### Binary saturation-preserving shuffle

Fix sizes l,s≥1, r≥2, k=l+s+r. Take the r largest ranks as top set, smallest c and largest a. Partition the remaining ranks into disjoint sets of sizes l,s, with child words X∈S_m(l),Y∈S_m(s) standardized to these sets. Choose r distinct adjacent-equal gaps in each child, choose an arbitrary permutation of the top labels for the X insertions (one each), and use increasing top-label order for the Y insertions. Denote the resulting interleaved child blocks X',Y'.

Choose p,q independently in {1,...,m−3}. The full word has four consecutive parts:

1. Prefix consisting of top-label blocks in decreasing order, with a^p, c^q, and m−2 copies of each of the r−2 other top labels.
2. X'.
3. A central block c^(m−2−q).
4. Y' followed by a^(m−2−p).

Every top label appears exactly m times, the children remain regular, and both special free blocks have positive lengths. To check avoidance: an old lower span is confined to X or Y, where it sees at most one copy of each top label. All top-label comparisons a'<b' are safe because b's prefix precedes a's first token; its X token is the only possible b' inside a's span, since its Y token is later than a's Y token (the latter is the last a' unless a'=a, which has no larger top label). The suffix belongs to the largest top label and lies after every other top span. The central extra block belongs to the smallest top label, hence cannot supply a larger inner token for a top pair. Old comparisons are unchanged.

Each prefix top block is free: no smaller top span has yet started, and lower child spans are later. The central c block is free (no smaller top labels; between the two child blocks) and the suffix a block is free (all smaller spans ended). Each top insertion in a child splits an old free run into two and is constrained. Old free status otherwise stays unchanged, since all new labels are larger and other child labels have disjoint spans. Thus the new free-run count is exactly

    (3l−2)+(3s−2)+2r+(r+2) = 3k−2.

All labels have a free run. This is the essential saturation repair: the ordinary A34 two-block shuffle had only r prefix free runs, losing two at every binary merge. The smallest top label gets a free middle block and the largest gets a free suffix, restoring exactly two. This needs only two distinct top labels, and is valid already for m≥4 whenever enough adjacent-equal gaps are available.

The encoding is injective for fixed l,s,r. Top ranks are known, deleting them gives X followed by Y, whose split is determined by the first ml lower tokens. The rank sets, child words, inserted slots and orders, prefix and central/suffix block lengths are then recovered directly. Hence for m≥12 and r≤min(ml/2,ms/2),

    S_m(k) ≥ binom(k−r,l) S_m(l)S_m(s) r!
               binom(ceil(ml/2),r) binom(ceil(ms/2),r) (m−3)^2.      (3)

The ceil is permitted because the integer gap count is at least ml/2. When r≤k/2, l and s are as balanced as possible, and k is sufficiently large, both l,s≥k/5, and ml/2,ms/2≥2r. Thus binom(ceil(ml/2),r)≥(ml/4)^r/r!, and similarly for s. Normalize (3) by k!m^(2k−2). The children's m exponent is 2(k−r)−4, so the ratio of all m powers is exactly m^(−2r−2). Using binom(k,r)≤k^r/r!, (m−3)^2/m^2≥(3/4)^2, and r!≤r^r,

    W_m(k) ≥ W_m(l)W_m(s) (c_1 k/r)^r

with an absolute c_1>0, uniformly for m≥12. The two special composition factors supply the otherwise missing m² at the merge.

## 4. Balanced allocation over logarithmically many levels

We include the standard equal-mass-per-level argument of A34 to keep the m-uniform constants explicit. For large k let D=floor((log_2 k)/2). At each node of size w at depth d<D−1, set h=D−d, choose r=floor(w/h), and split w−r into l,s as equally as possible. The ideal node size w*=k(D−d)/(D2^d) satisfies the exact real recursion w*→(w*−w*/h)/2. The integer rounding error is bounded independently of k,d and the contraction is at most 1/2, so actual node sizes differ from their ideals by O(1). Uniformly over d<D−1 they tend to infinity as k→∞ (the smallest ideal is of order sqrt(k)/D). Thus r≥2 and l,s≥w/5 for sufficiently large k; every binary merge above is valid. The sum of r over depth d is k/D+O(2^d). Each gain contributes at least r log h−O(r) to log W_m(k). Use unary lower bounds at the terminal leaves. The total mass of labels is k and all constants are absolute. Consequently

    log W_m(k) ≥ (k/D) sum_{h=2}^D log h − O(2^D log D) − O(k)
               ≥ k log D − O(k).

Here log D!≥D log D−D, and 2^D log D=O(sqrt(k)log log k)=O(k). As D is comparable to ell(k), W_m(k)≥[c ell(k)]^k uniformly for m≥12; bounded k handled by the unary construction. For m=4,...,11 the earlier fixed-m lower bound T_m(k)≥k![c_m ell(k)]^k suffices: there are finitely many m, so decrease the absolute c to absorb m^(2k−2)≤11^(2k). This proves (1), including the saturation statement for m≥12. The diagonal leading coefficient assertion follows by taking m→∞ with k fixed in (1) and using A34's exact degree 2k−2.

## 5. Cumulative length lower and heavy comparison

For L≥24k let m=floor(L/(2k))≥12. For every word in S_m(k) choose independently δ_b∈{0,...,m} for each label b and add δ_b copies to its first free run (equivalently the first free position in its primitive skeleton). This preserves the skeleton and avoidance. All labels have a free run; total length is at most 2mk≤L. Injectivity follows because δ_b is recovered from the new multiplicity minus m, then shorten the distinguished run. Thus

    M(k,L) ≥ (m+1)^k S_m(k) ≥ k! [c ell(k)]^k m^(3k−2).

Since m≥L/(3k) for L≥24k, this gives the lower half of (2), after changing c. For 4k≤L<24k use T_4(k) and absorb (L/k)^(3k−2)≤24^(3k) into the same absolute exponential constant.

The previous heavy-core comparison may now use length power 3k−2 instead of 4k. For threshold m≥4, heavy q labels, length L=mq+j, use M(q,L)≤q![C ell(q)]^q (L/q)^(3q−2)≤q![C ell(q)]^q m^(3q) exp(3j/m). The same coefficient-ratio and marking proof yields the explicit uniform bound

    1 ≤ E_unrestricted[v^heavy ; relative to light-only count] ≤ D exp(t),
    D=exp((v/u)e^(3/m)),  t=(v/u)[C u n ell(n) m^3]^(1/m),

for v≥1, n length, u>0 alphabet weight, both full and primitive words. In particular the fixed-m heavy upper order n^(1/m)log^(1/m)n from the preceding proof is unchanged, with the m-growth factor sharpened.

## 6. Review and diagnostic

Check exact saturation and pair avoidance of the two special top-label blocks; injectivity of recovery; the skeleton flag encoding (no need to remember lengths of deleted runs); and m-uniform normalization including the two extra composition factors. [Checker](../sims/uniform_growth_agent51.py) exhausts 31,356 distinct binary shuffle words with m=4,...,8, l=s=1,r=2, then 500 seeded saturated recursive words on up to 64 labels and m up to 40. It checks literal pair avoidance, multiplicities, exact 3k−2 free-run count, every label free, insertion decoding and flag reconstruction. These are diagnostics, not the proof. A34's earlier lower bound and binary depth allocation and the reviewed Director pole theorem are explicitly credited.
