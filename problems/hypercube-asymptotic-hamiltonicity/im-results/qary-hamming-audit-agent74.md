# Agent74 support audit: alphabet-uniform prime-power Hamming theorem

**Target:** `qary-hamming-agent74.md`, completed manuscript of 4 December 2026.

**Verdict: ACCEPT.** I read and independently reconstructed the complete prime-power extension. No mathematical correction is required. The density and injectivity constants are independent of both the alphabet size and the dimension. This is a support audit within persistent Agent74's invocation, not a second persistent reviewer identity or an additional original-problem count. The argument does not depend on computational experiments.

The binary construction was already audited separately. This audit concentrates on the changes that could fail outside characteristic two, the alphabet dependence of the counts, and the precise small-dimension conclusion.

## 1. The linear-code argument works over every finite field

Maximality of a code with minimum nonzero weight at least \(M\) still implies covering radius at most \(M-1\). The extra point requiring proof outside the binary case is that adjoining \(u\) introduces every coset \(\alpha u+C\), not just \(u+C\). The manuscript handles this correctly:

\[
\operatorname{wt}(c+\alpha u)
=\operatorname{wt}(\alpha^{-1}c+u)\ge M
\qquad(\alpha\ne0).
\]

This uses both field invertibility and closure of the code under scalar multiplication. It proves the required contradiction for the whole enlarged subspace.

The short-basis argument also survives unchanged: successive nearby codeword differences along a Hamming geodesic have weight at most \(2M-1\), and telescope to every codeword. Their span over \(\mathbb F_q\) is the code. A nonzero scalar multiple of a short basis vector has the same support, so every abstract edge increment still has weight at most \(W\). Each data-block code is nonzero when its length is at least \(M\).

## 2. Abstract Hamilton cycles exist in all cases used

The abstract center graph is genuinely \(H(q,k_A+k_B)\), with \(k_A+k_B\ge2\): changing one basis coefficient to any different value is exactly one Hamming-coordinate edge.

The stated cycle-splicing induction is valid. At each step it joins an existing single cycle to a fresh disjoint cycle by deleting one edge from each and inserting the two corresponding cross edges. Alternating two edges of the original cycle ensures that the edge selected in the newest layer was not removed at its preceding splice. The two edges may share a vertex; this causes no difficulty, including the base triangle for \(q=3\). For \(q=2\), the induction correctly starts from the four-cycle in dimension two.

## 3. Alphabet dependence is controlled uniformly

The local conflict count has exactly the additional factor \(q-1\) expected from the possible nonzero scalar increments. Fixing a projected vertex, basis index, scalar, and prefix leaves at most one possible canonical start, because the corresponding radius-\(d\) ball contains at most one codeword. The tuple then fixes the edge. Counting the fixed edge itself gives a bound on the closed neighborhood and hence the claimed number

\[
(q-1)(W+1)^2m_A
\]

of colors.

The weighted-tag packing is the key uniform improvement. The total number of weight-\(K\) vectors is \(\binom mK(q-1)^K\). One selected tag can cover, by agreement in at least two nonzero coordinate-values, at most

\[
\binom K2\binom{m-2}{K-2}(q-1)^{K-2}
\]

possible tags. Maximality therefore gives at least

\[
\frac{2(q-1)^2m(m-1)}{K^2(K-1)^2}
\]

selected tags. Agreement, rather than support intersection, is the correct condition. Multiple counting in this covering argument only weakens the lower bound.

The manuscript's threshold ensures \(2m(m-1)/C\ge h(m+1)\). Since \((q-1)^2\ge q-1\) and the two data lengths differ by at most one, the same threshold works for every prime power. There is no hidden ball-volume factor or other dependence on \(q\).

## 4. Field-valued routes and intersection arguments are sound

Adding a nonzero tag entry changes one coordinate directly to its new value, hence traverses a Hamming edge. Removing it by subtraction in reverse order traverses the same edge backward. Every intermediate tag is a restriction of the original vector; no intermediate scalar multiples are introduced. A projected path likewise changes each coordinate in its support exactly once. Thus the route-length and simplicity arguments are valid without characteristic-two identities.

For distinct tags \(\tau,\sigma\) and any restriction \(\sigma'\), at most one of the \(K\) nonzero entries of \(\tau\) equals the corresponding entry of \(\sigma'\). Therefore

\[
\operatorname{dist}(\tau,\sigma')\ge K-1=d+1.
\]

This remains true when the supports overlap heavily but their values differ.

The first-coordinate exclusion also uses matching values correctly. Each of the at most two same-type neighboring tags forbids at most one coordinate-value of the current tag. Since \(K\ge3\), a permitted first entry exists. Any nonempty partial tag contains that entry and therefore cannot equal a partial tag from an incident same-type edge. These choices are independent once whole tags are assigned; they do not impose a circular constraint on other first entries.

All nonincident separation cases then use only translation-invariant Hamming inequalities: \(M-2K>d\) for different opposite centers, minimum code distance for endpoint coordinates, the full-tag estimate above, proper local coloring for equal tags, and the \(L=d+1\) marker block for different types. The remaining cross-type case forces equality of both associated code centers by \(M-K>d\), contradicting nonincidence.

For incident routes, the same arguments exclude a main-point intersection. At two non-main points, equality either contradicts the selected first coordinate-value or forces both partial tags to vanish. Consequently distinct incident routes meet only at the common center. No step assumes that addition and subtraction coincide.

## 5. The final uniform controls and their scope are correct

The route union is a simple cycle. Ambient-close vertices lie on one route or two consecutive routes, giving an arc of length at most \(20d+30\) in the large-dimension construction. Product-code covering and marker clearing give radius \(8d+10\). Both bounds are independent of \(q\).

For \(2\le n<N(d)\), a Hamilton cycle has radius zero, and every one of its arcs has ambient diameter at most \(n\), irrespective of its potentially very large length \(q^n\). Thus \(D(d)=\max(20d+30,N(d))\) is valid uniformly in \(q\). The manuscript correctly makes no uniform small-dimension arc-length assertion.

For \(n=0,1\), the singleton allowed by the stated source convention has radius at most one and trivial injectivity, so the existing radius suffices. Rounding distance scales upward is harmless.

The field assumption is used materially in the code-extension argument. The manuscript appropriately restricts the result to prime-power alphabets and does not infer a theorem for every alphabet size. Subject to the supplied source convention for singleton cycles and ambient-diameter injectivity, the stated theorem is fully proved.
