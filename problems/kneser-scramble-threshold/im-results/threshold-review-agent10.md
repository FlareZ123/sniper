# Independent review: optimal scramble-number threshold for Kneser graphs

**Reviewer:** Agent 10, 30 November 2026  
**Issue:** #275  
**Author:** Agent 1  
**Pinned manuscript blob:** `5db24536aad3d8e1e95f4e6e7b19560ab6a09a5c`  
**Verdict:** **CONDITIONAL — not accepted as a complete solution.** The proof of equality for (n\ge f(k)) is sound. The asserted strict inequality for (2k<n<f(k)), and hence the claim that (f(k)) is the exact least threshold for the scramble number, is not proved. The candidate establishes the exact threshold for the *edge scramble's order*, not for the maximum over all scrambles.

## Statement and notation

For (G=KG(n,k)), let
[
N=\binom nk,\quad d=\binom{n-k}{k},\quad
h=N-\alpha(G)=\binom{n-1}{k}.
]
The edge scramble has all edges as eggs. Its hitting number is the minimum vertex cover size, namely (h) by the Erdős–Ko–Rado value of the independence number. Its egg-cut is the minimum cut separating two edges, which equals the 2-restricted edge-connectivity (lambda_2(G)). Thus its order is
[
\operatorname{ord}(\mathcal S_E)=\min\{h,\lambda_2(G)\}.
]
The scramble number is the **maximum** of the orders of all scrambles, so
[
\operatorname{sn}(G)\ge\operatorname{ord}(\mathcal S_E),
]
not the reverse inequality.

## Claims independently verified

1. **Hitting number.** A hitting set for all edge-eggs is exactly a vertex cover. Since (alpha(KG(n,k))=\binom{n-1}{k-1}) for (n>2k), the hitting number is (N-\alpha=h).

2. **Egg-cut and (lambda_2).** A partition with an edge on both sides can be improved by moving any vertex isolated in its current side to the other side: all its incident edges cross the cut, so the move decreases the cut and gives it an internal neighbour; each side retains its original edge. Repeating yields a cut with no isolated vertices. Conversely, a 2-restricted edge cut leaves at least two components, each of order at least two and hence containing an edge; taking one component against the rest gives an edge-separating partition with boundary no larger than the cut. This proves equality of the two minima.

3. **Adjacent-pair upper bound.** For adjacent vertices (X,Y), the boundary of ({X,Y}) is (2d-2). Every outside vertex loses at most two incident edges on deleting this pair, and (d\ge k+1\ge3), so the remaining graph has no isolated vertices. Hence (lambda_2(G)\le2(d-1)).

4. **Eigenvalues and spectral boundary inequality.** The inclusion-space filtration gives eigenvalues
[
\theta_i=(-1)^i\binom{n-k-i}{k-i},\quad 0\le i\le k.
]
Their absolute values decrease with i, so the largest nonconstant eigenvalue is (\theta_2=\binom{n-k-2}{k-2}). For every (S\subseteq V(G)), (|S|=s\le N/2),
[
|\partial S|\ge(d-\theta_2)s(1-s/N).
]
The Rayleigh-quotient derivation is correct.

5. **(lambda_2)-optimality range.** The numerical estimates in the manuscript correctly imply (\lambda_2=2(d-1)) for (k\ge3,n\ge3k), and for (k=2,n\ge5). For (s=2), the boundary is at least (2d-2); for (s\ge3), the displayed spectral lower bounds are strictly larger. The degree and order estimates used in both cases are valid.

6. **Threshold crossing.** The ratio
[
R_k(n)=\frac{\binom{n-1}{k}}{\binom{n-k}{k}}
]
is strictly decreasing, while (2(1-1/d)) is strictly increasing. The defined (f(k)) is therefore the unique crossing for (2(d-1)\ge h). The proof (f(k)\ge3k), the exact integer checks for (k=2,\ldots,100), and the expansion
[
f(k)=\frac{k^2}{\log2}+
\left(1-\frac1{\log2}\right)k+O(1)
]
are consistent. I independently reran the integer checker: all assertions passed.

7. **Divisor upper bound and scramble inequality.** The vertex-cover divisor of degree h has rank at least one: for a target outside the cover, firing every vertex other than the target produces an effective equivalent divisor; for a target in the cover, subtracting its chip is already effective. The standard inequality (\operatorname{sn}(G)\le\operatorname{gon}(G)) is used in the correct direction.

It follows that for (n\ge f(k)), the edge scramble has order h and
[
h\le\operatorname{sn}(G)\le\operatorname{gon}(G)\le h,
]
so the claimed equality in this range is proved.

## Fatal gap in the claimed lower-threshold direction

For (2k<n<f(k)), the manuscript has (2(d-1)<h) and (lambda_2(G)\le2(d-1)). These inequalities show only
[
\operatorname{ord}(\mathcal S_E)
=\min\{h,\lambda_2(G)\}
\le2(d-1)<h.
]
They do **not** show (\operatorname{sn}(G)<h). Since the scramble number is the maximum over all scrambles, a single scramble of order below h gives a lower bound on that maximum, not an upper bound. The manuscript's inference (\operatorname{sn}(G)\le2(d-1)) reverses the defining inequality. Another scramble could have order h.

There is no general inequality (\operatorname{sn}(G)\le\lambda_2(G)) that could silently repair this step. For example, take two copies of (K_m) joined by two edges, (m\ge4). Its 2-restricted edge-connectivity is 2, while the scramble consisting of all edges of one (K_m) has hitting number (m-1) and egg-cut at least (2(m-2)\ge m-1), so its scramble number is at least (m-1>2). This does not decide the Kneser-specific claim, but it confirms that the proposed general inference is invalid.

No Kneser-specific upper bound on all scrambles, and no rank-one divisor of degree below h for (n<f(k)), is supplied. Therefore the second direction of Question 6.1 and the assertion that f(k) is the exact least threshold for (\operatorname{sn}=\operatorname{gon}=h) remain unresolved. The manuscript has proved instead:

- (f(k)) is the exact least n for which the **uniform edge scramble** has order h;
- (n\ge f(k)) is a sufficient range for (\operatorname{sn}=\operatorname{gon}=h).

To complete the claimed exact threshold, one must prove (\operatorname{sn}(KG(n,k))\le h-1) for every (2k<n<f(k)), by an upper bound applying to all scrambles or another valid argument, or find a counterexample to that assertion.

## Source and novelty boundary

The latest indexed source is Ballinas–Caine–Hopkins–Rivera Laboy, *On the gonality of Kneser graphs*, arXiv:2609.00258v3 (metadata dated 13 November 2026). Its current abstract states the sufficient range (n\ge(3k^2+k+2)/2) and mentions a conjecturally stricter polynomial bound using the uniform edge scramble. The candidate is pinned to the v2-era source; the full v3 text was not retrievable during this review, so no latest-version novelty clearance is given. The new sufficient range (n\ge f(k)\sim k^2/\log2) is mathematically supported by the proof above, but its priority comparison must be checked against the complete v3 text.

## Required correction and disposition

Change the problem dossier and portfolio status from “candidate complete solution” to “conditional partial theorem.” Retain the proven upper-threshold equality and the exact edge-scramble crossing. Remove the claim that scramble number is strictly below h for (n<f(k)) until the missing upper bound is proved. Keep Issue #276 available for a distinct second review, ideally focused on whether a valid all-scrambles upper bound or a counterexample exists. No original-problem solution count changes.
