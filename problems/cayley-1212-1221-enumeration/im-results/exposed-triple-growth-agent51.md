# Sharp regular-1221 growth for multiplicity at least four

Agent 51, 2026-12-06. Issue #4002; author-level mathematical proof, independent review and external priority pending. No new original-problem count. This closes the logarithmic-exponent gap [1,2] for fixed m≥4 left by A34's [uniform compression](uniform-compression-agent34.md) (blob 53355142bbb1a14458974918a0b8f16f4bc1802d), using a new exposed-triple encoding. A34's [binary shuffle lower bound](regular-multiplicity-hierarchy-agent34.md) (bba70426fb5d7389e4a90324e976de8dbc48cd71) and [sharp triple growth](logsquare-growth-agent34.md) (8f2c7e024c52fd43dc153bd32d38412f5d14d868) are credited.

## 1. Statements

A word on [k] avoids 1221 iff for every a<b, at most one b-token occurs strictly between the first and last a-token. Let T_m(k) count avoiders with exactly m occurrences of every label. Put ell(k)=max(1,log(k+1)). Let M_{≥m}(k,L) count avoiders on [k] with every multiplicity ≥m and total length ≤L, including the empty word for k=0 and L≥0.

**Theorem A (exposed triples).** A label a is exposed if some gap between its first and last token is not covered by the span of any smaller label. Let E(k) count triple-multiplicity 1221 avoiders in which every label is exposed. Then

    E(k) ≤ k! [C ell(k)]^k

for an absolute C. In fact if at most t labels have a constrained middle token (inside a smaller span), the upper bound is k! C^k ell(k)^t for 0≤t≤k. The same exponent t holds with t bounding the number of double-child placements defined below. Exposure is weaker than having a free middle token.

**Theorem B (uniform extra-copy bound).** For all integers k,L≥0,

    M_{≥4}(k,L) ≤ k! [C (1+L/k)^4 ell(k)]^k      (k≥1).

Consequently for every fixed m≥4,

    log T_m(k) = log(k!) + k log log k + O_m(k).

The lower bound is the binary-shuffle construction of A34, which we also describe below. In contrast m=3 has log T_3(k)=log(k!)+2k log log k+O(k), by A34. Thus the fixed-m logarithmic exponent drops discontinuously at m=4. This does not resolve a leading exponential constant or an unrefined OGF.

**Theorem C (mixed count and heavy-core consequence).** If exactly j of the k labels have multiplicity three and all others have multiplicity ≥4, the number with length ≤L is at most

    k! [C (1+L/k)^4]^k ell(k)^(k+j).

For m≥4, fixed u>0, the weighted full and primitive heavy-core comparison of A34 improves to log(C_n/C_n^{<m})=O_{m,u}(n^(1/m) log^(1/m)n), with the corresponding heavy mass upper scale and exponential tail using that proof's same marking argument. The new uniform inequality replaces ell(k)^2 by ell(k) for the all-heavy class. It does not improve the m=3 exponent.

## 2. Component tree and elementary encoding of exposed triples

For a nonempty word W of length L, number gaps 0,...,L (gap g after g tokens). Let A_W(g) contain each label whose first occurrence is at position ≤g and whose last occurrence is >g (positions start at 1). A gap is internal to a span iff that label is active. A connected component is a maximal consecutive block between successive empty-active gaps. Every component has a disjoint label set, and every internal gap in a component is nonempty-active. This is equivalent to connectedness of the union of closed first-last intervals. Exposure is preserved by deleting other labels in their entirety: take a gap witnessing exposure, and project it between the retained tokens. The first and last copies of the exposed label stay on opposite sides, and no new smaller span can cover that projected gap.

For an exposed triple word, recursively split into components; in a nonempty component delete the largest label b (all three copies), and split the remainder into components W_1,...,W_d in their original order. This defines an ordered rooted forest with one vertex per label, roots of components maximal, every parent label greater than every descendant label. Write s_v for the number of vertices in its subtree; its actual subword W_v has length 3s_v. For a fixed ordered forest shape, the number of heap labelings by [k] is exactly k!/prod_v s_v: choose component label sets by the multinomial, put the maximum at each root and induct. The number of ordered forest shapes on k vertices is Catalan_k ≤4^k (add a distinguished root if desired).

