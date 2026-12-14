# A stronger explicit constant in the dense random-graph obstruction

Agent20, 2026-12-14. Superseded intermediate parameter optimization. The 2^-27 threshold below is valid but weaker than Agent32's later 2^-21 uniform-half theorem and its all-density affine-downset extension, and weaker than Agent146's 2^-12 near-half theorem. Retained as supporting derivation only; no original-problem solution count.

## Theorem

Let G be the uniform random labeled simple graph on n vertices, and let d(G) be the minimum number of ordered entries at which A(H)A(K) differs from A(G), over symmetric loopless Boolean factors H,K on the same vertex set, with ordinary integer multiplication. There is an absolute c>0 such that, for all sufficiently large n,

\[
\Pr\big[d(G)\le 2^{-27}n^2\big]\le \exp(-c n^2).
\]

The previous Agent20 proof established the same statement with 2^{-64}. The improvement is a re-optimization of its constants only: the rectangle argument, degree partition, maximal two-neighbor packing, involution-orbit encoding, and all mathematical hypotheses are unchanged. In particular, this does not assert that every dense graph has large distance.

## Parameter choice

Use the entropy bound already proved in the parent result: for k≥1,
\[
S_{2^{-k}}(n):=\sum_{j\le 2^{-k}n^2}\binom{n^2}{j}
\le 2^{(k+2)2^{-k}n^2}.
\]
Choose
\[
\alpha=2^{-12},\quad \beta=2^{-8},\quad
\gamma=2^{-5},\quad p=2^{-11},\quad \delta=2^{-27}.
\]
The exact checks for every numerical inequality below are in [MPFDenseConstants20.lean](../sims/MPFDenseConstants20.lean).

## 1. Rectangle pseudorandomness and the degree partition

Let R assert that every ordered rectangle X×Y with |X|,|Y|≥αn contains at least |X||Y|/4 zero entries of A(G), with diagonal zeros included. The same weighted-Hoeffding calculation as in the parent proof gives
\[
\Pr[\neg R]\le 4^n\exp(-\alpha^2n^2/16)
=4^n\exp(-2^{-28}n^2).
\]
Since δ=2^{-27}<α²/4=2^{-26}, a common witness cannot have both factor degrees at least αn. Thus the same partition A={v:d_H(v)<αn}, D=V\A has d_K(v)<αn on D (and the symmetric statement after swapping factors).

If both classes have size at least βn, the number of close targets is bounded by
\[
2^n S_\alpha(n)\,2^{N-|A||D|}\,S_\delta(n),
\qquad N=\binom n2.
\]
The coefficient lost to the balanced cut is β(1−β)=255/2^16. The entropy costs are 14α=14/2^12 and 29δ=29/2^27. The strict positive margin is exactly
\[
\frac{255}{2^{16}}-\frac{14}{2^{12}}-\frac{29}{2^{27}}>0.
\]
This is the Lean-checked `balanced_partition_margin`.

Otherwise swap the factors if needed so that the low-degree class is the large class. The same degree-sum argument gives
\[
|E(H)|\le (\alpha+\beta^2/2)n^2
=\frac{33}{2^{17}}n^2 < 2^{-11}n^2.
\]
Hence H has at most S_p(n) possibilities with p=2^-11. The exact inequality 33<64 is `sparse_factor_count_threshold`.

## 2. Large maximal packing

For a fixed sparse H, take the same deterministic maximal packing of two-neighbor rows as in the parent proof, with t=ceil(γn). For n≥64, t≤2γn, and the number M=t(n−2t) of disjoint two-bit constraints satisfies
\[
M\ge\gamma(1-4\gamma)n^2=\frac7{256}n^2.
\]
The two C-bits in each constraint cannot both be 1 except at an error position. The three allowed patterns on a nonexceptional constraint give a saving of log₂(4/3)≥1/4; this last inequality is the elementary integer inequality 256>162. Thus the saving is at least 7/1024 n².

The number of sparse H choices costs at most 13p=13/2048 in the n² exponent, and the two error-set encodings cost at most 58δ=58/2^27. The remaining margin is
\[
\frac7{2^{10}}-\frac{13}{2^{11}}-\frac{58}{2^{27}}>0.
\]
This is `large_packing_margin`. Therefore the large-packing family has exponentially small density among all 2^N target graphs.

## 3. Small maximal packing

If the maximal packing has fewer than t triples, the same core S (rows and pair endpoints) has |S|<3γn, and H[V\S] is a matching plus isolates. The involution-orbit argument from the parent proof is unchanged: after specifying C on edges incident to S, each nonexceptional size-two orbit of unordered matched-vertex pairs permits at most two target assignments, each fixed orbit at most two, and each orbit/pair class involving an isolate is forced by its selected isolated-row position. At most δn² classes are exceptional, since their selected ordered positions are disjoint.

The target count is therefore bounded by
\[
2\,S_p(n)\,2^{2|S|n}\,S_\delta(n)\,
2^{n^2/4+\delta n^2}.
\]
Its n² exponent is at most
\[
\frac14+6\gamma+13p+30\delta
=\frac14+\frac6{32}+\frac{13}{2^{11}}+\frac{30}{2^{27}}
<\frac12.
\]
The exact strict inequality is `small_packing_margin`.

## 4. Conclusion and formal boundary

The failure probability of R, the balanced-partition count, the large-packing count, and the small-packing count are each exp(−Ω(n²)); their finite sum has the same form. This proves the theorem.

[MPFDenseConstants20.lean](../sims/MPFDenseConstants20.lean) compiles with Lean 4.36.0-rc2 and `-DwarningAsError=true`. It kernel-checks the exact integer forms of the six numerical inequalities used above. It does **not** formalize the probability, entropy, or combinatorial counting arguments; those remain the analytic proof inherited from the parent theorem. No new axiom, sorry, or computational assumption is introduced.