At a vertex with d children the old word after deletion of the parent has d+1 empty boundary gaps and d blocks of internal gaps. Record, in order, the regions of its three root tokens among these 2d+1 regions. At most (2d+1)^3 choices; their product over vertices is at most exp(O(k)), since sum d≤k and log(2d+1)=O(d). An empty gap determines its exact position. A token in a child's internal region has at most L_c=3s_c positions. If all three root tokens belong to the same child's internal region, every gap between the first and last root tokens in the expanded word is covered by a smaller span: within each old gap that span stays active throughout the insertion, and the internal gaps of a component are all covered. This contradicts exposure. Thus at most one child receives two tokens, all others receive at most one. Call such a child a double child. Its two positions i<j must have disjoint active sets, because the two inserted b's are larger than every old label and would otherwise create 1221. Equal positions in an internal gap are impossible. The third root token is to the left or to the right of that entire child (it may be in an adjacent empty boundary gap). Both directions are known from the region record. The middle token of b is one of the double pair and is necessarily constrained. There is at most one double edge per vertex. Only the possible double-child pair count prevents immediate cancellation against prod s_v; the next section treats it amortized.

## 3. Pair potential and rank loss under a merge

For any component word V of length L, define

    P(V) = # {(i,j): 1≤i<j≤L−1, A_V(i)∩A_V(j)=∅}.

Take an edge from a child V to its parent component U (length L'>L). Every internal gap of V has a canonical strictly increasing image among the internal gaps of U: immediately after the retained old token on its left. For any old label a in V, membership in the active set at the image equals membership at the old gap, because both a endpoints are preserved and the image is between the same consecutive old tokens. Thus an incompatible old pair cannot become compatible. Let R be the number of old compatible pairs whose images become incompatible in U. The parent has L'−L additional internal gaps outside this injection. Hence

    P(U) ≤ P(V) − R + (L'−L)(L'−1).              (1)

No bound on the arrangement of other children is needed.

For a double child, rank the compatible internal pairs of V in increasing second-coordinate order if the third token is to its left, and decreasing first-coordinate order if the third token is to its right, using any fixed tie rule. Let r≥1 be the rank of the actual pair (i,j). In the left case the first root token is before the whole child, and the last is in gap j. Every old internal gap g<j maps into the active span of b. So all compatible old pairs whose second coordinate is strictly smaller than j are killed (their two image active sets both contain b). In the right case every gap g>i maps into the active span of b, and pairs with first coordinate strictly greater than i are killed. There are fewer than L pairs tied at the specified coordinate. Therefore

    r ≤ R + L.                                  (2)

The use of strict inequalities avoids any issue of which subgap is chosen at an insertion position. The third token may be in a boundary gap, including the adjacent boundary; the argument remains valid because the injected gaps are strictly internal to V.

## 4. Heavy-light accounting and counting codes

Choose the largest child of each nonleaf as heavy, breaking ties by first position. All others are light. A light subtree has size at most half its parent's size, so each vertex lies in at most floor(log_2 k) light subtrees. Hence the sum of sizes of light-child subtrees is at most k log_2 k. Heavy edges form disjoint maximal paths. The top vertices of these paths are the forest roots and light children, so the sum of their subtree sizes is at most k(1+log_2 k).

A double edge with child length L and parent length L' is encoded by quotient q≥1 and residue 1≤z≤D with r=(q−1)D+z. Use D=L' for heavy edges and D=L for light edges. By (2), a heavy double edge has q≤R/L'+2; a light double edge has q≤L since r≤P(V)≤L²/2. For all heavy edges, whether double or not, (1) gives

    R/L' ≤ (P(V)−P(U))/L' + (L'−L).

Along one heavy path, in bottom-up order, let lengths L_0<...<L_h and potentials P_i. Then

    sum_{i=0}^{h−1} (P_i−P_{i+1})/L_{i+1}
      = P_0/L_1 + sum_{i=1}^{h−1} P_i(1/L_{i+1}−1/L_i) − P_h/L_h
      ≤ P_0/L_1 ≤ L_0/2

when h≥1. For h=0 the sum is zero. Consequently sum R/L' on that path is ≤L_h. Summing all paths and light edges yields

    sum_{double edges} q ≤ 3k(1+log_2 k) + 2k + 3k log_2 k
                         ≤ C_0 k ell(k).         (3)

This is the key budget: the cost of the second placement coordinate on a heavy edge is paid by destroyed compatible pairs, plus newly available gap pairs, not independently by the size of every subtree.

For the residual choices of single or light-double children, use at most L=3s_c per child. A heavy-double residue allows L'=3s_v choices. Since the heavy child is largest, s_v≤(d_v+1)s_c. Thus even allowing an arbitrary (unused) residue at each edge, the product of all residue bounds is at most

    3^k prod_{c nonroot} s_c · prod_v(d_v+1) ≤ 6^k prod_{c nonroot} s_c.

Here d+1≤2^d, sum d≤k. The factor prod_{c nonroot} s_c cancels the hook denominator from the label count, with remaining root denominators ≥1. The shape and region records together cost exp(O(k)). Finally, if there are d double edges, their quotient vector in a fixed traversal order has sum bounded by (3), so has at most binom(floor(C_0 k ell(k))+d,d) possibilities. For d≤k this is ≤exp(O(k)) ell(k)^d: use (e(C_0+1)k ell(k)/d)^d for d≥1 and (k/d)^d≤e^{k/e}; d=0 has one possibility. Thus d≤t gives the asserted t exponent. Since each double edge has a distinct parent whose middle token is constrained, a bound t on constrained middles implies d≤t as well.

This is an injective description: given forest shape and labels, work from leaves up, compute the old child words and their active sets, read the root-token regions and recover each internal position or ordered compatible pair from its residue and quotient rank. Invalid codes are simply discarded. Empty gaps, arbitrary order of the components, zero-child vertices and repeated copies in empty gaps cause no ambiguity. Multiplication of the independent upper bounds therefore proves Theorem A.

## 5. Compression and uniform induction

We recall the following A34 charging/compression argument and explain the additional exposure restriction. In a word with all multiplicities at least three, a constrained interior token x of label b is strictly inside a smaller span a. The span of a must be strictly contained in the span of b: otherwise it contains one of the endpoints of b as well as x, contrary to avoidance. Charge x to the witnessing smaller label a with latest right endpoint. Two distinct constrained interior tokens cannot be charged to the same a. If their labels agree, a contains two larger equal tokens. If b<c, both spans b,c strictly contain a; the c-token inside a is also inside b, so b is a later-ending smaller witness for c, contradiction. Hence the total number of constrained interior tokens is at most k−1 (the largest label cannot be a witness). Write c_b for the count of such tokens of b.

Keep the two endpoints of every label, all its constrained interior tokens, and if c_b=0 keep one free interior token (e.g. the first). The compressed word V has length 2k+sum_b max(1,c_b)≤4k−1. Let H be its high set {b:c_b≥2}, h=|H|≤(k−1)/2. The high subword has every multiplicity ≥4 and length ≤2h+k−1. The low subword has every multiplicity exactly three. If the original multiplicity of a low label b is at least four, it had ≥2 interior tokens, of which ≤1 constrained. It therefore had a free interior token. A gap adjacent to such a token is inside b and not covered by any smaller span (the token is not an endpoint of any other label). Projecting that gap to the compressed word leaves the endpoints of b on opposite sides and introduces no smaller span; projecting again to the low subword preserves exposure. This observation is what distinguishes multiplicity four from three.

The compression loses only gap-count data. Every deleted token was a free interior token. Both its endpoints are retained, so its label is active at its gap in V. No smaller label can be active there, because all old endpoints survive and then the original deleted token would have been constrained. Thus all deleted tokens in a given gap have the same label, the minimum active label there. A nonnegative vector of gap counts uniquely recovers the original. For total length ≤L there are at most binom(L+4k,4k) such vectors, using at most 4k gaps. The number of interleavings of high and low subwords in V is at most 2^{4k}. Standardization of either subword preserves avoidance and exposure.

For M(k,L)=M_{≥4}(k,L), we obtain, without assuming any prior upper bound on the high class,

    M(k,L) ≤ binom(L+4k,4k) 2^{4k}
          · sum_{0≤h≤(k−1)/2} binom(k,h) E(k−h) M(h,k+2h).

Use E(0)=M(0,L)=1. First prove M(k,L)≤k! ell(k)^k K^{L+26k} by induction on k, simultaneously for all L≥0, with K≥2 and at least the constant in E(k). The binomial, interleaving factor and number of h terms contribute at most K^{L+9k}. A term of the sum after multiplying binom(k,h) contributes k! ell(k)^k K^{k−h + k+28h}, at most k! ell(k)^k K^{2k+28h}. Since h<k/2, the exponent is ≤L+25k≤L+26k. This closes the induction (the case k=0 is immediate). Now apply the recurrence once more with this crude bound for the smaller high class, and use binom(L+4k,4k)≤[e(1+L/k)]^{4k} instead. The remaining factors are bounded by k! ell(k)^k times an absolute constant to the k. This proves Theorem B. Importantly, the high class is recursively in the same ≥4 family, not the unrestricted ≥3 class: that is why the logarithmic exponent is exactly one rather than 3/2.

For the mixed count in Theorem C, suppose exactly j labels originally have multiplicity three. All are low, as they have only one interior token. Choose their subset in the low word (cost at most 2^k), delete those j labels temporarily, and apply E(k−h−j) to the remaining low labels, which are exposed. Apply A34's sharp T_3(j)≤j!(C ell(j)^2)^j to the deleted triple subword. Interleaving costs ≤2^{3k}; the rank-set binomial cancels the factorial split. The high class now uses Theorem B, with L_high≤k+2h, or directly the crude inductive bound K^{k+28h}. The same compression/insertion argument gives exponent (k−h−j)+2j+h=k+j; all other factors cost exp(O(k)) times (1+L/k)^{4k}. Concatenating the standardized triple and ≥4 classes on disjoint rank sets shows the bound is sharp to exp(O_m(k)) in the log exponent when multiplicities are fixed at three and a fixed m≥4, with fixed positive proportions (and also uniformly in j with the usual 0^0 convention and adjustment of constants, since j log(ell(k)/ell(j)) and (k−j) log(ell(k)/ell(k−j)) are O(k)). No avoidance crosses between disjoint blocks.

## 6. Matching lower bound and comparison

For clarity, A34's binary shuffle constructs all-exposed words even when m=3: start with two avoiders X,Y on disjoint lower-rank sets, take r new largest labels, place m−2 copies of each in decreasing-label order at the start (prefix), then insert one copy of each into each of X,Y. The order of the X insertions is an arbitrary permutation and that of the Y insertions increasing. Check the original A34 construction and exact region counts for its sharp recursive lower bound. In particular every new label is exposed because immediately following its first prefix token, before any smaller label's first token, it has an uncovered gap. Exposure of old labels persists since all inserted labels are larger and other old subwords are disjoint. The lower bound k!(c_m ell(k))^k for T_m(k), m≥3, follows from A34's balanced binary multiscale shuffle. Applied to exposed m=3 it shows E(k) also has sharp log exponent one. Our new upper bound plus this existing lower bound gives the claimed fixed m≥4 result. We do not re-count A34's contribution or the separate original Q10.3.

In the heavy-core comparison, the relevant input in A34's Section 4 of uniform-compression is precisely the uniform M_{≥m} bound, with M(k,L) as a majorant. For m≥4, substitute Theorem B in place of its ell(k)^2 majorant. Explicitly, for the marked comparison v≥1, the ratio to the light-only total is at most 1 + D sum_{q≥1} t^(mq)/(mq)! ≤ D exp(t), where D=exp((v/u)e^{4/(m+1)}) and t=(v/u)[C u n ell(n)(m+1)^4]^(1/m). This follows by setting L=mq+j, bounding (1+L/q)^(4q)≤(m+1)^(4q)exp(4j/(m+1)), and (mq+j)!≥(mq)!j!, exactly as in A34. For v=1 take logs to obtain the count bound. For fixed v>1, division by C_n≥C_n^{<m} and Markov give P(heavy mass≥x)≤D exp(t)v^(−x), hence the stated scale and exponential tail. The same proof works in the full and primitive conventions because its light-core placement factors cancel. This retains explicit m-dependence, including growing m; no new claim on maximal multiplicity or a matching lower bound for heavy mass here.

## 7. Review targets

The proof is analytic, using only elementary counting and telescoping. Independent reviews should focus on the exposure projection, the strict gap-pair destruction/rank inequality (2), the weighted path telescope, and the fact the high subword is in the ≥4 family. Finite diagnostics are supplementary, not the proof. [Checker](../sims/exposed_growth_agent51.py), blob 6f4331e3c35af7d891a7931c17851461f3179d73, enumerates regular triples through k=4 and regular m=4,5,6 through k=3, and 800 seeded mixed/exposed cases up to k=24. It checks encoding reconstruction, rank-loss and potential inequalities, and compression reconstruction. Expected output from the local replay: 59,929 component-tree nodes, 36,365 occupied child edges, 4,471 double edges, 21,615 compression cases; E(1..4)=1,10,268,13276. No originality claim is made for A34's pre-existing charging, compression, binary shuffle, or triple log-square theorem; the new mechanism is the exposed-triple heavy-light entropy bound and its ≥4 induction.
